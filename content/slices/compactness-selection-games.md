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
- k1-space
- k2-space
- compact
- sigma-compact
- lindelof
- locally-compact
- core-compact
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
  conditional_recipes:
  - recipe: tower-fan
    axioms: [diamond]
  - recipe: single-selection-fan
    axioms: [diamond]
  - recipe: sum(tower-fan, plane)
    axioms: [diamond]
  - recipe: sum(tower-fan, ray-tip)
    axioms: [diamond]
  - recipe: sum(tower-fan, gap-grid)
    axioms: [diamond]
  - recipe: sum(tower-fan, jia-dcpo)
    axioms: [diamond]
  - recipe: sum(tower-fan, chen-dcpo)
    axioms: [diamond]
  - recipe: sum(tower-fan, telophase)
    axioms: [diamond]
  - recipe: sum(tower-fan, branch-tip)
    axioms: [diamond]
  - recipe: sum(tower-fan, rooted-fork)
    axioms: [diamond]
  - recipe: sum(tower-fan, appert-space)
    axioms: [diamond]
  - recipe: sum(tower-fan, split-spokes)
    axioms: [diamond]
  - recipe: sum(tower-fan, opc-rationals)
    axioms: [diamond]
  - recipe: sum(tower-fan, cofinite-reals)
    axioms: [diamond]
  - recipe: sum(tower-fan, compact-leaves)
    axioms: [diamond]
  - recipe: sum(tower-fan, opc-arens-fort)
    axioms: [diamond]
  - recipe: sum(tower-fan, punctured-rows)
    axioms: [diamond]
  - recipe: sum(tower-fan, wedge-cylinder)
    axioms: [diamond]
  - recipe: sum(tower-fan, real-direct-sum)
    axioms: [diamond]
  - recipe: sum(tower-fan, rigid-line-rows)
    axioms: [diamond]
  - recipe: sum(trace-fan, real-direct-sum)
    axioms: [ch]
  - recipe: sum(single-selection-fan, plane)
    axioms: [diamond]
  - recipe: sum(tower-fan, cofinite-naturals)
    axioms: [diamond]
  - recipe: sum(tower-fan, compact-complement)
    axioms: [diamond]
  - recipe: sum(tower-fan, perfect-set-layers)
    axioms: [diamond]
  - recipe: sum(tower-fan, weak-hilbert-space)
    axioms: [diamond]
  - recipe: sum(trace-fan, weak-hilbert-space)
    axioms: [ch]
  - recipe: sum(tower-fan, arens-fort-triangle)
    axioms: [diamond]
  - recipe: sum(tower-fan, interval-with-leaves)
    axioms: [diamond]
  - recipe: sum(tower-fan, opc-rationals-square)
    axioms: [diamond]
  - recipe: sum(tower-fan, double-rational-wedge)
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(chen-dcpo, plane))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(plane, real-scott))
    axioms: [diamond]
  - recipe: sum(tower-fan, two-arcs-sharing-a-ray)
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(rooted-fork, plane))
    axioms: [diamond]
  - recipe: sum(tower-fan, lower-branch-mad-private)
    axioms: [diamond]
  - recipe: sum(tower-fan, open-extension(misra-e0))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(plane, opc-rationals))
    axioms: [diamond]
  - recipe: sum(tower-fan, cofinite-reals-times-plane)
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(compact-leaves, plane))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(plane, cofinite-reals))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(plane, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(tower-fan, closed-extension(chen-dcpo))
    axioms: [diamond]
  - recipe: sum(tower-fan, perfect-set-sequences-limit)
    axioms: [diamond]
  - recipe: sum(tower-fan, rigid-tree-layer-plus-point)
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(torus, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(trace-fan, rigid-tree-layer-plus-point)
    axioms: [ch]
  - recipe: sum(tower-fan, sum(ray-tip, compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(punctured-rows, gap-grid))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(real-direct-sum, ray-tip))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(telophase, opc-rationals))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-arens-fort, telophase))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(punctured-rows, chen-dcpo))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(telophase, compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(telophase, noetherian-mad))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-rationals-square, plane))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(plane, closed-ray-omega-one))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(punctured-rows, rooted-fork))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(rooted-fork, compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(cofinite-naturals, telophase))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-rationals, modified-fort))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(real-direct-sum, rooted-fork))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(modified-fort, cofinite-reals))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(modified-fort, compact-leaves))
    axioms: [diamond]
  - recipe: sum(escaping-strip, sum(opc-arens-fort, telophase))
    axioms: [diamond]
  - recipe: sum(escaping-strip, sum(telophase, noetherian-mad))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(cofinite-reals, compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(cofinite-reals, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-arens-fort, wedge-cylinder))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(wedge-cylinder, compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(compact-leaves, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-rationals-square, telophase))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(rigid-line-space, opc-rationals))
    axioms: [diamond]
  - recipe: sum(labelled-ladders, sum(telophase, noetherian-mad))
    axioms: [diamond]
  - recipe: sum(tower-fan, compact-coded-cylinder-line-extension)
    axioms: [diamond]
  - recipe: sum(tower-fan, alexandroff-duplicate(real-direct-sum))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(arens-fort-space, closed-long-ray))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(noetherian-mad, cofinite-naturals))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-rationals, modified-telophase))
    axioms: [diamond]
  - recipe: sum(tower-fan, alexandroff-duplicate-cofinite-naturals)
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(arens-fort-triangle, opc-rationals))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(closed-extension(chen-dcpo), plane))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(compact-complement, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(compact-leaves, modified-telophase))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-arens-fort, two-limit-sequence))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(punctured-rows, compact-complement))
    axioms: [diamond]
  - recipe: sum(labelled-ladders, sum(hg-sum-7c889e835c, telophase))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(compact-leaves, arens-fort-triangle))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-arens-fort, dispersion-tail-nat))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-arens-fort, open-long-ray-upper))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-rationals-square, modified-fort))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(real-direct-sum, perfect-set-layers))
    axioms: [diamond]
  - recipe: sum(escaping-strip, sum(noetherian-mad, poset-two-zeros))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(arens-fort-triangle, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(cofinite-naturals, two-limit-lattice))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(opc-rationals-square, wedge-cylinder))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(plane, opc-arens-fort), branch-tip))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(plane, opc-arens-fort), rooted-fork))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(open-extension(misra-e0), compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, product(interval-with-leaves, real-direct-sum))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(open-extension-large-rigid-tree, telophase))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(perfect-set-sequences-limit, opc-rationals))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(plane, cofinite-reals), compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(plane, opc-arens-fort), cofinite-reals))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(plane, opc-arens-fort), compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, alexandroff-duplicate(sum(binary-prefix, plane)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(cantor-cube-face-sequences, wide-set-layers))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(closed-extension(chen-dcpo), compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(compact-leaves, perfect-set-sequences-limit))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(rigid-line-rows, sum(compact-leaves, plane)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(rigid-line-space, sum(plane, opc-rationals)))
    axioms: [diamond]
  - recipe: sum(labelled-ladders, sum(chen-dcpo, sum(plane, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(stationary-limits, sum(plane, opc-rationals)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(arens-fort-triangle, sum(compact-leaves, plane)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(compact-leaves, two-sequences-ultrafilter-point))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(poset-two-zeros, real-line), compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(perfect-set-sequences-limit, arens-fort-triangle))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(rigid-line-rows, sum(torus, arens-fort-triangle)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(telophase, cofinite-right-ray-omega-one-plus-one))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(cofinite-right-ray-omega-one-plus-one, rooted-fork))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(cofinite-reals, opc-arens-fort), modified-fort))
    axioms: [diamond]
  - recipe: sum(labelled-ladders, sum(sum(telophase, noetherian-mad), appert-space))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(cofinite-reals, opc-arens-fort), compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(two-arcs-sharing-a-ray, sum(torus, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(tower-fan, alexandroff-duplicate(rigid-tree-layer-plus-appert-space))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(noetherian-mad, cofinite-naturals), modified-fort))
    axioms: [diamond]
  - recipe: sum(tower-fan, product(alexandroff-duplicate(noetherian-mad), generic-rows))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(alexandroff-duplicate(binary-prefix), upper-ray-private))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(opc-arens-fort, two-limit-sequence), compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(plane, opc-arens-fort), closed-extension(chen-dcpo)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(rigid-line-rows, sum(compact-leaves, arens-fort-triangle)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(rigid-line-space, sum(arens-fort-triangle, opc-rationals)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(rigid-line-space, sum(compact-leaves, modified-telophase)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(open-extension(misra-e0), sum(rooted-fork, compact-leaves)))
    axioms: [diamond]
  - recipe: sum(tower-fan, product(alexandroff-duplicate(compact-complement), generic-rows))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(arens-fort-triangle, sum(opc-rationals, modified-telophase)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(arens-fort-triangle, sum(compact-leaves, modified-telophase)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(mad-cofinite-remainder, finite-leaf-extension(noetherian-mad)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(wedge(real-line, open-extension(appert-space)), compact-leaves))
    axioms: [diamond]
  - recipe: sum(special-luzin-set, sum(real-direct-sum, menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(tower-fan, sum(torus, alexandroff-duplicate(rigid-tree-layer-plus-appert-space)))
    axioms: [diamond]
  - recipe: sum(special-luzin-set, product(telophase, menger-filter-set-with-dense-countable-set))
    axioms: [ch]
  - recipe: sum(tower-fan, sum(duplicate-cofinite-left-ray-rationals, cofinite-reals-times-plane))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(perfect-set-sequences-limit, sum(compact-leaves, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(special-luzin-set, sum(compact-complement, menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(tower-fan, sum(upper-ray-private, alexandroff-duplicate(sum(binary-prefix, plane))))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(perfect-set-sequences-limit, sum(arens-fort-triangle, opc-rationals)))
    axioms: [diamond]
  - recipe: sum(special-luzin-set, sum(sum(chen-dcpo, plane), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(tower-fan, sum(perfect-set-sequences-limit, sum(compact-leaves, arens-fort-triangle)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(rigid-line-rows, sum(arens-fort-triangle, sum(compact-leaves, plane))))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(ultrafilter-ladder, sum(stationary-limits, sum(plane, opc-rationals))))
    axioms: [diamond]
  - recipe: sum(special-luzin-set, sum(sum(plane, real-scott), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(tower-fan, sum(perfect-set-sequences-limit, sum(arens-fort-triangle, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(opc-arens-fort, alexandroff-duplicate(van-douwen-space)), telophase))
    axioms: [diamond]
  - recipe: sum(special-luzin-set, sum(sum(plane, opc-rationals), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(tower-fan, sum(rigid-line-space, sum(arens-fort-triangle, sum(van-douwen-space, circle))))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(cofinite-right-ray-omega-one-plus-one, continuum-cube), compact-leaves))
    axioms: [diamond]
  - recipe: sum(tower-fan, product(finite-leaf-extension(open-extension(he-dcpo)), cantor-cube-face-limits))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(compact-coded-cylinder-line-extension, sum(rigid-line-space, opc-rationals)))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(cofinite-point-duplicate-countable-branch-space, opc-arens-fort), plane))
    axioms: [diamond]
  - recipe: sum(tower-fan, sum(sum(spec-reals, product(opc-arens-fort, cantor-two-origins)), compact-leaves))
    axioms: [diamond]
  - recipe: sum(special-luzin-set, sum(sum(real-direct-sum, ray-tip), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(tower-fan, sum(two-arcs-sharing-a-ray, sum(rigid-line-rows, sum(torus, arens-fort-triangle))))
    axioms: [diamond]
  - recipe: sum(special-luzin-set, sum(sum(opc-rationals-square, plane), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(sum(weak-hilbert-space, ray-tip), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(sum(cofinite-naturals, telophase), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(sum(real-direct-sum, rooted-fork), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points)), gap-grid)
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points)), chen-dcpo)
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points)), cross-fan)
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points)), telophase)
    axioms: [ch]
  - recipe: sum(tower-fan, sum(rigid-line-space, sum(arens-fort-triangle, sum(compact-leaves, modified-telophase))))
    axioms: [diamond]
  - recipe: sum(special-luzin-set, sum(plane-plus-free-ultrafilter-topology, menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(sum(opc-rationals-square, telophase), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(sum(weak-hilbert-space, rooted-fork), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(tower-fan, product(interval-with-leaves, finite-leaf-extension(sum(fort-plank, refined-rigid-tree))))
    axioms: [diamond]
  - recipe: sum(special-luzin-set, sum(sum(compact-complement, appert-space), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(real-direct-sum, menger-filter-set-with-isolated-points)), rigid-line-rows)
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(opc-rationals, sum(modified-telophase, menger-filter-set-with-isolated-points)))
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, product(telophase, menger-filter-set-with-dense-countable-set)), punctured-rows)
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(sum(compact-complement, opc-arens-fort), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(compact-complement, menger-filter-set-with-isolated-points)), punctured-rows)
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points)), opc-arens-fort)
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(real-direct-sum, menger-filter-set-with-isolated-points)), perfect-set-layers)
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points)), rigid-line-rows)
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(sum(opc-rationals-square, wedge-cylinder), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(sum(chen-dcpo, sum(plane, opc-arens-fort)), menger-filter-set-with-isolated-points))
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points)), perfect-set-layers)
    axioms: [ch]
  - recipe: sum(tower-fan, sum(perfect-set-sequences-limit, sum(rigid-line-rows, sum(compact-leaves, arens-fort-triangle))))
    axioms: [diamond]
  - recipe: sum(sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points)), two-arcs-sharing-a-ray)
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points)), cofinite-reals-times-plane)
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(real-direct-sum, menger-filter-set-with-isolated-points)), sum(telophase, noetherian-mad))
    axioms: [ch]
  - recipe: sum(tower-fan, sum(compact-coded-cylinder-line-extension, sum(rigid-line-space, sum(arens-fort-triangle, opc-rationals))))
    axioms: [diamond]
  - recipe: sum(sum(special-luzin-set, sum(real-direct-sum, menger-filter-set-with-isolated-points)), compact-coded-cylinder-line-extension)
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(weak-hilbert-space, menger-filter-set-with-isolated-points)), compact-coded-cylinder-line-extension)
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(real-direct-sum, menger-filter-set-with-isolated-points)), sum(arens-fort-triangle, rigid-line-rows))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(reals-cocountable-point, sum(opc-rationals, sum(modified-telophase, menger-filter-set-with-isolated-points))))
    axioms: [ch]
  - recipe: sum(sum(special-luzin-set, sum(opc-rationals, sum(modified-telophase, menger-filter-set-with-isolated-points))), sum(arens-fort-triangle, rigid-line-rows))
    axioms: [ch]
