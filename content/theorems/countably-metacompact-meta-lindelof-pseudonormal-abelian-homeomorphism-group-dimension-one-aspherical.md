---
name: Asphericity in countably metacompact meta-Lindelöf pseudonormal spaces of dimension at most one with an abelian homeomorphism group
kind: implication
hypotheses: [meta-lindelof, countably-metacompact, pseudonormal, abelian-homeomorphism-group, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.SmallClassRetraction.meta_abelian_aspherical
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md) and
[meta-Lindelöf](../properties/meta-lindelof.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

Permuting indistinguishable points preserves every open set. Three
distinct points in one class would therefore admit two noncommuting
transpositions. Thus each class has at most two points.

Each point has [compact closure](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Countable metacompactness gives countable compactness of the closure,
and only countably many sets in a point-countable refinement can meet
it. This step uses no separation axiom.

The [closed points of the Kolmogorov quotient](pseudonormal-countable-classes-retraction.md)
form a Hausdorff space $Y$ homotopy equivalent to $X$. A section
embeds the quotient as a retract of $X$, and $Y$ is a retract of the
quotient. Thus $Y$ has [dimension at most one](retract-covering-dimension.md).

The [higher homotopy groups](weak-hausdorff-dimension-one-aspherical.md)
of $Y$ vanish, so the same holds for $X$. $\blacksquare$
