---
name: Strong zero-dimensionality of large private extensions
kind: transfer
operator: large-private-extension
rule: iff-all
property: strongly-zero-dimensional
status: lean
lean: TopologyByExample.LargePrivateExtension.stronglyZeroDimensional_iff
---
## Statement

The [large private extension](../operators/large-private-extension.md)
of $X$ is [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
if and only if $X$ is.

## Proof

To separate disjoint zero sets in $X$, pull them back along $\pi$,
take a clopen separator in the extension and restrict it along $i$.

Conversely, let $A,B$ be disjoint zero sets in the extension.
Separate their traces in $X$ by a clopen set $U$ containing
$i^{-1}(A)$ and missing $i^{-1}(B)$. Use the
[neighbourhood construction](large-private-extension-normal.md)
with $U$ and $X\setminus U$. The resulting open sets are disjoint
and cover the extension, so each is clopen. $\blacksquare$
