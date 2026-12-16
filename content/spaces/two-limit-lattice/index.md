---
name: "Lattice with two limit points"
aliases: ['$\omega \times \omega$ with a column limit and a row limit']
cross_ids:
  pi-base: S000185
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.TwoLimitLattice"
  module: TopologyByExample.Spaces.General.Bundle15
---
## Definition

The points of the space $X$ are the lattice points $(m, n) \in \mathbb{N} \times \mathbb{N}$ and two
further points, the *column limit* $c$ and the *row limit* $r$. Write
$C_m = \{m\} \times \mathbb{N}$ for the $m$-th column and $R_n = \mathbb{N} \times \{n\}$ for the
$n$-th row. A set $U \subseteq X$ is open if

- whenever $c \in U$, there is $N$ with $C_m \subseteq U$ for every $m \ge N$, and
- whenever $r \in U$, there is $N$ with $R_n \subseteq U$ for every $n \ge N$.

These sets form a topology: the conditions pass to unions, and to intersections of two sets by
taking the larger of the two values of $N$. Every lattice point is isolated, since $\{(m, n)\}$
satisfies the conditions vacuously. The open sets
$$U_N = \{c\} \cup \bigcup_{m \ge N} C_m, \qquad V_N = \{r\} \cup \bigcup_{n \ge N} R_n$$
form neighbourhood bases at $c$ and at $r$. So a neighbourhood of $c$ contains whole columns from
some index on, and a neighbourhood of $r$ whole rows.

## Description

The space is [compact](compact.md), [second countable](second-countable.md),
[T₁](t1.md) and [scattered](scattered.md), so it is totally disconnected, since
[scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md).
The two limits are closed points, but
[every neighbourhood of $c$ meets every neighbourhood of $r$](results/limit-neighbourhoods-meet.md):
a tail of columns meets a tail of rows. So the space is [not normal](normal.md), and not
Hausdorff, since [compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md).
Concretely, [the diagonal $(n, n)$ converges to both limits](results/diagonal-converges-to-both-limits.md).

The space is nevertheless [semiregular](semiregular.md): the basic neighbourhood $U_N$ with
$N \ge 1$ is regular open, because adding $r$ to it gives a closed set whose interior does not
contain $r$, the column $C_0$ cutting every row.
