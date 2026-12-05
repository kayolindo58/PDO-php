# PDO-php

> Estudo prático de integração entre **PHP e MySQL utilizando PDO (PHP Data Objects)**, com foco na configuração de uma conexão, no tratamento de falhas e na recuperação de registros armazenados em banco de dados.

## 📌 Sobre o projeto

O **PDO-php** é um projeto de aprendizado desenvolvido para explorar a comunicação entre uma aplicação PHP e um banco de dados relacional MySQL.

A proposta é demonstrar, de maneira objetiva, o fluxo básico de acesso a dados: primeiro, a aplicação configura e estabelece uma conexão com o banco; em seguida, utiliza essa conexão para executar uma instrução SQL; por fim, recupera os registros retornados pela consulta.

Embora seja uma implementação inicial, o projeto trabalha com conceitos fundamentais para aplicações que dependem de persistência de dados, como configuração de conexão, reutilização de código, tratamento de exceções e leitura de resultados.

## 🎯 Objetivos de aprendizagem

- Compreender o papel do PDO na comunicação entre PHP e bancos de dados.
- Configurar uma conexão com MySQL por meio de um DSN.
- Centralizar a criação da conexão em um arquivo separado.
- Definir o modo de tratamento de erros do PDO.
- Executar uma consulta SQL utilizando `query()`.
- Recuperar os resultados com `fetchAll()`.
- Entender a separação entre a estrutura do banco de dados e o código responsável pelo acesso aos dados.

## 🧰 Tecnologias e recursos

| Tecnologia / recurso | Aplicação no projeto |
|---|---|
| PHP | Executa os scripts responsáveis pela conexão e consulta ao banco. |
| PDO | Camada de acesso a dados utilizada para estabelecer a conexão e executar comandos SQL. |
| MySQL | Armazena os dados utilizados no exercício. |
| SQL | Define o banco, a tabela e os registros iniciais. |

## 🗂️ Organização dos arquivos

```text
PDO-php/
├── conection.php   # Configuração e abertura da conexão PDO
├── index.sql       # Criação e preparação do banco de dados
├── teste.php       # Consulta e recuperação dos produtos
└── README.md       # Documentação do projeto
```

### Responsabilidade de cada arquivo

**`index.sql` — estrutura e dados do banco**

Contém os comandos SQL necessários para criar o banco de dados `pdo_lojs`, selecionar esse banco, criar a tabela `produtos` e inserir registros iniciais para os testes.

A tabela possui três campos:

| Campo | Tipo | Finalidade |
|---|---|---|
| `id` | `INT` | Identificador do produto, com incremento automático e chave primária. |
| `nome` | `VARCHAR(100)` | Armazena o nome do produto e não permite valor nulo. |
| `preco` | `DECIMAL(10,2)` | Armazena o preço com duas casas decimais. |

O script inclui dois registros de exemplo: monitor e teclado.

**`conection.php` — camada de conexão**

Responsável por definir os parâmetros de acesso ao MySQL e instanciar o objeto PDO. O arquivo também configura o modo de erro e trata uma possível falha durante a tentativa de conexão.

**`teste.php` — execução da consulta**

Importa o arquivo de conexão com `require`, executa uma consulta para selecionar os registros da tabela `produtos` e armazena o resultado em uma variável PHP.

Essa separação permite que a configuração da conexão não precise ser reescrita em cada script que necessite acessar o banco.

## 🔄 Fluxo de funcionamento

O funcionamento atual pode ser compreendido em quatro etapas:

1. **Preparação do banco:** o arquivo `index.sql` cria a estrutura necessária e insere os dados de teste.
2. **Configuração da conexão:** o arquivo `conection.php` define o DSN, usuário e senha.
3. **Abertura da conexão:** o PDO tenta conectar a aplicação PHP ao banco MySQL e aplica a configuração de tratamento de erros.
4. **Consulta e recuperação:** o arquivo `teste.php` utiliza a conexão para executar `SELECT * FROM produtos` e recuperar os registros.

```text
index.sql
   │
   ▼
Banco de dados MySQL
   ▲
   │ conexão PDO
conection.php
   ▲
   │ require
teste.php
   │
   ▼
SELECT * FROM produtos
   │
   ▼
fetchAll() → variável $produtos
```

## ⚙️ Configuração e execução

### 1. Requisitos

Antes de executar o projeto, tenha disponível:

- PHP instalado e acessível pelo terminal.
- MySQL Server em execução.
- Driver PDO para MySQL habilitado (`pdo_mysql`).
- Um cliente para executar comandos SQL, como MySQL Workbench ou phpMyAdmin.

Para conferir se o PHP está instalado:

```bash
php -v
```

Para verificar os módulos PDO disponíveis:

```bash
php -m
```

Na lista, confirme a presença de `PDO` e `pdo_mysql`.

### 2. Clonar o repositório

```bash
git clone https://github.com/kayolindo58/PDO-php.git
cd PDO-php
```

### 3. Criar o banco e a tabela

Abra o MySQL Workbench, phpMyAdmin ou outro cliente MySQL e execute o conteúdo de `index.sql`.

O script prepara a seguinte estrutura:

- Banco de dados: `pdo_lojs`
- Tabela: `produtos`
- Registros iniciais: `monitor` e `teclado`

### 4. Ajustar as credenciais

No arquivo `conection.php`, os parâmetros atuais são:

```php
$dsn = 'mysql:host=localhost;dbname=pdo_lojs;charset=utf8mb4';
$usuario = 'root';
$senha = '';
```

