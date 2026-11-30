---
name: A countable T₁ space of second category has an isolated point
kind: implication
hypotheses: [countable, t1, second-category]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.hasIsolatedPoint_of_countable_of_not_isMeagre_univ
cross_ids:
  pi-base: [T000319]
---
## Statement

Every [countable](../properties/countable.md) [T₁](../properties/t1.md) space
[of second category](../properties/second-category.md)
[has an isolated point](../properties/has-isolated-point.md).

## Proof

Let $X$ be a countable T₁ space with no isolated point; we show that $X$ is not
of second category. For each $x \in X$ the set $\{x\}$ is closed, since $X$ is
T₁, and its interior is empty, since it is not open and its only other subset
is $\emptyset$. So $\overline{\{x\}} = \{x\}$ has empty interior, and $\{x\}$ is
nowhere dense. Then $X = \bigcup_{x \in X} \{x\}$ is the union of countably many
nowhere dense sets (of none if $X$ is empty), so it is not of second category.
$\blacksquare$
