---
name: 'The three row ideals of a matrix with sublinear column sizes'
kind: general
concerns:
  properties: [alpha-1, alpha-2, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.AllRowsExample.Witness.standard
---
## Statement

Let $q$ be an [ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$. Its *dual ideal* is
$J=\{L\subseteq\mathbb N:L\notin q\}$.
Consider a [matrix space](../families/power-alpha-matrices/index.md)
on $D=\mathbb N^2$ with columns $C_n=\{n\}\times\mathbb N$ and
corner $o=(0,0)$. Suppose its bounding ideal $\mathcal B_q$
consists of the sets with [sublinear column sizes along $q$](transversal-sublinear-diagonal.md)
and it has the [two selection properties](transversal-sublinear-matrix.md).
Use the same formula for sublinear column sizes for any ultrafilter
here. The two properties are as follows.

* For any [converging array](alpha-triple-tails.md) at $o$
  whose union belongs to $\mathcal B_q$, one set converging to
  $o$ contains all but finitely many points of each row.
* For every choice of infinite $T_n\subseteq C_n$, one set
  converging to $o$ meets every $T_n$.

Use the columns as the rows of an array $C$. Its
[three row ideals](alpha-triple-tests.md) are
$$
 B(C)=H(C)=J,\qquad T(C)=\mathcal P(\mathbb N).
$$
Here membership of $L$ in the respective ideals asks for one set
converging to $o$ that contains almost all, infinitely many, or
at least one of the points of $C_n$ for every $n\in L$.

## Proof

*The upper bounds.* Every set $A$ converging to $o$ lies in the
bounding ideal by the matrix definition. Thus
$\{n:A\cap C_n\text{ is finite}\}\in q$. In particular taking
$A=C_i$ gives $\mathbb N\setminus\{i\}\in q$ for every $i$, so
$q$ is free. For general $A$, any $L$ on which $A$ meets every
column infinitely is disjoint from a member of $q$, so $L\in J$.
This gives $H(C)\subseteq J$. Since all columns are infinite,
$B(C)\subseteq H(C)$ as well.

*The lower bound for cofinite capture.* Let $L\in J$. Then
$L\times\mathbb N\in\mathcal B_q$ since its sections vanish
on $\mathbb N\setminus L\in q$. Apply the
[approximation argument for a bounded set](alpha-timing-matrix.md)
to this set and the columns. Explicitly, take the rows
$$
 S_n=C_0\cup\bigl(C_n\cap(L\times\mathbb N)\bigr).
$$
These are infinite and converge to $o$ since every column does.
Their union belongs to $\mathcal B_q$ since $C_0$ belongs to the
bounding ideal. The first selection property now gives a converging
set containing almost all of $C_n$ for every $n\in L$.
Thus $J\subseteq B(C)$.

*Nonempty intersections.* Apply the second selection property to
$T_n=C_n$. The resulting set meets all the columns simultaneously,
so $\mathbb N\in T(C)$. This proves the last equality.
$\blacksquare$
