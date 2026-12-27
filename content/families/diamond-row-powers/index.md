---
name: Powers of the diamond row space
aliases: [Countable powers of a strongly HFCw non-D space]
parameters: 'a diamond row construction $C$ and a nonempty countable set $J$'
conditions:
  - id: finite
    statement: '$J$ is finite'
    lean: Finite J
  - id: infinite
    statement: '$J$ is infinite'
    lean: Infinite J
lean:
  binders: '(C : TopologyByExample.DiamondRows.Construction) (J : Type) [Nonempty J] [Countable J]'
  space: 'J → TopologyByExample.DiamondRows.Construction.Space C'
  module: TopologyByExample.Spaces.DiamondRowsConsequences
references:
  - source: tsaban-2026-d-space-v2
    locator: 'Sections 2–4, especially Theorem 4.1'
    note: 'Section 3 constructs a hereditarily Lindelöf non-D space under diamond by a recursion with blocks of limits. Theorem 4.1 announces the strongly HFCw example without proof. The construction here extends that recursion to simultaneous patterns.'
---
## Definition

Write $\Omega=\omega_1$. A **row** is a function from $\Omega$ to
$\{0,1\}$. Its support is the set of columns where it has value one.
For an ordered tuple $s$ of $m$ distinct columns write
$x[s]=(x(s(0)),\ldots,x(s(m-1)))$.

Choose rows in countable blocks indexed by $a<\Omega$. The rows in
block $a$ have support below $a$. Label the positions of the blocks
by $i<\Omega$, allowing repetitions, so that each position occurs,
the block of label $i$ is at most $i$, and only countably many labels
belong to blocks below any fixed stage. Write $x_i$ for the row with
label $i$.

At each stage guess a natural number $m$ and a subset of $\Omega$.
The guesses must predict each pair
$(m,S)$ with $S\subseteq\Omega$ as $(m,S\cap a)$ at a nonzero stage
$a$ closed under any one prescribed function $\Omega\to\Omega$.
For $m>0$, use a fixed injection of the $m$-tuples of ordinals into
$\Omega$ to decode the guess as a family of tuples below $a$.

A **test** is a countably infinite sequence of ordered $m$-tuples of distinct columns
with pairwise disjoint ranges, for one $m>0$. A test registered
at $b$ must satisfy the following requirement. For every finite set
of distinct rows $y$ from blocks strictly after $b$ and every choice
of an $m$-bit word $w_y$ for each, infinitely many tuples $s$ of
the test give $y[s]=w_y$ for all these rows at once. A block is
*admissible* if it respects its support bound and preserves this
requirement for all earlier tests.

* For $m>0$, seek a test $(s_n)$ from the guessed family such that
  for each $k<m$ the rows $x_{s_n(k)}$ converge in the product
  topology to the $k$th entry of an admissible block. If possible,
  take such a block and register the test. Otherwise take any
  admissible block.
* For $m=0$, take an admissible block whose first row has support
  containing the guessed set if possible, and any admissible block
  otherwise.

The space $X_C$ is the set of all rows so obtained, with the subspace
topology from $2^\Omega$. The members of the family are the products
$X_C^J$ for nonempty countable $J$.

## Description

[Diamond supplies the guesses and the construction](results/construction.md).
The row space is [strongly HFCw](results/strong-hfc.md).
The [simultaneous patterns](results/patterns.md) responsible for this
give [hereditary Lindelöfness](values/hereditarily-lindelof.md) of the
whole countable power. Yet the convergence of the rows indexed by
each test prevents a closed discrete set from serving as a kernel
for one [neighbourhood assignment](results/assignment.md).

Even in the [countably infinite power](../../spaces/diamond-rows-countable/index.md),
[first countable subspaces have countable bases](results/subspaces.md).
In the [square](../../spaces/diamond-rows-square/index.md) they are
[countable](results/finite-first.md).
