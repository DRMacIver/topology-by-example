---
name: Two sections detect a continuous logarithm on a product
kind: general
concerns:
  properties: [compact, connected]
status: lean
lean: TopologyByExample.HasContinuousLog.product
---
## Statement

Let $X$ and $Y$ be connected spaces with $Y$ compact. Let
$f:X\times Y\to\mathbb C\setminus\{0\}$ be continuous. Suppose
$f(a,\cdot)$ and $f(\cdot,b)$ have continuous logarithms for some
$a\in X$ and $b\in Y$. Then $f$ has a continuous logarithm.

## Proof

Fix a logarithm $u$ of $f(\cdot,b)$. Each $f(x,\cdot)$ has a
[continuous logarithm](continuous-logarithms-in-connected-families.md).
Choose one, $v_x$, with $v_x(b)=u(x)$. The adjustment by an integral
multiple of $2\pi i$ is possible since the exponentials agree.
The adjusted logarithm is unique, since the difference of any two
logarithms takes values in the discrete set $2\pi i\mathbb Z$ and
$Y$ is connected.

Near each $x_0\in X$ the function
$$
w(x,y)=\operatorname{Log}\frac{f(x,y)}{f(x_0,y)}
$$
is continuous for all $y$ at once, using the principal logarithm
and compactness as in the preceding argument. By uniqueness,
$$
v_x(y)=v_{x_0}(y)+w(x,y)-w(x,b)+u(x)-u(x_0).
$$
Indeed the right hand side has the prescribed value at $b$, and
$\exp w(x,b)=\exp(u(x)-u(x_0))$. Thus $(x,y)\mapsto v_x(y)$ is
continuous and is the required logarithm. $\blacksquare$
