---
name: "Countability, metrizability and compactness"
properties: [first-countable, second-countable, separable, lindelof, metrizable, t2, compact, sigma-compact, countably-compact, sequentially-compact, weakly-locally-compact]
base_spaces: [one-point-space, sierpinski-space, discrete-reals, k-topology, lexicographic-square, rationals, omega-one-power, discrete-naturals, stone-cech-naturals, omega-one, baire-space, double-arrow, rational-sequence-topology, rational-sequence-compactification, omega-one-closed-extension, omega-one-power-closed-extension, franklin-rajagopalan-plus-compactification, franklin-rajagopalan-power-plus-compactification]
top_space: one-point-space
order: 3
lean_name: S3
chains:
  - [first-countable-implies-frechet-urysohn, frechet-urysohn-implies-sequential, sequential-countably-compact-implies-sequentially-compact]
  - [t2-weakly-locally-compact-implies-regular, regular-t2-second-countable-implies-metrizable]
conditional_spaces: [franklin-rajagopalan-space, franklin-rajagopalan-power]
lean:
  module: TopologyByExample.Slices.S3.Complete
  correctness: TopologyByExample.Slices.S3.solve_correct_library
  completeness: TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent
  count: TopologyByExample.Slices.S3.ncard_setOf_realisable_mem_library
conditional:
  - axioms: [tower-number-aleph-one]
    completeness: TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_towerNumber
    count: TopologyByExample.Slices.S3.ncard_setOf_realisable_of_towerNumber
  - axioms: [ch]
    completeness: TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_ch
    count: TopologyByExample.Slices.S3.ncard_setOf_realisable_of_ch
---
This study considers eleven properties together: [first countable](../properties/first-countable.md),
[second countable](../properties/second-countable.md), [separable](../properties/separable.md),
[Lindelöf](../properties/lindelof.md), [metrizable](../properties/metrizable.md),
[Hausdorff](../properties/t2.md), [compact](../properties/compact.md),
[σ-compact](../properties/sigma-compact.md),
[countably compact](../properties/countably-compact.md),
[sequentially compact](../properties/sequentially-compact.md) and
[weakly locally compact](../properties/weakly-locally-compact.md). It determines
which of the $2^{11} = 2048$ combinations of these properties occur in a
topological space, with two exceptions that form an open problem.

## The implications

Seventeen implications hold among the eleven properties. A second countable space
is [first countable](../theorems/second-countable-implies-first-countable.md),
[separable](../theorems/second-countable-implies-separable.md) and
[Lindelöf](../theorems/second-countable-implies-lindelof.md). A metrizable space
is [first countable](../theorems/metrizable-implies-first-countable.md) and
[Hausdorff](../theorems/metrizable-implies-t2.md).
[Separable metrizable spaces are second countable](../theorems/separable-metrizable-implies-second-countable.md),
and [Lindelöf metrizable spaces are separable](../theorems/lindelof-metrizable-implies-separable.md).
A compact space is [σ-compact](../theorems/compact-implies-sigma-compact.md),
[countably compact](../theorems/compact-implies-countably-compact.md) and
[weakly locally compact](../theorems/compact-implies-weakly-locally-compact.md);
[σ-compact spaces are Lindelöf](../theorems/sigma-compact-implies-lindelof.md);
[sequentially compact spaces are countably compact](../theorems/sequentially-compact-implies-countably-compact.md);
[countably compact Lindelöf spaces are compact](../theorems/lindelof-countably-compact-implies-compact.md);
and [weakly locally compact Lindelöf spaces are σ-compact](../theorems/lindelof-weakly-locally-compact-implies-sigma-compact.md).

Three more relate the countability properties to the compactness properties.
[Sequentially compact metrizable spaces are compact](../theorems/metrizable-sequentially-compact-implies-compact.md).
A first countable, countably compact space is sequentially compact, since
[first countable spaces are Fréchet–Urysohn](../theorems/first-countable-implies-frechet-urysohn.md),
[Fréchet–Urysohn spaces are sequential](../theorems/frechet-urysohn-implies-sequential.md)
and [sequential countably compact spaces are sequentially compact](../theorems/sequential-countably-compact-implies-sequentially-compact.md).
A second countable, weakly locally compact Hausdorff space is metrizable, since
[weakly locally compact Hausdorff spaces are regular](../theorems/t2-weakly-locally-compact-implies-regular.md)
and [second countable regular Hausdorff spaces are metrizable](../theorems/regular-t2-second-countable-implies-metrizable.md).

