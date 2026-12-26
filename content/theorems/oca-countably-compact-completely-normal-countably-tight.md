---
name: 'Under $\mathsf{OCA}$, separable countably compact completely normal Hausdorff spaces have countable tightness'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.CompactHausdorff.tight_of_oca_countablyCompact
concerns:
  properties: [separable, countably-compact, completely-normal, t2, countable-tightness]
---
## Statement

Under the [Open Coloring Axiom](../axioms/oca.md), every
[separable](../properties/separable.md)
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space has
[countable tightness](../properties/countable-tightness.md).

## Proof

The axiom [excludes free $\omega_1$-sequences](oca-no-free-countably-compact-completely-normal.md).
The space is regular because a singleton and a disjoint closed set are
separated and hence have disjoint open neighbourhoods. The
[countable tightness criterion](countably-compact-no-free-implies-countable-tightness.md)
therefore applies. $\blacksquare$