---
The Menger and Rothberger properties weaken compactness by choosing finitely many members, or a single
member, from each of a sequence of open covers. This collection studies them for
[T₀ spaces](../properties/t0.md), where compact sets need not be closed and the intersection of
two of them need not be compact. It has twenty-five properties in four groups.

- Three concern separation: [T₁](../properties/t1.md), [KC](../properties/kc-space.md) and
  [Hausdorff](../properties/t2.md).
- Five say how compact sets and retracts sit in the space: [well-filtered](../properties/well-filtered.md),
  [coherent](../properties/coherent.md), [closed retracts](../properties/closed-retracts.md),
  [$k_1$-space](../properties/k1-space.md) and [$k_2$-space](../properties/k2-space.md).
- Seven concern compactness and category: [compact](../properties/compact.md),
  [σ-compact](../properties/sigma-compact.md), [Lindelöf](../properties/lindelof.md),
  [locally compact](../properties/locally-compact.md), [core-compact](../properties/core-compact.md),
  [Baire](../properties/baire.md) and [strongly Choquet](../properties/strongly-choquet.md).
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

The [ladder tree](../spaces/ladder-tree/index.md) is [Hausdorff](../spaces/ladder-tree/t2.md) and
[ω-Rothberger](../spaces/ladder-tree/omega-rothberger.md), and it has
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

