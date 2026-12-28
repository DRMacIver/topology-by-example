---
value: true
status: lean
lean: TopologyByExample.LambdaBranches.strict
---
## Proof

Let $x\in\bigcap_n\overline{D_n}$. For each $n$ choose an ultrafilter
$p_n$ containing $D_n$ and all neighbourhoods of $x$.
We first assign a branch $b_n$ to each $p_n$ so that for any closed set
$K\subseteq 2^{\mathbb N}$ missing $b_n$,
$$
T_K=\{x\}\cup\{s:\text{for every }b\in K,\ s\notin P_b\}\in p_n.
$$

If $p_n$ is principal, it is at $x$ since the space is [$T_1$](t1.md).
Any branch will do. Otherwise $p_n$ contains the words of length
greater than $i$ for each $i$. Exactly one letter occurs at position
$i$ on a set of words in $p_n$. Take that letter as $b_n(i)$.
If $K$ is closed and misses $b_n$, compactness gives finitely many
positions such that every member of $K$ differs from $b_n$ in at least
one of those positions. The words matching $b_n$ at all those positions
form a member of $p_n$ contained in $T_K$.

Put $C=\{b_n:n\in\mathbb N\}$. By the
[$\lambda'$ property](index.md) there are countably many closed sets
$K_j$ disjoint from $C$ covering $H\setminus C$.
Consider the following countably many sets, each belonging to every $p_n$.

* The sets $T_{K_j}$.
* The complements of $P_b$ for $b\in H\cap C$ with $x\notin P_b$.
* The complements of all singletons other than $\{x\}$.

Choose $s_n\in D_n$ in the first $n$ of these sets, possible by
finite intersection in $p_n$. If $b\in H\setminus C$ and $x\notin P_b$,
then some $K_j$ contains $b$ and $T_{K_j}$ misses $P_b$. Thus every
basic neighbourhood of $x$ eventually contains $s_n$. $\blacksquare$
