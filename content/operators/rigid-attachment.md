---
name: Rigid attachment
arity: 1
lean: TopologyByExample.RigidAttachmentOp {arg1}
notation: '\mathcal{R}({arg1})'
phrase: the rigid attachment of {arg1}
---
## Definition

Fix a compact rigid dendrite $D \subseteq [0,1]^{\mathbb N}$ whose branches
$T_0, T_1, T_2, \dots$ at a common endpoint $0$ are pairwise non-homeomorphic compact
nondegenerate dendrites, each meeting the others only in $0$, with $0$ an endpoint of each.
For a space $K$, choose once and for all an injective sequence $(d_n)$ in $K$ with dense range
when such a sequence exists. The **rigid attachment** $\mathcal R(K)$ is the subspace

$$\mathcal R(K) = (K \times \{0\}) \cup \bigcup_n \{d_n\} \times T_n$$

of $K \times [0,1]^{\mathbb N}$: a copy of $K$ with the branch $T_n$ attached at the point
$d_n$. When $K$ has no such sequence, $\mathcal R(K) = K \times \{0\}$.

## Notes

A connected separable metrizable space $K$ with at least two points has no isolated point, so a
countable dense subset of $K$ is infinite and can be listed without repetition; the attachment
points then form a dense set. The projection $r(k, z) = k$ is a retraction of $\mathcal R(K)$
onto the copy $K \times \{0\}$ of $K$, which is closed.

If $K$ moreover has no [cut point](../properties/has-cut-point.md), then $\mathcal R(K)$ is
[rigid](../properties/rigid.md): a self-homeomorphism must fix every branch point of every
attached dendrite, because the branches are pairwise non-homeomorphic and removing a point of
the copy of $K$ does not disconnect $K$; the fixed points are dense, so it is the identity.
