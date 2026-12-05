---
value: false
status: lean
lean: TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
---
Suppose $\{0, 1\}^{I}$ had a basis $\mathcal{B}$ of cardinality at most $\mathfrak{c}$, where $I = \mathcal{P}(\mathbb{R})$. For each basic open set $U \in \mathcal{B}$, let $K(U)$ be the finite set of coordinates on which a basic cylinder inside $U$ around a fixed point depends, or more directly, for each $U \in \mathcal{B}$ containing the constantly-$0$ point $\mathbf{0}$, choose a basic cylinder depending on a finite set of coordinates $F(U) \subseteq I$ such that $\{x : \forall i \in F(U),\; x(i) = 0\} \subseteq U$. Every subbasic neighbourhood $\{x : x(s) = 0\}$ ($s \in I$) of $\mathbf{0}$ contains some $U \in \mathcal{B}$ with $\mathbf{0} \in U$, which forces $s \in F(U)$ since otherwise changing coordinate $s$ from $0$ to $1$ would stay in $U$. Thus $I = \bigcup \{F(U) : U \in \mathcal{B},\; \mathbf{0} \in U\}$, giving $|I| \le |\mathcal{B}| \cdot \aleph_0 \le \mathfrak{c}$, contradicting $|I| = 2^{\mathfrak{c}} > \mathfrak{c}$. $\blacksquare$
