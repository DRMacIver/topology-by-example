---
name: Sequence amalgamation in Katětov extensions
kind: transfer
operator: katetov-extension
clauses:
  - [~result.alpha-1, arg1.alpha-1]
  - [~result.alpha-1-5, arg1.alpha-1-5]
  - [~result.alpha-2, arg1.alpha-2]
  - [~result.alpha-3, arg1.alpha-3]
  - [~result.alpha-4, arg1.alpha-4]
status: lean
lean: TopologyByExample.KatetovExtension.of_alpha
lean_proof: >-
  ⟨TopologyByExample.KatetovExtension.of_alpha,
  TopologyByExample.KatetovExtension.of_alpha,
  TopologyByExample.KatetovExtension.of_alpha,
  TopologyByExample.KatetovExtension.of_alpha,
  TopologyByExample.KatetovExtension.of_alpha⟩
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md) of $X$
has any of the properties [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) or
[$\alpha_4$](../properties/alpha-4.md), then $X$ has that property.

## Proof

The [original copy](katetov-extension-embedding.md) is a subspace.
Each of the five properties is
[hereditary](alpha-properties-hereditary.md). $\blacksquare$
