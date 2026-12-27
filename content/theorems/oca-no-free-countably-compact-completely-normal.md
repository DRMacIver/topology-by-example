---
name: 'Under $\mathsf{OCA}$, separable countably compact completely normal Hausdorff spaces have no uncountable free sequences'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.CompactHausdorff.no_freeSeq_of_oca
concerns:
  properties: [separable, countably-compact, completely-normal, t2]
references:
  - source: nyikos-soukup-velickovic-1995
    locator: Theorems 0.10 and 1.1, pp. 12–13
---
## Statement

Under the [Open Coloring Axiom](../axioms/oca.md), no
[separable](../properties/separable.md)
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space contains a
[free $\omega_1$-sequence](countably-compact-no-free-implies-countable-tightness.md).

## Proof

Such a sequence would give an increasing $\omega_1$-tower $A$ with
[$\gamma(A)$ completely normal](completely-normal-tower-from-free-sequence.md).
The [open colouring argument](oca-no-completely-normal-tower-space.md)
rules out every such tower. $\blacksquare$
