---
name: 'Ordinary interiors of the defining closed sets'
order: 2
status: lean
lean: TopologyByExample.DensityPowers.supported
---
## Statement

Write $X$ for the refinement and $e:X\to\mathbb R$ for its real
coordinate. Then $e$ satisfies the
[neighbourhood condition](../../../theorems/thick-neighbourhoods-lift.md).
That is, for each open $U\subseteq X$ and $x\in U$ there is an ordinary
open $V\subseteq\mathbb R$ which belongs to the
[point ultrafilter](../../../theorems/measure-traces-density.md) at
$e(x)$ and satisfies $e^{-1}(\overline V)\subseteq U$.

## Proof

Choose a [basic neighbourhood](../index.md) given by a closed set
$D$ and contained in $U$. Put $V=\operatorname{int}D$. For all
sufficiently small $r>0$, the fraction of $[e(x)-r,e(x)+r]$
outside $V$ is bounded by $Cr^2/(2r)=Cr/2$. This tends to zero, so
$V$ belongs to the [point ultrafilter](../../../theorems/measure-traces-density.md)
at $e(x)$. Since $\overline V\subseteq D$, its preimage lies in $U$. $\blacksquare$

The set $V$ found here even has density one at $e(x)$.
