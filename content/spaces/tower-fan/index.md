---
name: Diamond tower fan
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TowerFan.Space required_pos_diamond
  module: TopologyByExample.Spaces.TowerFan
forms:
  subject: the diamond tower fan
---
## Definition

Assume [diamond](../../axioms/diamond.md). On $I=\omega_1$ take
countable sets $A_i$ and $S_{i,n}$ for $i\in I$ and $n\in\mathbb N$.
Call the $A_i$ *supports* and the $S_{i,n}$ *omissions*. Require the
following conditions.

* For $i\le j$ the set $A_i\setminus A_j$ is finite.
* Each omission meets each support in only finitely many points.
  For all $i,j\in I$ and finite $E\subseteq I$, some $S_{i,n}$
  misses $A_j\cup E$ entirely.
* Every uncountable subset of $I$ meets some support in infinitely
  many points.
* If $B\subseteq I$ meets every omission in only finitely many points,
  then $B\setminus A_i$ is finite for some $i$.
* Let $(\mathcal U_n)_{n\in\mathbb N}$ be families of countable subsets
  of $I$, each member of each family meeting every support in only
  finitely many points. Suppose that for every $n$, every $j\in I$
  and every finite $E\subseteq I$ some member of $\mathcal U_n$
  misses $A_j\cup E$ entirely. Then for some $i\in I$ we have
  $S_{i,n}\in\mathcal U_n$ for all $n$.

[Such sets exist](results/system.md). Adjoin a point $p$ to $I$ and
isolate each ordinal. A set containing $p$ is open precisely when
it misses only finitely many points of each support. This condition
passes to supersets and finite intersections.

## Description

Every [compact set](results/compact-bound.md) lies in a single
support up to finitely many points. In particular, compact sets
are countable, whereas every [neighbourhood of $p$](weakly-locally-compact.md)
is cocountable. The fan is [Fréchet–Urysohn](frechet-urysohn.md)
and has [property $\alpha_1$](alpha-1.md). Given a sequence of
$k$-covers, the last condition on the omissions gives
[a single choice from each](k-rothberger.md) forming a $k$-cover.
