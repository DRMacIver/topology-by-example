---
name: 'Point-finite bases give least neighbourhoods'
kind: implication
hypotheses: [point-finite-base]
conclusion: alexandrov
status: lean
lean: TopologyByExample.HasPointFiniteBase.alexandrov
---
## Statement

Every space with a [point-finite base](../properties/point-finite-base.md)
is [Alexandrov](../properties/alexandrov.md).

## Proof

For $x\in X$ intersect all basic open sets containing $x$.
This is an open neighbourhood of $x$ by point finiteness.
Every open neighbourhood of $x$ contains one of the basic open
sets used in the intersection, so the intersection is the least
open neighbourhood of $x$. $\blacksquare$
