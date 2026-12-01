---
name: Bounded extension from the naturals
status: lean
lean: TopologyByExample.GillmanJerisonLambda.exists_natural_bounded_extension
references:
- source: gillman-jerison
  locator: 6P.4, p. 97
---
## Statement

Every bounded function $f:\mathbb N\to\mathbb R$ extends to a continuous $g:\Lambda\to\mathbb R$ with $|g(x)|\le\sup_n|f(n)|$ for every $x\in\Lambda$.

## Proof

Tietze’s theorem extends $f$ from the closed discrete subset $\mathbb N$ to a continuous real function on $\mathbb R$ with the same supremum norm. Regard it as a map into the compact interval determined by that norm, extend to $\beta\mathbb R$, and restrict to Λ. The interval-valued extension retains the bound. $\blacksquare$
