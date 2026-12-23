---
value: true
status: lean
lean: TopologyByExample.PairedBernstein.not_isMeagre_univ
---
The space $Z$ is a nonempty Baire space without isolated points, by the proof of the [existence of $\sigma$](results/pairing.md). So $Z$ is not meagre, but its countable subsets are. Suppose that $X$ is a countable union of nowhere dense sets $N_n$. Let $M_n$ be the set of all $z\in Z$ with $\sigma(z)=z$ and $\{z\}\in N_n$. The space $Z$ is the union of the sets $M_n$ and of the countable set of all $z$ with $\sigma(z)\ne z$. So we obtain a contradiction if we show that the sets $M_n$ are nowhere dense.

Suppose that $M_n$ is dense in a nonempty open set $U\subseteq Z$. Since $N_n$ is nowhere dense and $U^*$ is a nonempty open set, there is a nonempty $V^*\subseteq U^*$ with $V\subseteq Z$ open and $V^*\cap N_n=\emptyset$. A point of $V^*$ is contained in $U\cap V$, so this is a nonempty open subset of $U$, and it contains a point $z$ of $M_n$. But then $\{z\}\in V^*\cap N_n$, a contradiction. $\blacksquare$
