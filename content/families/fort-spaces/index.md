---
name: Fort spaces
aliases: [Fort topology, 'one-point compactification of a discrete space']
parameters: a set $X$
conditions:
  - {id: countable, statement: "$X$ is countable", lean: Countable X, property: countable}
  - {id: infinite, statement: "$X$ is infinite", lean: Infinite X, property: "~finite"}
  - id: uncountable
    statement: "$X$ is uncountable"
    lean: Uncountable X
    property: "~countable"
    implies: [infinite]
lean:
  binders: "(X : Type u) [TopologicalSpace X] [DiscreteTopology X]"
  space: OnePoint X
  module: TopologyByExample.Theorems.SetTheoretic.Bundle07
references:
  - {source: steen-seebach-2e, locator: "Examples 23-24", note: "Fort's topology on a countable and on an uncountable set"}
forms:
  subject: a Fort space
---
## Definition

Let $X$ be a set and let $\infty$ be a point not in $X$. The **Fort space** on
$X \cup \{\infty\}$ has as open sets every subset of $X$ and every set $U \ni \infty$ whose
complement is finite. These sets form a topology: a union of open sets either lies in $X$ or
contains a member $U \ni \infty$, and then its complement lies in the finite complement of $U$; a
finite intersection of open sets either lies in $X$ or consists of sets containing $\infty$, and
then its complement is a finite union of finite sets.

Equivalently, the Fort space is the one-point compactification of the discrete space $X$: the
compact subsets of a discrete space are exactly its finite subsets, so a set containing $\infty$
is open in the one-point compactification exactly when its complement is finite.

## Description

Whatever the size of $X$, the space is [compact](values/compact.md), [Hausdorff](values/t2.md) and
[zero-dimensional](values/zero-dimensional.md), and it is
[sequentially compact](values/sequentially-compact.md), since
[every injective sequence converges to $\infty$](results/injective-sequences-converge.md). Every
point of $X$ is isolated. If $X$ is finite, so is the space, and it is discrete, since then
$\{\infty\}$ has finite complement and is open. If $X$ is
infinite, $\infty$ is the only point that is not isolated, so the space is
[almost discrete](values/almost-discrete.md).

Whether $X$ is countable decides first countability. If $X$ is countable, the space is
[first countable](values/first-countable.md). A countably infinite $X$ gives
[the ordinal space $\omega + 1$](results/omega-plus-one.md), which is also
[a convergent sequence of reals with its limit](results/convergent-sequence.md); the
[ordinal space of a countable successor ordinal](../../spaces/countable-successor-ordinal/index.md)
at $\alpha = \omega + 1$ is this space, and is studied with the other countable ordinal spaces. If
$X$ is uncountable, the point $\infty$ has
[no countable neighbourhood base](values/not-first-countable.md). The singletons of the uncountably
many points of $X$ are pairwise disjoint nonempty open sets, so the space does not satisfy the countable chain
condition; more generally,
[an almost discrete space satisfying the countable chain condition is countable](../../theorems/almost-discrete-countable-chain-condition-implies-countable.md).
