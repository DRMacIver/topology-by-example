---
name: "Finite cellularity implies quasi-H-closedness"
kind: implication
hypotheses: [countably-many-regular-open-sets]
conclusion: quasi-h-closed
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.quasiHClosed
---
## Statement

Every space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
is [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

There are [finitely many irreducible components](finite-regular-open-algebra.md).
Given an open cover, for each component choose a cover member meeting it.
Its intersection with that component is dense there. The closures of
the finitely many chosen sets therefore cover the space. $\blacksquare$
