---
name: Compact Hausdorff images in locally Hausdorff pseudoradial spaces are sequentially compact
kind: general
concerns:
  properties: [pseudoradial, locally-hausdorff, compact, t2, sequentially-compact]
status: lean
lean: TopologyByExample.RadialMore.Pseudo.isSeqCompact_range
---
## Statement

If $f:Y\to X$ is a continuous map from a compact Hausdorff space into
a [locally Hausdorff](../properties/locally-hausdorff.md)
[pseudoradial](../properties/pseudoradial.md) space, its image is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Write a sequence in the image as $(f(y_n))$ and let $p$ be a cluster
point of $(y_n)$ in $Y$. Choose a Hausdorff open neighbourhood $U$ of
$f(p)$. Since $Y$ is compact Hausdorff, $p$ has a compact neighbourhood
$C\subseteq f^{-1}(U)$.

Pass to a subsequence with all $y_n$ in $C$. Its image has a cluster
point in $f(C)$ by compactness. By the
[subsequence lemma](pseudoradial-cluster-subsequence.md), a further
subsequence of the image sequence converges to a point in $U$.
The compact set $f(C)$ is closed in $U$, so this limit belongs to
$f(C)$. $\blacksquare$
