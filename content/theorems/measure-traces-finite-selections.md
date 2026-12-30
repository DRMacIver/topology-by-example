---
name: 'Finite selections up to a null set in every finite power'
kind: general
concerns:
  properties: [hurewicz, omega-hurewicz]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanSierpinski.ae_selection
---
## Statement

Let $X$ be the [measure refinement](measure-traces-closures.md) of a
set $S$ of finite outer measure and let $(\mathcal U_k)$ be a sequence
of open families in $X^m$. There are finite
$\mathcal F_k\subseteq\mathcal U_k$ such that the set
$$
\left\{x\in \bigcap_k\bigcup\mathcal U_k:
  x\notin\bigcup\mathcal F_k\text{ for infinitely many }k\right\}
$$
is Lebesgue null in $\mathbb R^m$.

## Proof

For one row, take all basic rectangles
$U_1^*\times\cdots\times U_m^*$ contained in a member of that row,
keeping track of a containing member. Associate the measurable box
$B=\prod_i(P\cap U_i)$ to each rectangle, where $P$ is the hull of $S$.
As in the [closure calculation](measure-traces-closures.md), take
a countable subfamily of boxes whose union $W$ contains every box
modulo null sets. This uses $\lambda^m(P^m)<\infty$.

If a tuple $x$ lies in the rectangle corresponding to $B$, then
each $P\cap U_i$ belongs to $p_{x_i}$. By the
[lower density bound](measure-traces-density.md), each side occupies
at least a fixed positive fraction of $[x_i-r,x_i+r]$ for
$q$-almost all $r$. The **same** $q$ works for all coordinates.
Multiplying these bounds gives a positive lower bound for the
fraction of the cube occupied by $B$, hence by $W$. The Lebesgue
density theorem for cubes now places almost every tuple covered by
the row in $W$. The single exceptional null set comes from $W$,
even if the original row was uncountable.

Take finitely many of the countably many boxes covering $W$ up to
an error of measure less than $2^{-k}$ in row $k$. Almost every point
of each such box lying in $X^m$ belongs to the associated rectangle,
by the density theorem in each coordinate. Choose the original row
members containing these rectangles. The errors are summable, so
almost every tuple belongs to only finitely many of them by the
first Borel–Cantelli lemma. $\blacksquare$
