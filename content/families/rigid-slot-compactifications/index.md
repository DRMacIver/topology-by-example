---
name: One-point compactifications of sums of rigid dendrite slots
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
  - {id: occupied, statement: '$m$: some multiplicity is positive', lean: '∃ n, 0 < m n'}
  - {id: everywhere, statement: '$m$: every multiplicity is positive', lean: '∀ n, 0 < m n'}
lean:
  binders: '(m : ℕ → ℕ)'
  space: OnePoint (TopologyByExample.RigidSlots.Space m)
  module: TopologyByExample.Spaces.RigidSlots.Compact
references: []
forms:
  subject: a one-point compactification of a sum of rigid dendrite slots
---
## Definition

Let $X_m$ be the [sum of rigid dendrite slots](../rigid-slot-sums/index.md) with $m(n)$ slots of type $n$ for each $n \in \mathbb{N}$. Form its [one-point compactification](../../operators/one-point-compactification.md) $X_m^* = X_m \cup \{\infty\}$. Keep $X_m$ open with its original topology. A neighbourhood base at $\infty$ consists of the complements in $X_m^*$ of finite unions of slots. Indeed, these unions are compact and every compact subset of $X_m$ meets only finitely many slots, since the slots form an open cover.

## Description

Each slot remains clopen, so $\{\infty\}$ is the only singleton component. Every homeomorphism therefore [fixes $\infty$](values/homeomorphism-fixed-point-property.md). Conversely every homeomorphism of $X_m$ permutes slots, so extending it to fix $\infty$ preserves the neighbourhood base at $\infty$ in both directions. Restriction thus identifies the homeomorphism group with [that of the sum](../rigid-slot-sums/index.md), the product of the symmetric groups on the slots of each type. $\blacksquare$
