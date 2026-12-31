---
name: 'Marked sums of a free ultrafilter have a KC square, are strongly KC or are punctiform if the rows are Hausdorff, strongly KC or totally disconnected'
kind: general
concerns: {properties: [strongly-kc, kc-square, punctiform]}
status: lean
lean: TopologyByExample.SectionSum.separation
---
## Statement

Let $p$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md) on
$\mathbb N$ and let $X(p,a)$ be a [marked sum](section-sum-density.md) of
copies of a space $K$.

* If $K$ is [Hausdorff](../properties/t2.md), then $X(p,a)$
  [has a KC square](../properties/kc-square.md).
* If the ordinary sum $\mathbb N\times K$ is
  [strongly KC](../properties/strongly-kc.md), then so is $X(p,a)$.
* If $K$ is [totally disconnected](../properties/totally-disconnected.md),
  then $X(p,a)$ is [punctiform](../properties/punctiform.md).

## Proof

A set closed in the ordinary sum and supported on finitely many rows
is still closed in $X(p,a)$, since its complement contains all the other
rows. Apply [the finite row criterion](section-sum-compact.md).

For the first assertion, each compact set is closed and Hausdorff. A
compact set in the square lies in the product of its two compact
projections, so it too is closed. For the second assertion, countably
compact sets remain countably compact in the original topology, hence
are closed in both. For the third, each compact set carries the original
topology, in which each connected subset lies in a single row and has
at most one point. $\blacksquare$
