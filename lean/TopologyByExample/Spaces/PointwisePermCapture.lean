/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermCardBounds

/-!
# Closing a small set under finite choices

If each finite set of coordinates adds at most κ many new ones,
repeat the operation countably many times. The union stays small
and is closed under this operation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal

variable {I : Type} {κ : Cardinal.{0}}

/-- At an infinite bound, countably many successive choices suffice. -/
theorem capture (hk : ℵ₀ ≤ κ) {A : Set I} (ha : #A ≤ κ)
    (f : Finset I → Set I) (hf : ∀ F, #(f F) ≤ κ) :
    ∃ B : Set I, A ⊆ B ∧ #B ≤ κ ∧ ∀ F : Finset I, (F : Set I) ⊆ B → f F ⊆ B := by
  let enlarge (S : Set I) := S ∪ ⋃ F ∈ {F : Finset I | (F : Set I) ⊆ S}, f F
  let V : ℕ → Set I := Nat.rec A fun _ S ↦ enlarge S
  have hmono : Monotone V := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hv (n : ℕ) : #(↥(V n)) ≤ κ := by
    induction n with
    | zero => exact ha
    | succ n ih =>
      exact (mk_union_le _ _).trans (add_le_of_le hk ih
        (small_union hk (finite_subsets hk ih) f (fun F _ ↦ hf F)))
  refine ⟨⋃ n, V n, subset_iUnion V 0, (mk_iUnion_le V).trans
    (mul_le_of_le hk (mk_nat.le.trans hk) (ciSup_le' hv)), ?_⟩
  intro F hF
  have he : ∀ᶠ n in atTop, ∀ x ∈ F, x ∈ V n := by
    apply (eventually_all_finset F).mpr
    intro x hx
    obtain ⟨m, hm⟩ := mem_iUnion.mp (hF hx)
    exact (eventually_ge_atTop m).mono fun _ h ↦ hmono h hm
  obtain ⟨n, hn⟩ := he.exists
  intro x hx
  have hsub : (F : Set I) ⊆ V n := fun y hy ↦ hn y hy
  exact mem_iUnion.mpr ⟨n + 1, Or.inr (mem_iUnion₂.mpr ⟨F, hsub, hx⟩)⟩

end TopologyByExample.PointwisePerm
