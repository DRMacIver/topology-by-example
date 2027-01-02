---
name: 'Adjoining a convergence test with $\alpha_1$ preserves all five $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Selects.adjoin_one
---
## Statement

Let $\tau,\sigma,\rho$ be topologies on $X$. At $x\in X$ suppose
a set converges for $\rho$ if and only if it converges for both
$\tau$ and $\sigma$. For example $\rho$ can be the topology generated
by the other two.

For any of the five $\alpha$-properties, if $\tau$ has that property
at $x$ and $\sigma$ has [$\alpha_1$](../properties/alpha-1.md)
at $x$, then $\rho$ has the chosen property at $x$.

## Proof

Take input rows $S_n$ converging for $\rho$. Use $\alpha_1$ for
$\sigma$ to get $Z$ converging to $x$ and almost containing every
$S_n$. Apply the given $\tau$ property to $S_n\cap Z$. These rows
are still infinite, and they are disjoint whenever the original
rows were.

The resulting set $A$ lies in $Z$, so it converges for $\sigma$
as well as $\tau$. The required row condition persists on returning
to $S_n$. Infinite and nonempty intersections persist by inclusion,
and the rows were changed by only finitely many points each.
$\blacksquare$

In particular one can add fewer than $\mathfrak b$ arbitrary tests
to a family of subsets of the integers in the
[orthogonality construction](alpha-swapped-sequences.md). Indeed
the additional tests by themselves give $\alpha_1$ by the
[bounding argument](alpha-swap-cardinal-bounds.md). Thus adding
fewer than $\mathfrak b$ tips while preserving almost disjointness
preserves every $\alpha$-property of a compactified Ψ-space.

To see that two $\alpha_4$ assumptions would not suffice, take
a [space $X$ with $\alpha_4$ whose square fails it](compact-alpha-4-square-failure.md).
On $X^2$ use the two topologies pulled back by the two projections.
Each is a product of $X$ with the indiscrete topology on its
underlying set, so it [has $\alpha_4$](product-alpha-3-alpha-4.md).
Their common refinement is the ordinary product topology.
