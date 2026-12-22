---
name: Moving a finite set to a basepoint by homotopy
kind: general
concerns:
  properties: [path-connected, normal, t1, lc]
status: lean
lean: TopologyByExample.FiniteSupportExtension.collapse
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md)
[normal](../properties/normal.md) [$T_1$](../properties/t1.md)
[$LC$](../properties/lc.md) space and $b\in X$.
For every finite set $A\subseteq X$ there is a map $f:X\to X$
homotopic to the identity relative to $b$ such that $f[A]\subseteq\{b\}$.

## Proof

First move one point $x\ne b$. Choose a neighbourhood $V$ of $x$
whose inclusion in $X$ is nullhomotopic. Following the contraction
by a path to $b$ gives a homotopy $H$ from the inclusion to the
constant map at $b$.

Choose a closed neighbourhood $K\subseteq V\setminus\{b\}$ of $x$.
By normality take a continuous $\lambda:X\to[0,1]$ equal to one at $x$
and zero off the interior of $K$. On $K$ use the homotopy
$(t,y)\mapsto H(t\lambda(y),y)$, and off its interior keep $y$ fixed.
These maps agree on the overlap of the two closed sets, giving a
homotopy on all of $X$ that fixes $b$ and moves $x$ to $b$.

Apply this procedure successively to the current images of the points
of $A$, skipping any already at $b$. Once at $b$ a point stays there.
$\blacksquare$
