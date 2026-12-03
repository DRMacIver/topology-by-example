---
name: Compact Hausdorff spaces are realcompact
kind: implication
status: lean
lean: TopologyByExample.RealcompactSpace.of_compactSpace
references:
- source: gillman-jerison
  locator: Section 5.9
hypotheses:
- compact
- t2
conclusion: realcompact
---
## Statement

Every compact Hausdorff space is [realcompact](../properties/realcompact.md).

## Proof

Let $X$ be a compact Hausdorff space. Then $X$ is normal, so by Urysohn's lemma continuous real-valued functions separate points of $X$. The evaluation map $e : X \to \mathbb{R}^{C(X, \mathbb{R})}$, defined by $e(x)(f) = f(x)$, is therefore continuous and injective. Because its domain $X$ is compact and its codomain $\mathbb{R}^{C(X, \mathbb{R})}$ is Hausdorff, $e$ is a closed map, hence a closed embedding. Thus $X$ is [realcompact](../properties/realcompact.md). $\blacksquare$
