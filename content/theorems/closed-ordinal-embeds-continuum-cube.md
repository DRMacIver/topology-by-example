---
name: The closed first uncountable ordinal embeds in the continuum cube
kind: general
status: lean
lean: TopologyByExample.ContinuumCubeProducts.exists_isClosedEmbedding_ordinal
concerns:
  spaces: [omega-one-plus-one, continuum-cube]
---
## Statement

The [ordinal space $[0, \omega_1]$](../spaces/omega-one-plus-one/index.md) embeds as a closed subspace of the [continuum cube](../spaces/continuum-cube/index.md) $I^I$.

## Proof

Every initial interval $[0, \alpha]$ ($\alpha \le \omega_1$) in $[0, \omega_1]$ is clopen: its complement $(\alpha, \omega_1]$ is open, so $[0, \alpha]$ is closed; and $[0, \alpha]$ equals $[0, \alpha + 1)$ for $\alpha < \omega_1$ and the whole space for $\alpha = \omega_1$, so it is open. Its indicator function $\chi_{[0, \alpha]} : [0, \omega_1] \to I$ is therefore continuous, and these indicator functions separate points: if $x < y$, then $\chi_{[0, x]}(x) = 1 \ne 0 = \chi_{[0, x]}(y)$.

Since $[0, \omega_1]$ has cardinality $\aleph_1 \le \mathfrak{c} = |I|$, choose a surjection $\varphi : I \to [0, \omega_1]$ and define $e : [0, \omega_1] \to I^I$ by $e(x)(t) = \chi_{[0, \varphi(t)]}(x)$. Then $e$ is continuous and injective. Because $[0, \omega_1]$ is compact and $I^I$ is Hausdorff, $e$ is a closed topological embedding. $\blacksquare$
