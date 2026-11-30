---
name: The open sets form a chain
status: lean
lean: Topology.IsUpper.isChain_isOpen
order: 1
---
## Statement

Let $X$ be a linearly ordered set with its right order topology. For any two open sets $U$ and
$V$, either $U \subseteq V$ or $V \subseteq U$.

## Proof

Every open set $U$ is an *upper set*: $x \in U$ and $x \le y$ imply $y \in U$. Indeed $X$, $\emptyset$
and each ray $(a, \to)$ are upper sets, and so are finite intersections and arbitrary unions of
upper sets, which give every open set.

Suppose $U \not\subseteq V$ and $V \not\subseteq U$, and choose $u \in U \setminus V$ and
$v \in V \setminus U$. If $u \le v$, then $v \in U$, as $U$ is an upper set, a contradiction; if
$v \le u$, then $u \in V$, as $V$ is an upper set, again a contradiction. $\blacksquare$
