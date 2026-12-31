---
name: Sequential completely regular F-spaces have a partition topology
kind: implication
hypotheses: [sequential, completely-regular, f-space]
conclusion: partition-topology
status: lean
lean: TopologyByExample.partitionTopologySpace_of_sequential_of_completelyRegular_of_fSpace
---
## Statement

Every [sequential](../properties/sequential.md) [completely regular](../properties/completely-regular.md) [F-space](../properties/f-space.md) has a [partition topology](../properties/partition-topology.md).

## Proof

Let $U \subseteq X$ be open. Because $X$ is sequential, it suffices to show $U$ is sequentially closed. Suppose a sequence $(u_n)$ in $U$ converges to $x \notin U$. By complete regularity, inductively choose indices $m_k \ge k$ and continuous functions $h_k : X \to [0, 1]$ such that $h_k(u_{m_k}) = 1$, $h_k$ vanishes outside $U$, and $h_k$ vanishes wherever any earlier $h_j \ge \frac{1}{2}$ (possible because each earlier $h_j$ vanishes outside $U$, so $h_j(x) = 0$ and thus $u_m$ eventually lies in $\{h_j < \frac{1}{2}\}$ for all $j < k$).

Set $g_k(z) = \max(0, 2h_k(z) - 1)$. Then each $g_k$ is continuous with values in $[0, 1]$, satisfies $g_k(u_{m_k}) = 1$, and the cozero sets $\{g_k \neq 0\}$ are pairwise disjoint. Define
$$
f_0(z) = \sum_{k=0}^\infty 2^{-k} g_{2k}(z), \qquad
f_1(z) = \sum_{k=0}^\infty 2^{-k} g_{2k+1}(z).
$$
Both series converge uniformly, giving continuous functions whose cozero sets are disjoint. Yet $f_0(u_{m_{2k}}) \ge 2^{-k} > 0$ and $f_1(u_{m_{2k+1}}) \ge 2^{-k} > 0$, so $x$ lies in the closure of both cozero sets, contradicting the F-space property. $\blacksquare$
