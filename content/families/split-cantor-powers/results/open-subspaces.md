---
name: 'Countable dense homogeneity of open subsets'
when: [countable]
status: lean
lean: TopologyByExample.SplitPower.SplitSet.open_cdh
order: 14
---
## Statement

Every open subspace of a countable power $X^I$ is separable
and countable dense homogeneous.

## Proof

Let $W$ be open in the power. Intersect a
[countable dense set](separability.md) with $W$ for separability.
Given countable dense subsets of $W$, apply the
[matching theorem](../../../theorems/split-powers-matching.md)
using the [base digits and split bits](matching.md) and allowing
all pairs. The resulting ambient homeomorphism fixes every point
outside $W$, so restricts to the required homeomorphism of $W$. $\blacksquare$
