CREATE DATABASE IF NOT EXISTS tmall_project
    DEFAULT CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE tmall_project;


SET GLOBAL local_infile = 1;


SHOW VARIABLES LIKE 'defaults_file';

SELECT COUNT(*) AS 总行数
FROM ods_tmall_goods;

SELECT *
FROM ods_tmall_goods
LIMIT 10;





ALTER TABLE ods_tmall_goods
RENAME COLUMN `年销量` TO annual_sales,
RENAME COLUMN `品牌名称` TO brand_name,
RENAME COLUMN `发货地` TO ship_location,
RENAME COLUMN `邮费` TO shipping_fee,
RENAME COLUMN `店铺名称` TO shop_name,
RENAME COLUMN `商品标题` TO goods_title,
RENAME COLUMN `最终促销价` TO final_promo_price,
RENAME COLUMN `预估凑单价` TO bundle_unit_price,
RENAME COLUMN `预估凑单说明` TO bundle_desc,
RENAME COLUMN `原价` TO original_price;


DESCRIBE ods_tmall_goods;