---
name: The closed extension is quasi-metrizable iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: quasi-metrizable
status: lean
lean: TopologyByExample.ClosedExtension.quasiMetrizableSpace_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$ is [quasi-metrizable](../properties/quasi-metrizable.md) if and only if $X$ is.

## Proof

Truncate a compatible quasi-metric at one. For the added point $p$ and every old point $x$, set $d(p,x)=1$ and $d(x,p)=0$. The bound of one gives the triangle inequality for paths through $p$, and the small forward balls give exactly the extension topology. Conversely restrict the distance to $X$. $\blacksquare$
