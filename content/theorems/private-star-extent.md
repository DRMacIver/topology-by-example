---
name: 'Closed discrete sets in a private star'
kind: transfer
operator: private-star
clauses:
  - [~result.countable-extent, arg1.countable-extent]
  - [~arg1.countable-extent, result.countable-extent]
  - [~result.closed-discrete-continuum, arg1.closed-discrete-continuum]
  - [~arg1.closed-discrete-continuum, result.closed-discrete-continuum]
status: lean
lean: TopologyByExample.PrivateStar.extentTests
---
## Statement

The [private star](../operators/private-star.md) of $X$ and $X$
agree on [countable extent](../properties/countable-extent.md) and
on [having a closed discrete set of size at least the continuum](../properties/closed-discrete-continuum.md).

## Proof

The original copy of $X$ is closed.
Each leaf belongs to every neighbourhood of its owner. The root
is the only possible exception.
Apply the [closed discrete subspace criterion](closed-discrete-specialisation-cover.md). $\blacksquare$