These implications leave 88 of the 2048 combinations; every other combination is
ruled out by one of them. Of the 88, 86 are realised in ZFC by spaces built from
the examples below. The other two are the combinations first countable,
separable, Hausdorff, countably compact and not compact, with or without weak
local compactness (these spaces are then sequentially compact, and neither second
countable, Lindelöf, σ-compact nor metrizable). Whether either occurs in
ZFC is [Nyikos's Problem 1](../problems/nyikos-problem-1.md). Both occur if the
[tower number is $\aleph_1$](../axioms/tower-number-aleph-one.md), in particular under
the [continuum hypothesis](../axioms/ch.md), since the
[Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md) has
the combination with weak local compactness and its
[countable power](../spaces/franklin-rajagopalan-power/index.md) the one
without. A combination that occurs in some model of set theory is not ruled out
by any implication that holds in ZFC, so every implication among the eleven
properties that holds in ZFC follows from these seventeen.

## The examples

Each of the eleven properties holds of a disjoint sum exactly when it holds of
both summands (see the [sum](../operators/sum.md) construction). Hence if two
combinations occur, so does the combination in which a property holds exactly
when it holds in both, and every combination that the implications allow, apart
from the two of the open problem, is obtained in this way from the combinations
of the following eighteen spaces:

- the [one-point space](../spaces/one-point-space/index.md), which has all eleven properties;
- [Sierpiński space](../spaces/sierpinski-space/index.md): first countable, second countable, separable, Lindelöf, compact, σ-compact, countably compact, sequentially compact and weakly locally compact, but not metrizable and not Hausdorff;
- the [reals with the discrete topology](../spaces/discrete-reals/index.md): first countable, metrizable, Hausdorff and weakly locally compact, but not second countable, not separable, not Lindelöf, not compact, not σ-compact, not countably compact and not sequentially compact;
- the [K-topology on the reals](../spaces/k-topology/index.md): first countable, second countable, separable, Lindelöf, Hausdorff and σ-compact, but not metrizable, not compact, not countably compact, not sequentially compact and not weakly locally compact;
- the [lexicographically ordered unit square](../spaces/lexicographic-square/index.md): first countable, Lindelöf, Hausdorff, compact, σ-compact, countably compact, sequentially compact and weakly locally compact, but not second countable, not separable and not metrizable;
- the [rational numbers](../spaces/rationals/index.md): first countable, second countable, separable, Lindelöf, metrizable, Hausdorff and σ-compact, but not compact, not countably compact, not sequentially compact and not weakly locally compact;
- the [countable power of the first uncountable ordinal](../spaces/omega-one-power/index.md): first countable, Hausdorff, countably compact and sequentially compact, but not second countable, not separable, not Lindelöf, not metrizable, not compact, not σ-compact and not weakly locally compact;
- the [countably infinite discrete space](../spaces/discrete-naturals/index.md): first countable, second countable, separable, Lindelöf, metrizable, Hausdorff, σ-compact and weakly locally compact, but not compact, not countably compact and not sequentially compact;
- the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md): separable, Lindelöf, Hausdorff, compact, σ-compact, countably compact and weakly locally compact, but not first countable, not second countable, not metrizable and not sequentially compact;
- the [first uncountable ordinal](../spaces/omega-one/index.md): first countable, Hausdorff, countably compact, sequentially compact and weakly locally compact, but not second countable, not separable, not Lindelöf, not metrizable, not compact and not σ-compact;
- the [Baire space](../spaces/baire-space/index.md): first countable, second countable, separable, Lindelöf, metrizable and Hausdorff, but not compact, not σ-compact, not countably compact, not sequentially compact and not weakly locally compact;
- the [double arrow space](../spaces/double-arrow/index.md): first countable, separable, Lindelöf, Hausdorff, compact, σ-compact, countably compact, sequentially compact and weakly locally compact, but not second countable and not metrizable;
- the [rational sequence topology](../spaces/rational-sequence-topology/index.md): first countable, separable, Hausdorff and weakly locally compact, but not second countable, not Lindelöf, not metrizable, not compact, not σ-compact, not countably compact and not sequentially compact;
- the [one-point compactification of the rational sequence topology](../spaces/rational-sequence-compactification/index.md): separable, Lindelöf, Hausdorff, compact, σ-compact, countably compact, sequentially compact and weakly locally compact, but not first countable, not second countable and not metrizable;
- the [closed extension of the first uncountable ordinal](../spaces/omega-one-closed-extension/index.md): first countable, separable, countably compact, sequentially compact and weakly locally compact, but not second countable, not Lindelöf, not metrizable, not Hausdorff, not compact and not σ-compact;
- the [closed extension of the countable power of the first uncountable ordinal](../spaces/omega-one-power-closed-extension/index.md): first countable, separable, countably compact and sequentially compact, but not second countable, not Lindelöf, not metrizable, not Hausdorff, not compact, not σ-compact and not weakly locally compact;
- the [sum of the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology](../spaces/franklin-rajagopalan-plus-compactification/index.md): separable, Hausdorff, countably compact, sequentially compact and weakly locally compact, but not first countable, not second countable, not Lindelöf, not metrizable, not compact and not σ-compact;
- the [sum of the countable power of the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology](../spaces/franklin-rajagopalan-power-plus-compactification/index.md): separable, Hausdorff, countably compact and sequentially compact, but not first countable, not second countable, not Lindelöf, not metrizable, not compact, not σ-compact and not weakly locally compact.

Each space page proves the values stated for it. None of the eighteen can be
omitted: the one-point space is the only one with all eleven properties, and
none of the other seventeen combinations is obtained from the combinations of
the remaining spaces in this way.
