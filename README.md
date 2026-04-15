# 🤖 Organo - Testes Automatizados com Robot Framework

Projeto de testes automatizados para a aplicação **Organo**, desenvolvido seguindo os padrões **BDD (Behavior Driven Development)** e **Page Object Model**.

## 📋 Descrição

Este projeto automatiza testes funcionais da aplicação Organo, uma plataforma web para gerenciamento de times e colaboradores. Os testes cobrem cenários de preenchimento correto e incorreto de formulários, validação de campos obrigatórios e criação de cards de colaboradores.

## 🏗️ Estrutura do Projeto

```
curso-robot/
├── README.md                          # Este arquivo
├── exercicios.robot                   # Testes básicos iniciais
├── variaveis.md                       # Documentação de variáveis
├── log.html                           # Relatório de logs (gerado)
├── report.html                        # Relatório de testes (gerado)
├── output.xml                         # Output em XML (gerado)
│
├── resources/
│   ├── main.robot                     # Arquivo principal de recursos
│   ├── pages/
│   │   └── cadastro.robot             # Page Object - Página de Cadastro
│   └── shared/
│       └── setup_teardown.robot       # Setup e Teardown compartilhados
│
├── testes/
│   ├── preenchimento_correto.robot    # Testes com dados válidos
│   └── preenchimento_incorreto.robot  # Testes com validações de erro
│
└── results/
    ├── log.html                       # Logs dos testes
    ├── report.html                    # Relatório dos testes
    └── output.xml                     # Arquivo XML dos resultados
```

## 📦 Tecnologias e Dependências

- **Robot Framework**: Framework de automação de testes
- **SeleniumLibrary**: Biblioteca para automação web
- **FakerLibrary**: Geração de dados aleatórios para testes
- **Python 3.x**: Linguagem base

## 🚀 Pré-requisitos

1. Python 3.x instalado
2. Robot Framework instalado
3. SeleniumLibrary instalado
4. FakerLibrary instalado
5. ChromeDriver compatível com sua versão do Chrome
6. Aplicação Organo rodando em `http://localhost:3000/`

