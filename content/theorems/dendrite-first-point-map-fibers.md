---
name: First-point retractions have connected fibres
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.hasConnectedFibers_gateMap
references:
- source: nadler-continuum-theory
  locator: 10.24–10.26, pp. 175–176
---
## Statement

Under the hypotheses and notation of [continuity of first-point retractions](dendrite-first-point-map-continuous.md), every fibre of $r_K$ is connected (counting $\emptyset$ as connected).

## Proof

Fix $p \in X$, and suppose $r_K^{-1}(\{p\})$ is nonempty (an empty fibre is connected). For any $x \in r_K^{-1}(\{p\})$ and any $z \in [x, p]$, the subarc $[z, p] \subseteq [x, p]$ contains $p \in K$ and satisfies $[z, p] \cap K \subseteq [x, p] \cap K = \{p\}$, so $[z, p] \cap K = \{p\}$; by uniqueness of the first point, $r_K(z) = p$. Thus $[x, p] \subseteq r_K^{-1}(\{p\})$.

For any two points $x, y \in r_K^{-1}(\{p\})$, the union $[x, p] \cup [p, y]$ is a connected subset of $r_K^{-1}(\{p\})$ containing both $x$ and $y$. Therefore $r_K^{-1}(\{p\})$ cannot be partitioned into two disjoint nonempty relatively open sets, so it is connected. $\blacksquare$
