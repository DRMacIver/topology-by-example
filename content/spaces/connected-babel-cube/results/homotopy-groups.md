---
name: The homotopy groups are the products of those of the factors
status: lean
lean: TopologyByExample.ConnectedBabelCube.nonempty_homotopyGroup_mulEquiv
order: 11
---
## Statement

For every $n \ge 1$ and every point $x \in \mathcal{C}$, the homotopy group $\pi_n(\mathcal{C}, x)$
is isomorphic to $\prod_{X \in \mathcal{K}} \pi_n(X, x_X)$.

## Proof

This holds for any product $\prod_i Z_i$ of spaces. Elements of $\pi_n(Z, z)$ are classes of maps
$(I^n, \partial I^n) \to (Z, z)$ under homotopy relative to $\partial I^n$, and the group operation
concatenates two maps along the first coordinate of $I^n$. By the universal property of the product
topology, a map $I^n \to \prod_i Z_i$ is continuous exactly when each coordinate is, and it sends
$\partial I^n$ to the base point exactly when each coordinate does. A homotopy relative to
$\partial I^n$ is a map $I^n \times [0, 1] \to \prod_i Z_i$ with the same boundary condition, so it
is likewise a family of homotopies relative to $\partial I^n$ of the coordinates. So sending the class
of a map to the family of classes of its coordinates is a bijection
$\pi_n(\prod_i Z_i, z) \to \prod_i \pi_n(Z_i, z_i)$. Concatenation of maps is computed
coordinatewise, so this bijection is a homomorphism. Taking $Z_i = X$ for $X \in \mathcal{K}$ gives
the claim. $\blacksquare$
