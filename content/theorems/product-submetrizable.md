---
name: A product of nonempty spaces is submetrizable iff both factors are
kind: transfer
operator: product
clauses:
  - [~arg1.submetrizable, ~arg2.submetrizable, result.submetrizable]
  - [~result.submetrizable, arg1.submetrizable]
  - [~result.submetrizable, arg2.submetrizable]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.SampleTrivialResolutions.submetrizableSpace_prod
lean_proof: >-
  ⟨fun h1 h2 ↦ @TopologyByExample.SampleTrivialResolutions.submetrizableSpace_prod _ _ _ _ h1 h2,
  fun h ↦ @TopologyByExample.SampleTrivialResolutions.submetrizableSpace_of_prod_left _ _ _ _ _ h,
  fun h ↦ @TopologyByExample.SampleTrivialResolutions.submetrizableSpace_of_prod_right _ _ _ _ _ h⟩
---
## Statement

The [product](../operators/product.md) $X \times Y$ of nonempty spaces is [submetrizable](../properties/submetrizable.md) if and only if both $X$ and $Y$ are submetrizable.

## Proof

If $X$ and $Y$ admit coarser metrizable topologies $\tau_X$ and $\tau_Y$, then the product topology $\tau_X \times \tau_Y$ is a coarser metrizable topology on $X \times Y$. Conversely, if $X \times Y$ admits a coarser metrizable topology $\tau$ and $y_0 \in Y$, the embedding $x \mapsto (x, y_0)$ induces a coarser metrizable topology on $X$, and symmetrically for $Y$. $\blacksquare$
