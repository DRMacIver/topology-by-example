---
name: Filling a sublevel set by means of a continuous logarithm
kind: general
concerns:
  properties: [compact, t2, normal]
status: lean
lean: TopologyByExample.HasContinuousLog.fill
---
## Statement

Let $X$ be compact Hausdorff, let $f:X\to\mathbb C$ and
$\rho:X\to\mathbb R$ be continuous, and let $r$ be real. Suppose
that $f$ has a continuous logarithm on $\{\rho=r\}$ and never
vanishes on $\{\rho>r\}$. There is a continuous
$g:X\to\mathbb C\setminus\{0\}$ agreeing with $f$ on $\{\rho>r\}$.

## Proof

By [normality](compact-t2-implies-normal.md) and the Tietze extension
theorem, extend the real and imaginary parts of the logarithm on
the closed level set to obtain a continuous $u:X\to\mathbb C$.
Use $\exp u$ on $\{\rho\le r\}$ and $f$ on $\{\rho\ge r\}$.
The two functions agree on the intersection of these closed sets
and neither vanishes where it is used. $\blacksquare$
