---
value: false
status: lean
lean: TopologyByExample.FiniteSetWords.not_compactCountableCharacter
---
Let $K$ be a nonempty compact subset. It is [$T_0$](t0.md), so it
has a [point $x$ closed in $K$](../../theorems/compact-t0-nonempty-implies-has-closed-point.md).
Take an open set $V$ of $X$ with $V\cap K=K\setminus\{x\}$. Since $V$
is an upper set missing $x$, it misses every child of $x$.

Suppose $K$ has a countable outer base $U_0,U_1,\ldots$, allowing repetitions. For each $n$
choose a child $x\star A_n$ in $U_n$. This is possible since $U_n$
contains a ray $R(x\star B)$ and any strict finite enlargement of $B$
gives such a child.

Choose $r\in\mathbb R\setminus\bigcup_n A_n$. The open set
$$
V\cup R(x\star\{r\})
$$
contains $K$ but misses every $x\star A_n$, since $\{r\}$ is not
contained in any $A_n$. Thus it contains no $U_n$, a contradiction.
$\blacksquare$
