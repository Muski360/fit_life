# Documentação de Especificação de Requisitos de Software (SRS)

## Fit Life

**Padrão de referência:** ISO/IEC/IEEE 29148:2018  
**Versão:** 1.0.0  
**Data:** 2026-04-30  
**Tipo do projeto:** Aplicativo mobile Flutter  
**Gerenciamento de estado:** Provider  

---

## 1. Introdução

### 1.1 Propósito

Este documento descreve os requisitos do aplicativo **Fit Life**, um projeto Flutter simples voltado ao acompanhamento de atividades físicas.

O objetivo da documentação é:

- definir as funcionalidades principais do aplicativo;
- organizar os requisitos funcionais e não funcionais;
- orientar o desenvolvimento das telas;
- servir como base para testes e apresentação do projeto.

---

### 1.2 Escopo

O **Fit Life** será um aplicativo mobile para registrar, acompanhar e visualizar atividades físicas simples.

O sistema permitirá:

- visualizar uma tela inicial de apresentação;
- consultar atividades físicas pendentes e concluídas;
- adicionar novas atividades;
- marcar atividades como concluídas;
- excluir atividades da lista;
- visualizar indicadores em um dashboard;
- alterar o nome do usuário;
- resetar os dados do aplicativo.

O aplicativo não possuirá autenticação, login ou integração com banco de dados externo.

---

### 1.3 Definições, Acrônimos e Siglas

| Termo | Definição |
| ----- | --------- |
| Atividade | Exercício físico cadastrado no aplicativo |
| Atividade pendente | Atividade ainda não marcada como concluída |
| Atividade concluída | Atividade finalizada pelo usuário |
| Dashboard | Tela de resumo com indicadores das atividades |
| Provider | Biblioteca utilizada para gerenciamento de estado no Flutter |

Acrônimos:

- **SRS** - Software Requirements Specification;
- **RF** - Requisito Funcional;
- **RNF** - Requisito Não Funcional;
- **RN** - Regra de Negócio.

---

### 1.4 Visão Geral do Documento

Este documento está organizado em:

- introdução;
- descrição geral do sistema;
- requisitos funcionais;
- requisitos não funcionais;
- regras de negócio;
- modelos do sistema;
- protótipo;
- análise de risco;
- controle de versões.

---

## 2. Descrição Geral do Sistema

### 2.1 Perspectiva do Sistema

O **Fit Life** é uma aplicação mobile standalone desenvolvida em Flutter. O estado da aplicação será controlado com **Provider**, permitindo atualização automática das telas quando os dados forem modificados.

```mermaid
flowchart TD
    Usuario[Usuário] --> Interface[Interface Flutter]
    Interface --> Provider[Provider]
    Provider --> Dados[Lista de atividades e configurações]
    Dados --> Provider
    Provider --> Interface
    Interface --> Usuario
```

---

### 2.2 Funções do Sistema

O sistema deve:

- apresentar o aplicativo ao usuário;
- exibir atividades físicas cadastradas;
- permitir cadastro de novas atividades;
- permitir conclusão de atividades;
- permitir exclusão de atividades;
- calcular dados do dashboard;
- permitir alteração do nome do usuário;
- permitir restauração dos dados iniciais.

---

### 2.3 Classes de Usuários

| Usuário | Descrição |
| ------- | --------- |
| Usuário comum | Pessoa que utiliza o aplicativo para acompanhar atividades físicas |

---

### 2.4 Ambiente Operacional

O aplicativo deverá funcionar em ambiente mobile compatível com Flutter, principalmente:

- Android;
- emuladores Android;
- dispositivos físicos Android.

---

### 2.5 Restrições

- O aplicativo não terá tela de login.
- O aplicativo não utilizará banco de dados externo.
- O aplicativo será desenvolvido com Flutter.
- O gerenciamento de estado deverá utilizar Provider.
- A navegação principal deverá utilizar BottomNavigationBar.
- A BottomNavigationBar deverá ser organizada como widget reutilizável, podendo ser importada nas telas.
- O projeto terá quatro telas principais.

---

### 2.6 Suposições

- O usuário possui conhecimentos básicos para utilizar aplicativos mobile.
- O volume de dados será pequeno.
- As atividades iniciais serão carregadas localmente no aplicativo.
- Os dados podem ser mantidos em memória durante a execução do protótipo.

---

## 3. Requisitos do Sistema

### 3.1 Requisitos Funcionais

#### RF-001: Exibir Tela Inicial

**Descrição:** O sistema deve exibir uma tela inicial de apresentação do aplicativo.

- **Prioridade:** Alta
- **Versão:** 1.0
- **Data:** 2026-04-30

