---
name: 'Open sets with σ-discrete assigned subspaces'
kind: general
concerns:
  properties: [sigma-discrete]
status: lean
lean: TopologyByExample.ScatteredBy.discrete_assignment
---
## Statement

Suppose every nonempty closed subspace of $X$ has a nonempty
relatively open [$\sigma$-discrete](../properties/sigma-discrete.md)
subspace. There are open sets $V_i$ indexed by $i\in X$ and a map
$a:X\to X$ such that $x\in V_{a(x)}$ for every $x$, each fibre of $a$
is $\sigma$-discrete and
$$
x\in V_{a(y)},\quad y\in V_{a(x)}\quad\Longrightarrow\quad a(x)=a(y).
$$

## Proof

Choose open sets in succession by transfinite recursion. While the
closed remainder is nonempty, take an open set whose intersection
with it is nonempty and $\sigma$-discrete. At limit stages use the
complement of the union of all previously chosen sets as the remainder.
Index each open set by a point it removes from the remainder. These
indices are distinct, so the process must terminate with a cover.

Put $V_i=\varnothing$ at unused indices. Assign each $x$ the index
$a(x)$ of the first chosen set covering it. The fibre consists exactly
of the points removed at that stage. The two inclusions in the
statement put each assigned stage no later than the other, proving
the assertion. $\blacksquare$
