---
value: true
status: lean
lean: TopologyByExample.OmittedRows.compactBounded
---
Every nonempty open set contains a tail of some row. For each
member of a sequence $U_n$ of such sets, choose
$x_n=(i_n,m_n)\in U_n$ with $m_n\ge n$.

The set $K=\{p\}\cup\{x_n:n\in\mathbb N\}$ is compact. Given
an open cover of $K$, a member containing $p$ contains a basic
neighbourhood with parameters $F,k$. This leaves at most the
points $x_n$ for $n<k$ and the sets $K\cap R_i$ for $i\in F$ to
cover. Every subset of a cofinite row is compact, since any
open set meeting the row misses only finitely many points of it.
Thus finitely many cover members suffice. $\blacksquare$
