---
name: Punctured continuum cube
construction: base
lean:
  type: TopologyByExample.PuncturedContinuumCube
  module: TopologyByExample.Spaces.PuncturedContinuumCube
forms:
  subject: the punctured continuum cube
---
## Definition

Let $I=[0,1]$. Remove the constant zero function from the
[continuum cube](../continuum-cube/index.md) $I^I$ and give the remaining
set $X$ the subspace topology.

## Description

The space $X$ is [separable](separable.md) and
[pseudocompact](pseudocompact.md). Every countable family of nonempty
open sets meets a single compact face of the cube contained in $X$.
Nevertheless, $X$ is [not countably metacompact](countably-metacompact.md).
It contains a closed copy of the [diagonal sequence line](../diagonal-sequence-line/index.md).
