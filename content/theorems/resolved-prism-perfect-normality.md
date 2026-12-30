---
name: 'Perfect normality of a prism resolved at Luzin sites'
kind: general
concerns:
  properties: [perfectly-normal, compact, t2]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.perfect
references:
- {source: kunen-2008-locally-connected-hl, locator: "Section 2, Theorem 2.5, p. 3", note: "the corresponding result for Filippov’s space, where points are replaced by spheres"}
---
## Statement

If $E$ satisfies the [Luzin condition](luzin-resolution-sites.md),
the [resolved prism](resolved-prism.md) $X_E$ is
[perfectly normal](../properties/perfectly-normal.md).

## Proof

Fix a closed $K\subseteq X_E$. Write $S$ for the sites whose fibres
meet $K$ and $D=S\setminus\operatorname{int}\overline S$, a countable
set. By [saturation](resolved-prism-saturation.md), $K$ contains the
entire fibre at each site of $S\setminus D$.

Let $g=(\pi,(z_x)_{x\in D})$. Then $K=g^{-1}(g[K])$.
Indeed, over ordinary points there is only one lift. The coordinates
in $D$ distinguish all points of the fibres where membership in $K$
can vary. The image $g[K]$ is compact in a metrizable space, hence a
closed $G_\delta$. Its inverse image is a $G_\delta$ as well. Normality
follows from compactness and the Hausdorff property. $\blacksquare$
