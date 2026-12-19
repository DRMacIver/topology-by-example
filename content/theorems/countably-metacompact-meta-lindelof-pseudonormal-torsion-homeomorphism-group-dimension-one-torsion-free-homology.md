---
name: Torsion-free homology in countably metacompact meta-Lindelöf pseudonormal spaces of dimension at most one with a torsion homeomorphism group
kind: implication
hypotheses: [meta-lindelof, countably-metacompact, pseudonormal, torsion-homeomorphism-group, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.SmallClassRetraction.meta_torsion_torsionFreeHomology
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md) and
[meta-Lindelöf](../properties/meta-lindelof.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

An infinite class of indistinguishable points would contain distinct
points $x_n$ indexed by $n\in\mathbb Z$. Sending $x_n$ to $x_{n+1}$
and fixing every other point would
preserve every open set and give a homeomorphism of infinite order.
Hence each class is finite.

Each point has [compact closure](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Countable metacompactness gives countable compactness of the closure,
and only countably many sets in a point-countable refinement can meet
it. This step uses no separation axiom.

The [closed points of the Kolmogorov quotient](pseudonormal-countable-classes-retraction.md)
form a Hausdorff space $Y$ homotopy equivalent to $X$. A section
embeds the quotient as a retract of $X$, and $Y$ is a retract of the
quotient. Thus $Y$ has [dimension at most one](retract-covering-dimension.md).

The [integral homology of $Y$](weak-hausdorff-dimension-one-torsion-free-homology.md)
is torsion-free. The homotopy equivalence induces isomorphisms on
integral homology in every degree. $\blacksquare$
