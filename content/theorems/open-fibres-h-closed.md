---
name: Enlarging the points of an open set to H-closed fibres
kind: general
concerns:
  properties: [h-closed, t2]
status: lean
lean: TopologyByExample.OpenFibres.hClosed
---
## Statement

Let $X,Y$ be [H-closed](../properties/h-closed.md) spaces with $Y$
nonempty, and $U$ open in $X$. Write $p$ for the new point of the
[open extension](../operators/open-extension.md) $Y^{\triangledown}$. The subspace
$$Z=(U\times Y)\cup((X\setminus U)\times\{p\})\subseteq X\times Y^{\triangledown}$$
is H-closed.

## Proof

Points with distinct first coordinates can be separated by open sets
in $X$. Two distinct points above the same point of $X$ have second
coordinates in $Y$, so disjoint open neighbourhoods there separate them
in $Z$. This proves the Hausdorff property.

The [product](product-h-closed.md) $X\times Y$ is H-closed.
Map it onto $Z$ by leaving points above $U$ unchanged and replacing
$(x,y)$ by $(x,p)$ otherwise. This is continuous, since the second
coordinate pulls a proper open subset $C$ of $Y^{\triangledown}$ back to $U\times C$.
Thus $Z$ is [quasi-H-closed](quasi-h-closed-continuous-images.md). $\blacksquare$
