---
name: Uncountable free sets for finite set mappings
kind: general
concerns:
  properties: [meta-lindelof]
  spaces: [incidence-chain]
status: lean
lean: TopologyByExample.IncidenceChain.free_set
---
## Statement

Let $A$ be an uncountable subset of $X$, and to each $x\in X$ assign
a finite subset $F(x)$ of $X\setminus\{x\}$. There is an uncountable
*free set* $S\subseteq A$, meaning that $F(x)\cap S=\varnothing$
for each $x\in S$.

## Proof

Suppose all free subsets of $A$ are countable. At each stage $n$ choose
a maximal free subset $S_n$ of the remaining points of $A$. Such a set
exists by Zorn's lemma, since unions of chains of free sets are free.
Discard $S_n$ together with every $F(y)$ for $y\in S_n$.

Each stage discards only countably many points, so some $x\in A$
survives all stages. As $x$ belongs to no $F(y)$ with $y\in S_n$,
maximality forces $F(x)$ to meet $S_n$, or we could have added $x$.
This is impossible since the $S_n$ are pairwise disjoint and $F(x)$
is finite. $\blacksquare$
