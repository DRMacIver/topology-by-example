---
name: Sequentiality and open extensions
kind: transfer
operator: open-extension
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.OpenExtension.sequential_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ is [sequential](../properties/sequential.md) if and only if $X$ is sequential.

## Proof

Suppose the extension is sequential. If $A$ is sequentially closed in $X$, then $A\cup\{p\}$ is sequentially closed in the extension. Indeed any sequence in this union converging to an old point is eventually in the open set $X$, so its tail lies in $A$. Hence $A\cup\{p\}$ is closed and so is its trace $A$.

Conversely, suppose $X$ is sequential. For a nonempty sequentially closed subset $S$ of the extension, the trace $S\cap X$ is sequentially closed and hence closed in $X$. A constant sequence in $S$ converges to $p$, so $p\in S$. The complement of $S$ is therefore open in $X$ and in the extension. $\blacksquare$
