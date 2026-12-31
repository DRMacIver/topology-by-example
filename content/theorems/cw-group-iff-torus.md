---
name: Topological group structures on compact connected aspherical CW-complexes
kind: general
concerns:
  properties: [compact, connected, cw-complex, aspherical, admits-topological-group-structure]
status: lean
lean: TopologyByExample.CWComplexes.group_iff_torus
---
## Statement

A nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) [aspherical](../properties/aspherical.md)
[CW-complex](../properties/cw-complex.md)
[admits a topological group structure](../properties/admits-topological-group-structure.md)
if and only if it is homeomorphic to a finite torus $(S^1)^n$, including
the point when $n=0$.

## Proof

A compatible group law gives a continuous transitive action by left
translations. The acting group is compact and Hausdorff, so the
[compact transitive action theorem](cw-compact-transitive-torus.md)
gives a torus homeomorphism. Conversely, transport coordinatewise
multiplication and inversion on the torus through any such
homeomorphism. $\blacksquare$
