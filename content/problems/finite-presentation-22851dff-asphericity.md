---
name: Asphericity of the 93-point presentation space
origin: here
literature_search: Searches for the two relators in published work on short balanced presentations found no identification of this presentation or answer to the asphericity question for this space.
status: open
properties: [aspherical]
cells:
  - {space: finite-presentation-22851dff, property: aspherical}
notes: [notes/finite-spaces-study/pending-pool-resolution.md]
lean:
  - declaration: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpace_aspherical_of_simplyConnected
    statement: If the space is simply connected, it is aspherical.
---
## Statement

Determine whether the [93-point presentation space](../spaces/finite-presentation-22851dff/index.md) is aspherical.

## What is known

The space is acyclic. If it is [simply connected](finite-presentation-22851dff-simple-connectedness.md),
the Hurewicz theorem implies that all its higher homotopy groups vanish.
