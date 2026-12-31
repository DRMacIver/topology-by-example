---
name: Compact point closures in σ-discrete countably metacompact spaces
kind: general
concerns:
  properties: [sigma-discrete, countably-metacompact, compact]
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.compact_point_closures
---
## Statement

In a [σ-discrete](../properties/sigma-discrete.md)
[countably metacompact](../properties/countably-metacompact.md) space,
the closure of each singleton is [compact](../properties/compact.md).

## Proof

Let $K=\overline{\{x\}}$. Extend any countable relatively open cover of
$K$ to a countable open cover of the space by taking open representatives
and adjoining $X\setminus K$. Choose a point-finite open refinement.
Each member meeting $K$ contains $x$, so only finitely many meet $K$.
The corresponding members of the original cover suffice.

Thus $K$ is countably compact. It is σ-discrete by restriction, so
[it is compact](countably-compact-sigma-discrete-imply-compact.md).
$\blacksquare$
