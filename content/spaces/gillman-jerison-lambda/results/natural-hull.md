---
name: The natural-number hull
status: lean
lean: TopologyByExample.GillmanJerisonLambda.naturalHullHomeomorph
references:
- source: gillman-jerison
  locator: 6.9(a)–6.10(b), pp. 89–91
---
## Statement

The closed hull $H=\overline{\mathbb N}^{\,\beta\mathbb R}$ is homeomorphic to $\beta\mathbb N$.

## Proof

Extend the natural-number inclusion to a continuous map from $\beta\mathbb N$ into $\beta\mathbb R$. Its image is exactly $H$, by compactness and density of the principal ultrafilters. Every continuous function from $\beta\mathbb N$ to $[0,1]$ extends along this map: restrict it to $\mathbb N$, extend to $\mathbb R$ by Tietze’s theorem, and then extend to $\beta\mathbb R$. Such functions separate distinct points of $\beta\mathbb N$, so the hull map is injective. A continuous bijection from a compact space to a Hausdorff space is a homeomorphism. $\blacksquare$
