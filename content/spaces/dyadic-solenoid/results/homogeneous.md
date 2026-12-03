---
name: Homogeneity
status: lean
lean: TopologyByExample.DyadicSolenoid.homogeneous
---
## Statement

For any $x, y \in \Sigma_2$, there is a homeomorphism of $\Sigma_2$ taking $x$ to $y$.

## Proof

The constant sequence $(1, 1, \dots)$ lies in $\Sigma_2$, and the compatibility equations
$z_{n+1}^2 = z_n$ are preserved by coordinatewise multiplication and inversion, so $\Sigma_2$
is a subgroup of the abelian group $\mathbb{T}^{\mathbb{N}}$. Multiplication and inversion on
$\Sigma_2$ are continuous as restrictions of the continuous group operations on
$\mathbb{T}^{\mathbb{N}}$. Left translation $z \mapsto yx^{-1}z$ is therefore a
homeomorphism of $\Sigma_2$ (with inverse $z \mapsto xy^{-1}z$) that maps $x$ to $y$.
$\blacksquare$
