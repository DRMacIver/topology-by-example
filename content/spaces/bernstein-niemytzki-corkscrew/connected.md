---
value: true
status: lean
lean: TopologyByExample.BernsteinNiemytzkiCorkscrew.preconnectedSpace
---
Each level $q_n(N)$ is a continuous image of the Niemytzki plane $N$, which is [path connected](../niemytzki-plane/path-connected.md) and hence [connected](../../theorems/path-connected-implies-connected.md). Because $H$ and $K$ are nonempty, adjacent levels $q_n(N)$ and $q_{n+1}(N)$ intersect (at $q_n(h) = q_{n+1}(h)$ for any $h \in H$ when $n$ is even, and at $q_n(k) = q_{n+1}(k)$ for any $k \in K$ when $n$ is odd). By induction, every finite chain $\bigcup_{n=-m}^m q_n(N)$ is connected, so their increasing union $C = \bigcup_{n \in \mathbb{Z}} q_n(N)$ is connected.

Every open neighbourhood of $a^+$ contains $q_n(N)$ for all sufficiently large $n$, so $a^+ \in \overline{C}$; symmetrically, every open neighbourhood of $a^-$ contains $q_n(N)$ for all sufficiently small $n$, so $a^- \in \overline{C}$. Therefore $C \subseteq X \subseteq \overline{C}$, and since $C$ is connected and nonempty, $X$ is connected. $\blacksquare$
