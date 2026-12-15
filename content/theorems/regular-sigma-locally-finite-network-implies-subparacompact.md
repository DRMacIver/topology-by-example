---
name: 'A regular space with a $\sigma$-locally finite network is subparacompact'
kind: implication
hypotheses: [regular, sigma-locally-finite-network]
conclusion: subparacompact
status: lean
lean: TopologyByExample.NetworkPairs.subpara_network
---
## Statement

A regular space with a $\sigma$-locally finite network is subparacompact.

## Proof

Given an open cover $\mathcal U$, close the network sets and retain
those closures contained in some member of $\mathcal U$. They still
cover the space. Indeed, at each point choose a closed neighbourhood
inside a cover member by regularity, then take a network member
containing the point inside the interior of this neighbourhood.

The retained sets form countably many locally finite families, since
taking closures preserves local finiteness. Well order each family.
Within one family every union of earlier sets is closed and hence a
[$G_\delta$](regular-sigma-locally-finite-network-implies-gdelta-space.md).
Apply the [order-one refinement lemma](order-one-on-well-ordered-family.md)
to each family and combine the countably many resulting sequences into
one. This gives [subparacompactness](../properties/subparacompact.md). $\blacksquare$
