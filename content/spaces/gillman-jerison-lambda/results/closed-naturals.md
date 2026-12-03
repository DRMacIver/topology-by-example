---
name: The closed discrete natural-number subspace
status: lean
lean: TopologyByExample.GillmanJerisonLambda.isClosedEmbedding_natural
references:
- source: gillman-jerison
  locator: 6P.4, p. 97
---
## Statement

The inclusion $\mathbb{N} \hookrightarrow \Lambda$, where $\mathbb{N}$ carries the discrete topology, is a closed embedding.

## Proof

The inclusion $\mathbb{N} \hookrightarrow \Lambda$ factors through the standard closed embedding $\mathbb{N} \hookrightarrow \mathbb{R}$ followed by the subspace embedding $\mathbb{R} \hookrightarrow \Lambda$, so it is an embedding. By definition of $\Lambda$, a point of $\Lambda$ lies in $H = \overline{\mathbb{N}}^{\,\beta\mathbb{R}}$ if and only if it belongs to $\mathbb{N}$. Hence $\mathbb{N} = H \cap \Lambda$ is closed in $\Lambda$. $\blacksquare$
