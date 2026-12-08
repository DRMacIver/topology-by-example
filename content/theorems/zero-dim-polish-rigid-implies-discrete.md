---
name: Rigid zero-dimensional Polish spaces are discrete
kind: implication
hypotheses:
- zero-dimensional
- completely-metrizable
- second-countable
- rigid
conclusion: discrete
status: lean
lean: TopologyByExample.PolishSpaces.zeroDimensional_polish_rigid_discrete
---
## Statement

Every [rigid](../properties/rigid.md), [zero-dimensional](../properties/zero-dimensional.md), [completely metrizable](../properties/completely-metrizable.md), [second-countable](../properties/second-countable.md) space is [discrete](../properties/discrete.md).

## Proof

Any zero-dimensional Polish space with at least two points admits a nontrivial autohomeomorphism: if it has two isolated points they can be swapped, and if it has a non-isolated point then either a convergent sequence of isolated points or a clopen copy of the Cantor or Baire space supports a nontrivial involution. Hence a rigid such space has at most one point and is discrete. $\blacksquare$
