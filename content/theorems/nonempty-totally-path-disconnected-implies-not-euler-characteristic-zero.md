---
name: Nonempty totally path disconnected spaces cannot have vanishing Euler characteristic
kind: implication
hypotheses: [totally-path-disconnected]
conditions: [nonempty]
conclusion: ~euler-characteristic-zero
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace
---
## Statement

No nonempty [totally path disconnected](../properties/totally-path-disconnected.md)
space has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

By the [singular chain calculation](totally-path-disconnected-implies-trivial-first-homology.md),
$H_0(X;\mathbb{Q})$ has a basis indexed by $X$, and all positive rational homology
groups vanish. If $X$ is infinite, the group in degree zero fails the required
finite-dimensionality condition. If $X$ is finite and nonempty, the only nonzero
term in the alternating sum is $\dim_{\mathbb{Q}} H_0(X;\mathbb{Q})=|X|>0$.
$\blacksquare$
