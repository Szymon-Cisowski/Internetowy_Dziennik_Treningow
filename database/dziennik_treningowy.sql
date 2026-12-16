CREATE TABLE users (
  id int(11) NOT NULL AUTO_INCREMENT,
  login varchar(50) NOT NULL UNIQUE,
  password varchar(255) NOT NULL,
  role varchar(20) NOT NULL DEFAULT 'user',
  created datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE categories (
  id int(11) NOT NULL AUTO_INCREMENT,
  name varchar(100) NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE exercises (
  id int(11) NOT NULL AUTO_INCREMENT,
  category_id int(11) NOT NULL,
  name varchar(100) NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_exercises_category FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE workouts (
  id int(11) NOT NULL AUTO_INCREMENT,
  user_id int(11) NOT NULL,
  trainer_id int(11) DEFAULT NULL,
  title varchar(150) NOT NULL,
  workout_date datetime NOT NULL,
  status varchar(20) NOT NULL DEFAULT 'planowany',
  trainer_notes varchar(500) DEFAULT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_workouts_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE,
  CONSTRAINT fk_workouts_trainer FOREIGN KEY (trainer_id) REFERENCES users (id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE workout_items (
  id int(11) NOT NULL AUTO_INCREMENT,
  workout_id int(11) NOT NULL,
  exercise_id int(11) NOT NULL,
  sets int(11) NOT NULL DEFAULT 3,
  reps int(11) NOT NULL DEFAULT 10,
  weight_kg decimal(6,2) NOT NULL DEFAULT 0.00,
  is_done tinyint(1) NOT NULL DEFAULT 0,
  client_notes varchar(500) DEFAULT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_items_workout FOREIGN KEY (workout_id) REFERENCES workouts (id) ON DELETE CASCADE,
  CONSTRAINT fk_items_exercise FOREIGN KEY (exercise_id) REFERENCES exercises (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Przykładowe kategorie i ćwiczenia na start
INSERT INTO categories (name) VALUES ('Klatka piersiowa'), ('Nogi'), ('Plecy'), ('Cardio');

INSERT INTO exercises (category_id, name) VALUES
(1, 'Wyciskanie sztangi na ławce płaskiej'),
(1, 'Pompki klasyczne'),
(2, 'Przysiad ze sztangą'),
(2, 'Wykroki z hantlami'),
(3, 'Podciąganie na drążku'),
(3, 'Wiosłowanie sztangą'),
(4, 'Bieg na bieżni'),
(4, 'Rower stacjonarny');
