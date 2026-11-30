---
name: A countable Hausdorff space that is not Urysohn
aliases: []
construction: base
lean:
  type: TopologyByExample.NonUrysohn
  module: TopologyByExample.Spaces.NonUrysohn
forms:
  subject: the countable Hausdorff space that is not Urysohn
---
## Definition

The points of the space $X$ are two *poles* $a$ and $b$, points $c_n$ for
$n \in \mathbb{N}$, and points $x_{n,m}$ and $y_{n,m}$ for $n, m \in \mathbb{N}$.
Think of $x_{n,m}$ as lying near $a$ and $y_{n,m}$ near $b$, and of both as lying
in the $n$-th column, near $c_n$. A set $U \subseteq X$ is open if

- whenever $a \in U$, there is $N$ with $x_{n,m} \in U$ for all $n \ge N$ and all $m$;
- whenever $b \in U$, there is $N$ with $y_{n,m} \in U$ for all $n \ge N$ and all $m$;
- whenever $c_n \in U$, there is $M$ with $x_{n,m}, y_{n,m} \in U$ for all $m \ge M$.

These sets form a topology: the conditions are preserved by unions, and by
intersections of two sets, taking the larger of the two values of $N$ or $M$.
Every point $x_{n,m}$ or $y_{n,m}$ is isolated, since $\{x_{n,m}\}$ and
$\{y_{n,m}\}$ satisfy the conditions vacuously. The sets
$$A_N = \{a\} \cup \{x_{n,m} : n \ge N\}, \qquad
B_N = \{b\} \cup \{y_{n,m} : n \ge N\}, \qquad
C_{n,M} = \{c_n\} \cup \{x_{n,m}, y_{n,m} : m \ge M\}$$
are open, and they form neighbourhood bases at $a$, at $b$ and at $c_n$.

## Description

The space is countable, [second countable](second-countable.md) and
[Hausdorff](t2.md), but [not Urysohn](urysohn.md): the closures of any
neighbourhoods of the two poles meet, since
[both contain $c_n$ for all large $n$](results/pole-closures-meet.md). So a countable
second countable Hausdorff space need not be Urysohn, and as
[T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md), it
is not regular, and so has none of the stronger separation properties.
[Continuous maps to Urysohn spaces identify the poles](results/maps-to-urysohn-identify-poles.md),
so in particular no continuous real function separates them. The space is
[not countably compact](countably-compact.md): the points $c_n$ form an infinite
closed discrete set.
