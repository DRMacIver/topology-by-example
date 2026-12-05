---
name: Collapsed Bernstein set
construction: base
conditions:
- {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CollapsedBernstein.Space
  module: TopologyByExample.Spaces.CollapsedBernstein
forms:
  subject: the collapsed Bernstein set
---
## Definition

Choose an infinite closed discrete subset $D$ of [Bernstein’s connected set](../bernstein-connected-set/index.md) and identify all of $D$ to a single point, giving the resulting space the quotient topology. Such a set exists because the Bernstein set is Lindelöf and [fails to be σ-compact](../bernstein-connected-set/sigma-compact.md), hence is noncompact. In a Lindelöf space countable compactness would imply compactness, so the Bernstein set fails countable compactness and has an infinite closed discrete subset.

## Description

The quotient is [perfectly normal](perfectly-normal.md), [connected](connected.md) and [locally connected](locally-connected.md). Every [path is constant](totally-path-disconnected.md), and the quotient is [nonmetrizable](metrizable.md).
