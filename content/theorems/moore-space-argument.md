---
name: "Continuous arguments on a cylinder with a collapsed end"
kind: general
concerns: {spaces: [circle]}
status: lean
lean: TopologyByExample.MonotoneLight.moore_log
---
## Statement

Let $n\ge 0$ be an integer and $h:I\times S^1\to S^1$ continuous.
Suppose $h$ is constant on the top circle, and $h(0,z)=h(0,w)$ whenever
$z^n=w^n$. There is a continuous $g:I\times S^1\to\mathbb R$ satisfying
$e^{ig}=h$ with the same two constancy properties.

## Proof

Choose an argument of the common value at the top and lift the homotopy
from top to bottom through the covering $\mathbb R\to S^1$. Write
$b(z)=g(0,z)$. If $u^n=1$, the continuous function
$z\mapsto b(uz)-b(z)$ takes values in $2\pi\mathbb Z$, so is constant
by connectedness. Rotation by $u$ preserves the maximum of $b$ and
hence this constant is zero. Taking $u=z/w$ proves the assertion
whenever $z^n=w^n$. $\blacksquare$
