---
name: 'Independence of other coordinates'
order: 6
status: lean
lean: TopologyByExample.BernsteinCross.depends
---
## Statement

Let $f:X_A\to X_A$ be continuous. If $x_i=y_i$ then $f(x)_i=f(y)_i$.

## Proof

Varying a single coordinate $j\ne i$ turns the $i$th output into a
continuous map $G_j\to G_i$, which is [constant](cross.md).
Finite changes away from $i$ therefore leave this output unchanged.
The tuples obtained by such changes to $x$ are dense in the fibre
with fixed $i$th coordinate, so continuity and Hausdorffness give
the conclusion. $\blacksquare$
