---
name: Sign separation and cardinality
properties:
- alpha-2
- alpha-3
- alpha-4
- markov-k-rothberger
- strategically-k-menger
- strategically-k-rothberger
- hemicompact
- cardinality-at-most-2-to-c
- density-at-most-c
- baire
- dim-at-most-one
- finite-dimensional
- countable-dimensional
- cardinality-at-most-c
- f-space
- zero-set-f-space
- cozero-complemented
- locally-connected
- open-components
- strongly-zero-dimensional
order: 22
sparse:
  witnesses: certificates/sign-separation-and-cardinality/witnesses.json
  conditional_recipes:
  - recipe: sum(sum(sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), closed-ray-omega-one), countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), closed-ray-omega-one), countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(sum(acyclic-higman-order, binary-prefix), closed-ray-omega-one), countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(acyclic-higman-order, binary-prefix), closed-ray-omega-one), countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(acyclic-higman-order, binary-prefix), countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, binary-prefix), countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(binary-prefix, closed-ray-omega-one), countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, closed-ray-omega-one), countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(binary-prefix, countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(closed-extension-rigid-tree-layer, closed-ray-omega-one), countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(closed-extension-rigid-tree-layer, closed-ray-omega-one), countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(closed-extension-rigid-tree-layer, countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(closed-extension-rigid-tree-layer, countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(acyclic-higman-order, closed-ray-omega-one), countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, closed-ray-omega-one), countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(acyclic-higman-order, countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(closed-ray-omega-one, countable-scott-lattice), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(closed-ray-omega-one, countable-scott-lattice), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(countable-scott-lattice, sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(countable-scott-lattice, sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), closed-ray-omega-one), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), closed-ray-omega-one), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(sum(acyclic-higman-order, binary-prefix), closed-ray-omega-one), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(acyclic-higman-order, binary-prefix), closed-ray-omega-one), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(acyclic-higman-order, binary-prefix), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, binary-prefix), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(binary-prefix, closed-ray-omega-one), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, closed-ray-omega-one), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(binary-prefix, open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(closed-extension-rigid-tree-layer, closed-ray-omega-one), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(closed-extension-rigid-tree-layer, closed-ray-omega-one), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(closed-extension-rigid-tree-layer, open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(closed-extension-rigid-tree-layer, open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(acyclic-higman-order, closed-ray-omega-one), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, closed-ray-omega-one), open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(acyclic-higman-order, open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(closed-ray-omega-one, open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(closed-ray-omega-one, open-extension(closed-extension(labelled-almost-disjoint-space))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(open-extension(closed-extension(labelled-almost-disjoint-space)), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(open-extension(closed-extension(labelled-almost-disjoint-space)), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), closed-ray-omega-one), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), closed-ray-omega-one), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(sum(acyclic-higman-order, binary-prefix), closed-ray-omega-one), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(acyclic-higman-order, binary-prefix), closed-ray-omega-one), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(acyclic-higman-order, binary-prefix), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, binary-prefix), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(binary-prefix, closed-ray-omega-one), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, closed-ray-omega-one), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(binary-prefix, open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(closed-extension-rigid-tree-layer, closed-ray-omega-one), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(closed-extension-rigid-tree-layer, closed-ray-omega-one), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(closed-extension-rigid-tree-layer, open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(closed-extension-rigid-tree-layer, open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(acyclic-higman-order, closed-ray-omega-one), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, closed-ray-omega-one), open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(acyclic-higman-order, open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(closed-ray-omega-one, open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(closed-ray-omega-one, open-extension(closed-extension(increasing-word-tree))), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(open-extension(closed-extension(increasing-word-tree)), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(open-extension(closed-extension(increasing-word-tree)), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), closed-ray-omega-one), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), closed-ray-omega-one), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, closed-extension-rigid-tree-layer), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(binary-prefix, closed-extension-rigid-tree-layer), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(sum(acyclic-higman-order, binary-prefix), closed-ray-omega-one), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, binary-prefix), closed-ray-omega-one), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, binary-prefix), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(acyclic-higman-order, binary-prefix), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(binary-prefix, closed-ray-omega-one), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(binary-prefix, closed-ray-omega-one), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(binary-prefix, sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(binary-prefix, sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(closed-extension-rigid-tree-layer, closed-ray-omega-one), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(closed-extension-rigid-tree-layer, closed-ray-omega-one), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(closed-extension-rigid-tree-layer, sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(closed-extension-rigid-tree-layer, sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(sum(acyclic-higman-order, closed-ray-omega-one), sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(acyclic-higman-order, closed-ray-omega-one), sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(acyclic-higman-order, sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(acyclic-higman-order, sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sum(closed-ray-omega-one, sign-limit-tracks), single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(closed-ray-omega-one, sign-limit-tracks)
    axioms: [continuum-power-aleph-one]
  - recipe: sum(sign-limit-tracks, single-ultrafilter)
    axioms: [continuum-power-aleph-one]
  - recipe: sign-limit-tracks
    axioms: [continuum-power-aleph-one]
---
Of the combinations of these twenty properties, $15{,}648$ occur in ZFC.
Each of a further 96 occurs if and only if
[$2^{\aleph_1}=\mathfrak c$](../axioms/continuum-power-aleph-one.md).
No others occur.

The 96 combinations have a common feature. They require a space of
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
satisfying the [zero-set F-space condition](../properties/zero-set-f-space.md)
but lacking [strong zero-dimensionality](../properties/strongly-zero-dimensional.md).
The [lower bound on its size](../theorems/zero-set-f-space-below-power-aleph-one-strongly-zero-dimensional.md)
forces the equality of powers. Conversely, the
[ultrafilter tracks with sign separation](../spaces/sign-limit-tracks/index.md)
have [exactly $2^{\aleph_1}$ points](../spaces/sign-limit-tracks/results/cardinality.md).
They form a connected space with a nonconstant continuous real function.
No clopen set separates two of its nonempty fibres.

In these 96 combinations the [F-space condition](../properties/f-space.md)
holds, while [cozero complementation](../properties/cozero-complemented.md)
and [local connectedness](../properties/locally-connected.md) fail.
The bounds on [cardinality by $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md)
and on [density by $\mathfrak c$](../properties/density-at-most-c.md) follow from
the size bound. The second player has no winning strategy in the
[$k$-Menger game](../properties/strategically-k-menger.md).
This rules out a [winning strategy](../properties/strategically-k-rothberger.md)
in the $k$-Rothberger game and hence a
[Markov strategy](../properties/markov-k-rothberger.md) there, or equivalently
[hemicompactness](../properties/hemicompact.md).

It remains to make the following choices.

* The implications from [$\alpha_2$](../properties/alpha-2.md) to
  [$\alpha_3$](../properties/alpha-3.md) to
  [$\alpha_4$](../properties/alpha-4.md) allow four possibilities.
* The [covering dimension](../properties/dim-at-most-one.md) can be at
  most one, [finite](../properties/finite-dimensional.md) and greater
  than one, or infinite.
* [Countable dimensionality](../properties/countable-dimensional.md),
  the [Baire property](../properties/baire.md) and
  [openness of components](../properties/open-components.md) each allow
  two choices.

Taking [disjoint sums](../operators/sum.md) with the ultrafilter tracks
realises all $4\cdot3\cdot2^3=96$ choices under the equality of powers.
