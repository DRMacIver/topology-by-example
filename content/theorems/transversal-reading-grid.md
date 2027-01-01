---
name: 'Convergence at the corner of a grid tested by graphs'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.Schedule.converges
---
## Statement

For $D\subseteq\mathcal P(\mathbb N)$ fix a
[family of grid tests](transversal-reading-schedule.md)
$(t_\xi)_{\xi<\mathfrak b}$ satisfying the three properties there.
Write $G_\xi=t_\xi[\mathbb N]$. Let $\mathcal A$ consist of the
subsets of $\mathbb N^2$ meeting every $G_\xi$ in a finite set.

On $\mathbb N^2$ isolate every point other than $o=(0,0)$.
A set $U$ containing $o$ is open exactly when $A\setminus U$
is finite for each $A\in\mathcal A$.

A set $A$ *converges* to $o$ if every neighbourhood of $o$
contains all but finitely many points of $A$. In the topology
above $A$ converges to $o$ if and only if $A\in\mathcal A$.

## Proof

The rule gives a topology. Any union containing $o$ has a member
containing $o$, and a finite intersection combines only finitely
many finite exceptions from each $A\in\mathcal A$.

*From finite intersections to convergence.* Any neighbourhood
contains an open neighbourhood of $o$. The defining rule gives
convergence for every $A\in\mathcal A$.

*From convergence to finite intersections.* For each $\xi$,
$(\mathbb N^2\setminus G_\xi)\cup\{o\}$ is open by the rule.
Thus a set converging to $o$ meets $G_\xi$ in only finitely many
points, even if $o$ itself belongs to $G_\xi$. $\blacksquare$

## The columns

Every column $C_n=\{n\}\times\mathbb N$ converges to $o$, since
strict increase of the column numbers lets each graph meet $C_n$
at most once. Thus $o$ is nonisolated. Every other singleton is
open and closed, so the space is Hausdorff and
[almost discrete](../properties/almost-discrete.md).
The grid is countable. It is
[Fréchet–Urysohn](../properties/frechet-urysohn.md) by the
[criterion for topologies defined by converging sets](frechet-from-converging-sets.md).
$\blacksquare$
