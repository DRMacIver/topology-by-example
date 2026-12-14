---
name: 'Every subspace is $\sigma$-metacompact'
status: lean
lean: TopologyByExample.CpOrdinal.sigmaMetacompact_subset_pointwiseFunctionSpace
order: 1
---
## Statement

Every subspace $S$ of $C_p([0, \omega_1])$ is $\sigma$-metacompact: every open cover of $S$ has an
open refinement $\bigcup_n \mathcal{V}_n$ in which each family $\mathcal{V}_n$ is point-finite.

## Proof

Each continuous $f$ on $[0, \omega_1]$ has, for every $\eta > 0$, only finitely many jumps
$|f(\alpha + 1) - f(\alpha)| > \eta$, and is uniformly approximated to within any $\delta > 0$ by
a step function with rational values whose steps are at finitely many points where $f$ jumps.
Given an open cover, each $f \in S$ lies in a member containing all points of $S$ uniformly
within some $\rho_f$ of $f$. Choose a precision $n$, a rational step function within
$1/(n+1)$ of $f$ with jump set $F$, and a threshold $k$ below the jumps of $f$ at $F$; for each
such tuple fix one representative and take the open set of points of its member whose jumps at
$F$ all exceed $1/(k+1)$. Grouping these sets by the countably many keys (precision, threshold,
rational values) gives the layers. They cover $S$, and each layer is point-finite since a point
$g$ lies only in sets whose $F$ is contained in the finite set of jumps of $g$ above
$1/(k+1)$. $\blacksquare$
