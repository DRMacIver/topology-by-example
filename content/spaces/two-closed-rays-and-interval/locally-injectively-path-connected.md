---
value: true
status: lean
lean: TopologyByExample.ClosedRealRaySums.locallyInjectivelyPathConnected_space
---
## Proof

The unit interval $I$ is [locally injectively path connected](../unit-interval/locally-injectively-path-connected.md). For the closed ray $[0, \infty)$, the relative open balls $B(x, \varepsilon) \cap [0, \infty)$ for $\varepsilon > 0$ form a neighbourhood base of open sets at each $x \in [0, \infty)$. Every such set is convex in $\mathbb{R}$, so any two distinct points $a, b$ in it are joined by the affine arc $t \mapsto (1 - t)a + tb$ ($t \in I$), which is continuous and injective with continuous affine inverse on its image. Thus $[0, \infty)$ is locally injectively path connected as well. Applying [preservation of local injective path connectedness under disjoint sums](../../theorems/sum-locally-injectively-path-connected.md) twice shows that $[0, \infty) \sqcup I \sqcup [0, \infty)$ is locally injectively path connected. $\blacksquare$
