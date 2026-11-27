INSERT INTO users (email, password_hash, role) VALUES
    ('admin@fitclub.com',   'placeholder_hash', 'admin'),
    ('olena@fitclub.com',   'placeholder_hash', 'coach'),
    ('maksym@fitclub.com',  'placeholder_hash', 'coach'),
    ('iryna@fitclub.com',   'placeholder_hash', 'coach'),
    ('dmytro@fitclub.com',  'placeholder_hash', 'coach'),
    ('anna@example.com',    'placeholder_hash', 'member'),
    ('ivan@example.com',    'placeholder_hash', 'member'),
    ('sofia@example.com',   'placeholder_hash', 'member'),
    ('andrii@example.com',  'placeholder_hash', 'member');

INSERT INTO clubs (name, address, city, phone, email, opening_hours, latitude, longitude) VALUES
    ('FitClub Downtown', '12 Central Street', 'Kyiv', '+380441234567', 'downtown@fitclub.com', 'Mon-Fri 06:00-23:00, Sat-Sun 08:00-21:00', 50.450100, 30.523400),
    ('FitClub Riverside', '5 River Avenue',   'Kyiv', '+380441234568', 'riverside@fitclub.com', 'Mon-Fri 07:00-22:00, Sat-Sun 09:00-20:00', 50.468200, 30.590100);

INSERT INTO halls (club_id, name, capacity, description) VALUES
    (1, 'Main Gym',         40, 'Free weights, machines and power racks'),
    (1, 'Yoga Studio',      15, 'Quiet studio with natural light and wooden floor'),
    (1, 'Cardio Zone',      25, 'Treadmills, bikes, rowers and ellipticals'),
    (2, 'Functional Area',  20, 'Open space for CrossFit and functional training'),
    (2, 'Group Studio',     25, 'Mirrored studio for group classes and boxing');

INSERT INTO specialties (name) VALUES
    ('Yoga'), ('Strength training'), ('Cardio'), ('Pilates'),
    ('Boxing'), ('CrossFit'), ('Nutrition'), ('Stretching');

INSERT INTO coaches (user_id, first_name, last_name, bio, photo_url, experience_years, hired_at) VALUES
    (2, 'Olena',  'Kovalenko',   'Certified yoga and pilates instructor who helps beginners find balance and flexibility.', '/static/images/coaches/olena.jpg', 8, '2019-03-01'),
    (3, 'Maksym', 'Petrenko',    'Former powerlifter. Builds strength programs for every level.',                         '/static/images/coaches/maksym.jpg', 10, '2018-06-15'),
    (4, 'Iryna',  'Shevchenko',  'Cardio and HIIT specialist focused on endurance and fat loss.',                         '/static/images/coaches/iryna.jpg', 6, '2020-09-01'),
    (5, 'Dmytro', 'Bondarenko',  'Boxing coach and amateur competitor. Teaches technique first, power second.',           '/static/images/coaches/dmytro.jpg', 7, '2021-01-10');

INSERT INTO coach_specialties (coach_id, specialty_id) VALUES
    (1, 1), (1, 4), (1, 8),
    (2, 2), (2, 6),
    (3, 3), (3, 6),
    (4, 5), (4, 3);

INSERT INTO coach_certifications (coach_id, title, issuer, year) VALUES
    (1, 'Yoga Alliance RYT-200', 'Yoga Alliance', 2017),
    (1, 'Pilates Mat Instructor', 'Balanced Body', 2019),
    (2, 'Certified Strength and Conditioning Specialist', 'NSCA', 2016),
    (3, 'Group Fitness Instructor', 'ACE', 2018),
    (4, 'Boxing Coach Level 2', 'National Boxing Federation', 2020);

INSERT INTO class_types (name, description, level, intensity, image_url) VALUES
    ('Morning Yoga',         'Gentle flow to wake up the body and calm the mind.',            'All levels',   2, '/static/images/classes/yoga.jpg'),
    ('Powerlifting Basics',  'Learn squat, bench press and deadlift with safe technique.',    'Beginner',     4, '/static/images/classes/powerlifting.jpg'),
    ('HIIT Cardio',          'High-intensity intervals to burn calories and build stamina.',  'Intermediate', 5, '/static/images/classes/hiit.jpg'),
    ('Pilates Core',         'Core strength, posture and controlled movement.',               'All levels',   3, '/static/images/classes/pilates.jpg'),
    ('Boxing Fundamentals',  'Stance, punches and footwork with bag and pad work.',           'Beginner',     4, '/static/images/classes/boxing.jpg'),
    ('CrossFit WOD',         'Workout of the day: mixed strength and conditioning.',          'Advanced',     5, '/static/images/classes/crossfit.jpg'),
    ('Stretch and Recovery', 'Slow stretching and mobility to recover after training.',       'All levels',   1, '/static/images/classes/stretch.jpg');

