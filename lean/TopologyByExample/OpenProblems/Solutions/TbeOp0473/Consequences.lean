/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0473.Square

/-!
# Tightness and k-spaces

We record the implications used for the product questions, including the comparison
of the least infinite cardinal definition of o-tightness with its countable case.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

open ArhangelskiiTkachenkoGroups1 Filter Cardinal

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable range witnesses tightness. -/
theorem tight_of_frechet (h : FrechetUrysohnSpace X) : CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := h.closure_subset_seqClosure A hx
  exact ⟨range s, range_subset_iff.mpr hs, countable_range _, mem_closure_of_tendsto ht
    (Eventually.of_forall fun n ↦ mem_range_self n)⟩

/-- A convergent sequence with its limit is a compact test for closedness. -/
theorem kSpace_of_frechet (h : FrechetUrysohnSpace X) : IsKSpace X := by
  intro A hA
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨s, hs, ht⟩ := h.closure_subset_seqClosure A hx
  let K := insert x (range s)
  let u : ℕ → K := fun n ↦ ⟨s n, mem_insert_of_mem _ (mem_range_self n)⟩
  let y : K := ⟨x, mem_insert _ _⟩
  have hy : Tendsto u atTop (𝓝 y) := tendsto_subtype_rng.mpr ht
  exact (hA K ht.isCompact_insert_range).mem_of_tendsto hy (Eventually.of_forall hs)

/-- Select one member of the family through each point of a countable witness. -/
theorem o_tight_of_tight (h : CountablyTightSpace X) : IsCountablyOTight X := by
  intro U x _ hx
  obtain ⟨C, hC, hcount, hcl⟩ := h.out _ _ hx
  choose f hf hm using fun y : C ↦ mem_sUnion.mp (hC y.property)
  have := hcount.to_subtype
  refine ⟨range f, range_subset_iff.mpr hf, countable_range f, closure_mono ?_ hcl⟩
  exact fun y hy ↦ mem_sUnion.mpr ⟨_, mem_range_self (⟨y, hy⟩ : C), hm ⟨y, hy⟩⟩

/-- Transfer countable o-tightness from a product indexed by two elements to a square. -/
theorem o_tight_image (e : X ≃ₜ Y) (h : IsCountablyOTight X) : IsCountablyOTight Y := by
  intro U y hu hy
  have hpre : (⋃₀ ((fun A ↦ e ⁻¹' A) '' U)) = e ⁻¹' (⋃₀ U) := by
    ext x
    simp
  have hcl : e.symm y ∈ closure (⋃₀ ((fun A ↦ e ⁻¹' A) '' U)) := by
    rw [hpre, ← e.preimage_closure]
    simpa using hy
  obtain ⟨V, hV, hcnt, hx⟩ :=
    h _ _ (by rintro _ ⟨A, hA, rfl⟩; exact (hu A hA).preimage e.continuous) hcl
  refine ⟨(fun A ↦ e '' A) '' V, ?_, hcnt.image _, ?_⟩
  · rintro _ ⟨B, hB, rfl⟩
    obtain ⟨A, hA, rfl⟩ := hV hB
    simpa only [image_preimage_eq A e.surjective] using hA
  · have hm := mem_image_of_mem e hx
    rw [e.image_closure, e.apply_symm_apply] at hm
    refine closure_mono ?_ hm
    rintro _ ⟨x, h, rfl⟩
    obtain ⟨A, hA, hx⟩ := mem_sUnion.mp h
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hA, mem_image_of_mem e hx⟩

/-- Countable o-tightness in the least-infinite-cardinal convention. -/
theorem ot_eq_aleph0_iff : topOTightness X = ℵ₀ ↔ IsCountablyOTight X := by
  let S : Set Cardinal := {κ | ℵ₀ ≤ κ ∧
    ∀ (U : Set (Set X)) (x : X), (∀ A ∈ U, IsOpen A) → x ∈ closure (⋃₀ U) →
      ∃ V ⊆ U, #V ≤ κ ∧ x ∈ closure (⋃₀ V)}
  have hS : S.Nonempty := by
    refine ⟨max ℵ₀ #(Set X), le_max_left _ _, fun U x _ hx ↦
      ⟨U, Subset.rfl, ?_, hx⟩⟩
    exact (Cardinal.mk_set_le U).trans (le_max_right _ _)
  have hmin := csInf_mem hS
  change sInf S = ℵ₀ ↔ _
  constructor
  · intro he U x hu hx
    obtain ⟨V, hV, hm, hcl⟩ := hmin.2 U x hu hx
    rw [he] at hm
    exact ⟨V, hV, countable_coe_iff.mp (mk_le_aleph0_iff.mp hm), hcl⟩
  · intro h
    refine le_antisymm (csInf_le' ?_) hmin.1
    refine ⟨le_rfl, fun U x hu hx ↦ ?_⟩
    obtain ⟨V, hV, hm, hcl⟩ := h U x hu hx
    exact ⟨V, hV, mk_le_aleph0_iff.mpr hm.to_subtype, hcl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0473
