---
status: lean
property: TopologyByExample.IndependentProjection.property
seed: TopologyByExample.IndependentProjection.seed
realise: TopologyByExample.IndependentProjection.realise
initial:
  - collectionwise-normal
  - finite-dimensional
  - weakly-locally-simply-connected
  - locally-injectively-path-connected
  - closed-retracts
  - meta-lindelof
  - van-douwen-d-space
  - radial
  - abelian-fundamental-group
  - shrinking
  - ~nowhere-locally-compact
  - alpha-3
  - euler-characteristic-zero
  - ~h-space
  - cardinality-less-than-2-to-c
  - ~closed-discrete-continuum
  - weight-at-most-c
  - ~strongly-locally-homogeneous
  - baire
  - semilocally-contractible
  - countable-pi-character
  - trivial-first-homology
  - cozero-complemented
  - ~finitely-many-orbits
  - torsion-free-homology
  - weakly-lindelof
  - completely-normal
  - homeomorphism-fixed-point-property
  - k1-space
  - finitely-generated-homology
  - countable-dimensional
  - compact-open-homeo-group
fixed: [11, 18, 24]
generators:
  # final choices
  - {changes: [13], lean: TopologyByExample.IndependentProjection.Generators.euler}
  - {changes: [14], lean: TopologyByExample.IndependentProjection.Generators.point}
  - {changes: [28], lean: TopologyByExample.IndependentProjection.Generators.swap}
  # polyhedra
  - {changes: [9], lean: TopologyByExample.IndependentProjection.Generators.presentation}
  - {changes: [22], lean: TopologyByExample.IndependentProjection.Generators.circleSphere}
  - {changes: [25], lean: TopologyByExample.IndependentProjection.Generators.suspendedPlane}
  - {changes: [13, 30], lean: TopologyByExample.IndependentProjection.inputs_free_homology}
  - {changes: [25, 30], lean: TopologyByExample.IndependentProjection.inputs_torsion_homology}
  # dimension
  - {changes: [2], lean: TopologyByExample.IndependentProjection.inputs_cubes}
  - {changes: [2, 31], lean: TopologyByExample.IndependentProjection.inputs_hilbertCube}
  # comb and oscillating curve
  - {changes: [4], lean: TopologyByExample.IndependentProjection.inputs_comb}
  - {changes: [4, 20], lean: TopologyByExample.IndependentProjection.inputs_warsaw}
  # two cones on a shrinking bouquet
  - {changes: [2, 20], lean: TopologyByExample.IndependentProjection.inputs_twin}
  # books of disks
  - {changes: [3, 22], lean: TopologyByExample.IndependentProjection.inputs_book_first}
  - {changes: [3, 9], lean: TopologyByExample.IndependentProjection.inputs_book_nonabelian}
  # meagre tree
  - {changes: [19], lean: TopologyByExample.IndependentProjection.inputs_meagre}
  # long rays and ordinal cone
  - {changes: [6, 7, 26], lean: TopologyByExample.IndependentProjection.inputs_long}
  - {changes: [3, 4, 20, 21], lean: TopologyByExample.IndependentProjection.inputs_loop_ends}
  - {changes: [4, 8, 21, 27], lean: TopologyByExample.IndependentProjection.inputs_ordinal_cone}
  # metric stars
  - {changes: [32], lean: TopologyByExample.IndependentProjection.inputs_metricStar}
  - {changes: [26], lean: TopologyByExample.IndependentProjection.inputs_smallMetric, axiom: ~ch}
  - {changes: [16, 26], lean: TopologyByExample.IndependentProjection.inputs_realMetric}
  - {changes: [15, 16, 17, 26], lean: TopologyByExample.IndependentProjection.inputs_largeMetric}
  # weak stars
  - {changes: [12], lean: TopologyByExample.IndependentProjection.inputs_countableStar}
  - {changes: [12, 16, 17, 26], lean: TopologyByExample.IndependentProjection.inputs_realStar}
  # compact stars
  - {changes: [23], lean: TopologyByExample.IndependentProjection.inputs_compactStar}
  - {changes: [15, 17, 23], lean: TopologyByExample.IndependentProjection.inputs_largeCompactStar}
  - {changes: [23, 27], lean: TopologyByExample.IndependentProjection.inputs_compactProduct}
  # missing tips
  - {changes: [1, 10, 27], lean: TopologyByExample.IndependentProjection.inputs_countableMissing}
  - {changes: [1, 10, 16, 23, 27], lean: TopologyByExample.IndependentProjection.inputs_realMissing}
  # filter stars
  - {changes: [23, 29], lean: TopologyByExample.IndependentProjection.inputs_cocountableFilter}
  - {changes: [8, 29], lean: TopologyByExample.IndependentProjection.inputs_ultrafilter}
  - {changes: [26, 29], lean: TopologyByExample.IndependentProjection.inputs_bands, axiom: ~ch}
  # weak trees
  - {changes: [8], lean: TopologyByExample.IndependentProjection.inputs_weak_spine}
  - {changes: [8, 19, 21], lean: TopologyByExample.IndependentProjection.inputs_weak_tree}
  # orders
  - {changes: [5], lean: TopologyByExample.IndependentProjection.inputs_order_point}
  - {changes: [5, 7], lean: TopologyByExample.IndependentProjection.inputs_order_indiscrete}
  - {changes: [5, 27], lean: TopologyByExample.IndependentProjection.inputs_order_diamond}
  - {changes: [5, 7, 10], lean: TopologyByExample.IndependentProjection.inputs_order_reverse_nat}
  - {changes: [5, 31], lean: TopologyByExample.IndependentProjection.inputs_order_ordinal}
  - {changes: [5, 15], lean: TopologyByExample.IndependentProjection.inputs_order_large}
  - {changes: [5, 6, 7, 10, 31], lean: TopologyByExample.IndependentProjection.inputs_order_reverse_ordinal}
  - {changes: [1, 2, 5, 6, 10, 16, 27], lean: TopologyByExample.IndependentProjection.inputs_order_antichain}
  # bottom extensions
  - {changes: [5, 14, 17], lean: TopologyByExample.IndependentProjection.inputs_bottomBlock}
  - {changes: [5, 17, 23], lean: TopologyByExample.IndependentProjection.inputs_bottomBlockSphere}
  - {changes: [4, 5, 14, 21], lean: TopologyByExample.IndependentProjection.inputs_bottomOrdinal}
  - {changes: [4, 5, 21, 23], lean: TopologyByExample.IndependentProjection.inputs_bottomOrdinalSphere}
  - {changes: [5, 12, 14, 17], lean: TopologyByExample.IndependentProjection.inputs_bottomStar}
  - {changes: [5, 12, 17, 23], lean: TopologyByExample.IndependentProjection.inputs_bottomStarSphere}
  - {changes: [5, 14, 15, 17], lean: TopologyByExample.IndependentProjection.inputs_bottomLines}
  - {changes: [5, 15, 17, 23], lean: TopologyByExample.IndependentProjection.inputs_bottomLinesSphere}
---
## Finite sums with a prescribed Euler characteristic

Take a finite sum of spaces with finitely many clopen subsets. If the total
rational homology is finite-dimensional, adjoining two connected components
allows us to prescribe the Euler characteristic. Choose the first component
with Euler characteristic sufficiently negative to distinguish it from all
clopen subspaces of the original sum. The second component makes up the
difference with a positive Euler characteristic. Every homeomorphism of the
enlarged sum preserves the first component. Doubling the sum then gives a
space with a fixed-point-free homeomorphism interchanging the copies.
