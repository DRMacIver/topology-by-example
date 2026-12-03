---
name: Paths above a fixed length
order: 30
status: lean
lean: TopologyByExample.Gao.label_eq_endpoints
references:
  - {source: gao-2024, locator: 'Lemma 2', note: 'Closed partition argument for paths of bounded-below length.'}
---
## Statement

Fix an integer $k$. If $f : I \to X$ is a path from $x$ to $y$ such that every word $f(t)$ has length at least $k$, then $x$ and $y$ have the same support strictly below $k$.

## Proof

Let $U_k = X \setminus K_{k-1}$ be the set of words in $X$ of length at least $k$. For each finite subset $F \subseteq \{i \in \mathbb{Z} : i < k\}$, let $A_F$ be the set of words in $U_k$ whose support strictly below $k$ is $F$.

*Each $A_F$ is finite.* Choose an integer $a \le k$ such that $a \le i$ for every $i \in F$. For any word $w \in A_F$, every index $i$ in its support either satisfies $i < k$ (so $i \in F$ and hence $i \ge a$) or satisfies $i \ge k \ge a$. If the support of $w$ is nonempty, its least element is at least $a$, so the length of $w$ is at most $-a$; if its support is empty, its length is at most $0$. Thus every word in $A_F$ has length in the finite integer interval $[k, \max(0, -a)]$ and support contained in $[a, \max(0, -a)]$, leaving only finitely many possibilities.

*Each preimage $f^{-1}(A_F)$ is closed in $I$.* For any $z \in A_F$ and any truncation $w \in T_z \cap U_k$, the word $w$ has length at least $k$ and agrees with $z$ on $\{i \in \mathbb{Z} : i < k\}$, so $w \in A_F$. Conversely, every $z \in A_F$ lies in $T_z \cap U_k$. Since $f(I) \subseteq U_k$, it follows that $f^{-1}(A_F) = f^{-1}\!\bigl(\bigcup_{z \in A_F} T_z\bigr)$. Because $A_F$ is finite and each [point closure $T_z$](point-closures.md) is closed in $X$, the union $\bigcup_{z \in A_F} T_z$ is closed in $X$, and hence $f^{-1}(A_F)$ is closed in $I$.

There are only countably many finite subsets $F$ of $\{i \in \mathbb{Z} : i < k\}$, and the sets $f^{-1}(A_F)$ are pairwise disjoint closed subsets of $I$ whose union is $I$. By [Sierpiński's theorem on countable partitions of continua](../../../theorems/sierpinski-theorem.md), at most one of the sets $f^{-1}(A_F)$ is nonempty. Therefore $f(0) = x$ and $f(1) = y$ belong to the same set $A_F$, so they have the same support strictly below $k$. $\blacksquare$
