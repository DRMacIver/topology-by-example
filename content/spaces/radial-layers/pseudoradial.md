---
value: true
status: lean
lean: TopologyByExample.RadialLayers.pseudoradial
---
## Proof

Let $A$ contain all limits of transfinite sequences of its points.
Each of the [three conditions for openness](index.md) prescribes
a convergence. The sequence of triples at depth zero for $y$ converges
to $y$. For finite $\mathcal F$, the constant sequence at any point of
$\bigcap\mathcal F$ converges to $(i,d,\mathcal F)$. Finally, the
triples for the initial segments of an infinite family in a well-ordering of least order type
converge to the triple for the whole family one level above them.

If the complement of $A$ failed any condition, one of these sequences
would have a limit outside $A$ and terms in $A$ on a cofinal set of
indices. Restricting to those indices preserves convergence and gives
a transfinite sequence in $A$, a contradiction. Thus $A$ is closed.
$\blacksquare$
