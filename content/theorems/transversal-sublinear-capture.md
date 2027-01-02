---
name: 'Cofinite capture of infinitely many sets with sublinear column sizes'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.AllRowsExample.capture
---
## Statement

Let $q$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$ which is a [$P$-point](../glossary/p-point.md).
On $D=\mathbb N^2$ put $C_n=\{n\}\times\mathbb N$ and
$\pi(n,m)=n$. Let $\mathcal B_q$ be the family of sets with
[sublinear column sizes along $q$](transversal-sublinear-diagonal.md).

Given a sequence $(S_i)_{i\in\mathbb N}$ in $\mathcal B_q$, call
a column $C_n$ *recurring* if $S_i\cap C_n$ is infinite for
infinitely many $i$. Put
$$
 R=\{n:C_n\text{ is recurring}\}.
$$
If $R\notin q$, there is some $B\in\mathcal B_q$ with
$S_i\setminus B$ finite for infinitely many $i$.

## Proof

The [$P$-point bound on columns](transversal-third-subfamily.md)
applies to sets whose projections lie outside $q$. A set with
sublinear column sizes can meet every column, for instance in
one point each. We first remove a common part to bring the
projections under that bound.

By the [diagonal bound](transversal-sublinear-diagonal.md) choose
$G\in\mathcal B_q$ so that the remainders
$T_i=S_i\setminus G$ satisfy $\pi[T_i]\notin q$ for all $i$.
Every column recurring for $(T_i)$ also recurs for $(S_i)$,
so the set of recurring indices for $(T_i)$ is contained in $R$
and lies outside $q$.

The $P$-point bound gives $K\notin q$ such that
$T_i\setminus\pi^{-1}[K]$ is finite for infinitely many $i$.
The whole set $\pi^{-1}[K]$ belongs to $\mathcal B_q$, since
its sections are empty on $\mathbb N\setminus K\in q$.
By closure under finite unions, $B=G\cup\pi^{-1}[K]$ belongs
to $\mathcal B_q$. For every $i$ we have
$$
 S_i\setminus B=T_i\setminus\pi^{-1}[K],
$$
which proves the assertion. $\blacksquare$
