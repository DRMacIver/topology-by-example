---
name: Connectedness under separation and covering conditions
properties:
- t0
- t1
- t2
- urysohn
- functionally-hausdorff
- regular
- completely-regular
- normal
- completely-normal
- perfectly-normal
- connected
- path-connected
- arc-connected
- locally-connected
- locally-path-connected
- locally-arc-connected
- biconnected
- has-dispersion-point
- strongly-connected
- totally-path-disconnected
- totally-disconnected
- totally-separated
- zero-dimensional
- scattered
- discrete
- metrizable
- completely-metrizable
- countably-metacompact
order: 7
sparse:
  certificate: certificates/connectedness-separation-covering/manifest.json
  allow_unresolved: true
  conditional_recipes:
  - recipe: nyikos-diamond-dowker
    axioms:
    - diamond
  - recipe: sum(dieudonne-plank, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(double-pointed-reals, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(erdos-norm-extension, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(erdos-space, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(mysior-plane, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(nyikos-diamond-dowker, odd-even)
    axioms:
    - diamond
  - recipe: sum(nyikos-diamond-dowker, plane)
    axioms:
    - diamond
  - recipe: sum(nyikos-diamond-dowker, pseudo-arc)
    axioms:
    - diamond
  - recipe: sum(nyikos-diamond-dowker, rationals)
    axioms:
    - diamond
  - recipe: compact-suslin-interval
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-line, suslin-line)
    axioms:
    - binary-souslin-tree
  - recipe: suslin-cantor-cone
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(compact-suslin-interval)
    axioms:
    - binary-souslin-tree
  - recipe: good-dowker-manifold
    axioms:
    - club-guessing-star
  - recipe: indiscrete-loop-blowup(good-dowker-manifold)
    axioms:
    - club-guessing-star
  - recipe: indiscrete-tail-blowup(good-dowker-manifold)
    axioms:
    - club-guessing-star
  - recipe: product(good-dowker-manifold, indiscrete-pair)
    axioms:
    - club-guessing-star
  - recipe: sum(deleted-integer, good-dowker-manifold)
    axioms:
    - club-guessing-star
  - recipe: sum(good-dowker-manifold, long-circle)
    axioms:
    - club-guessing-star
  - recipe: sum(good-dowker-manifold, odd-even)
    axioms:
    - club-guessing-star
  - recipe: sum(good-dowker-manifold, plane)
    axioms:
    - club-guessing-star
  - recipe: sum(product(good-dowker-manifold, indiscrete-reals), closed-long-ray)
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, alexandroff-square)
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, arcless-hereditarily-decomposable-continuum)
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, attached-dispersion-fan)
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, bernstein-connected-set)
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, closed-extension(closed-ray-bounded-rationals))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, closed-extension(open-extension(doubled-discrete-reals)))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, cone-lexicographic-square)
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, indiscrete-loop-blowup(attached-dispersion-fan))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, indiscrete-loop-blowup(closed-long-ray))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, indiscrete-loop-blowup(integer-broom))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, indiscrete-loop-blowup(long-circle))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, indiscrete-loop-blowup(open-extension(interlocking-interval)))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, indiscrete-loop-blowup(open-extension(product(closed-infinite-broom,
      indiscrete-reals))))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, indiscrete-loop-blowup(open-extension(product(gao-space,
      indiscrete-reals))))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, indiscrete-loop-blowup(open-extension(sum(open-extension(kirch-space),
      odd-even))))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, indiscrete-tail-blowup(alexandroff-square))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, indiscrete-tail-blowup(cone-lexicographic-square))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, integer-broom)
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, open-extension(alexandroff-square))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, open-extension(butterfly-space))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, open-extension(cofinite-naturals))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, open-extension(cone-lexicographic-square))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, open-extension(countable-power(double-pointed-reals)))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, wedge(closed-ray-bounded-rationals, bernstein-connected-set))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, wedge(indiscrete-loop-blowup(closed-long-ray),
      arcless-hereditarily-decomposable-continuum))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, wedge(indiscrete-loop-blowup(long-circle),
      uniform-cone(sum(double-arrow, arcless-hereditarily-decomposable-continuum))))
    axioms:
    - club-guessing-star
  - recipe: wedge(good-dowker-manifold, wedge(indiscrete-pair-open-extension, bernstein-connected-set))
    axioms:
    - club-guessing-star
