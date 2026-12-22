---
name: Finite fundamental groups from trivial first homology in submetacompact pseudonormal spaces of dimension at most one with an abelian homeomorphism group
kind: implication
hypotheses: [submetacompact, pseudonormal, abelian-homeomorphism-group, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.SmallClassRetraction.submeta_abelian_finite_of_trivial
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Suppose $X$ is [submetacompact](../properties/submetacompact.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Suppose it has [trivial first homology](../properties/trivial-first-homology.md).
Then $X$ has [finite fundamental groups](../properties/finite-fundamental-group.md).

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

The first homology of $Y$ also vanishes. Hence its
[fundamental groups are finite](weak-hausdorff-dimension-one-trivial-first-finite-pi.md).
The homotopy equivalence induces isomorphisms of fundamental groups
at corresponding basepoints. $\blacksquare$
