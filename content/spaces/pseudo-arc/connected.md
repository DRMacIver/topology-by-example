---
value: true
status: lean
lean: instance
---
Suppose for contradiction that $P = A \cup B$ for two disjoint nonempty closed
subsets $A$ and $B$ of $P$. Since $P$ is [compact](compact.md), $A$ and $B$ are
disjoint nonempty compact subsets of $\mathbb{R}^2$, so the distance
$\delta = \inf\{d(a, b) : a \in A,\ b \in B\}$ is positive. Let $U$ and $V$ be
the open $(\delta/3)$-neighbourhoods of $A$ and $B$ in $\mathbb{R}^2$; then
$d(u, v) \ge \delta/3 > 0$ for all $u \in U$ and $v \in V$.

As noted in the proof of [compactness](compact.md), $P$ is the decreasing
intersection of the compact sets $K_n = \overline{\bigcup C_n}$
($n \in \mathbb{N}$). Since $P \subseteq U \cup V$ and $U \cup V$ is open in
$\mathbb{R}^2$, compactness gives $M \in \mathbb{N}$ such that
$\bigcup C_n \subseteq K_n \subseteq U \cup V$ for all $n \ge M$. Choose
$n \ge \max(M, 1)$ large enough that the metric crookedness bound $1/(n + 1)$ of
$C_n$ is less than $\delta/3$; taking $i = j$ in the metric crookedness property
shows that every link of $C_n$ has diameter at most $1/(n + 1) < \delta/3$ and
therefore lies entirely in $U$ or entirely in $V$. Because consecutive links
of $C_n$ intersect and $U \cap V = \emptyset$, induction along the chain places
every link in the same set ($U$ or $V$). Hence $P \subseteq U$ or
$P \subseteq V$, contradicting the nonemptiness of $A$ and $B$. $\blacksquare$
