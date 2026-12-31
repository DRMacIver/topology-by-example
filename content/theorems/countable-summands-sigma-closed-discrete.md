---
name: 'Sums of countable T₁ spaces are σ-closed-discrete'
kind: general
concerns:
  properties: [countable, t1, sigma-closed-discrete]
status: lean
lean: TopologyByExample.RigidTraces.countable_summands
---
## Statement

The topological sum of any family of
[countable](../properties/countable.md) [$T_1$](../properties/t1.md)
spaces is [σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

Label the points within each summand by distinct natural numbers.
For a fixed number, the corresponding set and all its subsets meet
each summand in at most one point. They are closed because they
are closed in each summand. Thus each set of equally labelled points
is closed discrete, and these sets cover the sum. $\blacksquare$
