---
name: A permutation label extending to reflections
order: 1
status: lean
lean: TopologyByExample.TriangleGroups.Reflected.labels
---
## Statement

The permutations $X,Y$ in the [definition](../index.md)
give a surjection $\sigma\colon D'\to A_{17}$ with rotation
orders $3,7,13$. It extends to the full reflection group $W'$.

## Proof

The product $XY$ has one cycle of length thirteen and fixes the
remaining letters. Put
$$
R=(0\,4)(1\,2)(3\,8)(5\,7)(9\,15)(10\,14)(11\,13)(12\,16).
$$
Conjugation by $R$ inverts both $X$ and $Y$. Thus
$RY,XR,R$ are involutions, and the products of consecutive
ones in cyclic order are $(XY)^{-1},X,Y$. Sending
$s'_0,s'_1,s'_2$ to $RY,XR,R$ respectively satisfies the
[reflection relations](../../../theorems/triangle-group-reduction.md)
and gives the claimed labels on $x,y$.

On the seventeen letters, $(Y^{-1}X)^2$ acts by adding one
modulo seventeen and $(X^{-1}Y^2XY^{-1})^{20}$ acts by
$(0\,1\,2)$. Their conjugates include the consecutive
three-cycles, which
[generate $A_{17}$](../../../theorems/triangle-fibre-product-perfect.md). $\blacksquare$
