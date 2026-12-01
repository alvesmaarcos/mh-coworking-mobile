workspace "Coworking Monte Horebe" "Arquitetura C4 da API de reservas, organizada em camadas de Clean Architecture conforme o código existente." {

    model {
        cliente = person "Cliente" "Consulta salas, horários e faz/cancela reservas" {
            tags "Cliente"
        }

        administrador = person "Administrador" "Gerencia salas e acompanha reservas" {
            tags "Administrador"
        }

        email = softwareSystem "Sistema de E-mail" "Serviço externo para envio de confirmações, lembretes e cancelamentos de reservas." {
            tags "Externo"
        }

        coworking = softwareSystem "MH Coworking" "Plataforma de reservas de salas e espaços de coworking." {
            app = container "App Mobile (FrontEnd)" "Fornece todas as funcionalidades de consulta, reserva de salas e gestão administrativa via dispositivos móveis." "React Native / TypeScript"

            api = container "API (Backend)" "Fornece a lógica de negócios de reservas e autenticação via API JSON/HTTPS, serve imagens estáticas (/public) e documentação Swagger (/docs)." "TypeScript, Node.js, Express 5, better-sqlite3" {
                group "Configuração e inicialização" {
                    server = component "Inicializador da API" "Carrega o ambiente, cria o backend e inicia o processo HTTP na porta configurada." "backend/src/main/server.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    composition = component "Raiz de composição" "Instancia infraestrutura, casos de uso, controllers e rotas, injetando suas dependências." "backend/src/main/composition.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    paths = component "Resolvedor de caminhos" "Resolve os diretórios raiz usados em código-fonte e build." "backend/src/main/paths.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                }

                group "Adaptadores de entrada — HTTP" {
                    httpApp = component "Aplicação HTTP" "Configura Express, Swagger, arquivos públicos e tratamento de erros." "backend/src/adapters/http/app.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    httpRoutes = component "Rotas HTTP" "Registra endpoints e associa controllers e middleware de autenticação." "backend/src/adapters/http/routes.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    authMiddleware = component "Autenticação" "Valida tokens usando o serviço de tokens e protege rotas." "backend/src/adapters/http/auth.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    authenticatedUser = component "Usuário autenticado" "Extrai da requisição o usuário autenticado e seu perfil." "backend/src/adapters/http/authenticatedUser.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    usuarioController = component "Controller de usuários" "Adapta requisições e respostas HTTP aos casos de uso de usuários." "backend/src/adapters/http/controllers/usuarioController.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    salaController = component "Controller de salas" "Adapta requisições e respostas HTTP aos casos de uso de salas." "backend/src/adapters/http/controllers/salaController.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    reservaController = component "Controller de reservas" "Adapta requisições e respostas HTTP aos casos de uso de reservas." "backend/src/adapters/http/controllers/reservaController.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                }

                group "Aplicação — casos de uso e portas" {
                    usuarioUseCases = component "Casos de uso de usuários" "Coordena cadastro, login, perfil e recuperação de senha." "backend/src/application/use-cases/usuarioUseCases.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    salaUseCases = component "Casos de uso de salas" "Coordena criação, consulta, atualização e exclusão de salas." "backend/src/application/use-cases/salaUseCases.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    reservaUseCases = component "Casos de uso de reservas" "Coordena horários, criação, consulta e cancelamento de reservas." "backend/src/application/use-cases/reservaUseCases.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    ports = component "Portas da aplicação" "Define contratos para repositórios, segurança, e-mail e relógio." "backend/src/application/ports.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                }

                group "Domínio" {
                    domainModels = component "Modelos de domínio" "Define tipos e modelos usados pelas regras e casos de uso." "backend/src/domain/models.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    domainError = component "Erros de domínio" "Representa erros de negócio tratados pelos adaptadores." "backend/src/domain/DomainError.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    reservationRules = component "Regras de reserva" "Valida datas, horários de funcionamento e se a reserva é futura." "backend/src/domain/reservaRules.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                }

                group "Adaptadores de saída — infraestrutura" {
                    usuarioRepository = component "Repositório de usuários" "Implementa a persistência de usuários em SQLite." "backend/src/infrastructure/database/usuarioRepository.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    salaRepository = component "Repositório de salas" "Implementa a persistência de salas em SQLite." "backend/src/infrastructure/database/salaRepository.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    reservaRepository = component "Repositório de reservas" "Implementa a persistência e consulta de reservas em SQLite." "backend/src/infrastructure/database/reservaRepository.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    databaseAdapter = component "Adaptador de banco de dados" "Abre a conexão SQLite, inicializa os schemas e cria o administrador inicial." "backend/src/infrastructure/database/database.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    usuarioSchema = component "Schema de usuários" "Inicializa a tabela de usuários." "backend/src/infrastructure/database/usuarioSchema.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    salaSchema = component "Schema de salas" "Inicializa a tabela de salas." "backend/src/infrastructure/database/salaSchema.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    reservaSchema = component "Schema de reservas" "Inicializa a tabela de reservas." "backend/src/infrastructure/database/reservaSchema.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    security = component "Segurança" "Implementa hashing de senhas e emissão/validação de tokens." "backend/src/infrastructure/security.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                    emailSender = component "Envio de e-mail" "Implementa o envio de mensagens por SMTP." "backend/src/infrastructure/email.ts" {
                        url http://localhost:8080/workspace/1/diagrams#C4-codigo
                    }
                }
            }

            banco = container "Database" "Armazena usuários, salas e reservas" "SQLite3 (database.db)" {
                tags "Database"
            }

            administrador -> app "Gerencia salas e acompanha reservas usando" "HTTPS"
            cliente -> app "Consulta salas e faz/cancela reservas usando" "HTTPS"
            app -> api "Consulta dados e baixa imagens estáticas de" "JSON / HTTPS / JWT"
            api -> email "Dispara e-mails transacionais via" "SMTP / API"
            api -> banco "Lê e grava usuários, salas e reservas em" "SQL (better-sqlite3)"

            server -> composition "Inicia e monta"
            server -> paths "Resolve caminhos"
            composition -> databaseAdapter "Cria a conexão"
            composition -> usuarioRepository "Injeta"
            composition -> salaRepository "Injeta"
            composition -> reservaRepository "Injeta"
            composition -> security "Injeta os serviços de segurança"
            composition -> emailSender "Injeta o serviço de e-mail"
            composition -> usuarioUseCases "Monta"
            composition -> salaUseCases "Monta"
            composition -> reservaUseCases "Monta"
            composition -> usuarioController "Monta"
            composition -> salaController "Monta"
            composition -> reservaController "Monta"
            composition -> authMiddleware "Monta"
            composition -> httpRoutes "Monta"
            composition -> httpApp "Monta"
            httpApp -> httpRoutes "Registra as rotas"
            httpApp -> domainError "Converte erros de domínio em respostas HTTP"
            httpRoutes -> usuarioController "Encaminha requisições"
            httpRoutes -> salaController "Encaminha requisições"
            httpRoutes -> reservaController "Encaminha requisições"
            httpRoutes -> authMiddleware "Protege rotas autenticadas"
            usuarioController -> authenticatedUser "Obtém o usuário autenticado"
            salaController -> authenticatedUser "Obtém o usuário autenticado"
            reservaController -> authenticatedUser "Obtém o usuário autenticado"
            usuarioController -> usuarioUseCases "Executa casos de uso"
            salaController -> salaUseCases "Executa casos de uso"
            reservaController -> reservaUseCases "Executa casos de uso"
            usuarioUseCases -> ports "Usa contratos"
            salaUseCases -> ports "Usa contratos"
            reservaUseCases -> ports "Usa contratos"
            usuarioUseCases -> domainModels "Usa modelos"
            salaUseCases -> domainModels "Usa modelos"
            reservaUseCases -> domainModels "Usa modelos"
            usuarioUseCases -> domainError "Sinaliza erros de negócio"
            salaUseCases -> domainError "Sinaliza erros de negócio"
            reservaUseCases -> domainError "Sinaliza erros de negócio"
            reservaUseCases -> reservationRules "Aplica regras de reserva"
            ports -> domainModels "Usa tipos de domínio"
            authMiddleware -> ports "Usa o contrato de tokens"
            authMiddleware -> domainError "Sinaliza erros de autenticação"
            authenticatedUser -> domainModels "Usa tipos de domínio"
            usuarioRepository -> ports "Implementa o contrato"
            salaRepository -> ports "Implementa o contrato"
            reservaRepository -> ports "Implementa o contrato"
            usuarioRepository -> domainModels "Usa modelos"
            salaRepository -> domainModels "Usa modelos"
            reservaRepository -> domainModels "Usa modelos"
            usuarioRepository -> databaseAdapter "Executa consultas SQL"
            salaRepository -> databaseAdapter "Executa consultas SQL"
            reservaRepository -> databaseAdapter "Executa consultas SQL"
            databaseAdapter -> usuarioSchema "Inicializa"
            databaseAdapter -> salaSchema "Inicializa"
            databaseAdapter -> reservaSchema "Inicializa"
            security -> ports "Implementa contratos de segurança"
            security -> domainModels "Usa tipos de domínio"
            emailSender -> ports "Implementa o contrato de e-mail"
            databaseAdapter -> banco "Lê e grava" "SQLite"
        }

    }

    views {
        systemContext coworking "C1-contexto" {
            title "C1 — Contexto do sistema"
            include *
            autoLayout lr
        }

        container coworking "C2-containers" {
            title "C2 — Containers"
            include *
            autoLayout tb
        }

        component api "C3-componentes" {
            title "C3 — Componentes da API (Clean Architecture)"
            include *
            autoLayout lr 250 180
        }

        image api "C4-codigo" {
            title "C4 — Código UML da API (TypeScript)"
            description "Diagrama UML gerado do código TypeScript do backend: classes, interfaces, tipos e suas relações."
            image "c4-codigo.svg"
        }

        styles {
            element "Cliente" {
                background "#08427b"
                color "#ffffff"
                shape Person
            }
            element "Administrador" {
                background "#08427b"
                color "#ffffff"
                shape Person
            }
            element "Software System" {
                background "#0f766e"
                color "#ffffff"
            }
            element "Container" {
                background "#438dd5"
                color "#ffffff"
            }
            element "Component" {
                background "#2563eb"
                color "#ffffff"
            }
            element "Database" {
                background "#438dd5"
                color "#ffffff"
                shape Cylinder
            }
            element "Externo" {
                background "#999999"
                color "#ffffff"
            }
            element "Code" {
                background "#334155"
                color "#ffffff"
                shape Component
            }
            relationship "Relationship" {
                color "#475569"
                thickness 2
            }
        }
    }
}
