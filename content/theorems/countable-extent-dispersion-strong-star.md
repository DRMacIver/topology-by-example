---
name: 'Strong star-Lindelöfness from countable extent and a countable dispersion set'
kind: implication
hypotheses: [has-countable-dispersion-set, countable-extent]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.OnePointTests.strong_star_dispersion
---
## Statement

Every space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [countable extent](../properties/countable-extent.md) is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Let $D$ be a countable dispersion set. If $\overline{\{x\}}$ misses $D$,
it is a connected subset of the totally disconnected space $X\setminus D$.
Thus $\{x\}$ is closed. Every singleton closure therefore contains a
closed point or meets $D$, as needed for the
[closed point test for countable stars](countable-extent-closed-points-strong-star.md).
$\blacksquare$
