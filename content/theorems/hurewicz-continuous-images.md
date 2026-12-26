---
name: Continuous images of Hurewicz spaces
kind: general
concerns: {properties: [hurewicz]}
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.image
---
## Statement

If $X$ is [Hurewicz](../properties/hurewicz.md) and $f:X\to Y$ is a continuous
surjection, then $Y$ is Hurewicz.

## Proof

Pull back each indexed open cover of $Y$ along $f$, retaining the labels.
Use [indexed selection](hurewicz-indexed-selections.md) on $X$ and take the
same finite sets of labels on $Y$. Every $y$ has a preimage $x$, so every
round covering $x$ in the inverse image also covers $y$ in the original space. $\blacksquare$
