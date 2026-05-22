-- Create Restaurant table
CREATE TABLE IF NOT EXISTS Restaurant (
    Name TEXT,
    Neighborhood TEXT,
    Cuisine TEXT,
    Review TEXT,
    Price TEXT,
    Health TEXT
);

-- Insert data
INSERT INTO Restaurant (Name, Neighborhood, Cuisine, Review, Price, Health) VALUES
('Peter', 'Brooklyn', 'Steak', '4.4', '$$$$', 'A'),
('Jongro', 'Midtown', 'Korean BBQ', '3.5', '$$', 'A'),
('Pocha', 'Midtown', 'Pizza', '4.0', '$$$', 'B'),
('Sammich', 'Chinatown', 'Chinese', '3.9', '$', 'A'),
('Dirty Candy', 'Downtown', 'Italian', '4.6', '$$', ''),
('Mighty Quinns', 'Brooklyn', 'Italian', '4.2', '$$$', 'A'),
('Golden Unicorn', 'Queens', 'Chinese', '3.9', '$', 'A'),
('Minca', 'Downtown', 'American', '4.6', '$$$', ''),
('Marea', 'Brooklyn', 'Italian', '4.2', '$$$', 'A');

-- 1) Distinct neighborhoods
SELECT DISTINCT Neighborhood 
FROM Restaurant;

-- 2) Distinct cuisine types
SELECT DISTINCT Cuisine
FROM Restaurant;

-- 3) Chinese takeout options
SELECT *
FROM Restaurant
WHERE Cuisine = 'Chinese';

-- 4) Restaurants with a review of 4.0 or higher
SELECT *
FROM Restaurant
WHERE Review >= 4.0;

-- 5) Italian restaurant with $$ to $$$ price range
SELECT *
FROM Restaurant
WHERE Cuisine = 'Italian'
    AND Price IN ('$$', '$$$');

-- 6) Restaurants with exactly $$$
SELECT *
FROM Restaurant
WHERE Price = '$$$';

-- 7) Restaurant name contains 'Candy'
SELECT *
FROM Restaurant
WHERE Name LIKE '%Candy%';

-- 8) Restaurant in Midtown, Downtown, or Chinatown
SELECT *
FROM Restaurant
WHERE Neighborhood IN ('Midtown', 'Downtown', 'Chinatown');

-- 9) Health grade pending (empty value)
SELECT *
FROM Restaurant
WHERE Health = '' OR Health IS NULL;

-- 10) Top 4 restaurants based on reviews
SELECT *
FROM Restaurant
ORDER BY Review DESC
LIMIT 4;
