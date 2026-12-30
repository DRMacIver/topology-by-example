---
name: 'A countable family of open sets recovers a Gδ set on each finite fibre'
kind: general
concerns:
  properties: [gdelta-space]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.traces
---
## Statement

Let $f:X\to Y$ have finite fibres. For every $G_\delta$ set
$A\subseteq X$ there are countably many open supersets of $A$
such that on each fibre at least one of them has exactly the
same trace as $A$.

## Proof

Write $A=\bigcap_n U_n$ with each $U_n$ open. Take the finite
intersections of these sets, including the empty intersection $X$.
For each point of a given fibre outside $A$ choose one $U_n$
omitting it. Their finite intersection works for that fibre.
$\blacksquare$
