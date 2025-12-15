-- 初始化或更新 SMTP 配置到 infra_config 表
-- 这个脚本可以安全地多次执行

-- 注意：Hoppscotch 使用的表名是 "InfraConfig"（带引号的大小写敏感名称）
-- 字段名也使用驼峰命名法并需要用引号包围

-- 插入或更新 SMTP 配置
INSERT INTO "InfraConfig" ("id", "name", "value", "isEncrypted", "createdOn", "updatedOn") VALUES
  ('mailer_smtp_enable', 'MAILER_SMTP_ENABLE', 'true', false, NOW(), NOW()),
  ('mailer_smtp_url', 'MAILER_SMTP_URL', 'smtp://mailcatcher:1025', false, NOW(), NOW()),
  ('mailer_address_from', 'MAILER_ADDRESS_FROM', 'noreply@example.com', false, NOW(), NOW()),
  ('mailer_smtp_host', 'MAILER_SMTP_HOST', 'mailcatcher', false, NOW(), NOW()),
  ('mailer_smtp_port', 'MAILER_SMTP_PORT', '1025', false, NOW(), NOW()),
  ('mailer_smtp_secure', 'MAILER_SMTP_SECURE', 'false', false, NOW(), NOW()),
  ('mailer_smtp_user', 'MAILER_SMTP_USER', '', false, NOW(), NOW()),
  ('mailer_smtp_password', 'MAILER_SMTP_PASSWORD', '', true, NOW(), NOW()),
  ('mailer_tls_reject_unauthorized', 'MAILER_TLS_REJECT_UNAUTHORIZED', 'false', false, NOW(), NOW())
ON CONFLICT ("name") DO UPDATE SET
  "value" = EXCLUDED."value",
  "isEncrypted" = EXCLUDED."isEncrypted",
  "updatedOn" = NOW();

-- 验证配置是否正确插入
SELECT "name", "value" FROM "InfraConfig" WHERE "name" LIKE '%MAILER%';
