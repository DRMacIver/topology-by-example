/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Induction

/-!
# Deleting countably many entries from each member of a family

Only elements in at least two members matter. Restricting to these shared
elements makes the cardinal argument depend on the size of the index set
alone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PointCountable

open Set
open Cardinal CantorColouring
open scoped Ordinal

variable {I B : Type} {A : I → Set B}

/-- After countable deletions the family is point-finite. -/
def CanThin (A : I → Set B) : Prop :=
  ∃ T : I → Set B, (∀ x, (T x).Countable) ∧
    ∀ b, {x | b ∈ A x ∧ b ∉ T x}.Finite

/-- Shared entries of a family. -/
def shared (A : I → Set B) : Set B := {b | ∃ x y, x ≠ y ∧ b ∈ A x ∧ b ∈ A y}

/-- The square incidence relation restricted to shared entries. -/
def square (A : I → Set B) : I ⊕ shared A → Set (I ⊕ shared A)
  | .inl x => Sum.inr '' (Subtype.val ⁻¹' A x)
  | .inr _ => ∅

theorem mk_shared (h : ∀ ⦃x y⦄, x ≠ y → (A x ∩ A y).Finite)
    {κ : Cardinal} (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ) : #(shared A) ≤ κ := by
  let F (z : I × I) := {b | z.1 ≠ z.2 ∧ b ∈ A z.1 ∧ b ∈ A z.2}
  have hf (z : I × I) : #(F z) ≤ κ := by
    by_cases he : z.1 = z.2
    · simp [F, he]
    exact (le_aleph0_iff_set_countable.mpr
      ((h he).subset (show F z ⊆ A z.1 ∩ A z.2 from fun _ hx ↦ hx.2)).countable).trans hk
  have hs : shared A ⊆ ⋃ z, F z := by
    rintro b ⟨x, y, hne, hx, hy⟩
    exact mem_iUnion.mpr ⟨(x, y), hne, hx, hy⟩
  refine (mk_le_mk_of_subset hs).trans ((mk_iUnion_le _).trans (mul_le_of_le hk ?_
    (ciSup_le' hf)))
  rw [← mul_def]
  exact mul_le_of_le hk hi hi

theorem square_rows (h : ∀ ⦃x y⦄, x ≠ y → (A x ∩ A y).Finite) :
    AlmostDisjointRows (square A) := by
  rintro (x | x) (y | y) hne
  · have hf := (h (show x ≠ y from fun he ↦ hne (he ▸ rfl))).preimage
      (show Function.Injective (Subtype.val : shared A → B) from Subtype.val_injective).injOn
    refine (hf.image (Sum.inr : shared A → I ⊕ shared A)).subset ?_
    rintro _ ⟨⟨b, hb, rfl⟩, ⟨c, hc, he⟩⟩
    obtain rfl := Sum.inr.inj he
    exact ⟨_, ⟨hb, hc⟩, rfl⟩
  all_goals simp [square]

theorem of_square (h : Trimmable (square A) Set.univ) : CanThin A := by
  obtain ⟨T, ht, hf⟩ := h
  let F x := Subtype.val '' ((Sum.inr : shared A → I ⊕ shared A) ⁻¹' T (.inl x))
  refine ⟨F, fun x ↦ ((ht _ (mem_univ _)).preimage Sum.inr_injective).image _, fun b ↦ ?_⟩
  by_cases h : b ∈ shared A
  · let c : shared A := ⟨b, h⟩
    refine ((hf (.inr c) (mem_univ _)).preimage
      (show Function.Injective (Sum.inl : I → I ⊕ shared A) from Sum.inl_injective).injOn).subset ?_
    rintro x ⟨hx, hn⟩
    exact ⟨mem_univ _, ⟨c, hx, rfl⟩, fun he ↦ hn ⟨c, he, rfl⟩⟩
  apply Set.Subsingleton.finite
  intro x hx y hy
  exact Classical.byContradiction fun hn ↦ h ⟨x, y, hn, hx.1, hy.1⟩

theorem thin_of_bound (h : ∀ ⦃x y⦄, x ≠ y → (A x ∩ A y).Finite)
    {κ : Cardinal} (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ)
    (ht : ∀ (X : Type) (R : X → Set X), AlmostDisjointRows R → #X ≤ κ →
      Trimmable R Set.univ) : CanThin A := by
  apply of_square
  apply ht _ _ (square_rows h)
  rw [← add_def]
  exact add_le_of_le hk hi (mk_shared h hk hi)

/-- ZFC suffices for at most ℵ₁ rows. -/
theorem thin_small (h : ∀ ⦃x y⦄, x ≠ y → (A x ∩ A y).Finite)
    (hi : #I ≤ ℵ₁) : CanThin A :=
  thin_of_bound h aleph0_lt_aleph_one.le hi fun _ _ ↦ small

theorem thin_ch (h : ∀ ⦃x y⦄, x ≠ y → (A x ∩ A y).Finite)
    (hch : continuum.{0} = ℵ₁) (hi : #I ≤ ℵ_ ω) : CanThin A :=
  thin_of_bound h (aleph0_le_aleph _) hi fun _ _ hr ↦ PointCountable.up_to_aleph_omega hr hch

end TopologyByExample.PointCountable
