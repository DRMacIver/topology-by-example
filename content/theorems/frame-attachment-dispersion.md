---
name: Countable dispersion in frame attachments
kind: transfer
operator: frame-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.has-countable-dispersion-set, arg1.subsingleton, result.has-countable-dispersion-set]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.has-countable-dispersion-set, arg1.subsingleton, arg1.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.FrameAttachment.dispersion_iff
lean_proof: >-
  ⟨fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.FrameAttachment.dispersion_iff hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.FrameAttachment.dispersion_iff hn).mp h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[frame attachment](../operators/frame-attachment.md).
Then $A$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md)
if and only if $X$ does.

## Proof

The property passes to subspaces by intersection. In particular it
passes from $A$ to its core and from the
[arcless frame](../spaces/arcless-frame/has-countable-dispersion-set.md)
to the frame $B$ on the smaller continuum.

Choose a countable dispersion set $D$ in $B$. Remove its copy from
every piece of the marked tree. Let $S$ be a connected subset of
the remainder. If its $n$th projection misses $D$, that projection
is constant. Otherwise take a value $v\in D$ of this projection.
Its fibre in $S$ is closed and also open. Indeed, no point of this
fibre lies in the $n$th piece. If a later coordinate differs from
the basepoint, this open condition determines all earlier coordinates
by the attachment rules. If no later coordinate differs, the $n$th
coordinate must be the basepoint and the earlier coordinates differ
from the tuple at which piece $n$ attaches. This inequality persists
on a neighbourhood and forces coordinate $n$ to remain at the
basepoint. Thus the fibre is open, as asserted. By connectedness
the projection is constant in either case. This works for every $n$,
so $S$ has at most one point.

Finally remove a countable dispersion set from the core, all the
points of attachment and a countable dispersion set from each leaf.
Each leaf meets the remainder in a clopen set. Thus a connected
subset lies in one such set or in the remaining core. In either
case it has at most one point.
