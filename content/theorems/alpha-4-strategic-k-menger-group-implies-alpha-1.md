---
name: 'Strategically $k$-Menger groups with $\alpha_4$ satisfy $\alpha_1$'
kind: implication
hypotheses: [admits-topological-group-structure, alpha-4, strategically-k-menger]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.Absorber.one
lean_proof: "@TopologyByExample.Alpha.Absorber.one X t h1 h2 h3"
---
## Statement

Every [strategically $k$-Menger](../properties/strategically-k-menger.md)
[topological group](../properties/admits-topological-group-structure.md)
satisfying [$\alpha_4$](../properties/alpha-4.md) satisfies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Pass to the
[Kolmogorov quotient group](kolmogorov-quotient-admits-topological-group-structure.md).
It is Hausdorff and retains both the
[winning strategy](kolmogorov-quotient-strategically-k-menger.md) and
[$\alpha_4$](kolmogorov-quotient-alpha-4.md). The
[criterion for Hausdorff groups](strategic-k-menger-group-alpha-criterion.md)
is the same for $\alpha_4$ and $\alpha_1$, so the quotient has
$\alpha_1$. This property
[lifts to the original group](kolmogorov-quotient-alpha-1.md).
$\blacksquare$
