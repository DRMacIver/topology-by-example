---
name: '$\alpha_{1.5}$ implies the full transversal dichotomy'
kind: implication
hypotheses: [alpha-1-5]
conclusion: full-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.full_of_half
---
## Statement

Every [$\alpha_{1.5}$](../properties/alpha-1-5.md) space satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

Given disjoint rows converging to $x$, apply $\alpha_{1.5}$ to the
rows themselves. The resulting set contains all but finitely many
points of infinitely many rows and converges to $x$. This is the
first alternative of the dichotomy. $\blacksquare$
