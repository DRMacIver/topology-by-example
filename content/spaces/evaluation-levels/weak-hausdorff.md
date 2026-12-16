---
value: true
status: lean
lean: TopologyByExample.EvaluationLevels.weak
---
Each level is a closed copy of $Y$. Indeed its inclusion is continuous.
For a closed subset of that level, the complement has open level traces
and contains every other level. The limit condition holds by choosing
the lower bound high enough to avoid the exceptional level whenever
it lies below the limit.

Given a continuous map from a compact Hausdorff space, restrict to
the inverse image of each level. The image there is closed since
the level is [weak Hausdorff](../evaluation-power/weak-hausdorff.md).
Only [finitely many levels](results/finite-levels.md) are met, so the
entire image is closed. $\blacksquare$
