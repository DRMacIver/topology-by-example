---
name: Uncountable discrete spaces are not ordinal spaces
kind: implication
hypotheses: [discrete, ~countable]
conclusion: ~ordinal-space
status: lean
lean: TopologyByExample.SmallPropertySets.not_ordinalTopologySpace_of_uncountable_discrete
---
## Statement

No un[countable](../properties/countable.md) [discrete](../properties/discrete.md) space is an [ordinal space](../properties/ordinal-space.md).

## Proof

Suppose $X$ carries the order topology of a well-order $<$. If every element had only finitely many predecessors, sending each $x \in X$ to the cardinality of $\{y : y < x\}$ would inject $X$ into $\mathbb{N}$, contradicting uncountability. Let $m$ be the least element of $X$ whose set of predecessors $\{y : y < m\}$ is infinite. Then $m$ has no immediate predecessor (otherwise $\{y : y < m\} = \{y : y < a\} \cup \{a\}$ would be finite for its immediate predecessor $a$), so every nonempty open interval $(a, m]$ meets $\{y : y < m\}$ and $\{m\}$ is not open, contradicting discreteness. $\blacksquare$
