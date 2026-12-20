---
name: Countably many continuous images of one γ-space
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_ranges
---
## Statement

Suppose every open [$\omega$-cover](gamma-and-omega-covers.md) of $X$ contains a
$\gamma$-cover. If $f_i\colon X\to Y$ are continuous for $i\in\mathbb N$ and
$Y=\bigcup_i f_i[X]$, then $Y$ has the same property.

## Proof

Fix an open $\omega$-cover $\mathcal U$ of $Y$. In row $n$ use the sets
$\bigcap_{i\le n}f_i^{-1}(U)$ with labels $U\in\mathcal U$. Given a finite
set $F\subseteq X$, choose a single $U$ containing $\bigcup_{i\le n}f_i[F]$.
Thus each row covers finite sets in a single member.

[Choose labels](gamma-indexed-open-families.md) $U_n$ so that each $x\in X$
lies in all sufficiently late selected intersections. For any $i$ and $x$,
this puts $f_i(x)$ in all sufficiently late $U_n$. A proper set cannot occur
infinitely often because it omits a point. Thus the range of the choices
is a $\gamma$-cover. $\blacksquare$
