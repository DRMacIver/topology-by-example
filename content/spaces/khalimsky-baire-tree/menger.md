---
value: false
status: lean
lean: TopologyByExample.KhalimskyBaireTree.not_menger
---
Let $T_0 = T_B \setminus B$ be the set of all vertices and edges of $G$; it is open in $T_B$. For each $n, k \in \mathbb{N}$, define the open set
$$W_{n, k} = \bigcup \{N_s : s \in \mathbb{T},\ |s| = n + 1,\ s(n) = k\},$$
so that a branch $x \in B$ belongs to $W_{n, k}$ if and only if $x(n) = k$. For each $n \in \mathbb{N}$, the family $\mathcal{U}_n = \{T_0\} \cup \{W_{n, k} : k \in \mathbb{N}\}$ is an open cover of $T_B$.

Suppose for each $n \in \mathbb{N}$ we choose a finite subfamily $\mathcal{F}_n \subseteq \mathcal{U}_n$. Since the sets $W_{n, k}$ ($k \in \mathbb{N}$) are pairwise distinct (the constant branch with value $k$ belongs to $W_{n, k'}$ only when $k' = k$), only finitely many $k \in \mathbb{N}$ satisfy $W_{n, k} \in \mathcal{F}_n$. Choose $x(n) \in \mathbb{N}$ such that $W_{n, x(n)} \notin \mathcal{F}_n$. Then the branch $x \in B$ does not lie in $T_0$ and, for every $n \in \mathbb{N}$, does not lie in any member of $\mathcal{F}_n$. Hence $\bigcup_{n \in \mathbb{N}} \mathcal{F}_n$ does not cover $T_B$, so $T_B$ is not Menger. $\blacksquare$
