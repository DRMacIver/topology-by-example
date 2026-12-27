---
name: 'A locally constant choice of centres'
order: 12
status: lean
lean: TopologyByExample.Leptin.centres
---
## Statement

For each open neighbourhood assignment $x\mapsto U_x$ on $Y$
there is a locally constant $r:Y\to Y$ satisfying
$r(r(x))=r(x)$ and $x\in U_{r(x)}$ for every $x$.

## Proof

Choose $W(x,R_x,A_x)\subseteq U_x$ and exhaust $J$ by increasing
finite sets $P_n$. For each $n$ and finite set of cells $T$ in the
rows $P_n$, choose, if possible, a point $y$ such that
$R_y\subseteq P_n$ and the occupied cells of $y$ in $P_n$ are
exactly $T$. Close a countable set $S$ of cells under this rule,
starting with the empty set and repeatedly adjoining $J\times A_y$
for each such choice with $T$ in the current set. Countably many
steps suffice by finiteness of $T$.

Partition $Y$ at level $n$ by agreement on the cells of $S$ in
rows $P_n$. The classes are open and the partitions refine one
another. Each $x$ has a class contained in $U_y$ for some $y$ of
that class. Indeed, truncate $x$ to $S$, giving $z$, and choose
$n$ with $R_z\subseteq P_n$. Take for $T$ the occupied cells of
$z$ in those rows. A choice was possible, witnessed by $z$.
Its chosen $y$ belongs to the class of $x$, and $R_y\times A_y$
lies in the tested cells. Thus the class lies in $U_y$.

Stop at the first level having such a centre in the class,
choosing a single centre per stopping class. All points of a
stopping class, including the centre, stop in the same class.
Mapping the class to its centre gives $r$. $\blacksquare$
