---
name: Zero-dimensional spaces are countable-dimensional
kind: implication
hypotheses:
- zero-dimensional
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.PolishSpaces.zeroDimensional_countableDimensional
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) space is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

The constant sequence $A_n = X$ covers $X$ by zero-dimensional subspaces. $\blacksquare$
