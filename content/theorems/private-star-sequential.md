---
name: Sequentiality of private stars
kind: transfer
operator: private-star
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.PrivateStar.sequential_iff
---
## Statement

The [private star](../operators/private-star.md) is sequential
if and only if $X$ is sequential.

## Proof

Suppose $X$ is sequential. A sequentially closed set $A$ has closed
trace on the [private extension](private-extension-sequential.md).
If $r\notin A$, then $R$ misses $A$, since every constant sequence
at a point of $R$ converges to $r$. Thus the complement of $A$ is
open. Conversely, sequentiality passes to the closed copy of $X$. $\blacksquare$
