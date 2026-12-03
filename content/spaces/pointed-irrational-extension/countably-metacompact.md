---
value: false
status: lean
lean: TopologyByExample.PointedIrrationalExtension.not_countablyMetacompactSpace
---
Enumerate $\mathbb{Q} = \{q_0, q_1, \dots\}$ without repetition, and for each
$n \in \mathbb{N}$ let $F_n = \{q_k : k \ge n\}$. Each $F_n$ is closed in $X$:
for every $x \notin F_n$, the basic open neighbourhood $\{x\} \cup \mathbb{P}$
of $x$ is disjoint from $F_n$. The sequence $(F_n)$ decreases with
$\bigcap_{n \in \mathbb{N}} F_n = \emptyset$, and each $F_n$ is dense in the
Euclidean real line because it omits only finitely many rationals.

Suppose for contradiction that $X$ is countably metacompact. The
[decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md)
gives open sets $G_n \supseteq F_n$ in $X$ with $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$.
Because [the closure of every open set in $X$ agrees with its Euclidean closure](results/closures-of-open-sets.md),
each $G_n$ has closure containing the Euclidean closure of $F_n$, namely
$\mathbb{R}$, so each $G_n$ is dense in $X$. Since $X$ is a
[Baire space](baire.md), the countable intersection $\bigcap_{n \in \mathbb{N}} G_n$
is dense in $X$ and hence nonempty, a contradiction. $\blacksquare$
