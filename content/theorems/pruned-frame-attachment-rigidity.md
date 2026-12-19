---
name: Rigidity of pruned frame attachments
kind: transfer
operator: pruned-frame-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, arg1.subsingleton, result.rigid]
status: lean
lean: TopologyByExample.AttachmentModel.rigid_of_polish
lean_proof: >-
  fun hs hc ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.AttachmentModel.rigid_of_polish TopologyByExample.prunedFrameModel hn)
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[pruned frame attachment](../operators/pruned-frame-attachment.md).
Then $A$ is [rigid](../properties/rigid.md).

## Proof

Truncation after $n$ coordinates retracts the compact tree $T$ onto
its $n$th stage. If a connected subset $C$ is preserved by all
sufficiently late truncations, its intersection with $T_*$ is
connected. Indeed, given a separation of the intersection, take
points on opposite sides. At a sufficiently late common stage the
truncations of these two points still lie on opposite sides. But
both belong to the connected image of $C$ in that finite stage,
which lies in the intersection.

Consider a surviving point $x$ of infinite depth. Its complement
in $T_*$ contains the dense connected union of finite stages.
For $x$ at finite depth take a stage containing $x$ and every
frame directly attached at $x$. There are only finitely many such
attachments. The fibre of $x$ under this truncation consists of
$x$ alone. Each component of the punctured finite stage has
connected inverse image in $T$. Indeed, subsequent attachments each
add a connected piece at one point, and the union of the successive
inverse images in the finite stages is dense in the full inverse
image. Later truncations preserve that inverse image. The preceding
argument therefore shows it stays connected in $T_*$. Projection
keeps different components separate.

Thus puncture counts are unchanged at every surviving point. The
[marks](frame-attachment-rigidity.md) all survive and are still dense
with distinct counts greater than one. All unmarked points are noncut
points, including all but countably many points of the initial frame.
This proves rigidity of $T_*$ and supplies the roots. As in the
[core argument](arcless-attachment-rigidity.md), infinitely many
leaves at each attachment point force the core to be invariant, and
rigidity of the leaves and distinctness of the roots force the
identity everywhere.
