---
value: false
status: lean
lean: TopologyByExample.StoneCechRemainder.not_extremallyDisconnected
---
## Proof

Partition $\mathbb N$ into infinite sets $C_n$, and put $U=\bigcup_n C_n^*$. Suppose its closure were open. By the [clopen classification](results/clopen-subsets.md), $\overline U=A^*$ for some $A\subseteq\mathbb N$. The [inclusion rule](results/clopen-inclusion.md) implies that $C_n\setminus A$ is finite for every $n$.

Choose $x_n\in C_n\cap A$ and put $B=A\setminus\{x_n:n\in\mathbb N\}$. Each $C_n\setminus B$ is still finite, so $U\subseteq B^*$. Since $B^*$ is closed, $A^*=\overline U\subseteq B^*$. The inclusion rule now makes $A\setminus B$ finite, contradicting the distinctness of the points $x_n$. $\blacksquare$
