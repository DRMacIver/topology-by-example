---
name: "Gδ points after attaching lines"
kind: transfer
operator: attached-lines
rule: iff-all
property: gdelta-points
status: lean
lean: TopologyByExample.AttachedLines.gdeltaPoints_iff
---
## Statement

The space $L(X)$ with [attached lines](../operators/attached-lines.md)
has [$G_\delta$ points](../properties/gdelta-points.md) if and only if
$X$ does.

## Proof

*If $X$ has $G_\delta$ points.* The singleton of $(x,t)$ is the intersection of the preimages of $\{x\}$
under projection and $\{t\}$ under height. Both maps are continuous
and both singletons are $G_\delta$ sets.

*If $L(X)$ has $G_\delta$ points.* Restrict the open sets to the zero section. $\blacksquare$
