---
name: Dispersion points in Lindelöf completely normal non-ccc biconnected spaces
origin: here
literature_search: 'We checked constructions of Lindelöf completely normal biconnected spaces via cocountable wedges, porcupines, and bridge products, without finding a ZFC example without a dispersion point or a theorem forcing one.'
status: open
properties: [regular, t1, lindelof, completely-normal, countable-chain-condition, biconnected, has-dispersion-point]
combinations:
  - [regular, t1, lindelof, completely-normal, ~countable-chain-condition, biconnected, ~has-dispersion-point]
---
## Statement

Does every [regular](../properties/regular.md) [T₁](../properties/t1.md) [Lindelöf](../properties/lindelof.md) [completely normal](../properties/completely-normal.md) [biconnected](../properties/biconnected.md) space failing the [countable chain condition](../properties/countable-chain-condition.md) have a [dispersion point](../properties/has-dispersion-point.md)?

## What is known

With a dispersion point, the [cocountable wedge of rationally tilted sheets](../spaces/sheet-wedge-cocountable-large/index.md) and its smaller-cardinality variants are regular, T₁, Lindelöf, completely normal, non-ccc biconnected spaces. Dropping complete normality to paracompactness and normality allows dispersion-free examples via the [thin bridge product](../operators/thin-bridge-product.md) over compact non-ccc spaces such as the [Alexandroff duplicate of the Cantor set](../spaces/alexandroff-duplicate-cantor/index.md). Dropping the failure of the countable chain condition allows the [thin ultrafilter bridge tree](../spaces/thin-bridge-tree/index.md), which is separable and perfectly normal.

Combining complete normality with the Lindelöf property, failure of the countable chain condition, and dispersion-free biconnectedness creates a structural tension. Forming a single-point cocountable wedge of a dispersion-free biconnected space with another connected piece destroys biconnectedness, because deleting the wedge point leaves a nondegenerate connected subset in the dispersion-free summand disjoint from the attached arms. Forming a product of the non-apex part of a bridge tree with a non-perfectly-normal compact non-ccc space violates complete normality by Katětov’s theorem. Attempting a cocountable bouquet along a countable set of apexes with open non-apex copies either leaves a closed discrete uncountable band (failing the Lindelöf property) or forces distinct apexes to share intersecting neighbourhoods (failing Hausdorff separation).

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [regular](../properties/regular.md), [T₁](../properties/t1.md), [Lindelöf](../properties/lindelof.md), [completely normal](../properties/completely-normal.md), [not satisfying the countable chain condition](../properties/countable-chain-condition.md), [biconnected](../properties/biconnected.md), and [not having a dispersion point](../properties/has-dispersion-point.md).
