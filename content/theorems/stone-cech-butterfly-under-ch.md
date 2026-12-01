---
name: Butterfly wings in the Stone–Čech remainder under CH
kind: general
concerns: {properties: [normal]}
status: lean
lean: TopologyByExample.StoneCechRemainder.exists_butterfly_of_ch
axioms: [ch]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). For every point $p$ of $\mathbb N^*=\beta\mathbb N\setminus\mathbb N$, there are disjoint open sets $U,V\subseteq\mathbb N^*$ such that
$$U\cup V=\mathbb N^*\setminus\{p\},\qquad p\in\overline U\cap\overline V.$$

## Proof

For $A\subseteq\mathbb N$, write $A^*$ for the basic clopen set of free ultrafilters containing $A$. This set is nonempty exactly when $A$ is infinite. Also, $A^*\cap B^*=\varnothing$ exactly when $A\cap B$ is finite. Write $A\subseteq^*B$ when $A\setminus B$ is finite; then $A^*\subseteq B^*$.

*Countable intersections.* Suppose $A_n\in p$ for every $n$. Each finite intersection $\bigcap_{k\le n}A_k$ is infinite. Choose $a_n>n$ in that intersection. The infinite set $S=\{a_n:n\in\mathbb N\}$ satisfies $S\subseteq^*A_n$ for every $n$. Split an infinite subset of $S$ into two infinite pieces; at least one is absent from $p$. Split that piece again into infinite sets $E,F$. Their basic sets are nonempty, disjoint, omit $p$, and lie in every $A_n^*$.

*Countable separation.* Suppose $(A_n)$ and $(B_n)$ satisfy $A_n\cap B_m$ finite for every $n,m$. Set
$$C=\bigcup_n\left(A_n\setminus\bigcup_{k\le n}B_k\right).$$
The set $A_n\setminus C$ is contained in $\bigcup_{k\le n}(A_n\cap B_k)$, and $B_m\cap C$ is contained in $\bigcup_{n<m}(A_n\cap B_m)$. Both are finite. Thus $C^*$ contains every $A_n^*$ and misses every $B_m^*$.

*Construction of the wings.* Under CH, enumerate all basic neighbourhoods of $p$ as $(N_\alpha^*)_{\alpha<\omega_1}$. At stage $\alpha$, the earlier pairs of basic pieces form two disjoint countable unions, each omitting $p$. The countable-intersection argument gives disjoint nonempty basic sets $E^*,F^*$ inside $N_\alpha^*$ and outside every earlier piece, both omitting $p$. Let $C^*$ separate the two earlier unions. Add
$$\left(C^*\setminus N_\alpha^*\right)\cup E^*
\quad\text{and}\quad
\left((C^*)^c\setminus N_\alpha^*\right)\cup F^*$$
to the respective wings. These are basic clopen sets. They avoid $p$, preserve disjointness of the two unions, cover the complement of $N_\alpha^*$, and both meet $N_\alpha^*$. Empty or finite collections of earlier pieces are treated by padding them with empty sets.

Take the unions of the pieces over all stages. They are disjoint open sets omitting $p$. Every other point is excluded by some basic neighbourhood of $p$, so the two wings cover the punctured remainder. Each basic neighbourhood of $p$ meets both wings at its assigned stage. Hence $p$ belongs to both closures. $\blacksquare$
