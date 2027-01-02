---
name: 'Compact bounds in the subspace test for the $k$-Menger game'
kind: general
concerns:
  properties: [strategically-k-menger, compact, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.strategic_compact
---
## Statement

In a [strategically $k$-Menger](../properties/strategically-k-menger.md)
space $X$, suppose that every subset
[relatively compact in the cover sense](transversal-game-traces.md)
is contained in a compact set. Then the compact subspaces
[cover convergence on countable sets](transversal-full-subspaces.md).

## Proof

For each countable $D$ and $x\in D$ the
[game provides a sequence of relatively compact subspaces](transversal-game-subspaces.md)
containing $x$ such that each subset of $D$ converging to $x$ is
almost contained in some member of the sequence. Enlarge each
member to a compact set. Both containment requirements persist. $\blacksquare$
