---
name: Integral scalars on rational homology
kind: general
concerns:
  properties: [finitely-generated-homology]
status: lean
lean: TopologyByExample.CWComplexes.integral_of_homology_scalar
---
## Statement

Let $n>0$. Suppose $H_n(X;\mathbb Z)$ is finitely generated and
$H_n(X;\mathbb Q)$ is nonzero. If a continuous self-map of $X$ acts by
a scalar $r$ on $H_n(X;\mathbb Q)$, then $r$ is an integer.

## Proof

Let $L$ be the image of $H_n(X;\mathbb Z)$ in $H_n(X;\mathbb Q)$.
It is finitely generated and torsion-free, hence free abelian of finite
rank. It spans the rational homology, since multiplying a rational cycle
by a common denominator gives an integral cycle. In particular $L\ne 0$.

The self-map preserves $L$ because pushing forward a chain commutes
with extension of coefficients. Choose a basis element $v$ of $L$.
Writing $r=a/b$ with $b>0$ and $\gcd(a,b)=1$, the equation
$b(rv)=av$ in $L$ shows that $b$ divides $a$ by comparison of
the coefficients of $v$. Hence $b=1$. $\blacksquare$