lean:
  module: TopologyByExample.Slices.ConnectednessSeparationCovering.StudyClassification
  correctness: TopologyByExample.Slices.ConnectednessSeparationCovering.Classification.classify_correct
  coverage: TopologyByExample.Slices.ConnectednessSeparationCovering.Classification.topology_cover
  bounds: TopologyByExample.Slices.ConnectednessSeparationCovering.Classification.bounds
---
This study considers twenty-eight properties together, organised into five groups:

- ten separation properties: [T₀](../properties/t0.md), [T₁](../properties/t1.md),
  [Hausdorff](../properties/t2.md), [Urysohn](../properties/urysohn.md),
  [functionally Hausdorff](../properties/functionally-hausdorff.md),
  [regular](../properties/regular.md), [completely regular](../properties/completely-regular.md),
  [normal](../properties/normal.md), [completely normal](../properties/completely-normal.md) and
  [perfectly normal](../properties/perfectly-normal.md);
- six global and local connectedness properties: [connected](../properties/connected.md),
  [path connected](../properties/path-connected.md), [arc connected](../properties/arc-connected.md),
  [locally connected](../properties/locally-connected.md),
  [locally path connected](../properties/locally-path-connected.md) and
  [locally arc connected](../properties/locally-arc-connected.md);
- three stronger forms of connectedness: [biconnected](../properties/biconnected.md),
  [having a dispersion point](../properties/has-dispersion-point.md) and
  [strongly connected](../properties/strongly-connected.md);
- six disconnectedness and discreteness properties:
  [totally path disconnected](../properties/totally-path-disconnected.md),
  [totally disconnected](../properties/totally-disconnected.md),
  [totally separated](../properties/totally-separated.md),
  [zero-dimensional](../properties/zero-dimensional.md), [scattered](../properties/scattered.md)
  and [discrete](../properties/discrete.md);
- three metrizability and covering properties: [metrizable](../properties/metrizable.md),
  [completely metrizable](../properties/completely-metrizable.md) and
  [countably metacompact](../properties/countably-metacompact.md).

Connectedness and disconnectedness can behave very differently even under strong separation or
covering hypotheses. The study investigates which of the $2^{28} = 268\,435\,456$ combinations
of these twenty-eight properties occur in a topological space.

## Implications and the candidate cover

Beyond the hierarchies within each group, many theorems link properties across groups.
Separation axioms sharpen connectedness and constrain biconnected spaces:
[Hausdorff path connected spaces are arc connected](../theorems/hausdorff-path-connected-implies-arc-connected.md),
[Hausdorff locally path connected spaces are locally arc connected](../theorems/hausdorff-locally-path-connected-implies-locally-arc-connected.md),
[Hausdorff biconnected spaces are totally path disconnected](../theorems/biconnected-t2-implies-totally-path-disconnected.md)
and
[T₁ spaces with a dispersion point are totally path disconnected](../theorems/t1-dispersion-point-implies-totally-path-disconnected.md).
Local structure also interacts strongly with biconnectedness and disconnectedness:
[locally connected biconnected spaces are strongly connected](../theorems/biconnected-locally-connected-implies-strongly-connected.md),
[path connected biconnected spaces are strongly connected](../theorems/biconnected-path-connected-implies-strongly-connected.md)
and
[locally arc connected biconnected spaces are discrete](../theorems/biconnected-locally-arc-connected-implies-discrete.md);
likewise,
[connected, totally disconnected spaces are discrete](../theorems/connected-totally-disconnected-implies-discrete.md),
[locally connected, totally disconnected spaces are discrete](../theorems/locally-connected-totally-disconnected-implies-discrete.md)
and
[totally path disconnected, locally path connected spaces are discrete](../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md).
Metrizability and covering conditions impose further constraints:
[completely metrizable locally connected spaces are locally path connected](../theorems/completely-metrizable-locally-connected-implies-locally-path-connected.md),
[scattered metrizable spaces are completely metrizable](../theorems/scattered-metrizable-implies-completely-metrizable.md)
and [zero-dimensional](../theorems/scattered-metrizable-implies-zero-dimensional.md),
and every perfectly normal space is countably metacompact, since
[perfectly normal spaces are countably paracompact](../theorems/perfectly-normal-implies-countably-paracompact.md)
and
[countably paracompact spaces are countably metacompact](../theorems/countably-paracompact-implies-countably-metacompact.md).
Since [metrizable spaces are perfectly normal](../theorems/metrizable-implies-perfectly-normal.md),
every metrizable space is countably metacompact as well.

