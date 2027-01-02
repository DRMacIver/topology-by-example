---
name: 'The full transversal dichotomy upgrades $\alpha_2$ to $\alpha_{1.5}$'
kind: implication
hypotheses: [alpha-2, full-transversal-dichotomy]
conclusion: alpha-1-5
status: lean
lean: TopologyByExample.Alpha.half_of_two_full
lean_proof: TopologyByExample.Alpha.half_of_two_full h1 h2
---
## Statement

Every [$\alpha_2$](../properties/alpha-2.md) space satisfying the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
has [$\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

Let $(S_n)$ be disjoint rows converging to $x$. Take any thinning
$(T_n)$. Each $T_n$ still converges to $x$, so $\alpha_2$ gives a
set converging to $x$ that meets every $T_n$ infinitely. Choose one
point from each intersection. The resulting full transversal still
converges to $x$.

This rules out the second alternative of the dichotomy. In the first
alternative, intersect the converging set with $\bigcup_n S_n$. The
intersection is countable and contains all but finitely many points
of each of infinitely many rows, so it is infinite as required. $\blacksquare$
