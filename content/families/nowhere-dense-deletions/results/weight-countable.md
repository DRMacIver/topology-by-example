---
name: 'Weight and character for countable deletions'
order: 23
status: lean
lean: TopologyByExample.ThinDeletion.weight_character_countable
when: [polish, uncountable, countable-bound]
---
## Statement

If $X$ is uncountable Polish then $X_{\aleph_0}$ has
weight and character $\mathfrak c$.

## Proof

All allowed deletions together number at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ by
[cardinality](../values/cardinality-c.md).
They give the [upper bound on weight](weight.md).
The [character lower bound](character.md) is $\mathfrak c$,
and character is at most weight. $\blacksquare$
