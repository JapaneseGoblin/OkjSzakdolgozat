CREATE DATABASE servicemanager
CHARACTER SET utf8
COLLATE utf8_hungarian_ci;

USE servicemanager;

CREATE TABLE Client ( 
client_id varchar(36) PRIMARY KEY, 
name varchar(255), 
email varchar(255),
phone varchar(255),
deleted boolean
);

CREATE TABLE Auto ( 
auto_id varchar(36) PRIMARY KEY, 
client_id varchar(36), 
registration_number varchar(255),    
brand varchar(255),    
model varchar(255),
deleted boolean,       
FOREIGN KEY (client_id) REFERENCES Client(client_id)
) Engine=InnoDB;

CREATE TABLE User ( 
user_id varchar(36) PRIMARY KEY, 
name varchar(255), 
email varchar(255),
phone varchar(255),
password varchar(255),
type varchar(1)
);

CREATE TABLE Failure ( 
failure_id varchar(36) PRIMARY KEY, 
user_id varchar(36), 
auto_id varchar(36),
failure text,   
deleted boolean,     
FOREIGN KEY (user_id) REFERENCES User(user_id),
FOREIGN KEY (auto_id) REFERENCES Auto(auto_id)
) Engine=InnoDB;

CREATE TABLE Setting (
settings_id varchar(36) PRIMARY KEY, 
user_id varchar(36),
languages boolean,
theme boolean,
font_size boolean,
FOREIGN KEY (user_id) REFERENCES User(user_id)
) Engine=InnoDB;

INSERT INTO Client (client_id, name, email, phone, deleted) VALUES
('d46f47c7-38ba-4d15-a7a5-26c2f45dcd8d', 'John Smith', 'johnsmith@example.com', '123-456-7890', false),
('74a1c7f6-8a2d-42d5-94c9-55f7533641a2', 'Jane Doe', 'janedoe@example.com', '111-222-3333', false),
('dd1b32a4-bf51-4d63-b4a4-71c3dcf38d63', 'Bob Johnson', 'bjohnson@example.com', '555-555-5555', true),
('2b6e3077-5208-4dd3-bdc3-3bbbd83b6e42', 'Emily Wilson', 'emilywilson@example.com', '444-444-4444', false),
('9fa9b872-6b8d-442e-8851-d5e1b5d2a77c', 'Tom Brown', 'tombrown@example.com', '777-777-7777', false);

INSERT INTO Auto (auto_id, client_id, registration_number, brand, model, deleted) VALUES
('f4a4e059-3c7d-4f57-a4e1-308583b9749b', 'd46f47c7-38ba-4d15-a7a5-26c2f45dcd8d', 'ABC123', 'Toyota', 'Corolla', false),
('3d2a9aa9-6808-48d5-a5c5-4eb4ba4f8cb4', 'd46f47c7-38ba-4d15-a7a5-26c2f45dcd8d', 'DEF456', 'Honda', 'Accord', false),
('6a2c6d69-6f13-47b8-b8fb-85e201df204a', '74a1c7f6-8a2d-42d5-94c9-55f7533641a2', 'GHI789', 'Ford', 'Fiesta', false),
('3ee3c91f-aa24-4a85-9343-3b5f9b5a8aa5', '74a1c7f6-8a2d-42d5-94c9-55f7533641a2', 'JKL012', 'Chevrolet', 'Impala', true),
('d266babe-1e52-4b95-bf9e-22c6c31f6974', 'dd1b32a4-bf51-4d63-b4a4-71c3dcf38d63', 'MNO345', 'Toyota', 'Camry', false);

INSERT INTO User (user_id, name, email, phone, password, type) VALUES
('11d50e03-728b-4232-aed8-79e9df0de0e5', 'John Doe', 'johndoe@example.com', '555-1234', 'CMcyqXSKv6UjEwjC34oLlg==', 'A'),
('c9b40e78-1edc-41fb-8db5-ec3cf3bc3ee3', 'Jane Smith', 'janesmith@example.com', '555-5678', 'zmG2ZSKzkralh9+O+4EtmA==', 'M'),
('d5b2d505-4e4b-4af3-9d9f-20ec102849a4', 'Bob Johnson', 'bobjohnson@example.com', '555-9012', 'TCqKIF5a0H+w8EYIt+0/Bw==', 'S'),
('2c36f05d-943f-43e7-9e49-7d9e4c17a7b1', 'Mary Brown', 'marybrown@example.com', '555-3456', 'CMcyqXSKv6XEWyWoDBp3XQ', 'M');

INSERT INTO Failure (failure_id, user_id, auto_id, failure, deleted) VALUES
('76c02e39-12c7-44d6-8c1a-18790f192b7a', 'c9b40e78-1edc-41fb-8db5-ec3cf3bc3ee3', 'f4a4e059-3c7d-4f57-a4e1-308583b9749b', 'Engine problem', false),
('c124b52e-0c11-4169-b9d1-695b2665a8c7', '2c36f05d-943f-43e7-9e49-7d9e4c17a7b1', '6a2c6d69-6f13-47b8-b8fb-85e201df204a', 'Flat tire', false),
('982cbe7a-9206-480f-ba94-499a3a92bbac', 'c9b40e78-1edc-41fb-8db5-ec3cf3bc3ee3', 'd266babe-1e52-4b95-bf9e-22c6c31f6974', 'Brake problem', false),
('19e1a50f-5d5b-4716-87d7-74340d0e91fd', '2c36f05d-943f-43e7-9e49-7d9e4c17a7b1', '3d2a9aa9-6808-48d5-a5c5-4eb4ba4f8cb4', 'Transmission problem', true),
('3d8b39e2-0a2f-4d70-9be4-462ab2e2efdc', 'c9b40e78-1edc-41fb-8db5-ec3cf3bc3ee3', 'f4a4e059-3c7d-4f57-a4e1-308583b9749b', 'Battery dead', true);


INSERT INTO Setting (settings_id, user_id, languages, theme, font_size) VALUES
('d307d8ee-109f-4a11-aa3f-3d68b8cf2f2c', '11d50e03-728b-4232-aed8-79e9df0de0e5', 1, 0, 1),
('f7c07d10-10c7-4a62-9ee3-02a3a2a2311f', 'c9b40e78-1edc-41fb-8db5-ec3cf3bc3ee3', 0, 1, 0),
('8a642a87-51f6-4882-9f9b-071b480f74fb', 'd5b2d505-4e4b-4af3-9d9f-20ec102849a4', 1, 1, null),
('3f67c84f-6b78-40c1-b8f9-98a22332b91e', '2c36f05d-943f-43e7-9e49-7d9e4c17a7b1', 0, 0, 1); 