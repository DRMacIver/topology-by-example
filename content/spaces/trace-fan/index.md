---
name: The countable trace fan
construction: base
requires: [ch]
lean:
  type: TopologyByExample.TraceFan.Space required_pos_ch
  module: TopologyByExample.Spaces.TraceFanExample
forms:
  subject: the countable trace fan
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Adjoin a point $\infty$ to $Y=\mathbb N\times\mathbb N$ to form $X$.
Write $R_n=\{n\}\times\mathbb N$ for the $n$th row.
Fix a family $(A_\alpha)_{\alpha<\omega_1}$ of subsets of $Y$ indexed
by the countable ordinals. For finite $s\subseteq\omega_1$ put
$A(s)=\bigcup_{\alpha\in s} A_\alpha$.

A set $B\subseteq Y$ is *small* if $B\setminus A(s)$ is finite for
some finite $s$. A set $D\subseteq Y$ is *orthogonal* if it meets
each $A_\alpha$ in a finite set. A sequence $E=(E_j)_{j\in\mathbb N}$
of subsets of $Y$ *avoids* $B$ if for each finite $F\subseteq Y$ some
$E_j$ is disjoint from $B\cup F$.

Require the following properties of the family.

* Each $A_\alpha$ meets every row in a finite set.
* For each $g\colon\mathbb N\to\mathbb N$ there is an $\alpha$ such
  that $A_\alpha$ contains infinitely many $(n,m)$ with $m\ge g(n)$.
* Every subset of $Y$ that is not small contains an infinite orthogonal
  set.
* For each sequence $E$ of orthogonal sets there is a countable ordinal
  $\beta$ such that whenever $\beta\le\alpha<\omega_1$ and
  $s\subseteq\alpha$ is finite, if $E$ avoids $A(s)$ then $E$ avoids
  $A(s)\cup A_\alpha$.

[Such a family exists](results/generators.md). Make every point of $Y$
isolated. The open neighbourhoods of $\infty$ are the sets $X\setminus D$
with $D$ orthogonal. Since subsets and finite unions of orthogonal sets
are orthogonal, these rules define a topology.

## Description

This [countable](countable.md) [Hausdorff](t2.md) space is
[Fréchet–Urysohn](frechet-urysohn.md) and
[compactly coherent](k1-space.md). It is [$k$-Rothberger](k-rothberger.md).
The [failure of hemicompactness](hemicompact.md) implies that it is
[not strategically $k$-Menger](../../theorems/countable-k1-strategic-k-menger-hemicompact.md).
The [compact traces of every enumeration are nonanalytic](results/traces.md).
