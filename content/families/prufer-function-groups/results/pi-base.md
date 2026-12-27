---
name: 'The threshold for a point-countable $\pi$-base'
order: 3
status: lean
lean: TopologyByExample.PrueferFunction.piBase_iff
---
## Statement

$G_A$ admits a [point-countable $\pi$-base](../../../theorems/cp-point-countable-pi-base.md)
if and only if $|A|=\mathfrak c$.

## Proof

*Continuum many centres suffice.* The surface $P_A$ has
[cardinality $\mathfrak c$](../../prufer-surfaces/values/cardinality-c.md).
Choose an injection $e:P_A\to A$ and put
$$
F_x=\{x,[e(x),0],[e(x),1]\}.
$$
If $f$ is injective on $F_x$, then it separates the two indicated
slopes at $e(x)$. This happens for [only countably many centres](crossings.md),
hence for only countably many $x$. The surface is
[locally compact](../../prufer-surfaces/values/locally-compact.md)
and [Hausdorff](../../prufer-surfaces/values/t2.md), hence completely
regular. Apply the [finite test criterion](../../../theorems/cp-point-countable-pi-base.md).

*A point-countable $\pi$-base requires continuum many centres.*
The [density bound](../../../theorems/cp-point-countable-density.md)
gives $d(G_A)\ge|P_A|=\mathfrak c$. Since
[$d(G_A)=\max(\aleph_0,|A|)$](density.md) and $A\subseteq\mathbb R$,
this forces $|A|=\mathfrak c$. $\blacksquare$
