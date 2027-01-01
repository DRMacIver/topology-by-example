---
name: 'Cofinite row ideals are closed under double orthogonals below $\mathfrak b$'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.rowIdeal.closedBelowBounding
---
## Statement

Write $\mathcal G^\perp$ for the [orthogonal](transversal-single-ideal.md)
of $\mathcal G$, the sets meeting every member of $\mathcal G$ finitely.
A family $B\subseteq\mathcal P(\mathbb N)$ is *closed below*
$\mathfrak b$ if
$$
 \mathcal G\subseteq B,\quad |\mathcal G|<\mathfrak b
 \quad\Longrightarrow\quad \mathcal G^{\perp\perp}\subseteq B,
$$
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).

For every [converging array](alpha-triple-tails.md), allowing
overlaps, the cofinite row ideal is closed below $\mathfrak b$.

## Proof

*Common tails.* Let $(s_n)$ be the array at $x$, with cofinite
ideal $B$. Enumerate each row without repetitions. For each
$E\in\mathcal G$ choose a converging witness $A_E$ and a function
$f_E$ such that for $n\in E$ the tail of $s_n$ starting at
$f_E(n)$ lies in $A_E$. Take $f_E(n)=0$ elsewhere. The size
bound gives a single $g$ eventually dominating each $f_E$.

Let $t_n$ be the tail starting at $g(n)$. For each $E\in\mathcal G$
the union $\bigcup_{n\in E}t_n$ converges to $x$. It lies in $A_E$
apart from contributions from finitely many rows, which themselves
converge.

*Unions of tails.* Put
$$
 K=\{J\subseteq\mathbb N\mid \textstyle\bigcup_{n\in J}t_n
 \text{ converges to }x\}.
$$
Then $\mathcal G\subseteq K\subseteq B$. If $J\notin K$, some
neighbourhood $U$ of $x$ misses infinitely many points of the
union. Assign to each missed point one label $n\in J$ of a tail
containing it. Infinitely many labels occur, since each tail
contributes only finitely many points. For $L\in K$ every assigned
label in $L$ comes from one of the finitely many points in
$(\bigcup_{n\in L} t_n)\setminus U$. Thus $J$ contains an
infinite member of $\mathcal G^\perp$, so
$J\notin\mathcal G^{\perp\perp}$. This gives
$\mathcal G^{\perp\perp}\subseteq K\subseteq B$. $\blacksquare$

When $\mathfrak b=\mathfrak c$, this [closure condition also
suffices](alpha-triple-bounding.md) to prescribe the cofinite
ideal with any two larger ideals in nested order.
Under the [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
the same condition [fails to suffice even for a fixed $F_\sigma$ ideal](alpha-row-blocks-cohen.md).

This closure can be [computed in one step](alpha-hitting-hull.md).
When $\mathfrak b=\mathfrak c$, it leads to a
[test on one array at a time](alpha-hitting-display.md)
for a hitting condition on nonmeagre families.

For analytic or coanalytic first and second entries a sufficiently
large [cofinite scale makes this closure condition sufficient](alpha-interval-analytic.md).

For a list of at most $\mathfrak b$ successful domains this closure
[determines the exact consequences](alpha-row-prescribe.md) for up to
$\mathfrak b$ further domains, even in ZFC.
