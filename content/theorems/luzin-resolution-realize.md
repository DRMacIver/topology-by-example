---
name: 'Recognizing zero-dimensional compacta inside resolved prisms'
kind: general
axioms: [exists-luzin-set]
concerns:
  properties: [locally-second-countable, zero-dimensional, compact, metrizable]
status: lean
lean: TopologyByExample.LuzinResolution.Components.realize
---
## Statement

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md).
Every nonempty [zero-dimensional](../properties/zero-dimensional.md)
compact metric space $Y$ occurs, up to homeomorphism, as the
[subspace $S(X_E)$ of singleton components](luzin-resolution-prescribe.md)
of the locus without second countable neighbourhoods in a
[resolved prism](resolved-prism.md), for some uncountable
$E\subseteq[-1,1]$ satisfying the
[Luzin condition](luzin-resolution-sites.md).

## Proof

The space $Y$ is second countable and Hausdorff. It therefore
[embeds in the real line](zero-dimensional-second-countable-t1-implies-embeddable-in-real-line.md)
by zero-dimensionality. Compose with a homeomorphism of the line
onto $(-1,1)$. The image $K$ is compact and contains no
nondegenerate interval, since $Y$ is totally disconnected.
Thus $K$ is nowhere dense. Apply the
[prescription theorem](luzin-resolution-prescribe.md) to $K$. $\blacksquare$

**Remark.** Nonhomeomorphic choices of $Y$ give nonhomeomorphic
prisms. Every homeomorphism preserves the locus of points without second
countable neighbourhoods, and its restriction to that locus
preserves connected components. It carries $S(X_E)$ homeomorphically
onto the corresponding subspace of the target.
