---
name: Lindelöf metrizable spaces are separable
kind: implication
hypotheses: [metrizable, lindelof]
conclusion: separable
axioms: []
status: lean
lean: instance
cross_ids:
  pi-base: [T000264, T000712, T000714, T000271, T000011, T000093, T000440]
  mathlib: TopologicalSpace.instSecondCountableTopologyOfLindelofSpaceOfPseudoMetrizableSpace
---
## Statement

Every Lindelöf metrizable space is separable.

## Proof

Let $d$ be a metric inducing the topology of $X$. For each $n \ge 1$ the balls
$B(x, 1/n)$, $x \in X$, form an open cover of $X$. Choose a countable
subcover, and let $D_n$ be the set of its centres. The set
$D = \bigcup_{n \ge 1} D_n$ is countable. It is dense: let $U$ be a nonempty
open set and choose $x \in U$ and $n \ge 1$ with $B(x, 1/n) \subseteq U$. Since $x$ lies in
$B(p, 1/n)$ for some $p \in D_n$, we have $d(x, p) < 1/n$, so
$p \in B(x, 1/n) \subseteq U$. $\blacksquare$

Since
[separable metrizable spaces are second countable](separable-metrizable-implies-second-countable.md),
a Lindelöf metrizable space is also second countable.
