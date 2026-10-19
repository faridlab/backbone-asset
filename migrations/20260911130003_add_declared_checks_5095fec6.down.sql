-- Down: drop the declared rule constraints for assets module
ALTER TABLE IF EXISTS asset.asset_depreciation_entries DROP CONSTRAINT IF EXISTS ck_asset_depreciation_entries_accumulate_3ad9b496__non_negative;
ALTER TABLE IF EXISTS asset.asset_depreciation_entries DROP CONSTRAINT IF EXISTS ck_asset_depreciation_entries_depreciati_0608820d__non_negative;
ALTER TABLE IF EXISTS asset.asset_depreciation_entries DROP CONSTRAINT IF EXISTS ck_asset_depreciation_entries_period_no_positive__positive;
ALTER TABLE IF EXISTS asset.asset_depreciation_entries DROP CONSTRAINT IF EXISTS ck_asset_depreciation_entries_asset_id_required__required;
DO $$
BEGIN
    IF to_regclass('asset.uq_asset_depreciation_entries_period_no__unique') IS NOT NULL AND to_regclass('asset.idx_asset_depreciation_entries_asset_id_period_no') IS NULL THEN
        ALTER INDEX asset.uq_asset_depreciation_entries_period_no__unique RENAME TO idx_asset_depreciation_entries_asset_id_period_no;
    END IF;
END $$;

ALTER TABLE IF EXISTS asset.assets DROP CONSTRAINT IF EXISTS ck_assets_accumulated_depreciation_non_negative__non_negative;
ALTER TABLE IF EXISTS asset.assets DROP CONSTRAINT IF EXISTS ck_assets_opening_accumulated_depreciati_acacb6b8__non_negative;
ALTER TABLE IF EXISTS asset.assets DROP CONSTRAINT IF EXISTS ck_assets_useful_life_months_positive__positive;
ALTER TABLE IF EXISTS asset.assets DROP CONSTRAINT IF EXISTS ck_assets_salvage_value_non_negative__non_negative;
ALTER TABLE IF EXISTS asset.assets DROP CONSTRAINT IF EXISTS ck_assets_gross_purchase_amount_positive__positive;
ALTER TABLE IF EXISTS asset.assets DROP CONSTRAINT IF EXISTS ck_assets_asset_code_max_length__max_length;
ALTER TABLE IF EXISTS asset.assets DROP CONSTRAINT IF EXISTS ck_assets_asset_code_required__required;
ALTER TABLE IF EXISTS asset.assets DROP CONSTRAINT IF EXISTS ck_assets_asset_name_max_length__max_length;
ALTER TABLE IF EXISTS asset.assets DROP CONSTRAINT IF EXISTS ck_assets_asset_name_required__required;
ALTER TABLE IF EXISTS asset.assets DROP CONSTRAINT IF EXISTS ck_assets_asset_category_id_required__required;
ALTER TABLE IF EXISTS asset.asset_categories DROP CONSTRAINT IF EXISTS ck_asset_categories_disposal_gain_loss_accou_56e2d746__required;
ALTER TABLE IF EXISTS asset.asset_categories DROP CONSTRAINT IF EXISTS ck_asset_categories_depreciation_expense_acc_5ab499a3__required;
ALTER TABLE IF EXISTS asset.asset_categories DROP CONSTRAINT IF EXISTS ck_asset_categories_accumulated_depreciation_3324b59f__required;
ALTER TABLE IF EXISTS asset.asset_categories DROP CONSTRAINT IF EXISTS ck_asset_categories_fixed_asset_account_id_required__required;
ALTER TABLE IF EXISTS asset.asset_categories DROP CONSTRAINT IF EXISTS ck_asset_categories_useful_life_months_positive__positive;
ALTER TABLE IF EXISTS asset.asset_categories DROP CONSTRAINT IF EXISTS ck_asset_categories_category_name_max_length__max_length;
ALTER TABLE IF EXISTS asset.asset_categories DROP CONSTRAINT IF EXISTS ck_asset_categories_category_name_required__required;
