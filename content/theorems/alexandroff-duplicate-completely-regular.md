---
name: Complete regularity and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: completely-regular
status: lean
lean: TopologyByExample.AlexandroffDuplicate.completelyRegularSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[completely regular](../properties/completely-regular.md) if and only if $X$ is
completely regular.

## Proof

Complete regularity passes to the inner copy. Conversely, suppose $X$ is completely
regular. An outer point can be separated from any closed set missing it by a function
equal to zero there and one elsewhere, since its singleton is clopen.

For a closed set $C$ missing $i(x)$, choose a neighbourhood $B(U,F)$ of $i(x)$ missing
$C$. Take a continuous $f:X\to[0,1]$ equal to zero at $x$ and one outside $U$. Set
$f\circ p$ equal to one on $o[F]$, leaving its other values unchanged. This gives a
continuous function because $o[F]$ is clopen. It vanishes at $i(x)$ and is one on $C$.
$\blacksquare$
