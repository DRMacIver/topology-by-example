---
name: 'Pseudonormal nodec spaces are quasi-sober'
kind: implication
hypotheses: [pseudonormal, nodec]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.NodecSpace.quasiSober_of_pseudonormal
---
## Statement

A [pseudonormal](../properties/pseudonormal.md)
[nodec](../properties/nodec.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Distinct closed singletons have disjoint open neighbourhoods by
pseudonormality. Apply the
[closed point criterion](nodec-separated-closed-points-imply-quasi-sober.md). $\blacksquare$
