---
name: 'Under $\mathsf{PFA}$, compact Hausdorff spaces of countable tightness are strongly KC'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.isCClosed_of_pfa
concerns:
  properties: [compact, t2, countable-tightness, strongly-kc]
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space of [countable tightness](../properties/countable-tightness.md) is
[strongly KC](../properties/strongly-kc.md).

## Proof

Suppose a [countably compact](../properties/countably-compact.md) subset
$A$ of such a space $X$ is not closed. Then $A$ is noncompact, since
compact subsets of a Hausdorff space are closed. As $X$ is regular, the
[free sequence theorem](pfa-free-sequence-from-countably-compact-subspace.md)
gives a sequence $(x_\alpha)_{\alpha<\omega_1}$ in $A$ free in $X$.

The closures in $X$ of the tails form a decreasing family of nonempty
closed sets. Compactness gives a point $p$ common to all of them. By
countable tightness $p$ lies in the closure of a countable subset of the
range. The corresponding indices are bounded below $\omega_1$, so $p$ lies
in the closure of a strict initial segment as well as in the closure of
the complementary tail. This contradicts freeness. $\blacksquare$
