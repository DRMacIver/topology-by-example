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
  witnesses: certificates/compact-hausdorff/witnesses.json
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
  - recipe: todorcevic-strong-s-cone
    axioms:
    - bounding-number-aleph-one
  - recipe: mrowka-qset-compact
    axioms:
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: sum(compact-suslin-interval, gruenhage-nyikos-non-zd)
    axioms:
    - binary-souslin-tree
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: sum(gruenhage-nyikos-zd, suslin-double-arrow)
    axioms:
    - binary-souslin-tree
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: product(fedorchuk-77-conn, fedorchuk-77-conn)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: product(fedorchuk-77-sep-zd, fedorchuk-77-sep-zd)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: product(fedorchuk-77-zd, fedorchuk-77-conn)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: product(fedorchuk-77-zd, fedorchuk-77-zd)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: uniform-cone(fedorchuk-77-sep-zd)
    axioms:
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, compact-suslin-interval)
    axioms:
    - binary-souslin-tree
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, suslin-double-arrow)
    axioms:
    - binary-souslin-tree
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: uniform-cone(sum(cantor-cube-omega-one, compact-suslin-interval))
    axioms:
    - binary-souslin-tree
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, compact-suslin-interval)
    axioms:
    - binary-souslin-tree
    - splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, suslin-double-arrow)
    axioms:
    - binary-souslin-tree
    - splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: uniform-cone(sum(cantor-cube-omega-one, compact-suslin-interval))
    axioms:
    - binary-souslin-tree
    - splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, compact-suslin-interval)
    axioms:
    - binary-souslin-tree
    - ~splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: sum(cantor-cube-omega-one, suslin-double-arrow)
    axioms:
    - binary-souslin-tree
    - ~splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: uniform-cone(sum(cantor-cube-omega-one, compact-suslin-interval))
    axioms:
    - binary-souslin-tree
    - ~splitting-number-aleph-one
    - ~ch
    - ~continuum-power-aleph-one
  - recipe: ch-sequential-scattered-s
    axioms:
    - ch
  - recipe: luzin-compact-s-space
    axioms:
    - ch
  - recipe: nyikos-bella-ch-radial-connected
    axioms:
    - ch
  - recipe: sum(cantor-set, ch-sequential-scattered-s)
    axioms:
    - ch
  - recipe: sum(cantor-set, uniform-cone(ch-sequential-scattered-s))
    axioms:
    - ch
  - recipe: sum(luzin-compact-s-space, unit-interval)
    axioms:
    - ch
  - recipe: uniform-cone(ch-sequential-scattered-s)
    axioms:
    - ch
  - recipe: wedge(nyikos-bella-ch-radial-connected, uniform-cone(kunen-ch-corson-compactum))
    axioms:
    - ch
  - recipe: connected-ostaszewski-compactum
    axioms:
    - diamond
  - recipe: efimov-non-tight-ord-ad-cone
    axioms:
    - diamond
  - recipe: efimov-non-tight-ord-ad-prod-conn
    axioms:
    - diamond
  - recipe: efimov-non-tight-ord-ad-prod-zd
    axioms:
    - diamond
  - recipe: efimov-non-tight-ord-cone
    axioms:
    - diamond
  - recipe: efimov-non-tight-ord-prod-conn
    axioms:
    - diamond
  - recipe: efimov-non-tight-ord-prod-zd
    axioms:
    - diamond
  - recipe: efimov-non-tight-sep-cone
    axioms:
    - diamond
  - recipe: efimov-non-tight-sep-zd
    axioms:
    - diamond
  - recipe: fedorchuk-cone-duplicate
    axioms:
    - diamond
  - recipe: fedorchuk-cone-partial-duplicate
    axioms:
    - diamond
  - recipe: fedorchuk-parovicenko-cone
    axioms:
    - diamond
  - recipe: fedorchuk-parovicenko-zd
    axioms:
    - diamond
  - recipe: fedorchuk-stalk-dup-full
    axioms:
    - diamond
  - recipe: fedorchuk-stalk-dup-part
    axioms:
    - diamond
  - recipe: ivanov-conn-square
    axioms:
    - diamond
  - recipe: ivanov-zd-square
    axioms:
    - diamond
  - recipe: measure-fedorchuk-cone
    axioms:
    - diamond
  - recipe: measure-fedorchuk-zd-prod
    axioms:
    - diamond
  - recipe: sum(connected-fedorchuk-compactum, efimov-non-tight-sep-cone)
    axioms:
    - diamond
  - recipe: sum(connected-fedorchuk-compactum, fedorchuk-parovicenko-cone)
    axioms:
    - diamond
  - recipe: sum(connected-fedorchuk-compactum, ivanov-conn-square)
    axioms:
    - diamond
  - recipe: sum(connected-fedorchuk-compactum, measure-fedorchuk-cone)
    axioms:
    - diamond
  - recipe: sum(efimov-non-tight-sep-cone, measure-fedorchuk-cone)
    axioms:
    - diamond
  - recipe: sum(efimov-non-tight-sep-zd, measure-fedorchuk-zd-prod)
    axioms:
    - diamond
  - recipe: wedge(compact-supercontinuum-star, connected-ostaszewski-compactum)
    axioms:
    - diamond
  - recipe: wedge(compact-suslin-interval, connected-ostaszewski-compactum)
    axioms:
    - diamond
  - recipe: wedge(compact-uncountable-star, connected-ostaszewski-compactum)
    axioms:
    - diamond
  - recipe: wedge(connected-ostaszewski-compactum, closed-long-ray)
    axioms:
    - diamond
  - recipe: wedge(connected-ostaszewski-compactum, closed-long-ray-c-plus)
    axioms:
    - diamond
  - recipe: wedge(connected-ostaszewski-compactum, connected-lexicographic-cube-kappa)
    axioms:
    - diamond
  - recipe: wedge(connected-ostaszewski-compactum, uniform-cone(suslin-parovicenko-interval))
    axioms:
    - diamond
  - recipe: wedge(efimov-non-tight-sep-cone, measure-fedorchuk-cone)
    axioms:
    - diamond
  - recipe: nsv-gamma-n-compact
    axioms:
    - martins-axiom-aleph-one
    - nsv-tower
  - recipe: sum(nsv-gamma-n-compact, cantor-set)
    axioms:
    - martins-axiom-aleph-one
    - nsv-tower
  - recipe: sum(nsv-gamma-n-compact, unit-interval)
    axioms:
    - martins-axiom-aleph-one
    - nsv-tower
  - recipe: cone-mrowka-qset
    axioms:
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: wedge(cone-mrowka-qset, compact-uncountable-star)
    axioms:
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: wedge(cone-mrowka-qset, compact-supercontinuum-star)
    axioms:
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: wedge(cone-mrowka-qset, compact-suslin-interval)
    axioms:
    - binary-souslin-tree
    - martins-axiom-sigma-centred
    - ~ch
  - recipe: cone-kunen-line
    axioms:
    - ch
  - recipe: luzin-comb-compact
    axioms:
    - ch
  - recipe: wedge(luzin-comb-compact, lexicographic-square)
    axioms:
    - ch
  - recipe: wedge(luzin-comb-compact, compact-suslin-interval)
    axioms:
    - diamond
  - recipe: wedge(luzin-comb-compact, uniform-cone(suslin-parovicenko-zero-dim))
    axioms:
    - diamond
  - recipe: irred-suslin-fedorchuk-77
    axioms:
    - binary-souslin-tree
    - splitting-number-aleph-one
    - continuum-power-aleph-one
  - recipe: sum(compact-suslin-interval, nsv-gamma-n-compact-sigma-centred)
    axioms:
    - binary-souslin-tree
    - martins-axiom-sigma-centred
    - ~ch
    - sigma-centred-nsv-tower
  - recipe: sum(suslin-double-arrow, nsv-gamma-n-compact-sigma-centred)
    axioms:
    - binary-souslin-tree
    - martins-axiom-sigma-centred
    - ~ch
    - sigma-centred-nsv-tower
