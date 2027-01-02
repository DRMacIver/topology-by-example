---
name: 'Graphs reaching every prescribed height prevent $\alpha_1$ at the grid corner'
kind: general
concerns:
  properties: [alpha-1]
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.Schedule.not_one
---
## Statement

For $D\subseteq\mathcal P(\mathbb N)$ fix a
[family of grid tests](transversal-reading-schedule.md)
$(t_\xi)_{\xi<\mathfrak b}$ satisfying the three properties there.
Then [$\alpha_1$](../properties/alpha-1.md) fails at the corner
$o$ of the [grid tested by their graphs](transversal-reading-grid.md).

## Proof

The columns $C_n=\{n\}\times\mathbb N$ are pairwise disjoint
countably infinite sets converging to $o$. Suppose $A$ contains
all but finitely many points of each $C_n$. Choose $v(n)$
large enough that $(n,m)\in A$ whenever $m\ge v(n)$.

The second property gives a $\xi$ such that for every
$t_\xi(i)=(n,m)$ we have $m\ge v(n)$. Thus $A$ contains the
entire graph $G_\xi=t_\xi[\mathbb N]$. It is infinite since
its column numbers increase strictly. By the
[convergence criterion](transversal-reading-grid.md), $A$ cannot
converge to $o$. Hence the columns violate $\alpha_1$.
$\blacksquare$
