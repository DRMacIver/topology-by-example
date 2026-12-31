---
name: A countable Fréchet Boolean group with the Ramsey property
construction: base
requires: [pseudo-intersection-number-continuum]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.RamseyGroup.Carrier required_pos_pseudo_2d_intersection_2d_number_2d_continuum
  module: TopologyByExample.Spaces.AlphaTwoKExamples
forms:
  subject: the countable Fréchet Boolean group with the Ramsey property
---
## Definition

Assume [$\mathfrak p=\mathfrak c$](../../axioms/pseudo-intersection-number-continuum.md).
Put
$D=\mathbb N\times\mathbb N$ and $F=\mathbb Z/2\mathbb Z$, with $F$
discrete. Let $V$ be the group of finitely supported functions $D\to F$
under pointwise addition. Write $e_t$ for the vector with value one
at $t$ and zero elsewhere, and $R_n=\{e_{(n,k)}:k\in\mathbb N\}$.

A *character* is a homomorphism $V\to F$. Say a character *kills* a set
if it vanishes identically there. A *mask* is a character determined by
finitely many coordinates. A *coordinate null* set is a set on which
each coordinate vanishes with only finitely many exceptions.

For an array $x_{i,j}$ in $V$ and $M\subseteq\mathbb N$ its *triangle*
on $M$ is
$$
\Delta(x,M)=\{x_{i,j}:i,j\in M,\ i<j\}.
$$
A character *vanishes by columns* on this triangle if, for all
sufficiently large $j\in M$, it kills $\{x_{i,j}:i\in M,\ i<j\}$.

Choose a family $\mathcal B$ of characters containing the coordinates
and satisfying the following conditions.

1. Each character in $\mathcal B$ vanishes cofinitely on each $R_n$.
2. If every character in $\mathcal B$ vanishes cofinitely on a set
   $T\subseteq V$, then $T$ misses some $R_n$.
3. If $T\subseteq V$ meets the common kernel of each finite subfamily
   of $\mathcal B$, some sequence in $T$ is eventually killed by each
   character in $\mathcal B$.
4. If each character in $\mathcal B$ eventually kills each row of
   $x_{i,j}$, there is an infinite $M$ on whose triangle each character
   in $\mathcal B$ vanishes by columns.

[Such a family exists](results/construction.md). Give $V$ the topology
induced by the evaluation map
$$
v\longmapsto(\chi(v))_{\chi\in\mathcal B}\in F^{\mathcal B}.
$$
A basic neighbourhood of $v$ consists of all points agreeing with $v$
on a specified finite set of characters.

## Description

The group is [Fréchet–Urysohn](frechet-urysohn.md) and
[precompact](results/precompact.md). It has the
[Ramsey property](results/ramsey.md) for iterated limits and
[$\alpha_3$](alpha-3.md), while its basis rows witness
[failure of $\alpha_2$](alpha-2.md).
