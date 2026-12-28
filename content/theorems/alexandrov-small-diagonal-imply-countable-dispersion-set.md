---
name: Countable dispersion in Alexandrov spaces with a small diagonal
kind: implication
hypotheses: [alexandrov, small-diagonal]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.SmallDiagonal.countableDispersion
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) space with
[a small diagonal](../properties/small-diagonal.md) has
[a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

A [countable open set](small-diagonal-alexandrov.md) contains all
the nonisolated points. Its complement is discrete, hence totally
disconnected. $\blacksquare$
