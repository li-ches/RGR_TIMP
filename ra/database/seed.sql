TRUNCATE incidents, vulnerabilities, incident_sources, employees, response_measures, incident_vulnerability_links, incident_source_links RESTART IDENTITY CASCADE;

-- 1. Сотрудники
INSERT INTO employees (full_name, position, email, phone, department) VALUES
('Иванов Алексей Петрович', 'Инженер SOC', 'ivanov@telecom.ru', '+79991234567', 'Отдел мониторинга'),
('Смирнова Елена Ильинична', 'Аналитик киберугроз', 'smirnova@telecom.ru', '+79997654321', 'Отдел аналитики'),
('Петров Дмитрий Сергеевич', 'Администратор сети', 'petrov@telecom.ru', '+79991112233', 'IT-инфраструктура');

-- 2. Уязвимости
INSERT INTO vulnerabilities (vulnerability_type, software_version, system_name, patch_status, threat_level) VALUES
('CVE-2021-44228 (Log4Shell)', '2.14.1', 'Billing Server', 'InProgress', 5),
('SQL Injection', 'v1.0', 'Customer Portal', 'Fixed', 4),
('Уязвимость в протоколе SS7', 'Core', 'Telecom Switch', 'Open', 5),
('Открытый порт 22 (SSH)', 'OpenSSH 7.2', 'Router Cisco', 'Open', 3),
('Weak Password Policy', 'v2.0', 'Active Directory', 'Fixed', 2),
('Cross-Site Scripting (XSS)', 'v3.5', 'Corporate Site', 'Open', 3);

-- 3. Источники атак
-- 3. Источники атак
INSERT INTO incident_sources (id, source_name, source_type, ip_address, device_name, contact_info) VALUES
(1, 'Внешний ботнет', 'Device', '114.114.114.114', 'Unknown Router', 'ISP: China Telecom'),
(2, 'Скомпрометированный сервер', 'System', '8.8.8.8', 'AWS EC2', 'AWS Abuse'),
(3, 'Неизвестный инсайдер', 'Person', '95.108.130.130', 'Телефон', 'Аноним'),
(4, 'Майнер-сеть', 'Device', '177.10.20.30', 'IoT Camera', 'ISP: Claro'),
(5, 'DDoS-Амплификатор', 'System', '5.9.10.11', 'Hetzner Server', 'Abuse Contact'),
(6, 'Брутфорс скрипт', 'System', '133.1.2.3', 'VPS', 'ISP: KDDI'),
(7, 'Фишинговый узел', 'System', '104.21.5.10', 'Proxy Server', 'Cloudflare IP');

-- 4. Инциденты
INSERT INTO incidents (name, description, type, protocol, threat_level, status, created_by, created_at) VALUES
('Массированный SYN-Flood на биллинг', 'Зафиксирован аномальный всплеск трафика.', 'Внешняя', 'HTTPS', 4, 'Активна', (SELECT id FROM users WHERE username = 'admin'), CURRENT_TIMESTAMP - INTERVAL '2 days'),
('Утечка данных через SQLi', 'Обнаружены подозрительные запросы UNION SELECT.', 'Внешняя', 'HTTP', 5, 'Заблокирована', (SELECT id FROM users WHERE username = 'admin'), CURRENT_TIMESTAMP - INTERVAL '5 days'),
('Попытка перехвата SMS через SS7', 'Попытка обновления HLR с зарубежного узла.', 'Внешняя', 'SS7', 5, 'Активна', (SELECT id FROM users WHERE username = 'admin'), CURRENT_TIMESTAMP),
('Брутфорс SSH роутера', 'Более 500 попыток подбора пароля к маршрутизатору.', 'Внешняя', 'SSH', 3, 'Активна', (SELECT id FROM users WHERE username = 'admin'), CURRENT_TIMESTAMP - INTERVAL '1 days'),
('Сканирование портов базы данных', 'Множественные SYN-пакеты на порт 5432.', 'Внешняя', 'TCP', 2, 'Закрыта', (SELECT id FROM users WHERE username = 'admin'), CURRENT_TIMESTAMP - INTERVAL '10 days'),
('Майнинг вирус в сети', 'Зафиксированы обращения к пулам майнинга.', 'Внутренняя', 'TCP', 4, 'Активна', (SELECT id FROM users WHERE username = 'admin'), CURRENT_TIMESTAMP - INTERVAL '3 days'),
('Попытка внедрения XSS', 'Внедрение вредоносного скрипта в поле поиска.', 'Внешняя', 'HTTP', 3, 'Заблокирована', (SELECT id FROM users WHERE username = 'admin'), CURRENT_TIMESTAMP - INTERVAL '1 days');

-- 5. Связи
INSERT INTO incident_vulnerability_links (incident_id, vulnerability_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (6, 5), (7, 6);

INSERT INTO incident_source_links (incident_id, source_id) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7);

-- 6. Меры реагирования (Теперь их много и они разные!)
INSERT INTO response_measures (measure_name, measure_type, description, incident_id, employee_id, executed_at) VALUES
('Блокировка подсети на Firewall', 'Сетевая блокировка', 'Добавлено правило DROP на пограничном маршрутизаторе.', 1, 1, CURRENT_TIMESTAMP - INTERVAL '1 day'),
('Установка патча БД', 'Обновление ПО', 'Применен патч безопасности к серверу БД.', 2, 2, CURRENT_TIMESTAMP - INTERVAL '4 days'),
('Временное отключение SS7-шлюза', 'Изоляция', 'Ограничен доступ к HLR до выяснения обстоятельств.', 3, 2, CURRENT_TIMESTAMP - INTERVAL '5 hours'),
('Смена учетных данных роутера', 'Реконфигурация', 'Сброс паролей всех администраторов.', 4, 3, CURRENT_TIMESTAMP - INTERVAL '12 hours'),
('Логирование трафика', 'Аналитика', 'Настроено усиленное логирование для порта 5432.', 5, 1, CURRENT_TIMESTAMP - INTERVAL '9 days'),
('Изоляция рабочей станции', 'Изоляция', 'ПК сотрудника отключен от сегмента VPN.', 6, 3, CURRENT_TIMESTAMP - INTERVAL '2 days'),
('Очистка кэша сайта', 'Очистка', 'Удаление скомпрометированных сессий пользователей.', 7, 1, CURRENT_TIMESTAMP - INTERVAL '15 hours');