---
name: Every open extension admits an H-space structure
kind: transfer
operator: open-extension
clauses:
  - [result.h-space]
status: lean
lean: TopologyByExample.openExtension_admitsHSpace
---
## Statement

Every [open extension](../operators/open-extension.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

Write $Y$ for the extension and $p$ for its new point. Use $p$ as the
basepoint and the constant map with value $p$ as multiplication. Both
translations by $p$ are homotopic to the identity by the same homotopy.
Set $H(0,y)=p$ and $H(t,y)=y$ for $t>0$. This fixes $p$ throughout.

The only open set containing $p$ is $Y$. For every other open set $U$,
the inverse image is $(0,1]\times U$, open in $[0,1]\times Y$.
Thus $H$ is continuous. $\blacksquare$
