---
name: 'Under $\mathsf{OCA}$, the initial part of the Franklin–Rajagopalan space fails complete normality'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.FranklinRajagopalanInitial.not_completelyNormalSpace_of_oca
concerns:
  properties: [completely-normal]
  spaces: [franklin-rajagopalan-initial]
references:
  - source: nyikos-soukup-velickovic-1995
    locator: Theorem 1.1, p. 13
    note: the obstruction for all $\gamma\mathbb N$-spaces
---
## Statement

Under the [Open Coloring Axiom](../axioms/oca.md), the
[initial part of the Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-initial/index.md)
is not [completely normal](../properties/completely-normal.md).

## Proof

The initial part is [Hausdorff](../spaces/franklin-rajagopalan-initial/t2.md)
and locally compact. Indeed the
[compact clopen basic sets](../spaces/franklin-rajagopalan-space/results/basic-sets-compact-clopen.md)
at countable indices stay inside the initial part, and natural numbers
are isolated. These natural numbers form a countable open discrete set.
It is dense since each basic neighbourhood of an index contains infinitely
many natural numbers. The remaining points form a
[copy of $\omega_1$](../spaces/franklin-rajagopalan-initial/results/indices-closed-copy-of-omega-one.md).
Thus the [obstruction for $\gamma\mathbb N$-spaces](oca-no-completely-normal-gamma-n.md)
applies. $\blacksquare$
