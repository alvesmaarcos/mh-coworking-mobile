# mh-coworking-mobile

## Identificação da Equipe
Disciplina: Desenvolvimento de Software para Dispositivos Móveis
Período: 2026.2
Projeto: MH Coworking Mobile
Equipe:
| Nome completo | Matrícula | Turma | Turno | GitHub |
| :---          |  :---:    | :---: | :---: |  ---:  |
Anna Beatryz Arruda Ferreira | 566366 | T01 | Tarde | @beatryzarruda
Davi Sousa Facundo | 565910 | T01   | Tarde | @dsfacundo
Enzo Hariel Ferreira Gaspar | 566785 | T01 | Tarde | @harielfr
Marcos Emanuel Alves Dias | 568099 | T01 | Tarde | @alvesmaarcos
Rodrigo Rodrigues de Sousa | 570418 | T01 | Tarde | @rudriguu2099
Victor Emanuel Silva de Queiroz | 567683 | T01 | Tarde | @victtorqueiroz

### Descrição do projeto
### Escritório de Corworking em Quixadá
- Aluguel de salas de escritório, reunião e multiuso, com ambiente profissional.

### Desafios
- Gestão dos aluguéis complexa: 
O escritório precisa gerir seus aluguéis
através do WhatsApp e agenda manual e
física, com alto risco de conflitos não
percebidos.
- Contato excessivo para tarefas repetitivas: 
Clientes frequentes podem perder o interesse
se precisarem entrar em contato constante
sempre que quiserem uma nova reserva.
- Falta de acesso à informação: 
A empresa no momento fornece informações
sobre reservas apenas após o cliente entrar
em contato no WhatsApp slecionando uma
sala por determinado prazo.

### API REST
Tecnologias:
- Node.js;
- Express 5 para implementação da API REST;
- SQLite e better-sqlite3 para persistência de dados;
- JSON Web Token (JWT) para autenticação e autorização;
- bcrypt para proteção das senhas;
- Swagger/OpenAPI para documentação dos endpoints;

**Pré-requisitos:**

- Node.js 22.13+, 24.3+ ou 26+, conforme as versões suportadas pelo projeto;
- npm;
- Git.

**Instalação:**

```bash
git clone https://github.com/alvesmaarcos/mh-coworking-mobile.git
cd mh-coworking-mobile
npm install
```

Crie um arquivo `.env` na raiz do projeto a partir do `.env.example`.

**Variáveis de ambiente:**

| Variável | Finalidade | Obrigatoriedade |
| --- | --- | --- |
| JWT_SECRET | Chave secreta para assinatura e validação dos tokens JWT | Obrigatória |
| DATABASE_PATH | Caminho do banco SQLite (padrão: database.db) | Opcional |
| PORT | Porta do servidor (padrão: 3000) | Opcional |
| SMTP_HOST | Servidor de envio de e-mails | Opcional |
| SMTP_PORT | Porta do servidor SMTP (padrão: 587) | Opcional |
| SMTP_USER | Usuário de autenticação SMTP | Conforme o provedor |
| SMTP_PASS | Senha de autenticação SMTP | Conforme o provedor |
| SMTP_FROM | Remetente dos e-mails | Conforme o provedor |

Caso o SMTP não seja configurado, os códigos de recuperação de senha serão exibidos no console do backend para fins de desenvolvimento.

**Inicialização em desenvolvimento:**

```bash
cd backend
npm run dev
```

**Compilação e execução:**

```bash
cd backend
npm run build
npm start
```

**Visualização do Front-end:**

```bash
cd frontend
npx expo start
```



- API: http://localhost:3000
- Swagger: http://localhost:3000/docs

Persistência: Os dados são armazenados em um banco de dados relacional SQLite, cujo arquivo padrão é `database.db`, localizado na raiz do repositório.

A comunicação com o banco é realizada pela biblioteca better-sqlite3, utilizando consultas SQL parametrizadas e repositórios que implementam as interfaces definidas pela camada de aplicação.

As tabelas `usuarios`, `salas` e `reservas` são inicializadas automaticamente durante a execução do backend.

A integridade dos dados é parcialmente garantida por restrições de chave primária, obrigatoriedade de atributos, unicidade de e-mail e unicidade da combinação de sala, data e horário.

As senhas são armazenadas utilizando hash bcrypt. As imagens das salas são disponibilizadas pelo backend no diretório `backend/public/`, com suas referências armazenadas no banco.

Os códigos temporários de recuperação de senha são mantidos em memória e não são persistidos no SQLite.

Os registros do banco permanecem armazenados após a reinicialização da aplicação.

### Aplicação mobile
Protótipo: [https://www.figma.com/design/EcmgaXu8swxlAUBezGu7RW/MH-coworking?node-id=0-1&t=a1XBx8PYoqbjKC18-1]
### Organização Git

main: [https://github.com/alvesmaarcos/mh-coworking-mobile].

develop: [[https://github.com/alvesmaarcos/mh-coworking-mobile/tree/dev]]. 

feature/*:[https://github.com/alvesmaarcos/mh-coworking-mobile/branches]. 
