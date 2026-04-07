CREATE TABLE IF NOT EXISTS `fish_images` (
                                             `id` INT NOT NULL AUTO_INCREMENT,
                                             `file_name` VARCHAR(255) DEFAULT NULL,
    `fish_id` INT DEFAULT NULL,
    PRIMARY KEY (`id`),
    CONSTRAINT `FK_fish_images_fish` FOREIGN KEY (`fish_id`) REFERENCES `fish` (`id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO fish_images (file_name, fish_id)
SELECT image_file_name, id FROM fish WHERE image_file_name IS NOT NULL;

ALTER TABLE `fish` DROP COLUMN IF EXISTS `image_file_name`;