---
name: Compact if and only if empty or with a least element
status: lean
lean: Topology.IsUpperSet.compactSpace_iff
order: 3
---
## Statement

Let $X$ be a linearly ordered set with its closed-ray topology. Then $X$ is compact if and only
if $X$ is empty or has a least element.

## Proof

*If $X$ is empty or has a least element.* The empty space is compact. If $m$ is the least element,
the only upper set containing $m$ is $X$ itself. So in any open cover of $X$ the member containing
$m$ is $X$, and it alone covers $X$.

*If $X$ is compact.* The closed rays $[x, \to)$, $x \in X$, are open and cover $X$, so finitely
many of them, $[x_1, \to), \dots, [x_n, \to)$, cover $X$. If $X$ is nonempty then $n \ge 1$, and
the least of $x_1, \dots, x_n$ is the least element of $X$: every point of $X$ lies above one of
the $x_i$. $\blacksquare$
