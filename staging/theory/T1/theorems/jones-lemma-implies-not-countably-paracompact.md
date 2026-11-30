---
name: A separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not countably paracompact
kind: implication
hypotheses: [separable, closed-discrete-continuum]
conclusion: ~countably-paracompact
status: lean
lean: TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le
cross_ids:
  pi-base: [T000838]
---
## Statement

A [separable](../properties/separable.md) space that
[has a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md)
is not [countably paracompact](../properties/countably-paracompact.md).

## Proof

This is the theorem that
[a separable space with a closed discrete subspace of size continuum is not countably paracompact](jones-lemma-countably-paracompact.md),
applied to a closed discrete subset of cardinality at least $\mathfrak{c}$. $\blacksquare$
