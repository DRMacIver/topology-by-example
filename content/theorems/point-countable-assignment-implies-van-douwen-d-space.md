---
name: Point-countable neighbourhood assignments give D-spaces
kind: general
status: lean
lean: TopologyByExample.PointCountableAssignment.vanDouwen
concerns:
  properties: [t1, van-douwen-d-space]
references:
  - {source: nyikos-screenable-dowker, locator: "p. 10", note: "the argument that left-separated spaces are D-spaces"}
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space. Suppose each $x\in X$ has
an open neighbourhood $V_x$ such that for every $y$ only countably many
indices $x$ satisfy $y\in V_x$. Then $X$ is a
[D-space](../properties/van-douwen-d-space.md).

## Proof

For each $a\in X$ start with $\{a\}$ and repeatedly adjoin all $x$
such that $V_x$ contains a point already present. The union $C_a$ of the
first countably many stages is countable. If $y\in C_a$ and $y\in V_x$,
then $x\in C_a$.

Well-order the indices $a$ and let $b(x)$ be the first $a$ with
$x\in C_a$. Order the points by $b(x)$, enumerating each set of points
with the same index in order type at most $\omega$. If $y\in V_x$ then
$b(x)\le b(y)$. Thus $V_x$ contains only finitely many predecessors
of $x$ in this new well-order. Delete these points to obtain an open
neighbourhood $U_x$.

Given any open neighbourhood assignment $N$, put $W_x=U_x\cap N(x)$.
Traverse the new well-order, selecting $x$ precisely when no earlier
selected $z$ has $x\in W_z$. The selected $W_x$ cover $X$. Each contains
only its own centre among selected points, since it contains no
predecessors and its later points are skipped. The centres are therefore
discrete. They are closed as well, since an unselected point has an open
neighbourhood obtained by removing the centre from a selected $W_x$
containing it. $\blacksquare$
