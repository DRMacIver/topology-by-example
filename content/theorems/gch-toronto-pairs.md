---
name: Pairs of points with equal closure labels in a Toronto space
kind: general
concerns: {properties: [toronto, finite]}
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoBeta.pairs
---
## Statement

Assume [GCH](../axioms/gch.md). In an infinite
[Toronto space](../properties/toronto.md) of cardinality $\kappa$
there are pairwise disjoint two-point sets
$\{x_\alpha,y_\alpha\}$ for $\alpha<\kappa$ such that $x_\alpha$
and $y_\alpha$ have the same
[closure label](gch-toronto-small-traces.md) over the union
of the earlier pairs.

## Proof

Choose the pairs by transfinite recursion. At stage $\alpha$
the union $D$ of the earlier pairs has cardinality less than
$\kappa$. The $\kappa$ remaining points have
[fewer than $\kappa$ labels](gch-toronto-small-traces.md) over
$D$, so two distinct points have the same label. $\blacksquare$
