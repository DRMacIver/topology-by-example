---
name: A separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not normal
kind: implication
hypotheses: [separable, closed-discrete-continuum]
conclusion: ~normal
status: lean
lean: TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le
cross_ids:
  pi-base: [T000836]
---
## Statement

A [separable](../properties/separable.md) space that
[has a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md)
is not [normal](../properties/normal.md).

## Proof

This is [Jones's lemma](jones-lemma.md), applied to a closed discrete subset of cardinality at
least $\mathfrak{c}$. $\blacksquare$
