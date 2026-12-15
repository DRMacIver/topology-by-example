---
name: 'Semilocally contractible spaces have open path components'
kind: implication
hypotheses: [semilocally-contractible]
conclusion: open-path-components
status: lean
lean: TopologyByExample.ForbiddenTriples.a2_4
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.a2_4 _ _ h1)"
---
## Statement

Semilocally contractible spaces have open path components.

## Proof

For each $x$ take a neighbourhood $V$ whose inclusion in the space is homotopic to a constant map.
The tracks of the homotopy join every point of $V$ to the same point, so $V$ lies in the path
component of $x$. Each path component is thus a neighbourhood of each of its points. $\blacksquare$
