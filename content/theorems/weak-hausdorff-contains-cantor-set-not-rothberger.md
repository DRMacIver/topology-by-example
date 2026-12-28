---
name: Weak Hausdorff separation and Rothberger selection on Cantor copies
kind: implication
hypotheses: [weak-hausdorff, contains-cantor-set]
conclusion: ~rothberger
status: lean
lean: TopologyByExample.ContainsCantorSet.not_rothberger_of_weakHausdorff
---
## Statement

A [weak Hausdorff](../properties/weak-hausdorff.md) space containing
a [Cantor set](../properties/contains-cantor-set.md) is not
[Rothberger](../properties/rothberger.md).

## Proof

The Cantor copy is closed as a continuous image of a compact Hausdorff
space. It would inherit Rothberger selection, since each open cover
of a closed subspace extends to the whole space by adding its
complement to the open sets representing the cover members.
It would then be [scattered](compact-t2-rothberger-implies-scattered.md),
[which is impossible](contains-cantor-set-not-scattered.md). $\blacksquare$
