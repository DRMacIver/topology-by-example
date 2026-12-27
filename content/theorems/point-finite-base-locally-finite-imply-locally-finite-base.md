---
name: 'From point finiteness to local finiteness on finite neighbourhoods'
kind: implication
hypotheses: [point-finite-base, locally-finite]
conclusion: locally-finite-base
status: lean
lean: TopologyByExample.HasPointFiniteBase.locallyFiniteBase
---
## Statement

In a [locally finite space](../properties/locally-finite.md), a
[point-finite base](../properties/point-finite-base.md) is
[locally finite](../properties/locally-finite-base.md).

## Proof

Choose a finite neighbourhood. Each of its points lies in only
finitely many members of the base. Their union as families is
finite and contains every basic open set meeting the neighbourhood. $\blacksquare$
