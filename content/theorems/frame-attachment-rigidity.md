---
name: Rigidity of frame attachments
kind: transfer
operator: frame-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, arg1.subsingleton, result.rigid]
status: lean
lean: TopologyByExample.AttachmentModel.rigid_of_polish
lean_proof: >-
  fun hs hc ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.AttachmentModel.rigid_of_polish TopologyByExample.frameModel hn)
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[frame attachment](../operators/frame-attachment.md).
Then $A$ is [rigid](../properties/rigid.md).

## Proof

First, a minimal continuum $K$ joining the chosen endpoints exists.
Every nonempty chain of subcontinua containing $p,q$ has compact
intersection containing both. If the intersection were disconnected,
separate its two closed parts by disjoint open sets. By compactness
some member of the chain would lie in their union, meeting both.
This contradicts connectedness, so Zorn's lemma applies.

For $x\in K$ every nonempty clopen part of $K\setminus\{x\}$
contains a surviving endpoint. Otherwise its complement together
with $x$ is a proper closed subset containing $p,q$. It is connected,
since in a separation the part missing $x$ would be clopen in $K$.
This contradicts minimality.

Now delete a tuple $z$ from the frame $B$. The four vertices with a
single $q$ and the other coordinates $p$ are joined in pairs by two
edges meeting at a vertex with two entries $q$. Choose $k$ with
$z_k=p$. The three edges with the $k$th coordinate fixed at $q$
survive intact and meet at a single vertex. Each other surviving
single-$q$ vertex joins this union by varying the $k$th coordinate,
since only that vertex itself has $k$th coordinate $p$ on this edge.
At each surviving double-$q$ vertex at least one incident edge is
intact. Thus all surviving vertices lie in the same connected
component. Any nonempty clopen part of the punctured frame must meet
a surviving vertex by the endpoint property on a punctured edge
and connectedness on an intact edge. This proves connectedness of
the punctured frame.

The [puncture count argument](arcless-attachment-rigidity.md) now
applies to the marked tree and its copies attached to $X$. It uses
only that $B$ is a nondegenerate compact metric continuum with
connected punctures. In particular the unmarked points, available
as roots, include all but countably many points of its initial copy.
