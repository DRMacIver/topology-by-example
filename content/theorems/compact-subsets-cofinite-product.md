---
name: 'A subset of a product with a cofinite space is compact exactly when its projection and slices are'
kind: general
concerns:
  properties: [compact, has-cofinite-topology]
  operators: [product]
status: lean
lean: TopologyByExample.CofiniteTorus.compact_prod_iff
---
## Statement

Let $X$ be any space and give $C$ the
[cofinite topology](../properties/has-cofinite-topology.md).
A subset $K$ of the [product](../operators/product.md) $X\times C$
is [compact](../properties/compact.md) if and only if both its
projection onto $X$ and all its slices
$$
K_t=\{x:(x,t)\in K\},\qquad t\in C,
$$
are compact.

## Proof

Necessity follows by projection, first of $K$ and then of its
closed subsets at fixed heights. For sufficiency take an
ultrafilter on $K$. If it concentrates at a height $t$, its
projection has a limit in $K_t$ and pairing that limit with $t$
gives a limit in $K$.

Otherwise the height ultrafilter contains every cofinite set.
Choose a limit of the projected ultrafilter in the projection of
$K$. Pair this limit with any height occurring above it in $K$.
The original ultrafilter converges to this pair. $\blacksquare$
