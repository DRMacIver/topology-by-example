---
name: Asphericity in submetacompact pseudonormal spaces of dimension at most one with a countable homeomorphism group
kind: implication
hypotheses: [submetacompact, pseudonormal, countable-homeomorphism-group, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.SmallClassRetraction.submeta_countable_aspherical
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[a countable homeomorphism group](../properties/countable-homeomorphism-group.md).
Suppose $X$ is [submetacompact](../properties/submetacompact.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

A transposition of two indistinguishable points is a homeomorphism.
Thus each class of indistinguishable points lies in a single orbit
and is countable.

Each point has [compact closure](t0-submetacompact-nonempty-implies-has-closed-point.md).
In a refining cover of finite order at the point, only finitely many
members meet its closure. This step uses no separation axiom.

The [closed points of the Kolmogorov quotient](pseudonormal-countable-classes-retraction.md)
form a Hausdorff space $Y$ homotopy equivalent to $X$. A section
embeds the quotient as a retract of $X$, and $Y$ is a retract of the
quotient. Thus $Y$ has [dimension at most one](retract-covering-dimension.md).

The [higher homotopy groups](weak-hausdorff-dimension-one-aspherical.md)
of $Y$ vanish, so the same holds for $X$. $\blacksquare$
