---
name: Compact families of infinite supports have bounded enumerations
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_bound_of_compact_disjoint_finiteSupport
references:
- source: tsaban-2017-selection
  locator: Lemma 1.3 and the concentration arguments of §§1–2
---
## Statement

Identify each subset of $\mathbb{N}$ with its characteristic function in Cantor space $2^{\mathbb{N}}$, and let $Q \subseteq 2^{\mathbb{N}}$ be the set of finite subsets of $\mathbb{N}$. If $K \subseteq 2^{\mathbb{N}}$ is compact and $K \cap Q = \emptyset$, then there is a function $g : \mathbb{N} \to \mathbb{N}$ such that the increasing enumeration $a : \mathbb{N} \to \mathbb{N}$ of every member of $K$ satisfies
$$a(n) \le g(n) \qquad (n \in \mathbb{N}).$$

## Proof

Every element of $K$ is an infinite subset of $\mathbb{N}$. For each $n \in \mathbb{N}$, let $e_n(A)$ denote the $n$-th element (indexed from $0$) in the increasing enumeration of an infinite subset $A \subseteq \mathbb{N}$. If $e_n(A) = m$, then every infinite subset $B \subseteq \mathbb{N}$ whose characteristic function agrees with that of $A$ on $\{0, 1, \dots, m\}$ also satisfies $e_n(B) = m$. These sets form basic open neighbourhoods in $2^{\mathbb{N}}$, so $e_n$ is continuous from $2^{\mathbb{N}} \setminus Q$ to the discrete space $\mathbb{N}$.

Hence $e_n(K)$ is a compact subset of the discrete space $\mathbb{N}$, and is therefore finite. Set $g(n) = \max e_n(K)$ when $K$ is nonempty, and $g(n) = 0$ when $K$ is empty. Then $e_n(A) \le g(n)$ for every $A \in K$ and every $n \in \mathbb{N}$. $\blacksquare$
