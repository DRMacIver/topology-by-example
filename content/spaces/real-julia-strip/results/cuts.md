---
name: 'An orbit criterion for cutting the strip'
status: lean
lean: TopologyByExample.RealJuliaStrip.not_isPreconnected_compl_iff
order: 6
---
## Statement

For $L>0$ the point $(b,x)\in S_L$ disconnects $S_L$ on removal
if and only if $f_b^n(x)=0$ for some $n\ge0$.

## Proof

In the [mapping cylinder](cylinder.md) the base interval meets
every vertical interval, so the strip is connected.

*If the orbit hits zero*, then $b=-2$ and we have a
[separating graph](separator.md) $g$. Neither $2$ nor $-2$ hits
zero under $f_{-2}$, so $-2<x<2$. On the punctured strip the
continuous function $(c,y)\mapsto y-g(c)$ never vanishes and has
opposite signs at $(-2,-2)$ and $(-2,2)$.

*Suppose the orbit avoids zero.*
At positive height [removal preserves connectedness](../../../theorems/cylinder-positive-point.md)
since the sign space has no isolated points and the base is connected.
At height zero every sign is forced by a nonzero iterate. Thus the
point has just one label in the connected cylinder, so again
[removal preserves connectedness](../../../theorems/cylinder-unique-base.md). $\blacksquare$
