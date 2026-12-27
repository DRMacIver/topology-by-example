---
name: 'Regularity of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: regular
status: lean
lean: TopologyByExample.DiscreteTailExtension.regular_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [regular](../properties/regular.md) if and only if $X$ is.

## Proof

Suppose $X$ is regular. At a leaf take its clopen singleton. Inside a
basic neighbourhood $p^{-1}(U)\cap T_n$ of a root $x$, choose a closed
neighbourhood $K$ of $x$ in $X$ contained in $U$. Then
$p^{-1}(K)\cap T_n$ is a closed neighbourhood of $x$ in the extension
contained in the given one. The converse follows by taking the subspace
of roots. $\blacksquare$
