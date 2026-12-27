---
name: Bounded finite subsets
aliases: [Finite levels of a Cantor cube]
parameters: 'an uncountable set $D$ and two nonnegative integers $k,n$'
conditions:
  - {id: several, statement: '$k<n$', lean: 'k < n'}
  - {id: pairs, statement: '$2\le n$', lean: '2 ≤ n'}
  - {id: zero, statement: '$k=0$', lean: 'k = 0'}
  - {id: positive, statement: '$k>0$', lean: '0 < k'}
  - {id: onepair, statement: '$k=1$ and $n=2$', lean: 'k = 1 ∧ n = 2'}
  - {id: twocap, statement: '$n=2$', lean: 'n = 2'}
  - {id: triplecap, statement: '$n=3$', lean: 'n = 3'}
  - {id: twofour, statement: '$k=2$ and $n=4$', lean: 'k = 2 ∧ n = 4'}
  - {id: three, statement: '$k+2\le n$', lean: 'k + 2 ≤ n'}
  - {id: wide, statement: '$|D|\ge\mathfrak c$', lean: 'Cardinal.continuum ≤ #D'}
  - {id: first, statement: '$|D|=\aleph_1$', lean: '#D = Cardinal.aleph 1'}
  - {id: continuum, statement: '$|D|=\mathfrak c$', lean: '#D = Cardinal.continuum'}
  - {id: large, statement: '$|D|=2^{\mathfrak c}$', lean: '#D = 2 ^ Cardinal.continuum'}
lean:
  binders: '(D : Type) [Uncountable D] (k : ℕ) (n : ℕ)'
  space: 'TopologyByExample.FiniteLevels.Point D k n'
  module: TopologyByExample.Spaces.FiniteLevelsProfiles
references:
  - source: aviles-finite-sets
    locator: 'Manuscript, p. 1 and Section 2'
    note: 'The spaces with lower bound zero are the factors in the products studied there.'
---
## Definition

Identify subsets of $D$ with their characteristic functions in the
Cantor cube $2^D$. Give
$$
  B_{k,n}(D)=\{s\subseteq D:k\le |s|\le n\}
$$
the subspace topology. A basic neighbourhood of $s$ requires all
elements of $s$ to remain present and forbids a finite set of other
elements. Write $\sigma_n(D)=B_{0,n}(D)$.

## Description

Each [derivative](results/height.md) removes one level, starting
with the sets of size $n$. These levels are precisely the
[homeomorphism orbits](results/orbits.md). In particular the empty
set, when present, is fixed by every homeomorphism. After removing
it there is a [homeomorphism without periodic points](results/shift.md).

The upper bound gives [compactness](values/eberlein-compact.md)
when $k=0$. When $0<k<n$, a family of sets of size $k$ with a
common core of size $k-1$ witnesses failures of
[pseudonormality](values/pseudonormal.md),
[countable paracompactness](values/countably-paracompact.md)
and [realcompactness](values/realcompact.md).

Even in this case disjoint zero sets admit
[clopen separation](values/strongly-zero-dimensional.md).
The [covering dimension](results/dimension.md) is at least
$n-k$ when $0<k<n$. For these same levels,
[subparacompactness](results/order-one.md) holds precisely
when $|D|=\aleph_1$.
