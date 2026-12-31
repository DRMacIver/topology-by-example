---
name: Preservation of the three triangle coordinates
order: 7
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.components
---
## Statement

Every automorphism of $T$ has the form
$$
(a,b,c)\longmapsto (p(a),q(b),r(c))
$$
for endomorphisms $p$ of $D$ and $q,r$ of $D'$.

## Proof

All coordinate projections are onto. View $T$ first as a fibre
product of $\Pi$ and $D'$ over $A_{17}$ via $(a,b)\mapsto\mu(b)$
and $c\mapsto\mu(c)$. Each component of the automorphism has
perfect image by [perfectness of $T$](fundamental-group.md).
The two projection kernels are commuting normal subgroups.
Their images have the same properties in the component image,
so [one must vanish](../../../theorems/triangle-group-commuting.md).
Thus the component factors through one projection. Apply the
same argument to $\Pi$ if it factors through $\Pi$.

Every homomorphism between $D$ and $D'$ in either direction
is trivial. Indeed, the order of each rotation image divides
a source order and one of the
[target orders](../../../theorems/triangle-group-torsion.md).
The orders are coprime across the two triples.
Hence the first component depends only on $a$, and each of the
last two depends only on $b$ or only on $c$.

The first and third coordinates of an element of $T$ can be
chosen independently. Given $a,c$, choose $b$ with prescribed
labels $\sigma(b)=\lambda(a)$ and $\mu(b)=\mu(c)$ by
[independence](labels.md). So if the second output depended only
on $c$, taking $c=1$ would force $\lambda(p(a))=1$ for all $a$,
contradicting surjectivity. The second output depends on $b$.
If the third output also depended on $b$, the automorphism
would kill the nontrivial last copy of $K$. Thus it depends on $c$. $\blacksquare$
