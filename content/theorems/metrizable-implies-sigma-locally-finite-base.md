---
name: Metrizable spaces have sigma-locally finite bases
kind: implication
hypotheses: [metrizable]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace
---
## Statement

Every metrizable space has a [σ-locally finite base](../properties/sigma-locally-finite-base.md).

## Proof

Choose a metric $d$ compatible with the topology of $X$. For each $n \in \mathbb{N}$, the family $\{B(y, 1/(n+1)) : y \in X\}$ is an open cover of $X$. Because every [metrizable space is paracompact](metrizable-implies-paracompact.md), this cover has a locally finite open refinement $\mathcal{B}_n$. Each $V \in \mathcal{B}_n$ lies inside some ball of radius $1/(n+1)$, so by the triangle inequality any two points of $V$ have distance strictly less than $2/(n+1)$.

The countable union $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ is a $\sigma$-locally finite family of open sets. To see that $\mathcal{B}$ is a base, let $x \in U$ with $U$ open. Choose $\varepsilon > 0$ such that $B(x, \varepsilon) \subseteq U$, and choose $n \in \mathbb{N}$ with $2/(n+1) \le \varepsilon$. Since $\mathcal{B}_n$ covers $X$, some $V \in \mathcal{B}_n$ contains $x$; then every $z \in V$ satisfies $d(x, z) < 2/(n+1) \le \varepsilon$, so $x \in V \subseteq B(x, \varepsilon) \subseteq U$. $\blacksquare$
