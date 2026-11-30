---
name: Compact if and only if empty or with a least element
status: lean
lean: Topology.IsUpper.compactSpace_iff
order: 7
---
## Statement

Let $X$ be a linearly ordered set with its right order topology. Then $X$ is compact if and only
if $X$ is empty or has a least element.

## Proof

*If $X$ is empty or has a least element.* The empty space is compact. If $m$ is the least element,
then $X = [m, \to)$, which is compact since [closed rays are compact](closed-rays-compact.md).

*If $X$ is compact.* Suppose that $X$ is nonempty and has no least element. Then every $x \in X$
has some $a < x$, so the open rays $(a, \to)$, $a \in X$, cover $X$. By compactness finitely many
of them, $(a_1, \to), \dots, (a_n, \to)$, cover $X$, and $n \ge 1$ since $X$ is nonempty. The
least of $a_1, \dots, a_n$ lies in none of these rays, a contradiction. $\blacksquare$
