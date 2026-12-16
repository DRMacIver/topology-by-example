---
name: Club fan
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.ClubFan.apex 0⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "⟨⟨TopologyByExample.ClubFan.apex 0, TopologyByExample.ClubFan.apex 1, fun h ↦ absurd (TopologyByExample.ClubFan.apex_injective h) (by decide)⟩⟩"}
lean:
  type: TopologyByExample.ClubFan ℕ
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
forms:
  subject: the club fan
---
## Definition

Let $X = \omega_1 \sqcup \{a_0, a_1, a_2, \dots\}$: the countable ordinals together with countably many further points, the *apexes*. Every countable ordinal is isolated. A set $U$ is a neighbourhood of an apex $a_n$ when it contains $a_n$ and all the ordinals of some closed unbounded subset of $\omega_1$.

## Description

Since the intersection of countably many closed unbounded sets is closed and unbounded, the club fan is a [T₁](t1.md) [P-space](p-space.md). Its apexes are not isolated, so it is [not discrete](discrete.md). It is [not radial](radial.md) and [not locally connected](locally-connected.md), and it is [not countably metacompact](countably-metacompact.md), because open neighbourhoods of the countably many apexes always have an ordinal in common. It has [$\aleph_1$ points](cardinality-aleph-one.md).
