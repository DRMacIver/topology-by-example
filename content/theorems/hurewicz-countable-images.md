---
name: Hurewicz selection for countably many images of one space
kind: general
concerns: {properties: [hurewicz]}
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.of_countable_images
---
## Statement

Let $X$ have [the Hurewicz property](../properties/hurewicz.md). If $Y$ is the union of the ranges
of a countable family of continuous maps $f_i:X\to Y$, then $Y$ has the same property.

## Proof

Consider a sequence of indexed open covers of $Y$. For each $i$, pull them
back along $f_i$ and use [indexed Hurewicz selection](hurewicz-indexed-selections.md)
on $X$. In round $n$ combine the finite choices for the first $n$ maps in
an enumeration. Each $y=f_i(x)$ is covered in all late rounds, since the
choices for $i$ are eventually included and eventually cover $x$. $\blacksquare$
