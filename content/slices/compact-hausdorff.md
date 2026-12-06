---
name: Compact Hausdorff spaces
ambient:
- compact
- t2
properties:
- finite
- countable
- cardinality-at-most-c
- weight-at-most-c
- metrizable
- separable
- countable-chain-condition
- first-countable
- frechet-urysohn
- sequential
- countable-tightness
- radial
- sequentially-compact
- has-nontrivial-convergent-sequence
- contains-beta-nat
- perfectly-normal
- hereditarily-paracompact
- completely-normal
- hereditarily-separable
- scattered
- zero-dimensional
- extremally-disconnected
- f-space
- linearly-orderable
- dyadic
- eberlein-compact
- corson-compact
- connected
order: 9
sparse:
  certificate: certificates/compact-hausdorff/manifest.json
  allow_unresolved: true
  conditional_recipes:
  - recipe: compact-suslin-interval
    axioms:
    - binary-souslin-tree
  - recipe: sum(compact-suslin-interval, cantor-set)
    axioms:
    - binary-souslin-tree
  - recipe: sum(sum(suslin-cantor-cone, franklin-compact), compact-franklin-rajagopalan)
    axioms:
    - binary-souslin-tree
  - recipe: sum(sum(suslin-double-arrow, franklin-compact), compact-franklin-rajagopalan)
    axioms:
    - binary-souslin-tree
  - recipe: sum(sum(suslin-double-arrow, rational-sequence-compactification), arcless-hereditarily-decomposable-continuum)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-cantor-cone, cantor-set)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-cantor-cone, franklin-compact)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-cantor-cone, helly-space)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-double-arrow, franklin-compact)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-double-arrow, rational-sequence-compactification)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-double-arrow, suslin-parovicenko-zero-dim)
    axioms:
    - binary-souslin-tree
  - recipe: suslin-cantor-cone
    axioms:
    - binary-souslin-tree
  - recipe: suslin-double-arrow
    axioms:
    - binary-souslin-tree
  - recipe: suslin-parovicenko-interval
    axioms:
    - binary-souslin-tree
  - recipe: suslin-parovicenko-zero-dim
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(sum(sum(suslin-cantor-cone, franklin-compact), compact-franklin-rajagopalan))
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(sum(suslin-cantor-cone, franklin-compact))
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(suslin-parovicenko-zero-dim)
    axioms:
    - binary-souslin-tree
  - recipe: wedge(suslin-cantor-cone, helly-space)
    axioms:
    - binary-souslin-tree
  - recipe: one-point-todorcevic-strong-s
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(one-point-todorcevic-strong-s, cantor-set)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(one-point-todorcevic-strong-s, compact-supercontinuum-star)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(one-point-todorcevic-strong-s, concentric-circles)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(one-point-todorcevic-strong-s, fort-two-to-c)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(one-point-todorcevic-strong-s, fort-uncountable)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(one-point-todorcevic-strong-s, todorcevic-corson-compact)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(one-point-todorcevic-strong-s, unit-interval)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(sum(one-point-todorcevic-strong-s, cantor-set), fort-two-to-c)
    axioms:
    - bounding-number-aleph-one
  - recipe: todorcevic-strong-s-prod-seq
    axioms:
    - bounding-number-aleph-one
  - recipe: ch-compact-s-space
    axioms:
    - ch
  - recipe: kunen-ch-corson-compactum
    axioms:
    - ch
  - recipe: kunen-ch-corson-cube
    axioms:
    - ch
  - recipe: kunen-ch-corson-diag-quot-prod-seq
    axioms:
    - ch
  - recipe: nyikos-bella-ch-radial
    axioms:
    - ch
  - recipe: sum(ch-compact-s-space, circle)
    axioms:
    - ch
  - recipe: sum(kunen-ch-corson-compactum, ch-compact-s-space)
    axioms:
    - ch
  - recipe: sum(kunen-ch-corson-compactum, circle)
    axioms:
    - ch
  - recipe: sum(kunen-ch-corson-cube, nyikos-bella-ch-radial)
    axioms:
    - ch
  - recipe: sum(nyikos-bella-ch-radial, cantor-set)
    axioms:
    - ch
  - recipe: sum(nyikos-bella-ch-radial, circle)
    axioms:
    - ch
  - recipe: uniform-cone(ch-compact-s-space)
    axioms:
    - ch
  - recipe: uniform-cone(kunen-ch-corson-compactum)
    axioms:
    - ch
  - recipe: uniform-cone(kunen-ch-corson-cube)
    axioms:
    - ch
  - recipe: uniform-cone(kunen-ch-corson-diag-quot-prod-seq)
    axioms:
    - ch
  - recipe: wedge(uniform-cone(kunen-ch-corson-compactum), compact-supercontinuum-star)
    axioms:
    - ch
  - recipe: wedge(uniform-cone(kunen-ch-corson-compactum), compact-uncountable-star)
    axioms:
    - ch
  - recipe: wedge(uniform-cone(kunen-ch-corson-compactum), connected-eberlein-comb)
    axioms:
    - ch
  - recipe: wedge(uniform-cone(kunen-ch-corson-cube), cantor-set)
    axioms:
    - ch
  - recipe: wedge(uniform-cone(kunen-ch-corson-diag-quot-prod-seq), cantor-set)
    axioms:
    - ch
  - recipe: wedge(uniform-cone(kunen-ch-corson-diag-quot-prod-seq), helly-space)
    axioms:
    - ch
  - recipe: stone-cech-omega-one
    axioms:
    - continuum-power-aleph-one
  - recipe: connected-fedorchuk-compactum
    axioms:
    - diamond
  - recipe: connected-fedorchuk-duplicate
    axioms:
    - diamond
  - recipe: connected-fedorchuk-partial-duplicate
    axioms:
    - diamond
  - recipe: fedorchuk-compactum
    axioms:
    - diamond
  - recipe: fedorchuk-cone-beta-nat
    axioms:
    - diamond
  - recipe: fedorchuk-cone-measure-algebra
    axioms:
    - diamond
  - recipe: fedorchuk-cone-measure-algebra-two-to-c
    axioms:
    - diamond
  - recipe: fedorchuk-duplicate
    axioms:
    - diamond
  - recipe: fedorchuk-partial-duplicate
    axioms:
    - diamond
  - recipe: ostaszewski-compactification
    axioms:
    - diamond
  - recipe: product(connected-fedorchuk-duplicate, fedorchuk-compactum)
    axioms:
    - diamond
  - recipe: product(fedorchuk-compactum, fedorchuk-duplicate)
    axioms:
    - diamond
  - recipe: product(fedorchuk-compactum, fedorchuk-partial-duplicate)
    axioms:
    - diamond
  - recipe: product(ostaszewski-compactification, cantor-set)
    axioms:
    - diamond
  - recipe: product(ostaszewski-compactification, countable-successor-ordinal)
    axioms:
    - diamond
  - recipe: product(ostaszewski-compactification, fort-two-to-c)
    axioms:
    - diamond
  - recipe: product(ostaszewski-compactification, fort-uncountable)
    axioms:
    - diamond
  - recipe: product(ostaszewski-compactification, todorcevic-corson-compact)
    axioms:
    - diamond
  - recipe: product(ostaszewski-compactification, unit-interval)
    axioms:
    - diamond
  - recipe: product(sum(fedorchuk-compactum, connected-fedorchuk-compactum), fedorchuk-partial-duplicate)
    axioms:
    - diamond
  - recipe: product(sum(ostaszewski-compactification, cantor-set), fort-two-to-c)
    axioms:
    - diamond
  - recipe: sum(ch-compact-s-space, one-point-todorcevic-strong-s)
    axioms:
    - diamond
  - recipe: sum(ch-compact-s-space, suslin-parovicenko-zero-dim)
    axioms:
    - diamond
  - recipe: sum(compact-suslin-interval, one-point-todorcevic-strong-s)
    axioms:
    - diamond
  - recipe: sum(connected-fedorchuk-compactum, beta-nat-identified-pair)
    axioms:
    - diamond
  - recipe: sum(connected-fedorchuk-compactum, measure-algebra-stone-space)
    axioms:
    - diamond
  - recipe: sum(connected-fedorchuk-compactum, measure-algebra-two-to-c)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, alexandroff-duplicate-cantor)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, alexandroff-square)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, arcless-hereditarily-decomposable-continuum)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, cantor-set)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, ch-compact-s-space)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, closed-long-ray)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, closed-long-ray-c-plus)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, closed-ordinal-c-plus)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, compact-supercontinuum-star)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, compact-suslin-interval)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, compact-uncountable-star)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, connected-fedorchuk-compactum)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, fort-two-to-c)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, franklin-compact)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, helly-space)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, kunen-ch-corson-compactum)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, lexicographic-cube-kappa)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, suslin-parovicenko-interval)
    axioms:
    - diamond
  - recipe: sum(fedorchuk-compactum, suslin-parovicenko-zero-dim)
    axioms:
    - diamond
  - recipe: sum(kunen-ch-corson-compactum, one-point-todorcevic-strong-s)
    axioms:
    - diamond
  - recipe: sum(nyikos-bella-ch-radial, compact-suslin-interval)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, alexandroff-square)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, cantor-set)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, closed-ordinal-c-plus)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, compact-supercontinuum-star)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, compact-suslin-interval)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, concentric-circles)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, connected-lexicographic-cube-kappa)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, fort-two-to-c)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, fort-uncountable)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, franklin-compact)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, helly-space)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, kunen-ch-corson-compactum)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, lexicographic-cube-kappa)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, long-circle)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, omega-one-plus-one)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, suslin-parovicenko-interval)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, suslin-parovicenko-zero-dim)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, todorcevic-corson-compact)
    axioms:
    - diamond
  - recipe: sum(ostaszewski-compactification, unit-interval)
    axioms:
    - diamond
  - recipe: sum(product(ostaszewski-compactification, cantor-set), compact-suslin-interval)
    axioms:
    - diamond
  - recipe: sum(product(ostaszewski-compactification, cantor-set), kunen-ch-corson-compactum)
    axioms:
    - diamond
  - recipe: sum(sum(fedorchuk-compactum, alexandroff-duplicate-cantor), franklin-compact)
    axioms:
    - diamond
  - recipe: sum(sum(fedorchuk-compactum, fort-two-to-c), franklin-compact)
    axioms:
    - diamond
  - recipe: sum(sum(fedorchuk-compactum, franklin-compact), kunen-ch-corson-compactum)
    axioms:
    - diamond
  - recipe: sum(sum(ostaszewski-compactification, cantor-set), closed-ordinal-c-plus)
    axioms:
    - diamond
  - recipe: sum(sum(ostaszewski-compactification, cantor-set), fort-two-to-c)
    axioms:
    - diamond
  - recipe: sum(sum(ostaszewski-compactification, cantor-set), franklin-compact)
    axioms:
    - diamond
  - recipe: sum(sum(ostaszewski-compactification, cantor-set), omega-one-plus-one)
    axioms:
    - diamond
  - recipe: sum(sum(ostaszewski-compactification, long-circle), fort-two-to-c)
    axioms:
    - diamond
  - recipe: sum(suslin-parovicenko-interval, one-point-todorcevic-strong-s)
    axioms:
    - diamond
  - recipe: sum(suslin-parovicenko-zero-dim, one-point-todorcevic-strong-s)
    axioms:
    - diamond
  - recipe: sum(uniform-cone(ch-compact-s-space), one-point-todorcevic-strong-s)
    axioms:
    - diamond
  - recipe: sum(uniform-cone(fedorchuk-compactum), arcless-hereditarily-decomposable-continuum)
    axioms:
    - diamond
  - recipe: sum(uniform-cone(fedorchuk-compactum), compact-supercontinuum-star)
    axioms:
    - diamond
  - recipe: sum(uniform-cone(fedorchuk-compactum), kunen-ch-corson-compactum)
    axioms:
    - diamond
  - recipe: sum(uniform-cone(ostaszewski-compactification), fort-two-to-c)
    axioms:
    - diamond
  - recipe: uniform-cone(fedorchuk-compactum)
    axioms:
    - diamond
  - recipe: uniform-cone(ostaszewski-compactification)
    axioms:
    - diamond
  - recipe: uniform-cone(sum(fedorchuk-compactum, compact-franklin-rajagopalan))
    axioms:
    - diamond
  - recipe: uniform-cone(sum(ostaszewski-compactification, fort-two-to-c))
    axioms:
    - diamond
  - recipe: uniform-cone(sum(ostaszewski-compactification, fort-uncountable))
    axioms:
    - diamond
  - recipe: uniform-cone(sum(ostaszewski-compactification, helly-space))
    axioms:
    - diamond
  - recipe: wedge(connected-fedorchuk-compactum, circle)
    axioms:
    - diamond
  - recipe: wedge(connected-fedorchuk-compactum, closed-long-ray)
    axioms:
    - diamond
  - recipe: wedge(connected-fedorchuk-compactum, closed-long-ray-c-plus)
    axioms:
    - diamond
  - recipe: wedge(connected-fedorchuk-compactum, compact-supercontinuum-star)
    axioms:
    - diamond
  - recipe: wedge(connected-fedorchuk-compactum, compact-suslin-interval)
    axioms:
    - diamond
  - recipe: wedge(connected-fedorchuk-compactum, compact-uncountable-star)
    axioms:
    - diamond
  - recipe: wedge(uniform-cone(fedorchuk-compactum), alexandroff-square)
    axioms:
    - diamond
  - recipe: wedge(uniform-cone(fedorchuk-compactum), compact-supercontinuum-star)
    axioms:
    - diamond
  - recipe: wedge(uniform-cone(fedorchuk-compactum), compact-suslin-interval)
    axioms:
    - diamond
  - recipe: wedge(uniform-cone(fedorchuk-compactum), helly-space)
    axioms:
    - diamond
  - recipe: wedge(uniform-cone(ostaszewski-compactification), compact-suslin-interval)
    axioms:
    - diamond
  - recipe: wedge(uniform-cone(suslin-parovicenko-zero-dim), connected-fedorchuk-compactum)
    axioms:
    - diamond
  - recipe: gruenhage-nyikos-non-zd
    axioms:
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: gruenhage-nyikos-zd
    axioms:
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: sum(gruenhage-nyikos-zd, connected-eberlein-comb)
    axioms:
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: sum(gruenhage-nyikos-zd, first-countable-corson-non-eberlein)
    axioms:
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: cantor-cube-omega-one
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, alexandroff-duplicate-cantor)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, alexandroff-square)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, arcless-hereditarily-decomposable-continuum)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, closed-long-ray-c-plus)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, closed-ordinal-c-plus)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, compact-franklin-rajagopalan)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, connected-lexicographic-cube-kappa)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, helly-space)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, lexicographic-cube-kappa)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: uniform-cone(cantor-cube-omega-one)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: wedge(uniform-cone(cantor-cube-omega-one), alexandroff-square)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: wedge(uniform-cone(cantor-cube-omega-one), closed-long-ray-c-plus)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: wedge(uniform-cone(cantor-cube-omega-one), connected-lexicographic-cube-kappa)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: cantor-cube-omega-one
    axioms:
    - splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, arcless-hereditarily-decomposable-continuum)
    axioms:
    - splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, compact-franklin-rajagopalan)
    axioms:
    - splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, helly-space)
    axioms:
    - splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: uniform-cone(cantor-cube-omega-one)
    axioms:
    - splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: cantor-cube-omega-one
    axioms:
    - ~splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, arcless-hereditarily-decomposable-continuum)
    axioms:
    - ~splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: uniform-cone(cantor-cube-omega-one)
    axioms:
    - ~splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: cantor-cube-omega-one
    axioms:
    - ~splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: product(uniform-cone(cantor-cube-omega-one), helly-space)
    axioms:
    - ~splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, arcless-hereditarily-decomposable-continuum)
    axioms:
    - ~splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, compact-franklin-rajagopalan)
    axioms:
    - ~splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, helly-space)
    axioms:
    - ~splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: uniform-cone(cantor-cube-omega-one)
    axioms:
    - ~splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
