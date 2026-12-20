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

In the [rigid compact dendrite](../../spaces/rigid-dendrite/index.md), list the interior dyadic points of the spine in order of increasing reduced denominator, then increasing numerator, starting at $d_0 = 1/2$. Let $D_j$ consist of $d_j$ and the whole subtree growing from the first child edge attached there, with the subspace topology. Thus we retain that edge and all its descendants, including limits of infinite branches. In the cube coordinates this amounts to taking $d_j$ and the points with positive coordinate on that edge. Take the attachment point as the root of this subtree.

For $m \colon \mathbb{N} \to \mathbb{N}$ take the disjoint sum $X_m$ of $m(n)$ copies of $D_{2n}$ for each $n \in \mathbb{N}$. Each copy is a *slot* of type $n$.

## Description

Each subtree is compact, since it is closed in the dendrite. Indeed, a limit at which the first child coordinate vanishes must be the attachment point, as every positive descendant coordinate forces a positive attachment coordinate on that edge. The finite paths from the attachment point have connected union dense in the subtree, since truncating an infinite branch gives a sequence converging to its endpoint, so the subtree is connected. It contains the entire first edge.

The [branch point argument](../../spaces/rigid-dendrite/rigid.md) applies within these subtrees. At an interior dyadic point of edge $e$ with dyadic index $i$, the construction uses index $k=e^2+e+i$ if $i \le e$ and $k=i^2+e$ otherwise. Edges are numbered starting with the spine at zero, then in blocks of $k+1$ children in increasing order of $k$. Removing this point leaves the two directions along the edge and the $k+1$ child branches, hence $k+3$ components. Other points leave at most two. These indices are unique across the tree, and the branch points are dense since they are dense along every edge. Thus distinct subtrees $D_j$ cannot be homeomorphic, and each is rigid.

The slots are connected and clopen, so they are precisely the components. A homeomorphism must therefore permute slots of each type, preserving the point within each copy by rigidity. Conversely every such permutation acts by a homeomorphism, since the slots are open. Hence
$$
\operatorname{Homeo}(X_m) \cong \prod_{n \in \mathbb{N}} S_{m(n)},
$$
where $S_k$ is the symmetric group on $k$ letters. In particular, each orbit meets each slot in at most one point. $\blacksquare$
