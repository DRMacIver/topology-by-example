---
value: true
status: lean
lean: TopologyByExample.ArensWithBridges.weak
---
The space $A$ is [symmetrizable](../arens-space/symmetrizable.md), so
it has a [countable weak base at each point](../../theorems/symmetrizable-implies-weakly-first-countable.md).
Write $B_n(a)$ for the decreasing sets of this weak base at $a\in A$.
Choose an injection $e\colon X\to\mathbb N$ by [countability](countable.md).

Use the following sets $V_n(a)$ to test openness in $X$.

- At a grid point use $B_n(a)$.
- At a column limit or at $z$ use $B_n(a)\cup\{p\}$.
- At the hub use $\{p\}$.
- At $c_{i,j}$ use $\{c_{i,j},x_{i,j},p\}$.
- At $\infty$ use $\{\infty,p\}\cup\{b\in X:e(b)\ge n\}$.

At each point the sets decrease and contain that point.

*Open sets pass the tests.* Let $U$ be open. At each $a\in U\cap A$
some $B_n(a)$ lies in $U\cap A$, and $p\in U$ whenever the test at $a$
requires it. At the hub and the bridges the tests follow from the
definition of openness. If $\infty\in U$, then $p\in U$ and we can choose
$n$ greater than every label in the finite set $e[X\setminus U]$.
This gives $V_n(\infty)\subseteq U$.

*Sets passing the tests are open.* If each $a\in U$ has some
$V_n(a)\subseteq U$, then the trace on $A$ passes the original tests
and is open there. The tests also force the required occurrences of the
hub and grid points. If $\infty\in U$, every point outside $U$ has label
below a common bound. There are only finitely many such points by
injectivity of $e$. Thus all four conditions for openness hold.
$\blacksquare$
