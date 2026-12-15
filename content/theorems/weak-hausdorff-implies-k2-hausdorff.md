---
name: Weak Hausdorff spaces are $k_2$-Hausdorff
kind: implication
hypotheses: [weak-hausdorff]
conclusion: k2-hausdorff
status: lean
lean: TopologyByExample.EvaluationGlue.k_two
---
## Statement

Every [weak Hausdorff](../properties/weak-hausdorff.md) space is
[$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

Let $f,g:K\to X$ be continuous with $K$ compact Hausdorff.
The union of their images is the continuous image of the compact
Hausdorff sum $K\sqcup K$, hence is
[Hausdorff](weak-hausdorff-compact-hausdorff-image.md).
The coincidence set is the inverse image of its closed diagonal
under $(f,g)$. $\blacksquare$
