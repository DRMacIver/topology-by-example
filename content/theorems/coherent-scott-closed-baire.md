---
name: Closed subspaces of coherent core-compact Scott dcpos are Baire
kind: general
concerns:
  properties: [coherent, core-compact, scott, d-space, baire]
status: lean
lean: TopologyByExample.CoherentScott.baireSpace_of_isClosed
---
## Statement

Every closed subspace of a [coherent](../properties/coherent.md)
[core-compact](../properties/core-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) is
[Baire](../properties/baire.md).

## Proof

Let $A$ be closed in $X$. Write a sequence of dense relatively open
subsets as $A\cap W_n$, with $W_n$ open in $X$. Take an open set $V$
meeting $A$. Choose an open set $U_0\ll V\cap W_0$ meeting $A$,
where $U\ll W$ means $U\subseteq W$ and each open cover of $W$ has a
finite subfamily covering $U$. Recursively choose an open set
$U_{n+1}\ll U_n\cap W_{n+1}$ meeting $A$. At every step density gives
a point of $A$ in the indicated intersection and core-compactness
gives the smaller neighbourhood.

Since $U_{n+1}\ll U_n$, the [increasing sequence theorem](coherent-scott-chains.md)
gives a point of $A$ in every $U_n$, hence a point of $A\cap V$
in all the dense relatively open sets. $\blacksquare$
