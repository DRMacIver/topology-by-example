---
name: Powers of the delayed row space
parameters: 'a delayed row construction $C$ and a nonempty countable set $J$'
conditions:
  - id: finite
    statement: '$J$ is finite'
    lean: Finite J
  - id: infinite
    statement: '$J$ is infinite'
    lean: Infinite J
lean:
  binders: '(C : TopologyByExample.DelayedRows.Construction) (J : Type) [Nonempty J] [Countable J]'
  space: 'J → TopologyByExample.DelayedRows.Construction.Space C'
  module: TopologyByExample.Spaces.DelayedRowsSpace
references:
  - source: tsaban-2026-d-space-v3
    locator: '§§2–5, especially Theorem 4.1'
    note: 'Theorem 4.1 announces the CH example. Delayed registration of tests gives a construction.'
  - source: gruenhage-szeptycki-2011-game
    locator: 'Theorem 2 and Questions 3 and 4'
---
## Definition

Let $\Omega=\omega_1$ and call the elements of $2^\Omega$ **rows**.
A row is supported below $a$ if it vanishes on $[a,\Omega)$.
For a tuple $s$ of $m$ distinct columns, write $y[s]$ for the word
of $m$ bits which the row $y$ takes there, in order.

At each stage $a<\Omega$ choose a block of countably many rows
supported below $a$. Label their positions by ordinals $i<\Omega$
so that every position is labelled, the block of $i$ is at most
$i$ and only countably many labels refer to blocks before each
stage. Repetitions are allowed. Write $x_i$ for the labelled row.

Schedule every pair $(m,S)$ of a natural number and a countable
subset of $\Omega$ cofinally often. For each $m>0$ fix an injection
of the $m$-tuples into $\Omega$. At a stage $a$ with tag $m>0$,
use $S$ as a list of codes for tuples of distinct columns below $a$.

A **test** registered at $b$ is a sequence of such tuples with
pairwise disjoint ranges. It imposes a condition on the rows
whose supports are **not** bounded below $b$. On any finite set
of distinct such rows, each prescription of one $m$-bit word
per row must be realised simultaneously by infinitely many tuples
of the test. A block is admissible if it respects its support bound
and its addition preserves this condition for all earlier tests.

* For tag zero, take an admissible block whose first row is one
  on $S$, if possible.
* For a positive tag, look for a test $(s_n)$ from the list and an
  admissible block such that for each $k<m$ the sequence
  $(x_{s_n(k)})_n$ converges in $2^\Omega$ to entry $k$ of the
  block. If possible, take such a block and register its test.
* In either case, if the request cannot be met, take any admissible
  block and register no test.

Let $X_C$ be the set of rows produced by this construction, with
the subspace topology from $2^\Omega$. The family consists of
the spaces $X_C^J$.

## Description

The [continuum hypothesis suffices](results/construction.md) to
put each countable family of tuples on the schedule. Registration
may come long after the columns have appeared. The exemption for
rows supported below the registration stage makes this delay
harmless in the [pattern argument](results/patterns.md).

Every countable power is [hereditarily Lindelöf](values/hereditarily-lindelof.md),
yet even the [one-factor space](../../spaces/delayed-rows/index.md)
fails the [D-property](results/assignment.md). The uncovered points
give a [winning strategy in two games](results/games.md).

In every subspace of a countable power,
[separability and countable $\pi$-character](results/subspaces.md)
are each equivalent to having a countable base. Compare the
[diamond row space](../diamond-row-powers/index.md), where a countable
subset even has [countable closure](../diamond-row-powers/results/closures.md).
