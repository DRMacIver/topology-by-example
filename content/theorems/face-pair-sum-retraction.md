---
name: A face complex retracts from the connected sum with its pair manifold
kind: general
concerns: {properties: [cw-complex, aspherical, torsion-free-homology]}
status: lean
lean: TopologyByExample.BlowUp.Around.Sum.left_inverse
---
## Statement

Let $P$ be a nonempty finite order with path-connected realisation, $d$
a multiple of four greater than $\#P$, and $M$ the corresponding
[manifold of disjoint face pairs](../families/order-complex-blow-ups/index.md)
in dimension $d$. Let $F$ be the order of nonempty chains
of $P$, ordered by inclusion.

Let $X$ be Hausdorff with a marked $d$-disk. This means a
characteristic disk with open interior cell, with a finite
cell decomposition of its exterior such that the attaching
map lands in cells of dimension less than $d$ and some boundary
point maps to a vertex. Use the closed maximum-norm ball of
$\mathbb C^{d/2}$ as the disk.

Form $C=X\mathbin{\#}M$ using this disk and a closed top
simplex of $M$. Use [radial changes of coordinates](radial-marked-homeomorphism.md)
to put a common marked direction at vertices for the
[joining cylinder](connected-sum-with-other-top-cells.md).
The projection $C\to M$ followed by the realised first-face
projection $M\to|F|$ is a left inverse to the section obtained
by placing $A\mapsto(A,\{g\})$ at the $M$ end, with $g$ the
chosen one of four unused vertices.

## Proof

The enlarged set has $d+3$ vertices, so at least four are
unused. In a strict chain of pairs the sum of the sizes of
the two faces strictly increases, from at least two to at
most $d+2$. Indeed disjoint faces cannot cover the enlarged
set, since the complement of the second face is a nonface.
The [section avoids the open simplex](face-pair-section.md).
It therefore takes values in the exterior, which embeds at
the $M$ end of the cylinder and projects back identically.
On the orders the first projection composed with the section
is the identity. [This persists upon realisation](order-complex-retraction.md).
$\blacksquare$
