/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.NormImage
public import TopologyByExample.Theorems.ConnectedCuts.BaireKernels

/-!
# The norm cover excludes continuous images of separable Baire groups

All the restricted norms have uncountable image on the subspace
indicators. No continuous homomorphism carrying a separable Baire group
into the union of their kernels can cover all those indicators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open TopologicalSpace

variable {P : Type*} [AddGroup P] [TopologicalSpace P]
  [IsTopologicalAddGroup P] [SeparableSpace P] [BaireSpace P]

theorem not_range_covered (f : P →+ Bits) (hc : Continuous f)
    (hf : (subgroup : Set Bits) ⊆ range f) : ¬ range f ⊆ covered := by
  intro h
  obtain ⟨W, hw⟩ := countable_image_of_kernel_cover
    (fun W : Window ↦ W.record.comp f)
    (fun W ↦ W.continuous_record.comp hc)
    (fun x ↦ h (mem_range_self x))
  apply W.record_uncountable
  refine hw.mono ?_
  rintro _ ⟨g, hg, rfl⟩
  obtain ⟨x, rfl⟩ := hf hg
  exact mem_range_self (f := W.record.comp f) x

theorem not_range_hull (f : P →+ Bits) (hc : Continuous f)
    (hf : (subgroup : Set Bits) ⊆ range f) : ¬ range f ⊆ hull :=
  fun h ↦ not_range_covered f hc hf (h.trans hull_covered)

end TopologyByExample.ConnectedCuts.Boolean
