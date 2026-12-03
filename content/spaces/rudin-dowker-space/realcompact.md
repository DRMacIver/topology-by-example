---
value: false
status: lean
lean: TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
Let $Y$ be [Rudin’s realcompactification](../rudin-realcompactification/index.md) of $X$. By the [identification with the Hewitt realcompactification](../rudin-realcompactification/results/hewitt-identification.md), there is a homeomorphism from $Y$ onto the closure $\overline{e_X(X)}$ of the image of $X$ under the evaluation map $e_X : X \to \mathbb{R}^{C(X, \mathbb{R})}$ sending each $x \in X$ to $e_X(x)$. Because $Y$ contains $X$ [properly](../rudin-realcompactification/results/proper-extension.md), $e_X(X)$ is not closed in $\mathbb{R}^{C(X, \mathbb{R})}$. Hence $e_X$ is not a closed embedding, so $X$ is not [realcompact](../../properties/realcompact.md). $\blacksquare$
