---
name: First-point retractions onto nested targets commute
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.gateMap_comp_of_subset
references:
- source: nadler-continuum-theory
  locator: 10.33, p. 179
---
## Statement

Let $X$ satisfy the hypotheses of
[first-point retractions](dendrite-first-point-map-continuous.md),
and let $K\subseteq L$ be nonempty closed connected subsets. Then
$$r_K(r_L(x))=r_K(x)\qquad(x\in X).$$

## Proof

Put $p=r_K(x)$ and $z=r_L(x)$. Since $p\in L$, the first-point property
places $z$ on $[x,p]$. Every point of this arc has first point $p$ in $K$,
because its terminal subarc meets $K$ only at $p$. Thus $r_K(z)=p$.
$\blacksquare$
