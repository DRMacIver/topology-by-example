---
name: 'Uncountable powers of the discrete naturals are not meta-Lindelöf'
kind: general
concerns: {properties: [meta-lindelof, separable, normal]}
status: lean
lean: TopologyByExample.PointwisePerm.naturals_not_meta
---
## Statement

For every uncountable set $I$, the product $\mathbb N^I$ of
discrete copies of the naturals fails to be
[meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

Choose $J\subseteq I$ of size $\aleph_1$. Then $\mathbb N^J$
embeds as a closed subspace by fixing all remaining coordinates
to zero. It is separable, since it is a continuous image of the
[separable power on $\mathfrak c$ coordinates](../spaces/naturals-continuum-power/separable.md)
by projection onto $\aleph_1$ of them.

If $\mathbb N^I$ were meta-Lindelöf, its closed subspace
$\mathbb N^J$ would be meta-Lindelöf and hence
[Lindelöf](separable-meta-lindelof-implies-lindelof.md).
As a regular Hausdorff Lindelöf space it would be normal, contrary
to the [nonnormality of the uncountable power](uncountable-discrete-natural-power-not-normal.md). $\blacksquare$