---
This collection investigates twenty-eight properties of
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

In ZFC, 185 of the 598 candidate combinations are realised by the examples listed below,
built from individual compact Hausdorff spaces using [disjoint sums](../operators/sum.md),
[products](../operators/product.md), [closed-point wedge sums](../operators/wedge.md),
[uniform-height cones](../operators/uniform-cone.md), [countable powers](../operators/countable-power.md),
and [one-point compactifications](../operators/one-point-compactification.md).

For example, take the [quotient of $\beta\mathbb N$ identifying two remainder points](../spaces/beta-nat-identified-pair/index.md).
Adding the [gated $\beta\mathbb N$-fan](../spaces/gated-beta-fan/index.md) by disjoint sum
gives a separable example. A further summand, the
[Stone space of the Lebesgue measure algebra](../spaces/measure-algebra-stone-space/index.md),
destroys separability while preserving the countable chain condition.
Taking the [large gated continuum](../spaces/large-gated-continuum/index.md) instead
of the fan and the Stone space gives an example of weight greater than $\mathfrak c$.
None of the three sums has a nontrivial convergent sequence.

## Conditional examples

Two hundred and fifty-three further candidate combinations are realised under additional
set-theoretic assumptions:

- three under [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md) together with the
  [NSV ccc tower principle](../axioms/nsv-tower.md), built from the
  [Nyikos–Soukup–Veličković $\gamma\mathbb{N}$ compactification](../spaces/nsv-gamma-n-compact/index.md)
  and its disjoint sums with the Cantor set and the unit interval, plus two further non-separable
  combinations under a [binary Souslin tree](../axioms/binary-souslin-tree.md),
  [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md),
  $\neg\mathrm{CH}$, and the [$\sigma$-centred NSV tower principle](../axioms/sigma-centred-nsv-tower.md),
  built from the
  [$\sigma$-centred Nyikos–Soukup–Veličković $\gamma\mathbb{N}$ compactification](../spaces/nsv-gamma-n-compact-sigma-centred/index.md)
  in disjoint sums with the [compact Suslin interval](../spaces/compact-suslin-interval/index.md)
  and the [Suslin double arrow](../spaces/suslin-double-arrow/index.md);

