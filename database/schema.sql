DROP VIEW IF EXISTS v_weekly_schedule, v_active_memberships, v_coach_ratings;
DROP TABLE IF EXISTS
    newsletter_subscribers, trial_requests, contact_messages, gallery_images,
    faq, posts, member_measurements, reviews, services, equipment, check_ins,
    personal_sessions, bookings, payments, promotions, memberships,
    plan_features, membership_plans, members, class_sessions, class_schedule,
    class_types, coach_certifications, coach_specialties, coaches,
    specialties, halls, clubs, users
CASCADE;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(10) NOT NULL DEFAULT 'member'
        CHECK (role IN ('member', 'coach', 'admin')),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE clubs (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    city VARCHAR(80) NOT NULL,
    phone VARCHAR(30),
    email VARCHAR(100),
    opening_hours VARCHAR(100),
    latitude NUMERIC(9, 6),
    longitude NUMERIC(9, 6)
);

CREATE TABLE halls (
    id SERIAL PRIMARY KEY,
    club_id INTEGER NOT NULL REFERENCES clubs(id) ON DELETE CASCADE,
    name VARCHAR(50) NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    description TEXT,
    UNIQUE (club_id, name)
);

CREATE TABLE specialties (
    id SERIAL PRIMARY KEY,
    name VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE coaches (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id) ON DELETE SET NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    bio TEXT,
    photo_url VARCHAR(255),
    experience_years INTEGER NOT NULL DEFAULT 0 CHECK (experience_years >= 0),
    hired_at DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE coach_specialties (
    coach_id INTEGER NOT NULL REFERENCES coaches(id) ON DELETE CASCADE,
    specialty_id INTEGER NOT NULL REFERENCES specialties(id) ON DELETE CASCADE,
    PRIMARY KEY (coach_id, specialty_id)
);

CREATE TABLE coach_certifications (
    id SERIAL PRIMARY KEY,
    coach_id INTEGER NOT NULL REFERENCES coaches(id) ON DELETE CASCADE,
    title VARCHAR(150) NOT NULL,
    issuer VARCHAR(100),
    year INTEGER CHECK (year BETWEEN 1990 AND 2100)
);

CREATE TABLE class_types (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    level VARCHAR(15) NOT NULL DEFAULT 'All levels'
        CHECK (level IN ('Beginner', 'Intermediate', 'Advanced', 'All levels')),
    intensity INTEGER NOT NULL DEFAULT 3 CHECK (intensity BETWEEN 1 AND 5),
    image_url VARCHAR(255)
);

CREATE TABLE class_schedule (
    id SERIAL PRIMARY KEY,
    class_type_id INTEGER NOT NULL REFERENCES class_types(id),
    coach_id INTEGER NOT NULL REFERENCES coaches(id),
    hall_id INTEGER NOT NULL REFERENCES halls(id),
    day_of_week VARCHAR(10) NOT NULL
        CHECK (day_of_week IN ('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday')),
    start_time TIME NOT NULL,
    duration_min INTEGER NOT NULL DEFAULT 60 CHECK (duration_min > 0),
    capacity INTEGER NOT NULL DEFAULT 15 CHECK (capacity > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

\CREATE TABLE class_sessions (
    id SERIAL PRIMARY KEY,
    schedule_id INTEGER NOT NULL REFERENCES class_schedule(id) ON DELETE CASCADE,
    session_date DATE NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'scheduled'
        CHECK (status IN ('scheduled', 'cancelled', 'completed')),
    UNIQUE (schedule_id, session_date)
);

CREATE TABLE members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id) ON DELETE SET NULL,
    home_club_id INTEGER REFERENCES clubs(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(30),
    birth_date DATE,
    gender VARCHAR(10) CHECK (gender IN ('female', 'male', 'other')),
    emergency_contact VARCHAR(100),
    registered_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE member_measurements (
    id SERIAL PRIMARY KEY,
    member_id INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
    measured_at DATE NOT NULL DEFAULT CURRENT_DATE,
    weight_kg NUMERIC(5, 2) CHECK (weight_kg > 0),
    height_cm NUMERIC(5, 1) CHECK (height_cm > 0),
    body_fat_pct NUMERIC(4, 1) CHECK (body_fat_pct BETWEEN 0 AND 100),
    notes TEXT
);

CREATE TABLE membership_plans (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    price NUMERIC(8, 2) NOT NULL CHECK (price >= 0),
    duration_days INTEGER NOT NULL CHECK (duration_days > 0),
    description TEXT,
    is_popular BOOLEAN NOT NULL DEFAULT FALSE,
    sort_order INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE plan_features (
    id SERIAL PRIMARY KEY,
    plan_id INTEGER NOT NULL REFERENCES membership_plans(id) ON DELETE CASCADE,
    feature VARCHAR(150) NOT NULL
);

CREATE TABLE memberships (
    id SERIAL PRIMARY KEY,
    member_id INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
    plan_id INTEGER NOT NULL REFERENCES membership_plans(id),
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'active'
        CHECK (status IN ('active', 'expired', 'frozen', 'cancelled')),
    CHECK (end_date >= start_date)
);

CREATE TABLE promotions (
    id SERIAL PRIMARY KEY,
    code VARCHAR(30) NOT NULL UNIQUE,
    description VARCHAR(200),
    discount_percent INTEGER NOT NULL CHECK (discount_percent BETWEEN 1 AND 100),
    valid_from DATE NOT NULL,
    valid_to DATE NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CHECK (valid_to >= valid_from)
);

CREATE TABLE payments (
    id SERIAL PRIMARY KEY,
    member_id INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
    membership_id INTEGER REFERENCES memberships(id) ON DELETE SET NULL,
    promotion_id INTEGER REFERENCES promotions(id) ON DELETE SET NULL,
    amount NUMERIC(8, 2) NOT NULL CHECK (amount >= 0),
    method VARCHAR(10) NOT NULL CHECK (method IN ('card', 'cash', 'online')),
    status VARCHAR(10) NOT NULL DEFAULT 'paid'
        CHECK (status IN ('paid', 'pending', 'refunded', 'failed')),
    paid_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE bookings (
    id SERIAL PRIMARY KEY,
    session_id INTEGER NOT NULL REFERENCES class_sessions(id) ON DELETE CASCADE,
    member_id INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
    status VARCHAR(10) NOT NULL DEFAULT 'booked'
        CHECK (status IN ('booked', 'cancelled', 'attended', 'no_show')),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    UNIQUE (session_id, member_id)
);

CREATE TABLE personal_sessions (
    id SERIAL PRIMARY KEY,
    coach_id INTEGER NOT NULL REFERENCES coaches(id),
    member_id INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
    start_at TIMESTAMP NOT NULL,
    end_at TIMESTAMP NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'booked'
        CHECK (status IN ('booked', 'cancelled', 'completed')),
    price NUMERIC(8, 2) NOT NULL CHECK (price >= 0),
    CHECK (end_at > start_at)
);

CREATE TABLE check_ins (
    id SERIAL PRIMARY KEY,
    member_id INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
    club_id INTEGER NOT NULL REFERENCES clubs(id),
    checked_in_at TIMESTAMP NOT NULL DEFAULT NOW(),
    checked_out_at TIMESTAMP,
    CHECK (checked_out_at IS NULL OR checked_out_at > checked_in_at)
);


CREATE TABLE equipment (
    id SERIAL PRIMARY KEY,
    hall_id INTEGER NOT NULL REFERENCES halls(id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1 CHECK (quantity >= 0),
    status VARCHAR(12) NOT NULL DEFAULT 'working'
        CHECK (status IN ('working', 'maintenance', 'retired')),
    image_url VARCHAR(255)
);

CREATE TABLE services (
    id SERIAL PRIMARY KEY,
    club_id INTEGER REFERENCES clubs(id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price NUMERIC(8, 2) NOT NULL CHECK (price >= 0),
    duration_min INTEGER CHECK (duration_min > 0),
    image_url VARCHAR(255)
);

CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    member_id INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
    coach_id INTEGER REFERENCES coaches(id) ON DELETE CASCADE,
    class_type_id INTEGER REFERENCES class_types(id) ON DELETE CASCADE,
    rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    is_approved BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    CHECK (coach_id IS NOT NULL OR class_type_id IS NOT NULL)
);

CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    author_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    title VARCHAR(200) NOT NULL,
    slug VARCHAR(200) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL DEFAULT 'News',
    summary VARCHAR(300),
    content TEXT NOT NULL,
    cover_url VARCHAR(255),
    is_published BOOLEAN NOT NULL DEFAULT FALSE,
    published_at TIMESTAMP
);

CREATE TABLE faq (
    id SERIAL PRIMARY KEY,
    question VARCHAR(250) NOT NULL,
    answer TEXT NOT NULL,
    sort_order INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE gallery_images (
    id SERIAL PRIMARY KEY,
    club_id INTEGER REFERENCES clubs(id) ON DELETE CASCADE,
    title VARCHAR(100),
    image_url VARCHAR(255) NOT NULL,
    category VARCHAR(50)
);

CREATE TABLE contact_messages (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    subject VARCHAR(150),
    message TEXT NOT NULL,
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE trial_requests (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(30),
    class_type_id INTEGER REFERENCES class_types(id) ON DELETE SET NULL,
    preferred_date DATE,
    status VARCHAR(10) NOT NULL DEFAULT 'new'
        CHECK (status IN ('new', 'contacted', 'completed', 'declined')),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE newsletter_subscribers (
    id SERIAL PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    subscribed_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_halls_club ON halls(club_id);
CREATE INDEX idx_schedule_coach ON class_schedule(coach_id);
CREATE INDEX idx_schedule_hall ON class_schedule(hall_id);
CREATE INDEX idx_schedule_type ON class_schedule(class_type_id);
CREATE INDEX idx_sessions_date ON class_sessions(session_date);
CREATE INDEX idx_memberships_member ON memberships(member_id);
CREATE INDEX idx_memberships_status ON memberships(status);
CREATE INDEX idx_payments_member ON payments(member_id);
CREATE INDEX idx_bookings_member ON bookings(member_id);
CREATE INDEX idx_bookings_session ON bookings(session_id);
CREATE INDEX idx_checkins_member ON check_ins(member_id);
CREATE INDEX idx_reviews_coach ON reviews(coach_id);
CREATE INDEX idx_posts_published ON posts(is_published, published_at);

CREATE VIEW v_weekly_schedule AS
SELECT
    s.id AS session_id,
    s.session_date,
    cs.day_of_week,
    cs.start_time,
    cs.duration_min,
    ct.name AS class_name,
    ct.level,
    t.first_name || ' ' || t.last_name AS coach,
    h.name AS hall,
    c.name AS club,
    cs.capacity,
    cs.capacity - COUNT(b.id) FILTER (WHERE b.status IN ('booked', 'attended')) AS spots_left
FROM class_sessions s
JOIN class_schedule cs ON cs.id = s.schedule_id
JOIN class_types ct ON ct.id = cs.class_type_id
JOIN coaches t ON t.id = cs.coach_id
JOIN halls h ON h.id = cs.hall_id
JOIN clubs c ON c.id = h.club_id
LEFT JOIN bookings b ON b.session_id = s.id
WHERE s.status = 'scheduled'
GROUP BY s.id, s.session_date, cs.day_of_week, cs.start_time, cs.duration_min,
         cs.capacity, ct.name, ct.level, t.first_name, t.last_name, h.name, c.name;

CREATE VIEW v_active_memberships AS
SELECT
    m.id AS member_id,
    m.first_name,
    m.last_name,
    p.name AS plan,
    ms.start_date,
    ms.end_date,
    ms.end_date - CURRENT_DATE AS days_left
FROM memberships ms
JOIN members m ON m.id = ms.member_id
JOIN membership_plans p ON p.id = ms.plan_id
WHERE ms.status = 'active' AND ms.end_date >= CURRENT_DATE;

CREATE VIEW v_coach_ratings AS
SELECT
    t.id,
    t.first_name,
    t.last_name,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    COUNT(r.id) AS reviews_count
FROM coaches t
LEFT JOIN reviews r ON r.coach_id = t.id AND r.is_approved
GROUP BY t.id, t.first_name, t.last_name;
