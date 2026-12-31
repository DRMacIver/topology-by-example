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

The Kolmogorov quotient $X_0$ is [Noetherian](kolmogorov-quotient-noetherian.md)
and has a [countable $k$-network](kolmogorov-quotient-countable-k-network.md)
$\mathcal{N}$. Each open set $U$ in $X_0$ is compact. Applying the $k$-network
property to $U$ inside itself expresses $U$ as a finite union of members of
$\mathcal{N}$. There are only countably many such unions. Since $X_0$ is $T_0$,
the map $x\mapsto X_0\setminus\overline{\{x\}}$ injects $X_0$ into this countable
topology. Hence $X_0$ is countable and therefore
[Markov Rothberger](countable-implies-markov-rothberger.md). The winning
strategy [pulls back to $X$](kolmogorov-quotient-markov-rothberger.md). $\blacksquare$
