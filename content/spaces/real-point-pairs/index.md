---
name: A pair below each isolated real number
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterPairs.Space TopologyByExample.UltrafilterPairs.reals
  module: TopologyByExample.Spaces.UltrafilterPairExamples
forms:
  subject: the space with a pair below each isolated real number
---
## Definition

For each $r\in\mathbb R$ take an isolated point $d_r$ and a pair
$P_r$ of indistinguishable points. Give either point of the pair
the least neighbourhood $T_r=P_r\cup\{d_r\}$. All the triples $T_r$
are disjoint. They and the isolated singletons form a basis.

## Description

The space is [locally finite](locally-finite.md) and
[extremally disconnected](extremally-disconnected.md). It has a
[dense set of isolated points](dense-isolated-points.md), yet
[no point is closed](has-closed-point.md). The labels give a
continuous map onto the [real line](projectively-rothberger.md).

For a related construction with only countably many isolated
points, see [ultrafilter pairs over the rationals](../rational-ultrafilter-pairs/index.md).
