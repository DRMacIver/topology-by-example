---
name: The open extension is quasi-metrizable iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: quasi-metrizable
status: lean
lean: TopologyByExample.OpenExtension.quasiMetrizableSpace_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ is [quasi-metrizable](../properties/quasi-metrizable.md) if and only if $X$ is.

## Proof

Truncate a compatible quasi-metric at one. For the added point $p$ and every old point $x$, set $d(p,x)=0$ and $d(x,p)=1$. The bound of one gives the triangle inequality for paths through $p$, and the small forward balls give exactly the extension topology. Conversely restrict the distance to $X$. $\blacksquare$
