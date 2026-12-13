---
name: Fixed points of continuous self-maps of open extensions
kind: transfer
operator: open-extension
rule: all-implies
property: fixed-point-property
status: lean
lean: TopologyByExample.OpenExtension.fixed_of_fpp
---
## Statement

If $X$ has the [fixed-point property](../properties/fixed-point-property.md), its [open extension](../operators/open-extension.md) $X^{\triangledown}$ has the fixed-point property.

## Proof

Let $p$ be the added point and let $f$ be a continuous self-map moving $p$ to some $a\in X$. The only neighbourhood of $p$ is the whole extension. Hence every open neighbourhood of $a$ contains the whole image of $f$, by taking its preimage. In particular the image lies in the open set $X$.

If $X$ has the fixed-point property, the restriction to $X$ has a fixed point. $\blacksquare$
