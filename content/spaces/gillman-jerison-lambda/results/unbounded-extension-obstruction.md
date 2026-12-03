---
name: An unextendible natural-number function
status: lean
lean: TopologyByExample.GillmanJerisonLambda.not_exists_natural_unbounded_extension
references:
- source: gillman-jerison
  locator: 6P.4, p. 97
---
## Statement

There is no continuous function $g : \Lambda \to \mathbb{R}$ satisfying $g(n) = n$ for every $n \in \mathbb{N}$.

## Proof

By [pseudocompactness](../pseudocompact.md), every continuous real-valued function on $\Lambda$ is bounded, so no continuous function $g : \Lambda \to \mathbb{R}$ can satisfy $g(n) = n$ for all $n \in \mathbb{N}$. $\blacksquare$
