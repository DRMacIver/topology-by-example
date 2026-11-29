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

Let $d$ be a metric inducing the topology. For each $n \ge 1$ the balls
$B(x, 1/n)$, $x \in X$, form an open cover of $X$; take a countable subcover,
and let $D_n$ be the set of its centres. Then $D = \bigcup_n D_n$ is countable.
It is dense: a nonempty open set $U$ contains a ball $B(x, 1/n)$, and $x$ lies
in $B(p, 1/n)$ for some $p \in D_n$, so $d(x, p) < 1/n$ and
$p \in B(x, 1/n) \subseteq U$. $\blacksquare$

With [separable-metrizable-implies-second-countable](separable-metrizable-implies-second-countable.md)
it follows that a Lindelöf metrizable space is second countable.

## Lean

Mathlib has no separate declaration for this statement. Its instance
`TopologicalSpace.instSecondCountableTopologyOfLindelofSpaceOfPseudoMetrizableSpace`
(Lindelöf pseudometrizable spaces are second countable) proves separability by
the argument above and then applies the separable case; instance search finds
`SeparableSpace X` from it, since second countable spaces are separable.

π-Base has no single theorem for it either. The cited chain goes through second
countability: T000264, T000712 and T000714 give "Lindelöf and metrizable ⇒
second countable" through two intermediate properties, and T000271, T000011,
T000093 and T000440 give "second countable ⇒ separable" through three.
