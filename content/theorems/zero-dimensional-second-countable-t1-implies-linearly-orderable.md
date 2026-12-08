---
name: Zero-dimensional second-countable T1 spaces are linearly orderable
kind: implication
hypotheses:
- zero-dimensional
- second-countable
- t1
conclusion: linearly-orderable
status: lean
lean: TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space is [linearly orderable](../properties/linearly-orderable.md).

## Proof

Using a countable clopen basis, construct a refining tree of clopen partitions into convex pieces whose finite branches are ordered so that every clopen neighbourhood becomes a union of order-open intervals, inducing a compatible linear order topology on the space. $\blacksquare$