- nineteen under [the existence of a normal binary Souslin tree](../axioms/binary-souslin-tree.md),
  including the [compact Suslin interval](../spaces/compact-suslin-interval/index.md), the
  [Cantor cone with Suslin height](../spaces/suslin-cantor-cone/index.md), and the
  Parovičenko compactifications
  [$\mathbb{N} \cup K_T$](../spaces/suslin-parovicenko-zero-dim/index.md) and
  [$\mathbb{N} \cup S$](../spaces/suslin-parovicenko-interval/index.md);
- eleven under [$\mathfrak{b} = \aleph_1$](../axioms/bounding-number-aleph-one.md), built from
  the [one-point compactification of Todorčević’s strong S-space](../spaces/one-point-todorcevic-strong-s/index.md),
  its [product with $\omega + 1$](../spaces/todorcevic-strong-s-prod-seq/index.md), and its
  [uniform cone](../spaces/todorcevic-strong-s-cone/index.md);
- eleven under [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md)
  and the negation of [the continuum hypothesis](../axioms/ch.md) (three together with a
  [binary Souslin tree](../axioms/binary-souslin-tree.md)), built from the
  [zero-dimensional](../spaces/gruenhage-nyikos-zd/index.md) and
  [non-zero-dimensional](../spaces/gruenhage-nyikos-non-zd/index.md) Gruenhage–Nyikos squares $D(Q)^2$,
  the [Cantor-tree Mrówka compactification on a $Q$-set](../spaces/mrowka-qset-compact/index.md),
  and the [connected one-point compactification of the Cantor-tree Mrówka space on a $Q$-set](../spaces/cone-mrowka-qset/index.md);
- thirty-two under [the continuum hypothesis](../axioms/ch.md), built from the
  [ccc Corson compactum under CH](../spaces/kunen-ch-corson-compactum/index.md),
  its [cube](../spaces/kunen-ch-corson-cube/index.md) and
  [diagonal quotient product](../spaces/kunen-ch-corson-diag-quot-prod-seq/index.md), the
  [first-countable compact S-space under CH](../spaces/ch-compact-s-space/index.md), the
  [completely normal first-countable compact S-space under CH](../spaces/luzin-compact-s-space/index.md),
  the [connected completely normal Fréchet–Urysohn compact S-space under CH](../spaces/cone-kunen-line/index.md),
  the [connected completely normal first-countable compact S-space under CH](../spaces/luzin-comb-compact/index.md),
  the [sequential non-Fréchet scattered compact S-space under CH](../spaces/ch-sequential-scattered-s/index.md),
  and the [Nyikos–Bella radial scattered compactum](../spaces/nyikos-bella-ch-radial/index.md) and its
  [reduced cone](../spaces/nyikos-bella-ch-radial-connected/index.md);
- forty-four under splitting-number and cardinal-exponentiation regimes
  ([$\mathfrak{s} = \aleph_1$](../axioms/splitting-number-aleph-one.md) or its negation,
  [$2^{\aleph_1} = \mathfrak{c}$](../axioms/continuum-power-aleph-one.md) or its negation, and
  ten in combination with a [binary Souslin tree](../axioms/binary-souslin-tree.md)), arising from
  cubes of weight $\aleph_1$, Stone–Čech compactifications of discrete spaces, the
  Fedorchuk 1977 [zero-dimensional](../spaces/fedorchuk-77-zd/index.md),
  [separable](../spaces/fedorchuk-77-sep-zd/index.md), and
  [connected](../spaces/fedorchuk-77-conn/index.md) pullback-resolution compacta, and the
  [irreducible Suslin–Fedorchuk 1977 zero-dimensional compactum](../spaces/irred-suslin-fedorchuk-77/index.md);
- one hundred and thirty-one under [the diamond principle](../axioms/diamond.md), built from the
  [one-point compactification of Ostaszewski’s space](../spaces/ostaszewski-compactification/index.md),
  the [connected Ostaszewski compactum](../spaces/connected-ostaszewski-compactum/index.md),
  [Fedorchuk’s compactum](../spaces/fedorchuk-compactum/index.md), the
  [connected Fedorchuk compactum](../spaces/connected-fedorchuk-compactum/index.md), their
  Alexandroff duplicates, stalk duplicates, Fedorchuk cones, Parovičenko compactifications,
  $\omega_1$-resolution non-tight Efimov compacta,
  [Ivanov’s squares](../spaces/ivanov-zd-square/index.md), the
  [measure-carrying non-separable Efimov compacta](../spaces/measure-fedorchuk-zd-prod/index.md),
  and wedges of the [connected completely normal first-countable compact S-space under CH](../spaces/luzin-comb-compact/index.md)
  with Suslin compacta.

## Status of the classification

A conditional example can have an obstruction under different set-theoretic
assumptions. For instance, under the
[two-column principle with coded initial families](../axioms/cohen-two-columns.md)
a separable compact Hausdorff space of cardinality greater than the continuum
[must contain a copy of $\beta\mathbb N$](../theorems/cohen-large-separable-compactum-contains-beta-nat.md).
Thus in this model a large separable compactum cannot be an Efimov space.
The classification remains partial.
