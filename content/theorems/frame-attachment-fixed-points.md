---
name: Fixed points on frame attachments
kind: transfer
operator: frame-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.fixed-point-property, arg1.subsingleton]
status: lean
lean: TopologyByExample.FrameAttachment.not_fixed
lean_proof: >-
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.FrameAttachment.not_fixed hn h0)
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[frame attachment](../operators/frame-attachment.md).
Then $A$ fails the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Cyclic rotation of the four coordinates of the frame preserves the
defining conditions. A fixed tuple would have all four entries equal,
which is impossible. Projection onto the first frame of a tree is
a retraction, and so is projection onto the first leaf of the
attachment. Compose these projections with the rotation and the
inclusion of the initial frame back into $A$. Every fixed point
would have to lie in that frame and be fixed by the rotation.
