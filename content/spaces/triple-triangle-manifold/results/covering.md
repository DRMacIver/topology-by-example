---
name: The universal covering
order: 4
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.universal
---
## Statement

The projection $P\times P'\times P'\to E$ is a universal
covering with deck group $T$. Its domain is homeomorphic to
$\mathbb R^6$.

## Proof

Put
$$
\Pi=\{(a,b)\in D\times D':\lambda(a)=\sigma(b)\},
\qquad B=(P\times P')/\Pi .
$$
This is the [reflected base](../../reflected-power-bundle/results/base.md).
Since $\Pi$ acts freely, an element of $T$ fixing a point must
have $a=b=1$. Its last component belongs to $K=\ker\mu$.
An even word fixing a point is conjugate to a
[power of a vertex rotation](../../triangle-fibre-product-manifold/results/covering.md).
The [label $\mu$](labels.md) preserves the orders of the three
rotations, so such a word in $K$ is trivial.

The three plane actions are
[properly discontinuous](../../../theorems/triangle-group-proper.md).
For a compact subset of the product, each component of a triple
taking the subset to meet itself must take the corresponding
compact projection to meet itself. There are only finitely many
such triples. This free action thus gives a covering, with $T$
acting transitively on each fibre. Each
[plane](../../triangle-fibre-product-manifold/results/covering.md) is homeomorphic
to $\mathbb R^2$. The domain is therefore contractible and the
covering is universal. $\blacksquare$
