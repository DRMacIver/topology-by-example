---
name: An uncountable Rothberger subspace of Cantor space from a small bounding number
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_rothberger_of_boundingNumber_eq
axioms: [bounding-number-aleph-one]
concerns:
  properties: [rothberger, cardinality-aleph-one]
---
## Statement

Assume [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md). Cantor space has a [Rothberger](../properties/rothberger.md) subspace of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).

## Proof

Identify Cantor space with the set of subsets of $\mathbb N$. Take a [bounding scale](bounding-scales.md) of length $\omega_1$. Let $X$ consist of the ranges of its members together with all finite subsets of $\mathbb N$. Each range determines its strictly increasing enumeration, so $|X|=\aleph_1$.

Given a sequence of nonempty open covers of $X$, use the even indices to cover the finite subsets one by one. The union of the chosen sets is the trace of an open set of Cantor space containing every finite subset. By [concentration of the scale](bounding-scale-concentration.md) only countably many points of $X$ remain. Use the odd indices for them, choosing arbitrarily at any unused index. $\blacksquare$
