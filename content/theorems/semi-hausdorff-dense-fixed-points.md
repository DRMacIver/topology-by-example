---
name: 'A dense set of fixed points determines the identity under semi-Hausdorff separation'
kind: general
concerns:
  properties: [semi-hausdorff, closed-retracts]
status: lean
lean: TopologyByExample.LineBridges.dense_fixed
---
## Statement

In any [semi-Hausdorff](../properties/semi-hausdorff.md) space
$X$, a continuous selfmap fixing every point of a dense set is
the identity.

## Proof

Suppose $f(x)\ne x$. Take a regular open set $U$ containing
$f(x)$ and omitting $x$. The fixed points in $f^{-1}(U)$ are
dense in this open set and belong to $U$. Thus $f^{-1}(U)$
is an open neighbourhood of $x$ contained in $\overline U$.
It follows that $x\in\operatorname{int}\overline U=U$,
a contradiction. $\blacksquare$
