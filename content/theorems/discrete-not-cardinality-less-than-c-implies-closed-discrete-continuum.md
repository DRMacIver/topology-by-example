---
name: 'Discrete spaces of size at least continuum contain a closed discrete set of size continuum'
kind: implication
hypotheses: [discrete, ~cardinality-less-than-c]
conclusion: closed-discrete-continuum
status: lean
lean: TopologyByExample.closedDiscreteContinuum_of_large_discrete
cross_ids:
  pi-base: [T000835]
---
## Statement

Every [discrete](../properties/discrete.md) space of cardinality at least
$\mathfrak{c}$ has a [closed discrete subset of size continuum](../properties/closed-discrete-continuum.md).

## Proof

Choose any subset of cardinality $\mathfrak{c}$. Every subset of a discrete space is closed and discrete. $\blacksquare$
