---
value: false
status: lean
lean: TopologyByExample.CocountableFibre.not_countablyMetacompactSpace
lean_proof: TopologyByExample.CocountableFibre.not_countablyMetacompactSpace (ℝ ⊕
  ℝ)
---
## Proof

Suppose $X$ were countably metacompact. For each $n \in \mathbb{N}$, set
$$D_n = \{p_\lambda \in P : g(\lambda) \ge n\}.$$
Each $D_n$ is closed: every lower point is isolated and outside $D_n$, and any upper point $p_\lambda \notin D_n$ has basic neighbourhood $\{p_\lambda\} \cup A_\lambda$, which contains no other upper point and thus misses $D_n$. The sets $D_n$ decrease with $n$ and satisfy $\bigcap_{n \in \mathbb{N}} D_n = \emptyset$.

By the theorem on [open supersets of decreasing closed sets](../../theorems/countably-metacompact-decreasing-closed-sets.md), there exist open sets $G_n \supseteq D_n$ ($n \in \mathbb{N}$) with $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$. Thus we may define $f \in \Lambda = \mathbb{N}^B$ by letting $f(b)$ be the least $n \in \mathbb{N}$ such that $b \notin G_n$.

For any $\lambda \in \Lambda$ and every $k \le g(\lambda)$, we have $p_\lambda \in D_k \subseteq G_k$, so $G_k$ contains $A_\lambda \setminus C_k$ for some countable $C_k \subseteq B$. Putting $C = \bigcup_{k \le g(\lambda)} C_k$, which is countable, every point $b \in A_\lambda \setminus C$ belongs to $G_k$ for all $k \le g(\lambda)$ and therefore satisfies $f(b) > g(\lambda)$.

Applying this to $\lambda = f$, we find $f(b) > g(f)$ on $A_f \setminus C$. Yet $A_f$ is uncountable and $C$ is countable, so $A_f \setminus C$ is nonempty, and by definition of $A_f$ every $b \in A_f$ satisfies $f(b) = g(f)$, a contradiction. $\blacksquare$
