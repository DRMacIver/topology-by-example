---
name: A common fixed point for every nonconstant continuous selfmap
status: lean
lean: TopologyByExample.LineBridges.BridgedEarring.fixes_hub
---
## Statement

Every nonconstant continuous selfmap of the bridged Hawaiian
earring fixes the common point $o$ of the old circles.

## Proof

Use the [marks and bridges](../index.md) in the order
$$
v_{4k}=d_k,\quad v_{4k+1}=b_{2k},\quad
v_{4k+2}=z_{k+2}(\sqrt2),\quad v_{4k+3}=b_{2k+1}.
$$
Every neighbourhood of $o$ meets every sufficiently late block
of four consecutive vertices. Indeed it contains $z_{k+2}(\sqrt2)$
for all sufficiently large $k$, by the one-point compactification
description of the earring.

No other point $x$ has this property. Choose a neighbourhood of
$x$ meeting only finitely many punctured circles and containing
at most one bridge. This can be done inside one punctured circle
or inside a bridge chart. Choose a request $d_k$ on a circle
with arbitrarily large index. That index is at most $k$, so
the entire block $v_{4k},\ldots,v_{4k+3}$ can be made to miss
the chosen neighbourhood.

The [bound on gaps between visits](../../../theorems/line-bridges-visits.md)
passes from $o$ to its image under every nonconstant continuous
selfmap. Hence the image is $o$. $\blacksquare$
