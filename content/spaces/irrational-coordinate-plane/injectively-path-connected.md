---
value: true
status: lean
lean: instance
---
Fix a point $(a, b) \in X$ with both coordinates irrational. For any point $(x, y) \in X$:
- if $x$ is irrational, the vertical segment from $(x, y)$ to $(x, b)$ and the horizontal segment from $(x, b)$ to $(a, b)$ lie entirely in $X$;
- if $y$ is irrational, the horizontal segment from $(x, y)$ to $(a, y)$ and the vertical segment from $(a, y)$ to $(a, b)$ lie entirely in $X$.

Each nondegenerate line segment is an arc. Because [joining by arcs is transitive in a Hausdorff space](../../theorems/joining-arcs-in-hausdorff-spaces.md), every point of $X$ is joined by an arc to $(a, b)$ (or coincides with it), and hence any two distinct points of $X$ are joined by an arc. $\blacksquare$
