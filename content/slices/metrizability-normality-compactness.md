---
name: "Metrizability, normality and compactness"
properties: [t2, regular, normal, first-countable, second-countable, separable, lindelof, compact, countably-compact, metrizable, sequentially-compact]
base_spaces: [one-point-space, indiscrete-pair, sierpinski-space, cofinite-naturals, double-arrow, rational-sequence-compactification, lexicographic-square, franklin-rajagopalan-plus-compactification, omega-one, baire-space, discrete-reals, stone-cech-naturals, k-topology, rational-sequence-topology, left-ray-omega-one, franklin-rajagopalan-initial-plus-naturals, franklin-rajagopalan-point, franklin-rajagopalan-plank, vaughan-space]
top_space: one-point-space
order: 5
lean_name: S5
chains:
  - [compact-implies-sigma-compact, sigma-compact-implies-lindelof]
  - [metrizable-implies-perfectly-normal, perfectly-normal-implies-completely-normal, completely-normal-implies-normal]
  - [first-countable-implies-frechet-urysohn, frechet-urysohn-implies-sequential, sequential-countably-compact-implies-sequentially-compact]
  - [t2-implies-t1, t1-implies-r0, normal-r0-implies-completely-regular, completely-regular-implies-regular]
conditional_spaces: [franklin-rajagopalan-space]
lean:
  module: TopologyByExample.Slices.S5.Complete
  correctness: TopologyByExample.Slices.S5.solve_correct_library
  completeness: TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent
  count: TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_library
conditional:
  - axioms: [tower-number-aleph-one]
    completeness: TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_towerNumber
    count: TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_of_towerNumber
    except:
      combinations: [[first-countable, separable, countably-compact, regular, ~normal, ~compact]]
      lean: TopologyByExample.Slices.S5.nonNormalOpenRows
  - axioms: [ch]
    completeness: TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_ch
    except:
      combinations: [[first-countable, separable, countably-compact, regular, ~normal, ~compact]]
      lean: TopologyByExample.Slices.S5.nonNormalOpenRows
---
This study considers eleven properties together: the separation properties
[Hausdorff](../properties/t2.md), [regular](../properties/regular.md) and
[normal](../properties/normal.md); the countability properties
[first countable](../properties/first-countable.md),
[second countable](../properties/second-countable.md),
[separable](../properties/separable.md) and [Lindelöf](../properties/lindelof.md);
[metrizable](../properties/metrizable.md); and the compactness properties
[compact](../properties/compact.md), [countably compact](../properties/countably-compact.md)
and [sequentially compact](../properties/sequentially-compact.md). It determines which of
the $2^{11} = 2048$ combinations of these properties occur in a topological space, with four
exceptions that form two open problems.

