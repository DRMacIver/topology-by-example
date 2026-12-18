---
name: ω-Menger spaces are Menger
kind: implication
hypotheses: [omega-menger]
conclusion: menger
status: lean
lean: TopologyByExample.TargetSpaceClosures.menger_of_omegaMenger
---
## Statement

Every [$\omega$-Menger](../properties/omega-menger.md) space is [Menger](../properties/menger.md).

## Proof

Let $(\mathcal{U}_n)_{n \in \mathbb{N}}$ be a sequence of open covers of $X$. For each $n$, let $\widetilde{\mathcal{U}}_n$ be the collection of all finite unions of sets in $\mathcal{U}_n$; then each $\widetilde{\mathcal{U}}_n$ is an $\omega$-cover of $X$. Because $X$ is $\omega$-Menger, there exist finite subfamilies $\mathcal{G}_n \subseteq \widetilde{\mathcal{U}}_n$ whose union $\bigcup_n \mathcal{G}_n$ covers all finite subsets of $X$ (in particular, every singleton). Expanding each element of $\mathcal{G}_n$ back into the finitely many members of $\mathcal{U}_n$ whose union it is yields finite subfamilies $\mathcal{F}_n \subseteq \mathcal{U}_n$ whose union covers $X$. $\blacksquare$
