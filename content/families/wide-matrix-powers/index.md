---
name: Powers of row spaces in a large Cantor cube
aliases: [wide matrix powers]
parameters: 'a matrix $M$ of bits satisfying the two row conditions and a set $A$'
conditions:
  - id: nonempty
    statement: '$A$ is nonempty'
    lean: Nonempty A
  - id: single
    statement: '$A$ has at most one member'
    lean: Subsingleton A
    implies: [countable]
  - id: countable
    statement: '$A$ is countable'
    lean: Countable A
  - id: infinite
    statement: '$A$ is infinite'
    lean: Infinite A
    implies: [nonempty]
  - id: uncountable
    statement: '$A$ is uncountable'
    lean: Uncountable A
    implies: [infinite]
  - id: continuum
    statement: '$|A|=\mathfrak c$'
    lean: '(Cardinal.mk A = Cardinal.continuum)'
  - id: ch
    statement: 'the continuum hypothesis holds'
    lean: '(Cardinal.continuum.{0} = Cardinal.aleph 1)'
  - id: prepared
    statement: '$M$ satisfies the simultaneous decision condition'
    lean: '(TopologyByExample.PowerRows.Prepared m)'
  - id: variations
    statement: '$M$ admits finite variations'
    lean: '(TopologyByExample.WideLindelof.Matrix.HasVariations m)'
lean:
  binders: '(m : TopologyByExample.WideLindelof.Matrix) (A : Type)'
  space: 'A → TopologyByExample.WideLindelof.Matrix.space m'
  module: TopologyByExample.Spaces.PowerRowsProfiles
references:
  - source: juhasz-shelah-1986-how-large
    locator: 'Theorem 1, pp. 356–359'
    note: 'The dual matrix construction and the use of density to compute weight. The theorem uses a Cohen extension. The recursion below works under CH.'
---
## Definition

Let $I=\omega_1$ and $J=\mathcal P(I)$. A **row** is a function
$J\to\{0,1\}$. Call the members of $J$ columns. A **cone** of height
$d<\omega_1$ consists of all columns $x$ with a specified initial
segment $x\cap d$. A **condition** prescribes a bit on each of finitely
many cones. A row realizes the condition if it takes the prescribed
value throughout each cone. Two conditions are compatible if some row
realizes both.

A row **decides** a family of conditions if it realizes one member
or realizes a condition incompatible with every member. As in the
[hereditarily Lindelöf row space](../../spaces/wide-lindelof/index.md),
take a matrix $M=(u_i)_{i\in I}$ of rows subject to two requirements.

1. Every realizable condition is realized by some $u_i$.
2. For every countable family of conditions, all sufficiently late
   $u_i$ decide the family.

Give $X_M=\{u_i:i\in I\}$ the topology inherited from the Cantor cube
$\{0,1\}^J$. For a set $A$ take the power $X_M^A$ with the product
topology.

Two choices of the matrix will be useful.

* **Simultaneous decisions.** For every countable family $Q$ of
  $n$-tuples of conditions, $n<\omega$, all sufficiently late $u_i$
  must pass the following tests. Fix rows from stages below $i$ in
  any set of slots. Keep just those tuples in $Q$ realized by the
  chosen rows in their assigned slots. Project the remaining family
  to any one slot. The row $u_i$ must decide the resulting family of
  conditions.
* **Finite variations.** Given a realizable condition $p$, a height $a$
  and finitely many cones of height $a$, some row $u$ realizing $p$
  occurs together with all the following variations. Choose any of
  those cones and interchange its two successor cones by toggling
  membership of $a$ in each column there. Perform this interchange
  on any subcollection of the chosen cones, leaving all other columns
  fixed. Composing $u$ with the resulting permutation gives another
  row that must occur in $M$.

## Description

Under the [continuum hypothesis](../../axioms/ch.md) one can arrange
[simultaneous decisions](results/recursion.md) or
[finite variations](results/variations.md). Every nonempty power then has
[weight above the continuum](values/not-weight-at-most-c.md).
Even without a special choice of the matrix, these powers are
[meagre](values/not-second-category.md) and contain
[a nontrivial convergent sequence](values/has-nontrivial-convergent-sequence.md).

In the first case [all finite powers are hereditarily Lindelöf](results/finite-powers.md).
Even the [countable power](../../spaces/simultaneous-rows-countable/index.md)
is [hereditarily Lindelöf](values/hereditarily-lindelof.md) and
[$\omega$-Lindelöf](values/omega-lindelof.md), with a
[$G_\delta$ diagonal](values/gdelta-diagonal.md). Yet no infinite
power is [Menger](values/not-menger.md).

In the second case the [row space](../../spaces/variation-rows/index.md)
is [Menger](values/menger.md). For every countable set of columns
and any further column, two rows can agree on the set and differ on
that column. This [prevents a $G_\delta$ diagonal](values/not-gdelta-diagonal.md)
and [defeats countable $\omega$-subcovers](values/not-omega-lindelof.md).
