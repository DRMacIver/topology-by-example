---
name: Full binary trees with chevron neighbourhoods
aliases: [chevron topology, finite-coordinate trees]
parameters: 'a well-ordered set $I$ and a choice between testing prefixes and testing single bits'
conditions:
  - {id: chevron, statement: 'the tests prescribe prefixes', lean: 'whole = true'}
  - {id: single, statement: 'the tests prescribe single bits', lean: 'whole = false'}
  - {id: infinite, statement: '$I$ is infinite', lean: 'Infinite I'}
  - {id: short, statement: 'each element of $I$ has only finitely many predecessors', lean: '∀ i : I, (Set.Iic i).Finite'}
  - id: long
    statement: 'some element of $I$ has infinitely many predecessors'
    lean: '∃ i : I, (Set.Iio i).Infinite'
    implies: [infinite]
    implies_proof: 'TopologyByExample.BinaryChevron.infinite_of_long h_long'
  - id: countable
    statement: '$I$ is countable'
    lean: 'Countable I'
    implies: [small]
    implies_proof: '(Cardinal.mk_le_aleph0 (α := I)).trans Cardinal.aleph0_lt_continuum.le'
  - id: uncountable
    statement: '$I$ is uncountable'
    lean: 'Uncountable I'
    implies: [long]
    implies_proof: TopologyByExample.BinaryChevron.exists_infinite_Iio
  - {id: small, statement: '$|I|\leq\mathfrak c$', lean: '#I ≤ 𝔠'}
  - id: large
    statement: '$|I|\geq\mathfrak c$'
    lean: '𝔠 ≤ #I'
    implies: [uncountable]
    implies_proof: 'TopologyByExample.BinaryChevron.uncountable_of_large h_large'
  - id: huge
    statement: '$|I|>\mathfrak c$'
    lean: '𝔠 < #I'
    implies: [large]
    implies_proof: h_huge.le
lean:
  binders: '(I : Type) [LinearOrder I] [WellFoundedLT I] (whole : Bool)'
  space: TopologyByExample.BinaryChevron.Tree I whole
  module: TopologyByExample.Spaces.BinaryChevronExamples
references:
  - source: nyikos-1997-tree-topologies
    locator: 'Definition 1.5 and §2, Example 3'
    note: 'full trees and the chevron topology with prefix tests'
  - source: nyikos-1997-tree-topologies
    locator: '§3, discussion preceding Theorem 3.7, and Theorem 3.7'
    note: 'compactness for the chevron topology and sequential compactness for the corresponding wedge topology'
forms:
  subject: a full binary tree with chevron neighbourhoods
---
## Definition

Let $I$ be well ordered. The points of the **full binary tree** are functions
$x:D_x\to\{0,1\}$ on initial segments of $I$, including $\varnothing$ and $I$.
A node with $D_x=I$ is a *full branch*. The full branches form the *top level*.
A node $y$ *extends* $x$ if $D_x\subseteq D_y$ and $y|_{D_x}=x$.
Write $E(x)$ for the set of all nodes except the strict extensions of $x$.

Choose one of the following tests for the whole tree. A test at $i\in D_x$
requires a node $y$ to be defined at $i$ and to agree with $x$

* at all $j\leq i$ in the **chevron topology**, or
* at $i$ alone in the **finite-coordinate topology**.

For finite $F\subseteq D_x$ let $N(x,F)$ consist of the nodes in $E(x)$
passing the tests at all $i\in F$. A set is open if it contains such a
neighbourhood of each of its points. This gives a topology since $x\in N(x,F)$
and two finite sets of tests can be combined by taking their union.

The sets $N(x,F)$ are themselves open. A node passing a test can impose
the same test on its neighbours. To see that $E(x)$ is open, take $y\in E(x)$.
If $x$ extends $y$, then $E(y)\subseteq E(x)$. Otherwise $x$ and $y$
disagree at a common coordinate, since their domains are comparable.
Testing that coordinate at $y$ excludes every extension of $x$.

## Description

Both topologies are [compact](values/compact.md),
[sequentially compact](values/sequentially-compact.md) and
[totally disconnected](values/totally-disconnected.md).
Prefix tests give a [Hausdorff](values/t2.md),
[monotonically normal](values/monotonically-normal.md) space.
Its [isolated nodes are dense](results/dense-isolated-criterion.md). When $I$ is infinite,
either topology has the [Cantor set as a retract](results/cantor-retract.md).

Single-bit tests leave the product topology on the
[top level](results/top-level.md). With continuum many coordinates this
gives a [separable](values/separable.md) space
[containing $\beta\mathbb N$](values/contains-beta-nat.md).
With these tests a sequence can have [two limits](values/unique-sequential-limits.md)
as soon as some coordinate has infinitely many predecessors.
