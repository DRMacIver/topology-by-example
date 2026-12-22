---
name: "Counting homeomorphisms by the multiplicities of quotient points"
kind: general
concerns: {operators: [kolmogorov-quotient], properties: [countable-homeomorphism-group]}
status: lean
lean: TopologyByExample.QuotientLifts.countable_iff
---
## Statement

The [homeomorphism group of $X$ is countable](../properties/countable-homeomorphism-group.md)
if and only if both of the following hold.

* Only finitely many points of $X$ belong to nonsingleton fibres of its
  [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
* Only countably many homeomorphisms of the quotient preserve fibre cardinalities.

## Proof

Every permutation within a fibre preserves all open sets. If infinitely
many points belong to nonsingleton fibres, choose infinitely many disjoint
pairs, each in a common fibre. This is possible either in a single infinite
fibre or by taking one pair from each of infinitely many fibres.
Independently interchanging the members of each pair gives uncountably
many homeomorphisms. Moreover, every homeomorphism of the quotient
preserving fibre cardinalities [lifts](kolmogorov-quotient-lifts.md).

Conversely each homeomorphism induces a homeomorphism of the quotient
preserving fibre cardinalities. This determines the map on every singleton
fibre. Under the first condition, only a permutation of a finite set
remains to be specified. $\blacksquare$
