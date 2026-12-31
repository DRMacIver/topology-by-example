---
name: 'The fan satisfies $P$ and fails $Q$'
status: lean
lean: TopologyByExample.Alpha.Rothberger.Construction.separates
order: 4
---
## Statement

The [matrix fan](../index.md) satisfies $P$ and fails $Q$.

## Proof

*Property $P$.* No infinite set converges to an isolated point.
Given an eligible family of infinite sets converging to $\infty$,
remove $\infty$ from each. The resulting sets remain infinite
and are [small](traces.md). They have a small $P$-amalgamation,
which converges to $\infty$ and still captures the required parts
of the original sets. In particular, omitting the tip changes each
difference in a cofinite capture condition by at most one point.

*Failure of $Q$.* The rows are disjoint infinite small sets, so
they converge to $\infty$. A convergent amalgamation of the rows
would be small and hence belong to $\mathcal I$. The choice of
$\mathcal I$ excludes any $Q$-amalgamation there. $\blacksquare$
