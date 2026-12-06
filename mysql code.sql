
DROP DATABASE IF EXISTS contact_lens_production;
SET sql_safe_updates = 0;

CREATE DATABASE IF NOT EXISTS contact_lens_production;
USE contact_lens_production;

CREATE TABLE production_plan (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(250) NOT NULL,
    description1 VARCHAR(250),
    production_date DATETIME NOT NULL
);

CREATE TABLE mixture (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(250) NOT NULL,
    description1 VARCHAR(250),
    quantity INT NOT NULL,
    date_of_baking DATETIME NOT NULL,
    production_plan_id INT NOT NULL,
    CONSTRAINT fk_mixture_production_plan FOREIGN KEY (production_plan_id) REFERENCES production_plan(id)
);

CREATE TABLE mixture_quality_control (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    date1 DATETIME NOT NULL,
    quantity_control TINYINT NOT NULL,
    quality_control TINYINT NOT NULL,
    description1 VARCHAR(250),
    mixture_id INT NOT NULL,
    CONSTRAINT fk_mixture_quality_control_mixture FOREIGN KEY (mixture_id) REFERENCES mixture(id)
);

CREATE TABLE manufacturing_equipment (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(250) NOT NULL,
    type1 VARCHAR(250) NOT NULL,
    description1 VARCHAR(250),
    operating_mode VARCHAR(250)
);

CREATE TABLE mixture_has_manufacturing_equipment (
    mixture_id INT NOT NULL,
    manufacturing_equipment_id INT NOT NULL,
    PRIMARY KEY (mixture_id, manufacturing_equipment_id),
    CONSTRAINT fk_mhme_mixture FOREIGN KEY (mixture_id) REFERENCES mixture(id),
    CONSTRAINT fk_mhme_equipment FOREIGN KEY (manufacturing_equipment_id) REFERENCES manufacturing_equipment(id)
);

CREATE TABLE raw_material_quality_control (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    description1 VARCHAR(250),
    date1 DATETIME NOT NULL
);

CREATE TABLE raw_materials (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(250) NOT NULL,
    description1 VARCHAR(250),
    quantity INT NOT NULL,
    date_of_admission DATETIME NOT NULL,
    marker_string VARCHAR(250),
    cell_number VARCHAR(250),
    raw_material_quality_control_id INT NOT NULL,
    CONSTRAINT fk_raw_materials_qc FOREIGN KEY (raw_material_quality_control_id) REFERENCES raw_material_quality_control(id)
);

CREATE TABLE raw_materials_has_manufacturing_equipment (
    raw_materials_id INT NOT NULL,
    manufacturing_equipment_id INT NOT NULL,
    PRIMARY KEY (raw_materials_id, manufacturing_equipment_id),
    CONSTRAINT fk_rmhme_raw_materials FOREIGN KEY (raw_materials_id) REFERENCES raw_materials(id),
    CONSTRAINT fk_rmhme_equipment FOREIGN KEY (manufacturing_equipment_id) REFERENCES manufacturing_equipment(id)
);

CREATE TABLE documentation (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    title VARCHAR(250) NOT NULL,
    number1 VARCHAR(250) NOT NULL,
    registration_date DATETIME NOT NULL,
    description1 VARCHAR(250),
    raw_materials_id INT NOT NULL,
    CONSTRAINT fk_documentation_raw_materials FOREIGN KEY (raw_materials_id) REFERENCES raw_materials(id)
);

CREATE TABLE waybill (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    provider VARCHAR(250) NOT NULL,
    documentation_id INT NOT NULL,
    CONSTRAINT fk_waybill_documentation FOREIGN KEY (documentation_id) REFERENCES documentation(id)
);

CREATE TABLE acceptance_act (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    provider VARCHAR(250) NOT NULL,
    documentation_id INT NOT NULL,
    CONSTRAINT fk_acceptance_act_documentation FOREIGN KEY (documentation_id) REFERENCES documentation(id)
);

CREATE TABLE product_check_report (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    provider VARCHAR(250) NOT NULL,
    documentation_id INT NOT NULL,
    CONSTRAINT fk_product_check_report_documentation FOREIGN KEY (documentation_id) REFERENCES documentation(id)
);

CREATE TABLE return_act (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    provider VARCHAR(250) NOT NULL,
    reason_for_refusal VARCHAR(250) NOT NULL,
    documentation_id INT NOT NULL,
    CONSTRAINT fk_return_act_documentation FOREIGN KEY (documentation_id) REFERENCES documentation(id)
);

CREATE TABLE return_notification (
    id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    description1 VARCHAR(250),
    date1 DATETIME NOT NULL,
    return_act_id INT NOT NULL,
    CONSTRAINT fk_return_notification_return_act FOREIGN KEY (return_act_id) REFERENCES return_act(id)
);



INSERT INTO production_plan (title, description1, production_date) VALUES
('План на Январь', 'Производство партии А', '2026-01-10 08:00:00'),
('План на Февраль', 'Производство партии Б', '2026-02-10 08:00:00'),
('План на Март', 'Производство партии В', '2026-03-10 08:00:00'),
('План на Апрель', 'Производство партии Г', '2026-04-10 08:00:00'),
('План на Май', 'Производство партии Д', '2026-05-10 08:00:00');


INSERT INTO manufacturing_equipment (title, type1, description1, operating_mode) VALUES
('Линия УФ-полимеризации №1', 'Установка полимеризации', 'Основной цех формовки', 'Автоматический'),
('Пресс для штамповки блистеров', 'Пресс', 'Участок упаковки', 'Полуавтоматический'),
('Автоклав стерилизации', 'Печь/Стерилизатор', 'Термообработка и стерилизация', 'Непрерывный'),
('Конвейерная линия розлива', 'Транспортер', 'Линия подачи буферного раствора', 'Постоянный'),
('Аппарат герметизации блистеров', 'Упаковщик', 'Финальная запайка фольгой', 'Ручной');


