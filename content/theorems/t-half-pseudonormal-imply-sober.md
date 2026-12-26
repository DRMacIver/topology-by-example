---
name: 'Pseudonormal $T_{1/2}$ spaces are sober'
kind: implication
hypotheses: [t-half, pseudonormal]
conclusion: sober
status: lean
lean: TopologyByExample.THalfSpace.sober_of_pseudonormal
---
## Statement

A [pseudonormal](../properties/pseudonormal.md)
[$T_{1/2}$](../properties/t-half.md) space is
[sober](../properties/sober.md).

## Proof

Distinct closed singletons have disjoint open neighbourhoods by
pseudonormality, since each singleton is countable. Apply the
[closed point criterion](t-half-separated-closed-points-imply-sober.md). $\blacksquare$