**Critérios de Aceitação:**

- [ ] Deve exibir o nome do aplicativo.
- [ ] Deve exibir um slogan ou mensagem relacionada à saúde e atividades físicas.
- [ ] Deve exibir uma imagem ou ilustração fitness.
- [ ] Deve exibir o nome do usuário.
- [ ] Não deve possuir login.
- [ ] Deve permitir navegação para as demais telas por meio da BottomNavigationBar.

---

#### RF-002: Listar Atividades Físicas

**Descrição:** O sistema deve exibir a lista de atividades físicas cadastradas.

- **Prioridade:** Alta
- **Versão:** 1.0
- **Data:** 2026-04-30

**Critérios de Aceitação:**

- [ ] Deve exibir atividades pendentes.
- [ ] Deve exibir atividades concluídas.
- [ ] Deve iniciar com as atividades Caminhada, Corrida e Alongamento.
- [ ] Cada atividade deve apresentar nome, dificuldade e tempo para conclusão.

---

#### RF-003: Adicionar Atividade Física

**Descrição:** O sistema deve permitir o cadastro de uma nova atividade física.

- **Prioridade:** Alta
- **Versão:** 1.0
- **Data:** 2026-04-30

**Critérios de Aceitação:**

- [ ] Deve existir um botão para adicionar exercício.
- [ ] O cadastro deve receber nome da atividade.
- [ ] O cadastro deve receber nível de dificuldade.
- [ ] O cadastro deve receber tempo usado para concluir a atividade.
- [ ] A nova atividade deve ser adicionada à lista de atividades pendentes.
- [ ] A interface deve ser atualizada via Provider.

---

#### RF-004: Concluir Atividade Física

**Descrição:** O sistema deve permitir marcar uma atividade como concluída.

- **Prioridade:** Alta
- **Versão:** 1.0
- **Data:** 2026-04-30

**Critérios de Aceitação:**

- [ ] Cada atividade pendente deve possuir uma opção para marcar como concluída.
- [ ] Ao concluir, a atividade deve deixar de ser pendente.
- [ ] A atividade concluída deve ser considerada nos indicadores do dashboard.
- [ ] A interface deve ser atualizada via Provider.

---

#### RF-005: Excluir Atividade Física

**Descrição:** O sistema deve permitir excluir uma atividade da lista.

- **Prioridade:** Média
- **Versão:** 1.0
- **Data:** 2026-04-30

**Critérios de Aceitação:**

- [ ] Cada atividade deve possuir uma opção de exclusão.
- [ ] Ao excluir, a atividade deve ser removida da lista.
- [ ] Os dados do dashboard devem ser recalculados.
- [ ] A interface deve ser atualizada via Provider.

---

#### RF-006: Exibir Dashboard

**Descrição:** O sistema deve exibir uma tela de dashboard com indicadores das atividades.

- **Prioridade:** Alta
- **Versão:** 1.0
- **Data:** 2026-04-30

**Critérios de Aceitação:**

- [ ] Deve exibir a quantidade de atividades concluídas.
- [ ] Deve exibir a quantidade de atividades pendentes.
- [ ] Deve exibir o tempo total de treino.
- [ ] Deve exibir o nome do usuário.
- [ ] Deve exibir a porcentagem de atividades por nível de dificuldade.
- [ ] Os indicadores devem ser atualizados automaticamente via Provider.

---

#### RF-007: Calcular Porcentagem por Dificuldade

**Descrição:** O sistema deve calcular a porcentagem de atividades por nível de dificuldade.

- **Prioridade:** Média
- **Versão:** 1.0
- **Data:** 2026-04-30

**Critérios de Aceitação:**

- [ ] Deve considerar as dificuldades fácil, média e difícil.
- [ ] Deve calcular a porcentagem com base no total de atividades cadastradas.
- [ ] Deve arredondar os valores exibidos.
- [ ] Exemplo: se existir uma atividade fácil, uma média e uma difícil, cada dificuldade deverá representar aproximadamente 33%.

---

#### RF-008: Alterar Nome do Usuário

**Descrição:** O sistema deve permitir alterar o nome do usuário na tela de configurações.

- **Prioridade:** Média
- **Versão:** 1.0
- **Data:** 2026-04-30

**Critérios de Aceitação:**

- [ ] Deve existir um campo para alterar o nome do usuário.
- [ ] O nome atualizado deve aparecer na tela inicial.
- [ ] O nome atualizado deve aparecer na dashboard.
- [ ] A interface deve ser atualizada via Provider.

---

#### RF-009: Resetar Dados

**Descrição:** O sistema deve permitir resetar os dados do aplicativo.

