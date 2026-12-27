---
name: 'The principal families embed $H$ in $W_\kappa(H)$'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.Wallman.isEmbedding_embed
concerns:
  properties: [t1]
references:
  - {source: bardyla-osipov-2020, locator: "Section 1, before Lemma 1"}
---
## Statement

Let $H$ be a [T₁](../properties/t1.md) space and $\kappa$ an infinite cardinal. The map
$$
 j:H\longrightarrow W_\kappa(H),\qquad
 j(x)=\{F\subseteq H:F\text{ is closed and }x\in F\}
$$
is a topological embedding into the [Wallman extension](bardyla-osipov-wallman-pieces.md).

## Proof

Each $j(x)$ is centred and contains the closed singleton $\{x\}$. Thus it is maximal, since any closed set outside it misses $\{x\}$. The singleton also witnesses membership of $j(x)$ in $W_\kappa(H)$ and distinguishes $j(x)$ from every $j(y)$ with $y\ne x$.

For every open $U\subseteq H$ we have $j^{-1}(\langle U\rangle)=U$. Indeed, a closed set containing $x$ can lie inside $U$ only if $x\in U$, and in that case $\{x\}$ works. Since the $\langle U\rangle$ form a base, $j$ is continuous, and the formula also gives every open set of $H$ as a preimage. Together with injectivity this proves the assertion. $\blacksquare$
