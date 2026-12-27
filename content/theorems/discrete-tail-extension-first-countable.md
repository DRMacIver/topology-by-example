---
name: 'First countability of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.DiscreteTailExtension.firstCountable_iff
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [first countable](../properties/first-countable.md)
if and only if $X$ is.

## Proof

At a root $x$ take the sets $p^{-1}(U)\cap T_n$ for all $n$ and
all $U$ in a countable open neighbourhood base at $x$ in $X$.
They form a countable neighbourhood base at the root. At each leaf
use its singleton. Conversely, first countability passes to subspaces. $\blacksquare$