Together, the implications among these properties rule out 268,434,421 of the 268,435,456
combinations, leaving a cover of 1035 candidate combinations. Every topological space has one of
these 1035 combinations. Belonging to this candidate cover is necessary for a combination to occur,
but not by itself sufficient: a candidate combination may still be impossible, or may require
axioms beyond ZFC.

## Examples and conditional results

Unlike the smaller studies, no single binary operation preserves all twenty-eight properties:
for example, a [disjoint sum](../operators/sum.md) of two nonempty spaces is
[never connected](../theorems/sum-not-connected.md). The examples below are therefore built from
individual spaces by several constructions, including [disjoint sums](../operators/sum.md),
[binary products](../operators/product.md), [open extensions](../operators/open-extension.md),
[closed extensions](../operators/closed-extension.md),
[countable powers](../operators/countable-power.md),
[one-point compactifications](../operators/one-point-compactification.md),
[uniform-height cones](../operators/uniform-cone.md),
[pathless cones](../operators/pathless-cone.md),
[closed-point wedge sums](../operators/wedge.md),
[indiscrete tail blow-ups](../operators/indiscrete-tail-blowup.md) and
[indiscrete loop blow-ups](../operators/indiscrete-loop-blowup.md). Each example realises its indicated
combination exactly, including every stated failure.

In ZFC, 573 of the 1035 candidate combinations are realised by the examples listed below. The
number of combinations occurring in ZFC therefore lies between 573 and 1035.

Fifty further candidate combinations are realised under additional set-theoretic assumptions:

- ten under [the diamond principle](../axioms/diamond.md) $\diamondsuit$, built from
  [Nyikos's diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md) (which is completely
  normal, zero-dimensional and scattered, yet not countably metacompact) and its disjoint sums
  with ZFC spaces;
- four under [the existence of a normal binary Souslin tree](../axioms/binary-souslin-tree.md),
  built from [a nowhere-separable Suslin line](../spaces/suslin-line/index.md) and
  [the Cantor cone with Suslin height](../spaces/suslin-cantor-cone/index.md) (which are
  perfectly normal, connected and totally path disconnected), together with disjoint sums and
  uniform-height cones formed from them;
- thirty-six under [club guessing with cofinal intersections](../axioms/club-guessing-star.md)
  $\clubsuit^*$, built from [Good's Dowker manifold](../spaces/good-dowker-manifold/index.md)
  (which is normal, arc connected and locally arc connected, yet neither completely normal nor
  countably metacompact) together with disjoint sums, binary products, closed-point wedge sums
  and indiscrete blow-ups formed with ZFC spaces.

Each conditional example below states the additional assumption it uses. Such examples do not
establish existence in ZFC or independence from ZFC.

## Status of the classification

This classification is incomplete. Apart from the 573 combinations realised in ZFC and the 50
realised conditionally, 412 candidate combinations have neither an example nor an impossibility
proof here. A remaining candidate combination records a gap in this collection; it does not assert
that the combination is impossible or that the question is open in the literature.
