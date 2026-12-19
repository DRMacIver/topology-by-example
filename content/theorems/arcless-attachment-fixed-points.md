---
name: Fixed points on arcless attachments
kind: transfer
operator: arcless-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.fixed-point-property, arg1.subsingleton, result.fixed-point-property]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.fixed-point-property, arg1.subsingleton, arg1.fixed-point-property]
status: lean
lean: TopologyByExample.ArclessAttachmentOp.fixed_iff
lean_proof: >-
  ⟨fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.ArclessAttachmentOp.fixed_iff hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.ArclessAttachmentOp.fixed_iff hn).mp h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[arcless attachment](../operators/arcless-attachment.md).
Then $A$ has the [fixed-point property](../properties/fixed-point-property.md)
if and only if $X$ does.

## Proof

The property passes to the core by retraction. Conversely, suppose
$X$ and the leaf space $T$ have the property. Project a self-map
of $A$ restricted to the core back onto the core, and choose a fixed
point $x$ of the projected map. Unless $x$ is already fixed, its
image lies in a leaf rooted at $x$. Project the self-map restricted
to that leaf onto the leaf by its tree coordinate. This map moves
the root, so its fixed point lies off the root. Such a point has a
singleton fibre under the projection and is a fixed point of the
original map.

To verify the hypothesis on $T$, the same argument for a single
attachment gives the fixed-point property inductively at each finite
stage, starting with the pseudo-arc. For a continuous $f:T\to T$ and
the truncation $p_n$ to stage $n$, the closed set
$\{t:p_n f(t)=p_n(t)\}$ is nonempty by applying the finite-stage
result to the projected restriction. These sets decrease, so
compactness gives a point in their intersection. All coordinates
of that point agree with those of its image.
