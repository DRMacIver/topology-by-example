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
  - recipe: sum(double-pointed-reals, nyikos-diamond-dowker)
    axioms: &id001
    - diamond
  - recipe: sum(nyikos-diamond-dowker, odd-even)
    axioms: *id001
  - recipe: sum(misra-e0, nyikos-diamond-dowker)
    axioms: *id001
  - recipe: sum(nyikos-diamond-dowker, thomas-corkscrew)
    axioms: *id001
  - recipe: sum(nyikos-diamond-dowker, rational-extension-plane)
    axioms: *id001
  - recipe: sum(misra-subspace, nyikos-diamond-dowker)
    axioms: *id001
  - recipe: sum(mysior-space, nyikos-diamond-dowker)
    axioms: *id001
  - recipe: sum(mysior-plane, nyikos-diamond-dowker)
    axioms: *id001
  - recipe: sum(dieudonne-plank, nyikos-diamond-dowker)
    axioms: *id001
  - recipe: sum(nyikos-diamond-dowker, plane)
    axioms: *id001
  - recipe: sum(nyikos-diamond-dowker, pseudo-arc)
    axioms: *id001
  - recipe: sum(erdos-norm-extension, nyikos-diamond-dowker)
    axioms: *id001
  - recipe: sum(erdos-space, nyikos-diamond-dowker)
    axioms: *id001
  - recipe: sum(nyikos-diamond-dowker, rationals)
    axioms: *id001
  - recipe: nyikos-diamond-dowker
    axioms: *id001
  - recipe: sum(suslin-line, suslin-line)
    axioms: &id002
    - binary-souslin-tree
  - recipe: suslin-cantor-cone
    axioms: *id002
  - recipe: suslin-line
    axioms: *id002
  - recipe: sum(product(good-dowker-manifold, indiscrete-reals), closed-long-ray)
    axioms: &id003
    - club-guessing-star
  - recipe: sum(good-dowker-manifold, odd-even)
    axioms: *id003
  - recipe: sum(deleted-integer, good-dowker-manifold)
    axioms: *id003
  - recipe: product(good-dowker-manifold, indiscrete-pair)
    axioms: *id003
  - recipe: sum(good-dowker-manifold, long-circle)
    axioms: *id003
  - recipe: sum(good-dowker-manifold, plane)
    axioms: *id003
  - recipe: good-dowker-manifold
    axioms: *id003
  - recipe: product(compact-suslin-interval, unit-interval)
    axioms: [binary-souslin-tree]
  - recipe: product(compact-suslin-interval, closed-topologists-sine-curve)
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(compact-suslin-interval)
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(suslin-cantor-cone)
    axioms: [binary-souslin-tree]
  - recipe: product(uniform-cone(compact-suslin-interval), indiscrete-pair)
    axioms: [binary-souslin-tree]
lean:
  module: TopologyByExample.Slices.ConnectednessSeparationCovering.StudyClassification
  correctness: TopologyByExample.Slices.ConnectednessSeparationCovering.Classification.classify_correct
  coverage: TopologyByExample.Slices.ConnectednessSeparationCovering.Classification.topology_cover
  bounds: TopologyByExample.Slices.ConnectednessSeparationCovering.Classification.bounds
---
Connectedness can behave very differently in spaces satisfying the same separation
axioms. This study compares connectedness, path and arc connectedness and their
local forms with separation axioms, metrizability and countable metacompactness.
It also includes biconnectedness, dispersion points, scatteredness and several
forms of disconnectedness.

The implications among these properties leave a finite collection of possible
combinations. Every space has one of those combinations, but this condition
alone does not give an example. The examples below realise their indicated
properties exactly, including every stated failure.

The classification is incomplete. Examples obtained under additional
set-theoretic assumptions state those assumptions explicitly. A remaining
combination without an example or impossibility proof records a gap in this
collection; it does not assert that the question is open in the literature.
