-- Dummy data inserts for development / testing
-- 20 PG entries
-- 20 PG entries (no explicit IDs; let the DB assign identities)
INSERT INTO PG_DETAILS (PG_NAME, LOCATION, SHARING_TYPE, PRICE, OWNER_NAME, OWNER_EMAIL, OWNER_PHONE, DESCRIPTION) VALUES
  ('Sunny PG', 'Downtown', 'Single', 5000.0, 'Alice', 'alice@example.com', '1234567890', 'Clean and spacious'),
  ('Cozy PG', 'Uptown', 'Shared', 3500.0, 'Bob', 'bob@example.com', '0987654321', 'Affordable and friendly'),
  ('Green Villa PG', 'Suburb', 'Single', 4500.0, 'Carl', 'carl@example.com', '1112223333', 'Quiet neighborhood'),
  ('Metro PG', 'Near Metro', 'Shared', 3000.0, 'Diana', 'diana@example.com', '2223334444', 'Close to transit'),
  ('Riverside PG', 'Riverside', 'Single', 5200.0, 'Eve', 'eve@example.com', '3334445555', 'Nice view'),
  ('Hilltop PG', 'Hills', 'Shared', 2800.0, 'Frank', 'frank@example.com', '4445556666', 'Cool breeze'),
  ('Campus PG', 'Near University', 'Shared', 2500.0, 'Grace', 'grace@example.com', '5556667777', 'Student friendly'),
  ('Central PG', 'City Center', 'Single', 6000.0, 'Hank', 'hank@example.com', '6667778888', 'Premium location'),
  ('Budget PG', 'East Side', 'Shared', 2000.0, 'Ivy', 'ivy@example.com', '7778889999', 'Very affordable'),
  ('Luxury PG', 'West End', 'Single', 8500.0, 'Jack', 'jack@example.com', '8889990000', 'Luxury amenities'),
  ('Friendly PG', 'North End', 'Shared', 3200.0, 'Katy', 'katy@example.com', '9990001111', 'Friendly owner'),
  ('Quiet Corner PG', 'South End', 'Single', 4100.0, 'Leo', 'leo@example.com', '0001112222', 'Peaceful surroundings'),
  ('Studio PG', 'Downtown', 'Single', 4700.0, 'Mona', 'mona@example.com', '1113335555', 'Compact studio rooms'),
  ('Heritage PG', 'Old Town', 'Shared', 3600.0, 'Nate', 'nate@example.com', '2224446666', 'Historic building charm'),
  ('Seaside PG', 'Beach Area', 'Shared', 3900.0, 'Olga', 'olga@example.com', '3335557777', 'Sea breeze'),
  ('Tech Park PG', 'Business District', 'Single', 7000.0, 'Paul', 'paul@example.com', '4446668888', 'Ideal for professionals'),
  ('Garden PG', 'Green Area', 'Shared', 3300.0, 'Quinn', 'quinn@example.com', '5557779999', 'Garden access'),
  ('Station PG', 'Near Station', 'Shared', 2900.0, 'Rita', 'rita@example.com', '6668880000', 'Very well connected'),
  ('Palace PG', 'Uptown', 'Single', 9200.0, 'Sam', 'sam@example.com', '7779991111', 'High end stay'),
  ('Comfort PG', 'Midtown', 'Shared', 3400.0, 'Tina', 'tina@example.com', '8880002222', 'Comfortable rooms');

-- Insert comments using PG name lookup so we don't need explicit PG IDs
INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'John', 'Great place!', id FROM PG_DETAILS WHERE PG_NAME = 'Sunny PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Emma', 'Very clean and accommodating.', id FROM PG_DETAILS WHERE PG_NAME = 'Sunny PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'David', 'Good value for money.', id FROM PG_DETAILS WHERE PG_NAME = 'Cozy PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Sara', 'Loved the location.', id FROM PG_DETAILS WHERE PG_NAME = 'Green Villa PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Mike', 'Owner is friendly.', id FROM PG_DETAILS WHERE PG_NAME = 'Metro PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Nina', 'Spacious rooms.', id FROM PG_DETAILS WHERE PG_NAME = 'Riverside PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Omar', 'Useful for students.', id FROM PG_DETAILS WHERE PG_NAME = 'Campus PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Priya', 'A bit pricey but worth it.', id FROM PG_DETAILS WHERE PG_NAME = 'Central PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Ray', 'Perfect for short stays.', id FROM PG_DETAILS WHERE PG_NAME = 'Budget PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Sia', 'Excellent amenities.', id FROM PG_DETAILS WHERE PG_NAME = 'Luxury PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Uma', 'Quiet and clean.', id FROM PG_DETAILS WHERE PG_NAME = 'Friendly PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Vik', 'Close to office.', id FROM PG_DETAILS WHERE PG_NAME = 'Tech Park PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Wes', 'Lovely garden.', id FROM PG_DETAILS WHERE PG_NAME = 'Garden PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Xena', 'Great sea view.', id FROM PG_DETAILS WHERE PG_NAME = 'Seaside PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Yuri', 'Convenient transit access.', id FROM PG_DETAILS WHERE PG_NAME = 'Station PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Zoe', 'Highly recommended.', id FROM PG_DETAILS WHERE PG_NAME = 'Palace PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Liam', 'Comfortable stay for months.', id FROM PG_DETAILS WHERE PG_NAME = 'Comfort PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Maya', 'Responsive owner.', id FROM PG_DETAILS WHERE PG_NAME = 'Hilltop PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Noah', 'Nice neighborhood.', id FROM PG_DETAILS WHERE PG_NAME = 'Quiet Corner PG';

INSERT INTO PG_COMMENT (USER_NAME, COMMENT, PG_ID)
  SELECT 'Olive', 'Good for working professionals.', id FROM PG_DETAILS WHERE PG_NAME = 'Tech Park PG';


