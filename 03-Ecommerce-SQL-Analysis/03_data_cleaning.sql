-- add english translations for unmatched product categories

insert into category_translation (
    product_category_name,
    product_category_name_english
)
values
    ('portateis_cozinha_e_preparadores_de_alimentos',
     'portable_kitchen_and_food_preparation_appliances'),
    ('pc_gamer', 'gaming_pcs') on conflict (product_category_name) do nothing;
	

-- cleaning summary:
-- two missing english category translations were added manually.
-- the correction covers 13 products across two categories.
-- original product records and source csv files remain unchanged.