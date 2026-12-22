---
name: Compactness and selection games
ambient:
- t0
properties:
- t1
- kc-space
- t2
- well-filtered
- coherent
- closed-retracts
- semiregular
- k1-space
- k2-space
- compact
- sigma-compact
- lindelof
- locally-compact
- core-compact
- nowhere-locally-compact
- menger
- strategically-menger
- rothberger
- omega-menger
- omega-rothberger
- omega-choose-groupable
- k-lindelof
- k-menger
- strategically-k-menger
- k-rothberger
- baire
- strongly-choquet
in_progress: true
order: 17
sparse:
  witnesses: certificates/compactness-selection-games/witnesses.json
  allow_unresolved: true
---
The Menger and Rothberger properties weaken compactness by choosing finitely many members, or a single
member, from each of a sequence of open covers. This collection studies them for
[T₀ spaces](../properties/t0.md), where compact sets need not be closed and the intersection of
two of them need not be compact. It has twenty-seven properties in four groups.

- Four concern separation: [T₁](../properties/t1.md), [KC](../properties/kc-space.md),
  [Hausdorff](../properties/t2.md) and [semiregular](../properties/semiregular.md).
- Five say how compact sets and retracts sit in the space: [well-filtered](../properties/well-filtered.md),
  [coherent](../properties/coherent.md), [closed retracts](../properties/closed-retracts.md),
  [$k_1$-space](../properties/k1-space.md) and [$k_2$-space](../properties/k2-space.md).
- Eight concern compactness and category: [compact](../properties/compact.md),
  [σ-compact](../properties/sigma-compact.md), [Lindelöf](../properties/lindelof.md),
  [locally compact](../properties/locally-compact.md), [core-compact](../properties/core-compact.md),
  [nowhere locally compact](../properties/nowhere-locally-compact.md), [Baire](../properties/baire.md)
  and [strongly Choquet](../properties/strongly-choquet.md).
- Ten concern selections: [Menger](../properties/menger.md),
  [strategically Menger](../properties/strategically-menger.md), [Rothberger](../properties/rothberger.md),
  [ω-Menger](../properties/omega-menger.md), [ω-Rothberger](../properties/omega-rothberger.md),
  [groupable ω-subcovers](../properties/omega-choose-groupable.md),
  [k-Lindelöf](../properties/k-lindelof.md), [k-Menger](../properties/k-menger.md),
  [strategically k-Menger](../properties/strategically-k-menger.md) and
  [k-Rothberger](../properties/k-rothberger.md).

## Between σ-compact and Lindelöf

Every [σ-compact space is ω-Menger](../theorems/sigma-compact-implies-omega-menger.md), every
[ω-Menger space is Menger](../theorems/omega-menger-implies-menger.md) and every
[Menger space is Lindelöf](../theorems/menger-implies-lindelof.md). Asking for the chosen sets to
capture compact sets gives a stronger property, as every
[k-Menger space is ω-Menger](../theorems/k-menger-implies-omega-menger.md).

In the Menger game the first player presents an open cover in each round and the second player
chooses finitely many of its members. The second player wins if the chosen sets cover the space. A
space is strategically Menger if the second player has a winning strategy. A [strategically Menger space is ω-Menger](../theorems/strategically-menger-implies-omega-menger.md)
and has [groupable ω-subcovers](../theorems/strategically-menger-implies-omega-choose-groupable.md).

For metrizable spaces the strategy gives σ-compactness, since a
[strategically Menger metrizable space is σ-compact](../theorems/metrizable-strategically-menger-implies-sigma-compact.md).
There is a [Menger set of reals that is not σ-compact](../spaces/menger-non-sigma-compact-real-set-size-d/index.md),
so the second player has no winning strategy there.

Two further examples are not sets of reals. In the space of
[countable ordinals with threshold neighbourhoods](../spaces/ordinal-threshold/index.md)
[all countable sets are closed](../spaces/ordinal-threshold/countable-sets-closed.md) and the space is
[ω-Rothberger](../spaces/ordinal-threshold/omega-rothberger.md), yet it is
[not strategically Menger](../spaces/ordinal-threshold/strategically-menger.md). The
[Menger space of filter members](../spaces/menger-filter/index.md) is
[ω-Menger](../spaces/menger-filter/omega-menger.md) and has an ω-cover
[without a groupable ω-subcover](../spaces/menger-filter/omega-choose-groupable.md). Its compact subsets
[are finite](../spaces/menger-filter/anticompact.md), which makes it
[k-Menger](../theorems/anticompact-omega-menger-implies-k-menger.md).

## Status of the classification

Of the 29,998 combinations allowed by the known implications, 1,840 are realised in ZFC by the
examples below, using individual spaces, [products](../operators/product.md),
[disjoint sums](../operators/sum.md) and other constructions. The remaining combinations have no
example in ZFC here. Most of them contain one of these short combinations.

- ω-Menger, not Hausdorff and not strategically Menger.
- k-Menger with groupable ω-subcovers, and not strategically k-Menger.
- Menger and not ω-Menger.
- Nowhere locally compact with closed retracts, and not Hausdorff.
- Semiregular and core-compact, and not locally compact.
- A nowhere locally compact $k_1$-space that is not a $k_2$-space.
