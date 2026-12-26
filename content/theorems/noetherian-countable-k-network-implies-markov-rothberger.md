---
name: Noetherian spaces with a countable $k$-network are Markov Rothberger
kind: implication
hypotheses: [noetherian, countable-k-network]
conclusion: markov-rothberger
status: lean
lean: TopologyByExample.markovRothberger_of_noetherian_of_countableKNetwork
---
## Statement

Every [Noetherian](../properties/noetherian.md) space with a [countable $k$-network](../properties/countable-k-network.md) is [Markov Rothberger](../properties/markov-rothberger.md).

## Proof

Passing to the Kolmogorov quotient $X_0$ preserves Noetherianness and the existence of a countable $k$-network $\mathcal{N}$. Every open set $U \subseteq X_0$ is compact because $X_0$ is Noetherian, so by the $k$-network property (applied to the compact set $U$ inside $U$) $U$ is a finite union of members of $\mathcal{N}$ contained in $U$. Because $\mathcal{N}$ is countable, it has only countably many finite subfamilies, so $X_0$ has only countably many open sets in total; in particular, $X_0$ has a countable basis $\mathcal{B}$. Each open set $X_0 \setminus \overline{\{x\}}$ is a finite union of elements of $\mathcal{B}$, so choosing a finite subfamily $\mathcal{F}_x \subseteq \mathcal{B}$ with union $X_0 \setminus \overline{\{x\}}$ injects $X_0$ into the countable set of finite subsets of $\mathcal{B}$ (if $\mathcal{F}_x = \mathcal{F}_y$, then $\overline{\{x\}} = \overline{\{y\}}$, whence $x = y$ by $T_0$). Thus $X_0$ is countable, hence [Markov Rothberger](countable-implies-markov-rothberger.md), and the winning strategy pulls back along the quotient map $X \to X_0$. $\blacksquare$