lean:
  module: TopologyByExample.Slices.CompactHausdorff.StudyClassification
  correctness: TopologyByExample.Slices.CompactHausdorff.Classification.classify_correct
  coverage: TopologyByExample.Slices.CompactHausdorff.Classification.topology_cover
  bounds: TopologyByExample.Slices.CompactHausdorff.Classification.bounds
---
This work-in-progress collection investigates twenty-eight properties of
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md) spaces, organised into five
groups:

- seven size and cardinal-bound properties: [finite](../properties/finite.md),
  [countable](../properties/countable.md),
  [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md),
  [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md),
  [metrizable](../properties/metrizable.md), [separable](../properties/separable.md) and
  [countable chain condition](../properties/countable-chain-condition.md);
- eight convergence and Efimov-type properties:
  [first countable](../properties/first-countable.md),
  [Fréchet–Urysohn](../properties/frechet-urysohn.md), [sequential](../properties/sequential.md),
  [countably tight](../properties/countable-tightness.md), [radial](../properties/radial.md),
  [sequentially compact](../properties/sequentially-compact.md),
  [has a nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) and
  [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md);
- four hereditary separation and separability properties:
  [perfectly normal](../properties/perfectly-normal.md),
  [hereditarily paracompact](../properties/hereditarily-paracompact.md),
  [completely normal](../properties/completely-normal.md) and
  [hereditarily separable](../properties/hereditarily-separable.md);
