-- The core no longer has these outdoor PvP capture strings
DELETE FROM `acore_string_locale` WHERE `locale` = 'itIT' AND (`entry` BETWEEN 10001 AND 10048 OR `entry` = 10074);
