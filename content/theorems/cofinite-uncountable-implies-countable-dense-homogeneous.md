---
name: 'Uncountable cofinite spaces are countable dense homogeneous'
kind: implication
hypotheses: [has-cofinite-topology, ~countable]
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.HasCofiniteTopology.countableDenseHomogeneous
---
## Statement

An [uncountable](../properties/countable.md) space with the [cofinite topology](../properties/has-cofinite-topology.md) is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Let $X$ be such a space and let $A, B \subseteq X$ be countable dense subsets. Both are infinite, since finite
sets are closed and $X$ is infinite. So there is a bijection from $A$ to $B$. The sets $X \setminus A$ and
$X \setminus B$ both have the cardinality of $X$, because $X$ is uncountable and $A$ and $B$ are countable, so
there is a bijection between them. Together these give a bijection $h : X \to X$ with $h(A) = B$. A
bijection and its inverse carry finite sets to finite sets, so $h$ is a homeomorphism. $\blacksquare$
