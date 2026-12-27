/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.SizeBounds

/-!
# Covering the base words at a singular cardinal

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Cardinal Order Record Expr CantorColouring

variable {μ : Cardinal.{0}}

theorem countable_cover {X : Type} (h : ℵ₀ ≤ μ) (hc : μ.ord.cof = ℵ₀)
    (hx : #X ≤ μ) :
    ∃ U : ℕ → Set X, (∀ n, #(U n) < μ) ∧ ∀ x, ∃ n, x ∈ U n := by
  obtain ⟨s, hs, he⟩ := exists_cof_eq (Idx μ)
  obtain ⟨g⟩ : Nonempty (ℕ ≃ s) :=
    Cardinal.eq.mp (by rw [mk_nat, he, Ordinal.cof_toType, hc])
  obtain ⟨f⟩ : Nonempty (X ↪ Idx μ) := hx.trans_eq (mk_idx _).symm
  refine ⟨fun n ↦ f ⁻¹' Iic (g n).val, fun n ↦ ?_, fun x ↦ ?_⟩
  · rw [← mk_image_eq f.injective]
    exact (mk_le_mk_of_subset (image_preimage_subset _ _)).trans_lt
      ((mk_Iic_lt _ (by rw [mk_idx]; exact (Ordinal.type_toType _).symm)
        (h.trans_eq (mk_idx _).symm)).trans_eq (mk_idx _))
  obtain ⟨y, hy, hl⟩ := hs (f x)
  exact ⟨g.symm ⟨y, hy⟩, by simp [hl]⟩

theorem exists_inputs (h : 𝔠 ≤ μ) (hc : μ.ord.cof = ℵ₀) (m : Idx (succ μ)) :
    ∃ V, Inputs m V μ := by
  let B := Iic (mark m)
  let A := {v | Inside B v}
  have hl := aleph0_le_continuum.trans h
  have ha : #A ≤ μ := by
    have he := word_bound hl (base_size h m) (fun v : A ↦ v.val) (fun v ↦ v.property)
    rwa [show range (fun v : A ↦ v.val) = A from Subtype.range_coe] at he
  obtain ⟨U, hu, he⟩ := countable_cover hl hc ha
  refine ⟨fun n ↦ Subtype.val '' U n, fun n ↦ mk_image_le.trans_lt (hu n), ?_, ?_⟩
  · rintro n _ ⟨v, _, rfl⟩
    exact v.property
  · intro v hv
    obtain ⟨n, hn⟩ := he ⟨v, hv⟩
    exact ⟨n, mem_image_of_mem _ hn⟩

end TopologyByExample.Approachability
