---
name: Path components of a dominated product
kind: general
concerns:
  properties: [path-connected, finitely-generated-homology]
status: lean
lean: TopologyByExample.ProductDomination.pathConnected
---
## Statement

Let $X$ and $Y$ be nonempty. Suppose $X$ has only finitely many
path components and there are maps $i:X\times Y\to X$ and
$r:X\to X\times Y$ such that $ri$ is homotopic to the identity.
Then $Y$ is path connected.

## Proof

Write $r=(p,q)$, $u(x)=i(x,y_0)$ and $v(y)=i(x_0,y)$ for fixed
$x_0\in X$ and $y_0\in Y$. The composite $pu$ acts as the identity
on path components, so $p$ acts surjectively on the finite set
of components and hence bijectively. Since $pv$ is homotopic to a
constant, $v$ maps $Y$ into one path component of $X$. Now $qv$
meets only one path component of $Y$ and is homotopic to the
identity. $\blacksquare$