INSERT INTO class_schedule (class_type_id, coach_id, hall_id, day_of_week, start_time, duration_min, capacity) VALUES
    (1, 1, 2, 'Monday',    '08:00', 60, 15),
    (2, 2, 1, 'Wednesday', '18:30', 90, 12),
    (3, 3, 3, 'Friday',    '19:00', 45, 20),
    (4, 1, 2, 'Tuesday',   '09:30', 55, 15),
    (5, 4, 5, 'Thursday',  '19:00', 60, 16),
    (6, 2, 4, 'Saturday',  '10:00', 60, 14),
    (7, 1, 2, 'Sunday',    '11:00', 45, 15),
    (3, 3, 3, 'Tuesday',   '07:30', 45, 20);

INSERT INTO class_sessions (schedule_id, session_date) VALUES
    (1, '2026-10-19'),
    (4, '2026-10-20'),
    (8, '2026-10-20'),
    (2, '2026-10-21'),
    (5, '2026-10-22'),
    (3, '2026-10-23'),
    (6, '2026-10-24'),
    (7, '2026-10-25');

INSERT INTO members (user_id, home_club_id, first_name, last_name, phone, birth_date, gender, emergency_contact) VALUES
    (6, 1, 'Anna',   'Melnyk',     '+380501112233', '1998-04-12', 'female', 'Oksana Melnyk +380671112233'),
    (7, 1, 'Ivan',   'Bondar',     '+380631112233', '1991-09-30', 'male',   'Petro Bondar +380931112233'),
    (8, 2, 'Sofia',  'Tkachenko',  '+380971112233', '2000-01-25', 'female', 'Maria Tkachenko +380501119999'),
    (9, 2, 'Andrii', 'Lysenko',    '+380661112233', '1987-12-05', 'male',   'Olha Lysenko +380631119999');

INSERT INTO member_measurements (member_id, measured_at, weight_kg, height_cm, body_fat_pct, notes) VALUES
    (1, '2026-09-01', 62.5, 168.0, 24.0, 'Starting measurements'),
    (1, '2026-10-01', 61.2, 168.0, 22.8, 'Good progress'),
    (2, '2026-09-15', 84.0, 180.0, 19.5, 'Strength goal'),
    (3, '2026-08-01', 58.0, 165.0, 23.0, NULL);

INSERT INTO membership_plans (name, price, duration_days, description, is_popular, sort_order) VALUES
    ('Day Pass',  150,   1,   'One day of access to the gym',                    FALSE, 1),
    ('Monthly',   800,   30,  'Unlimited gym access for one month',              FALSE, 2),
    ('Quarterly', 2100,  90,  'Gym access and group classes for three months',   TRUE,  3),
    ('Yearly',    7500,  365, 'Full access to both clubs and all classes',       FALSE, 4);

INSERT INTO plan_features (plan_id, feature) VALUES
    (1, 'Gym access for one day'),
    (1, 'Locker room and shower'),
    (2, 'Unlimited gym access'),
    (2, 'Locker room and shower'),
    (3, 'Unlimited gym access'),
    (3, 'Group classes included'),
    (3, 'One free fitness assessment'),
    (4, 'Access to both clubs'),
    (4, 'All group classes included'),
    (4, '2 personal training sessions'),
    (4, 'Guest passes (4 per year)');

INSERT INTO memberships (member_id, plan_id, start_date, end_date, status) VALUES
    (1, 2, '2026-10-01', '2026-10-31', 'active'),
    (2, 4, '2026-09-15', '2027-09-15', 'active'),
    (3, 3, '2026-08-01', '2026-10-30', 'active'),
    (4, 2, '2026-08-01', '2026-08-31', 'expired');

INSERT INTO promotions (code, description, discount_percent, valid_from, valid_to) VALUES
    ('WELCOME10', '10% off for new members',        10, '2026-01-01', '2026-12-31'),
    ('AUTUMN15',  'Autumn special: 15% off yearly', 15, '2026-09-01', '2026-11-30');

INSERT INTO payments (member_id, membership_id, promotion_id, amount, method, status, paid_at) VALUES
    (1, 1, NULL, 800.00,  'card',   'paid', '2026-10-01 10:15'),
    (2, 2, NULL, 7500.00, 'online', 'paid', '2026-09-15 12:40'),
    (3, 3, 1,    1890.00, 'card',   'paid', '2026-08-01 09:05'),
    (4, 4, NULL, 800.00,  'cash',   'paid', '2026-08-01 18:20');

INSERT INTO bookings (session_id, member_id, status) VALUES
    (1, 1, 'booked'),
    (6, 1, 'booked'),
    (4, 2, 'booked'),
    (5, 2, 'booked'),
    (2, 3, 'booked'),
    (7, 3, 'booked'),
    (3, 3, 'cancelled');

INSERT INTO personal_sessions (coach_id, member_id, start_at, end_at, status, price) VALUES
    (2, 2, '2026-10-20 17:00', '2026-10-20 18:00', 'booked',    600),
    (1, 1, '2026-10-22 08:00', '2026-10-22 09:00', 'booked',    500),
    (4, 3, '2026-10-12 19:00', '2026-10-12 20:00', 'completed', 550);

INSERT INTO check_ins (member_id, club_id, checked_in_at, checked_out_at) VALUES
    (1, 1, '2026-10-14 08:05', '2026-10-14 09:20'),
    (2, 1, '2026-10-14 18:30', '2026-10-14 20:10'),
    (3, 2, '2026-10-15 19:00', '2026-10-15 20:15'),
    (1, 1, '2026-10-16 08:00', NULL);

