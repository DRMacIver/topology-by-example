---
name: Failure of countable $o$-tightness throughout an interval of topologies
kind: general
concerns:
  properties: [admits-topological-group-structure, countable-tightness, sequential]
status: lean
lean: TopologyByExample.FrechetJoin.interval_failure
---
## Statement

Let $G$ be an abelian group equipped with a topology whose square fails
[countable $o$-tightness](tight-implies-o-tight.md). Take the
[topologies $\tau_A$ on $E(L)$](independent-group-conjugate.md).
For distinct $A,B$, every topology between $\tau_A\vee\tau_B$
and the join of all $\tau_C$, inclusive, fails countable $o$-tightness.

## Proof

There is a [continuous open surjection](independent-group-square-quotient.md)
onto the square of $G$. Countable $o$-tightness
[passes to such images](o-tight-open-image.md). $\blacksquare$
