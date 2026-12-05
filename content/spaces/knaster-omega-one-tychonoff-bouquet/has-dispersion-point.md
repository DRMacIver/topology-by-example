---
value: true
status: lean
lean: TopologyByExample.KnasterOmegaOneTychonoffBouquet.hasDispersionPoint
---
## Proof

Each petal is a continuous image of the connected [Knaster–Kuratowski fan](../knaster-kuratowski-fan/index.md) containing the global apex $a$, so $X$ is connected. Both $\omega_1$ and $T$ are totally disconnected, so $D = \omega_1 \sqcup T$ is totally disconnected by [the disjoint sum transfer for total disconnectedness](../../theorems/sum-totally-disconnected.md). On $X \setminus \{a\}$, the continuous projection to $D$ sends every connected subset $C \subseteq X \setminus \{a\}$ to a single point $d \in D$, forcing $C$ to lie in a single punctured fan $K \setminus \{p\}$, which is totally disconnected because $p$ is a dispersion point of $K$. Thus $X \setminus \{a\}$ is totally disconnected, and $a$ is a dispersion point of $X$. $\blacksquare$
