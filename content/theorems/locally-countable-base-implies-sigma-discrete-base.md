---
name: 'Numbering the components of a base'
kind: implication
hypotheses: [locally-countable-base]
conclusion: sigma-discrete-base
status: lean
lean: TopologyByExample.HasLocallyCountableBase.sigmaDiscrete
---
## Statement

Every space with a [locally countable base](../properties/locally-countable-base.md)
has a [σ-discrete base](../properties/sigma-discrete-base.md).

## Proof

Retain the nonempty basic open sets meeting only countably many
members of the base. These still form a base. Indeed, each point has
a neighbourhood meeting only countably many members, and any nonempty
basic open set inside that neighbourhood is retained.

Join two retained sets by an edge when they intersect. Each vertex
has at most countably many neighbours, so each component is countable.
Starting from one vertex, countably many vertices suffice at every
finite distance. Within each component assign distinct natural numbers
to the vertices. For a given number the sets carrying it form a
discrete family. Around any point take a retained basic neighbourhood.
Every set meeting that neighbourhood belongs to its component, in
which the given number occurs at most once. $\blacksquare$
