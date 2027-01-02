---
name: 'Cofinite capture from the columns recurring in a converging array'
kind: general
concerns:
  properties: [alpha-1-5, alpha-3, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.Bounds.capture
---
## Statement

Let $\mathcal J$ be a [groupwise dense ideal directed modulo finite
sets for families of size below $\mathfrak b$](transversal-directed-bounds.md).
Fix [strips and test indices](transversal-directed-strips.md)
and a sequence $(L_\xi)_{\xi<\mathfrak b}$ in $\mathcal J$ with
$E\subseteq^*L_\xi$ for each $E\in\mathcal J$ and all sufficiently
large $\xi$ depending on $E$. Take the
[corresponding grid](transversal-directed-grid.md)
with corner $o$ and columns $C_n$.

Let $(S_r)_{r\in\mathbb N}$ be a [converging array](alpha-triple-tails.md)
at $o$, allowing overlaps and repetitions. Write
$$
 M(A)=\{n\mid A\cap C_n\text{ is infinite}\},\qquad
 R=\{n\mid n\in M(S_r)\text{ for infinitely many }r\}.
$$
If $R\in\mathcal J$, some $A\to o$ contains all but finitely
many points of $S_r$ for infinitely many $r$.

## Proof

*Putting the infinite sections in one member of the ideal.*
Each $M(S_r)$ [belongs to $\mathcal J$](transversal-directed-columns.md).
Since [$\aleph_0<\mathfrak b$](bounding-dominating-splitting-numbers.md),
take a common upper bound $L\in\mathcal J$ modulo finite sets.
The remainders
$$
 F_r=M(S_r)\setminus(L\cup R)
$$
are finite, and each integer occurs in only finitely many of them.

Choose distinct indices $r_k$ and integers $0=t(0)<t(1)<\cdots$
so that $F_{r_k}\subseteq[t(k),t(k+1))$. At each step, only
finitely many remainders meet the integers below $t(k)$.
Choose an unused index avoiding them and take $t(k+1)>t(k)$
above the chosen remainder, allowing it to be empty.
[Groupwise density](transversal-groupwise-ideals.md) gives an
infinite $H\subseteq\mathbb N$ with
$$
 E=\bigcup_{k\in H}[t(k),t(k+1))\in\mathcal J.
$$
Thus $K=L\cup R\cup E\in\mathcal J$ contains $M(S_{r_k})$
for every $k\in H$.

*Keeping the other sections finite in the union.* List the selected
rows as $U_j$, $j\in\mathbb N$, using each selected index once.
In $U_j$ delete the points in columns $C_n$ with $n<j$ and
$n\notin K$. This costs finitely many points, since all those
sections are finite. Call the remainder $V_j$.

For $n\notin K$, only $V_0,\ldots,V_n$ contribute to column
$C_n$ and each contribution is finite. Hence
$M(\bigcup_j V_j)\subseteq K$. The $V_j$ still converge, so
[cofinite capture for a union with few infinite sections](transversal-directed-merge.md)
gives one converging set almost containing each $V_j$. It almost
contains each $U_j$ as well. $\blacksquare$
