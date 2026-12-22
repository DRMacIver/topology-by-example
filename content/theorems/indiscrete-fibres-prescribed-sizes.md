---
name: Prescribing the sizes of indiscrete fibres
kind: general
concerns: {properties: [t0, artinian, finitely-many-open-sets]}
status: lean
lean: TopologyByExample.IndiscreteFibres.exists_with_sizes
---
## Statement

Let $X$ be a topological space and let $m_x$ be a nonzero cardinal
for each $x\in X$. There is a space $Y$ and a surjection $p:Y\to X$
whose fibre over $x$ has size $m_x$, such that the open sets in $Y$
are exactly the inverse images of open sets in $X$.

## Proof

For each $x$ take a set $F_x$ of size $m_x$. Give the disjoint union
of these sets the topology induced by the natural projection onto $X$.
Each fibre is indiscrete, since an open set meeting it contains it. $\blacksquare$
