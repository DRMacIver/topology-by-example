---
name: 'Countable tightness of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.DiscreteTailExtension.countablyTight_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ has [countable tightness](../properties/countable-tightness.md)
if and only if $X$ does.

## Proof

Countable tightness passes to the subspace of roots. Conversely, suppose
$X$ has countable tightness and $x\in\overline A$ for a subset $A$ of
the extension. If $x$ is a leaf then $x\in A$, so use $\{x\}$.

If $x$ is a root, the basic neighbourhoods show that
$x\in\overline{p[A\cap T_n]}$ in $X$ for every $n$. Choose a countable
subset of this projection whose closure contains $x$ and lift its
points to a countable set $C_n\subseteq A\cap T_n$.
Every basic neighbourhood $p^{-1}(U)\cap T_n$ of $x$ meets $C_n$.
Hence $\bigcup_n C_n$ is a countable subset of $A$ whose closure
contains $x$. $\blacksquare$
