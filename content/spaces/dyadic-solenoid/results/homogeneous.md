---
name: Homogeneity
status: lean
lean: TopologyByExample.DyadicSolenoid.homogeneous
---
## Statement

For any $x,y\in\Sigma_2$, there is a homeomorphism of $\Sigma_2$ taking
$x$ to $y$.

## Proof

The compatibility equations are preserved by coordinatewise multiplication
and inversion. The identity sequence belongs to $\Sigma_2$, so these
operations give an abelian group. They are continuous as restrictions of
the corresponding operations on the product of circles. Translation by
$yx^{-1}$ is therefore a homeomorphism, with inverse translation by
$xy^{-1}$, and sends $x$ to $y$. $\blacksquare$
