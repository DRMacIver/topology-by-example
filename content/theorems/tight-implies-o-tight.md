---
name: Countable tightness implies countable $o$-tightness
kind: general
concerns:
  properties: [countable-tightness]
status: lean
lean: TopologyByExample.FrechetJoin.oTight_of_tight
---
## Statement

A space with [countable tightness](../properties/countable-tightness.md)
has **countable $o$-tightness**. This means that if $x$ lies in the
closure of the union of a family of open sets, it lies in the closure
of the union of some countable subfamily.

## Proof

Take a countable subset of the union with $x$ in its closure.
Choose one member of the family through each point of that subset.
The resulting countable subfamily covers the subset. $\blacksquare$
