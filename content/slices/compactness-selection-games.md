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
  - recipe: condensed-generic-luzin-set
    axioms: [ch]
  - recipe: closed-extension(generic-luzin-set)
    axioms: [ch]
  - recipe: private-extension(generic-luzin-set)
    axioms: [ch]
  - recipe: sum(generic-luzin-set, gap-grid)
    axioms: [ch]
  - recipe: sum(generic-luzin-set, jia-dcpo)
    axioms: [ch]
  - recipe: sum(generic-luzin-set, chen-dcpo)
    axioms: [ch]
  - recipe: sum(generic-luzin-set, rationals)
    axioms: [ch]
  - recipe: sum(generic-luzin-set, opc-rationals)
    axioms: [ch]
  - recipe: sum(generic-luzin-set, punctured-rows)
    axioms: [ch]
  - recipe: sum(generic-luzin-set, cofinite-naturals)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, cross-fan)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, branch-fan)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, branch-tip)
    axioms: [ch]
  - recipe: sum(opc-rationals-square, generic-luzin-set)
    axioms: [ch]
  - recipe: product(generic-luzin-set, cofinite-naturals)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, rooted-fork)
    axioms: [ch]
  - recipe: sum(countable-ladder-tree, generic-luzin-set)
    axioms: [ch]
  - recipe: sum(double-rational-wedge, generic-luzin-set)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, appert-space)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, split-spokes)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, opc-arens-fort)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, ray-tip)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, rigid-line-rows)
    axioms: [ch]
  - recipe: sum(free-ultrafilter-topology, generic-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, gap-grid)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, jia-dcpo)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, chen-dcpo)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, cocountable-reals)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, ultrafilter-faces)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, branch-tip)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, cofinite-omega-one)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, rooted-fork)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, arens-fort-triangle)
    axioms: [ch]
  - recipe: sum(condensed-generic-luzin-set, fibred-limit-copies)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, split-spokes)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, opc-arens-fort)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, punctured-rows)
    axioms: [ch]
  - recipe: product(condensed-generic-luzin-set, cofinite-omega-one)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, cocountable-reals)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, cofinite-naturals)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, cross-fan)
    axioms: [ch]
  - recipe: cocountable-extension(gap-grid, condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, cofinite-omega-one)
    axioms: [ch]
  - recipe: cocountable-extension(jia-dcpo, condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, branch-fan)
    axioms: [ch]
  - recipe: cocountable-extension(chen-dcpo, condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(condensed-special-luzin-set, condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(perfect-set-sequences-limit, condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, opc-rationals-square)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, split-spokes)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, opc-rationals)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, rigid-line-rows)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, cofinite-omega-one)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, arens-fort-triangle)
    axioms: [ch]
  - recipe: sum(cofinite-right-ray-omega-one-plus-one, condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: product(cofinite-right-ray-omega-one-plus-one, condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, perfect-set-sequences-limit)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, alexandroff-duplicate-cofinite-naturals)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, compact-coded-cylinder-line-extension)
    axioms: [ch]
  - recipe: sum(sum(gap-grid, branch-fan), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(chen-dcpo, branch-fan), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(closed-extension(generic-luzin-set), branch-fan)
    axioms: [ch]
  - recipe: sum(closed-extension(generic-luzin-set), branch-tip)
    axioms: [ch]
  - recipe: sum(closed-extension(generic-luzin-set), rooted-fork)
    axioms: [ch]
  - recipe: sum(private-extension(generic-luzin-set), branch-fan)
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, gap-grid), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, opc-rationals), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, chen-dcpo), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, branch-fan), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(closed-extension(generic-luzin-set), opc-arens-fort)
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, rooted-fork), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(private-extension(generic-luzin-set), opc-arens-fort)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals, modified-fort), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, cofinite-naturals), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, cross-fan), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(rigid-line-space, opc-rationals), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(closed-extension(chen-dcpo), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, branch-tip), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals-square, branch-fan), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rooted-fork), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(double-rational-wedge, branch-fan), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(noetherian-mad, cofinite-naturals), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), generic-luzin-set)
    axioms: [ch]
  - recipe: product(sum(cofinite-naturals, appert-space), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, modified-fort), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals-square, modified-fort), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, cofinite-reals), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, branch-fan), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: product(sum(noetherian-mad, cofinite-naturals), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(free-ultrafilter-topology, branch-fan), generic-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(gap-grid, branch-fan))
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(branch-fan, either-or))
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(chen-dcpo, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rigid-tree-layer-plus-point), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(cocountable-reals, branch-fan), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(ultrafilter-faces, branch-fan), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(chen-dcpo, closed-extension(generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(branch-fan, branch-tip))
    axioms: [ch]
  - recipe: sum(closed-extension(generic-luzin-set), closed-extension(chen-dcpo))
    axioms: [ch]
  - recipe: sum(closed-extension(generic-luzin-set), condensed-special-luzin-set)
    axioms: [ch]
  - recipe: sum(closed-extension(generic-luzin-set), sum(branch-fan, branch-tip))
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(branch-fan, rooted-fork))
    axioms: [ch]
  - recipe: sum(closed-extension(generic-luzin-set), sum(branch-fan, rooted-fork))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, opc-rationals), generic-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(branch-fan, modified-fort))
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(branch-fan, cofinite-reals))
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(opc-arens-fort, branch-fan))
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(punctured-rows, branch-fan))
    axioms: [ch]
  - recipe: sum(closed-extension(generic-luzin-set), sum(opc-arens-fort, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, two-limit-sequence), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(private-extension(generic-luzin-set), sum(opc-arens-fort, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, dispersion-tail-nat), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, open-long-ray-upper), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(two-limit-sequence, free-ultrafilter-topology), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(branch-fan, cofinite-naturals))
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(cocountable-reals, branch-fan))
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(modified-fort, cofinite-reals))
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, sum(branch-fan, cross-fan))
    axioms: [ch]
  - recipe: cocountable-extension(sum(gap-grid, branch-fan), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-tree-layer-plus-point), generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(cofinite-reals, opc-arens-fort), closed-extension(generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(chen-dcpo, branch-fan), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, sum(branch-fan, rooted-fork))
    axioms: [ch]
  - recipe: cocountable-extension(generic-luzin-set, sum(opc-rationals-square, branch-fan))
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, sum(branch-fan, modified-fort))
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, sum(branch-fan, opc-rationals))
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, sum(branch-fan, cofinite-reals))
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, sum(opc-arens-fort, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, two-limit-sequence), closed-extension(generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum(chen-dcpo, branch-fan), closed-extension(generic-luzin-set))
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, sum(rigid-line-space, opc-rationals))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, arens-fort-triangle), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(telophase, menger-filter-set-with-isolated-points), condensed-special-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(cofinite-right-ray-omega-one-plus-one, rooted-fork), condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: private-cocountable-extension(generic-luzin-set, sum(perfect-set-sequences-limit, opc-rationals))
    axioms: [ch]
  - recipe: sum(sum(cofinite-right-ray-omega-one-plus-one, rooted-fork), closed-extension(generic-luzin-set))
    axioms: [ch]
  - recipe: alexandroff-duplicate(sum(real-direct-sum, trace-fan))
    axioms: [ch]
  - recipe: alexandroff-duplicate(sum(weak-hilbert-space, trace-fan))
    axioms: [ch]
  - recipe: alexandroff-duplicate(sum(rigid-tree-layer-plus-point, trace-fan))
    axioms: [ch]
  - recipe: closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: closed-extension(sum(sum(chen-dcpo, branch-fan), generic-luzin-set))
    axioms: [ch]
  - recipe: private-extension(sum(sum(chen-dcpo, branch-fan), generic-luzin-set))
    axioms: [ch]
  - recipe: alexandroff-duplicate(sum(sum(branch-fan, cofinite-naturals), generic-luzin-set))
    axioms: [ch]
  - recipe: closed-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set))
    axioms: [ch]
  - recipe: private-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set))
    axioms: [ch]
  - recipe: closed-extension(sum(sum(telophase, menger-filter-set-with-isolated-points), condensed-special-luzin-set))
    axioms: [ch]
  - recipe: private-extension(sum(sum(telophase, menger-filter-set-with-isolated-points), condensed-special-luzin-set))
    axioms: [ch]
  - recipe: sum(branch-fan, sum(generic-luzin-set, jia-dcpo))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(generic-luzin-set, gap-grid))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(generic-luzin-set, jia-dcpo))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(generic-luzin-set, chen-dcpo))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(generic-luzin-set, rationals))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(generic-luzin-set, opc-rationals))
    axioms: [ch]
  - recipe: sum(branch-fan, product(generic-luzin-set, cofinite-naturals))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(generic-luzin-set, cofinite-naturals))
    axioms: [ch]
  - recipe: sum(branch-fan, sum(condensed-generic-luzin-set, rigid-line-rows))
    axioms: [ch]
  - recipe: cocountable-extension(branch-fan, sum(generic-luzin-set, jia-dcpo))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(opc-rationals-square, generic-luzin-set))
    axioms: [ch]
  - recipe: sum(special-luzin-set, product(generic-luzin-set, cofinite-naturals))
    axioms: [ch]
  - recipe: sum(arens-fort-triangle, sum(condensed-generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, modified-fort), sum(generic-luzin-set, rationals))
    axioms: [ch]
  - recipe: sum(sum(gap-grid, branch-fan), sum(generic-luzin-set, punctured-rows))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, branch-fan), sum(generic-luzin-set, jia-dcpo))
    axioms: [ch]
  - recipe: sum(sum(chen-dcpo, branch-fan), sum(generic-luzin-set, punctured-rows))
    axioms: [ch]
  - recipe: sum(special-luzin-set, sum(free-ultrafilter-topology, generic-luzin-set))
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(generic-luzin-set, rationals))
    axioms: [ch]
  - recipe: sum(cross-fan, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(branch-fan, sum(perfect-set-sequences-limit, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(branch-tip, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(condensed-special-luzin-set, sum(condensed-generic-luzin-set, rooted-fork))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, branch-fan), sum(generic-luzin-set, cofinite-naturals))
    axioms: [ch]
  - recipe: cocountable-extension(branch-fan, product(generic-luzin-set, cofinite-naturals))
    axioms: [ch]
  - recipe: sum(appert-space, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(coded-cylinder-line-extension, sum(condensed-generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(condensed-special-luzin-set, sum(condensed-generic-luzin-set, split-spokes))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(generic-luzin-set, rationals))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, modified-fort), sum(opc-rationals-square, generic-luzin-set))
    axioms: [ch]
  - recipe: sum(branch-fan, private-cocountable-extension(generic-luzin-set, rigid-line-rows))
    axioms: [ch]
  - recipe: sum(condensed-special-luzin-set, sum(condensed-generic-luzin-set, opc-arens-fort))
    axioms: [ch]
  - recipe: sum(punctured-rows, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, branch-tip), sum(condensed-generic-luzin-set, opc-arens-fort))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, modified-fort), sum(countable-ladder-tree, generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), sum(condensed-generic-luzin-set, rigid-line-rows))
    axioms: [ch]
  - recipe: sum(rigid-line-rows, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rooted-fork), sum(condensed-generic-luzin-set, opc-arens-fort))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, branch-fan), product(generic-luzin-set, cofinite-naturals))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, branch-fan), sum(condensed-generic-luzin-set, split-spokes))
    axioms: [ch]
  - recipe: sum(cocountable-reals, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(condensed-special-luzin-set, sum(condensed-generic-luzin-set, ultrafilter-faces))
    axioms: [ch]
  - recipe: sum(arens-fort-triangle, private-cocountable-extension(generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(cofinite-omega-one, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(perfect-set-layers, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rationals), sum(condensed-generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, cofinite-reals), sum(condensed-generic-luzin-set, opc-arens-fort))
    axioms: [ch]
  - recipe: bernstein-extension(sum(condensed-generic-luzin-set, cofinite-omega-one), split-spokes)
    axioms: [ch]
  - recipe: sum(arens-fort-triangle, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(fibred-limit-copies, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: private-cocountable-extension(product(generic-luzin-set, cofinite-naturals), branch-fan)
    axioms: [ch]
  - recipe: sum(interval-with-leaves, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(countable-ladder-tree, generic-luzin-set))
    axioms: [ch]
  - recipe: sum(countable-ladder-tree, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(double-rational-wedge, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: product(cofinite-omega-one, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(two-arcs-sharing-a-ray, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: product(cofinite-right-ray-omega-one-plus-one, sum(condensed-generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(open-extension(misra-e0), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(condensed-generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, cofinite-reals), cocountable-extension(generic-luzin-set, split-spokes))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), ray-tip)
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, arens-fort-triangle), sum(generic-luzin-set, rationals))
    axioms: [ch]
  - recipe: cocountable-extension(gap-grid, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(jia-dcpo, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), gap-grid)
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), jia-dcpo)
    axioms: [ch]
  - recipe: sum(branch-fan, private-cocountable-extension(generic-luzin-set, perfect-set-sequences-limit))
    axioms: [ch]
  - recipe: sum(cofinite-reals-times-plane, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), sum(perfect-set-sequences-limit, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(compact-leaves, plane), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(plane, cofinite-reals), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(plane, opc-arens-fort), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(chen-dcpo, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), chen-dcpo)
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), telophase)
    axioms: [ch]
  - recipe: sum(closed-extension(chen-dcpo), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(perfect-set-sequences-limit, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(torus, rigid-line-rows), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), branch-tip)
    axioms: [ch]
  - recipe: sum(coded-cylinder-line-extension, private-cocountable-extension(generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(appert-space, cross-fan), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(telophase, appert-space), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), rooted-fork)
    axioms: [ch]
  - recipe: sum(arens-fort-triangle, sum(compact-coded-cylinder-line-extension, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, gap-grid), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(ultrafilter-faces, torus), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), split-spokes)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), private-cocountable-extension(generic-luzin-set, rigid-line-rows))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, telophase), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, chen-dcpo), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), opc-arens-fort)
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), punctured-rows)
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), wedge-cylinder)
    axioms: [ch]
  - recipe: sum(sum(appert-space, modified-fort), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(appert-space, opc-rationals), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(plane, closed-ray-omega-one), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, rooted-fork), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(appert-space, cofinite-reals), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(opc-rationals, modified-fort), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(ultrafilter-faces, telophase), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rationals), private-cocountable-extension(generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), cocountable-reals)
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), cofinite-naturals)
    axioms: [ch]
  - recipe: sum(sum(cofinite-reals, opc-arens-fort), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, wedge-cylinder), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(rigid-line-rows, cofinal-flips), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), cofinite-omega-one)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), sum(compact-coded-cylinder-line-extension, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, arens-fort-triangle), sum(condensed-generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(rigid-line-space, opc-rationals), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: product(sum(appert-space, cofinite-reals), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), opc-rationals-square)
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, appert-space), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rooted-fork), sum(cofinite-right-ray-omega-one-plus-one, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(noetherian-mad, cofinite-naturals), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(chen-dcpo, plane), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, two-limit-sequence), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(plane, real-scott), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: product(sum(cofinite-naturals, appert-space), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, dispersion-tail-nat), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, open-long-ray-upper), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(opc-rationals-square, modified-fort), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(product(condensed-generic-luzin-set, cofinite-omega-one), sum(opc-arens-fort, cross-fan))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), sum(rooted-fork, plane))
    axioms: [ch]
  - recipe: product(cofinite-right-ray-omega-one-plus-one, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: product(sum(noetherian-mad, cofinite-naturals), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), private-cocountable-extension(generic-luzin-set, perfect-set-sequences-limit))
    axioms: [ch]
  - recipe: sum(sum(two-arcs-sharing-a-ray, cofinal-flips), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), cofinite-reals-times-plane)
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), sum(plane, cofinite-reals))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), sum(plane, opc-arens-fort))
    axioms: [ch]
  - recipe: private-cocountable-extension(compact-complement, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), perfect-set-layers)
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), closed-extension(chen-dcpo))
    axioms: [ch]
  - recipe: sum(product(interval-with-leaves, opc-arens-fort), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(opc-sequential-fan, interval-with-leaves), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, opc-rationals), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(cantor-cube-face-sequences, wide-set-layers), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(product(circle-two-origins, closed-ray-omega-one), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum(compact-coded-cylinder-line-extension, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(cofinite-right-ray-omega-one-plus-one, plane), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), sum(plane, closed-ray-omega-one))
    axioms: [ch]
  - recipe: sum(sum(two-limit-sequence, free-ultrafilter-topology), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), sum(modified-fort, cofinite-reals))
    axioms: [ch]
  - recipe: private-cocountable-extension(cofinite-reals-times-plane, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), private-cocountable-extension(generic-luzin-set, compact-coded-cylinder-line-extension))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), perfect-set-sequences-limit)
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), sum(torus, rigid-line-rows))
    axioms: [ch]
  - recipe: product(sum(cofinite-right-ray-omega-one-plus-one, plane), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-tree-layer-plus-point), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, arens-fort-triangle), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(cofinite-right-ray-omega-one-plus-one, rooted-fork), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(compact-coded-cylinder-line-extension, cofinal-flips), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(wedge-cylinder, cofinite-right-ray-omega-one-plus-one), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), sum(rigid-line-space, opc-rationals))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(cocountable-reals, real-direct-sum), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), product(circle-two-origins, closed-ray-omega-one))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), sum(perfect-set-sequences-limit, opc-rationals))
    axioms: [ch]
  - recipe: sum(branch-tip, sum(closed-extension(generic-luzin-set), sum(opc-arens-fort, branch-fan)))
    axioms: [ch]
  - recipe: sum(opc-arens-fort, sum(closed-extension(generic-luzin-set), sum(branch-fan, rooted-fork)))
    axioms: [ch]
  - recipe: sum(branch-tip, closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(rooted-fork, closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(sum(branch-fan, rationals), generic-luzin-set))
    axioms: [ch]
  - recipe: sum(opc-arens-fort, closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(perfect-set-layers, closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, telophase), sum(closed-extension(generic-luzin-set), condensed-special-luzin-set))
    axioms: [ch]
  - recipe: sum(closed-extension(chen-dcpo), sum(closed-extension(generic-luzin-set), sum(opc-arens-fort, branch-fan)))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, arens-fort-triangle), sum(sum(branch-fan, rationals), generic-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), plane)
    axioms: [ch]
  - recipe: sum(cofinite-reals-times-plane, closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(sum(plane, cofinite-reals), closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(closed-extension(chen-dcpo), closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, telophase), closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), appert-space)
    axioms: [ch]
  - recipe: sum(sum(cofinite-reals, opc-arens-fort), closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(sum(rigid-line-rows, sum(torus, arens-fort-triangle)), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(two-arcs-sharing-a-ray, sum(torus, rigid-line-rows)), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), perfect-set-layers)
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, two-limit-sequence), closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: cocountable-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), cocountable-reals)
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, sum(arens-fort-triangle, rigid-line-rows)), sum(condensed-generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(sum(plane, opc-arens-fort), closed-extension(chen-dcpo)), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(sum(plane, opc-arens-fort), branch-tip), closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, sum(compact-coded-cylinder-line-extension, rationals)), sum(condensed-generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(rigid-line-space, sum(arens-fort-triangle, opc-rationals)), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(rigid-line-rows, sum(two-arcs-sharing-a-ray, cofinal-flips)), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), cantor-cube-face-sequences)
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(plane, cofinite-reals))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(plane, opc-arens-fort))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(plane, rigid-line-space))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), coded-cylinder-line-extension)
    axioms: [ch]
  - recipe: sum(sum(telophase, cofinite-right-ray-omega-one-plus-one), closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(sum(cofinite-right-ray-omega-one-plus-one, rooted-fork), closed-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set)))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, sum(arens-fort-triangle, opc-rationals)), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(rigid-line-rows, cofinal-flips))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, sum(arens-fort-triangle, rigid-line-rows)), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(arens-fort-triangle, appert-space))
    axioms: [ch]
  - recipe: sum(sum(compact-coded-cylinder-line-extension, sum(rigid-line-space, opc-rationals)), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(two-arcs-sharing-a-ray, cofinal-flips))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(sum(plane, opc-arens-fort), cofinite-reals))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(cantor-cube-face-sequences, wide-set-layers))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(compact-coded-cylinder-line-extension, cofinal-flips))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(arens-fort-triangle, sum(rigid-line-rows, metric-fan)))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, sum(arens-fort-triangle, rigid-line-rows)), sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(condensed-special-luzin-set, condensed-generic-luzin-set), sum(compact-coded-cylinder-line-extension, sum(rigid-line-space, opc-rationals)))
    axioms: [ch]
  - recipe: bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), sum(arens-fort-triangle, sum(compact-coded-cylinder-line-extension, k-topology)))
    axioms: [ch]
  - recipe: sum(sum(compact-coded-cylinder-line-extension, sum(rigid-line-space, sum(arens-fort-triangle, opc-rationals))), sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: condensed-refined-luzin
    axioms: [ch]
  - recipe: closed-extension(refined-generic-luzin)
    axioms: [ch]
  - recipe: private-extension(condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, plane)
    axioms: [ch]
  - recipe: sum(refined-generic-luzin, gap-grid)
    axioms: [ch]
  - recipe: sum(refined-generic-luzin, jia-dcpo)
    axioms: [ch]
  - recipe: sum(refined-generic-luzin, chen-dcpo)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, cross-fan)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, telophase)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, branch-tip)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, rooted-fork)
    axioms: [ch]
  - recipe: sum(refined-generic-luzin, opc-rationals)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, split-spokes)
    axioms: [ch]
  - recipe: sum(refined-generic-luzin, punctured-rows)
    axioms: [ch]
  - recipe: sum(refined-generic-luzin, real-direct-sum)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, opc-arens-fort)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, wedge-cylinder)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, rigid-line-rows)
    axioms: [ch]
  - recipe: sum(refined-generic-luzin, cofinite-naturals)
    axioms: [ch]
  - recipe: sum(refined-generic-luzin, compact-complement)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, cocountable-reals)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, cofinite-omega-one)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, perfect-set-layers)
    axioms: [ch]
  - recipe: sum(refined-generic-luzin, opc-rationals-square)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, arens-fort-triangle)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, fibred-limit-copies)
    axioms: [ch]
  - recipe: sum(refined-generic-luzin, countable-ladder-tree)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, interval-with-leaves)
    axioms: [ch]
  - recipe: sum(condensed-refined-luzin, two-arcs-sharing-a-ray)
    axioms: [ch]
  - recipe: sum(free-ultrafilter-topology, refined-generic-luzin)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, telophase)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, branch-tip)
    axioms: [ch]
  - recipe: sum(cofinite-reals-times-plane, condensed-refined-luzin)
    axioms: [ch]
  - recipe: cocountable-extension(chen-dcpo, condensed-refined-luzin)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, rooted-fork)
    axioms: [ch]
  - recipe: sum(perfect-set-sequences-limit, condensed-refined-luzin)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, split-spokes)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, opc-arens-fort)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, wedge-cylinder)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, cocountable-reals)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, cofinite-omega-one)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, fibred-limit-copies)
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(alexandroff-duplicate-cofinite-naturals, condensed-refined-luzin)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, cofinite-reals-times-plane)
    axioms: [ch]
  - recipe: private-cocountable-extension(compact-complement, condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(sum(plane, real-scott), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(plane, opc-rationals), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(rooted-fork, plane), condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(closed-extension(refined-generic-luzin), telophase)
    axioms: [ch]
  - recipe: sum(sum(compact-leaves, plane), condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(sum(plane, opc-arens-fort), condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(sum(real-direct-sum, ray-tip), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(telophase, opc-rationals), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(torus, rigid-line-rows), condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals-square, plane), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals, modified-fort), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(real-direct-sum, rooted-fork), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(plane, closed-ray-omega-one), condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(sum(rigid-line-space, opc-rationals), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(closed-extension(refined-generic-luzin), fibred-limit-copies)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals, modified-telophase), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(closed-extension(fibred-limit-copies), condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(cocountable-reals, real-direct-sum), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(real-direct-sum, perfect-set-layers), refined-generic-luzin)
    axioms: [ch]
  - recipe: cocountable-extension(sum(chen-dcpo, plane), condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(sum(cofinite-naturals, two-limit-lattice), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(rigid-line-rows, fibred-limit-copies), condensed-refined-luzin)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, sum(plane, cofinite-reals))
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, sum(plane, opc-arens-fort))
    axioms: [ch]
  - recipe: sum(closed-extension(refined-generic-luzin), cofinite-reals-times-plane)
    axioms: [ch]
  - recipe: sum(closed-extension(refined-generic-luzin), sum(plane, cofinite-reals))
    axioms: [ch]
  - recipe: cocountable-extension(chen-dcpo, closed-extension(refined-generic-luzin))
    axioms: [ch]
  - recipe: sum(product(fibred-limit-copies, modified-fort), condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(product(interval-with-leaves, real-direct-sum), refined-generic-luzin)
    axioms: [ch]
  - recipe: sum(sum(opc-sequential-fan, interval-with-leaves), condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, opc-rationals), refined-generic-luzin)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, sum(modified-fort, cofinite-reals))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-layers, countable-closure-interval), condensed-refined-luzin)
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, sum(rigid-line-rows, fibred-limit-copies))
    axioms: [ch]
  - recipe: sum(sum(rigid-line-rows, fibred-limit-copies), closed-extension(refined-generic-luzin))
    axioms: [ch]
  - recipe: cocountable-extension(refined-generic-luzin, product(fibred-limit-copies, modified-fort))
    axioms: [ch]
  - recipe: sum(product(fibred-limit-copies, modified-fort), closed-extension(refined-generic-luzin))
    axioms: [ch]
  - recipe: sum(private-extension(condensed-refined-luzin), sum(rigid-line-rows, fibred-limit-copies))
    axioms: [ch]
  - recipe: sum(product(fibred-limit-copies, modified-fort), private-extension(condensed-refined-luzin))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(cocountable-reals, real-direct-sum), condensed-refined-luzin)
    axioms: [ch]
  - recipe: private-extension(sum(sum(rigid-line-rows, fibred-limit-copies), condensed-refined-luzin))
    axioms: [ch]
  - recipe: alexandroff-duplicate(sum(sum(rigid-line-rows, fibred-limit-copies), condensed-refined-luzin))
    axioms: [ch]
  - recipe: sum(fibred-limit-copies, sum(refined-generic-luzin, gap-grid))
    axioms: [ch]
  - recipe: sum(fibred-limit-copies, sum(refined-generic-luzin, jia-dcpo))
    axioms: [ch]
  - recipe: sum(fibred-limit-copies, sum(refined-generic-luzin, chen-dcpo))
    axioms: [ch]
  - recipe: sum(rigid-line-rows, sum(refined-generic-luzin, real-direct-sum))
    axioms: [ch]
  - recipe: sum(branch-mad, sum(condensed-refined-luzin, fibred-limit-copies))
    axioms: [ch]
  - recipe: sum(fibred-limit-copies, sum(refined-generic-luzin, opc-rationals))
    axioms: [ch]
  - recipe: sum(stationary-limits, sum(refined-generic-luzin, real-direct-sum))
    axioms: [ch]
  - recipe: sum(fibred-limit-copies, sum(refined-generic-luzin, punctured-rows))
    axioms: [ch]
  - recipe: sum(interval-with-leaves, sum(refined-generic-luzin, opc-rationals))
    axioms: [ch]
  - recipe: sum(modified-telophase, sum(condensed-refined-luzin, rigid-line-rows))
    axioms: [ch]
  - recipe: sum(interval-with-leaves, sum(condensed-refined-luzin, rigid-line-rows))
    axioms: [ch]
  - recipe: sum(modified-telophase, sum(condensed-refined-luzin, interval-with-leaves))
    axioms: [ch]
  - recipe: sum(plane, cocountable-extension(refined-generic-luzin, cocountable-reals))
    axioms: [ch]
  - recipe: cocountable-extension(sum(refined-generic-luzin, chen-dcpo), fibred-limit-copies)
    axioms: [ch]
  - recipe: sum(cofinite-left-ray-rationals, sum(condensed-refined-luzin, fibred-limit-copies))
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(refined-generic-luzin, opc-rationals))
    axioms: [ch]
  - recipe: sum(sum(opc-rationals, modified-fort), sum(condensed-refined-luzin, fibred-limit-copies))
    axioms: [ch]
  - recipe: sum(sum(rigid-line-space, opc-rationals), sum(condensed-refined-luzin, interval-with-leaves))
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(condensed-refined-luzin, interval-with-leaves))
    axioms: [ch]
  - recipe: sum(sum(opc-rationals, modified-telophase), sum(condensed-refined-luzin, interval-with-leaves))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum(condensed-refined-luzin, interval-with-leaves))
    axioms: [ch]
  - recipe: sum(sum(modified-fort, cofinite-reals), cocountable-extension(refined-generic-luzin, fibred-limit-copies))
    axioms: [ch]
  - recipe: sum(product(interval-with-leaves, real-direct-sum), sum(compact-coded-cylinder-line-extension, condensed-refined-luzin))
    axioms: [ch]
  - recipe: sum-luzin-set
    axioms: [ch]
  - recipe: closed-extension(sum-luzin-set)
    axioms: [ch]
  - recipe: private-extension(sum-luzin-set)
    axioms: [ch]
  - recipe: closed-extension(sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, gap-grid)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, jia-dcpo)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, chen-dcpo)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, cross-fan)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, rationals)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, branch-fan)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, branch-tip)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, rooted-fork)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, appert-space)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, split-spokes)
    axioms: [ch]
  - recipe: sum(sum-luzin-deletion, gap-grid)
    axioms: [ch]
  - recipe: sum(sum-luzin-deletion, jia-dcpo)
    axioms: [ch]
  - recipe: sum(sum-luzin-set, opc-rationals)
    axioms: [ch]
  - recipe: sum(opc-arens-fort, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(punctured-rows, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum-luzin-deletion, chen-dcpo)
    axioms: [ch]
  - recipe: sum(rigid-line-rows, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(cocountable-reals, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(cofinite-naturals, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(ultrafilter-faces, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(cofinite-omega-one, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum-luzin-deletion, opc-rationals)
    axioms: [ch]
  - recipe: sum(arens-fort-triangle, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(fibred-limit-copies, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum-luzin-deletion, compact-leaves)
    axioms: [ch]
  - recipe: sum(sum-luzin-deletion, punctured-rows)
    axioms: [ch]
  - recipe: sum(opc-rationals-square, sum-luzin-set)
    axioms: [ch]
  - recipe: product(cofinite-naturals, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(countable-ladder-tree, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(double-rational-wedge, sum-luzin-set)
    axioms: [ch]
  - recipe: product(cofinite-omega-one, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum-luzin-deletion, cofinite-naturals)
    axioms: [ch]
  - recipe: bernstein-extension(cross-fan, sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, ray-tip)
    axioms: [ch]
  - recipe: sum(free-ultrafilter-topology, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(opc-rationals-square, sum-luzin-deletion)
    axioms: [ch]
  - recipe: cocountable-extension(gap-grid, sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(jia-dcpo, sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, gap-grid)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, jia-dcpo)
    axioms: [ch]
  - recipe: sum(countable-ladder-tree, sum-luzin-deletion)
    axioms: [ch]
  - recipe: cocountable-extension(chen-dcpo, sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, chen-dcpo)
    axioms: [ch]
  - recipe: sum(perfect-set-sequences-limit, sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, branch-tip)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, rooted-fork)
    axioms: [ch]
  - recipe: sum(lower-branch-mad-private, sum-luzin-deletion)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, split-spokes)
    axioms: [ch]
  - recipe: sum(free-ultrafilter-topology, sum-luzin-deletion)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, opc-arens-fort)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, punctured-rows)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-deletion, branch-tip)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-deletion, rooted-fork)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-deletion, split-spokes)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, cocountable-reals)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, cofinite-naturals)
    axioms: [ch]
  - recipe: private-cocountable-extension(sum-luzin-set, cross-fan)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, cofinite-omega-one)
    axioms: [ch]
  - recipe: private-cocountable-extension(branch-fan, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(duplicate-countable-ladder-tree, sum-luzin-deletion)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-deletion, opc-arens-fort)
    axioms: [ch]
  - recipe: sum(cofinite-right-ray-omega-one-plus-one, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, opc-rationals-square)
    axioms: [ch]
  - recipe: private-cocountable-extension(split-spokes, sum-luzin-set)
    axioms: [ch]
  - recipe: private-cocountable-extension(jia-dcpo, sum-luzin-deletion)
    axioms: [ch]
  - recipe: private-cocountable-extension(sum-luzin-set, opc-rationals)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-deletion, cocountable-reals)
    axioms: [ch]
  - recipe: private-cocountable-extension(chen-dcpo, sum-luzin-deletion)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-deletion, cofinite-omega-one)
    axioms: [ch]
  - recipe: private-cocountable-extension(sum-luzin-set, rigid-line-rows)
    axioms: [ch]
  - recipe: product(cofinite-right-ray-omega-one-plus-one, sum-luzin-set)
    axioms: [ch]
  - recipe: private-cocountable-extension(cofinite-naturals, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(alexandroff-duplicate-cofinite-naturals, sum-luzin-deletion)
    axioms: [ch]
  - recipe: private-cocountable-extension(arens-fort-triangle, sum-luzin-set)
    axioms: [ch]
  - recipe: private-cocountable-extension(punctured-rows, sum-luzin-deletion)
    axioms: [ch]
  - recipe: private-cocountable-extension(cofinite-naturals, sum-luzin-deletion)
    axioms: [ch]
  - recipe: private-cocountable-extension(opc-rationals-square, sum-luzin-deletion)
    axioms: [ch]
  - recipe: private-cocountable-extension(sum-luzin-set, perfect-set-sequences-limit)
    axioms: [ch]
  - recipe: private-cocountable-extension(free-ultrafilter-topology, sum-luzin-deletion)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, alexandroff-duplicate-cofinite-naturals)
    axioms: [ch]
  - recipe: private-cocountable-extension(sum-luzin-set, compact-coded-cylinder-line-extension)
    axioms: [ch]
  - recipe: sum(open-extension(misra-e0), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(gap-grid, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, either-or), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(chen-dcpo, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(closed-extension(chen-dcpo), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, branch-tip), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(closed-extension(sum-luzin-set), branch-fan)
    axioms: [ch]
  - recipe: sum(closed-extension(sum-luzin-set), branch-tip)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rooted-fork), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(closed-extension(sum-luzin-set), rooted-fork)
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, gap-grid), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, modified-fort), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, opc-rationals), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(gap-grid, branch-fan), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, chen-dcpo), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, cofinite-reals), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(chen-dcpo, branch-fan), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(closed-extension(sum-luzin-set), opc-arens-fort)
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, rooted-fork), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(closed-extension(sum-luzin-deletion), branch-fan)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals, modified-fort), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, cofinite-naturals), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(cocountable-reals, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(ultrafilter-faces, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, opc-rationals), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, compact-leaves), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(punctured-rows, branch-fan), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(rigid-line-space, opc-rationals), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals-square, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(double-rational-wedge, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(noetherian-mad, cofinite-naturals), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals, modified-fort), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, cofinite-naturals), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(modified-fort, compact-leaves), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, two-limit-sequence), sum-luzin-set)
    axioms: [ch]
  - recipe: product(sum(cofinite-naturals, appert-space), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, dispersion-tail-nat), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, open-long-ray-upper), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals-square, modified-fort), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(compact-leaves, rigid-line-rows), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(rigid-line-space, opc-rationals), sum-luzin-deletion)
    axioms: [ch]
  - recipe: product(sum(noetherian-mad, cofinite-naturals), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(free-ultrafilter-topology, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-rationals-square, branch-fan), sum-luzin-deletion)
    axioms: [ch]
  - recipe: cocountable-extension(sum(gap-grid, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum(chen-dcpo, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum-luzin-deletion)
    axioms: [ch]
  - recipe: cocountable-extension(chen-dcpo, closed-extension(sum-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, sum(branch-fan, branch-tip))
    axioms: [ch]
  - recipe: sum(closed-extension(sum-luzin-set), closed-extension(chen-dcpo))
    axioms: [ch]
  - recipe: sum(closed-extension(sum-luzin-set), sum(branch-fan, branch-tip))
    axioms: [ch]
  - recipe: sum(sum(compact-leaves, arens-fort-triangle), sum-luzin-deletion)
    axioms: [ch]
  - recipe: cocountable-extension(sum(branch-fan, rooted-fork), sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, sum(branch-fan, rooted-fork))
    axioms: [ch]
  - recipe: sum(closed-extension(sum-luzin-set), sum(branch-fan, rooted-fork))
    axioms: [ch]
  - recipe: sum(sum(cofinite-naturals, two-limit-lattice), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, opc-rationals), sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, sum(branch-fan, modified-fort))
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, sum(branch-fan, cofinite-reals))
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, sum(opc-arens-fort, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, branch-fan), closed-extension(sum-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(chen-dcpo, closed-extension(sum-luzin-deletion))
    axioms: [ch]
  - recipe: sum(private-extension(sum-luzin-set), sum(opc-arens-fort, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(two-limit-sequence, free-ultrafilter-topology), sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, sum(cocountable-reals, branch-fan))
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-set, sum(modified-fort, cofinite-reals))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, opc-rationals), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-tree-layer-plus-point), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(cofinite-reals, opc-arens-fort), closed-extension(sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(compact-leaves, perfect-set-sequences-limit), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, arens-fort-triangle), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(cofinite-right-ray-omega-one-plus-one, rooted-fork), sum-luzin-set)
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(branch-fan, modified-fort), sum-luzin-set)
    axioms: [ch]
  - recipe: cocountable-extension(sum-luzin-deletion, sum(modified-fort, cofinite-reals))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(branch-fan, cofinite-reals), sum-luzin-set)
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(opc-arens-fort, branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, two-limit-sequence), closed-extension(sum-luzin-set))
    axioms: [ch]
  - recipe: cocountable-extension(sum(chen-dcpo, branch-fan), closed-extension(sum-luzin-set))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum-luzin-set, sum(rigid-line-space, opc-rationals))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum-luzin-set, sum(perfect-set-sequences-limit, opc-rationals))
    axioms: [ch]
  - recipe: sum(sum(cofinite-right-ray-omega-one-plus-one, rooted-fork), closed-extension(sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(open-extension(jia-dcpo), branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(closed-extension(chen-dcpo), branch-fan), sum-luzin-set)
    axioms: [ch]
  - recipe: sum(sum(open-extension(jia-dcpo), branch-fan), sum-luzin-deletion)
    axioms: [ch]
  - recipe: sum(sum(closed-extension(chen-dcpo), branch-fan), closed-extension(sum-luzin-set))
    axioms: [ch]
  - recipe: alexandroff-duplicate(sum(sum(branch-fan, cofinite-reals), sum-luzin-set))
    axioms: [ch]
  - recipe: alexandroff-duplicate(sum(sum(branch-fan, cofinite-naturals), sum-luzin-deletion))
    axioms: [ch]
  - recipe: sum(branch-fan, sum(rigid-line-rows, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(arens-fort-triangle, sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: product(cofinite-naturals, sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: product(branch-fan, sum(sum-luzin-deletion, cofinite-naturals))
    axioms: [ch]
  - recipe: sum(branch-fan, sum(perfect-set-sequences-limit, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), sum(sum-luzin-set, split-spokes))
    axioms: [ch]
  - recipe: sum(coded-cylinder-line-extension, sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(gap-grid, branch-fan), sum(opc-arens-fort, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(opc-arens-fort, branch-fan), sum(sum-luzin-set, jia-dcpo))
    axioms: [ch]
  - recipe: sum(sum(chen-dcpo, branch-fan), sum(opc-arens-fort, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, branch-tip), sum(opc-arens-fort, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), sum(rigid-line-rows, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rooted-fork), sum(opc-arens-fort, sum-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(modified-fort, sum(opc-arens-fort, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, appert-space), sum(rigid-line-rows, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rationals), sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, cofinite-reals), sum(opc-arens-fort, sum-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(sum(cofinite-omega-one, sum-luzin-set), split-spokes)
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(sum-luzin-set, rationals))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, appert-space), sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, cofinite-naturals), sum(opc-arens-fort, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, modified-fort), sum(sum-luzin-deletion, opc-rationals))
    axioms: [ch]
  - recipe: bernstein-extension(modified-fort, sum(opc-rationals-square, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(sum-luzin-set, rationals))
    axioms: [ch]
  - recipe: product(cofinite-right-ray-omega-one-plus-one, sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: product(sum(noetherian-mad, cofinite-naturals), sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), sum(perfect-set-sequences-limit, sum-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(product(cofinite-omega-one, sum-luzin-set), cocountable-reals)
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(sum-luzin-deletion, opc-rationals))
    axioms: [ch]
  - recipe: sum(arens-fort-triangle, sum(compact-coded-cylinder-line-extension, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(sum-luzin-deletion, compact-leaves))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, appert-space), sum(perfect-set-sequences-limit, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(countable-ladder-tree, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rigid-tree-layer-plus-point), sum(rigid-line-rows, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, arens-fort-triangle), sum(sum-luzin-set, rationals))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-tree-layer-plus-point), sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), sum(compact-coded-cylinder-line-extension, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, arens-fort-triangle), sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: private-cocountable-extension(sum(sum-luzin-set, branch-fan), coded-cylinder-line-extension)
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rooted-fork), sum(cofinite-right-ray-omega-one-plus-one, sum-luzin-set))
    axioms: [ch]
  - recipe: bernstein-extension(product(cofinite-omega-one, sum-luzin-set), sum(opc-arens-fort, cross-fan))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rigid-tree-layer-plus-point), sum(perfect-set-sequences-limit, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum(compact-coded-cylinder-line-extension, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rigid-tree-layer-plus-point), sum(compact-coded-cylinder-line-extension, sum-luzin-set))
    axioms: [ch]
  - recipe: sum(branch-tip, sum(sum(opc-arens-fort, branch-fan), closed-extension(sum-luzin-set)))
    axioms: [ch]
  - recipe: sum(opc-arens-fort, sum(closed-extension(sum-luzin-set), sum(branch-fan, rooted-fork)))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(sum(branch-fan, rationals), sum-luzin-set))
    axioms: [ch]
  - recipe: sum(closed-extension(chen-dcpo), sum(sum(opc-arens-fort, branch-fan), closed-extension(sum-luzin-set)))
    axioms: [ch]
  - recipe: sum(sum(branch-fan, rationals), sum(sum(perfect-set-sequences-limit, arens-fort-triangle), sum-luzin-set))
    axioms: [ch]
  - recipe: sum(sum(perfect-set-sequences-limit, sum(arens-fort-triangle, rigid-line-rows)), sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(sum(arens-fort-triangle, sum(compact-coded-cylinder-line-extension, rationals)), sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: luzin-ladder-set
    axioms: [diamond]
  - recipe: closed-extension(luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, plane)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, gap-grid)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, jia-dcpo)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, chen-dcpo)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, cross-fan)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, telophase)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, branch-fan)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, branch-tip)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, rooted-fork)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, appert-space)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, split-spokes)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, opc-rationals)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, compact-leaves)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, opc-arens-fort)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, punctured-rows)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, wedge-cylinder)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, real-direct-sum)
    axioms: [diamond]
  - recipe: sum(luzin-ladder-set, rigid-line-rows)
    axioms: [diamond]
  - recipe: sum(cofinite-naturals, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(cofinite-omega-one, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(compact-complement, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(perfect-set-layers, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(arens-fort-triangle, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(interval-with-leaves, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(opc-rationals-square, luzin-ladder-set)
    axioms: [diamond]
  - recipe: product(cofinite-naturals, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(double-rational-wedge, luzin-ladder-set)
    axioms: [diamond]
  - recipe: product(cofinite-omega-one, luzin-ladder-set)
    axioms: [diamond]
  - recipe: product(compact-complement, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(two-arcs-sharing-a-ray, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(lower-branch-mad-private, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(cofinite-reals-times-plane, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(perfect-set-sequences-limit, luzin-ladder-set)
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, plane)
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, cross-fan)
    axioms: [diamond]
  - recipe: private-cocountable-extension(branch-fan, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(cofinite-right-ray-omega-one-plus-one, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(compact-coded-cylinder-line-extension, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(alexandroff-duplicate-cofinite-naturals, luzin-ladder-set)
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, rigid-line-rows)
    axioms: [diamond]
  - recipe: product(cofinite-right-ray-omega-one-plus-one, luzin-ladder-set)
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, perfect-set-layers)
    axioms: [diamond]
  - recipe: private-cocountable-extension(arens-fort-triangle, luzin-ladder-set)
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, two-arcs-sharing-a-ray)
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, perfect-set-sequences-limit)
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, compact-coded-cylinder-line-extension)
    axioms: [diamond]
  - recipe: sum(sum(chen-dcpo, plane), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(branch-fan, torus), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(plane, real-scott), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(rooted-fork, plane), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(open-extension(misra-e0), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(plane, opc-rationals), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(branch-fan, cross-fan), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, plane), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(plane, cofinite-reals), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(plane, opc-arens-fort), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(closed-extension(chen-dcpo), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(torus, rigid-line-rows), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(ray-tip, compact-leaves), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(punctured-rows, gap-grid), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(real-direct-sum, ray-tip), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(telophase, opc-rationals), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(branch-fan, modified-fort), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, telophase), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(plane, opc-sequential-fan), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, branch-fan), luzin-ladder-set)
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, sum(branch-fan, torus))
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, sum(branch-fan, cross-fan))
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, sum(torus, rigid-line-rows))
    axioms: [diamond]
  - recipe: private-cocountable-extension(luzin-ladder-set, sum(plane, opc-sequential-fan))
    axioms: [diamond]
  - recipe: private-extension(sum(luzin-ladder-set, jia-dcpo))
    axioms: [diamond]
  - recipe: private-extension(sum(luzin-ladder-set, chen-dcpo))
    axioms: [diamond]
  - recipe: private-extension(sum(luzin-ladder-set, real-direct-sum))
    axioms: [diamond]
  - recipe: closed-extension(sum(compact-complement, luzin-ladder-set))
    axioms: [diamond]
  - recipe: private-extension(sum(compact-complement, luzin-ladder-set))
    axioms: [diamond]
  - recipe: alexandroff-duplicate(sum(luzin-ladder-set, real-direct-sum))
    axioms: [diamond]
  - recipe: closed-extension(product(compact-complement, luzin-ladder-set))
    axioms: [diamond]
  - recipe: alexandroff-duplicate(sum(compact-complement, luzin-ladder-set))
    axioms: [diamond]
  - recipe: private-extension(sum(cofinite-right-ray-omega-one-plus-one, luzin-ladder-set))
    axioms: [diamond]
  - recipe: private-extension(sum(sum(telophase, opc-rationals), luzin-ladder-set))
    axioms: [diamond]
  - recipe: private-extension(sum(sum(opc-arens-fort, telophase), luzin-ladder-set))
    axioms: [diamond]
  - recipe: alexandroff-duplicate(sum(sum(telophase, opc-rationals), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(jia-dcpo, sum(luzin-ladder-set, plane))
    axioms: [diamond]
  - recipe: sum(plane, sum(luzin-ladder-set, punctured-rows))
    axioms: [diamond]
  - recipe: sum(jia-dcpo, sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(chen-dcpo, sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(punctured-rows, sum(luzin-ladder-set, telophase))
    axioms: [diamond]
  - recipe: sum(branch-tip, sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(branch-fan, sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(opc-arens-fort, sum(luzin-ladder-set, rooted-fork))
    axioms: [diamond]
  - recipe: sum(opc-rationals, sum(luzin-ladder-set, split-spokes))
    axioms: [diamond]
  - recipe: sum(opc-rationals-square, sum(luzin-ladder-set, plane))
    axioms: [diamond]
  - recipe: sum(ray-tip, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(compact-leaves, sum(luzin-ladder-set, split-spokes))
    axioms: [diamond]
  - recipe: sum(gap-grid, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(opc-arens-fort, sum(luzin-ladder-set, split-spokes))
    axioms: [diamond]
  - recipe: sum(branch-fan, sum(cofinite-omega-one, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(branch-tip, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(compact-leaves, sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(opc-rationals, sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(arens-fort-triangle, sum(luzin-ladder-set, branch-fan))
    axioms: [diamond]
  - recipe: sum(compact-leaves, sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(cross-fan, sum(interval-with-leaves, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(lower-branch-mad-private, sum(luzin-ladder-set, plane))
    axioms: [diamond]
  - recipe: sum(opc-rationals-square, sum(luzin-ladder-set, telophase))
    axioms: [diamond]
  - recipe: sum(real-direct-sum, sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(cofinite-naturals, sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(opc-rationals, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(arens-fort-triangle, sum(luzin-ladder-set, opc-rationals))
    axioms: [diamond]
  - recipe: sum(cofinite-omega-one, sum(luzin-ladder-set, compact-leaves))
    axioms: [diamond]
  - recipe: sum(compact-complement, sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(compact-leaves, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(opc-rationals-square, sum(luzin-ladder-set, split-spokes))
    axioms: [diamond]
  - recipe: sum(arens-fort-triangle, sum(luzin-ladder-set, compact-leaves))
    axioms: [diamond]
  - recipe: sum(perfect-set-layers, sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(arens-fort-triangle, sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(interval-with-leaves, sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(opc-arens-fort, product(cofinite-naturals, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(opc-rationals, sum(two-arcs-sharing-a-ray, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(cofinite-omega-one, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(compact-leaves, sum(two-arcs-sharing-a-ray, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(branch-fan, sum(perfect-set-sequences-limit, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(rigid-line-rows, sum(two-arcs-sharing-a-ray, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(interval-with-leaves, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(lower-branch-mad-private, sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(open-extension(misra-e0), sum(luzin-ladder-set, compact-leaves))
    axioms: [diamond]
  - recipe: sum(coded-cylinder-line-extension, sum(luzin-ladder-set, branch-fan))
    axioms: [diamond]
  - recipe: sum(cofinite-reals-times-plane, sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(opc-rationals, sum(perfect-set-sequences-limit, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(perfect-set-layers, sum(two-arcs-sharing-a-ray, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(cofinite-reals, compact-leaves), sum(luzin-ladder-set, plane))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, plane), sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, telophase), sum(luzin-ladder-set, branch-tip))
    axioms: [diamond]
  - recipe: sum(compact-leaves, sum(perfect-set-sequences-limit, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, plane), sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(interval-with-leaves, sum(two-arcs-sharing-a-ray, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(lower-branch-mad-private, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, branch-fan), sum(luzin-ladder-set, split-spokes))
    axioms: [diamond]
  - recipe: sum(sum(branch-fan, appert-space), sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, telophase), sum(luzin-ladder-set, compact-leaves))
    axioms: [diamond]
  - recipe: sum(sum(branch-fan, cofinite-reals), sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(arens-fort-triangle, sum(perfect-set-sequences-limit, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(ray-tip, compact-leaves), sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(rooted-fork, compact-leaves), sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, appert-space), sum(luzin-ladder-set, branch-fan))
    axioms: [diamond]
  - recipe: sum(sum(modified-fort, compact-leaves), sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(sum(cofinite-reals, compact-leaves), sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(luzin-ladder-set, opc-rationals))
    axioms: [diamond]
  - recipe: sum(sum(rooted-fork, compact-leaves), sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(luzin-ladder-set, compact-leaves))
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(luzin-ladder-set, branch-fan))
    axioms: [diamond]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(luzin-ladder-set, real-direct-sum))
    axioms: [diamond]
  - recipe: sum(alexandroff-duplicate-cofinite-naturals, sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(sum(cofinite-reals, compact-leaves), sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, modified-telophase), sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, rigid-line-rows), sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, telophase), sum(lower-branch-mad-private, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(rigid-line-space, opc-rationals), sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(luzin-ladder-set, compact-leaves))
    axioms: [diamond]
  - recipe: sum(arens-fort-triangle, sum(compact-coded-cylinder-line-extension, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(branch-fan, appert-space), sum(perfect-set-sequences-limit, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(opc-rationals, modified-telophase), sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(alexandroff-duplicate-cofinite-naturals, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(interval-with-leaves, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, modified-telophase), sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(rigid-line-rows, cofinal-flips), sum(two-arcs-sharing-a-ray, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(open-extension(misra-e0), sum(alexandroff-duplicate-cofinite-naturals, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(perfect-set-sequences-limit, arens-fort-triangle), sum(luzin-ladder-set, branch-fan))
    axioms: [diamond]
  - recipe: private-cocountable-extension(sum(luzin-ladder-set, branch-fan), coded-cylinder-line-extension)
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum(perfect-set-sequences-limit, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, arens-fort-triangle), sum(perfect-set-sequences-limit, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum(compact-coded-cylinder-line-extension, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, arens-fort-triangle), sum(compact-coded-cylinder-line-extension, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(real-direct-sum, perfect-set-layers), sum(compact-coded-cylinder-line-extension, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(arens-fort-triangle, sum(coded-cylinder-line-extension, sum(luzin-ladder-set, branch-fan)))
    axioms: [diamond]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(compact-leaves, sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: cell-fan
    axioms: [diamond]
  - recipe: sum(cell-fan, plane)
    axioms: [diamond]
  - recipe: sum(appert-space, cell-fan)
    axioms: [diamond]
  - recipe: sum(cofinal-flips, cell-fan)
    axioms: [diamond]
  - recipe: sum(real-direct-sum, cell-fan)
    axioms: [diamond]
  - recipe: sum(weak-hilbert-space, cell-fan)
    axioms: [diamond]
  - recipe: sum(countable-ladder-tree, cell-fan)
    axioms: [diamond]
  - recipe: sum(rigid-tree-layer-plus-point, cell-fan)
    axioms: [diamond]
  - recipe: sum(duplicate-countable-ladder-tree, cell-fan)
    axioms: [diamond]
  - recipe: private-cocountable-extension(cell-fan, rigid-tree-layer-plus-point)
    axioms: [diamond]
  - recipe: private-cocountable-extension(rigid-tree-layer-plus-point, cell-fan)
    axioms: [diamond]
  - recipe: alexandroff-duplicate(sum(real-direct-sum, cell-fan))
    axioms: [diamond]
  - recipe: alexandroff-duplicate(sum(weak-hilbert-space, cell-fan))
    axioms: [diamond]
  - recipe: alexandroff-duplicate(sum(rigid-tree-layer-plus-point, cell-fan))
    axioms: [diamond]
  - recipe: sum(appert-space, sum(cell-fan, plane))
    axioms: [diamond]
  - recipe: ladder-fan-plus-cell-fan
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, plane)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, ray-tip)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, gap-grid)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, jia-dcpo)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, chen-dcpo)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, cross-fan)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, telophase)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, branch-tip)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, rooted-fork)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, split-spokes)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, opc-rationals)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, compact-leaves)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, opc-arens-fort)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, punctured-rows)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, wedge-cylinder)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, real-direct-sum)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, rigid-line-rows)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, cofinite-naturals)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, cofinite-omega-one)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, compact-complement)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, perfect-set-layers)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, arens-fort-triangle)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, opc-rationals-square)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, double-rational-wedge)
    axioms: [diamond]
  - recipe: sum(ladder-fan-plus-cell-fan, two-arcs-sharing-a-ray)
    axioms: [diamond]
  - recipe: sum(lower-branch-mad-private, ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(cofinite-reals-times-plane, ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(perfect-set-sequences-limit, ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(cofinite-right-ray-omega-one-plus-one, ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(compact-coded-cylinder-line-extension, ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(alexandroff-duplicate-cofinite-naturals, ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(chen-dcpo, plane), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(plane, real-scott), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(rooted-fork, plane), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(open-extension(misra-e0), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(plane, opc-rationals), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, plane), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(plane, cofinite-reals), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(plane, opc-arens-fort), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(closed-extension(chen-dcpo), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(torus, rigid-line-rows), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(ray-tip, compact-leaves), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(punctured-rows, gap-grid), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(real-direct-sum, ray-tip), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(telophase, opc-rationals), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, telophase), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(plane, opc-sequential-fan), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(punctured-rows, chen-dcpo), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(telophase, compact-leaves), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(telophase, noetherian-mad), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-rationals-square, plane), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(plane, closed-ray-omega-one), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(punctured-rows, rooted-fork), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(rooted-fork, compact-leaves), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(cofinite-naturals, telophase), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-rationals, modified-fort), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(real-direct-sum, rooted-fork), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(modified-fort, cofinite-reals), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(modified-fort, compact-leaves), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(cofinite-reals, compact-leaves), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, wedge-cylinder), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(wedge-cylinder, compact-leaves), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, rigid-line-rows), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-rationals-square, telophase), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(rigid-line-space, opc-rationals), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(alexandroff-duplicate(real-direct-sum), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(noetherian-mad, cofinite-naturals), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-rationals, modified-telophase), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(compact-complement, opc-arens-fort), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, modified-telophase), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, two-limit-sequence), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(punctured-rows, compact-complement), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, arens-fort-triangle), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, dispersion-tail-nat), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, open-long-ray-upper), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-rationals-square, modified-fort), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(real-direct-sum, perfect-set-layers), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(cofinite-naturals, two-limit-lattice), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(opc-rationals-square, wedge-cylinder), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(open-extension-large-rigid-tree, telophase), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(perfect-set-sequences-limit, opc-rationals), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(cantor-cube-face-sequences, wide-set-layers), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, perfect-set-sequences-limit), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(product(circle-two-origins, closed-ray-omega-one), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(cofinite-right-ray-omega-one-plus-one, plane), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, two-sequences-ultrafilter-point), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(perfect-set-sequences-limit, arens-fort-triangle), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(telophase, cofinite-right-ray-omega-one-plus-one), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(cofinite-right-ray-omega-one-plus-one, rooted-fork), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(cofinite-right-ray-omega-one-plus-one, modified-fort), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(duplicate-cofinite-left-ray-rationals, nat-top-scott), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(wedge-cylinder, cofinite-right-ray-omega-one-plus-one), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(cofinite-point-duplicate-countable-branch-space, opc-arens-fort), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(sum(duplicate-cofinite-left-ray-rationals, cofinite-reals-times-plane), ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(wide-set-layers, sum(ladder-fan-plus-cell-fan, chen-dcpo))
    axioms: [diamond]
  - recipe: sum(noetherian-mad, sum(ladder-fan-plus-cell-fan, split-spokes))
    axioms: [diamond]
  - recipe: sum(wide-set-layers, sum(ladder-fan-plus-cell-fan, rooted-fork))
    axioms: [diamond]
  - recipe: sum(lower-branch-mad-private, sum(ladder-fan-plus-cell-fan, plane))
    axioms: [diamond]
  - recipe: sum(wide-set-layers, sum(ladder-fan-plus-cell-fan, compact-leaves))
    axioms: [diamond]
  - recipe: sum(real-direct-sum, sum(ladder-fan-plus-cell-fan, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(wide-set-layers, sum(ladder-fan-plus-cell-fan, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(lower-mad-private, sum(ladder-fan-plus-cell-fan, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(stationary-limits, sum(ladder-fan-plus-cell-fan, real-direct-sum))
    axioms: [diamond]
  - recipe: sum(lower-branch-mad-private, sum(ladder-fan-plus-cell-fan, telophase))
    axioms: [diamond]
  - recipe: sum(lower-mad-private, sum(ladder-fan-plus-cell-fan, perfect-set-layers))
    axioms: [diamond]
  - recipe: sum(rigid-line-rows, sum(ladder-fan-plus-cell-fan, two-arcs-sharing-a-ray))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, plane), sum(ladder-fan-plus-cell-fan, rooted-fork))
    axioms: [diamond]
  - recipe: sum(open-extension(misra-e0), sum(ladder-fan-plus-cell-fan, compact-leaves))
    axioms: [diamond]
  - recipe: sum(sum(cofinite-reals, compact-leaves), sum(ladder-fan-plus-cell-fan, plane))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, plane), sum(ladder-fan-plus-cell-fan, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, telophase), sum(ladder-fan-plus-cell-fan, branch-tip))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, plane), sum(ladder-fan-plus-cell-fan, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(cofinite-point-ultrafilter-cofinite, sum(ladder-fan-plus-cell-fan, telophase))
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, telophase), sum(ladder-fan-plus-cell-fan, compact-leaves))
    axioms: [diamond]
  - recipe: sum(cofinite-point-ultrafilter-cofinite, sum(ladder-fan-plus-cell-fan, rooted-fork))
    axioms: [diamond]
  - recipe: sum(sum(ray-tip, compact-leaves), sum(ladder-fan-plus-cell-fan, perfect-set-layers))
    axioms: [diamond]
  - recipe: sum(sum(rooted-fork, compact-leaves), sum(ladder-fan-plus-cell-fan, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(sum(modified-fort, compact-leaves), sum(ladder-fan-plus-cell-fan, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(cofinite-point-ultrafilter-cofinite, sum(ladder-fan-plus-cell-fan, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(ladder-fan-plus-cell-fan, opc-rationals))
    axioms: [diamond]
  - recipe: sum(sum(rooted-fork, compact-leaves), sum(ladder-fan-plus-cell-fan, perfect-set-layers))
    axioms: [diamond]
  - recipe: sum(compact-coded-cylinder-line-extension, sum(ladder-fan-plus-cell-fan, compact-leaves))
    axioms: [diamond]
  - recipe: sum(wide-set-layers, sum(compact-coded-cylinder-line-extension, ladder-fan-plus-cell-fan))
    axioms: [diamond]
  - recipe: sum(sum(cofinite-reals, compact-leaves), sum(ladder-fan-plus-cell-fan, perfect-set-layers))
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum(ladder-fan-plus-cell-fan, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, modified-telophase), sum(ladder-fan-plus-cell-fan, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, rigid-line-rows), sum(ladder-fan-plus-cell-fan, perfect-set-layers))
    axioms: [diamond]
  - recipe: sum(sum(opc-arens-fort, telophase), sum(lower-branch-mad-private, ladder-fan-plus-cell-fan))
    axioms: [diamond]
  - recipe: sum(sum(rigid-line-space, opc-rationals), sum(ladder-fan-plus-cell-fan, perfect-set-layers))
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(ladder-fan-plus-cell-fan, compact-leaves))
    axioms: [diamond]
  - recipe: sum(arens-fort-triangle, sum(compact-coded-cylinder-line-extension, ladder-fan-plus-cell-fan))
    axioms: [diamond]
  - recipe: sum(sum(opc-rationals, modified-telophase), sum(ladder-fan-plus-cell-fan, perfect-set-layers))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, modified-telophase), sum(ladder-fan-plus-cell-fan, perfect-set-layers))
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum(perfect-set-sequences-limit, ladder-fan-plus-cell-fan))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, arens-fort-triangle), sum(perfect-set-sequences-limit, ladder-fan-plus-cell-fan))
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, opc-rationals), sum(compact-coded-cylinder-line-extension, ladder-fan-plus-cell-fan))
    axioms: [diamond]
  - recipe: sum(sum(compact-leaves, arens-fort-triangle), sum(compact-coded-cylinder-line-extension, ladder-fan-plus-cell-fan))
    axioms: [diamond]
  - recipe: sum(sum(real-direct-sum, perfect-set-layers), sum(compact-coded-cylinder-line-extension, ladder-fan-plus-cell-fan))
    axioms: [diamond]
  - recipe: sum(sum(arens-fort-triangle, rigid-line-rows), sum(sum(compact-leaves, modified-telophase), ladder-fan-plus-cell-fan))
    axioms: [diamond]
  - recipe: ladder-fan-plus-rationals
    axioms: [diamond]
  - recipe: alexandroff-duplicate(ladder-fan-plus-rationals)
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, condensed-refined-luzin)
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum-luzin-set)
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, condensed-generic-luzin-set)
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum(sum-luzin-set, rationals))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(refined-generic-luzin, opc-rationals))
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum(sum-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum(generic-luzin-set, rationals))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(condensed-refined-luzin, rigid-line-rows))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(condensed-refined-luzin, cocountable-reals))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(condensed-refined-luzin, arens-fort-triangle))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(free-ultrafilter-topology, refined-generic-luzin))
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum(condensed-generic-luzin-set, branch-fan))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(perfect-set-sequences-limit, condensed-refined-luzin))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, cocountable-extension(refined-generic-luzin, cocountable-reals))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(compact-coded-cylinder-line-extension, condensed-refined-luzin))
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum(condensed-special-luzin-set, condensed-generic-luzin-set))
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum(sum(branch-fan, rationals), sum-luzin-set))
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum(sum(branch-fan, rationals), generic-luzin-set))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(sum(rigid-line-space, opc-rationals), refined-generic-luzin))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(sum(arens-fort-triangle, opc-rationals), refined-generic-luzin))
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum(special-luzin-set, sum(generic-luzin-set, rationals)))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(sum(perfect-set-sequences-limit, opc-rationals), refined-generic-luzin))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, sum(compact-coded-cylinder-line-extension, sum(refined-generic-luzin, opc-rationals)))
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum(special-luzin-set, sum(real-direct-sum, menger-filter-set-with-isolated-points)))
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set))
    axioms: [ch]
  - recipe: sum(ranked-block-compactification, bernstein-extension(sum(sum(torus, menger-filter-set-with-isolated-points), condensed-special-luzin-set), plane))
    axioms: [ch]
  - recipe: sum(bernstein-cell-fan, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, tower-fan)
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, ladder-fan-plus-cell-fan)
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, plane))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, gap-grid))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, jia-dcpo))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, chen-dcpo))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, telophase))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(tower-fan, plane))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, branch-tip))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, closed-extension(luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, rooted-fork))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, appert-space))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, split-spokes))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, opc-rationals))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, compact-leaves))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, opc-arens-fort))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, punctured-rows))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, wedge-cylinder))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, real-direct-sum))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(luzin-ladder-set, plane))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(cofinite-naturals, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(tower-fan, opc-rationals))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(cofinite-omega-one, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-complement, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(perfect-set-layers, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(tower-fan, compact-leaves))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(arens-fort-triangle, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(tower-fan, real-direct-sum))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-rationals-square, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, product(cofinite-naturals, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(double-rational-wedge, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(luzin-ladder-set, branch-fan))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, product(cofinite-omega-one, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, product(compact-complement, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(two-arcs-sharing-a-ray, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(lower-branch-mad-private, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(ladder-fan-plus-cell-fan, plane))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(luzin-ladder-set, opc-rationals))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(luzin-ladder-set, compact-leaves))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(cofinite-reals-times-plane, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(luzin-ladder-set, real-direct-sum))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(perfect-set-sequences-limit, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(sum(bernstein-cell-fan, ranked-block-compactification), luzin-ladder-set)
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(ladder-fan-plus-cell-fan, opc-rationals))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(ladder-fan-plus-cell-fan, compact-leaves))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(ladder-fan-plus-cell-fan, real-direct-sum))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(cofinite-right-ray-omega-one-plus-one, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-coded-cylinder-line-extension, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(alexandroff-duplicate-cofinite-naturals, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-cocountable-extension(luzin-ladder-set, rigid-line-rows))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, product(cofinite-right-ray-omega-one-plus-one, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-cocountable-extension(arens-fort-triangle, luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-cocountable-extension(luzin-ladder-set, perfect-set-sequences-limit))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-cocountable-extension(luzin-ladder-set, compact-coded-cylinder-line-extension))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(jia-dcpo, sum(luzin-ladder-set, plane)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(chen-dcpo, plane), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(plane, real-scott), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(rooted-fork, plane), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(open-extension(misra-e0), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(plane, sum(luzin-ladder-set, punctured-rows)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(compact-leaves, plane), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(plane, cofinite-reals), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(plane, opc-arens-fort), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-extension(sum(luzin-ladder-set, jia-dcpo)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(closed-extension(chen-dcpo), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(torus, rigid-line-rows), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-extension(sum(luzin-ladder-set, chen-dcpo)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(ray-tip, compact-leaves), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(jia-dcpo, sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(punctured-rows, gap-grid), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(real-direct-sum, ray-tip), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(telophase, opc-rationals), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(chen-dcpo, sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(labelled-ladders, sum(telophase, noetherian-mad)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(punctured-rows, sum(luzin-ladder-set, telophase)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(opc-arens-fort, telophase), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(tower-fan, sum(compact-leaves, plane)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(branch-tip, sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-arens-fort, sum(luzin-ladder-set, rooted-fork)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-rationals, sum(luzin-ladder-set, split-spokes)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-rationals-square, sum(luzin-ladder-set, plane)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(ray-tip, sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-leaves, sum(luzin-ladder-set, split-spokes)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(gap-grid, sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-arens-fort, sum(luzin-ladder-set, split-spokes)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-extension(sum(luzin-ladder-set, real-direct-sum)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(branch-tip, sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-leaves, sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-rationals, sum(luzin-ladder-set, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, closed-extension(sum(compact-complement, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-leaves, sum(luzin-ladder-set, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(lower-branch-mad-private, sum(luzin-ladder-set, plane)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-rationals-square, sum(luzin-ladder-set, telophase)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-extension(sum(compact-complement, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(real-direct-sum, sum(luzin-ladder-set, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(sum(compact-leaves, plane), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(cofinite-naturals, sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-rationals, sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(arens-fort-triangle, sum(luzin-ladder-set, opc-rationals)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(cofinite-omega-one, sum(luzin-ladder-set, compact-leaves)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-complement, sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-leaves, sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-rationals-square, sum(luzin-ladder-set, split-spokes)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, closed-extension(product(compact-complement, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(arens-fort-triangle, sum(luzin-ladder-set, compact-leaves)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(perfect-set-layers, sum(luzin-ladder-set, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, alexandroff-duplicate(sum(compact-complement, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(arens-fort-triangle, sum(luzin-ladder-set, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(sum(bernstein-cell-fan, ranked-block-compactification), sum(luzin-ladder-set, plane))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-arens-fort, product(cofinite-naturals, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-rationals, sum(two-arcs-sharing-a-ray, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(cofinite-omega-one, sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-leaves, sum(two-arcs-sharing-a-ray, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(rigid-line-rows, sum(two-arcs-sharing-a-ray, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(lower-branch-mad-private, sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(ranked-block-compactification, sum(sum(compact-leaves, plane), ladder-fan-plus-cell-fan))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(cofinite-reals-times-plane, sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(opc-rationals, sum(perfect-set-sequences-limit, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(perfect-set-layers, sum(two-arcs-sharing-a-ray, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-leaves, sum(perfect-set-sequences-limit, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(lower-branch-mad-private, sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(sum(bernstein-cell-fan, ranked-block-compactification), sum(luzin-ladder-set, opc-rationals))
    axioms: [diamond]
  - recipe: sum(sum(bernstein-cell-fan, ranked-block-compactification), sum(luzin-ladder-set, compact-leaves))
    axioms: [diamond]
  - recipe: sum(sum(bernstein-cell-fan, ranked-block-compactification), sum(luzin-ladder-set, real-direct-sum))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(arens-fort-triangle, sum(perfect-set-sequences-limit, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-extension(sum(cofinite-right-ray-omega-one-plus-one, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-coded-cylinder-line-extension, sum(luzin-ladder-set, opc-rationals)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-coded-cylinder-line-extension, sum(luzin-ladder-set, compact-leaves)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-coded-cylinder-line-extension, sum(luzin-ladder-set, real-direct-sum)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(alexandroff-duplicate-cofinite-naturals, sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-coded-cylinder-line-extension, sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(arens-fort-triangle, sum(compact-coded-cylinder-line-extension, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(alexandroff-duplicate-cofinite-naturals, sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(labelled-ladders, sum(chen-dcpo, sum(plane, opc-arens-fort))))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(open-extension(misra-e0), sum(luzin-ladder-set, compact-leaves)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(cofinite-reals, compact-leaves), sum(luzin-ladder-set, plane)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(compact-leaves, plane), sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(opc-arens-fort, telophase), sum(luzin-ladder-set, branch-tip)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-extension(sum(sum(telophase, opc-rationals), luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(compact-leaves, plane), sum(luzin-ladder-set, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, private-extension(sum(sum(opc-arens-fort, telophase), luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(opc-arens-fort, telophase), sum(luzin-ladder-set, compact-leaves)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, alexandroff-duplicate(sum(sum(telophase, opc-rationals), luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(ray-tip, compact-leaves), sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(rooted-fork, compact-leaves), sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(modified-fort, compact-leaves), sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(cofinite-reals, compact-leaves), sum(luzin-ladder-set, opc-arens-fort)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(rooted-fork, compact-leaves), sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(cofinite-reals, compact-leaves), sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(arens-fort-triangle, opc-rationals), sum(luzin-ladder-set, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(compact-leaves, modified-telophase), sum(luzin-ladder-set, rigid-line-rows)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(compact-leaves, rigid-line-rows), sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(opc-arens-fort, telophase), sum(lower-branch-mad-private, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(rigid-line-space, opc-rationals), sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(arens-fort-triangle, rigid-line-rows), sum(luzin-ladder-set, compact-leaves)))
    axioms: [diamond]
  - recipe: sum(sum(bernstein-cell-fan, ranked-block-compactification), sum(sum(compact-leaves, plane), luzin-ladder-set))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(opc-rationals, modified-telophase), sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(compact-leaves, modified-telophase), sum(perfect-set-layers, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(sum(bernstein-cell-fan, ranked-block-compactification), private-extension(sum(luzin-ladder-set, chen-dcpo)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(arens-fort-triangle, opc-rationals), sum(perfect-set-sequences-limit, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(compact-leaves, arens-fort-triangle), sum(perfect-set-sequences-limit, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(compact-coded-cylinder-line-extension, sum(compact-leaves, sum(perfect-set-layers, luzin-ladder-set))))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(arens-fort-triangle, opc-rationals), sum(compact-coded-cylinder-line-extension, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(compact-leaves, arens-fort-triangle), sum(compact-coded-cylinder-line-extension, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: sum(bernstein-cell-fan, sum(sum(real-direct-sum, perfect-set-layers), sum(compact-coded-cylinder-line-extension, luzin-ladder-set)))
    axioms: [diamond]
  - recipe: split-rationals
    axioms: [ch]
  - recipe: sum(split-rationals, plane)
    axioms: [ch]
  - recipe: sum(split-rationals, ray-tip)
    axioms: [ch]
  - recipe: closed-extension(split-rationals)
    axioms: [ch]
  - recipe: private-extension(split-rationals)
    axioms: [ch]
  - recipe: sum(split-rationals, wedge-cylinder)
    axioms: [ch]
  - recipe: alexandroff-duplicate(split-rationals)
    axioms: [ch]
  - recipe: sum(plane, closed-extension(split-rationals))
    axioms: [ch]
  - recipe: sum(plane, private-extension(split-rationals))
    axioms: [ch]
  - recipe: sum(plane, alexandroff-duplicate(split-rationals))
    axioms: [ch]
  - recipe: serving-rationals
    axioms: [ch]
  - recipe: sum(serving-rationals, plane)
    axioms: [ch]
  - recipe: sum(serving-rationals, ray-tip)
    axioms: [ch]
  - recipe: closed-extension(serving-rationals)
    axioms: [ch]
  - recipe: private-extension(serving-rationals)
    axioms: [ch]
  - recipe: sum(serving-rationals, wedge-cylinder)
    axioms: [ch]
  - recipe: alexandroff-duplicate(serving-rationals)
    axioms: [ch]
  - recipe: sum(plane, closed-extension(serving-rationals))
    axioms: [ch]
  - recipe: sum(plane, private-extension(serving-rationals))
    axioms: [ch]
  - recipe: sum(plane, alexandroff-duplicate(serving-rationals))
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

## Single choices from compact covers

In a $k$-cover each compact set lies in some member of the cover.
In the $k$-Menger game the second player chooses finitely many
members each round and wins if all the chosen sets together form
a $k$-cover. On a Hausdorff
[$k_1$-space](../properties/k1-space.md) any winning strategy for
this game gives a [winning strategy for single choices](../theorems/k1-t2-strategic-k-menger-strategic-k-rothberger.md).
For a fixed sequence of covers one can even choose single members
that [eventually contain each compact set](../theorems/k1-t2-eventual-k-selections.md).

The key to the fixed sequence is a [countable family of compact tests](../theorems/k1-t2-countable-compact-tests.md).
After thinning the covers, there are only countably many open sets
to consider. To ensure that a choice contains a given compact set
$K$, it suffices to make it contain the corresponding test set.
One test set may serve many different $K$.

The [fan of Bernstein cells](../spaces/bernstein-cell-fan/index.md)
shows where the separation hypothesis matters. It is
[sequential](../spaces/bernstein-cell-fan/sequential.md), hence a
[$k_1$-space](../properties/k1-space.md), and its
[compact subsets are closed](../spaces/bernstein-cell-fan/kc-space.md).
The second player [wins with finite choices](../spaces/bernstein-cell-fan/strategically-k-menger.md).
But there are covers by complements of individual cells for which
[every single choice fails](../spaces/bernstein-cell-fan/k-rothberger.md).
One compact column meets every omitted cell, so no chosen set contains it.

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

Of the 8,272 combinations allowed by the known implications, 4,311 are realised in ZFC by the
examples below, using individual spaces, [products](../operators/product.md),
[disjoint sums](../operators/sum.md) and other constructions. A further 793 are realised under the
[continuum hypothesis](../axioms/ch.md), and another 664 under [diamond](../axioms/diamond.md). The remaining
combinations have no example here.

Luzin sets give most of the examples under the continuum hypothesis. The
[condensed generic Luzin set](../spaces/condensed-generic-luzin-set/index.md) is an ω-Rothberger Baire space
[without groupable ω-subcovers](../spaces/condensed-generic-luzin-set/omega-choose-groupable.md). Allowing
[countable deletions](../spaces/condensed-refined-luzin/index.md) makes it k-Rothberger as well. The
[condensed special Luzin set](../spaces/condensed-special-luzin-set/index.md) is a Rothberger Baire space which is
[not ω-Menger](../spaces/condensed-special-luzin-set/omega-menger.md). If ZFC is consistent, it does not
prove that such examples exist. Indeed, three
[principles which hold in the Miller model](../axioms/miller-principles.md) imply that
[ω-Rothberger spaces](../theorems/miller-omega-rothberger-implies-omega-choose-groupable.md) and
[k-Rothberger spaces](../theorems/miller-k-rothberger-implies-omega-choose-groupable.md) have groupable ω-subcovers and that
[ω-Lindelöf Menger spaces are ω-Menger](../theorems/miller-menger-omega-lindelof-implies-omega-menger.md).

The [Luzin set with prescribed sums](../spaces/sum-luzin-set/index.md) is Rothberger and
[ω-Menger](../spaces/sum-luzin-set/omega-menger.md), but
[not ω-Rothberger](../spaces/sum-luzin-set/omega-rothberger.md). It also lacks groupable ω-subcovers. Its version with
[countable deletions](../spaces/sum-luzin-deletion/index.md) has the same four properties, and all its countable subsets are closed.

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
