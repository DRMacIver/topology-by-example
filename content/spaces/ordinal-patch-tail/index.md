---
name: 'Compact ordinal patches with countably infinite discrete complement'
family: ordinal-patches
hypothesis: [large-carrier, catches, proper]
hypothesis_phrase: 'there is a closed carrier with countably infinite complement'
order: 2
witness:
  P: TopologyByExample.OrdinalPatches.tail
witness_proofs:
  large-carrier: 'TopologyByExample.OrdinalPatches.tail_large'
  catches: 'TopologyByExample.OrdinalPatches.tail_catches'
  proper: 'TopologyByExample.OrdinalPatches.tail_refined'
example: 'a countably infinite discrete initial segment followed by the ordinary ordinal tail'
example_name: 'the space with discrete initial segment'
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalPatchCriteria
forms:
  subject: a compact ordinal patch space with countably infinite discrete complement
---
## Definition

Use [compact ordinal patches](../../families/ordinal-patches/index.md)
from a closed carrier with countably infinite complement.
For example, take $(\tau,\omega_1)$ for a countably infinite
ordinal $\tau$. This tail is closed by
[openness of the initial segment](../omega-one/results/closed-initial-segments-open.md).

## Description

The [complement test](../../families/ordinal-patches/results/large-carrier.md)
gives [countable extent](../../families/ordinal-patches/values/countable-extent.md)
and a proper refinement, hence
[failure of pseudocompactness](../../families/ordinal-patches/values/not-pseudocompact.md).
The uncountable carrier
[precludes a $G_\delta$-diagonal](../../families/ordinal-patches/values/not-gdelta-diagonal.md).
