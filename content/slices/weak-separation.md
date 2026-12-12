---
name: Weak separation and compact subsets
properties:
- t1
- unique-sequential-limits
- kc-space
- kc-square
- t2
- compact
- countably-compact
- anticompact
- locally-compact
- coherent
- sequential
- frechet-urysohn
- first-countable
- sequentially-discrete
- countable-tightness
order: 14
sparse:
  certificate: certificates/weak-separation/manifest.json
  allow_unresolved: true
  conditional_recipes:
  - recipe: sum(appert-space, double-fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(appert-space, co-punctured-fedorchuk)
    axioms: [diamond]
  - recipe: sum(plane, double-fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(discrete-reals, double-fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(plane, co-punctured-fedorchuk)
    axioms: [diamond]
  - recipe: sum(discrete-reals, co-punctured-fedorchuk)
    axioms: [diamond]
  - recipe: sum(tight-novak, double-fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(tight-novak, co-punctured-fedorchuk)
    axioms: [diamond]
  - recipe: sum(long-ray, double-fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(punctured-fedorchuk, double-fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(long-ray, co-punctured-fedorchuk)
    axioms: [diamond]
  - recipe: sum(punctured-fedorchuk, co-punctured-fedorchuk)
    axioms: [diamond]
  - recipe: sum(fedorchuk-spine, double-fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(fedorchuk-spine, co-punctured-fedorchuk)
    axioms: [diamond]
  - recipe: sum(torus, double-fedorchuk-compactum)
    axioms: [diamond]
  - recipe: double-fedorchuk-compactum
    axioms: [diamond]
  - recipe: sum(torus, co-punctured-fedorchuk)
    axioms: [diamond]
  - recipe: co-punctured-fedorchuk
    axioms: [diamond]
  - recipe: sum(appert-space, fedorchuk-spine)
    axioms: [diamond]
  - recipe: sum(tight-novak, fedorchuk-spine)
    axioms: [diamond]
  - recipe: fedorchuk-spine
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, free-ultrafilter-topology)
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, double-tight-novak)
    axioms: [diamond]
  - recipe: sum(appert-space, fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(plane, fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(discrete-reals, fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(tight-novak, fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(torus, punctured-fedorchuk)
    axioms: [diamond]
  - recipe: punctured-fedorchuk
    axioms: [diamond]
  - recipe: sum(torus, fedorchuk-compactum)
    axioms: [diamond]
  - recipe: fedorchuk-compactum
    axioms: [diamond]
lean:
  module: TopologyByExample.Slices.WeakSeparation.StudyClassification
  correctness: TopologyByExample.Slices.WeakSeparation.Classification.classify_correct
  coverage: TopologyByExample.Slices.WeakSeparation.Classification.topology_cover
  bounds: TopologyByExample.Slices.WeakSeparation.Classification.bounds
---
Sequential limits can be unique even when two points have no disjoint
neighbourhoods. In the [closed ordinal interval with its endpoint doubled](../spaces/omega-one-plus-one-doubled-endpoint/index.md),
the two endpoints lie in the closure of the countable ordinals, yet no
sequence of countable ordinals converges to either endpoint. Each copy of the
closed interval is compact and fails to be closed.

In a [sequential](../properties/sequential.md) space this combination is
[impossible](../theorems/sequential-unique-sequential-limits-implies-kc.md).
Uniqueness of limits forces every compact subset to be closed. Even then
the space need not be Hausdorff, as [Van Douwen’s space](../spaces/van-douwen-space/index.md)
shows. Its diagonal is a compact subset of the square that fails to be closed.

The [KC square property](../properties/kc-square.md) rules out this last
obstruction. It forces a [compact space to be Hausdorff](../theorems/compact-kc-square-implies-t2.md),
but still allows the [cocountable reals](../spaces/cocountable-reals/index.md),
where every two nonempty open sets intersect.
