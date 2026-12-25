---
name: Separable door spaces have a countable dispersion set
kind: implication
hypotheses: [door, separable]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.hasCountableDispersionSet_of_door_of_separable
---
## Statement

Every [separable](../properties/separable.md) [door space](../properties/door.md) [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Let $D \subseteq X$ be countable and dense. Any nonempty subset $S \subseteq X \setminus D$ misses $D$, so it cannot be open; by the door property, every subset of $X \setminus D$ is closed in $X$. In particular, for any subset $A \subseteq X \setminus D$ containing two distinct points $a$ and $b$, the sets $\{a\}$ and $A \setminus \{a\}$ are closed, disjoint, and cover $A$, so $A$ is disconnected. Thus $X \setminus D$ is totally disconnected. $\blacksquare$
