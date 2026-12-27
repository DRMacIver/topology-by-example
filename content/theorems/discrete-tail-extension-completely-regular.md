---
name: 'Complete regularity of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: completely-regular
status: lean
lean: TopologyByExample.DiscreteTailExtension.completelyRegular_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [completely regular](../properties/completely-regular.md)
if and only if $X$ is.

## Proof

Suppose $X$ is completely regular. For a root $x$ and a basic
neighbourhood $p^{-1}(U)\cap T_n$, choose a continuous
$f:X\to[0,1]$ that vanishes at $x$ and is one outside $U$. Use
$f\circ p$ on $T_n$ and the constant one elsewhere. Since $T_n$
is clopen this function is continuous, and it equals one outside
the prescribed neighbourhood. A leaf is separated from all other
points by the indicator of the complement of its clopen singleton.
For the converse restrict to the subspace of roots. $\blacksquare$
