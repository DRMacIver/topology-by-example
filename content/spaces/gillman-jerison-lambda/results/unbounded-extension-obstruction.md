---
name: An unextendible natural-number function
status: lean
lean: TopologyByExample.GillmanJerisonLambda.not_exists_natural_unbounded_extension
references:
- source: gillman-jerison
  locator: 6P.4, p. 97
---
## Statement

There is no continuous $g:\Lambda\to\mathbb R$ satisfying $g(n)=n$ for every $n\in\mathbb N$.

## Proof

Every continuous real function on Λ is bounded by [pseudocompactness](../pseudocompact.md). The values $g(n)=n$ would violate that bound. $\blacksquare$
