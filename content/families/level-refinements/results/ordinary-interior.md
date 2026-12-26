---
name: Ordinary open sets inside refined $G_\delta$ sets
order: 6
status: lean
lean: TopologyByExample.LevelRefinement.Beta.ordinary_interior
---
## Statement

Every nonempty $G_\delta$ subset of the refined remainder $R$
contains an infinite set open in the ordinary remainder $\mathbb N^*$.

## Proof

Fix a point $p$ of the $G_\delta$ set. In each of the countably many
defining open sets choose a neighbourhood of $p$ of the form
$(U_n\setminus S_n)\cap R$, with $U_n$ open in $\beta\mathbb N$ and
$S_n$ small. The intersection still contains $p$ and is a $G_\delta$
in the ordinary remainder. Indeed each $S_n$ is countable and each
singleton is closed in $\mathbb N^*$.

Write the resulting intersection as $\bigcap_n W_n$ with each $W_n$
open in $\mathbb N^*$. Choose a basic clopen $A_n^*$ about $p$
inside $W_n$. Each finite intersection of the $A_n$ belongs to the
free ultrafilter $p$, so is infinite. Choose distinct natural numbers
$b_n\in A_0\cap\cdots\cap A_n$ and let $B=\{b_n\mid n\in\mathbb N\}$.

Then $B\setminus A_n$ is finite for each $n$. By
[inclusion modulo finite sets](../../../spaces/stone-cech-remainder/results/clopen-inclusion.md)
the ordinary open set $B^*$ is contained in every $W_n$. It is infinite,
since one can partition $B$ into infinitely many infinite sets and
extend each part together with the cofinite sets to a free ultrafilter.
$\blacksquare$
