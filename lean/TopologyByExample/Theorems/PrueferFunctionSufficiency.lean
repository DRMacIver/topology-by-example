/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferFunctionTests
import TopologyByExample.Cardinals.StandardOrdinals

/-!
# Refining a base using injectivity tests

Assign a different finite injectivity test index to each basic open
set. Density of each test gives the desired refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal Cardinals PointwiseFunctionSpace

variable (X : Type) [TopologicalSpace X] [Infinite X]

theorem weight_upper : weight (Cp X) ≤ #X :=
  (Standard.weight_le_of_embedding isEmbedding_toFun).trans
    (Standard.weight_power_le le_rfl
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_mk _)))

theorem piBase_of_tests [CompletelyRegularSpace X] [T1Space X]
    (h : FiniteTests X) : PointCountablePiBase (Cp X) := by
  obtain ⟨F, hf, -, hc⟩ := h
  obtain ⟨B, hb, he⟩ := (weight_le_iff (aleph0_le_mk X)).mp (weight_upper X)
  obtain ⟨e⟩ := he
  let V (b : B) := b.val ∩ {f : Cp X | InjOn f.toFun (F (e b))}
  refine ⟨V '' {b | (V b).Nonempty}, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨b, h, rfl⟩
    exact ⟨(hb.isOpen b.property).inter (injectivity_tests (hf _)).1, h⟩
  · rintro U ho ⟨f, hU⟩
    obtain ⟨W, hw, hfW, hs⟩ := hb.exists_subset_of_mem_open hU ho
    let b : B := ⟨W, hw⟩
    obtain ⟨g, hg, hg'⟩ :=
      (injectivity_tests (hf (e b))).2.exists_mem_open (hb.isOpen hw) ⟨f, hfW⟩
    exact ⟨_, ⟨b, ⟨g, hg', hg⟩, rfl⟩, inter_subset_left.trans hs⟩
  intro f
  refine (((hc f).preimage e.injective).image V).mono ?_
  rintro _ ⟨⟨b, -, rfl⟩, hf⟩
  exact ⟨b, hf.2, rfl⟩

end TopologyByExample.PrueferFunction
