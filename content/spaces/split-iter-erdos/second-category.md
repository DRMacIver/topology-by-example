---
value: false
status: lean
lean: TopologyByExample.ErdosSplit.Erdos.not_secondCategory
---
## Proof

[Erdős space](../erdos-space/index.md) is meagre: $E = \bigcup_{n \in \mathbb{N}} A_n$ with each $A_n$ nowhere dense in $E$. For every nowhere dense subset $N \subseteq E$, the preimage $\pi^{-1}(N)$ is nowhere dense in $X$, because every nonempty open subset of $X$ contains points over a nonempty open subset of $E \setminus \overline{N}$. Hence $X = \bigcup_{n \in \mathbb{N}} \pi^{-1}(A_n)$ is meagre. $\blacksquare$
