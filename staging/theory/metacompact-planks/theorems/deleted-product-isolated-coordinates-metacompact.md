---
name: Deleted products of spaces with at most one nonisolated point are metacompact
kind: general
status: lean
lean: TopologyByExample.metacompactSpace_deleted_prod_of_isolated
concerns:
  properties: [metacompact]
---
## Statement

Let $p\in X$ and $q\in Y$, and suppose that every point of $X\setminus\{p\}$
and every point of $Y\setminus\{q\}$ is isolated. Then
$(X\times Y)\setminus\{(p,q)\}$ is metacompact.

## Proof

Given an open cover, choose a cover member at each point $z$. Intersect it
with the horizontal row through $z$ if its first coordinate is $p$, with the
vertical column through $z$ if its second coordinate is $q$, and with the
singleton $\{z\}$ otherwise. These intersections are open: the required row
or column has an isolated fixed coordinate, and points with both coordinates
isolated are isolated in the product.

They cover the deleted product and refine the original cover. A point $(x,y)$
can belong only to the sets chosen at $(p,y)$, $(x,q)$ and $(x,y)$, among those
points present in the deleted product. Thus each point belongs to at most
three members. $\blacksquare$
