---
name: Which upper sets are open
status: lean
lean: Topology.IsUpper.isOpen_iff_of_isUpperSet
order: 2
---
## Statement

Let $X$ be a linearly ordered set with its right order topology, and let $U \ne X$ be an upper
set: $x \in U$ and $x \le y$ imply $y \in U$. Then $U$ is open if and only if, whenever $U$ has a
least element $m$, there is $a < m$ with no point of $X$ strictly between $a$ and $m$.

## Proof

*If the condition holds.* Let $x \in U$. If some $y \in U$ has $y < x$, then the open ray
$(y, \to)$ contains $x$ and lies in $U$, since $U$ is an upper set. Otherwise $x$ is the least
element of $U$; choose $a < x$ with nothing strictly between $a$ and $x$. Every $z > a$ then
satisfies $z \ge x$, so $z \in U$, and the open ray $(a, \to)$ contains $x$ and lies in $U$. So $U$
is a union of open rays, and open.

*If $U$ is open.* Let $m$ be the least element of $U$. The open set $U$ contains an open set of the
base containing $m$, either $X$ or an open ray $(a, \to)$ with $a < m$; it is not $X$, since
$U \ne X$. If some $y$ satisfied $a < y < m$, then $y \in (a, \to) \subseteq U$ would be a point of
$U$ below its least element. So nothing lies strictly between $a$ and $m$. $\blacksquare$
