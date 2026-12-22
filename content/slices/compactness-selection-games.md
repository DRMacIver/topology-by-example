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

Three further examples are not sets of reals. In the space of
[countable ordinals with threshold neighbourhoods](../spaces/ordinal-threshold/index.md)
[all countable sets are closed](../spaces/ordinal-threshold/countable-sets-closed.md) and the space is
[ω-Rothberger](../spaces/ordinal-threshold/omega-rothberger.md). It has
[groupable ω-subcovers](../spaces/ordinal-threshold/omega-choose-groupable.md) and is
[strongly Choquet](../spaces/ordinal-threshold/strongly-choquet.md), yet it is
[not strategically Menger](../spaces/ordinal-threshold/strategically-menger.md) and
[not Hausdorff](../spaces/ordinal-threshold/t2.md).

The [Menger space of filter members](../spaces/menger-filter/index.md) is
[ω-Menger](../spaces/menger-filter/omega-menger.md) and has an ω-cover
[without a groupable ω-subcover](../spaces/menger-filter/omega-choose-groupable.md). Its compact subsets
[are finite](../spaces/menger-filter/anticompact.md), which makes it
[k-Menger](../theorems/anticompact-omega-menger-implies-k-menger.md). Any two of its nonempty open sets
[meet](../spaces/menger-filter/hyperconnected.md).

The [disjoint sum of two Moore spaces](../spaces/paired-moore/index.md) is
[Tychonoff](../spaces/paired-moore/tychonoff-space.md) and
[Rothberger](../spaces/paired-moore/rothberger.md), but it is
[not ω-Lindelöf](../spaces/paired-moore/omega-lindelof.md) and so not ω-Menger.

## Spaces built from countable ordinals

The [ladder tree](../spaces/ladder-tree/index.md) is [Hausdorff](../spaces/ladder-tree/t2.md),
[ω-Rothberger](../spaces/ladder-tree/omega-rothberger.md) and
[nowhere locally compact](../spaces/ladder-tree/nowhere-locally-compact.md), and it has
[groupable ω-subcovers](../spaces/ladder-tree/omega-choose-groupable.md). It is
[not strategically Menger](../spaces/ladder-tree/strategically-menger.md) and
[not k-Lindelöf](../spaces/ladder-tree/k-lindelof.md).

Bernstein sets separate the properties for compact sets from those for finite sets. The
[ladder tree with Bernstein exceptional sets](../spaces/bernstein-ladder-tree/index.md) is
[ω-Rothberger](../spaces/bernstein-ladder-tree/omega-rothberger.md),
[k-Lindelöf](../spaces/bernstein-ladder-tree/k-lindelof.md) and
[strongly Choquet](../spaces/bernstein-ladder-tree/strongly-choquet.md), but it is
[not strategically Menger](../spaces/bernstein-ladder-tree/strategically-menger.md),
[not k-Menger](../spaces/bernstein-ladder-tree/k-menger.md) and
[not Hausdorff](../spaces/bernstein-ladder-tree/t2.md). The
[Bernstein–Fort space](../spaces/bernstein-fort/index.md) is also
[k-Lindelöf](../spaces/bernstein-fort/k-lindelof.md) without being
[σ-compact](../spaces/bernstein-fort/sigma-compact.md) or
[k-Menger](../spaces/bernstein-fort/k-menger.md).

## Local compactness without separation

In a Hausdorff space [every retract is closed](../theorems/t2-implies-closed-retracts.md),
[core-compactness gives local compactness](../theorems/well-filtered-core-compact-implies-locally-compact.md) because
Hausdorff spaces [are sober](../theorems/t2-implies-sober.md) and so
[well-filtered](../theorems/sober-implies-well-filtered.md), and
[$k_1$-spaces are $k_2$-spaces](../theorems/k1-space-r1-implies-k2-space.md). Three T₀ spaces show what is lost without
this hypothesis.

- The [rationals with an endpoint for converging rows](../spaces/rational-rows/index.md) are
  [nowhere locally compact](../spaces/rational-rows/nowhere-locally-compact.md) and
  [semiregular](../spaces/rational-rows/semiregular.md). All their retracts
  [are closed](../theorems/sequential-unique-sequential-limits-implies-closed-retracts.md), although the space is
  [not Hausdorff](../spaces/rational-rows/t2.md).
