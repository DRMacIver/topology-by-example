---
name: 'Closed discrete sets in a shared extension'
kind: transfer
operator: shared-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.countable-extent, arg1.countable-extent]
  - [~arg1.countable-extent, result.countable-extent]
  - [~result.closed-discrete-continuum, arg1.closed-discrete-continuum]
  - [~arg1.closed-discrete-continuum, result.closed-discrete-continuum]
status: lean
lean: TopologyByExample.SharedExtension.extentTests
---
## Statement

For nonempty $X$, the [shared extension](../operators/shared-extension.md) of $X$ and $X$
agree on [countable extent](../properties/countable-extent.md) and
on [having a closed discrete set of size at least the continuum](../properties/closed-discrete-continuum.md).

## Proof

The original copy of $X$ is closed.
Each private leaf belongs to every neighbourhood of its owner,
and each hub belongs to every neighbourhood of every original point.
Apply the [closed discrete subspace criterion](closed-discrete-specialisation-cover.md). $\blacksquare$
