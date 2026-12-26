---
name: Powers of the directional interval
parameters: 'a nonempty index set $I$'
conditions:
  - id: single
    statement: '$I$ has one element'
    lean: 'Subsingleton ι'
    implies: [countable]
  - id: many
    statement: '$I$ has at least two elements'
    lean: 'Nontrivial ι'
  - id: countable
    statement: '$I$ is countable'
    lean: 'Countable ι'
    implies: [small]
    implies_proof: 'TopologyByExample.DirectionalInterval.small_of_countable ι'
  - id: uncountable
    statement: '$I$ is uncountable'
    lean: 'Uncountable ι'
    implies: [many]
  - id: small
    statement: '$|I|\leq\mathfrak c$'
    lean: '#ι ≤ 𝔠'
  - id: aleph-one
    statement: '$|I|=\aleph_1$'
    lean: '#ι = Cardinal.aleph 1'
    implies: [small, uncountable]
    implies_proof: 'by first | exact TopologyByExample.DirectionalInterval.small_of_aleph_one h_aleph_one | exact TopologyByExample.DirectionalInterval.uncountable_of_aleph_one h_aleph_one'
  - id: wide
    statement: '$|I|\geq\mathfrak c$'
    lean: '𝔠 ≤ #ι'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.DirectionalInterval.uncountable_of_le h_wide'
  - id: continuum
    statement: '$|I|=\mathfrak c$'
    lean: '#ι = 𝔠'
    implies: [small, wide]
    implies_proof: 'by first | exact h_continuum.le | exact h_continuum.ge'
  - id: larger
    statement: '$|I|>\mathfrak c$'
    lean: '𝔠 < #ι'
    implies: [wide]
    implies_proof: 'h_larger.le'
  - id: large
    statement: '$|I|\geq 2^{\mathfrak c}$'
    lean: '2 ^ 𝔠 ≤ #ι'
    implies: [larger]
    implies_proof: '(Cardinal.cantor 𝔠).trans_le h_large'
lean:
  binders: '(ι : Type) [Nonempty ι]'
  space: TopologyByExample.DirectionalInterval.Power ι
  module: TopologyByExample.Spaces.DirectionalIntervalExamples
references:
  - source: hernandez-gutierrez-2013-double-arrow
    locator: 'arXiv version, p. 1, introduction'
    note: 'The two directional labels come from the double arrow. The ordinary interior labels are added here.'
forms:
  subject: a power of the directional interval
---
## Definition

Give each $t\in\mathbb R$ three labels $L(t),O(t),R(t)$, all of
**level** $t$. Write $\pi$ for the level map. The **sector** of a
label consists of the label itself and every label of level

- less than $t$ for $L(t)$,
- different from $t$ for $O(t)$,
- greater than $t$ for $R(t)$.

A basic neighbourhood of a label is its sector restricted to levels
in an open real interval about $t$. These sets form a base. At the
distinguished label one can shrink the interval, and at every other
point of such a set one can take an interval of levels lying entirely
on the same side of $t$.

For $a<b$ put
$$
D[a,b]=\{R(a),L(b)\}\cup\pi^{-1}((a,b)).
$$
The **directional interval** is $D=D[0,1]$ with the subspace topology.
A **block** is an open subset of $D[a,b]$ containing the two endpoints
and all ordinary labels $O(t)$ for $a<t<b$.
Take the power $D^I$ with the product topology, where $I$ is nonempty.

## Description

The labels $L$ and $R$ in $D$ form a copy of the
[double arrow](results/double-arrow.md). The ordinary labels together
with the endpoints give a [dense interval](results/central-cube.md).
Every power is [compact](values/compact.md) and
[$T_1$](values/t1.md) and has a [basis of compact open sets](values/compact-open-basis.md).
A sequence can have [two distinct limits](values/multiple-limits.md).

The factor is [locally path connected](values/locally-path-connected.md),
yet [no nonempty open set admits injective paths between all its points](results/injective-paths.md).
With at least two factors there are [arcs in every basic box](results/box-arcs.md).
Uncountably many factors give a [nonsequential](values/not-sequential.md)
[locally arc connected](values/locally-arc-connected.md) space.
The [sequential compactness criterion](results/sequential-compactness.md)
depends on the splitting number.

Each power has a [basis of weakly contractible open sets](results/weak-basis.md)
but [fails semilocal contractibility](values/not-semilocally-contractible.md).
Every [homeomorphism fixes a point](values/homeomorphism-fixed-point.md),
although a [continuous selfmap can move every point](values/not-fixed-point.md).