- **Prioridade:** Alta
- **Versão:** 1.0
- **Data:** 2026-04-30

**Critérios de Aceitação:**

- [ ] Deve existir uma opção para resetar dados na tela de configurações.
- [ ] O reset deve restaurar as três atividades iniciais: Caminhada, Corrida e Alongamento.
- [ ] O reset deve limpar atividades adicionadas pelo usuário.
- [ ] O reset deve restaurar o estado inicial do dashboard.
- [ ] A interface deve ser atualizada via Provider.

---

#### RF-010: Navegar Entre Telas

**Descrição:** O sistema deve permitir navegação entre as quatro telas principais usando BottomNavigationBar.

- **Prioridade:** Alta
- **Versão:** 1.0
- **Data:** 2026-04-30

**Critérios de Aceitação:**

- [ ] A navegação deve conter acesso à Tela Inicial.
- [ ] A navegação deve conter acesso à Tela de Atividades Físicas.
- [ ] A navegação deve conter acesso à Tela Dashboard.
- [ ] A navegação deve conter acesso à Tela de Configurações.
- [ ] A BottomNavigationBar deve ser criada como widget reutilizável.

---

### 3.2 Requisitos Não Funcionais

#### RNF-001: Usabilidade

**Descrição:** A interface deve ser simples, clara e intuitiva.

---

#### RNF-002: Responsividade

**Descrição:** O layout deve se adaptar adequadamente a diferentes tamanhos de tela mobile.

---

#### RNF-003: Desempenho

**Descrição:** As ações do usuário devem atualizar a interface em tempo curto, preferencialmente inferior a 1 segundo.

---

#### RNF-004: Organização do Código

**Descrição:** O código deve possuir separação de responsabilidades, com models, providers, telas e widgets organizados em arquivos próprios.

---

#### RNF-005: Gerenciamento de Estado

**Descrição:** O estado das atividades, dashboard, nome do usuário e navegação deve ser controlado com Provider.

---

#### RNF-006: Manutenibilidade

**Descrição:** O projeto deve utilizar nomes claros, padronizados e componentes reutilizáveis.

---

#### RNF-007: Validação de Dados

**Descrição:** O cadastro de atividades deve validar campos obrigatórios e impedir valores inválidos.

---

## 4. Regras de Negócio

| Regra de Negócio | Descrição |
| ---------------- | --------- |
| RN-001 | Toda atividade deve possuir nome, dificuldade e tempo de conclusão |
| RN-002 | O nome da atividade não pode ser vazio |
| RN-003 | O tempo da atividade deve ser maior que zero |
| RN-004 | A dificuldade deve ser classificada como fácil, média ou difícil |
| RN-005 | Atividades concluídas devem ser contabilizadas no dashboard |
| RN-006 | Atividades pendentes devem ser contabilizadas no dashboard |
| RN-007 | O tempo total de treino deve considerar as atividades concluídas |
| RN-008 | O reset deve restaurar as atividades iniciais do sistema |
| RN-009 | A alteração do nome do usuário deve refletir na tela inicial e na dashboard |

---

## 5. Telas do Aplicativo

### 5.1 Tela Inicial

A tela inicial deve apresentar o aplicativo ao usuário.

Elementos esperados:

- nome do aplicativo;
- slogan ou frase motivacional;
- imagem ou ilustração fitness;
- nome do usuário;
- acesso às demais telas pela BottomNavigationBar.

---

### 5.2 Tela de Atividades Físicas

A tela de atividades físicas será a principal área de interação do usuário com os exercícios.

Atividades iniciais:

| Nome | Dificuldade | Tempo |
| ---- | ----------- | ----- |
| Caminhada | Fácil | 30 minutos |
| Corrida | Média | 25 minutos |
| Alongamento | Fácil | 15 minutos |

Funcionalidades esperadas:

- listar atividades;
- adicionar exercício;
- marcar atividade como concluída;
- excluir atividade;
- atualizar dados via Provider.

---

### 5.3 Tela Dashboard

A dashboard deve apresentar os indicadores consolidados do aplicativo.

Dados exibidos:

- nome do usuário;
- atividades concluídas;
- atividades pendentes;
- tempo total de treino;
- porcentagem de atividades por dificuldade.

---

### 5.4 Tela de Configurações

A tela de configurações deve ser simples e conter apenas ajustes básicos.

Funcionalidades esperadas:

- alterar nome do usuário;
- resetar dados do aplicativo.

---

## 6. Modelos do Sistema

### 6.1 Diagrama de Casos de Uso

