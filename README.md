# PDO-php

Projeto de estudo sobre **PDO (PHP Data Objects)**, utilizando PHP e MySQL para estabelecer uma conexão com o banco de dados e executar uma consulta SQL.

O repositório apresenta uma estrutura inicial e prática para compreender como uma aplicação PHP pode se comunicar com um banco de dados MySQL usando PDO.

## 🎯 Objetivos

- Criar um banco de dados MySQL para armazenar produtos.
- Estabelecer uma conexão entre PHP e MySQL com PDO.
- Configurar o PDO para lançar exceções em caso de erros.
- Executar uma consulta SQL utilizando o método `query()`.
- Recuperar os registros retornados com `fetchAll()`.

## 🛠️ Tecnologias utilizadas

- **PHP** — linguagem utilizada na conexão e consulta.
- **MySQL** — sistema de gerenciamento do banco de dados.
- **PDO** — interface do PHP para acesso a bancos de dados.

## 📁 Estrutura do projeto

```text
PDO-php/
├── conection.php
├── index.sql
├── teste.php
└── README.md
```

| Arquivo | Responsabilidade |
|---|---|
| `conection.php` | Configura o DSN, as credenciais e cria a conexão PDO com o MySQL. |
| `index.sql` | Cria o banco `pdo_lojs`, a tabela `produtos` e insere dois registros de exemplo. |
| `teste.php` | Inclui o arquivo de conexão, executa uma consulta na tabela `produtos` e recupera os registros com `fetchAll()`. |

## ⚙️ Como executar

### 1. Pré-requisitos

Tenha instalado e funcionando:

- PHP com a extensão PDO MySQL habilitada.
- MySQL Server.
- Um ambiente local, como XAMPP, WAMP ou PHP instalado diretamente.

### 2. Clone o repositório

```bash
git clone https://github.com/kayolindo58/PDO-php.git
cd PDO-php
```

### 3. Prepare o banco de dados

Abra o MySQL Workbench, phpMyAdmin ou outro cliente MySQL e execute o conteúdo do arquivo:

```text
index.sql
```

Esse script cria o banco de dados `pdo_lojs`, a tabela `produtos` e adiciona dois produtos para teste.

### 4. Configure a conexão

No arquivo `conection.php`, confira os dados de acesso ao seu MySQL:

```php
$dsn = 'mysql:host=localhost;dbname=pdo_lojs;charset=utf8mb4';
$usuario = 'root';
$senha = '';
```

Altere usuário, senha ou endereço do servidor conforme a configuração do seu ambiente.

### 5. Execute o projeto

No terminal, dentro da pasta do projeto, inicie o servidor embutido do PHP:

```bash
php -S localhost:8000
```

Acesse no navegador:

```text
http://localhost:8000/teste.php
```

O script executa a consulta e armazena os registros recuperados na variável `$produtos`. **Na versão atual, ele ainda não exibe esses registros na página.**

## 🧠 Conceitos praticados

### Conexão com PDO

O objeto `PDO` recebe o DSN, o usuário e a senha para tentar estabelecer a conexão com o banco de dados.

### Tratamento de erros

A configuração:

```php
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
```

faz com que erros relacionados ao PDO sejam lançados como exceções, permitindo tratá-los com `try/catch`.

### Execução de consulta

No arquivo `teste.php`, o método `query()` executa uma consulta SQL:

```php
$stmt = $pdo->query('SELECT * FROM produtos');
$produtos = $stmt->fetchAll();
```

O método `fetchAll()` recupera todos os registros retornados pela consulta.

## 🔐 Observação de segurança

As credenciais presentes em `conection.php` são configurações locais de desenvolvimento. Em aplicações reais, evite publicar senhas no repositório. Utilize variáveis de ambiente ou outro mecanismo seguro de configuração.

Para consultas que recebem dados externos, prefira declarações preparadas com `prepare()` e `execute()`, em vez de concatenar valores diretamente no SQL.

## 🚀 Próximos passos

Este repositório é uma base de aprendizado e pode evoluir com:

- Exibição dos produtos recuperados na página.
- Consultas com declarações preparadas.
- Operações de cadastro, edição e exclusão (CRUD).
- Organização da conexão em uma estrutura reutilizável.
- Validação e tratamento mais completo de erros.

## 👨‍💻 Autor

**Kayo Julian** — Desenvolvedor Full Stack Júnior.

- GitHub: [@kayolindo58](https://github.com/kayolindo58)
- Portfólio: [site de Kayo](https://kayolindo58.github.io/site-de-kayo/)

---

Projeto desenvolvido para praticar conexão com banco de dados MySQL utilizando PDO em PHP.
