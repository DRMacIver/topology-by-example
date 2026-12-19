---
name: Semilocal simple connectivity from finite generation of fundamental groups in countably metacompact meta-Lindelöf pseudonormal spaces of dimension at most one with a torsion homeomorphism group
kind: implication
hypotheses: [meta-lindelof, countably-metacompact, pseudonormal, torsion-homeomorphism-group, dim-at-most-one, path-connected, finitely-generated-fundamental-group]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.SmallClassRetraction.meta_torsion_semiSimple_of_fg_pi
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md) and
[meta-Lindelöf](../properties/meta-lindelof.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Suppose it is [path connected](../properties/path-connected.md) with
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).
Then $X$ is [semilocally simply connected](../properties/semilocally-simply-connected.md).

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

The space $Y$ is also path connected and its fundamental groups
are finitely generated.
Thus $Y$ is [semilocally simply connected](weak-hausdorff-dimension-one-fg-pi-semilocal.md).
Pull a witnessing neighbourhood back along the homotopy equivalence
$X\to Y$. Every loop in the preimage based at the given point maps
to a null-homotopic loop in $Y$, so it is null-homotopic in $X$ by
injectivity on fundamental groups. $\blacksquare$
