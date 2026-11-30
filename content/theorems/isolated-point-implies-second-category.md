---
name: A space with an isolated point is of second category
kind: implication
hypotheses: [has-isolated-point]
conclusion: second-category
status: lean
lean: TopologyByExample.not_isMeagre_univ_of_hasIsolatedPoint
cross_ids:
  pi-base: [T000314]
---
## Statement

Every space that [has an isolated point](../properties/has-isolated-point.md) is
[of second category](../properties/second-category.md).

## Proof

Let $x$ be an isolated point of $X$, so that $\{x\}$ is open. A set $N$
containing $x$ is not nowhere dense: $\{x\}$ is an open set contained in
$\overline{N}$, so $x$ lies in the interior of $\overline{N}$. So $x$ lies in no
nowhere dense set, and $X$ is not a union of nowhere dense sets, countably many
or otherwise. $\blacksquare$
