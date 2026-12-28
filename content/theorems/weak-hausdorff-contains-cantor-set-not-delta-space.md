---
name: Cantor copies obstruct the Gerlits–Nagy δ property
kind: implication
hypotheses: [weak-hausdorff, contains-cantor-set]
conclusion: ~delta-space
status: lean
lean: TopologyByExample.ContainsCantorSet.not_delta
---
## Statement

A [weak Hausdorff](../properties/weak-hausdorff.md) space containing
a [Cantor set](../properties/contains-cantor-set.md) fails the
[Gerlits–Nagy δ property](../properties/delta-space.md).

## Proof

The copy is closed by weak Hausdorffness, so it would
[inherit the δ property](delta-space-inducing-closed-range.md).
Being compact, it is metacompact and would therefore be
[Rothberger](delta-space-metacompact-implies-rothberger.md).
Then it would be [scattered](compact-t2-rothberger-implies-scattered.md),
[which it is not](contains-cantor-set-not-scattered.md). $\blacksquare$
