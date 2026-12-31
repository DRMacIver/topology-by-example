---
name: Normal Hausdorff F-spaces of countable tightness are strongly KC
kind: implication
hypotheses: [f-space, countable-tightness, t2, normal]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.ExtremalTree.stronglyKC_tight
---
## Statement

Every [normal](../properties/normal.md) Hausdorff
[F-space](../properties/f-space.md) of [countable tightness](../properties/countable-tightness.md)
is [strongly KC](../properties/strongly-kc.md).

## Proof

Every countably compact subset is
[finite](normal-hausdorff-countable-tightness-f-space-finite-subsets.md),
hence closed by the Hausdorff property. $\blacksquare$
