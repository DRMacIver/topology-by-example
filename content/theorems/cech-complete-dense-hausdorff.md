---
name: Čech-complete dense subspaces of Hausdorff spaces
kind: general
concerns: {properties: [cech-complete, t2]}
status: lean
lean: TopologyByExample.CechCompleteSpace.isGδ_range
---
## Statement

If a [Čech-complete](../properties/cech-complete.md) space $X$ is
dense in a [Hausdorff](../properties/t2.md) space $Y$, then $X$ is
a $G_\delta$ in $Y$.

## Proof

Take the neighbourhoods $U_n(x)$ of the
[cover criterion](cech-complete-cover-criterion.md). Let $W_n$ be
the union of all open sets in $Y$ whose traces on $X$ lie in some
$U_n(x)$. Each $W_n$ contains $X$. If $y\in\bigcap_n W_n$, the
traces on $X$ of neighbourhoods of $y$ have the finite intersection
property by density. An ultrafilter extending them contains a
$U_n(x_n)$ for every $n$, so converges to a point of $X$. In $Y$
it also converges to $y$. Uniqueness of limits gives $y\in X$.
$\blacksquare$
