---
name: 'First countability from $G_\delta$ points under well-filtered local compactness'
kind: implication
hypotheses: [locally-compact, well-filtered, gdelta-points]
conclusion: first-countable
status: lean
lean: TopologyByExample.FilteredCharacter.first_of_points
lean_proof: >-
  @TopologyByExample.FilteredCharacter.first_of_points X t h1 h2 h3
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[well-filtered](../properties/well-filtered.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) is
[first countable](../properties/first-countable.md).

## Proof

Each singleton is an intersection of open neighbourhoods of its point,
so it equals the intersection of all such neighbourhoods.
Apply the [criterion using singleton saturations](well-filtered-locally-compact-first-countable-criterion.md).
$\blacksquare$
