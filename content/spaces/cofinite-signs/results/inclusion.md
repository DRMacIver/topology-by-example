---
name: The antipodal quotient embeds as a union of path components
status: lean
lean: TopologyByExample.CofiniteSigns.inclusion
order: 1
---
## Statement

In the [extension](../index.md) $X=A\cup D$, the inclusion of $A$
is an embedding whose image is a union of path components.

## Proof

Open sets have open trace on $A$. Conversely, for each open $U$ of $A$,
the set $U\cup D$ is open in $X$ since $A$ is finite. This proves
the embedding.

Collapse $A$ to zero and send the $n$th point of $D$ to $n+1$ in the
[cofinite naturals](../../../spaces/cofinite-naturals/index.md).
Preimages of cofinite sets are cofinite since the fibres are finite,
and their traces on $A$ are empty or all of $A$. The map is therefore
continuous. Its composite with any path is
[constant](../../../theorems/countable-t1-paths-constant.md), so no
path starting in $A$ leaves it. $\blacksquare$
