---
name: 'For each Gδ set in a space mapped with finite fibres, countably many open supersets suffice to cut it out on every fibre'
kind: general
concerns:
  properties: [gdelta-space]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.traces
---
## Statement

Let $f:X\to Y$ be a map from a topological space to a set, with
every fibre $f^{-1}(y)$ finite. For every
[$G_\delta$ set](../glossary/g-delta-and-f-sigma-sets.md)
$A\subseteq X$ there is a countable family $\mathcal V$ of open sets
containing $A$ such that for each $y\in Y$ some $V\in\mathcal V$ has
$V\cap f^{-1}(y)=A\cap f^{-1}(y)$.

## Proof

Write $A=\bigcap_n U_n$ with each $U_n$ open. Take the finite
intersections of these sets, including the empty intersection $X$.
For each point of a given fibre outside $A$ choose one $U_n$
omitting it. Their finite intersection works for that fibre.
$\blacksquare$
