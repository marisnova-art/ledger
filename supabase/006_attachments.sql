-- Attachments (receipt photos and files such as PDF / Word / Excel / HWP) on transactions and recurring items.
-- Each entry: {path, name, type, size}. Old single photos stay in v2_transactions.receipt_path and are shown with them.
-- Touches only v2 objects.
alter table public.v2_transactions add column if not exists attachments jsonb not null default '[]'::jsonb;
alter table public.v2_recurring add column if not exists attachments jsonb not null default '[]'::jsonb;
update storage.buckets set file_size_limit = 10485760, allowed_mime_types = array[
  'image/jpeg','image/png','image/webp','image/heic','image/heif','image/gif',
  'application/pdf','text/plain','text/csv',
  'application/msword','application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  'application/vnd.ms-excel','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  'application/vnd.ms-powerpoint','application/vnd.openxmlformats-officedocument.presentationml.presentation',
  'application/x-hwp','application/haansofthwp','application/vnd.hancom.hwp','application/vnd.hancom.hwpx','application/hwp+zip',
  'application/zip','application/octet-stream'
] where id = 'v2-receipts';
