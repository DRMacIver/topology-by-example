---
name: 'Other properties: countability, compactness, separation, and connectedness'
properties:
- t0
- t1
- t2
- urysohn
- regular
- completely-regular
- normal
- completely-normal
- perfectly-normal
- connected
- path-connected
- locally-connected
- locally-path-connected
- totally-disconnected
- totally-separated
- zero-dimensional
- first-countable
- second-countable
- separable
- lindelof
- metrizable
- compact
- sigma-compact
- countably-compact
- sequentially-compact
- weakly-locally-compact
order: 8
sparse:
  certificate: certificates/other-properties/manifest.json
  allow_unresolved: true
  conditional_recipes:
  - recipe: compact-suslin-interval
    axioms:
    - binary-souslin-tree
  - recipe: franklin-rajagopalan-power
    axioms:
    - tower-number-aleph-one
  - recipe: indiscrete-loop-blowup(compact-suslin-interval)
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: indiscrete-loop-blowup(product(suslin-cantor-cone, discrete-naturals))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(sum(erdos-norm-extension, nyikos-diamond-dowker))
    axioms:
    - diamond
  - recipe: indiscrete-loop-blowup(suslin-cantor-cone)
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(suslin-line)
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(todorcevic-strong-s-space)
    axioms:
    - bounding-number-aleph-one
  - recipe: indiscrete-loop-blowup(uniform-cone(compact-suslin-interval))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(uniform-cone(franklin-rajagopalan-power))
    axioms:
    - tower-number-aleph-one
  - recipe: indiscrete-loop-blowup(uniform-cone(suslin-cantor-cone))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(uniform-cone(suslin-line))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(uniform-cone(todorcevic-strong-s-space))
    axioms:
    - bounding-number-aleph-one
  - recipe: indiscrete-loop-blowup(wedge(suslin-line, arcless-hereditarily-decomposable-continuum))
    axioms:
    - binary-souslin-tree
  - recipe: nyikos-diamond-dowker
    axioms:
    - diamond
  - recipe: product(compact-suslin-interval, discrete-naturals)
    axioms:
    - binary-souslin-tree
  - recipe: product(nyikos-diamond-dowker, indiscrete-pair)
    axioms:
    - diamond
  - recipe: product(sum(nyikos-diamond-dowker, rationals), indiscrete-pair)
    axioms:
    - diamond
  - recipe: product(suslin-cantor-cone, discrete-naturals)
    axioms:
    - binary-souslin-tree
  - recipe: product(todorcevic-strong-s-space, indiscrete-pair)
    axioms:
    - bounding-number-aleph-one
  - recipe: product(uniform-cone(suslin-line), discrete-naturals)
    axioms:
    - binary-souslin-tree
  - recipe: product(uniform-cone(todorcevic-strong-s-space), discrete-naturals)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(compact-suslin-interval, compact-suslin-interval)
    axioms:
    - binary-souslin-tree
  - recipe: sum(compact-suslin-interval, indiscrete-pair)
    axioms:
    - binary-souslin-tree
  - recipe: sum(erdos-norm-extension, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(erdos-space, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(franklin-rajagopalan-power, indiscrete-pair)
    axioms:
    - tower-number-aleph-one
  - recipe: sum(nyikos-diamond-dowker, plane)
    axioms:
    - diamond
  - recipe: sum(nyikos-diamond-dowker, rationals)
    axioms:
    - diamond
  - recipe: sum(sum(erdos-norm-extension, nyikos-diamond-dowker), unit-interval)
    axioms:
    - diamond
  - recipe: sum(suslin-cantor-cone, indiscrete-pair)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-cantor-cone, unit-interval)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-line, indiscrete-pair)
    axioms:
    - binary-souslin-tree
  - recipe: sum(todorcevic-strong-s-space, unit-interval)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(uniform-cone(franklin-rajagopalan-power), indiscrete-pair)
    axioms:
    - tower-number-aleph-one
  - recipe: sum(uniform-cone(franklin-rajagopalan-power), sierpinski-space)
    axioms:
    - tower-number-aleph-one
  - recipe: sum(uniform-cone(franklin-rajagopalan-power), unit-interval)
    axioms:
    - tower-number-aleph-one
  - recipe: sum(uniform-cone(suslin-line), indiscrete-pair)
    axioms:
    - binary-souslin-tree
  - recipe: sum(uniform-cone(suslin-line), sierpinski-space)
    axioms:
    - binary-souslin-tree
  - recipe: sum(uniform-cone(todorcevic-strong-s-space), indiscrete-pair)
    axioms:
    - bounding-number-aleph-one
  - recipe: suslin-cantor-cone
    axioms:
    - binary-souslin-tree
  - recipe: suslin-line
    axioms:
    - binary-souslin-tree
  - recipe: todorcevic-strong-s-space
    axioms:
    - bounding-number-aleph-one
  - recipe: uniform-cone(compact-suslin-interval)
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(franklin-rajagopalan-power)
    axioms:
    - tower-number-aleph-one
  - recipe: uniform-cone(product(suslin-cantor-cone, discrete-naturals))
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(suslin-cantor-cone)
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(suslin-line)
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(todorcevic-strong-s-space)
    axioms:
    - bounding-number-aleph-one
  - recipe: wedge(suslin-line, arcless-hereditarily-decomposable-continuum)
    axioms:
    - binary-souslin-tree
