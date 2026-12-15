---
value: true
status: lean
lean: TopologyByExample.InfiniteSimplexWeak.wins_history
---
We define a winning strategy for the second player using a bijection $\langle \cdot, \cdot \rangle : \mathbb{N} \times \mathbb{N} \to \mathbb{N}$ with $k \le \langle k, j \rangle$. On even round $2k$, choose a member $W_k$ of the $(2k)$-th cover containing $z_{k+1}$. Then $F_k = \Delta^k \setminus W_k$ is finite; if $F_k$ is nonempty, enumerate it (with repetitions) as $(p_{k,j})_{j \in \mathbb{N}}$, and otherwise let $p_{k,j} = z_0$ for all $j$. On odd round $2m + 1$, let $(k, j)$ be the unique pair with $\langle k, j \rangle = m$. Since $2k \le 2m < 2m + 1$, the set $W_k$ and hence $p_{k,j}$ are determined by the earlier play; choose a member of the $(2m + 1)$-st cover containing $p_{k,j}$.

Every $x \in \Delta^\infty$ belongs to $\Delta^k$ for some $k \in \mathbb{N}$. If $x \in W_k$, then $x$ is covered on round $2k$; otherwise $x \in F_k$, so $x = p_{k,j}$ for some $j$ and is covered on round $2\langle k, j \rangle + 1$. $\blacksquare$
