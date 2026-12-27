---
name: Fixing a nonempty open set preserves all parameters
kind: general
concerns:
  properties: [path-connected, contractible]
  spaces: [rigid-parameter-space]
status: lean
lean: TopologyByExample.GateRigid.projection_of_fixed_open
---
## Statement

A continuous self-map $f$ of the
[rigid parameter space](../spaces/rigid-parameter-space/index.md)
that fixes a nonempty open set pointwise satisfies $p\circ f=p$.

## Proof

Take a point $a$ in the fixed open set and any $b\in B$. Join
$a$ to $b$ by a [path](../spaces/rigid-parameter-space/path-connected.md).
For each cell $j$ vary that cell along its rim while the other
data follow the path. This gives a homotopy of test circles
since the rim is allowed over every parameter.

At $a$ all but finitely many of the test circles are contained
in the fixed open set. On those circles the first coordinate of
cell $j$ after applying $f$ is squaring. Carry the test along the
path to $b$, then apply the
[single-cell test](rigid-parameter-circle-test.md). $\blacksquare$
