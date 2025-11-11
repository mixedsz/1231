-- Admin Jail Table
CREATE TABLE IF NOT EXISTS `adminjail` (
    `id` VARCHAR(100) NOT NULL,
    `reason` TEXT NOT NULL,
    `jail_time` INT NOT NULL,
    `admin_name` VARCHAR(100) NOT NULL,
    `firstname` VARCHAR(50) DEFAULT NULL,
    `lastname` VARCHAR(50) DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Character Kill Table
CREATE TABLE IF NOT EXISTS `character_kill` (
    `id` VARCHAR(100) NOT NULL,
    `firstname` VARCHAR(50) DEFAULT NULL,
    `lastname` VARCHAR(50) DEFAULT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;