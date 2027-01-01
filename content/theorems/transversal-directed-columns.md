---
name: 'Realising a directed groupwise dense ideal by two kinds of column capture'
kind: general
concerns:
  properties: [alpha-1-5, alpha-3, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.Bounds.capture_ideals
---
## Statement

Let $\mathcal J$ be a [groupwise dense ideal directed modulo finite
sets for families of size below $\mathfrak b$](transversal-directed-bounds.md).
Fix [strips and test indices](transversal-directed-strips.md)
and a sequence $(L_\xi)_{\xi<\mathfrak b}$ in $\mathcal J$ with
$E\subseteq^*L_\xi$ for every $E\in\mathcal J$ and all sufficiently
large $\xi$ depending on $E$. Use the
[grid with restricted strip tests](transversal-directed-grid.md).

At the corner $o$, the [cofinite ideal](alpha-triple-tails.md)
and the [infinite-intersection ideal](alpha-triple-infinite.md)
of the columns $(C_n)$ both equal $\mathcal J$.

## Proof

*Every converging set has few infinite sections.* Suppose $A\to o$
and put $M(A)=\{n\mid A\cap C_n\text{ is infinite}\}$. For
$n\in M(A)$ let $f(n,k)$ be the least $m\ge k$ with $(n,m)\in A$,
and put $f(n,k)=0$ otherwise.

By the [third condition on the strips](transversal-directed-strips.md)
and cofinality of $T$, choose $\xi\in T$ such that
$f(n,\ell_\xi(n))\le u_\xi(n)$ for all sufficiently large $n$.
For such $n$ in $M(A)\setminus L_\xi$, the point of $A$ at this
height in column $n$ lies in $Q_\xi$. Since $A\cap Q_\xi$ is
finite, $M(A)\setminus L_\xi$ is finite. This gives
$M(A)\in\mathcal J$. Every member of the infinite-intersection
ideal is a subset of such an $M(A)$.

*Each prescribed set of columns admits cofinite capture.* Given
$E\in\mathcal J$, put $S_n=C_n$ for $n\in E$ and $S_n=\emptyset$
otherwise. Each $S_n$ converges to $o$ and $M(\bigcup_n S_n)=E$.
The [theorem on the union of converging sets](transversal-directed-merge.md)
gives one converging set containing almost all of each $C_n$ with
$n\in E$. Thus $\mathcal J$ is contained in the cofinite ideal,
which in turn lies in the infinite-intersection ideal because
every column is infinite. $\blacksquare$
