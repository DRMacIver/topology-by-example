---
value: false
status: lean
lean: TopologyByExample.CWGTwo.SevenProduct.not_group
---
We compute the dimension and low homology of $X$ to apply the
[obstruction in dimension 42](../../theorems/forty-two-manifold-not-topological-group.md).

*Local coordinates.* The [two sphere bundles](../octonion-automorphism-group/simply-connected.md)
for $G_2$ have bases $S^6$ and $S^5$, with final fibre $S^3$.
Their local trivialisations give charts in $\mathbb R^{6+5+3}$.
Taking products with four stereographic charts gives charts for $X$ in
$\mathbb R^{14+4\cdot7}=\mathbb R^{42}$.

*Low homology.* At the two stages the equators are $S^5$ and $S^4$,
and both stabilisers are path connected. The
[stabiliser inclusions](../../theorems/sphere-action-stabiliser-low-homology.md)
therefore induce isomorphisms in degrees two and three. Thus $G_2$ has
the homology of $S^3$ in these degrees. By the
[sphere product formula](../../theorems/sphere-product-homology.md)
adjoining the seven-sphere factors leaves these groups unchanged, giving
$$
H_2(X;\mathbb Z)=0,\qquad H_3(X;\mathbb Z)\cong\mathbb Z.
$$

*The obstruction applies.* The space $X$ is
[simply connected](../../theorems/product-simply-connected.md) and a
[compact](../../theorems/product-compact.md)
[CW-complex](../../theorems/product-cw-complex-locally-compact.md), so it has
[finite covering dimension](../../theorems/cw-complex-compact-implies-finite-dimensional.md).
Its chart dimension and cyclic third homology now give the assertion. $\blacksquare$
