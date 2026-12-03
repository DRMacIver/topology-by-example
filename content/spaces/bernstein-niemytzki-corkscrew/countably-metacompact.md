---
value: true
status: lean
lean: TopologyByExample.BernsteinNiemytzkiCorkscrew.countablyMetacompactSpace
---
The space $X$ is covered by the countable family of subsets consisting of $\{a^-\}$, $\{a^+\}$, and the levels $q_n(N)$ for $n \in \mathbb{Z}$.

Both singletons $\{a^-\}$ and $\{a^+\}$ are closed in $X$ (their complements meet every level $N_n$ in all of $N$ and contain the opposite tail) and countably metacompact, being one-point spaces. For each $n \in \mathbb{Z}$, the map $q_n : N \to X$ is continuous, injective, and closed (as the composition of the closed inclusion $N \hookrightarrow N_n \subseteq Z$ with the closed quotient map $q : Z \to X$, proved closed in the proof of [regularity](regular.md)). Therefore each $q_n(N)$ is a closed subset of $X$ homeomorphic to the Niemytzki plane $N$, which is [countably metacompact](../niemytzki-plane/countably-metacompact.md).

Because [countable metacompactness is preserved by countable closed covers](../../theorems/countably-metacompact-countable-closed-cover.md), $X$ is countably metacompact. $\blacksquare$
