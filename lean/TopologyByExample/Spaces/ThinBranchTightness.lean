/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchConvergence
public import TopologyByExample.Spaces.ThinBranchMeager
public import TopologyByExample.Spaces.RankedPUltra
public import TopologyByExample.Cardinals.Basic

/-!
# Tightness is the first uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals

variable {I : Type} [Uncountable I] {B : Set (ℕ → I)}

theorem tightness_eq : tightness (Space B) = ℵ₁ := by
  apply le_antisymm
  · apply (tightness_le_iff aleph0_lt_aleph_one.le).mpr
    intro D x hx
    obtain ⟨u, hu, h⟩ := convergence countable_support hx
    exact ⟨range u, range_subset_iff.mpr hu, mk_range_le.trans omega_card.le,
      mem_closure_of_tendsto h (Eventually.of_forall fun i ↦ mem_range_self i)⟩
  apply aleph_one_le_iff.mpr
  by_contra! ht
  have h : ∀ D : Set (Space B), IsClosed D := by
    intro D
    apply isClosed_of_closure_subset
    intro x hx
    obtain ⟨E, he, hc, hx⟩ := (tightness_le_iff le_rfl).mp ht D x hx
    rw [(PSpace.isClosed_of_countable (le_aleph0_iff_set_countable.mp hc)).closure_eq] at hx
    exact he hx
  let z : Space B := ⟨∅, span_zero⟩
  exact no_gdelta z (isClosed_compl_iff.mp (h {z}ᶜ)).isGδ

end TopologyByExample.ThinBranch
