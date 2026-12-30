---
name: 'A common fixed point obstruction for path connected H-spaces'
kind: general
concerns:
  properties: [h-space, path-connected]
status: lean
lean: TopologyByExample.LuzinResolution.fixed_subsingleton
---
## Statement

In a [path connected](../properties/path-connected.md)
[H-space](../properties/h-space.md) at most one point is fixed
by every self-map homotopic to the identity.

## Proof

Let $m$ be the multiplication with homotopy unit $e$. Suppose
$p,q$ are both fixed by every such map. A path from $p$ to $e$
gives a homotopy from $x\mapsto m(p,x)$ to $x\mapsto m(e,x)$,
which is homotopic to the identity. Thus $m(p,q)=q$.
Using a path from $q$ to $e$ in the second coordinate gives
$m(p,q)=p$. Hence $p=q$. $\blacksquare$
