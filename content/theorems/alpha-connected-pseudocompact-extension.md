---
name: A connected pseudocompact extension preserving sequence selection
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, connected, pseudocompact, tychonoff-space, weight-at-most-c]
status: lean
lean: TopologyByExample.Alpha.Torus.connected_space
---
## Statement

Every [Tychonoff space](../properties/tychonoff-space.md) $X$ of
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md)
embeds as a closed subspace of a [connected](../properties/connected.md)
[pseudocompact](../properties/pseudocompact.md) Tychonoff space $Y$
agreeing with $X$ on all five
[$\alpha$ properties](alpha-sequentially-open-copies.md)
and the [Ramsey property](bisequential-ramsey.md).

## Proof

For $X=\varnothing$ take $Y$ to be a singleton. Both spaces have
all the stated selection properties.

Otherwise let $I=\omega_1\times\mathbb R$. Embed $X$ in $[0,1]^I$.
Indeed, for each member $U$ of a base of size at most $\mathfrak c$,
cover $U$ by cozero sets of continuous maps to $[0,1]$ vanishing
outside $U$. Complete regularity supplies such a cover. Keep at most
$\mathfrak c$ maps for each $U$ by choosing one covering set for each
basic open set contained in some covering set. All the maps together
induce the given topology and separate points, and $|I|=\mathfrak c$.

The map $t\mapsto t/2\bmod 1$ embeds the interval in the circle,
being a continuous injection from a compact space to a Hausdorff
space. Taking products identifies $X$ with a subspace $S$ of
$K=\mathbb T^I$.

Take $Y=E(S)$ using [paired rows](circle-matrix-connected-rows.md).
It is Tychonoff as a subspace of a product of circles. The
[connectedness argument](circle-matrix-connected-extension.md)
also gives fullness and hence
[pseudocompactness](circle-matrix-pseudocompact.md). Each nonempty
[fibre of the second projection](circle-matrix-sequential-copies.md)
is a closed, sequentially open copy of $X$. Thus $X$ embeds as a
closed subspace, and the cover by these copies transfers both
[the $\alpha$ properties](alpha-sequentially-open-copies.md) and
[Ramsey selection](ramsey-sequentially-open-copies.md) in both
directions. $\blacksquare$
