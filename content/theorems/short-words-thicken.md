---
name: 'Open neighbourhoods of finite alphabets'
kind: general
concerns:
  operators: [short-words]
  properties: []
status: lean
lean: TopologyByExample.ShortWord.thicken
---
## Statement

In the [space of finite words](../operators/short-words.md) $W(X)$,
let $U$ be an open set containing all words of length at most $n$
on a finite alphabet $E\subseteq X$. Then $W_n(V)\subseteq U$
for some open $V\supseteq E$ in $X$.

## Proof

For each of the finitely many words $w$ of length $m\le n$ on
$E$, choose a product of open neighbourhoods of its letters contained
in $U\cap X^m$. For $x\in E$ intersect all the coordinate
neighbourhoods chosen for occurrences of $x$, taking the empty
intersection to be $X$. Call this open neighbourhood $V_x$.

Put $V=\bigcup_{x\in E}V_x$. Given a word on $V$ of length at most
$n$, replace each letter by an $x$ whose neighbourhood $V_x$ contains
it. The original word lies in the chosen product about the replacement
word and hence in $U$. $\blacksquare$
