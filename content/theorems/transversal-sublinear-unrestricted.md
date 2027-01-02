---
name: 'A $P$-point gives the unrestricted full dichotomy for sublinear column sizes'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-3]
status: lean
lean: TopologyByExample.Alpha.Transversal.AllRowsExample.Witness.unrestricted
---
## Statement

Let $q$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$ which is a [$P$-point](../glossary/p-point.md).
Let $D=\mathbb N^2$ have columns $C_n=\{n\}\times\mathbb N$
and corner $o=(0,0)$. Suppose a
[matrix space](../families/power-alpha-matrices/index.md) on $D$
has bounding ideal $\mathcal B_q$ given by
[sublinear column sizes along $q$](transversal-sublinear-diagonal.md)
and satisfies the [two selection properties](transversal-sublinear-matrix.md).

* For any [converging array](alpha-triple-tails.md) at $o$
  whose union belongs to $\mathcal B_q$, one set converging to
  $o$ contains all but finitely many points of each row.
* For every choice of infinite $T_n\subseteq C_n$, one set
  converging to $o$ meets every $T_n$.

Then the [unrestricted full dichotomy](transversal-overlap.md)
holds at $o$.

## Proof

Take any converging rows $S_i$ at $o$, allowing overlaps and
repetitions. Write
$$
 R=\{n:S_i\cap C_n\text{ is infinite for infinitely many }i\}.
$$
We show that $R\notin q$ is sufficient for cofinite capture on
infinitely many rows. The hypothesis about all thinnings will
supply this bound on $R$.

*Capture when $R\notin q$.* Every $S_i$ belongs to $\mathcal B_q$
since it converges to $o$. The
[$P$-point theorem for sublinear column sizes](transversal-sublinear-capture.md)
gives $B\in\mathcal B_q$ with $S_i\setminus B$ finite for
infinitely many $i$.

To get a converging witness, use the
[approximation argument for the bounding ideal](alpha-timing-matrix.md).
The rows $(S_i\cap B)\cup C_0$ still converge to $o$ and the fixed
column makes them infinite. Their union lies in $\mathcal B_q$
since it is contained in $B\cup C_0$. The first selection property
therefore gives a set $A$ converging to $o$ with
$(S_i\cap B)\setminus A$ finite for all $i$. Since
$$
 S_i\setminus A\subseteq (S_i\setminus B)\cup
       \bigl((S_i\cap B)\setminus A\bigr),
$$
the set $S_i\setminus A$ is finite whenever $S_i\setminus B$ is
finite.

*The bound on $R$.* Now assume that for every choice of infinite
$V_i\subseteq S_i$ there is a set converging to $o$ that meets
every $V_i$. If $R$ is empty, it lies outside $q$. Otherwise
list its members as $n_0,n_1,\ldots$, allowing repetitions.
Each $C_{n_j}$ has infinite intersection with infinitely many
rows. By [simultaneous selection for overlapping rows](transversal-simultaneous-overlap.md)
some set $F$ converging to $o$ meets each $C_{n_j}$ infinitely.
As $F\in\mathcal B_q$, the set of $n$ with $F\cap C_n$ finite
belongs to $q$. It is disjoint from $R$, so $R\notin q$.
Applying the first part proves the dichotomy. $\blacksquare$

## Infinite intersections without a thinning hypothesis

The same matrix has [$\alpha_3$](../properties/alpha-3.md) at $o$.
Indeed, for any converging rows $S_i$, form $R$ as above. If
$R\notin q$, the first part of the proof gives a converging set
containing almost all points of infinitely many rows. Each of
these intersections is infinite. If $R\in q$, take any $n\in R$.
The column $C_n$ itself converges and has infinite intersection
with infinitely many rows. In either case intersect the resulting
set with $\bigcup_i S_i$ to get a countably infinite witness
contained in that union. $\blacksquare$
