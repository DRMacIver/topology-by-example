/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Height
public import TopologyByExample.Theorems.AlphaCompanion.Seed

/-!
# A single compactum of size two to the continuum

There are exactly two to the continuum many almost disjoint families
on the integers. Use the compactified sum of all their compactified
Ψ-spaces. The cardinality remains the same and the fourth derivative
is empty.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha

namespace CompactSum

/-- A common size bound for the family and the summands. -/
theorem size_le {I : Type} {K : I → Type} {κ : Cardinal} (hi : ℵ₀ ≤ κ) (h : #I ≤ κ)
    (hs : ∀ i, #(K i) ≤ κ) : #(SumSpace K) ≤ κ := by
  change #(Option (Σ i, K i)) ≤ _
  rw [mk_option, mk_sigma]
  apply (add_le_add (Cardinal.sum_le_sum _ (fun _ ↦ κ) hs) le_rfl).trans
  rw [Cardinal.sum_const']
  exact (add_le_add ((mul_le_mul' h le_rfl).trans_eq (mul_eq_self hi)) le_rfl).trans_eq
    (add_one_eq hi)

/-- Choose a point of each summand. -/
theorem index_le {I : Type} {K : I → Type} [∀ i, Nonempty (K i)] :
    #I ≤ #(SumSpace K) := by
  let f (i) := incl (K := K) i (Classical.arbitrary (K i))
  exact mk_le_of_injective (f := f) fun _ _ he ↦ congrArg Sigma.fst (coe_injective he)

end CompactSum

namespace Replacement

open CompactSum

/-- All possible component indices. -/
theorem family_size : #Family = 2 ^ 𝔠 := by
  refine le_antisymm ((mk_subtype_le _).trans_eq ?_) ?_
  · rw [mk_set, mk_set_nat]
  obtain ⟨B, hb, hs, _⟩ := Companion.seed infinite_univ
  have ha (S : Set B) : IsAlmostDisjointFamily (Subtype.val '' S) := by
    have hm (a) (h : a ∈ Subtype.val '' S) : a ∈ B := by
      obtain ⟨u, _, rfl⟩ := h
      exact u.property
    exact ⟨fun a h ↦ hb.infinite_members _ (hm a h),
      fun a h b h' ↦ hb.finite_inter (hm a h) (hm b h')⟩
  let f (S : Set B) : Family := ⟨_, ha S⟩
  have hi : Injective f := fun _ _ he ↦ (image_injective.mpr Subtype.val_injective)
    (congrArg Subtype.val he)
  rw [← hs, ← mk_set]
  exact mk_le_of_injective hi

/-- A single component has size at most continuum. -/
theorem piece_size (a : Family) : #(Piece a) ≤ 𝔠 := by
  let f : ℕ ⊕ ↥a.val → PsiSpace a.val := Sum.elim PsiSpace.nat PsiSpace.point
  have hf : Surjective f := by
    rintro (n | b)
    · exact ⟨.inl n, rfl⟩
    exact ⟨.inr b, rfl⟩
  have h : #(PsiSpace a.val) ≤ 𝔠 := by
    apply (mk_le_of_surjective hf).trans
    rw [mk_sum, mk_eq_aleph0, lift_id, lift_id]
    exact (add_le_add aleph0_le_continuum ((mk_set_le _).trans_eq mk_set_nat)).trans_eq
      continuum_add_self
  change #(Option (PsiSpace a.val)) ≤ _
  rw [mk_option]
  exact (add_le_add h le_rfl).trans_eq (add_one_eq aleph0_le_continuum)

/-- The common ambient space, independent of the factors being tested. -/
abbrev Carrier := SumSpace Piece

/-- The compactum has the same size as its set of summands. -/
theorem carrier_size : #Carrier = 2 ^ 𝔠 := by
  have h := (Cardinal.cantor 𝔠).le
  exact le_antisymm (size_le (aleph0_le_continuum.trans h) family_size.le
    (fun a ↦ (piece_size a).trans h)) (family_size.ge.trans (index_le (K := Piece)))

/-- The ambient space is Hausdorff. -/
theorem carrier_t2 : T2Space Carrier := by
  have : ∀ a, T2Space (Piece a) := hausdorff
  infer_instance

/-- The ambient space has height at most four. -/
theorem carrier_fourth : cbDerivedSetIter 4 (univ : Set Carrier) = ∅ :=
  height (n := 3) (fun _ ↦ successor (n := 2) (psi_height _))

end Replacement

end TopologyByExample.Alpha
