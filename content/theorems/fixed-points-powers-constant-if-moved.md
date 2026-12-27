---
name: 'Fixed points on powers from a distinguished point'
kind: general
status: lean
lean: TopologyByExample.HomogeneousSigma.fixed_power
concerns:
  properties: [fixed-point-property, t1]
---
## Statement

Suppose a [$T_1$ space](../properties/t1.md) $X$ has a point
$p$ such that every continuous self-map moving $p$ is constant.
Then every power $X^A$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

*A partial order.* Make $p$ least, with the other points
incomparable. In the coordinatewise order on $X^A$, $x\le y$ means
that $y$ agrees with $x$ wherever $x$ differs from $p$.

*Monotonicity.* Suppose $g:X^A\to X$ is continuous, $x\le y$ and
$g(x)\ne p$. Changing one entry of $x$ equal to $p$ does not
change $g(x)$. Indeed, restricting $g$ to that coordinate line
gives a continuous self-map of $X$ taking $p$ to $g(x)$, so it
is constant. A finite succession of such changes also preserves
$g(x)$. These finite modifications approximate $y$ in the product
topology, and $g^{-1}\{g(x)\}$ is closed. Hence $g(y)=g(x)$.
This proves monotonicity of $g$ and, coordinate by coordinate,
of every continuous $f:X^A\to X^A$.

*Iteration.* Starting at the constant tuple $p$, iterate $f$.
The tuples increase, so each coordinate changes at most once.
They converge to the tuple $z$ of eventual values. Their images
converge to $f(z)$ by continuity. If some $f(z)(i)$ differed from
$z(i)$, then $X\setminus\{z(i)\}$ would be a neighbourhood of
$f(z)(i)$ missing the eventual value of the image sequence at $i$.
Thus $f(z)=z$. $\blacksquare$
