---
name: Finite supports in Cantor cubes detect Scott openness
kind: general
concerns:
  properties: [d-space, scott, k2-space, pseudoradial]
status: lean
lean: TopologyByExample.ScottCube.isOpen_iff_finite_support
---
## Statement

Let $X$ be a [$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md). Identify subsets of $I$
with their characteristic functions in the product $\{0,1\}^I$ of
discrete two-point spaces. A set $U\subseteq X$ is open if and only
if it passes the following test for every set $I$ and every continuous
$f:\{0,1\}^I\to X$.
$$
 f(I)\in U\quad\Longrightarrow\quad
 f(F)\in U\text{ for some finite }F\subseteq I.
$$

## Proof

*The test implies openness.* First take $x\leq y$ in the specialisation
order with $x\in U$. On $\{0,1\}^{\mathbb N}$ take the map with value
$x$ at full support and $y$ everywhere else. It is continuous, since
every open containing $x$ contains $y$ and the full-support singleton
is closed. Every finite support maps to $y$, so $y\in U$.

For a nonempty directed set $D$ with $\sup D\in U$, use the
[map representing its supremum](directed-suprema-from-cantor-cubes.md).
Every finite support maps into $D$ and full support maps to $\sup D$.
The test gives $D\cap U\ne\varnothing$. Together with upward closure,
this proves Scott openness.

*Openness implies the test.* If $f(I)\in U$, the open set $f^{-1}(U)$
contains a basic neighbourhood of full support. Setting just the
finitely many specified coordinates to $1$ gives a finite support
in that neighbourhood. $\blacksquare$
