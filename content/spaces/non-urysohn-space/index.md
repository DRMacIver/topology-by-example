---
name: A countable Hausdorff space that is not Urysohn
aliases: [minimal Hausdorff topology]
cross_ids:
  steen-seebach: [100]
  pi-base: S000098
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.NonUrysohn.pole false⟩"}
lean:
  type: TopologyByExample.NonUrysohn
  module: TopologyByExample.Spaces.General.Bundle08
forms:
  subject: the countable Hausdorff space that is not Urysohn
---
## Definition

The points of the space $X$ are two *poles* $a$ and $b$, points $c_n$ for
$n \in \mathbb{N}$, and points $x_{n,m}$ and $y_{n,m}$ for $n, m \in \mathbb{N}$.
The points with first index $n$ form the *$n$-th column*, which consists of $c_n$
and the points $x_{n,m}$, $y_{n,m}$, $m \in \mathbb{N}$. The points $x_{n,m}$
approach $c_n$ as $m \to \infty$ and approach $a$ as $n \to \infty$; the points
$y_{n,m}$ approach $c_n$ as $m \to \infty$ and approach $b$ as $n \to \infty$. A
set $U \subseteq X$ is open if

- whenever $a \in U$, there is $N$ with $x_{n,m} \in U$ for all $n \ge N$ and all $m$;
- whenever $b \in U$, there is $N$ with $y_{n,m} \in U$ for all $n \ge N$ and all $m$;
- whenever $c_n \in U$, there is $M$ with $x_{n,m}, y_{n,m} \in U$ for all $m \ge M$.

These sets form a topology: the conditions are preserved by unions, and by
intersections of two sets, taking the larger of the two values of $N$ or $M$.
Every point $x_{n,m}$ or $y_{n,m}$ is isolated, since the singletons
$\{x_{n,m}\}$ and $\{y_{n,m}\}$ satisfy the conditions vacuously. The sets
$$A_N = \{a\} \cup \{x_{n,m} : n \ge N\}, \qquad
B_N = \{b\} \cup \{y_{n,m} : n \ge N\}, \qquad
C_{n,M} = \{c_n\} \cup \{x_{n,m}, y_{n,m} : m \ge M\}$$
are open, and they form neighbourhood bases at $a$, at $b$ and at $c_n$.

## Description

The space is countable, [second countable](second-countable.md) and
[Hausdorff](t2.md), but [not Urysohn](urysohn.md): the closures of any
neighbourhoods of the two poles meet, since
[both contain $c_n$ for all large $n$](results/pole-closures-meet.md). So a countable
second countable Hausdorff space need not be Urysohn. Since
[T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md), it
is not regular, hence not completely regular. It is not normal either, since
[T₁ spaces are R₀](../../theorems/t1-implies-r0.md) and
[normal R₀ spaces are completely regular](../../theorems/normal-r0-implies-completely-regular.md),
and so it is neither completely normal nor perfectly normal.
[Continuous maps to Urysohn spaces identify the poles](results/maps-to-urysohn-identify-poles.md),
so in particular no continuous real function separates them. The space is
[not countably compact](countably-compact.md): the sequence $(c_n)$ has no cluster
point.

Its topology is [minimal Hausdorff](results/minimal-hausdorff.md): every coarser
Hausdorff topology on the same set equals it. An
[ordered-column presentation](results/ordered-presentation.md) describes the same
space using the order $1,2,\dots,\omega,\dots,-2,-1$ in each column.
