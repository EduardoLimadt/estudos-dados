# Mini-projeto: perguntas de negócio em SQL

Projeto de prática: respondi perguntas de negócio usando SQL numa base de exemplo de vendas.
Usei o que já tinha estudado: `SELECT`, `WHERE`, `AND/OR/NOT`, `ORDER BY`, `TOP`, `DISTINCT` e `IS NOT NULL`.

## Perguntas e o que eu descobri

| # | Pergunta | O que eu descobri |
|---|---|---|
| 1 | Quais são os 10 produtos mais caros? | 7 dos 10 produtos mais caros são o mesmo produto, em cores diferentes |
| 2 | Quais produtos Contoso, Silver ou Blue, custam 1000 ou mais? | 13 produtos |
| 3 | Quais são as 10 lojas com mais funcionários? | A loja online lidera, com 325 funcionários. Da 4ª até a 29ª posição todas têm 95, então o top 10 tem um empate longo |
| 4 | Quais clientes nasceram depois de 1990? | Ninguém: o cliente mais novo nasceu em 26/12/1980. Os 385 cadastros sem data são clientes empresa |
| 5 | Quais cores de produto existem na base? | 16 cores diferentes |

As consultas estão no arquivo [perguntas.sql](perguntas.sql).

## O que aprendi

- O SQL resolve o `AND` antes do `OR`, então precisei de parênteses pra combinar as cores com marca e preço.
- Data precisa de aspas e do formato ano-mês-dia.
- `NULL` não se compara com `=` nem com `>`: uso `IS NOT NULL`. E resultado vazio nem sempre é erro, às vezes é o que os dados mostram.
