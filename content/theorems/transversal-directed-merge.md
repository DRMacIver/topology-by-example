---
name: 'Cofinite capture when the union has few infinite sections'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1]
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.Bounds.merge
---
## Statement

Take the [grid with restricted strip tests](transversal-directed-grid.md)
for a family $\mathcal J$, with columns $C_n$, corner $o$ and tests
$Q_\xi$ for $\xi\in T$. For $A\subseteq\mathbb N^2$ put
$$
 M(A)=\{n\mid A\cap C_n\text{ is infinite}\}.
$$
Let $S_r$ for $r\in\mathbb N$ be sets converging to $o$, possibly
finite. If $M(\bigcup_r S_r)\in\mathcal J$, then some set $A$
converges to $o$ and $S_r\setminus A$ is finite for every $r$.

## Proof

*Late tests.* Put $S=\bigcup_r S_r$. In each column $C_n$ with
$n\notin M(S)$ let $g(n)$ bound the heights of the points of
$S\cap C_n$. Use zero for empty or infinite sections.
By the [height and separation conditions on the strips](transversal-directed-strips.md),
from some index onwards each $\ell_\xi$ eventually exceeds $g$.
Also $M(S)\subseteq^*L_\xi$ from some index onwards by hypothesis.

Consequently for each sufficiently late test, $S\cap Q_\xi$ lies
in finitely many columns. The possible columns come from the
exceptions to $g(n)<\ell_\xi(n)$ and from $M(S)\setminus L_\xi$.
Each contributes only finitely many points since $Q_\xi$ lies
in a strip.

*Early tests.* There are fewer than $\mathfrak b$ remaining tests,
where $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).
Use the [common bound argument](alpha-row-ideal-intersections.md).
Give the grid points distinct natural number codes. For each remaining
$\xi$ let $f_\xi(r)$ bound the codes in $S_r\cap Q_\xi$, using
zero if empty. These sets are finite by convergence. Choose one
$h$ eventually dominating every $f_\xi$.

From each $S_r$ take just the points with codes above $h(r)$ and
let $A$ be their union. Only finitely many points are lost per
row. For each early test, only finitely many rows now contribute
to the intersection, and each contribution is finite. Since
$A\subseteq S$, the late tests also have finite intersections
with $A$. Thus $A\to o$. $\blacksquare$
