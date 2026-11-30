---
name: A base
status: lean
lean: TopologyByExample.StrongParallelLine.isTopologicalBasis
order: 1
---
## Statement

The sets $[a, b) \times \{1\}$ and $\big((a, b] \times \{0\}\big) \cup \big((a, b) \times \{1\}\big)$,
for $0 \le a < b \le 1$, form a base of $X$. In the order of $D$ they are the sets
$\{s \in B : p \le s < q\}$ and $\{s : p < s \le q\}$ for $p = (a, 1)$ and $q = (b, 0)$.

## Proof

*The sets are open.* For $p = (a, 1)$ the ray $\{s : s \ge p\}$ is open in $D$: it is all of $D$
if $a = 0$, and otherwise equals the open ray $\{s : s > (a, 0)\}$, since no point lies strictly
between $(a, 0)$ and $(a, 1)$. In the same way, for $q = (b, 0)$ the ray $\{s : s \le q\}$ is open in
$D$: it is all of $D$ if $b = 1$, and otherwise equals $\{s : s < (b, 1)\}$. So
$\{s : p \le s < q\}$ and $\{s : p < s \le q\}$ are open in $D$, hence in $X$, and the first meets
the open set $B$ in an open set of $X$.

*Every open set is a union of them.* Let $U$ be open in $X$ and $r \in U$.

- If $r = (x, 1) \in B$, then $U$ contains $V \cap B$ for some neighbourhood $V$ of $r$ in $D$,
  and so $\{s \in B : r \le s < u\}$ for some $u > r$. Then $c = \pi(u) > x$ and $(c, 0) \le u$, so
  the basic set $\{s \in B : r \le s < (c, 0)\} = [x, c) \times \{1\}$ contains $r$ and lies in $U$.
- If $r = (x, 0) \in A$, then $U$ contains a neighbourhood of $r$ in $D$, since $B$ is the only
  generator added and it does not contain $r$, and so $\{s : l < s \le r\}$ for some $l < r$. Then
  $c = \pi(l) < x$ and $l \le (c, 1)$, so the basic set $\{s : (c, 1) < s \le r\}$ contains $r$ and
  lies in $U$. $\blacksquare$
