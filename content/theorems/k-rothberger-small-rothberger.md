---
name: $k$-Rothberger spaces smaller than the continuum are Rothberger
kind: implication
hypotheses: [cardinality-less-than-c, k-rothberger]
conclusion: rothberger
status: lean
lean: TopologyByExample.CoverGames.rothberger_of_small_kRothberger
---
## Statement

Every [$k$-Rothberger](../properties/k-rothberger.md) space of
[cardinality less than the continuum](../properties/cardinality-less-than-c.md)
is [Rothberger](../properties/rothberger.md).

## Proof

For any sequence of nonempty open covers, one can make
[single choices covering any prescribed compact set](compact-small-rothberger-selections.md).
The [$k$-Rothberger selection argument](k-rothberger-compact-selections.md)
then gives choices covering the whole space. $\blacksquare$
