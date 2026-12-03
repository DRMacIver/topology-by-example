---
name: Gamma selections from concentration
kind: general
status: lean
lean: TopologyByExample.ScaleSets.sOne_gamma_open_of_concentrated
references:
- source: tsaban-2017-selection
  locator: Corollary 1.14
---
## Statement

Let $Q \subseteq A \subseteq 2^{\mathbb{N}}$, where $Q$ is nonempty and countable. If $A$ is [$\mathfrak{d}$-concentrated](bounding-scale-concentration.md) on $Q$, then $A$ satisfies [$S_1(\Gamma, \mathcal{O})$](selection-principles.md).

## Proof

Let $(\mathcal{U}_k)_{k \in \mathbb{N}}$ be a sequence of open $\gamma$-covers of $A$. Partition $\mathbb{N}$ into the even indices $\{2n : n \in \mathbb{N}\}$ and the odd indices $\{2n + 1 : n \in \mathbb{N}\}$.

Because $Q$ is nonempty and countable, enumerate it (with repetitions if finite) as $(q_n)_{n \in \mathbb{N}}$. For each $n \in \mathbb{N}$, choose $V_n \in \mathcal{U}_{2n}$ with $q_n \in V_n$. The union $\bigcup_{n \in \mathbb{N}} V_n$ is open in $A$ and contains $Q$, so we may write $\bigcup_{n \in \mathbb{N}} V_n = A \cap W$ for an open subset $W \subseteq 2^{\mathbb{N}}$ containing $Q$. Because $A$ is $\mathfrak{d}$-concentrated on $Q$, the remainder $R = A \setminus W$ satisfies $|R| < \mathfrak{d}$.

Each $\gamma$-cover $\mathcal{U}_{2n+1}$ is infinite, so for every $n \in \mathbb{N}$ we may choose a sequence $(U_{n,m})_{m \in \mathbb{N}}$ of pairwise distinct members of $\mathcal{U}_{2n+1}$. Every point $x \in R$ lies in all but finitely many members of $\mathcal{U}_{2n+1}$, so there is $f_x(n) \in \mathbb{N}$ such that $x \in U_{n,m}$ for all $m \ge f_x(n)$. Because $|\{f_x : x \in R\}| \le |R| < \mathfrak{d}$, the family $\{f_x : x \in R\}$ is not dominating, so there exists a function $g : \mathbb{N} \to \mathbb{N}$ that is not eventually bounded above by any $f_x$. Consequently, for each $x \in R$ there is some $n \in \mathbb{N}$ with $f_x(n) < g(n)$, and hence $x \in U_{n, g(n)}$.

Selecting $V_n \in \mathcal{U}_{2n}$ and $U_{n, g(n)} \in \mathcal{U}_{2n+1}$ chooses one member from each $\mathcal{U}_k$, and their union covers both $A \cap W$ and $R = A \setminus W$, hence all of $A$. $\blacksquare$
