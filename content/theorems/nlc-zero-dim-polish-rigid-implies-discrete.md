---
name: Nowhere locally compact zero-dimensional Polish rigid spaces are discrete
kind: implication
hypotheses:
- completely-metrizable
- separable
- zero-dimensional
- nowhere-locally-compact
- rigid
conclusion: discrete
status: lean
lean: TopologyByExample.PolishSpaces.nowhereLocallyCompact_zeroDimensional_polish_rigid_discrete
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md), [separable](../properties/separable.md), [zero-dimensional](../properties/zero-dimensional.md), [nowhere locally compact](../properties/nowhere-locally-compact.md), [rigid](../properties/rigid.md) space is [discrete](../properties/discrete.md) (in fact empty).

## Proof

If nonempty, the space is homeomorphic to $\mathbb{N}^{\mathbb{N}}$, which admits nontrivial autohomeomorphisms, contradicting rigidity. Hence the space is empty and therefore discrete. $\blacksquare$
