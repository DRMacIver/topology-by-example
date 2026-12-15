---
name: Small loops are trivial in the limit
status: lean
lean: TopologyByExample.ConnectedBabelCube.iInf_imageSubgroup_eq_bot
order: 8
---
## Statement

Let $x \in \mathcal{C}$. For an open set $U$ containing $x$, let $G_U$ be the image of
$\pi_1(U, x)$ in $\pi_1(\mathcal{C}, x)$ under the inclusion. Then the intersection of the
subgroups $G_U$, over all open sets $U$ containing $x$, is trivial.

## Proof

Let $N_X$ be the smallest open neighbourhood of $x_X$ in the factor $X$.

*A loop in $N_X$ is nullhomotopic in $N_X$.* Let $\gamma$ be a loop at $x_X$ with image in $N_X$.
Every open set containing $x_X$ contains $N_X$, so the map $H(s, t) = \gamma(s)$ for $t > 0$ and
$H(s, 0) = x_X$ is continuous: the preimage of an open set containing $x_X$ is everything, and the
preimage of any other open set $W$ is $\gamma^{-1}(W) \times (0, 1]$. It is a homotopy of loops from
the constant loop to $\gamma$.

*Conclusion.* Let $g$ lie in every $G_U$, and fix a factor $X$. Take $U$ to be the open set of
points whose $X$-coordinate lies in $N_X$. Then $g$ is the class of a loop in $U$, so its
$X$-coordinate is the class of a loop in $N_X$, which is trivial by the first step. So every
coordinate of $g$ is trivial under the isomorphism of the
[fundamental group with the product](results/fundamental-group.md), and $g = 1$. $\blacksquare$

The same holds for any product of finite spaces.
