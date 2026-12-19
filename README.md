# Estudos de Dados

Passos de um estudante solo rumo à análise de dados.
Aqui ficam os meus exercícios de **Python** e **SQL**, organizados por tema.

## 🗂️ Estrutura

```
estudos-dados/
├── python/
│   ├── anotacoes.md
│   ├── 01-basico/
│   └── 02-projetos-pequenos/
└── sql/
    ├── 01-select-basico/
    ├── 02-distinct-e-comparacao/
    └── 03-where-e-filtros/
```

## 🐍 Python

Minhas [anotações de estudo](python/anotacoes.md) (tipos de dados, operadores, f-strings) ficam junto dos exercícios.

### 01-basico

| Arquivo | O que pratica |
|---|---|
| `desafio_c1.py` | Entrada de dados e conta simples (idade no ano que vem) |
| `desafio_c2.py` | Divisão de conta entre pessoas, com arredondamento |
| `exercicio_aula12.py` | Cálculo de IMC |

### 02-projetos-pequenos

| Arquivo | O que pratica |
|---|---|
| `desconto.py` | Desconto por faixa de valor (`if`/`elif`/`else`) |
| `conversor_tempo.py` | Segundos para horas, minutos e segundos (`//` e `%`) |
| `passa_tempo.py` | Cadastro de check-in de hotel com `input` e decisões |
| `caixa_lanchonete.py` | Fechamento de caixa: faturamento, gorjeta, lucro e estoque |
| `analise_credito.py` | Análise de crédito: tempo mínimo de emprego e parcela até 30% da renda |

## 🗃️ SQL

Exercícios feitos em uma base de exemplo de vendas (tabelas `DimProduct`, `DimCustomer`, `DimStore` e `FactSales`).

| Exercício | O que pratica | O que eu descobri |
|---|---|---|
| 1 | `SELECT *` para conferir as bases | 2.517 produtos cadastrados; base de clientes com 18.869 registros, uma leve queda que merece atenção |
| 2 | `SELECT` de colunas específicas e apelidos com `AS` | Lista de clientes com ID, nome, e-mail e data de nascimento |
| 3 | `TOP`, `TOP PERCENT` e `ORDER BY` | Os 100 primeiros clientes e os primeiros 20% da base |
| 4 | `DISTINCT` | Lista de fornecedores (fabricantes) sem repetição |
| 5 | Comparação entre `FactSales` e `DimProduct` | 2.516 produtos vendidos contra 2.517 cadastrados: um produto nunca foi vendido |
| `orderby_desc_asc.sql` | `ORDER BY` com `DESC` e `ASC` | As 100 lojas com mais funcionários, em ordem decrescente |
| `where_and_or_not.sql` | `WHERE` com `AND`, `OR` e `NOT` | Filtros de produtos por marca e por cor |
| `where_orderby_as.sql` | `WHERE`, `ORDER BY` e apelidos com `AS` | Produtos a partir de 1000, filtro por marca e por data de nascimento dos clientes |

## 🚧 Próximos passos

- Descobrir **qual** é o produto que nunca foi vendido (usando `JOIN`)
- Agregações com `GROUP BY`
