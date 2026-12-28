---
value: true
status: lean
lean: TopologyByExample.BranchTails.stronglyFrechet
---
## Proof

Suppose $A_0\supseteq A_1\supseteq\cdots$ and
$x\in\bigcap_n\overline{A_n}$. The $A_n$ and the neighbourhoods of $x$
have the finite intersection property. Extend them to an ultrafilter $p$.
Given countably many members of $p$, we can choose $a_n\in A_n$
eventually in each of them by imposing the first $n$ requirements
at step $n$.

For each [row](index.md) require $a_n$ to avoid that row, except that
in the row of $x$ allow all points up to the height of $x$. Each requirement
is an open neighbourhood of $x$.

For $i,j\in\mathbb N$ let $D_{ij}$ consist of points whose row has
length greater than $i$ and $i$th letter $j$, counting from zero.
Whenever $D_{ij}\notin p$, include its complement among the requirements.
There is at most one infinite word $b$ with $D_{i,b(i)}\in p$ for every $i$,
since distinct letters at the same position give disjoint sets.
If there is such a $b$ and $x\notin C_b$, include the open neighbourhood
$X\setminus C_b$ as well.

These countably many requirements suffice. Indeed, for any $b$ with
$x\notin C_b$ the chosen points eventually avoid $C_b$. For the exceptional
word this was required directly. Otherwise choose $i$ with $D_{i,b(i)}\notin p$.
The points of $C_b$ outside $D_{i,b(i)}$ lie in the first $i+1$ rows
along $b$. The row requirements eventually exclude all these points
since $C_b$ is upward closed within each row and misses $x$.
Every open neighbourhood of $x$ can omit points only in finitely
many rows and finitely many such $C_b$, and contains the points up to $x$
in its own row. Thus $a_n\to x$. $\blacksquare$
