-- =========================
-- 1. CREATE DATABASE
-- =========================

CREATE DATABASE blog_db;
USE blog_db;

-- =========================
-- 2. TABLE: user
-- =========================

CREATE TABLE user (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL
);

-- =========================
-- 3. TABLE: category
-- =========================

CREATE TABLE category (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL
);

-- =========================
-- 4. TABLE: post
-- =========================

CREATE TABLE post (
  post_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  content TEXT NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

  user_id INT NOT NULL,
  category_id INT NOT NULL,

  FOREIGN KEY (user_id) REFERENCES user(user_id)
    ON DELETE CASCADE,

  FOREIGN KEY (category_id) REFERENCES category(category_id)
    ON DELETE CASCADE
);

-- =========================
-- 5. TABLE: comment
-- =========================

CREATE TABLE comment (
  comment_id INT AUTO_INCREMENT PRIMARY KEY,
  content TEXT NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

  user_id INT NOT NULL,
  post_id INT NOT NULL,

  FOREIGN KEY (user_id) REFERENCES user(user_id)
    ON DELETE CASCADE,

  FOREIGN KEY (post_id) REFERENCES post(post_id)
    ON DELETE CASCADE
);

-- =========================
-- 6. INSERT TEST DATA
-- =========================

INSERT INTO user (full_name, email, password)
VALUES ('Youssef El Amrani', 'youssef@gmail.com', 'hashedpassword');

INSERT INTO category (name)
VALUES ('Tech'), ('Design');

INSERT INTO post (title, content, user_id, category_id)
VALUES ('My first post', 'This is my first blog post', 1, 1);

INSERT INTO comment (content, user_id, post_id)
VALUES ('Great article!', 1, 1);