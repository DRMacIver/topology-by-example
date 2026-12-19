---
name: Injective paths in countably metacompact meta-Lindelöf pseudonormal spaces with a countable homeomorphism group
kind: implication
hypotheses: [meta-lindelof, countably-metacompact, pseudonormal, countable-homeomorphism-group, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.SmallClassRetraction.meta_countable_paths
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[a countable homeomorphism group](../properties/countable-homeomorphism-group.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md) and
[meta-Lindelöf](../properties/meta-lindelof.md).
If $X$ is [connected](../properties/connected.md) and
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
then it is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

A transposition of two indistinguishable points is a homeomorphism.
Thus each class of indistinguishable points lies in a single orbit
and is countable.

Each point has [compact closure](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Countable metacompactness gives countable compactness of the closure,
and only countably many sets in a point-countable refinement can meet
it. This step uses no separation axiom.

The [path splicing criterion](pseudonormal-countable-classes-injective-paths.md)
now applies. Minimal nonempty closed subsets of the point closures are
countable, so pseudonormality provides the required separations. $\blacksquare$
