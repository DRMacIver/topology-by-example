---
value: false
status: lean
lean: TopologyByExample.Alpha.NoethTower.not_three
---
By the [full row result](results/rows.md), row zero is positive
at some stage $p=(0,u)$. Choose $x$ in row one with $j(x)\ne u$.
This point is permitted at $p$. For one of its names choose distinct
members $A_n$ of $\mathcal M$ bearing that label and meeting the
image of row zero under $f_p$ infinitely. The labelling gives these
members, and none is reserved.

The countably infinite sets $T(p,A_n)$ converge to $x$, since each
lies in a [cofinite block](noetherian.md) containing $x$. A set
$S\subseteq\bigcup_n T(p,A_n)$ meeting infinitely many of them in
infinite sets is positive at $p$. Use a name of $a_0$ to obtain a
member $A$ with that label and with $S\cap T(p,A)$ infinite.
The block $F(p,A)$ misses $x$ since $T(p,A)$ lies in row zero,
the name gives $a_0$, and $j(x)\ne u$. Thus $S$ cannot converge
to $x$.
$\blacksquare$
