---
name: Uniquely homogeneous bihomogeneous spaces have abelian homeomorphism groups
kind: implication
hypotheses: [uniquely-homogeneous, bihomogeneous]
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.uniquelyHomogeneous_bihomogeneous_abelian
---
## Statement

Every [uniquely homogeneous](../properties/uniquely-homogeneous.md)
[bihomogeneous](../properties/bihomogeneous.md) space has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Let $h$ be a homeomorphism of the space onto itself. For each $x$, some
homeomorphism interchanges $x$ and $h(x)$. By uniqueness it must be $h$,
so $h(h(x))=x$. Thus every homeomorphism is its own inverse. Applying this
also to the composite of any two homeomorphisms gives
$$
f\circ g=(f\circ g)^{-1}=g^{-1}\circ f^{-1}=g\circ f.
$$
$\blacksquare$
