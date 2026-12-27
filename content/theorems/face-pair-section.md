---
name: A section avoiding every open top simplex of the order of pairs
kind: general
concerns: {properties: [cw-complex, compact]}
status: lean
lean: TopologyByExample.CWTube.ghostSection_exterior
---
## Statement

Let $K$ be a simplicial complex on $d+3$ labels, $d\ge2$ even,
with at least four labels occurring in no face. Write $F$ for
the order of nonempty faces and $Q$ for the order of
[disjoint face pairs](../families/manifold-products/index.md)
of $K$ and its Alexander dual. Suppose chains in $Q$ have at most
$d+1$ elements. Take an unused label $g$ among the four and
put $s(A)=(A,\{g\})$. The image of $|s|:|F|\to|Q|$ misses the
interior of every $d$-simplex.

## Proof

The complement of $\{g\}$ contains another unused label,
so $\{g\}$ is a face of the dual. It is disjoint from every
face of $K$. The resulting map $s$ is monotone. At any point
of its [realised image](order-complex-composition.md), all
vertices with positive weight have the same second coordinate
$\{g\}$. In a strict chain of such vertices the first coordinates
strictly increase by inclusion. Their sizes range from $1$
to at most $(d+3)-4=d-1$. There are thus fewer than $d+1$
positive weights, as required. $\blacksquare$
