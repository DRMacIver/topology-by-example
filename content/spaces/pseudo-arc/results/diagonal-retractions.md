---
name: Retractions of the pseudo-arc square onto its diagonal
status: lean
lean: TopologyByExample.PseudoArcConstruction.diagonal_retraction
---
## Statement

The only retractions of the square of the pseudo-arc $P$ onto
its diagonal are
$$
(x,y)\longmapsto(x,x)
\qquad\text{and}\qquad
(x,y)\longmapsto(y,y).
$$

## Proof

A retraction has the form $(x,y)\mapsto(f(x,y),f(x,y))$ with
$f:P\times P\to P$ continuous. Since the diagonal is fixed,
$f(x,x)=x$. The [idempotent operation theorem](idempotent-operations.md)
makes $f$ one of the two coordinate projections. Both choices
give retractions. $\blacksquare$
