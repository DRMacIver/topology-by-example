---
name: 'Under the Cohen trace hypothesis $\alpha_{1.5}$ implies $\alpha_1$'
kind: implication
hypotheses: [alpha-1-5]
conclusion: alpha-1
axioms: [cohen-row-traces]
status: lean
lean: TopologyByExample.Alpha.one_of_half_of_traces
---
## Statement

Assume the [Cohen trace hypothesis](../axioms/cohen-row-traces.md).
Every [$\alpha_{1.5}$](../properties/alpha-1-5.md) space is
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Work at a point $x$ satisfying the local $\alpha_{1.5}$ condition.
Use the [countable representation](alpha-countable-profile.md)
to test the five local conditions on a topology on $\mathbb N$.

Given infinite rows converging to the distinguished point, take
any family of at most $\aleph_1$ subsets of $\mathbb N$.
Since $\operatorname{cov}(\mathcal M)>\aleph_1$, the
[colouring argument](cohen-colour-rows.md) supplies a converging
set with all required infinite intersections. The
[trace argument](cohen-tail-union.md) now gives one converging
set almost containing all rows. Intersect it with the union of the
rows. The intersection still converges and is infinite because it
almost contains the first row. This proves $\alpha_1$ at the point
and hence the global implication. $\blacksquare$

A [small hitting subfamily condition](alpha-hitting-half.md)
gives the same pointwise implication. That condition
[fails under the present hypotheses](alpha-hitting-pseudo-intersection.md).
