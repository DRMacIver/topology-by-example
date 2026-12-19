---
name: Sums of rigid dendrite slots
aliases: []
parameters: 'a function $m:\mathbb N\to\mathbb N$ of multiplicities'
conditions:
  - {id: rigid-mult, statement: '$m$: every multiplicity is at most $1$', lean: '∀ n, m n ≤ 1'}
  - {id: ev-rigid, statement: '$m$: all but finitely many multiplicities are at most $1$', lean: '∃ N, ∀ n, N ≤ n → m n ≤ 1'}
  - {id: inf-moving, statement: '$m$: infinitely many multiplicities are at least $2$', lean: 'Set.Infinite {n | 2 ≤ m n}'}
  - {id: moving, statement: '$m$: some multiplicity is at least $2$', lean: '∃ n, 2 ≤ m n'}
  - {id: le-two, statement: '$m$: every multiplicity is at most $2$', lean: '∀ n, m n ≤ 2'}
  - {id: three, statement: '$m$: some multiplicity is at least $3$', lean: '∃ n, 3 ≤ m n'}
  - {id: bounded, statement: '$m$: the multiplicities are bounded', lean: '∃ K, ∀ n, m n ≤ K'}
  - {id: unbounded, statement: '$m$: the multiplicities are unbounded', lean: '∀ K, ∃ n, K ≤ m n'}
  - {id: fixed, statement: '$m$: some multiplicity is $1$', lean: '∃ n, m n = 1'}
  - {id: no-fixed, statement: '$m$: no multiplicity is $1$', lean: '∀ n, m n ≠ 1'}
  - {id: occupied, statement: '$m$: some multiplicity is positive', lean: '∃ n, 0 < m n'}
  - {id: finitely-many, statement: '$m$: all but finitely many multiplicities vanish', lean: '∃ N, ∀ n, N ≤ n → m n = 0'}
  - {id: everywhere, statement: '$m$: every multiplicity is positive', lean: '∀ n, 0 < m n'}
  - {id: two-slots, statement: '$m$: there are at least two slots', lean: '∃ s t : TopologyByExample.RigidSlots.Slot m, s ≠ t'}
lean:
  binders: '(m : ℕ → ℕ)'
  space: TopologyByExample.RigidSlots.Space m
  module: TopologyByExample.Spaces.RigidSlots.Family
references: []
forms:
  subject: a sum of rigid dendrite slots
---
## Definition

Fix a sequence $D_0, D_1, D_2, \dots$ of compact metrizable dendrites that are rigid (the
identity is their only autohomeomorphism) and pairwise non-homeomorphic. For a function
$m:\mathbb N\to\mathbb N$, the space is the disjoint sum of $m(n)$ copies of $D_{2n}$ for every
$n$. Each copy is a *slot* of *type* $n$.

## Description

Every autohomeomorphism permutes the slots of each type and is the identity in the coordinates
of the slots, so the homeomorphism group is the product over $n$ of the symmetric groups on
$m(n)$ letters. Its group-theoretic properties are read off from $m$. Whenever there is a slot,
every orbit meets each slot in at most one point, which rules out every form of homogeneity.