- The [duplicate of the Hofmann–Lawson space](../spaces/duplicate-hofmann-lawson-space/index.md) is
  [semiregular](../spaces/duplicate-hofmann-lawson-space/semiregular.md) and
  [core-compact](../theorems/alexandroff-duplicate-core-compact.md), but
  [not locally compact](../theorems/alexandroff-duplicate-locally-compact.md).
- A [product of a locally compact space with the rationals](../spaces/cofinite-right-ray-omega-one-plus-one-times-rationals/index.md)
  is a [$k_1$-space](../theorems/product-locally-compact-k1-space.md) that is
  [nowhere locally compact](../theorems/product-nowhere-locally-compact-clauses.md) and
  [not a $k_2$-space](../theorems/product-k2-space-reflection.md).

A [locally compact well-filtered space is strongly Choquet](../theorems/well-filtered-locally-compact-implies-strongly-choquet.md).
Compact subsets may also fail to have compact intersections when every retract is closed. In two examples a
compact Hausdorff space is enlarged by new limits of sequences, and all retracts remain closed.

- The [limit of sequences meeting all perfect sets](../spaces/perfect-set-sequences-limit/index.md) is
  [compact](../spaces/perfect-set-sequences-limit/compact.md),
  [semiregular](../spaces/perfect-set-sequences-limit/semiregular.md) and
  [strongly Choquet](../spaces/perfect-set-sequences-limit/strongly-choquet.md). It is
  [not coherent](../spaces/perfect-set-sequences-limit/coherent.md), but all its retracts
  [are closed](../spaces/perfect-set-sequences-limit/closed-retracts.md).
- The [Cantor cube with limits of sequences in faces](../spaces/cantor-cube-face-sequences/index.md) is a
  [$k_2$-space](../spaces/cantor-cube-face-sequences/k2-space.md) with
  [closed retracts](../spaces/cantor-cube-face-sequences/closed-retracts.md). It is
  [nowhere locally compact](../spaces/cantor-cube-face-sequences/nowhere-locally-compact.md) and
  [not coherent](../spaces/cantor-cube-face-sequences/coherent.md).

## Attaching copies of a space

Two operators attach many copies of a second space $N$ to a space $X$. The copies control the local properties of the
result. The co-countable extension is semiregular exactly when $N$ is, and strongly Choquet
[exactly when $N$ is](../theorems/cocountable-extension-local-properties.md). The Bernstein extension is also semiregular
[exactly when $N$ is](../theorems/bernstein-extension-semiregular.md) and strongly Choquet
[exactly when $N$ is](../theorems/bernstein-extension-strongly-choquet.md).

- In the [co-countable extension](../operators/cocountable-extension.md) an open set containing points of $X$
  contains all but countably many of the nearby copies. A compact subset meets only
  finitely many copies, and the extension is
  [neither a $k_1$-space, core-compact nor σ-compact](../theorems/cocountable-extension-not-compact.md). It is
  Menger [exactly when $X$ and $N$ are](../theorems/cocountable-extension-cover-games.md).
- The [Bernstein extension](../operators/bernstein-extension.md) of a $T_1$ space $X$ is a $k_1$-space
  [exactly when $X$ and $N$ are](../theorems/bernstein-extension-k-spaces.md). It is
  [never k-Menger](../theorems/bernstein-extension-covering-failures.md), and it is
  [not k-Lindelöf](../theorems/bernstein-extension-k-lindelof.md) if $X$ is uncountable and σ-compact and $N$ is a
  $T_1$ space that is not countably compact.

These statements are for nonempty $X$ and $N$.

## Status of the classification

Of the 29,896 combinations allowed by the known implications, 10,014 are realised in ZFC by the
examples below, using individual spaces, [products](../operators/product.md),
[disjoint sums](../operators/sum.md) and other constructions. The remaining combinations have no
example in ZFC here. Most of them contain one of these short combinations.

- k-Menger and a $k_1$-space, and not σ-compact.
- Rothberger and ω-Menger, without groupable ω-subcovers.
- Rothberger with groupable ω-subcovers, and not ω-Rothberger.
- Nowhere locally compact with closed retracts, and not well-filtered.
- Menger and k-Lindelöf, and not ω-Menger.
- k-Menger and a $k_1$-space, and not k-Rothberger.
