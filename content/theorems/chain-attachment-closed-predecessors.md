---
name: Adding a predecessor below each of several closed points
kind: general
concerns:
  properties: [has-closed-point, collectionwise-hausdorff, pseudonormal, connected,
    has-cut-point, dim-at-most-one]
status: lean
lean: TopologyByExample.ChainAttachment.predecessor
---
## Statement

Let $X$ be a topological space with at least two points, and take a
nonempty family of [closed points](../properties/has-closed-point.md)
$a_i$. Adjoin one new point $q_i$ below each $a_i$, as in the
[chain attachment](artinian-chain-attachments.md) with $m=n=0$.

The resulting space $Y$ has the same closed points, the same covering
dimension and the same answers to
[collectionwise Hausdorffness](../properties/collectionwise-hausdorff.md)
and [pseudonormality](../properties/pseudonormal.md) as $X$.
If $X$ is connected, $Y$ has a [cut point](../properties/has-cut-point.md).
If each isolated point of $X$ specialises to a different nonclosed
point, every homeomorphism of $Y$ preserves $X$.

## Proof

The original space is closed and each new point specialises to its
mark. Thus the closed points are unchanged. Each of the two separation
properties passes to a closed subspace. In the opposite direction use
the retraction $r$ sending $q_i$ to $a_i$. It sends each closed set
into its intersection with $X$. Hence disjoint open neighbourhoods
separating the traces of two disjoint closed sets pull back to
disjoint neighbourhoods of the sets themselves. A closed discrete
subset of $Y$ lies entirely in $X$, so disjoint neighbourhoods for
its points also pull back.

Every finite open cover of $Y$ restricts to a cover of $X$. Pulling
a shrinking back by $r$ gives a shrinking of the original cover of
the same multiplicity, since every open set containing $a_i$ contains
$q_i$. The reverse bound follows by pulling covers of $X$ back to $Y$
and restricting their shrinkings.

Connectedness passes from $X$ to $Y$ because each new point is linked
to its mark. Deleting a mark then separates its new point from the
rest, as that point is isolated and its only other specialisation
was the mark. Finally, under the extra hypothesis the new points are
exactly the isolated points without a distinct nonclosed specialisation.
This characterisation is preserved by every homeomorphism.