Many classical theorems of general topology are implications among these properties:
[Urysohn's metrization theorem](../theorems/regular-t2-second-countable-implies-metrizable.md), that
second countable regular Hausdorff spaces are metrizable;
[regular Lindelöf spaces are normal](../theorems/regular-lindelof-implies-normal.md);
[compact Hausdorff spaces are normal](../theorems/compact-t2-implies-normal.md);
[first countable, countably compact Hausdorff spaces are regular](../theorems/first-countable-t2-countably-compact-implies-regular.md);
and [sequentially compact metrizable spaces are compact](../theorems/metrizable-sequentially-compact-implies-compact.md).
Together with a few elementary implications, these account for all combinations ruled out
here: every other combination outside the two open problems is realised in ZFC, and the two
normal combinations of the open problems are realised under additional set-theoretic
assumptions.

## The implications

Twenty implications hold among the eleven properties. A second countable space is
[first countable](../theorems/second-countable-implies-first-countable.md),
[separable](../theorems/second-countable-implies-separable.md) and
[Lindelöf](../theorems/second-countable-implies-lindelof.md). A metrizable space is
[first countable](../theorems/metrizable-implies-first-countable.md),
[Hausdorff](../theorems/metrizable-implies-t2.md) and
[regular](../theorems/metrizable-implies-regular.md) (the last also follows from the others), and it is
normal, since [metrizable spaces are perfectly normal](../theorems/metrizable-implies-perfectly-normal.md),
[perfectly normal spaces are completely normal](../theorems/perfectly-normal-implies-completely-normal.md)
and [completely normal spaces are normal](../theorems/completely-normal-implies-normal.md).
[Separable metrizable spaces are second countable](../theorems/separable-metrizable-implies-second-countable.md),
[Lindelöf metrizable spaces are separable](../theorems/lindelof-metrizable-implies-separable.md), and
[second countable regular Hausdorff spaces are metrizable](../theorems/regular-t2-second-countable-implies-metrizable.md).

A compact space is [countably compact](../theorems/compact-implies-countably-compact.md) and Lindelöf,
since [compact spaces are σ-compact](../theorems/compact-implies-sigma-compact.md) and
[σ-compact spaces are Lindelöf](../theorems/sigma-compact-implies-lindelof.md);
[sequentially compact spaces are countably compact](../theorems/sequentially-compact-implies-countably-compact.md);
and [countably compact Lindelöf spaces are compact](../theorems/lindelof-countably-compact-implies-compact.md).
A first countable, countably compact space is sequentially compact, since
[first countable spaces are Fréchet–Urysohn](../theorems/first-countable-implies-frechet-urysohn.md),
[Fréchet–Urysohn spaces are sequential](../theorems/frechet-urysohn-implies-sequential.md) and
[sequential countably compact spaces are sequentially compact](../theorems/sequential-countably-compact-implies-sequentially-compact.md).
[Sequentially compact metrizable spaces are compact](../theorems/metrizable-sequentially-compact-implies-compact.md).

The remaining four relate the separation properties to the others or to each other.
[Compact Hausdorff spaces are normal](../theorems/compact-t2-implies-normal.md),
[regular Lindelöf spaces are normal](../theorems/regular-lindelof-implies-normal.md), and
[first countable, countably compact Hausdorff spaces are regular](../theorems/first-countable-t2-countably-compact-implies-regular.md).
A normal Hausdorff space is regular, since
[Hausdorff spaces are T₁](../theorems/t2-implies-t1.md), [T₁ spaces are R₀](../theorems/t1-implies-r0.md),
[normal R₀ spaces are completely regular](../theorems/normal-r0-implies-completely-regular.md) and
[completely regular spaces are regular](../theorems/completely-regular-implies-regular.md).

These implications leave 122 of the 2048 combinations; every other combination is ruled
out by one of them. Of the 122, 118 are realised in ZFC by spaces built from the examples
below. The other four are the combinations first countable, separable, countably compact
and regular but not compact (these spaces are then sequentially compact, and neither second
countable, Lindelöf nor metrizable), split by whether the space is normal and whether it is
Hausdorff. The two normal ones are asked about by
[Nyikos's Problem 1](../problems/nyikos-problem-1.md), and the two that are not normal by the
[question of a separable, first countable, countably compact, regular space that is not normal](../problems/separable-countably-compact-non-normal.md).
Whether either pair occurs in ZFC is open.

If the [tower number is $\aleph_1$](../axioms/tower-number-aleph-one.md), in particular under
the [continuum hypothesis](../axioms/ch.md), the two normal combinations occur: the
[Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md) has the one with
the Hausdorff property, and its disjoint sum with the
[two-point indiscrete space](../spaces/indiscrete-pair/index.md) the one without. So then
between 120 and 122 combinations occur. For the two non-normal combinations the literature
reports separable examples under additional axioms, among them the continuum hypothesis; none
of these constructions is treated here.

## The examples

Each of the eleven properties holds of a disjoint sum exactly when it holds of both summands
(see the [sum](../operators/sum.md) construction). Hence if two combinations occur, so does
the combination in which a property holds exactly when it holds in both, and every
combination that the implications allow, apart from the four of the open problems, is
obtained in this way from the combinations of the following nineteen spaces:

- the [one-point space](../spaces/one-point-space/index.md), which has all eleven properties;
- the [two-point indiscrete space](../spaces/indiscrete-pair/index.md): regular, normal, first countable, second countable, separable, Lindelöf, compact, countably compact and sequentially compact, but not Hausdorff and not metrizable;
- [Sierpiński space](../spaces/sierpinski-space/index.md): normal, first countable, second countable, separable, Lindelöf, compact, countably compact and sequentially compact, but not Hausdorff, not regular and not metrizable;
- the [cofinite topology on the natural numbers](../spaces/cofinite-naturals/index.md): first countable, second countable, separable, Lindelöf, compact, countably compact and sequentially compact, but not Hausdorff, not regular, not normal and not metrizable;
- the [double arrow space](../spaces/double-arrow/index.md): Hausdorff, regular, normal, first countable, separable, Lindelöf, compact, countably compact and sequentially compact, but not second countable and not metrizable;
- the [one-point compactification of the rational sequence topology](../spaces/rational-sequence-compactification/index.md): Hausdorff, regular, normal, separable, Lindelöf, compact, countably compact and sequentially compact, but not first countable, not second countable and not metrizable;
- the [lexicographically ordered unit square](../spaces/lexicographic-square/index.md): Hausdorff, regular, normal, first countable, Lindelöf, compact, countably compact and sequentially compact, but not second countable, not separable and not metrizable;
- the [sum of the Franklin–Rajagopalan space and the one-point compactification of the rational sequence topology](../spaces/franklin-rajagopalan-plus-compactification/index.md): Hausdorff, regular, normal, separable, countably compact and sequentially compact, but not first countable, not second countable, not Lindelöf, not compact and not metrizable;
- the [first uncountable ordinal](../spaces/omega-one/index.md): Hausdorff, regular, normal, first countable, countably compact and sequentially compact, but not second countable, not separable, not Lindelöf, not compact and not metrizable;
- the [Baire space](../spaces/baire-space/index.md): Hausdorff, regular, normal, first countable, second countable, separable, Lindelöf and metrizable, but not compact, not countably compact and not sequentially compact;
- the [reals with the discrete topology](../spaces/discrete-reals/index.md): Hausdorff, regular, normal, first countable and metrizable, but not second countable, not separable, not Lindelöf, not compact, not countably compact and not sequentially compact;
- the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md): Hausdorff, regular, normal, separable, Lindelöf, compact and countably compact, but not first countable, not second countable, not metrizable and not sequentially compact;
- the [K-topology on the reals](../spaces/k-topology/index.md): Hausdorff, first countable, second countable, separable and Lindelöf, but not regular, not normal, not compact, not countably compact, not metrizable and not sequentially compact;
- the [rational sequence topology](../spaces/rational-sequence-topology/index.md): Hausdorff, regular, first countable and separable, but not normal, not second countable, not Lindelöf, not compact, not countably compact, not metrizable and not sequentially compact;
- the [left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md): normal, first countable, separable, countably compact and sequentially compact, but not Hausdorff, not regular, not second countable, not Lindelöf, not compact and not metrizable;
- the [sum of the initial part of the Franklin–Rajagopalan space and the countably infinite discrete space](../spaces/franklin-rajagopalan-initial-plus-naturals/index.md): Hausdorff, regular, normal, first countable and separable, but not second countable, not Lindelöf, not compact, not countably compact, not metrizable and not sequentially compact;
- the [Franklin–Rajagopalan space with a point at infinity](../spaces/franklin-rajagopalan-point/index.md): Hausdorff, separable, countably compact and sequentially compact, but not regular, not normal, not first countable, not second countable, not Lindelöf, not compact and not metrizable;
- the [product of the Franklin–Rajagopalan space with its one-point compactification](../spaces/franklin-rajagopalan-plank/index.md): Hausdorff, regular, separable, countably compact and sequentially compact, but not normal, not first countable, not second countable, not Lindelöf, not compact and not metrizable;
- [Vaughan's space](../spaces/vaughan-space/index.md): Hausdorff, regular, first countable, countably compact and sequentially compact, but not normal, not second countable, not separable, not Lindelöf, not compact and not metrizable.

Each space page proves the values stated for it, all in ZFC. None of the nineteen can be
omitted: the one-point space is the only one with all eleven properties, and none of the
other eighteen combinations is obtained from the combinations of the remaining spaces in this
way.

The last five examples show that the classical theorems above are sharp in the directions the
open problems do not touch.

- Normality does not give regularity without the Hausdorff property: the left ray topology on
  $\omega_1$ is separable, first countable, countably compact and normal but not regular.
- A separable, first countable, normal space need not be Lindelöf: the sum of the initial
  part of the Franklin–Rajagopalan space and the countably infinite discrete space is one.
- Regularity can fail for a separable, countably compact Hausdorff space that is not first
  countable: the Franklin–Rajagopalan space with a point at infinity is one.
- Normality can fail for a separable, countably compact, regular space that is not first
  countable: the product of the Franklin–Rajagopalan space with its one-point compactification
  is one.
- Normality can fail for a first countable, countably compact Hausdorff space that is not
  separable: Vaughan's space is one.
