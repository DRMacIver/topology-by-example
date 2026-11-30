---
name: Compact subsets are the closed sets meeting each spine finitely
status: lean
lean: TopologyByExample.MetricFan.isCompact_iff
order: 2
---
## Statement

A set $K \subseteq X$ is compact if and only if it is closed and meets each spine
$S_m$ in a finite set.

## Proof

*If $K$ is compact.* It is closed, since $X$ is a metric space. Each spine $S_m$ is
closed: its complement is open by [the description of the open sets](open-sets.md), since
it contains every spine $S_k$ with $k > m$. So $K \cap S_m$ is compact. Its points are
isolated, so it is covered by the open singletons of its points, and a finite subcover
shows that it is finite.

*If $K$ is closed and meets each spine in a finite set.* If $v \notin K$, then
$X \setminus K$ is an open set containing $v$, so by
[the description of the open sets](open-sets.md) it contains every spine $S_m$ with
$m \ge N$ for some $N$. Then $K$ lies in $S_1 \cup \dots \cup S_{N-1}$ and meets each of
these finitely many spines in a finite set, so $K$ is finite, hence compact. If
$v \in K$, let $\mathcal{U}$ be an open cover of $K$ and $U \in \mathcal{U}$ a member
containing $v$. It contains every spine $S_m$ with $m \ge N$ for some $N$, so the points
of $K$ outside $U$ lie in $S_1 \cup \dots \cup S_{N-1}$ and are finitely many; finitely
many further members of $\mathcal{U}$ cover them. $\blacksquare$
