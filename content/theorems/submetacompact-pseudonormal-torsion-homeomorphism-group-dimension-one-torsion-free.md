---
name: Torsion-free fundamental groups in submetacompact pseudonormal spaces of dimension at most one with a torsion homeomorphism group
kind: implication
hypotheses: [submetacompact, pseudonormal, torsion-homeomorphism-group, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.SmallClassRetraction.submeta_torsion_torsionFreeFundamentalGroup
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
Suppose $X$ is [submetacompact](../properties/submetacompact.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

An infinite class of indistinguishable points would contain distinct
points $x_n$ indexed by $n\in\mathbb Z$. Sending $x_n$ to $x_{n+1}$
and fixing every other point would
preserve every open set and give a homeomorphism of infinite order.
Hence each class is finite.

Each point has [compact closure](t0-submetacompact-nonempty-implies-has-closed-point.md).
In a refining cover of finite order at the point, only finitely many
members meet its closure. This step uses no separation axiom.

The [closed points of the Kolmogorov quotient](pseudonormal-countable-classes-retraction.md)
form a Hausdorff space $Y$ homotopy equivalent to $X$. A section
embeds the quotient as a retract of $X$, and $Y$ is a retract of the
quotient. Thus $Y$ has [dimension at most one](retract-covering-dimension.md).

The [fundamental groups of $Y$](weak-hausdorff-dimension-one-torsion-free.md)
are torsion-free. The homotopy equivalence induces isomorphisms of
fundamental groups at corresponding basepoints. $\blacksquare$
