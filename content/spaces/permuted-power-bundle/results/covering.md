---
name: The universal covering and the permutation action
order: 1
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.universal
---
## Statement

The map
$$
P\colon U\times U^L\longrightarrow E,\qquad
(u,v)\longmapsto [u,(q(v_i))_{i\in L}]
$$
is a universal covering. Its domain is homeomorphic to
$\mathbb R^{72}$, and its covering group is the
[semidirect product](../../../theorems/permuted-power-perfect.md)
$G=\Gamma^L\rtimes\Gamma$, acting by
$$
(a,g)(u,v)=\bigl(gu,(a_i v_{\rho(g)^{-1}i})_{i\in L}\bigr).
$$

## Proof

Use the [universal covering of $M$](../../triangle-fibre-product-manifold/results/covering.md)
on the base and its seventeenth power on the fibre. The latter
is a quotient covering by $\Gamma^L$, since products of open
sheets give open sheets for the product.

The multiplication rule $(a,g)(b,h)=(a(g\cdot b),gh)$ gives
the displayed action. Projecting the second factor by $q^L$
removes all the $a_i$ and leaves the diagonal action of $g$.
The kernel of $(a,g)\mapsto g$ acts by the coordinatewise
covering transformations over the fibre. Hence the
[covering theorem for flat bundles](../../../theorems/flat-bundle-cover.md)
applies. The covering space is a product of eighteen copies of
$U\cong\mathbb R^4$, so is contractible. $\blacksquare$
