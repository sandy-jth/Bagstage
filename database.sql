
-- ==========================================
-- Bagstage - Database Setup
-- Full-stack vintage bag e-commerce project
-- ==========================================

CREATE DATABASE bagstage
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE bagstage;

-- ==========================================
-- 1. Brands table
-- ==========================================

CREATE TABLE brands (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB;

-- ==========================================
-- 2. Products table
-- ==========================================

CREATE TABLE products (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    brand_id INT NOT NULL,
    category VARCHAR(50) NOT NULL,
    price INT NOT NULL,
    item_condition VARCHAR(50) DEFAULT NULL,
    description TEXT DEFAULT NULL,
    image VARCHAR(266) DEFAULT NULL,
    color VARCHAR(50) DEFAULT NULL,

    PRIMARY KEY (id),

    CONSTRAINT fk_product_brand
        FOREIGN KEY (brand_id) REFERENCES brands(id)
) ENGINE=InnoDB;

-- ==========================================
-- 3. Users table
-- ==========================================

CREATE TABLE users (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'user',

    PRIMARY KEY (id),
    UNIQUE KEY (email)
) ENGINE=InnoDB;

-- ==========================================
-- 4. Favorites table
-- ==========================================

CREATE TABLE favorites (
    user_id INT NOT NULL,
    product_id INT NOT NULL,

    PRIMARY KEY (user_id, product_id),

    CONSTRAINT fk_favorite_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_favorite_product
        FOREIGN KEY (product_id) REFERENCES products(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- ==========================================
-- 5. Sample brands
-- ==========================================

INSERT INTO brands (id, name) VALUES
(1, 'Gucci'),
(2, 'Chanel'),
(3, 'Louis Vuitton'),
(4, 'Dior'),
(5, 'Hermès');

-- ==========================================
-- 6. Sample products
-- ==========================================

INSERT INTO products
    (id, name, brand_id, category, price,
     item_condition, description, image, color)
VALUES
(
    11,
    'Vintage Chanel Classic Bag',
    2,
    'handbag',
    2450,
    'Very good',
    'A vintage Chanel handbag in very good condition.',
    'images/chanel-mini.png',
    'Beige'
),
(
    12,
    'Gucci Canvas Weekend Bag',
    1,
    'weekend bag',
    1250,
    'Good',
    'A classic Gucci canvas weekend bag with a spacious interior.',
    'images/weekend-bag-gucci.png',
    'Brown'
),
(
    13,
    'Dior Mini Evening Clutch',
    4,
    'clutches',
    950,
    'Excellent',
    'A compact Dior clutch suitable for evening occasions.',
    'images/dior-mini.png',
    'Brown'
),
(
    14,
    'Hermès Leather Shopper',
    5,
    'shopper',
    3200,
    'Very good',
    'A spacious Hermès leather shopper with a timeless design.',
    'images/leather-hermes.png',
    'Brown'
),
(
    15,
    'Louis Vuitton City Backpack',
    3,
    'backpack',
    1650,
    'Good',
    'A practical Louis Vuitton backpack suitable for everyday use.',
    'images/louis-vuitton-city.png',
    'Brown'
),
(
    16,
    'Chanel Quilted Mini Clutch',
    2,
    'clutches',
    1850,
    'Excellent',
    'A small quilted Chanel clutch with an elegant design.',
    'images/chanel-mini.png',
    'White'
),
(
    17,
    'Gucci Vintage Shoulder Bag',
    1,
    'handbag',
    1100,
    'Good',
    'A vintage Gucci shoulder bag with a classic silhouette.',
    'images/gucci-vintage.png',
    'Brown'
),
(
    18,
    'Dior Travel Weekend Bag',
    4,
    'weekend bag',
    1750,
    'Very good',
    'A spacious Dior weekend bag designed for short trips.',
    'images/dior-weekend.png',
    'Brown'
),
(
    19,
    'Hermès Classic Day Shopper',
    5,
    'shopper',
    2800,
    'Very good',
    'A classic Hermès shopper with a spacious everyday design.',
    'images/hermes.jpg',
    'Black'
),
(
    20,
    'Louis Vuitton Monogram Backpack',
    3,
    'backpack',
    1900,
    'Excellent',
    'A Louis Vuitton monogram backpack in excellent condition.',
    'images/louis-vuitton.jpg',
    'Brown'
);

-- User accounts and favorites are intentionally
-- excluded to protect personal information.
