# Array

## Formas de criar array:

1. Manual

```ocaml
let arr = [|1; 2; 3;|]
```

2. tamanho constante

```ocaml
(* Array de tamanho 10 inicializado com 0 *)
let arr = Array.make 10 0
```

3.  Tamanho dinâmico

```ocaml
(* Array init : int -> ('a -> 'a) *)
let pares = Array.init 5 (fun i -> i * 2)

```

## Acesso e modificação

| Operação | Sintaxe | Complexidade|
|---|---|---|
| Ler  | `arr.(i)` | O(1)|
| Escrever | `arr.(i) <- novo_valor` | O(1) |
|Tamanho | Array.length arr | O(1)


## Matrizes

```ocaml
(* Cria uma matriz 3x3 com 0 *)
let matrix = Array.make_matrix 3 3 0

(* Acessando a linha 1, coluna 2*)
let valor = matrix.(1).(2)

(* modificando *)

matrix.(1).(2) <- 42

```

## Funções Úteis

`Array.iter`: Executa uma função para cada elemento (útil para imprimir).

`Array.map`: Cria um novo array transformando os elementos do antigo.

`Array.fold_left`: Acumula os valores (ex: para somar o array).

`Array.sort`: Ordena o array in-place (modifica o original). É muito rápido.

`Array.cop`: Para copiar um array
