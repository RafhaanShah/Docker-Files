DROP EVENT IF EXISTS pricebuddy.prune_logs;
CREATE EVENT pricebuddy.prune_logs
ON SCHEDULE EVERY 6 HOUR
STARTS CURRENT_TIMESTAMP
DO DELETE FROM pricebuddy.log_messages WHERE created_at < NOW() - INTERVAL 6 HOUR;
