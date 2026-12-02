---
name: Finite-boundary neighbourhoods in dendrites
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.exists_finite_boundary_neighborhood
references:
- source: nadler-continuum-theory
  locator: 10.20.1, p. 173
---
## Statement

Let $X$ be a compact metric locally path-connected arc-connected space
containing no simple closed curve. If $p\in U$ and $U$ is open, there is
an open set $V$ with $p\in V\subseteq U$ and finite boundary.

## Proof

For each $y\notin U$, choose a point $c_y\ne p$ on the initial part of
$[p,y]$ inside $U$. Let $V_y$ be the component of
$X\setminus\{c_y\}$ containing $p$. It is open by local connectedness.
Its closure adds at most $c_y$: another component is an open neighbourhood
of each remaining point outside it. The point $y$ is outside $V_y$,
since otherwise the connected set $V_y$ would contain the arc $[p,y]$
and hence $c_y$. Since $y\ne c_y$, it is outside $\overline{V_y}$ too.

The open sets $X\setminus\overline{V_y}$ cover the compact set
$X\setminus U$. Choose a finite subcover, indexed by $F$, and put
$V=\bigcap_{y\in F}V_y$. This is an open neighbourhood of $p$ contained
in $U$. If a boundary point $z$ of $V$ differs from all the $c_y$, then
$z\in\overline{V_y}\setminus\{c_y\}\subseteq V_y$ for every $y\in F$.
Thus $z\in V$, contradicting openness of $V$. Hence
$\partial V\subseteq\{c_y:y\in F\}$, a finite set. $\blacksquare$
