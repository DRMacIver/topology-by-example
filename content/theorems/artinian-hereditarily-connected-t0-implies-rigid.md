---
name: Hereditarily connected Artinian $T_0$ spaces are rigid
kind: implication
hypotheses: [artinian, hereditarily-connected, t0]
conclusion: rigid
status: lean
lean: TopologyByExample.ArtinianSpace.rigid
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md)
[Artinian](../properties/artinian.md) [$T_0$ space](../properties/t0.md)
is [rigid](../properties/rigid.md).

## Proof

A homeomorphism sends each point to
[an indistinguishable point](artinian-hereditarily-connected-orbits.md).
The $T_0$ axiom forces the two points to coincide. $\blacksquare$
