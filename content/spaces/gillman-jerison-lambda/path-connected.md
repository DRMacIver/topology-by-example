---
value: false
status: lean
lean: TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
---
## Proof

We show that $\mathbb{R}$ is both open and sequentially closed in $\Lambda$, and hence that no path in $\Lambda$ can leave $\mathbb{R}$.

*$\mathbb{R}$ is open in $\Lambda$.* Because $\mathbb{R}$ is locally compact and dense in the Hausdorff compactification $\beta\mathbb{R}$, it is open in $\beta\mathbb{R}$ and therefore open in the subspace $\Lambda$.

*$\mathbb{R}$ is sequentially closed in $\Lambda$.* Suppose a sequence $(x_n)_{n \in \mathbb{N}}$ in $\mathbb{R}$ converges in $\Lambda$ (and hence in $\beta\mathbb{R}$) to a point $p \in \Lambda \setminus \mathbb{R}$. For each $k \in \mathbb{N}$, the compact interval $[-k, k]$ is closed in $\beta\mathbb{R}$ and does not contain $p$, so $(x_n)$ eventually leaves $[-k, k]$; thus $|x_n| \to \infty$. Passing to a subsequence, we may assume that $|x_n|$ is strictly increasing. Then the sets $E = \{x_{2n} : n \in \mathbb{N}\}$ and $O = \{x_{2n+1} : n \in \mathbb{N}\}$ are disjoint closed subsets of $\mathbb{R}$ (since $|x_n| \to \infty$, neither has an accumulation point in $\mathbb{R}$). Since [disjoint closed sets in a normal space have disjoint closures in the Stone–Čech compactification](../../theorems/disjoint-stone-cech-hulls.md), $\overline{E}^{\,\beta\mathbb{R}}$ and $\overline{O}^{\,\beta\mathbb{R}}$ are disjoint, yet both must contain the limit $p$, a contradiction.

*Conclusion.* For any continuous path $\gamma : I \to \Lambda$, the preimage $\gamma^{-1}(\mathbb{R})$ is open and sequentially closed in $I$. Since $I$ is metrizable, $\gamma^{-1}(\mathbb{R})$ is clopen in the connected space $I$, so any path starting at a point of $\mathbb{R}$ remains in $\mathbb{R}$. Because $\Lambda$ [does not have cardinality continuum](cardinality-c.md), the remainder $\Lambda \setminus \mathbb{R}$ is nonempty, so no path joins a point of $\mathbb{R}$ to a point of $\Lambda \setminus \mathbb{R}$. $\blacksquare$