- eight structural classes of compacta: [scattered](../properties/scattered.md),
  [zero-dimensional](../properties/zero-dimensional.md),
  [extremally disconnected](../properties/extremally-disconnected.md),
  [F-space](../properties/f-space.md),
  [linearly orderable](../properties/linearly-orderable.md),
  [dyadic](../properties/dyadic.md), [Eberlein compact](../properties/eberlein-compact.md) and
  [Corson compact](../properties/corson-compact.md);
- connectedness: [connected](../properties/connected.md).

Every compact Hausdorff space is normal, paracompact, locally compact and Tychonoff; restricting
to this ambient class focuses attention on the finer cardinal, convergence, hereditary and
functional-analytic distinctions among compacta. Implications among these twenty-eight properties
restrict every compact Hausdorff space to a cover of 598 candidate combinations.

## Examples in ZFC

In ZFC, 178 of the 598 candidate combinations are currently realised by the examples listed below,
built from individual compact Hausdorff spaces using [disjoint sums](../operators/sum.md),
[products](../operators/product.md), [closed-point wedge sums](../operators/wedge.md),
[uniform-height cones](../operators/uniform-cone.md), [countable powers](../operators/countable-power.md),
and [one-point compactifications](../operators/one-point-compactification.md).

## Conditional examples

