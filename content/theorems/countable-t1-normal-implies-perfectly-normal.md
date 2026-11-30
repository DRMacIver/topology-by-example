---
name: Countable normal T₁ spaces are perfectly normal
kind: implication
hypotheses: [countable, t1, normal]
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_countable
cross_ids:
  pi-base: [T000287, T000261, T000257]
---
## Statement

Every [countable](../properties/countable.md) [normal](../properties/normal.md)
[T₁](../properties/t1.md) space is
[perfectly normal](../properties/perfectly-normal.md).

## Proof

The space is normal by hypothesis. Let $F$ be closed. Each $X \setminus \{y\}$ is open, and
$F = \bigcap_{y \notin F} (X \setminus \{y\})$ is an intersection of countably
many of them (if $F = X$, the empty intersection is $X$). So $F$ is a $G_\delta$ set.
$\blacksquare$
