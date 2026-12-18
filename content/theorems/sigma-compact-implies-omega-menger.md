---
name: σ-compact spaces are ω-Menger
kind: implication
hypotheses: [sigma-compact]
conclusion: omega-menger
status: lean
lean: TopologyByExample.TargetSpaceClosures.omegaMenger_of_sigmaCompact
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md) space is [$\omega$-Menger](../properties/omega-menger.md).

## Proof

Write $X = \bigcup_{m \in \mathbb{N}} L_m$ as an increasing union of compact sets. For any $m, k \in \mathbb{N}$ and any $\omega$-cover $\mathcal{U}$ of $X$, the compact product $L_m^k$ is covered by the open sets $\{U^k : U \in \mathcal{U}\}$, so a finite subfamily $\mathcal{F}_{m, k}(\mathcal{U}) \subseteq \mathcal{U}$ covers every subset of $L_m$ of size at most $k$. Fixing a bijection $\pi : \mathbb{N} \to \mathbb{N} \times \mathbb{N}$, given a sequence $(\mathcal{U}_n)_{n \in \mathbb{N}}$ of $\omega$-covers, choose $\mathcal{F}_{\pi(n)}(\mathcal{U}_n) \subseteq \mathcal{U}_n$ at step $n$. Any finite subset $F \subseteq X$ lies in some $L_m$ and has cardinality $k = |F|$; at the unique $n$ with $\pi(n) = (m, k)$, some set in $\mathcal{F}_{m, k}(\mathcal{U}_n)$ contains $F$. $\blacksquare$
