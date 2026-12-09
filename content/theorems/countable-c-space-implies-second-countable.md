---
name: 'Countable $C$-spaces are second countable'
kind: implication
hypotheses: [countable, c-space]
conclusion: second-countable
status: lean
lean: TopologyByExample.secondCountableTopology_of_countable_of_cSpace
---
## Statement

Every [countable](../properties/countable.md) [$C$-space](../properties/c-space.md) is [second countable](../properties/second-countable.md).

## Proof

Let $X$ be a countable $C$-space. The collection $\mathcal{B} = \{\operatorname{int}(\uparrow y) : y \in X\}$ is countable and consists of open sets. For any open set $U$ and any $x \in U$, the $C$-space property gives $y \in U$ with $x \in \operatorname{int}(\uparrow y) \subseteq \uparrow y \subseteq U$, so $\mathcal{B}$ is a countable base. $\blacksquare$