### Instalação de Dependências

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
pip install robotframework-faker
```

## 🧪 Testes Implementados

### 1. **Testes de Preenchimento Correto** (`preenchimento_correto.robot`)

#### Teste 1: Criar Card com Dados Válidos

- **Objetivo**: Verificar se ao preencher os campos do formulário corretamente, os dados são inseridos na lista e um novo card é criado no time esperado
- **Passos**:
  1. Preencher campos do formulário com dados válidos
  2. Clicar no botão "Criar card"
  3. Validar que o card foi criado no time esperado
- **Resultado Esperado**: Card visível no time correto

#### Teste 2: Criar Múltiplos Cards

- **Objetivo**: Verificar se é possível criar mais de um card preenchendo os campos corretamente
- **Passos**:
  1. Preencher e criar primeiro card
  2. Preencher e criar segundo card
  3. Validar que existem 3 cards no time
- **Resultado Esperado**: Múltiplos cards criados com sucesso

#### Teste 3: Criar Cards em Todos os Times

- **Objetivo**: Verificar se é possível criar um card para cada time disponível
- **Times Disponíveis**:
  - Programação
  - Front-End
  - Data Science
  - DevOps
  - UX e Design
  - Mobile
  - Inovação e Gestão
- **Passos**:
  1. Para cada time, preencher os campos do formulário
  2. Selecionar o time específico
  3. Clicar em "Criar card"
  4. Validar criação do card
- **Resultado Esperado**: Cards criados em todos os 7 times disponíveis

### 2. **Testes de Preenchimento Incorreto** (`preenchimento_incorreto.robot`)

#### Teste: Validação de Campos Obrigatórios

- **Objetivo**: Verificar se quando um campo obrigatório não for preenchido corretamente, o sistema exibe uma mensagem de erro
- **Passos**:
  1. Clicar no botão "Criar card" sem preencher nenhum campo
  2. Validar que mensagens de erro aparecem para campos obrigatórios
- **Campos Validados**:
  - Nome (id:form-nome-erro)
  - Cargo (id:form-cargo-erro) - com mensagem "O campo cargo deve ser preenchido"
  - Time (id:form-times-erro)
- **Resultado Esperado**: Mensagens de erro exibidas para todos os campos obrigatórios

## 📝 Campos do Formulário

| Campo       | ID/Localizador         | Tipo       | Obrigatório |
| ----------- | ---------------------- | ---------- | ----------- |
| Nome        | `id:form-nome`         | Input Text | ✅ Sim      |
| Cargo       | `id:form-cargo`        | Input Text | ✅ Sim      |
| Imagem      | `id:form-imagem`       | Input Text | ❌ Não      |
| Time        | `class:lista-suspensa` | Select     | ✅ Sim      |
| Botão Criar | `id:form-botao`        | Button     | -           |

## 🎯 Cenários de Teste

### Fluxo Positivo

✅ Preenchimento correto de todos os campos obrigatórios
✅ Criação de card com sucesso
✅ Identificação do card no time esperado
✅ Criação de múltiplos cards
✅ Criação de cards em diferentes times

### Fluxo Negativo

❌ Submissão de formulário vazio
❌ Validação de campos obrigatórios
❌ Exibição de mensagens de erro

## 🔧 Padrões Utilizados

### Page Object Model (POM)

Estrutura que encapsula os elementos da página em arquivos separados para melhor manutenção:

- **`cadastro.robot`**: Contém os keywords e variáveis da página de cadastro

### BDD (Behavior Driven Development)

Os testes são escritos em linguagem natural, facilitando o entendimento:

- **Dado** (Given): Condição inicial
- **Quando** (When): Ação realizada
- **Então** (Then): Resultado esperado

### Generators de Dados

Utiliza **FakerLibrary** para gerar dados aleatórios:

- Nomes: `FakerLibrary.First Name`
- Cargos: `FakerLibrary.Job`
- URLs de Imagens: `FakerLibrary.Image Url`

## 📊 Como Executar os Testes

### Executar todos os testes

```bash
robot testes/
```

### Executar testes específicos

```bash
robot testes/preenchimento_correto.robot
robot testes/preenchimento_incorreto.robot
```

### Executar teste específico

```bash
robot -t "Verificar se ao preencher os campos do formulário corretamente" testes/preenchimento_correto.robot
```

### Executar com tags

```bash
robot --include smoke testes/
```

### Gerar relatório personalizado

```bash
robot --outputdir results/ testes/
```

## 📈 Visualizar Resultados

Após executar os testes, acesse os relatórios gerados:

- **Relatório HTML**: Abra `report.html` no navegador
- **Logs Detalhados**: Abra `log.html` no navegador
- **Output XML**: Arquivo `output.xml` para integração com ferramentas CI/CD

## 🔄 Setup e Teardown

Cada teste automaticamente:

- **Setup**: Abre o navegador e acessa `http://localhost:3000/`
- **Teardown**: Fecha o navegador

```robot
Test Setup       Dado que eu acesse o Organo
Test Teardown    Fechar o navegador
```

## 💡 Dicas de Uso

1. **Debugar testes**: Adicione `Pause Execution` para pausar durante a execução
2. **Logs detalhados**: Use `Log` para imprimir informações
3. **Screenshots**: Adicione `Capture Page Screenshot` para capturar a tela em caso de falha
4. **Esperas**: Use `Sleep` com moderação; prefira `Wait Until Element Is Visible`

## 📚 Recursos Úteis

- [Robot Framework Documentation](https://robotframework.org/robotframework/)
- [SeleniumLibrary](https://github.com/robotframework/SeleniumLibrary)
- [FakerLibrary](https://github.com/guykisel/robotframework-faker)

## 👥 Contribuições

Este projeto foi desenvolvido como parte de um curso de testes com Robot Framework na Alura.

## 📄 Licença

Este projeto é fornecido como material educacional.

---

**Última atualização**: 15 de abril de 2026
**Status**: ✅ Todos os testes implementados e funcionais
