---
name: The fundamental group is the product of those of the factors
status: lean
lean: TopologyByExample.ConnectedBabelCube.nonempty_fundamentalGroup_mulEquiv
order: 7
---
## Statement

For every point $x \in \mathcal{C}$, the projections induce an isomorphism
$$\pi_1(\mathcal{C}, x) \cong \prod_{X \in \mathcal{K}} \pi_1(X, x_X).$$

## Proof

This holds for any product $\prod_i Z_i$ of spaces. A path in the product is exactly a family of
paths in the factors, and a homotopy of paths in the product is exactly a family of homotopies of
paths in the factors, by the universal property of the product topology. So the map sending the
class of a loop $\gamma$ to the family of classes of its coordinates $\gamma_i$ is a bijection
$\pi_1(\prod_i Z_i, x) \to \prod_i \pi_1(Z_i, x_i)$; it is a homomorphism because each projection
induces one. $\blacksquare$