One hundred and eighty-five further candidate combinations are realised under additional
set-theoretic assumptions:

- nineteen under [the existence of a normal binary Souslin tree](../axioms/binary-souslin-tree.md),
  including the [compact Suslin interval](../spaces/compact-suslin-interval/index.md), the
  [Cantor cone with Suslin height](../spaces/suslin-cantor-cone/index.md), and the
  Parovičenko compactifications
  [$\mathbb{N} \cup K_T$](../spaces/suslin-parovicenko-zero-dim/index.md) and
  [$\mathbb{N} \cup S$](../spaces/suslin-parovicenko-interval/index.md);
- ten under [$\mathfrak{b} = \aleph_1$](../axioms/bounding-number-aleph-one.md), built from
  the [one-point compactification of Todorčević’s strong S-space](../spaces/one-point-todorcevic-strong-s/index.md)
  and its [product with $\omega + 1$](../spaces/todorcevic-strong-s-prod-seq/index.md);
- four under [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md)
  and the negation of [the continuum hypothesis](../axioms/ch.md), built from the
  [zero-dimensional](../spaces/gruenhage-nyikos-zd/index.md) and
  [non-zero-dimensional](../spaces/gruenhage-nyikos-non-zd/index.md) Gruenhage–Nyikos squares $D(Q)^2$;
