---
name: 'The resolved prism is compact Hausdorff and first countable'
kind: general
concerns:
  properties: [compact, t2, first-countable]
status: lean
lean: TopologyByExample.LuzinResolution.basic_properties
---
## Statement

Let $E\subseteq\mathbb R$. Put
$B=\{(t,u,v): |t|\le 1,\ |u|\le v\le 1\}$ and
$g_x(t)=|t-x|\sin(1/(t-x))$ for $t\ne x$, with $g_x(x)=0$.
The **resolved prism** $X_E$ is the subspace of $B\times[-1,1]^E$
defined by

$$
(v+|t-x|)z_x=u+g_x(t) \qquad (x\in E).
$$

Write $\pi:X_E\to B$ for the projection. The points of $E$ are the
*sites*, and for $x\in E$ the set $F_x=\pi^{-1}\{(x,0,0)\}$ is the
*exceptional fibre* at $x$.

The space $X_E$ is [compact](../properties/compact.md),
[Hausdorff](../properties/t2.md) and
[first countable](../properties/first-countable.md).

## Proof

The functions $g_x$ are continuous even at $x$ since
$|g_x(t)|\le |t-x|$. Each equation defines a closed set in a
compact Hausdorff product.

Where the coefficient
$v+|t-x|$ is positive, the ratio determining $z_x$ is continuous and
lies in $[-1,1]$ because $|u|\le v$. Thus $\pi$ is onto. Only at
$(x,0,0)$ with $x\in E\cap[-1,1]$ can a coordinate be free, and there
only $z_x$ is free. This coordinate identifies $F_x$ with $[-1,1]$.
If $x\in E$ and $|x|>1$, then $F_x$ is empty.

At an ordinary point, convergence of the projected points suffices
for convergence in $X_E$. At $p\in F_x$, one also needs convergence
of $z_x$. Indeed, every other coordinate is continuous in the
projection near $\pi(p)$. This gives a countable neighbourhood basis
in both cases. At $p\in F_x$ one can use

$$
|t-x|<\varepsilon,\qquad v<\varepsilon,\qquad
|z_x-z_x(p)|<\varepsilon
$$

for positive rational $\varepsilon$, since $|u|\le v$.
$\blacksquare$
