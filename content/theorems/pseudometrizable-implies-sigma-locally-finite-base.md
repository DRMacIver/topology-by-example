---
name: Pseudometrizable spaces have a σ-locally finite base
kind: implication
hypotheses: [pseudometrizable]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.sigmaLocallyFiniteBase_of_pseudoMetrizableSpace
---
## Statement

Every [pseudometrizable](../properties/pseudometrizable.md) space has a [σ-locally finite base](../properties/sigma-locally-finite-base.md).

## Proof

Fix a pseudometric $d$ for the topology. A pseudometrizable space is paracompact. For each $n$, the cover by the open balls of radius $2^{-n}$ therefore has a locally finite open refinement $\mathcal{B}_n$. Each member of $\mathcal{B}_n$ lies in a ball of radius $2^{-n}$, so any two of its points are at distance less than $2^{-n+1}$. The family $\bigcup_n \mathcal{B}_n$ is a base: if $U$ is open and $x \in U$, choose $\varepsilon$ with $B(x, \varepsilon) \subseteq U$ and $n$ with $2^{-n+1} \le \varepsilon$; some $V \in \mathcal{B}_n$ contains $x$, and every point of $V$ is within $2^{-n+1}$ of $x$, so $x \in V \subseteq U$. $\blacksquare$