- twenty-one under [the continuum hypothesis](../axioms/ch.md), built from the
  [ccc Corson compactum under CH](../spaces/kunen-ch-corson-compactum/index.md),
  its [cube](../spaces/kunen-ch-corson-cube/index.md) and
  [diagonal quotient product](../spaces/kunen-ch-corson-diag-quot-prod-seq/index.md), the
  [first-countable compact S-space under CH](../spaces/ch-compact-s-space/index.md), and the
  [Nyikos–Bella radial scattered compactum](../spaces/nyikos-bella-ch-radial/index.md);
- twenty-nine under [$\mathfrak{s} = \aleph_1$](../axioms/splitting-number-aleph-one.md) and
  [$2^{\aleph_1} = \mathfrak{c}$](../axioms/continuum-power-aleph-one.md), arising from the
  splitting-number and weight dichotomies on cubes of weight $\aleph_1$ and Stone–Čech
  compactifications of discrete spaces;
- one hundred and two under [the diamond principle](../axioms/diamond.md), built from the
  [one-point compactification of Ostaszewski’s space](../spaces/ostaszewski-compactification/index.md),
  [Fedorchuk’s compactum](../spaces/fedorchuk-compactum/index.md), the
  [connected Fedorchuk compactum](../spaces/connected-fedorchuk-compactum/index.md), their
  full and partial Alexandroff duplicates, and the three Fedorchuk cones over
  [$\beta\mathbb{N}$](../spaces/fedorchuk-cone-beta-nat/index.md),
  [the Lebesgue measure algebra Stone space](../spaces/fedorchuk-cone-measure-algebra/index.md), and
  [the measure algebra on $2^{\mathfrak{c}}$](../spaces/fedorchuk-cone-measure-algebra-two-to-c/index.md).

## Status of the classification

This is a work-in-progress partial classification: 178 of the 598 candidate combinations are
realised in ZFC, 185 are realised conditionally under explicit additional set-theoretic assumptions,
and 235 candidate combinations remain unresolved. An unresolved candidate records only the absence
of an example or refutation here, not an open problem in the literature.
