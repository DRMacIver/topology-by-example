---
name: 'Fixed points from approximations of the identity'
kind: general
concerns:
  properties: [fixed-point-property, t2]
status: lean
lean: TopologyByExample.LuzinResolution.fixed_approximation
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and let $Y$ have
the [fixed-point property](../properties/fixed-point-property.md).
Suppose that for every open neighbourhood $R$ of the diagonal
in $X^2$ there are continuous maps $a:X\to Y$ and $b:Y\to X$
with $(p,b(a(p)))\in R$ for every $p\in X$.
Then $X$ has the fixed-point property.

## Proof

Suppose $f:X\to X$ is continuous and has no fixed point. Take
$$
R=\{(p,q):p\ne f(q)\}.
$$
This is open because $X$ is Hausdorff and contains the diagonal.
Choose $a,b$ as in the hypothesis. A fixed point $y$ of $afb$
gives $p=f(b(y))$ with $a(p)=y$. Then $p=f(b(a(p)))$ contradicts
$(p,b(a(p)))\in R$. $\blacksquare$
