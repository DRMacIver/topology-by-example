---
name: Product of a discrete space and a countable dense homogeneous space is CDH
kind: transfer
operator: product
clauses:
- - ~arg1.discrete
  - ~arg2.countable-dense-homogeneous
  - result.countable-dense-homogeneous
- - ~arg1.countable-dense-homogeneous
  - ~arg2.discrete
  - result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.PolishSpaces.prod_cdh_of_discrete_cdh
lean_proof: ⟨fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_cdh_of_discrete_cdh, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.prod_cdh_of_cdh_discrete⟩
---
## Statement

If one of $X$ or $Y$ is [discrete](../properties/discrete.md) and the other is [countable dense homogeneous](../properties/countable-dense-homogeneous.md), then $X \times Y$ is countable dense homogeneous.

## Proof

Any two countable dense subsets of $X \times Y$ intersect each clopen fibre over the discrete factor in countable dense subsets, which can be matched independently by autohomeomorphisms of the other factor. $\blacksquare$