O DSN informa ao PDO os detalhes necessários para localizar o banco:

- `mysql:` identifica o driver utilizado.
- `host=localhost` indica que o servidor MySQL está na própria máquina.
- `dbname=pdo_lojs` define o banco ao qual a aplicação deseja se conectar.
- `charset=utf8mb4` define o conjunto de caracteres da conexão.

Ajuste usuário e senha de acordo com as credenciais configuradas no seu ambiente. O valor vazio para senha corresponde apenas à configuração local presente neste exemplo; não é uma recomendação para ambientes reais.

### 5. Iniciar o servidor PHP

Na pasta do projeto, execute:

```bash
php -S localhost:8000
```

Depois, abra no navegador:

```text
http://localhost:8000/teste.php
```

O script realiza a consulta e guarda os registros em `$produtos`. **A implementação atual ainda não contém código para renderizar esses dados em HTML**, portanto a recuperação dos registros não significa que eles serão apresentados visualmente na página.

## 🧩 Entendendo os principais conceitos

### O que é PDO?

PDO significa *PHP Data Objects*. É uma interface do PHP que oferece uma forma padronizada de acessar bancos de dados por meio de drivers específicos.

Neste projeto, o driver utilizado é o de MySQL. O PDO permite criar uma conexão, executar instruções SQL e obter os resultados sem depender de funções específicas e antigas de acesso ao MySQL.

### Criação da conexão

O trecho abaixo representa a abertura da conexão:

```php
$pdo = new PDO($dsn, $usuario, $senha);
```

A instanciação de `PDO` utiliza os parâmetros configurados anteriormente. Quando a conexão é estabelecida, a variável `$pdo` passa a armazenar o objeto que será utilizado para executar operações no banco.

### Tratamento de erros

O projeto configura:

```php
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
```

Com `PDO::ERRMODE_EXCEPTION`, erros relacionados às operações do PDO são lançados como exceções. Isso permite utilizar blocos `try/catch` para tratar falhas de conexão ou execução de comandos.

No código atual, a tentativa de conexão está dentro de um bloco `try/catch`, e a mensagem da exceção é exibida em caso de falha.

### Inclusão do arquivo de conexão

No início de `teste.php`, é utilizado:

```php
require 'conection.php';
```

O `require` inclui e executa o arquivo indicado. Assim, o objeto `$pdo` criado na conexão fica disponível para o restante do script.

### Execução e recuperação dos registros

A consulta implementada é:

```php
$stmt = $pdo->query(
    'SELECT * FROM produtos'
);

$produtos = $stmt->fetchAll();
```

O método `query()` executa a instrução SQL e retorna um objeto de resultado (`PDOStatement`). Em seguida, `fetchAll()` recupera os registros retornados pela consulta e os armazena em `$produtos`.

Como a consulta não possui cláusula `WHERE`, ela solicita todos os registros existentes na tabela.

## 🔐 Segurança e boas práticas

Este repositório tem finalidade didática. Algumas práticas devem ser aprimoradas antes de utilizar uma implementação semelhante em um sistema real:

- **Credenciais:** não mantenha senhas reais diretamente no código versionado. Utilize variáveis de ambiente ou um mecanismo seguro de configuração.
- **Mensagens de erro:** evite exibir detalhes internos de exceções ao usuário final. Em produção, registre os detalhes em logs protegidos e apresente mensagens genéricas.
- **Consultas com dados externos:** quando valores vierem de formulários, parâmetros ou outras entradas, utilize declarações preparadas com `prepare()` e `execute()`. Isso ajuda a evitar SQL Injection.
- **Validação:** valide os dados recebidos pela aplicação antes de utilizá-los em operações de banco.
- **Princípio do menor privilégio:** utilize uma conta de banco com apenas as permissões necessárias para a aplicação, em vez de depender de uma conta administrativa.

Exemplo de declaração preparada para uma consulta parametrizada:

```php
$stmt = $pdo->prepare(
    'SELECT * FROM produtos WHERE id = :id'
);

$stmt->execute([
    'id' => $id
]);

$produto = $stmt->fetch();
```

O exemplo acima é uma referência de evolução do estudo; essa consulta parametrizada ainda não faz parte dos arquivos atuais do repositório.

## 📍 Escopo atual e possibilidades de evolução

Atualmente, o projeto contempla a criação de uma tabela simples, a conexão PHP–MySQL e a recuperação de registros por meio de uma consulta sem parâmetros.

Ainda não estão implementados:

- Exibição dos produtos em uma página HTML.
- Cadastro, atualização e exclusão de produtos.
- Consultas parametrizadas no fluxo principal.
- Validação de formulários.
- Separação em camadas ou arquitetura MVC.
- Interface visual para interação com os dados.

Como evolução, o projeto pode receber uma interface para listar os produtos e, posteriormente, operações CRUD (Create, Read, Update e Delete), mantendo o PDO como camada de acesso ao banco.

## 👨‍💻 Autor

**Kayo Julian**  
Desenvolvedor Full Stack Júnior

- GitHub: [@kayolindo58](https://github.com/kayolindo58)
- Portfólio: [site de Kayo](https://kayolindo58.github.io/site-de-kayo/)
- LinkedIn: [Kayo Alves Mendes](https://www.linkedin.com/in/kayo-alves-mendes-690134424/)

---

Este projeto faz parte dos estudos práticos de PHP e MySQL, com foco nos fundamentos de conexão e manipulação de dados utilizando PDO.
