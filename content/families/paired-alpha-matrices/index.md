---
name: Matrix spaces with incompatible diagonals
parameters: 'a pair of families of subsets of $\mathbb N^2$ satisfying the four conditions below'
conditions: []
lean:
  binders: '(p : TopologyByExample.Alpha.Crossed.Pair)'
  space: TopologyByExample.Alpha.Crossed.Joined p
  module: TopologyByExample.Theorems.AlphaProductsApex
forms:
  subject: a matrix space with incompatible diagonals
---
## Definition

Write $D=\mathbb N\times\mathbb N$ and $R_n=\{n\}\times\mathbb N$.
A set is *row-finite* if its intersection with each $R_n$ is finite.
Take two families $\mathcal J_0,\mathcal J_1$ of subsets of $D$. A set
is *admissible on side $i$* if it meets every member of $\mathcal J_i$
in only finitely many points. We require four conditions.

1. Each $R_n$ is admissible on both sides.
2. On each side, given a sequence of infinite admissible sets $S_n$,
   there is an infinite admissible subset of $\bigcup_n S_n$ meeting
   infinitely many $S_n$.
3. Every row-finite set admissible on both sides is finite.
4. There is a row-finite set $E$ with $(0,0)\notin E$ such that
   $E\cap U_0\cap U_1\ne\varnothing$ whenever each $U_i$ contains
   all but finitely many points of every set admissible on side $i$.

Such families [exist in ZFC](../../theorems/alpha-4-incompatible-labelled-tests.md).
There is also a [direct recursion](../../theorems/alpha-4-incompatible-tests.md)
when the bounding number equals the continuum.

Take two copies of $D$ and identify their corners $(0,0)$ to a point
$o$. Each other point is isolated. A set containing $o$ is open if
its trace on each side contains all but finitely many points of every
set admissible on that side. This defines a topology since finite
unions of finite sets are finite and enlarging a neighbourhood of $o$
preserves the condition.

## Description

Each side is closed. An infinite set in one side converges to $o$
exactly when it is admissible there. Indeed, for any test $T$ on that
side, removing $T\setminus\{o\}$ from the space leaves an open
neighbourhood of $o$. The converse follows from the definition.

The space is [Fréchet–Urysohn](values/frechet-urysohn.md) and has
[$\alpha_4$](values/alpha-4.md). In the [square](results/square.md),
pairing corresponding cells on the two sides gives convergent rows
that have no convergent diagonal through infinitely many rows.
The [fourth condition](results/nonsequential-square.md) makes the
square nonsequential as well.
