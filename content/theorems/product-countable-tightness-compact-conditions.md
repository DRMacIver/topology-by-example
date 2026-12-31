---
name: 'Three compactness conditions preserving countable tightness in products'
kind: transfer
operator: product
clauses:
  - [~arg1.countable-tightness, ~arg1.core-compact, ~arg2.countable-tightness, result.countable-tightness]
  - [~arg1.countable-tightness, ~arg1.regular, ~arg1.omega-bounded, ~arg2.countable-tightness, result.countable-tightness]
  - [~arg1.countable-tightness, ~arg1.r1, ~arg1.pointwise-countable-type, ~arg2.countable-tightness, result.countable-tightness]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.tight_core
lean_proof: >-
  ⟨fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.tight_core,
  fun _ _ h _ ↦ TopologyByExample.Alpha.CompactProducts.tight_bounded h,
  fun _ _ h _ ↦ TopologyByExample.Alpha.CompactProducts.tight_type h⟩
---
## Statement

The [product](../operators/product.md) of two spaces of
[countable tightness](../properties/countable-tightness.md)
has countable tightness if one factor $X$ satisfies at least one
of the following conditions.

* $X$ is [core-compact](../properties/core-compact.md).
* $X$ is [regular](../properties/regular.md) and [$\omega$-bounded](../properties/omega-bounded.md).
* $X$ is [$R_1$](../properties/r1.md) and of [pointwise countable type](../properties/pointwise-countable-type.md).

## Proof

Use the [filter criterion](countable-tightness-cluster-product-test.md).
Let $x$ belong to an open subset $U$ of $X$.

In the core-compact case choose a neighbourhood $V$ of $x$ with
[$V\ll U$](../glossary/way-below-relation.md) and set $V_n=V$. A proper [filter](../glossary/filter-and-ultrafilter.md) containing $V$ refines
to an ultrafilter, which [has a limit in $U$](way-below-open-ultrafilter.md).
That limit is a cluster point of the original filter.

In the regular $\omega$-bounded case take all $V_n$ equal to a closed
neighbourhood $V$ of $x$ contained in $U$. If a proper filter contains
$V$ and a countable set $D$, then it contains the compact set
$V\cap\overline D$. Hence it has a cluster point there.

The [compact set argument](r1-pointwise-countable-type-clustering.md)
gives the filter condition in the last case. $\blacksquare$
