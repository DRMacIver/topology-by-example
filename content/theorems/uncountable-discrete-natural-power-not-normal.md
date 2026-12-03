---
name: Uncountable powers of the discrete naturals are not normal
kind: general
status: lean
lean: TopologyByExample.StoneProduct.not_normalSpace
concerns:
  properties: [normal]
references:
  - {source: stone-1948-products, locator: "Theorem 3, pp. 980–981"}
---
## Statement

For every uncountable set $J$, the product $\mathbb{N}^J$ of discrete copies of $\mathbb{N}$ is not [normal](../properties/normal.md).

## Proof

For $k \in \{0, 1\}$, let $A_k \subseteq \mathbb{N}^J$ consist of all functions $x : J \to \mathbb{N}$ whose fibres $x^{-1}(\{m\})$ at every $m \ne k$ have at most one element. Each $A_k$ is closed in $\mathbb{N}^J$: if $x \notin A_k$, there are distinct $i, j \in J$ with $x(i) = x(j) \ne k$, and the basic open set $\{z \in \mathbb{N}^J : z(i) = x(i),\; z(j) = x(j)\}$ is a neighbourhood of $x$ disjoint from $A_k$. Moreover, $A_0 \cap A_1 = \emptyset$: any function in $A_0 \cap A_1$ would have at most one preimage for every $m \in \mathbb{N}$ and would therefore be an injection $J \to \mathbb{N}$, impossible because $J$ is uncountable.

Suppose for contradiction that $U, V \subseteq \mathbb{N}^J$ are open sets with $A_0 \subseteq U$ and $A_1 \subseteq V$. Call an injective function $p : D \to \{2, 3, \dots\}$ on a finite subset $D \subseteq J$ a *finite assignment*. We construct recursively an increasing sequence of finite sets $D_0 \subseteq D_1 \subseteq \dots$ in $J$, compatible finite assignments $p_n : D_n \to \{2, 3, \dots\}$, and finite sets $F_n \subseteq J$ as follows. Start with $D_0 = \emptyset$ and $p_0 = \emptyset$. Given $p_n$ on $D_n$, extend $p_n$ by $0$ outside $D_n$ to obtain a function $x_n \in A_0 \subseteq U$. Because $U$ is open in the product topology, there is a finite subset $F_n \subseteq J$ such that every function agreeing with $x_n$ on $F_n$ lies in $U$. Put $D_{n+1} = D_n \cup F_n$, and extend $p_n$ to an injective map $p_{n+1} : D_{n+1} \to \{2, 3, \dots\}$ by assigning distinct unused values at least $2$ to the finitely many coordinates in $F_n \setminus D_n$.

Define $y \in \mathbb{N}^J$ by setting $y(j) = p_n(j)$ if $j \in D_n$ for some $n$, and $y(j) = 1$ if $j \notin \bigcup_{k \in \mathbb{N}} D_k$. Because the assignments $p_n$ are compatible, injective, and take values at least $2$, every fibre of $y$ at values other than $1$ has at most one element, so $y \in A_1 \subseteq V$. Choose a finite subset $G \subseteq J$ such that every function agreeing with $y$ on $G$ lies in $V$. Since $G \cap \bigcup_{k \in \mathbb{N}} D_k$ is finite and $(D_k)$ is increasing, there is $n \in \mathbb{N}$ such that $G \cap \bigcup_{k \in \mathbb{N}} D_k \subseteq D_n$.

Define $z \in \mathbb{N}^J$ to equal $x_n$ on $F_n$ and $y$ on $J \setminus F_n$. By choice of $F_n$, we have $z \in U$. For any $j \in G$, if $j \notin F_n$ then $z(j) = y(j)$; if $j \in F_n$ then $j \in D_{n+1} \subseteq \bigcup_{k \in \mathbb{N}} D_k$, so $j \in G \cap \bigcup_{k \in \mathbb{N}} D_k \subseteq D_n$, whence $z(j) = x_n(j) = p_n(j) = y(j)$. Thus $z$ agrees with $y$ on $G$, so $z \in V$. Hence $z \in U \cap V$, showing that $A_0$ and $A_1$ cannot be separated by disjoint open sets. $\blacksquare$
