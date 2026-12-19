---
name: Semilocal simple connectivity from finite generation of homology in submetacompact pseudonormal spaces of dimension at most one with an abelian homeomorphism group
kind: implication
hypotheses: [submetacompact, pseudonormal, abelian-homeomorphism-group, dim-at-most-one, finitely-generated-homology]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.SmallClassRetraction.submeta_abelian_semiSimple_of_fg_homology
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Suppose $X$ is [submetacompact](../properties/submetacompact.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Suppose it has [finitely generated total homology](../properties/finitely-generated-homology.md).
Then $X$ is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Permuting indistinguishable points preserves every open set. Three
distinct points in one class would therefore admit two noncommuting
transpositions. Thus each class has at most two points.

Each point has [compact closure](t0-submetacompact-nonempty-implies-has-closed-point.md).
In a refining cover of finite order at the point, only finitely many
members meet its closure. This step uses no separation axiom.

The [closed points of the Kolmogorov quotient](pseudonormal-countable-classes-retraction.md)
form a Hausdorff space $Y$ homotopy equivalent to $X$. A section
embeds the quotient as a retract of $X$, and $Y$ is a retract of the
quotient. Thus $Y$ has [dimension at most one](retract-covering-dimension.md).

The integral homology of $Y$ is likewise finitely generated and vanishes
in all sufficiently high degrees.
Thus $Y$ is [semilocally simply connected](weak-hausdorff-dimension-one-fg-homology-semilocal.md).
Pull a witnessing neighbourhood back along the homotopy equivalence
$X\to Y$. Every loop in the preimage based at the given point maps
to a null-homotopic loop in $Y$, so it is null-homotopic in $X$ by
injectivity on fundamental groups. $\blacksquare$
