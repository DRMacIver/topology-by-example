---
value: true
status: lean
lean: TopologyByExample.BlockAlternating.coherent
---
Consider a convergent ultrafilter on $E$. A test specifying
one occupied position of a limit belongs to the ultrafilter
and bounds the level by the index of its block. Thus one level
belongs to the ultrafilter. As in the [compactness argument](locally-compact.md),
the level is closed in the product of discrete finite alphabets.
Take a limit $y$ there. A positive label test holds at $y$ exactly
when it belongs to the ultrafilter. Consequently $y$ is also a
limit in $E$ and specialises to every other limit. This proves
coherence of $E$ by the [directed-limit criterion](../../theorems/coherent-directed-limits.md).

The quotient map is closed, since the saturation of a closed set
is a finite union of translates. Its fibres are finite, so compact
sets have compact inverse images. For two compact saturated sets
in $X$, intersect their compact saturated inverse images in $E$
and project the resulting compact set onto their intersection. $\blacksquare$
