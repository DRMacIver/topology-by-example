---
name: Pruned frame attachment
arity: 1
lean: TopologyByExample.PrunedFrameAttachment {arg1}
notation: '\mathcal{F}_{*}({arg1})'
phrase: the pruned frame attachment of {arg1}
---
## Definition

Let $T$ be the compact tree of frames used in the
[frame attachment](frame-attachment.md). Its *finite stages* are the
unions of the first $n$ frames. A point belongs to a finite stage
exactly when all but finitely many of its coordinates equal the
basepoint.

Delete a countable dense set of points outside all finite stages,
obtaining $T_*$. Such a set exists by the
[Baire category theorem](../theorems/pruned-frame-attachment-topology.md).
In the frame attachment use $T_*$ as the leaf space and choose
distinct noncut points of $T_*$ as roots. The resulting space is the
**pruned frame attachment** $\mathcal F_*(X)$. As before, the
points of attachment are obtained by repeating every term of a dense
sequence infinitely often. If $X$ has no dense sequence, put
$\mathcal F_*(X)=X$.

## Description

For a nondegenerate Polish space $X$ the attachment is
[rigid](../theorems/pruned-frame-attachment-rigidity.md) and
[nowhere locally compact](../theorems/pruned-frame-attachment-topology.md).
The initial frame of each leaf survives the deletion. In particular
the construction retains nondegenerate continua even when $X$ is
totally disconnected.
