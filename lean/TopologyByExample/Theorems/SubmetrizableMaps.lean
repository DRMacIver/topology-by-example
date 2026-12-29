/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Operators.CountablePower
import Mathlib.Tactic.TypeStar

/-!
# Continuous injections and countable products of submetrizable spaces

Submetrizability pulls back along continuous injections. In a countable product
one can choose a coarser metrizable topology on each factor independently.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Topology TopologicalSpace Function

namespace TopologyByExample.SubmetrizableSpace

/-- Pull a coarser metrizable topology back along a continuous injection. -/
theorem of_injection {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [h : SubmetrizableSpace Y] {f : X → Y} (hf : Continuous f) (hi : Injective f) :
    SubmetrizableSpace X := by
  have hle := continuous_iff_le_induced.mp hf
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  refine ⟨⟨induced f t, hle.trans (induced_mono ht), ?_⟩⟩
  let : TopologicalSpace Y := t
  let : TopologicalSpace X := induced f t
  exact (IsEmbedding.induced hi).metrizableSpace

/-- A countable product of submetrizable spaces is submetrizable. -/
theorem pi {ι : Type*} [Countable ι] {X : ι → Type*} [v : ∀ i, TopologicalSpace (X i)]
    (h : ∀ i, SubmetrizableSpace (X i)) : SubmetrizableSpace (∀ i, X i) := by
  choose t ht hm using fun i ↦ (h i).exists_metrizable_le
  let := v
  refine ⟨⟨@Pi.topologicalSpace ι X t, iInf_mono fun i ↦ induced_mono (ht i), ?_⟩⟩
  let : ∀ i, TopologicalSpace (X i) := t
  infer_instance

end TopologyByExample.SubmetrizableSpace
