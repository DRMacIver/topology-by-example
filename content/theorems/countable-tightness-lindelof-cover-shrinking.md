---
name: Shrinking from countable tightness and an ℵ₁-sized Lindelöf cover
kind: general
concerns: {properties: [countable-tightness, countable-extent, normal-hausdorff, countably-paracompact, shrinking]}
status: lean
lean: TopologyByExample.ChartShrinking.shrinking_of_tight
---
## Statement

Suppose $X$ is [normal Hausdorff](../properties/normal-hausdorff.md)
and [countably paracompact](../properties/countably-paracompact.md)
with [countable extent](../properties/countable-extent.md) and
[countable tightness](../properties/countable-tightness.md).
If at most $\aleph_1$ Lindelöf subspaces cover $X$, then $X$ is
[shrinking](../properties/shrinking.md).

## Proof

Write $X=\bigcup_{\alpha<\omega_1}K_\alpha$ with each $K_\alpha$
Lindelöf. Given an open cover, take a countable subfamily covering each
$K_\alpha$. Their union is a subcover $\mathcal U$. Give each member
$U\in\mathcal U$ a rank $r(U)<\omega_1$ at which it was chosen. Only
countably many members have rank below any given countable ordinal.

Let $Z$ be the set of points belonging to countably many members of
$\mathcal U$, including finite multiplicities. By countable tightness
$Z$ is closed, as in the [point-countable reduction](point-countable-shrinking-reduction.md).
[Countably many members cover $Z$](countable-extent-point-countable-locus.md).
Add $X\setminus Z$ to these members and take a locally finite open
refinement by countable paracompactness. Shrink the refinement by
normality and group the shrunken sets by the member they refine, as in
the [paracompact case](normal-paracompact-implies-shrinking.md).
Local finiteness preserves the closure inclusions. Discard the sets
assigned to $X\setminus Z$. This gives open sets $V_U$ covering $Z$
with $\overline{V_U}\subseteq U$, allowing empty sets.

Put $D=X\setminus\bigcup_{U\in\mathcal U}V_U$. For each $\alpha$ the
Lindelöf subspace $K_\alpha\cap D$ is covered by members of rank at
least $\alpha$, since each of its points belongs to uncountably many
members. By regularity followed by the Lindelöf property, cover it by
countably many open sets of $X$ with closures in such members.

Each $U$ receives sets from only the countably many stages
$\alpha\le r(U)$. These sets together with $V_U$ give countably many
open sets with closures in $U$, and the entire family covers $X$.
Use empty sets for unused members of the original cover. The
[regular σ-shrinking criterion](countably-paracompact-sigma-shrinking.md)
now gives the result. $\blacksquare$
