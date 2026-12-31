---
name: 'A locally countable space with more than $\aleph_1$ points has a discrete subset of full cardinality'
kind: general
concerns: {properties: [locally-countable, countable-spread]}
status: lean
lean: TopologyByExample.Independence.discrete_of_locally_countable
---
## Statement

Every [locally countable](../properties/locally-countable.md) space
$X$ of size greater than $\aleph_1$ contains a discrete subset of
cardinality $|X|$.

## Proof

Assign to each point a countable neighbourhood. Apply
[Hajnal’s free set theorem](hajnal-free-set.md) with $\kappa=\aleph_1$.
Each point of the resulting free set is isolated in that set by its
assigned neighbourhood. $\blacksquare$
