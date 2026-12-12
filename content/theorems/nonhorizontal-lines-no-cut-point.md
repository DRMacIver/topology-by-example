---
name: "Continuous nonhorizontal lines prevent cut points"
kind: general
concerns:
  properties: [has-cut-point]
status: lean
lean: TopologyByExample.CutMore.lines
---
## Statement

Give the plane a topology in which every affine parametrization of
a nonhorizontal line is continuous. Then the plane has no cut point.

## Proof

Fix a point $p$ and a vertical line $L$ missing $p$. Through each
other point pass lines of slopes $1$ and $-1$. At least one misses
$p$. Each such line is connected and meets the connected set $L$.
Their union with $L$ is therefore connected, and covers the punctured plane. $\blacksquare$
