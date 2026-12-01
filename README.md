# Merge Sort em MIPS

Trabalho final de Projetos Digitais e Microprocessadores (CI1210), UFPR, 2026/2.

O programa divide o vetor recursivamente com `merge_sort` e junta as metades com `merge`, usando trocas entre elementos vizinhos. A pilha guarda os parâmetros e os registradores de cada chamada.

## Como executar

1. Abra o [simulador MIPS do Izalorran](https://simulador.izalorran.com/).
2. Cole o conteúdo de `merge_sort.asm` na aba Assembly.
3. Selecione **Editar programa** e clique em **Montar e substituir**.
4. Selecione DEC e execute com o botão Programa.

O vetor começa no endereço 0 e a pilha no endereço 256. O código utiliza `addi` e `sw` para inicializar o vetor.

Entrada: `38 27 43 3 9 82 10`

Saída: `3 9 10 27 38 43 82`

Na simulação, o vetor foi ordenado em 711 ciclos e o `$sp` retornou a 256. Os elementos ordenados ficam na memória e nos registradores `$t0` a `$t6`.

Para alterar a quantidade de elementos, ajuste a inicialização, o último índice em `$a2` e as leituras no final do código.

## Relatório

O [relatório em PDF](relatorio/relatorio.pdf) e o código LaTeX estão na pasta `relatorio/`, junto com o template SBC e as capturas da simulação.

No Overleaf, importe o conteúdo da pasta e selecione `sbc-template.tex` como documento principal.

## Autor

Miguel Honczaryk Ribeiro

