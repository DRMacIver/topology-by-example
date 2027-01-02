---
name: "The second derivative at a failure of the full transversal dichotomy"
kind: general
concerns:
  properties: [t2, pointwise-countable-type, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.TransversalLevels.mem_second
---
## Statement

Suppose the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
fails at $x$ in a Hausdorff space $X$. If $x$ lies in a compact subset
of $X$ with a countable [outer base](compact-base-modulo-finite.md),
then $x$ belongs to the [second Cantor–Bendixson derivative](../glossary/cantor-bendixson-derivative.md)
$X''$.

## Proof

By the [local lower bounds](full-transversal-local-bounds.md), every
open neighbourhood of $x$ contains at least
[$\mathfrak b$](bounding-dominating-splitting-numbers.md) points of
the first derivative $X'$. In particular $x$ cannot be isolated in
$X$. It belongs to $X'$ and every neighbourhood of it there contains
a point different from $x$. Thus $x\in X''$. $\blacksquare$
