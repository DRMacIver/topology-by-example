---
name: 'The reading hypothesis gives $\alpha_{1.5}$ at the grid corner'
kind: general
concerns:
  properties: [alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.Schedule.half
---
## Statement

Suppose $D\subseteq\mathcal P(\mathbb N)$ has
[arithmetic closure and domination](transversal-directed-events.md)
and [reads $\mathcal P(\mathbb N)$](transversal-reading-codes.md).
Fix a [family of grid tests](transversal-reading-schedule.md)
$(t_\xi)_{\xi<\mathfrak b}$ for this $D$ satisfying the three
properties there. Then [$\alpha_{1.5}$](../properties/alpha-1-5.md)
holds at the corner $o$ of the
[grid tested by their graphs](transversal-reading-grid.md).

## Proof

Take disjoint countably infinite sets $S_r$ converging to $o$.
Write $G_\xi=t_\xi[\mathbb N]$. Each $S_r\cap G_\xi$ is finite.
By the [theorem on unions of disjoint rows](transversal-reading-union.md)
there is an infinite set $L$ of indices and an $\eta<\mathfrak b$
such that $B=\bigcup_{r\in L}S_r$ meets every $G_\xi$ with
$\xi>\eta$ in a finite set.

For the remaining graphs use the
[common bound argument](alpha-row-ideal-intersections.md).
Give the points of $\mathbb N^2$ distinct natural number codes.
For each $\xi\le\eta$ let $f_\xi(r)$ bound the codes of the points
in $S_r\cap G_\xi$, taking zero when it is empty. There are
fewer than $\mathfrak b$ such functions, so one function $h$
[eventually dominates them all](bounding-dominating-splitting-numbers.md).

In each $S_r$ for $r\in L$ retain just the points of code above
$h(r)$. Their union $A$ contains all but finitely many points of
each of these rows. For each $\xi\le\eta$ only finitely many
rows can now contribute to $A\cap G_\xi$, and each contribution
is finite. For $\xi>\eta$ use $A\subseteq B$. The
[convergence criterion](transversal-reading-grid.md) gives
$A\to o$. This countably infinite set lies in the union of the
original rows and witnesses $\alpha_{1.5}$. $\blacksquare$
