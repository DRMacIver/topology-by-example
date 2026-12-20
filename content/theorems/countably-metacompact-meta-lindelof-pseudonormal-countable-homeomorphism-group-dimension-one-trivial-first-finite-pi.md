---
name: Finite fundamental groups from trivial first homology in countably metacompact meta-Lindelöf pseudonormal spaces of dimension at most one with a countable homeomorphism group
kind: implication
hypotheses: [meta-lindelof, countably-metacompact, pseudonormal, countable-homeomorphism-group, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.SmallClassRetraction.meta_countable_finite_of_trivial
---
## Statement

Let $X$ be a [pseudonormal](../properties/pseudonormal.md) space with
[a countable homeomorphism group](../properties/countable-homeomorphism-group.md).
Suppose $X$ is [countably metacompact](../properties/countably-metacompact.md) and
[meta-Lindelöf](../properties/meta-lindelof.md)
and has [dimension at most one](../properties/dim-at-most-one.md).
Suppose it has [trivial first homology](../properties/trivial-first-homology.md).
Then $X$ has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

A transposition of two indistinguishable points is a homeomorphism.
Thus each class of indistinguishable points lies in a single orbit
and is countable.

Each point has [compact closure](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Countable metacompactness gives countable compactness of the closure,
and only countably many sets in a point-countable refinement can meet
it. This step uses no separation axiom.

The [closed points of the Kolmogorov quotient](pseudonormal-countable-classes-retraction.md)
form a Hausdorff space $Y$ homotopy equivalent to $X$. A section
embeds the quotient as a retract of $X$, and $Y$ is a retract of the
quotient. Thus $Y$ has [dimension at most one](retract-covering-dimension.md).

The first homology of $Y$ also vanishes. Hence its
[fundamental groups are finite](weak-hausdorff-dimension-one-trivial-first-finite-pi.md).
The homotopy equivalence induces isomorphisms of fundamental groups
at corresponding basepoints. $\blacksquare$
