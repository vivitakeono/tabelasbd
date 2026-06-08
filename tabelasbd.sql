drop database controle_acesso_db;
create database controle_acesso_db;
use controle_acesso_db;

create table usuario(
    id_usuario int primary key auto_increment,
    nome varchar(100) not null,
    email varchar(100) not null unique,
    data_cadastro date,
    status varchar(30)
);

create table grupo(
    id_grupo int primary key auto_increment,
    nome_grupo varchar(100) not null,
    descricao varchar(255)
);

create table papel(
    id_papel int primary key auto_increment,
    nome_papel varchar(100) not null,
    descricao varchar(255)
);

create table usuario_grupo(
    id_usuario int,
    id_grupo int,
    foreign key (id_usuario) references usuario(id_usuario),
    foreign key (id_grupo) references grupo(id_grupo)
);

create table grupo_papel(
    id_grupo int,
    id_papel int,
    foreign key (id_grupo) references grupo(id_grupo),
    foreign key (id_papel) references papel(id_papel)
);

create table log_login(
    id_log int primary key auto_increment,
    id_usuario int,
    data_hora datetime,
    ip_address varchar(45),
    sucesso bool,
    foreign key (id_usuario) references usuario(id_usuario)
);

insert into usuario(nome, email, data_cadastro, status) values
('Joao Silva', 'joao@email.com', '2026-06-01', 'ativo');

insert into usuario(nome, email, data_cadastro, status) values
('Maria Souza', 'maria@email.com', '2026-06-02', 'ativo');

insert into usuario(nome, email, data_cadastro, status) values
('Carlos Lima', 'carlos@email.com', '2026-06-03', 'inativo');

insert into grupo(nome_grupo, descricao) values
('Administradores', 'Grupo com acesso total ao sistema');

insert into grupo(nome_grupo, descricao) values
('Vendedores', 'Grupo responsavel por vendas');

insert into grupo(nome_grupo, descricao) values
('Suporte', 'Grupo responsavel pelo atendimento');

insert into papel(nome_papel, descricao) values
('CADASTRAR_USUARIO', 'Permite cadastrar usuarios');

insert into papel(nome_papel, descricao) values
('RELATORIO_ACESSO', 'Permite ver relatorios de acesso');

insert into papel(nome_papel, descricao) values
('CONFIGURAR_GRUPOS', 'Permite configurar grupos');

insert into usuario_grupo(id_usuario, id_grupo) values (1, 1);
insert into usuario_grupo(id_usuario, id_grupo) values (1, 3);
insert into usuario_grupo(id_usuario, id_grupo) values (2, 2);
insert into usuario_grupo(id_usuario, id_grupo) values (3, 3);

insert into grupo_papel(id_grupo, id_papel) values (1, 1);
insert into grupo_papel(id_grupo, id_papel) values (1, 2);
insert into grupo_papel(id_grupo, id_papel) values (1, 3);
insert into grupo_papel(id_grupo, id_papel) values (2, 2);
insert into grupo_papel(id_grupo, id_papel) values (3, 2);

insert into log_login(id_usuario, data_hora, ip_address, sucesso) values
(1, '2026-06-07 10:00:00', '192.168.0.10', true);

insert into log_login(id_usuario, data_hora, ip_address, sucesso) values
(2, '2026-06-07 10:15:00', '192.168.0.11', true);

insert into log_login(id_usuario, data_hora, ip_address, sucesso) values
(3, '2026-06-07 10:30:00', '192.168.0.12', false);

insert into log_login(id_usuario, data_hora, ip_address, sucesso) values
(1, '2026-06-07 11:00:00', '192.168.0.10', true);

insert into log_login(id_usuario, data_hora, ip_address, sucesso) values
(2, '2026-06-07 11:20:00', '192.168.0.99', false);

select * from usuario;
select * from grupo;
select * from papel;
select * from usuario_grupo;
select * from grupo_papel;
select * from log_login;

select 
    usuario.nome,
    grupo.nome_grupo
from usuario
inner join usuario_grupo
on usuario.id_usuario = usuario_grupo.id_usuario
inner join grupo
on usuario_grupo.id_grupo = grupo.id_grupo;

select 
    usuario.nome,
    papel.nome_papel
from usuario
inner join usuario_grupo
on usuario.id_usuario = usuario_grupo.id_usuario
inner join grupo_papel
on usuario_grupo.id_grupo = grupo_papel.id_grupo
inner join papel
on grupo_papel.id_papel = papel.id_papel
where usuario.id_usuario = 1;

select 
    log_login.data_hora,
    usuario.nome,
    log_login.ip_address,
    log_login.sucesso
from log_login
inner join usuario
on log_login.id_usuario = usuario.id_usuario
order by log_login.data_hora desc
limit 5;