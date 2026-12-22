---
name: Local injective path connectedness in connected pseudonormal D-spaces
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, locally-injectively-path-connected, connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.MinimalSeparation.paths_dSpace
---
## Statement

Every [connected](../properties/connected.md)
[pseudonormal](../properties/pseudonormal.md) [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
that is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every point $x$ specialises to a closed point $y$. Indeed, $\overline{\{x\}}$
is a [closed subspace of a D-space](closed-subspace-van-douwen-d-space.md)
and so is itself a D-space. It [has a closed point](nonempty-van-douwen-d-space-implies-has-closed-point.md),
which is closed in the whole space.

The [splicing proof for pseudonormal submetacompact T₀ spaces](pseudonormal-t0-submetacompact-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
uses submetacompactness and the T₀ condition only to obtain such a closed
point in each point closure. Pseudonormality then separates points with
disjoint closures by open neighbourhoods with disjoint closures. The same
splicing argument applies here. $\blacksquare$
