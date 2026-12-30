---
name: 'The $\alpha$-properties of a line of common limits'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.LimitLine.space_iff
---
## Statement

Fix a point $x$ of a space $X$. Write $\mathcal I_x$ for the family
of sets $A\subseteq X$ such that every neighbourhood of $x$ contains
all but finitely many points of $A$.

On the disjoint union $L_x=X\sqcup\mathbb R$, declare $U$ open if
$U\cap\mathbb R$ is open in the usual topology and, whenever this
trace is nonempty, $A\setminus U$ is finite for each $A\in\mathcal I_x$.
This defines a topology by closure of the finite sets under finite unions.

For each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md), the space $L_x$ has the
property if and only if the selection requirement holds at $x$ in $X$.

## Proof

Write $S\to p$ when every neighbourhood of $p$ contains all but
finitely many points of $S$, allowing finite $S$. At $r\in\mathbb R$,
$$
S\to r\text{ in } L_x
\quad\Longleftrightarrow\quad
S\cap X\in\mathcal I_x
\quad\text{and}\quad
S\cap\mathbb R\to r\text{ in }\mathbb R.
$$
For necessity, test first with the whole line together with a
neighbourhood of $x$, then with all of $X$ together with an open
interval about $r$. The converse follows from the open-set test.

*From the line to $x$.* A selection problem at $x$ in $X$ can be
posed at any $r$
using the same input sets. Every solution lies in their union,
so gives a solution in $X$.

*From $x$ to the line.* Assume the requirement at $x$. Points of
the copy of $X$
are isolated, so consider input sets $S_n\to r$ at a point of the
line. Put $D_n=S_n\cap X$ and $R_n=S_n\cap\mathbb R$. Take a decreasing
neighbourhood base $(V_n)$ at $r$ in the line and set
$B=\bigcup_n(R_n\cap V_n)$. Then $R_n\setminus B$ is finite for each
$n$, and $B\to r$ because only the first $m$ terms can contribute
points outside $V_m$, each contributing finitely many.

If only finitely many $D_n$ are infinite, let $A$ be their union.
Then $A\in\mathcal I_x$ and $A\cup B$ contains almost all of every
$S_n$. Otherwise apply the requirement at $x$ to the infinite $D_n$,
listed in increasing order of their indices. Disjoint inputs retain
disjoint traces. Let $A$ be the resulting selection. Now $A\cup B$
converges to $r$ and retains every required intersection on the
selected indices. For $\alpha_1$ and $\alpha_2$, the indices with
finite $D_n$ are also covered since $B$ contains almost all of their
infinite real traces. $\blacksquare$
