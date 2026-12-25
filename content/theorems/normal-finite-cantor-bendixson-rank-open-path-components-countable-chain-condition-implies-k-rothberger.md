---
name: Normal ccc spaces of finite Cantor–Bendixson rank with open path components are k-Rothberger
kind: implication
hypotheses:
  - normal
  - finite-cantor-bendixson-rank
  - open-path-components
  - countable-chain-condition
conclusion: k-rothberger
status: lean
lean: TopologyByExample.kRothberger_of_normalSpace_of_finiteCBRank_of_openPathComponents_of_ccc
lean_proof: "@TopologyByExample.kRothberger_of_normalSpace_of_finiteCBRank_of_openPathComponents_of_ccc _ _ h1 h2 h3 h4"
---
## Statement

Every [normal](../properties/normal.md) space of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) with [open path components](../properties/open-path-components.md) and the [countable chain condition](../properties/countable-chain-condition.md) is [$k$-Rothberger](../properties/k-rothberger.md).

## Proof

If $X$ is empty, $X$ has no proper subsets and therefore no $k$-cover, so the $k$-Rothberger game is won vacuously. Assume $X$ is nonempty.

Let $P$ be any path component of $X$. Since the path components are open and partition $X$, $P$ is clopen in $X$. Thus $P$ is normal, path connected (in particular connected), and satisfies $P^{(N)} = \emptyset$ for the same finite $N$ with $X^{(N)} = \emptyset$. Let $m \ge 1$ be least with $P^{(m)} = \emptyset$, and write $m = k + 1$. Set $M = P^{(k)}$; then $M$ is nonempty and closed in $P$, with $M' = P^{(m)} = \emptyset$.

Pick $p \in M$. We claim that $\{p\}$ is closed in $P$: if $z \in \overline{\{p\}} \subseteq M$ and $z \ne p$, then $p \in M \setminus \{z\}$ would give $z \in \overline{M \setminus \{z\}}$, hence $z \in M' = \emptyset$, a contradiction. Now let $U \subseteq P$ be any open neighbourhood of $p$. Then $\{p\}$ and $P \setminus U$ are disjoint closed subsets of $P$. Because $P$ is [normal of finite Cantor–Bendixson rank, it is ultranormal](normal-finite-cantor-bendixson-rank-implies-ultranormal.md), so there is a clopen set $G \subseteq P$ with $p \in G$ and $G \cap (P \setminus U) = \emptyset$. By connectedness of $P$, we have $G = P$, hence $U = P$. Thus any open cover of $P$ has a single member covering $p$ and therefore all of $P$, showing that $P$ is compact.

By the countable chain condition, the pairwise disjoint family of nonempty open path components is countable. Since $X$ is nonempty, this family is nonempty and countable, so list it (with repetitions if it is finite) as $(P_i)_{i \in \mathbb{N}}$, and put $K_n = \bigcup_{i \le n} P_i$. Each $K_n$ is a finite union of compact sets, hence compact. For any compact set $C \subseteq X$, the open cover $\{P_i : i \in \mathbb{N}\}$ admits a finite subcover, so $C \subseteq K_n$ for some $n \in \mathbb{N}$.

Define a winning strategy for the second player in the $k$-Rothberger game by choosing, at inning $n$ in response to a $k$-cover $\mathcal{U}_n$ of $X$, a single member $V_n \in \mathcal{U}_n$ containing the compact set $K_n$. Every compact set $C \subseteq X$ is contained in some $K_n \subseteq V_n$, so $(V_n)_{n \in \mathbb{N}}$ is a $k$-cover of $X$. (If $X$ is compact, no $k$-cover exists and the strategy succeeds vacuously.) $\blacksquare$
