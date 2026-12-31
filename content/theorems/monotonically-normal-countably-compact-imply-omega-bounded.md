---
name: 'Countably compact monotonically normal spaces are $\omega$-bounded'
kind: implication
hypotheses: [monotonically-normal, countably-compact]
conclusion: omega-bounded
status: lean
lean: TopologyByExample.AlphaMonotone.omegaBounded
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[monotonically normal](../properties/monotonically-normal.md)
space is [$\omega$-bounded](../properties/omega-bounded.md).

## Proof

The closure of any countable set is separable and countably compact.
Its inclusion into the original space makes it
[compact and first countable](monotone-normality-separable-countably-compact-injection.md).
$\blacksquare$