INSERT INTO raw_material_quality_control (description1, date1) VALUES
('Проверку не прошел', '2026-01-05 10:00:00'),
('Проверка партии силиконового мономера TRIS', '2026-02-05 10:00:00'),
('Проверку не прошел', '2026-03-05 10:00:00'),
('Проверка УФ-абсорбера', '2026-04-05 10:00:00'),
('Проверка полипропиленовых заготовок для блистеров', '2026-05-05 10:00:00');


INSERT INTO mixture (title, description1, quantity, date_of_baking, production_plan_id) VALUES
('Смесь HydroGel-Standard', 'Базовый гидрогелевый замес', 500, '2026-01-11 09:00:00', 1),
('Смесь Si-HydroGel Ultra', 'С силиконовым компонентом высокой проницаемости', 300, '2026-02-11 09:00:00', 2),
('Смесь Toric-Special', 'Специальный состав для торических линз', 2500, '2026-03-11 09:00:00', 3),
('Смесь Tinted-Blue', 'Состав с добавлением голубого пигмента', 200, '2026-04-11 09:00:00', 4),
('Смесь High-Water', 'Состав с повышенным влагосодержанием', 150, '2026-05-11 09:00:00', 5);


INSERT INTO raw_materials (title, description1, quantity, date_of_admission, marker_string, cell_number, raw_material_quality_control_id) VALUES
('HEMA (Мономер)', 'Канистры по 25л', 1000, '2026-01-06 11:00:00', 'HEMA-01', 'A1', 1),
('TRIS (Силикон)', 'Бочки по 50л', 600, '2026-02-06 11:00:00', 'TRIS-02', 'A2', 2),
('EGDMA (Сшивающий агент)', 'Флаконы 5л', 100, '2026-03-06 11:00:00', 'EGD-03', 'B1', 3),
('УФ-фильтр (UV-blocker)', 'Пакеты по 1кг', 300, '2026-04-06 11:00:00', 'UV-04', 'B2', 4),
('Фольга для блистеров', 'Рулоны', 50, '2026-05-06 11:00:00', 'FOIL-05', 'C1', 5);


INSERT INTO mixture_quality_control (date1, quantity_control, quality_control, description1, mixture_id) VALUES
('2026-01-12 14:00:00', 1, 1, 'Вязкость в норме, полимеризация успешна', 1),
('2026-02-12 14:00:00', 1, 1, 'Коэффициент преломления соответствует', 2),
('2026-03-12 14:00:00', 1, 0, 'Обнаружены микропузырьки, отправлено на доработку', 3),
('2026-04-12 14:00:00', 1, 1, 'Однородность цвета идеальная', 4),
('2026-05-12 14:00:00', 1, 1, 'Влагосодержание подтверждено', 5);


INSERT INTO documentation (title, number1, registration_date, description1, raw_materials_id) VALUES
('Сертификат на HEMA', 'DOC-001', '2026-01-06 12:00:00', 'Первичный документ поставок', 1),
('Паспорт качества TRIS', 'DOC-002', '2026-02-06 12:00:00', 'Химический паспорт', 2),
('Спецификация EGDMA', 'DOC-003', '2026-03-06 12:00:00', 'Специальный учет реагентов', 3),
('Паспорт УФ-абсорбера', 'DOC-004', '2026-04-06 12:00:00', 'Добавки и пигменты', 4),
('Накладная на упаковочную фольгу', 'DOC-005', '2026-05-06 12:00:00', 'Расходные материалы', 5);


INSERT INTO waybill (provider, documentation_id) VALUES
('ООО "ХимПромРесурс"', 1),
('ОАО "МедикалПолимер"', 2),
('ИП Лабораторные Технологии', 3),
('ООО "ФармХим"', 4),
('АО "УпакМедТорг"', 5);


INSERT INTO acceptance_act (provider, documentation_id) VALUES
('ООО "ХимПромРесурс"', 1),
('ОАО "МедикалПолимер"', 2),
('ИП Лабораторные Технологии', 3),
('ООО "ФармХим"', 4),
('АО "УпакМедТорг"', 5);


INSERT INTO product_check_report (provider, documentation_id) VALUES
('ООО "ХимПромРесурс"', 1),
('ОАО "МедикалПолимер"', 2),
('ИП Лабораторные Технологии', 3),
('ООО "ФармХим"', 4),
('АО "УпакМедТорг"', 5);


INSERT INTO return_act (provider, reason_for_refusal, documentation_id) VALUES
('ООО "ХимПромРесурс"', 'Брака нет', 1),
('ОАО "МедикалПолимер"', 'Незначительное отклонение в таре', 2),
('ИП Лабораторные Технологии', 'Нарушена герметичность флакона', 3),
('ООО "ФармХим"', 'Срок годности в норме', 4),
('АО "УпакМедТорг"', 'Полный комплект поставки', 5);


INSERT INTO return_notification (description1, date1, return_act_id) VALUES
('Партия сырья принята на баланс', '2026-01-07 09:00:00', 1),
('Составлен акт о замене тары', '2026-02-07 09:00:00', 2),
('Оформлен возврат бракованного флакона', '2026-03-07 09:00:00', 3),
('Претензий к поставщику нет', '2026-04-07 09:00:00', 4),
('Уведомление закрыто', '2026-05-07 09:00:00', 5);

select * from production_plan;

select * from production_plan order by id desc;

select * from production_plan where id between 2 and 5;

select * from production_plan where description1 like '%г%' or description1 like '%б%';

alter table production_plan modify column description1 varchar(50) not null;

	