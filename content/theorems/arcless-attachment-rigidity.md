---
name: Rigidity of arcless attachments
kind: transfer
operator: arcless-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, arg1.subsingleton, result.rigid]
status: lean
lean: TopologyByExample.AttachmentModel.rigid_of_polish
lean_proof: >-
  fun hs hc ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.AttachmentModel.rigid_of_polish TopologyByExample.pseudoArcModel hn)
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[arcless attachment](../operators/arcless-attachment.md).
Then $A$ is [rigid](../properties/rigid.md).

## Proof

First consider the tree $T$. Deleting mark $m_k$ in copy $i$ leaves
$c(i,k)+2$ components. There is one for each child attached at this
mark, together with the part on the parent side. To see this, truncate
just after the last such child was added. Each punctured pseudo-arc
is connected, so in this finite tree the indicated pieces are
connected and relatively clopen after the deletion. The fibre over
the deleted point consists of that point alone, since no later copy
attaches there. The inverse image of each piece stays connected.
Every further finite attachment joins a connected copy at a single
point, and the union of the resulting pieces is dense in the inverse
image by truncation.

The same argument gives connected complement for any unmarked point
in a finite stage. A point on an infinite branch misses the dense
connected union of the finite stages, so its complement is connected
too. Only countably many points are marked, leaving infinitely many
possible roots even in the first pseudo-arc. The component counts
distinguish the marks individually. The marks are dense in every
copy and hence in $T$, proving rigidity of $T$.

Write $D$ for the attachment points in the core. If a homeomorphism
of $A$ sent a point $p\in D$ into the open part of a leaf, then
infinitely many disjoint punctured leaves at $p$ would have images
meeting that open part. Indeed $p$ is in the closure of each such
punctured leaf. Their images are clopen after deletion of the image
of $p$, so intersecting with the whole target leaf minus that image
gives infinitely many disjoint nonempty clopen sets there. This
contradicts the finite component counts in $T$. Density of $D$ in
the closed core and the same argument for the inverse show that the
core is invariant.

Off the core, the punctured leaves are connected and clopen, hence
are the components. A homeomorphism permutes them and therefore their
closures. In the coordinates of any two corresponding leaves the
induced homeomorphism $T\to T$ is the identity. It sends root to
root, and the roots are distinct. Thus each leaf is fixed pointwise
and so is the core by density of $D$.
