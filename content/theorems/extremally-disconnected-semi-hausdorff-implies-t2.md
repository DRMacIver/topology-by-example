---
name: Extremally disconnected semi-Hausdorff spaces are Hausdorff
kind: implication
hypotheses: [extremally-disconnected, semi-hausdorff]
conclusion: t2
status: lean
lean: TopologyByExample.StoneComponents.hausdorff
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[semi-Hausdorff](../properties/semi-hausdorff.md) space is
[Hausdorff](../properties/t2.md).

## Proof

Given distinct points $x,y$, choose a regular open set $U$ containing
$x$ and omitting $y$. Its closure is open, so
$U=\operatorname{int}\overline U=\overline U$.
Hence $U$ and its complement are disjoint open neighbourhoods of
$x$ and $y$. $\blacksquare$
