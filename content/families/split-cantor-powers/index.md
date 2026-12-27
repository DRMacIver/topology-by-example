---
name: Powers of split Cantor compacta
aliases: ['Double arrows over saturated $\lambda^\prime$-sets']
parameters: 'an uncountable saturated $\lambda^\prime$-set $Y$ of binary sequences with infinitely many zeros and ones, and a nonempty index set $I$'
conditions:
  - id: single
    statement: '$I$ has one element'
    lean: Subsingleton I
    implies: [countable]
  - id: pair
    statement: '$I$ has two elements'
    lean: '(Nonempty (Fin 2 ≃ I))'
    implies: [two, countable]
    implies_proof: 'by first | exact TopologyByExample.SplitPower.index_two h_pair | exact TopologyByExample.SplitPower.index_countable h_pair'
  - id: cube
    statement: '$I$ has three elements'
    lean: '(Nonempty (Fin 3 ≃ I))'
    implies: [three, countable]
    implies_proof: 'by first | exact TopologyByExample.SplitPower.index_three h_cube | exact TopologyByExample.SplitPower.index_countable h_cube'
  - id: two
    statement: '$I$ has at least two elements'
    lean: '(TopologyByExample.SplitPower.Two I)'
  - id: three
    statement: '$I$ has at least three elements'
    lean: '(TopologyByExample.SplitPower.Three I)'
    implies: [two]
    implies_proof: TopologyByExample.SplitPower.Three.two h_three
  - id: infinite
    statement: '$I$ is infinite'
    lean: Infinite I
    implies: [three]
    implies_proof: TopologyByExample.SplitPower.three_of_infinite I
  - id: countable
    statement: '$I$ is countable'
    lean: Countable I
    implies: [small]
    implies_proof: TopologyByExample.SplitPower.small_countable I
  - id: small
    statement: '$|I|\leq\mathfrak c$'
    lean: '#I ≤ 𝔠'
  - id: uncountable
    statement: '$I$ is uncountable'
    lean: Uncountable I
    implies: [infinite]
  - id: aleph-one
    statement: '$|I|=\aleph_1$'
    lean: '#I = Cardinal.aleph 1'
    implies: [small, uncountable]
    implies_proof: 'by first | exact TopologyByExample.SplitPower.small_one h_aleph_one | exact TopologyByExample.SplitPower.uncountable_one h_aleph_one'
  - id: wide
    statement: '$|I|\geq\mathfrak c$'
    lean: '𝔠 ≤ #I'
    implies: [uncountable]
    implies_proof: TopologyByExample.SplitPower.uncountable_large h_wide
  - id: continuum
    statement: '$|I|=\mathfrak c$'
    lean: '#I = 𝔠'
    implies: [small, wide]
    implies_proof: 'by first | exact h_continuum.le | exact h_continuum.ge'
  - id: larger
    statement: '$|I|>\mathfrak c$'
    lean: '𝔠 < #I'
    implies: [wide]
    implies_proof: h_larger.le
  - id: large
    statement: '$|I|\geq 2^{\mathfrak c}$'
    lean: '2 ^ 𝔠 ≤ #I'
    implies: [larger]
    implies_proof: '(Cardinal.cantor 𝔠).trans_le h_large'
lean:
  binders: '(A : TopologyByExample.SplitPower.SplitSet) (I : Type) [Nonempty I]'
  space: 'I → TopologyByExample.SplitPower.SplitSet.Point A'
  module: TopologyByExample.Spaces.SplitPowerStudy
references:
  - source: hernandez-hrusak-van-mill-2014-lambda
    locator: 'Definition 5.2, p. 165, Theorem 5.5, pp. 168–169, Corollary 5.6 and Theorem 5.7, p. 169'
    note: 'The split factor, its countable dense homogeneity and the prescribed weights. The power and open subspace results extend the single-factor construction.'
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Arhangel’skii and van Mill, Topological Homogeneity, Problem 15.7, p. 55 of the author version'
    note: 'The question on the weight of a compact space with countable dense homogeneous square assumes CH.'
  - source: van-mill-reed-1990-open-problems
    locator: 'Fitzpatrick and Zhou, Chapter 15, §2, p. 254'
    note: 'The questions on hereditary and perfect normality of normal countable dense homogeneous spaces.'
---
## Definition

Give $C=\{0,1\}^{\mathbb N}$ its lexicographic order. Two sequences
are *tail equivalent* if deleting a finite prefix from each gives
the same sequence. The two prefixes may have different lengths.
A set is *saturated* if it is a union of tail equivalence classes.

A subset $Y$ of $C$ is a *$\lambda^\prime$-set* if, for every
countable $D\subseteq C$, there are countably many closed subsets
of $C$ disjoint from $D$ whose union covers $Y\setminus D$.

Take an uncountable saturated $\lambda^\prime$-set $Y$ whose
elements each have infinitely many zeros and infinitely many ones.
Form $X=A(Y)$ by replacing each $y\in Y$ by two consecutive points
$y^-<y^+$, leaving all other points single. Give $X$ the
[order topology](values/linearly-orderable.md). Write $b(p)\in C$
for the base of $p\in X$ and $s_y(p)$ for the bit that is $0$ when
$p\leq y^-$ and $1$ when $p\geq y^+$.

For a nonempty set $I$ take $X^I$ with the product topology.

## Description

One can choose $Y$ of [size $\aleph_1$](results/first-uncountable.md)
or of [any uncountable size below the bounding number](results/spectrum.md).
The [weight](results/weight.md) of $X^I$ is $\max(|I|,|Y|)$.

Every power is [compact](values/compact.md),
[zero-dimensional](values/zero-dimensional.md) and
[bihomogeneous](values/bihomogeneous.md). In a countable power
even [every open subspace](results/open-subspaces.md) is separable
and countable dense homogeneous. In particular, the
[square](../../spaces/split-cantor-square/index.md) is countable
dense homogeneous although its factor has uncountable weight.
The factor is [perfectly normal](values/perfectly-normal.md).
The square [fails perfect normality](values/not-perfectly-normal.md)
and the [cube](../../spaces/split-cantor-cube/index.md)
[fails hereditary normality](values/not-completely-normal.md).

The power [remains separable](results/separability.md) up to
$\mathfrak c$ coordinates. At $\mathfrak c$ coordinates it
[fails countable dense homogeneity](values/not-cdh.md).
[Sequential compactness](results/sequential-compactness.md)
holds exactly below the splitting number, and
[a copy of $\beta\mathbb N$](results/beta.md) appears exactly
from $\mathfrak c$ coordinates onwards.
