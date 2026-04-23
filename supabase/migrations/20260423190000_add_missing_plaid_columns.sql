-- Fix: Add missing Plaid columns (Issue #844)

ALTER TABLE public.user_financial_data
ADD COLUMN IF NOT EXISTS plaid_access_token TEXT,
ADD COLUMN IF NOT EXISTS identity_data JSONB,
ADD COLUMN IF NOT EXISTS auth_numbers JSONB,
ADD COLUMN IF NOT EXISTS identity_match JSONB;