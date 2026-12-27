---
name: Cantor copies obstruct Rothberger selection
kind: implication
hypotheses: [t2, contains-cantor-set]
conclusion: ~rothberger
status: lean
lean: TopologyByExample.ContainsCantorSet.not_rothberger
---
## Statement

A [Hausdorff](../properties/t2.md) space containing a [Cantor set](../properties/contains-cantor-set.md) is not [Rothberger](../properties/rothberger.md).

## Proof

The copy is compact, hence closed. It would inherit Rothberger
selection, by extending each open cover to the whole space with
the complement of the copy. Then it would be
[scattered](compact-t2-rothberger-implies-scattered.md), which
[is impossible](contains-cantor-set-not-scattered.md). $\blacksquare$
