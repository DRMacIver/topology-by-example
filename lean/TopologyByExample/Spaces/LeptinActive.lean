/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinFiniteRows

/-!
# A compact set of characters uses finitely many rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

variable {I J : Type}

theorem row_family {L : Set J} (x : L → Power I J)
    (h : ∀ j : L, ∀ k, k ≠ j.val → x j k = 1) :
    Tendsto x cofinite (𝓝 1) := by
  apply tendsto_pi_nhds.mpr
  intro j
  have hf : {k : L | k.val = j}.Finite :=
    (finite_singleton j).preimage Subtype.val_injective.injOn
  apply tendsto_const_nhds.congr'
  filter_upwards [hf.compl_mem_cofinite] with k hk
  exact (h k j (Ne.symm hk)).symm

/-- Every compact family of characters is confined to a finite set of rows. -/
theorem active_compact {K : Set (Dual I J)} (hk : IsCompact K) :
    (⋃ χ ∈ K, active χ).Finite := by
  let L := ⋃ χ ∈ K, active χ
  have h (j : L) : ∃ (χ : Dual I J) (x : Power I J),
      χ ∈ K ∧ (∀ k, k ≠ j.val → x k = 1) ∧ χ x ≠ 1 := by
    obtain ⟨χ, hc, x, hx, hn⟩ := mem_iUnion₂.mp j.property
    exact ⟨χ, x, hc, hx, hn⟩
  choose φ x hφ hx hn using h
  let D := insert 1 (range x)
  have hd : IsCompact D := (row_family x hx).isCompact_insert_range_of_cofinite
  let V (χ : Dual I J) := {ψ : Dual I J | ∀ y ∈ D, ψ y = χ y}
  obtain ⟨F, _, hs⟩ := hk.elim_nhds_subcover V (fun χ _ ↦ agreement power_square hd χ)
  refine (F.finite_toSet.biUnion (fun χ _ ↦ active_finite χ)).subset fun j hj ↦ ?_
  let a : L := ⟨j, hj⟩
  obtain ⟨χ, hc, he⟩ := mem_iUnion₂.mp (hs (hφ a))
  have hv := he (x a) (Or.inr (mem_range_self a))
  exact mem_iUnion₂.mpr ⟨χ, hc, x a, hx a, fun h' ↦ hn a (hv.trans h')⟩

end TopologyByExample.Leptin
