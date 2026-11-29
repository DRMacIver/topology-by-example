---
name: Lindelöf metrizable spaces are second countable
kind: implication
hypotheses: [metrizable, lindelof]
conclusion: second-countable
axioms: []
status: lean
lean: instance
cross_ids:
  pi-base: [T000264, T000712, T000714]
  mathlib: TopologicalSpace.instSecondCountableTopologyOfLindelofSpaceOfPseudoMetrizableSpace
---
## Statement

Every Lindelöf metrizable space is second countable.

## Proof

Let $d$ be a metric inducing the topology. For each $n \ge 1$ the balls
$B(x, 1/n)$, $x \in X$, cover $X$; take a countable subcover, with centres
$D_n$. Then $D = \bigcup_n D_n$ is countable and dense: a nonempty open set
contains a ball $B(x, 1/n)$, and $x$ lies in $B(p, 1/n)$ for some $p \in D_n$,
so $p \in B(x, 1/n)$. Hence $X$ is separable, and second countable by
[separable-metrizable-implies-second-countable](separable-metrizable-implies-second-countable.md).
$\blacksquare$
