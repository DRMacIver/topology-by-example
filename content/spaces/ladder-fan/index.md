---
name: Diamond ladder fan
construction: base
requires: [diamond]
lean:
  type: TopologyByExample.LadderFan.Space required_pos_diamond
  module: TopologyByExample.Spaces.LadderFan
forms:
  subject: the diamond ladder fan
---
## Definition

Assume [diamond](../../axioms/diamond.md). For each $\alpha<\omega_1$ fix
a set $R_\alpha\subseteq\alpha$ so that the following conditions hold.

* $R_\alpha\cap\beta$ is finite whenever $\beta<\alpha$.
* Every uncountable subset of $\omega_1$ meets some $R_\alpha$ in infinitely many points.
* For every $f\colon\omega_1\to\omega_1$ there is a nonzero limit ordinal
  $\delta<\omega_1$ with $R_\delta=\varnothing$ and $f[\delta]\subseteq\delta$.

[Such a family exists](results/ladder-system.md). Adjoin a point $p$ to
$\omega_1$ and isolate all the ordinals. A set containing $p$ is open
precisely when it omits only finitely many points of each $R_\alpha$.

## Description

The fan is [Fréchet–Urysohn](frechet-urysohn.md). Every compact subset
is countable, so the fan is [not $\sigma$-compact](sigma-compact.md).
Nevertheless, given any sequence of $k$-covers, one can [choose a single
member of each](k-rothberger.md) so that every compact subset lies in
one of the chosen sets.
