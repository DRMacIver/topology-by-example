---
name: Punctured rigid attachment
arity: 1
lean: TopologyByExample.PuncturedRigidAttachmentOp {arg1}
notation: '\mathcal{N}({arg1})'
phrase: the punctured rigid attachment of {arg1}
---

## Definition

Let $\mathcal R(K)$ be the [rigid attachment](rigid-attachment.md) of a space
$K$. A point $(k, z)$ of $\mathcal R(K)$ is a **tip** if $z_e = 2^{-e}$ for some
$e$, that is, if it is the far end of the edge $e$ of an attached branch. The
**punctured rigid attachment** $\mathcal N(K)$ is $\mathcal R(K)$ with all tips
removed:

$$\mathcal N(K) = \{(k, z) \in \mathcal R(K) : z_e < 2^{-e} \text{ for all } e\}.$$

## Notes

Edges start at dyadic points strictly inside earlier edges, so no edge starts at
a tip, and the arc joining a point of $\mathcal N(K)$ to $K \times \{0\}$ passes
through no tip. Consequently $K \times \{0\}$ lies in $\mathcal N(K)$, and the
deformation retraction of $\mathcal R(K)$ onto it restricts to one of
$\mathcal N(K)$.

Let $K$ be connected, separable and metrizable with at least two points. Then
both $\mathcal N(K)$ and the set of tips are dense in $\mathcal R(K)$. Every tip
is a limit of points below it on its edge, which gives the first statement. For
the second, the points at which edges start are dense in every branch, and among
them are points whose child edges are arbitrarily short, so every point of a
branch is a limit of tips; the branches accumulate on $K \times \{0\}$ because
the attachment points are dense in $K$.