- All retracts of the [rationals with an endpoint for converging rows](../spaces/rational-rows/index.md)
  [are closed](../theorems/sequential-unique-sequential-limits-implies-closed-retracts.md), although the space is
  [not Hausdorff](../spaces/rational-rows/t2.md).
- The [duplicate of the Hofmann–Lawson space](../spaces/duplicate-hofmann-lawson-space/index.md) is
  [core-compact](../theorems/alexandroff-duplicate-core-compact.md), but
  [not locally compact](../theorems/alexandroff-duplicate-locally-compact.md).
- A [product of a locally compact space with the rationals](../spaces/cofinite-right-ray-omega-one-plus-one-times-rationals/index.md)
  is a [$k_1$-space](../theorems/product-locally-compact-k1-space.md) that is
  [not a $k_2$-space](../theorems/product-k2-space-reflection.md).

A [locally compact well-filtered space is strongly Choquet](../theorems/well-filtered-locally-compact-implies-strongly-choquet.md).
Compact subsets may also fail to have compact intersections when every retract is closed. In two examples a
compact Hausdorff space is enlarged by new limits of sequences, and all retracts remain closed.

- The [limit of sequences meeting all perfect sets](../spaces/perfect-set-sequences-limit/index.md) is
  [compact](../spaces/perfect-set-sequences-limit/compact.md) and
  [strongly Choquet](../spaces/perfect-set-sequences-limit/strongly-choquet.md). It is
  [not coherent](../spaces/perfect-set-sequences-limit/coherent.md), but all its retracts
  [are closed](../spaces/perfect-set-sequences-limit/closed-retracts.md).
