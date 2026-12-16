---
name: "Roy's lattice space"
aliases: []
cross_ids:
  steen-seebach: [126]
  pi-base: S000123
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RoyLattice.Space
  module: TopologyByExample.Spaces.General.Bundle08
forms:
  subject: "Roy's lattice space"
references:
  - {source: steen-seebach-2e, locator: 'Examples 126–127, pp. 143–145'}
  - {source: tzannes-1994-roy, locator: 'p. 556', note: 'Positive levels and the neighbourhoods at the lowest line.'}
  - {source: pi-base, locator: S000123, note: 'Identifies this space with book Example 126. Its display starts the levels at zero and the odd-line neighbourhood formula can omit its centre.'}
---
## Definition

Fix pairwise disjoint dense subsets $C_1, C_2, \dots$ of $\mathbb{Q}$ (for
example, enumerate all pairs of a positive integer and a nonempty open
interval of $\mathbb{Q}$, and choose distinct rationals recursively). For each
integer $i \ge 1$, *line $i$* consists of the pairs $(r, i)$ with $r \in C_i$,
where $r$ is the *horizontal coordinate*. The underlying set of **Roy's lattice
space** consists of all these *ordinary points* $(r, i)$ ($i \ge 1$,
$r \in C_i$) together with one adjoined *ideal point* $\omega$.

For an ordinary point $(r, i)$ and rational numbers $a < r < b$, the basic
neighbourhood $B(r, i; a, b)$ consists of all ordinary points $(s, j)$ with
$s \in (a, b)$ on line $j = i$ alone when $i$ is even, and on line $i$ together
with each adjacent positive line ($j \in \{i - 1, i, i + 1\}$ with $j \ge 1$)
when $i$ is odd. In particular, at line $1$ the set $B(r, 1; a, b)$ uses lines
$1$ and $2$. At $\omega$, the basic neighbourhoods are the *tails* $T_n$
($n \ge 1$) consisting of $\omega$ together with all ordinary points on lines
$j \ge 2n$.

These basic sets form a base for a topology. Every set $B(r, i; a, b)$ contains
a basic neighbourhood of each of its points $(s, j)$: if $j = i$ this is
$B(s, i; a, b) = B(r, i; a, b)$, and if $j \ne i$ then $i$ is odd and $j$ is
even, so $B(s, j; a, b)$ uses only line $j$ and lies inside $B(r, i; a, b)$.
Similarly, because $T_n$ begins at the even line $2n$, every ordinary point of
$T_n$ has a basic neighbourhood contained in $T_n$. Moreover, the intersection
of two basic neighbourhoods containing a point contains a basic neighbourhood
of that point (obtained by intersecting the horizontal intervals or taking the
larger tail index).

## Description

The space is [countable](countable.md), [first countable](first-countable.md)
and [Urysohn](urysohn.md), with [no isolated points](has-isolated-point.md),
and it is [not semiregular](semiregular.md). The point $\omega$ is a
[dispersion point](has-dispersion-point.md); removing it leaves
[Roy's lattice subspace](../roy-lattice-subspace/index.md).
