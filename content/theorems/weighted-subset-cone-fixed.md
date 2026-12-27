---
name: The fixed-point property of weighted subset cones
kind: general
concerns:
  properties: [compact, metrizable, totally-path-disconnected, fixed-point-property]
status: lean
lean: TopologyByExample.WeightedSubsetCone.fixedPointProperty
---
## Statement

Let $C$ be a compact [totally path disconnected](../properties/totally-path-disconnected.md)
metric space with a point $p$. For $m\le1$ its
[weighted subset cone](weighted-subset-cone.md) $X_m$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $f:X_m\to X_m$ be continuous and write $a$ for the apex.
Suppose $f(a)\ne a$, and let $K$ be the support of $f(a)$.
The heights in $[m,1]$ at which $K$ is admissible form a
[closed set](weighted-sets-closed.md) containing the height of
$f(a)$. Increasing the height preserves admissibility, so this set
is an interval $[b,1]$ with $b<1$.

Write $\gamma(s)$ for the point represented by $(s,K)$, so
$\gamma(1)=a$. Let $g(s)$ be the height of $f(\gamma(s))$ minus
$s$. This function is continuous and $g(1)<0$. Take $c$ to be the
largest member of the compact set
$$
\{b\}\cup\{s\in[b,1]:g(s)=0\}.
$$
Then $g(s)\le0$ throughout $[c,1]$, since any positive value there
would give a later zero. Thus $f\circ\gamma$ stays below the apex
on $[c,1]$. Its support is continuous and admissible at height one,
hence [constant](weighted-sets-paths.md) and equal to $K$.

If $c=b$, the height of $f(\gamma(c))$ is at least $b$ by the
minimality of $b$, so $g(c)=0$. If $c>b$, the definition of $c$
gives $g(c)=0$ directly. Thus $f(\gamma(c))$ has the same support
and height as $\gamma(c)$, so $\gamma(c)$ is fixed. $\blacksquare$
