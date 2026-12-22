---
value: true
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_unitInterval
---
## Proof

For each $x \in I$ and $\varepsilon > 0$, the intersection $B(x, \varepsilon) \cap I$ with the open metric ball in $\mathbb{R}$ is an open neighbourhood of $x$ in $I$, and these sets form a neighbourhood base at $x$. Each $B(x, \varepsilon) \cap I$ is convex: for any distinct $a, b \in B(x, \varepsilon) \cap I$, the affine map $\gamma : I \to B(x, \varepsilon) \cap I$ given by $\gamma(t) = (1 - t)a + tb$ is continuous and injective with continuous affine inverse on its image, so it is an arc in $B(x, \varepsilon) \cap I$ joining $a$ to $b$. Thus every point of $I$ has a neighbourhood base of injectively path connected open sets, so $I$ is locally injectively path connected. $\blacksquare$
