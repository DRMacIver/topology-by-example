---
name: 'The countable chain condition in powers of a measure refinement'
kind: general
concerns:
  properties: [countable-chain-condition]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanSierpinski.ccc_power
references:
  - {source: tall-1976-density-topology, locator: "Theorem 2.9, p. 277", note: "the countable chain condition for the density topology itself"}
---
## Statement

For every set of finite outer measure, each finite power of its
[measure refinement](measure-traces-closures.md) satisfies the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

Every nonempty open set contains a product of nonempty open sets
in the factors. Each factor has
[positive outer measure](measure-traces-null.md). Their product also
has positive outer measure. Indeed if a measurable $H$ contains
$A\times B$, then the measurable set of $a$ whose section $H_a$ has
measure at least $\lambda^*(B)$ contains $A$. By Fubini's theorem
$H$ has measure at least $\lambda^*(A)\lambda^*(B)$. Now induct on the
number of factors.

Repeat a disjoint family of nonempty open sets as every row of the
[finite selection theorem](measure-traces-finite-selections.md).
If a member were never chosen it would be contained in the null
exceptional set. Thus the whole family is a countable union of
finite selections. $\blacksquare$
