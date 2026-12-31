---
name: 'First countability in $G_\delta$ spaces under well-filtered local compactness'
kind: implication
hypotheses: [locally-compact, well-filtered, gdelta-space]
conclusion: first-countable
status: lean
lean: TopologyByExample.FilteredCharacter.first_of_closed
lean_proof: >-
  @TopologyByExample.FilteredCharacter.first_of_closed X t h1 h2 h3
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[well-filtered](../properties/well-filtered.md) [$G_\delta$ space](../properties/gdelta-space.md) is
[first countable](../properties/first-countable.md).

## Proof

Fix $x\in X$. Its closure $\overline{\{x\}}$ is a countable intersection
of open sets, so contains the intersection of the open neighbourhoods
of $x$. Conversely, if $y\in\overline{\{x\}}$, every open neighbourhood
of $y$ contains $x$. Since $\overline{\{y\}}$ too is an intersection
of open sets, $x\in\overline{\{y\}}$. Thus every open neighbourhood
of $x$ contains $y$. The intersection in question is exactly
$\overline{\{x\}}$.
Apply the [criterion using singleton saturations](well-filtered-locally-compact-first-countable-criterion.md).
$\blacksquare$
