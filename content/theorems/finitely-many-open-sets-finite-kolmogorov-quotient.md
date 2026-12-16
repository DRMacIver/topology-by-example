---
name: Finitely many open sets give a finite Kolmogorov quotient
kind: general
concerns:
  properties: [finitely-many-open-sets, finite, t0]
status: lean
lean: TopologyByExample.FiniteOpens.finite_separation
---
## Statement

The Kolmogorov quotient of a space with
[finitely many open sets](../properties/finitely-many-open-sets.md) is
[finite](../properties/finite.md).

## Proof

Associate to each point the collection of all open sets containing
it. Two points give the same collection precisely when they are
topologically indistinguishable, so the quotient injects into the
power set of the topology. $\blacksquare$
