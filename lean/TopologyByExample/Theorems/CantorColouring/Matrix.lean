/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Approach

/-!
# Uniform small covers below a singular successor

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Cardinal Order

variable {X : Type} {μ : Cardinal.{0}}

/-- Sets indexed by an initial segment can be covered in countably many
steps with a uniform cardinal bound at each step. -/
theorem matrix (h : ℵ₀ ≤ μ) (hc : μ.ord.cof = ℵ₀)
    {r : X → Idx (succ μ)} (hr : Function.Injective r) :
    ∃ E : Idx (succ μ) → ℕ → Set X,
      (∀ x i, r x ≤ i → ∃ n, x ∈ E i n) ∧
      (∀ n, ∃ κ < μ, ∀ i, #(E i n) ≤ κ) := by
  obtain ⟨s, hs, hcard⟩ := exists_cof_eq (Idx μ)
  obtain ⟨g⟩ : Nonempty (ℕ ≃ s) :=
    Cardinal.eq.mp (by rw [mk_nat, hcard, Ordinal.cof_toType, hc])
  let A (i) := r ⁻¹' Iic i
  have ha (i) : #(A i) ≤ #(Idx μ) := by
    rw [mk_idx, ← lt_succ_iff, ← mk_image_eq hr]
    refine (mk_le_mk_of_subset (image_preimage_subset r _)).trans_lt ?_
    exact (mk_Iic_lt i (by rw [mk_idx]; exact (Ordinal.type_toType _).symm)
      ((h.trans (le_succ _)).trans_eq (mk_idx _).symm)).trans_eq (mk_idx _)
  let f (i) : A i ↪ Idx μ := Classical.choice (ha i)
  let B (i) (n) := (f i) ⁻¹' Iic (g n).val
  refine ⟨fun i n ↦ Subtype.val '' B i n, fun x i hx ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨j, hj, hle⟩ := hs (f i ⟨x, hx⟩)
    refine ⟨g.symm ⟨j, hj⟩, ⟨x, hx⟩, ?_, rfl⟩
    simp only [B, g.apply_symm_apply]
    exact hle
  · refine ⟨#(Iic (g n).val), ?_, fun i ↦ mk_image_le.trans ?_⟩
    · exact (mk_Iic_lt _ (by rw [mk_idx]; exact (Ordinal.type_toType _).symm)
        (h.trans_eq (mk_idx _).symm)).trans_eq (mk_idx _)
    · rw [← mk_image_eq (f i).injective]
      exact mk_le_mk_of_subset (image_preimage_subset _ _)

theorem mk_columns (h : ℵ₀ ≤ μ) {I : Type} (E : I → ℕ → Set X)
    (hb : ∀ n, ∃ κ < μ, ∀ i, #(E i n) ≤ κ)
    (V : Set I) (hv : #V < μ) (n : ℕ) : #(⋃ j ∈ V, E j n) < μ := by
  obtain ⟨κ, hk, hi⟩ := hb n
  exact (mk_biUnion_le (fun j ↦ E j n) V).trans_lt
    (mul_lt_of_lt h hv ((ciSup_le' fun i : V ↦ hi i).trans_lt hk))

end TopologyByExample.CantorColouring
