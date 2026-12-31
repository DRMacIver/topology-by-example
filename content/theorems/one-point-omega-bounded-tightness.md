---
name: 'Countable tightness at infinity forces compactness of an $\omega$-bounded space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.omega-bounded, ~result.countable-tightness, arg1.compact]
status: lean
lean: TopologyByExample.not_countablyTightSpace_onePoint_of_omegaBounded
lean_proof: "fun h t' ↦ by_contra fun hn ↦ TopologyByExample.not_countablyTightSpace_onePoint_of_omegaBounded h hn t'"
---
## Statement

An [$\omega$-bounded](../properties/omega-bounded.md) space whose
[one-point compactification](../operators/one-point-compactification.md)
has [countable tightness](../properties/countable-tightness.md)
is [compact](../properties/compact.md).

## Proof

If $X$ were noncompact then $\infty$ would lie in the closure of
$X$. Countable tightness would put $\infty$ in the closure of a
countable subset $C$ of $X$. The closure of $C$ in $X$ is compact
by $\omega$-boundedness, so its complement is a neighbourhood of
$\infty$ disjoint from $C$. $\blacksquare$
