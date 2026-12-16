---
name: Two-cardinal $P$-space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.OmegaOneOmegaTwoPSpace.pt⟩"}
lean:
  type: TopologyByExample.OmegaOneOmegaTwoPSpace
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
forms:
  subject: the two-cardinal $P$-space
---
## Definition

Take sets $A$ and $B$ of cardinalities $\aleph_1$ and $\aleph_2$ respectively.
Give $A\times B$ the discrete topology and adjoin a point $p$.
A neighbourhood base at $p$ consists of the sets
$$
\{p\}\cup\big((A\setminus C)\times(B\setminus D)\big)
$$
where $C$ is countable and $|D|\le\aleph_1$. Intersecting two such
neighbourhoods takes the union of the two sets of omitted rows and
the union of the two sets of omitted columns.

## Description

The bounds on the two exceptional sets make this a [$P$-space](p-space.md).
The point $p$ is in the closure of the grid, yet
[no transfinite sequence in the grid converges to it](pseudoradial.md).
Every subspace is [paracompact](hereditarily-paracompact.md).
