---
name: 'A locally countable base in $R_1$ spaces with open components and countable dispersion'
kind: implication
hypotheses: [weakly-locally-compact, has-countable-dispersion-set, r1, open-components]
conclusion: locally-countable-base
status: lean
lean: TopologyByExample.LocalHomotopy.base_of_components
lean_proof: >-
  @TopologyByExample.LocalHomotopy.base_of_components X t h4 (@TopologyByExample.DispersionNetwork.secondComponent X t h1 h2 h3)
---
## Statement

An [$R_1$](../properties/r1.md) space with
[compact neighbourhoods](../properties/weakly-locally-compact.md),
[open components](../properties/open-components.md) and a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has a [locally countable base](../properties/locally-countable-base.md).

## Proof

Each component has a
[countable base](compact-neighbourhoods-dispersion-components.md).
[Combine these bases](open-components-locally-countable-base.md) over
the open components. $\blacksquare$
