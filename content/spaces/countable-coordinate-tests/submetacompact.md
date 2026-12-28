---
value: false
status: lean
lean: TopologyByExample.CoordinateTests.not_submetacompact
---
## Proof

Take any sequence $\mathcal V_n$ of open refinements of the cover
by the $U(r,\varnothing)$. Choose $V_{n,r}\in\mathcal V_n$
containing $x_r$, then choose countable $F_{n,r}\subseteq C$ with
$U(r,F_{n,r})\subseteq V_{n,r}$. Put $F_r=\bigcup_n F_{n,r}$.

The set $L=\bigcup_{r\in R}F_r$ has size at most $|R|$. Choose a
coordinate $p\in C\setminus L$, possible since $|C|\ge 2^{|R|}$.
Index the coordinates in $L$ by distinct subsets of $I$. The
[trace table construction](../trace-table-q-space/index.md)
gives a table with row set $I$ and column set $L$ in which every
assignment of natural numbers to countably many columns occurs
in some row.

For each $r$ choose a row agreeing with $f\mapsto f(r)$ on $F_r$.
Some row is chosen uncountably often, since $|R|>|I|\ge\aleph_0$.
Extend this row to a function $h:C\to\mathbb N$. At every stage
$n$ the test $t(p,h)$ belongs to $V_{n,r}$ for all $r$ choosing
that row. For fixed $n$ these sets are distinct, as each contains
only one foot. Thus the test belongs to uncountably many members
of every refinement in the sequence. $\blacksquare$