INSERT INTO equipment (hall_id, name, category, quantity, status, image_url) VALUES
    (1, 'Power Rack',        'Strength', 6,  'working',     '/static/images/equipment/rack.jpg'),
    (1, 'Adjustable Dumbbells', 'Strength', 20, 'working',  '/static/images/equipment/dumbbells.jpg'),
    (1, 'Leg Press Machine', 'Strength', 2,  'maintenance', NULL),
    (2, 'Yoga Mats',         'Accessories', 30, 'working',  NULL),
    (3, 'Treadmill',         'Cardio',   10, 'working',     '/static/images/equipment/treadmill.jpg'),
    (3, 'Rowing Machine',    'Cardio',   5,  'working',     NULL),
    (4, 'Kettlebells',       'Functional', 24, 'working',   NULL),
    (5, 'Punching Bags',     'Boxing',   8,  'working',     NULL);

INSERT INTO services (club_id, name, description, price, duration_min, image_url) VALUES
    (1, 'Personal Training',     'One-on-one session with a certified coach.', 600, 60, '/static/images/services/personal.jpg'),
    (1, 'Sports Massage',        'Deep tissue massage for muscle recovery.',     700, 50, NULL),
    (1, 'Nutrition Consultation','Personal meal plan and nutrition advice.',     500, 45, NULL),
    (2, 'Sauna',                 'Finnish sauna session.',                       200, 30, NULL),
    (2, 'Fitness Assessment',    'Body measurements and fitness level test.',    300, 40, NULL);

INSERT INTO reviews (member_id, coach_id, class_type_id, rating, comment, is_approved) VALUES
    (1, 1,    NULL, 5, 'Olena is patient and explains every pose. Highly recommend.', TRUE),
    (2, 2,    NULL, 5, 'Maksym fixed my squat technique in two sessions.',            TRUE),
    (3, NULL, 3,    4, 'Tough but fun class. Great energy.',                           TRUE),
    (1, NULL, 1,    5, 'Perfect way to start the week.',                               TRUE),
    (3, 4,    NULL, 4, 'Good boxing basics, friendly atmosphere.',                     FALSE);

INSERT INTO posts (author_id, title, slug, category, summary, content, cover_url, is_published, published_at) VALUES
    (1, 'New Riverside Club Is Open', 'new-riverside-club-open', 'News',
        'Our second club has opened its doors.',
        'We are happy to announce that FitClub Riverside is now open. Come and try our new Functional Area and Group Studio.',
        '/static/images/posts/riverside.jpg', TRUE, '2026-09-01 10:00'),
    (1, '5 Tips for Your First Week at the Gym', 'first-week-at-the-gym', 'Tips',
        'Start strong without burning out.',
        'Set a simple plan, warm up properly, focus on technique, rest between workouts and drink water.',
        NULL, TRUE, '2026-09-20 09:00'),
    (1, 'Autumn Promotion', 'autumn-promotion', 'Promotions',
        'Get 15% off yearly memberships.',
        'Use code AUTUMN15 before the end of November.',
        NULL, TRUE, '2026-10-01 08:00');

INSERT INTO faq (question, answer, sort_order) VALUES
    ('Do I need to book classes in advance?', 'Yes, spots are limited. Book through the schedule page.', 1),
    ('Can I freeze my membership?', 'Yes, you can freeze it for up to 30 days per year.', 2),
    ('Is there a trial class?', 'Yes, your first class is free. Fill in the trial request form.', 3),
    ('What should I bring?', 'Sports clothes, indoor shoes, a towel and a bottle of water.', 4),
    ('Can I use both clubs?', 'The Yearly plan includes both clubs. Other plans cover your home club.', 5);

INSERT INTO gallery_images (club_id, title, image_url, category) VALUES
    (1, 'Main Gym',      '/static/images/gallery/main-gym.jpg',   'Gym'),
    (1, 'Yoga Studio',   '/static/images/gallery/yoga.jpg',       'Studio'),
    (2, 'Functional Area','/static/images/gallery/functional.jpg','Gym'),
    (2, 'Group Studio',  '/static/images/gallery/group.jpg',      'Studio');

INSERT INTO contact_messages (name, email, subject, message, is_read) VALUES
    ('Oleh Savchenko', 'oleh@example.com', 'Parking', 'Do you have parking near the Downtown club?', TRUE),
    ('Kateryna Hnatiuk', 'kate@example.com', 'Corporate plans', 'Do you offer discounts for companies?', FALSE);

INSERT INTO trial_requests (name, email, phone, class_type_id, preferred_date, status) VALUES
    ('Maria Kravets', 'maria@example.com', '+380501234000', 1, '2026-10-26', 'new'),
    ('Taras Moroz',   'taras@example.com', '+380631234000', 5, '2026-10-29', 'contacted');

INSERT INTO newsletter_subscribers (email) VALUES
    ('anna@example.com'),
    ('oleh@example.com'),
    ('news@example.com');
