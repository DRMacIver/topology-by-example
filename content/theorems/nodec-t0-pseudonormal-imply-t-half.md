---
name: 'Pseudonormal T₀ nodec spaces are T₁⁄₂'
kind: implication
hypotheses: [t0, pseudonormal, nodec]
conclusion: t-half
status: lean
lean: TopologyByExample.NodecDensity.pseudo_half
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) $T_0$
[nodec](../properties/nodec.md) space satisfies
[$T_{1/2}$](../properties/t-half.md).

## Proof

Pseudonormality separates disjoint closed singletons. Hence each
nonclosed point belongs to an [open indistinguishability class](nodec-nonclosed-classes.md).
Since $X$ is $T_0$, the class is a singleton. $\blacksquare$