```mermaid
flowchart LR
    Usuario[Usuário] --> UC1[Visualizar tela inicial]
    Usuario --> UC2[Adicionar atividade]
    Usuario --> UC3[Concluir atividade]
    Usuario --> UC4[Excluir atividade]
    Usuario --> UC5[Visualizar dashboard]
    Usuario --> UC6[Alterar nome]
    Usuario --> UC7[Resetar dados]
```

---

### 6.2 Diagrama de Classes

```mermaid
classDiagram
    class Atividade {
        +String nome
        +String dificuldade
        +int tempoMinutos
        +bool concluida
    }

    class FitLifeProvider {
        +String nomeUsuario
        +List atividades
        +adicionarAtividade()
        +concluirAtividade()
        +excluirAtividade()
        +alterarNomeUsuario()
        +resetarDados()
        +calcularDashboard()
    }

    class TelaInicial {
        +renderizar()
    }

    class TelaAtividades {
        +renderizar()
    }

    class TelaDashboard {
        +renderizar()
    }

    class TelaConfiguracoes {
        +renderizar()
    }

    class BottomNavigationWidget {
        +navegar()
    }

    FitLifeProvider --> Atividade
    TelaInicial --> FitLifeProvider
    TelaAtividades --> FitLifeProvider
    TelaDashboard --> FitLifeProvider
    TelaConfiguracoes --> FitLifeProvider
    TelaInicial --> BottomNavigationWidget
    TelaAtividades --> BottomNavigationWidget
    TelaDashboard --> BottomNavigationWidget
    TelaConfiguracoes --> BottomNavigationWidget
```

---

### 6.3 Diagrama de Sequência: Concluir Atividade

```mermaid
sequenceDiagram
    Usuario ->> TelaAtividades: seleciona concluir atividade
    TelaAtividades ->> FitLifeProvider: concluirAtividade()
    FitLifeProvider ->> FitLifeProvider: atualiza lista e métricas
    FitLifeProvider ->> TelaAtividades: notifica alteração
    FitLifeProvider ->> TelaDashboard: atualiza indicadores
```

---

## 7. Protótipo

O protótipo do aplicativo **Fit Life** foi desenvolvido em **média fidelidade**, com o objetivo de representar a organização visual das telas, a navegação principal e os componentes esperados antes da implementação final.

O protótipo contempla as seguintes telas:

- Tela Inicial;
- Tela de Atividades Físicas;
- Tela Dashboard;
- Tela de Configurações.

O protótipo foi criado no Figma e pode ser acessado pelo link abaixo:

[Protótipo Fit Life - Média Fidelidade](https://www.figma.com/design/CqCjdKArIgNvZ4pPlMN9rR/FitLife---Murilo?node-id=0-1&t=wAofNFqBIfVzk80o-1)

---

## 8. Análise de Risco

| Risco | Impacto | Mitigação |
| ----- | ------- | --------- |
| Dados não atualizarem na interface | Alto | Utilizar Provider corretamente e testar mudanças de estado |
| Cadastro com dados inválidos | Médio | Validar campos obrigatórios antes de salvar |
| Cálculo incorreto da dashboard | Médio | Criar métodos específicos para cálculo dos indicadores |
| Navegação confusa | Médio | Utilizar BottomNavigationBar com ícones e rótulos claros |
| Código desorganizado | Médio | Separar providers, models, screens e widgets |

---

## 9. Critérios Gerais de Aceitação

- [ ] O aplicativo deve possuir quatro telas principais.
- [ ] A navegação deve funcionar pela BottomNavigationBar.
- [ ] A BottomNavigationBar deve ser um widget reutilizável.
- [ ] O aplicativo deve iniciar com Caminhada, Corrida e Alongamento.
- [ ] O usuário deve conseguir adicionar uma atividade.
- [ ] O usuário deve conseguir concluir uma atividade.
- [ ] O usuário deve conseguir excluir uma atividade.
- [ ] O dashboard deve atualizar automaticamente.
- [ ] O usuário deve conseguir alterar seu nome.
- [ ] O usuário deve conseguir resetar os dados.
- [ ] O estado principal do aplicativo deve ser controlado com Provider.

---

## 10. Controle de Versões

### 10.1 Histórico de Alterações

| Versão | Data | Autor | Modificação |
| ------ | ---- | ----- | ----------- |
| 1.0.1 | 2026-04-30 | Murilo | Adição da seção de protótipo em média fidelidade |
| 1.0.0 | 2026-04-30 | Murilo | Versão inicial da documentação SRS do Fit Life |

---

### 10.2 Aprovações

| Papel | Nome | Data | Assinatura |
| ----- | ---- | ---- | ---------- |
| Stakeholder | Professor/Orientador | 2026-04-30 | [] |
| Desenvolvedor | Murilo | 2026-04-30 | [] |
