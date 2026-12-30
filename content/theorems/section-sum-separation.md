---
name: Separation of compact sets in a marked sum
kind: general
concerns: {properties: [strongly-kc, kc-square, punctiform]}
status: lean
lean: TopologyByExample.SectionSum.kcSquare
---
## Statement

Let $p$ be free and $X(p,a)$ the [marked sum](section-sum-density.md).

* If $K$ is Hausdorff then $X(p,a)$ [has a KC square](../properties/kc-square.md).
* If the ordinary sum $\mathbb N\times K$ is
  [strongly KC](../properties/strongly-kc.md), so is $X(p,a)$.
* If $K$ is totally disconnected then $X(p,a)$ is
  [punctiform](../properties/punctiform.md).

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
