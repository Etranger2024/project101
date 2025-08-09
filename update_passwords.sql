-- 更新Turing Mall管理员密码
-- 使用BCrypt加密的新密码

-- admin用户密码: admin123
-- BCrypt hash: $2a$10$7BIbYMKl3iJfKFOjKW.Lp.Ic6Xb1ZQVrjNQ3bF3e8o8kY2BpCdSdC

-- test用户密码: test123  
-- BCrypt hash: $2a$10$bL4nYgPfV7mKZgN0.pX4OuK4S6mD8nLJ3cZaR5wQ9oP2fG7hE1iVm

-- 更新admin用户
UPDATE ums_admin 
SET password = '$2a$10$7BIbYMKl3iJfKFOjKW.Lp.Ic6Xb1ZQVrjNQ3bF3e8o8kY2BpCdSdC',
    nick_name = 'Administrator',
    note = 'System Administrator',
    email = 'admin@turingmall.com'
WHERE username = 'admin';

-- 更新test用户  
UPDATE ums_admin 
SET password = '$2a$10$bL4nYgPfV7mKZgN0.pX4OuK4S6mD8nLJ3cZaR5wQ9oP2fG7hE1iVm',
    nick_name = 'Test User',
    note = 'Test Account', 
    email = 'test@turingmall.com'
WHERE username = 'test';

-- 更新其他用户为禁用状态
UPDATE ums_admin 
SET status = 0 
WHERE username IN ('macro', 'productAdmin', 'orderAdmin', 'test123', 'test256', 'test1267');

-- 查看更新结果
SELECT id, username, nick_name, email, status, create_time 
FROM ums_admin 
WHERE username IN ('admin', 'test'); 