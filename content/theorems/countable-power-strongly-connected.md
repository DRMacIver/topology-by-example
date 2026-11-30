---
name: A countable power is strongly connected iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [strongly connected](../properties/strongly-connected.md) if and only if $X$ is strongly connected.

## Proof

*If $X$ is strongly connected.* Let $f$ be a continuous real function on $X^{\mathbb{N}}$, and let $x, y \in X^{\mathbb{N}}$. For $k \in \mathbb{N}$ let $x^k$ be the sequence that agrees with $y$ in the coordinates $n < k$ and with $x$ in the others; so $x^0 = x$, and $x^{k+1}$ differs from $x^k$ at most in the coordinate $k$. The map from $X$ to $X^{\mathbb{N}}$ that puts its argument in the coordinate $k$ and agrees with $x^k$ elsewhere is continuous, since each coordinate of it is constant or the identity. Composed with $f$ it is a continuous real function on $X$, so it is constant, and $f(x^{k+1}) = f(x^k)$. Hence $f(x^k) = f(x)$ for every $k$. The sequence $(x^k)$ converges to $y$, since a basic open set containing $y$ restricts only finitely many coordinates, and $x^k$ agrees with $y$ in all of them once $k$ is large. Since $f$ is continuous, $f(x^k) \to f(y)$, so $f(y) = f(x)$.

*If $X^{\mathbb{N}}$ is strongly connected.* Let $f$ be a continuous real function on $X$, and let $\pi_0 : X^{\mathbb{N}} \to X$ be the first projection. Then $f \circ \pi_0$ is continuous, so it is constant. The map $\pi_0$ is surjective, since each $x \in X$ is the image of the constant sequence $(x, x, \dots)$, so $f$ is constant. $\blacksquare$