- The [Cantor cube with limits of sequences in faces](../spaces/cantor-cube-face-sequences/index.md) is a
  [$k_2$-space](../spaces/cantor-cube-face-sequences/k2-space.md) with
  [closed retracts](../spaces/cantor-cube-face-sequences/closed-retracts.md). It is
  [not coherent](../spaces/cantor-cube-face-sequences/coherent.md).

## Attaching copies of a space

Two operators attach many copies of a second space $N$ to a space $X$. The copies control the local properties of the
result. The co-countable extension is strongly Choquet
[exactly when $N$ is](../theorems/cocountable-extension-local-properties.md), and so is the
[Bernstein extension](../theorems/bernstein-extension-strongly-choquet.md).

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

Of the 8,278 combinations allowed by the known implications, 3,819 are realised in ZFC by the
examples below, using individual spaces, [products](../operators/product.md),
[disjoint sums](../operators/sum.md) and other constructions. A further 199 are realised under
[diamond](../axioms/diamond.md), and for 42 of these the
[continuum hypothesis](../axioms/ch.md) suffices. The remaining combinations have no example here.
Most of the combinations without an example in ZFC contain one of these short combinations.

- k-Menger and a $k_1$-space, and not σ-compact. Under diamond the
  [ladder fan](../spaces/ladder-fan/index.md) is a Hausdorff example. Diamond is consistent relative to ZFC,
  so if ZFC is consistent, it does not prove that every k-Menger $k_1$-space is σ-compact. No example
  without additional axioms is given here. On the other hand,
  [strategically k-Menger $k_1$-spaces are σ-compact](../theorems/k1-strategic-k-menger-sigma-compact.md),
  and [first-countable k-Menger spaces are hemicompact](../theorems/first-countable-k-menger-implies-hemicompact.md).
- Rothberger and ω-Menger, without groupable ω-subcovers.
- Rothberger with groupable ω-subcovers, and not ω-Rothberger.
- k-Menger and a $k_1$-space, and not k-Rothberger.
- Menger and k-Lindelöf, and not ω-Menger.
- Core-compact and k-Lindelöf, and not a $k_1$-space.
