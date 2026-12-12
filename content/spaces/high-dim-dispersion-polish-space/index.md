---
name: High-dimensional dispersion Polish space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint.exists_point.choose⟩"}
lean:
  type: TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space
  module: TopologyByExample.Spaces.HighDimDispersionPolishSpace
forms:
  subject: the high-dimensional dispersion Polish space
---
## Definition

The metric quotient obtained from $Y \times Z$, where $Y$ is a totally disconnected Polish space carrying a proper compact set $T \subsetneq Y$ meeting every nonempty clopen subset and $Z$ is the [Rubin–Schori–Walsh–Pol space](../rsw-space/index.md), by collapsing the closed subset $T \times Z$ to a single point $a$.

## Description

Every nonempty clopen subset of the collapsed space contains $a$, so the space is connected, while deleting $a$ leaves a subspace of the totally disconnected product $Y \times Z$; thus $a$ is a dispersion point. For any $b \in Y \setminus T$, the fiber $\{b\} \times Z$ embeds as a closed copy of $Z$, so the covering dimension exceeds $1$.
