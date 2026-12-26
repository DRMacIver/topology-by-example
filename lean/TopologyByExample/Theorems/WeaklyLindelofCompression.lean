/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.WeaklyLindelof
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Separable metrizable compressions of weakly Lindelöf spaces

Every coarser metric topology on a weakly Lindelöf space is weakly
Lindelöf and therefore separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologicalSpace

namespace TopologyByExample.SeparableCompression

/-- A weakly Lindelöf submetrizable space has a separable metrizable compression. -/
public theorem of_weaklyLindelof {X : Type*} [τ : TopologicalSpace X]
    [hm : SubmetrizableSpace X] [hw : WeaklyLindelofSpace X] : SeparableCompression X := by
  obtain ⟨t, ht, hm'⟩ := hm.exists_metrizable_le
  have hc := @continuous_id_of_le X τ t ht
  let := τ
  refine ⟨t, ht, hm', ?_⟩
  have := @WeaklyLindelofSpace.image X X τ t hw id hc Function.surjective_id
  let : TopologicalSpace X := t
  let := metrizableSpaceMetric X
  have : LindelofSpace X := WeaklyLindelofSpace.lindelof
  infer_instance

end TopologyByExample.SeparableCompression
