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
  - recipe: sum(suslin-cantor-cone, continuum-cube)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-cantor-cone, helly-space)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-cantor-cone, torus)
    axioms:
    - binary-souslin-tree
  - recipe: suslin-cantor-cone
    axioms:
    - binary-souslin-tree
  - recipe: wedge(suslin-cantor-cone, continuum-cube)
    axioms:
    - binary-souslin-tree
  - recipe: wedge(suslin-cantor-cone, helly-space)
    axioms:
    - binary-souslin-tree
  - recipe: filippov-disk
    axioms:
    - ch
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
restrict every compact Hausdorff space to a cover of 912 candidate combinations.

## Examples in ZFC

In ZFC, 123 of the 912 candidate combinations are currently realised by the examples listed below,
built from individual compact Hausdorff spaces using [disjoint sums](../operators/sum.md),
[products](../operators/product.md), [closed-point wedge sums](../operators/wedge.md),
[uniform-height cones](../operators/uniform-cone.md), and
[countable powers](../operators/countable-power.md).

## Conditional examples

Nine further candidate combinations are realised under additional set-theoretic assumptions:

- eight under [the existence of a normal binary Souslin tree](../axioms/binary-souslin-tree.md),
  built from the [compact Suslin interval](../spaces/compact-suslin-interval/index.md) and the
  [Cantor cone with Suslin height](../spaces/suslin-cantor-cone/index.md);
- one under [the continuum hypothesis](../axioms/ch.md), realised by
  [Filippov’s blown-up disk](../spaces/filippov-disk/index.md).

## Status of the classification

This is a work-in-progress partial classification: 123 of the 912 candidate combinations are
realised in ZFC, 9 are realised conditionally under explicit additional set-theoretic assumptions,
and 780 candidate combinations remain unresolved. An unresolved candidate records only the absence
of an example or refutation here, not an open problem in the literature.