lean:
  module: TopologyByExample.Slices.OtherProperties.StudyClassification
  correctness: TopologyByExample.Slices.OtherProperties.Classification.classify_correct
  coverage: TopologyByExample.Slices.OtherProperties.Classification.topology_cover
  bounds: TopologyByExample.Slices.OtherProperties.Classification.bounds
---
This work-in-progress collection considers twenty-six properties together, organised into four groups:

- nine separation properties: [T₀](../properties/t0.md), [T₁](../properties/t1.md),
  [Hausdorff](../properties/t2.md), [Urysohn](../properties/urysohn.md),
  [regular](../properties/regular.md), [completely regular](../properties/completely-regular.md),
  [normal](../properties/normal.md), [completely normal](../properties/completely-normal.md) and
  [perfectly normal](../properties/perfectly-normal.md);
- seven connectedness and disconnectedness properties: [connected](../properties/connected.md),
  [path connected](../properties/path-connected.md), [locally connected](../properties/locally-connected.md),
  [locally path connected](../properties/locally-path-connected.md),
  [totally disconnected](../properties/totally-disconnected.md),
  [totally separated](../properties/totally-separated.md) and
  [zero-dimensional](../properties/zero-dimensional.md);
- five countability and metrizability properties:
  [first countable](../properties/first-countable.md),
  [second countable](../properties/second-countable.md),
  [separable](../properties/separable.md), [Lindelöf](../properties/lindelof.md) and
  [metrizable](../properties/metrizable.md);
- five compactness properties: [compact](../properties/compact.md),
  [σ-compact](../properties/sigma-compact.md),
  [countably compact](../properties/countably-compact.md),
  [sequentially compact](../properties/sequentially-compact.md) and
  [weakly locally compact](../properties/weakly-locally-compact.md).

Out of the $2^{26} = 67,108,864$ true/false assignments to these twenty-six properties,
implications between them rule out all but 5,245 candidate combinations.

## Examples in ZFC and conditional examples

In ZFC, 3,073 of the 5,245 candidate combinations are realised by the examples listed below,
built from individual spaces using [disjoint sums](../operators/sum.md),
[products](../operators/product.md), [closed-point wedge sums](../operators/wedge.md),
[uniform-height cones](../operators/uniform-cone.md),
[indiscrete loop blow-ups](../operators/indiscrete-loop-blowup.md),
[indiscrete tail blow-ups](../operators/indiscrete-tail-blowup.md),
[open extensions](../operators/open-extension.md),
[closed extensions](../operators/closed-extension.md),
[one-point compactifications](../operators/one-point-compactification.md) and
[countable powers](../operators/countable-power.md).

Fifty-one further candidate combinations are realised under additional set-theoretic assumptions:

- twenty-six under [the existence of a normal binary Souslin tree](../axioms/binary-souslin-tree.md);
- ten under [the diamond principle](../axioms/diamond.md) $\diamondsuit$;
- eight under [$\mathfrak{b} = \aleph_1$](../axioms/bounding-number-aleph-one.md);
- seven under [$\mathfrak{t} = \aleph_1$](../axioms/tower-number-aleph-one.md), including
  examples bearing on [Nyikos's Problem 1](../problems/nyikos-problem-1.md).

Each conditional example states the additional assumption it uses; such examples do not establish
existence in ZFC or independence from ZFC.

## Status of the classification

This is a work-in-progress partial classification: 3,073 of the 5,245 candidate combinations are
realised in ZFC, 51 further combinations are realised under explicit additional set-theoretic
assumptions, and 2,121 candidate combinations remain unresolved. An unresolved candidate records
only the absence of an example or refutation here, not an open problem in the literature.
