/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Group.Basic

/-!
# Copying finite patterns between petals

The set at index `ξ` contains the index itself, the support of a group element and a
finite set of tests. One Δ-system for this union suffices, even when a test set occurs
uncountably often. We arrange that all ordinals in an earlier set lie below both the
later index and the later petal. The thinning and enumeration arguments adapt the
corresponding steps of `Spaces.MooreLSpace.Space`, written by Claude (Anthropic's AI
model) under the direction of Lucas Wiman.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open Set MooreLSpace

/-- Separation of the finite data at different indices, away from a common finite root. -/
def SeparatedPetals (J : Ω → Finset Ω) (R : Finset Ω) (S : Set Ω) : Prop :=
  ∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ α ∈ J ξ, α < η ∧ ∀ β ∈ J η \ R, α < β

theorem SeparatedPetals.mono {J : Ω → Finset Ω} {R : Finset Ω} {S T : Set Ω}
    (h : SeparatedPetals J R S) (hT : T ⊆ S) : SeparatedPetals J R T :=
  fun ξ hξ η hη ↦ h ξ (hT hξ) η (hT hη)

/-- The presence of the index guarantees an uncountable image for the Δ-system lemma. -/
theorem exists_separatedPetals (J : Ω → Finset Ω) (hJ : ∀ ξ, ξ ∈ J ξ) :
    ∃ (R : Finset Ω) (T : Set Ω), ¬BddAbove T ∧ SeparatedPetals J R T := by
  have hunc : ¬(J '' univ).Countable := by
    intro h
    apply not_bddAbove_iff_not_countable.mp (not_bddAbove_univ (α := Ω))
    refine (h.biUnion fun t _ ↦ t.finite_toSet.countable).mono ?_
    exact fun ξ _ ↦
      mem_biUnion ⟨ξ, mem_univ _, rfl⟩ (hJ ξ)
  obtain ⟨U, -, hU, hinj⟩ := exists_injOn_not_bddAbove J hunc
  obtain ⟨S, -, hS, R, hR⟩ := exists_indexed_deltaSystem hU J hinj
  have hone (y : Ω) : {ξ | ξ ∈ S ∧ y ∈ J ξ \ R}.Subsingleton := by
    rintro ξ ⟨hξ, hx⟩ η ⟨hη, hy⟩
    by_contra hne
    apply (Finset.mem_sdiff.mp hx).2
    rw [← hR ξ hξ η hη hne]
    exact Finset.mem_inter.mpr ⟨Finset.sdiff_subset hx, Finset.sdiff_subset hy⟩
  let P := fun (γ ξ : Ω) ↦ γ < ξ ∧ ∀ y ∈ J ξ \ R, γ < y
  have hbad (γ : Ω) : (S ∩ {ξ | ¬P γ ξ}).Countable := by
    have hc := OmegaOne.countable_Iic γ
    refine (hc.union (hc.biUnion fun y _ ↦ (hone y).countable)).mono ?_
    rintro ξ ⟨hξ, h⟩
    by_cases hle : ξ ≤ γ
    · exact Or.inl hle
    have : ¬∀ y ∈ J ξ \ R, γ < y := fun hy ↦ h ⟨lt_of_not_ge hle, hy⟩
    push Not at this
    obtain ⟨y, hy, hγ⟩ := this
    exact Or.inr (mem_biUnion (x := y) hγ ⟨hξ, hy⟩)
  obtain ⟨T, -, hT, hsep⟩ := exists_thin' hS (fun ξ ↦ (J ξ).sup id) P hbad
    (fun _ _ _ hle h ↦ ⟨hle.trans_lt h.1, fun y hy ↦ hle.trans_lt (h.2 y hy)⟩)
  refine ⟨R, T, hT, ?_⟩
  intro ξ hξ η hη hlt α hα
  have h := hsep ξ hξ η hη hlt
  have ha : α ≤ (J ξ).sup id := Finset.le_sup (f := id) hα
  exact ⟨ha.trans_lt h.1, fun β hβ ↦ ha.trans_lt (h.2 β hβ)⟩

/-- Thin so that a countable parameter is constant. -/
theorem thin_constant {ι : Type} [Countable ι] {S : Set Ω} (hS : ¬BddAbove S) (f : Ω → ι) :
    ∃ T ⊆ S, ¬BddAbove T ∧ ∀ ξ ∈ T, ∀ η ∈ T, f ξ = f η := by
  obtain ⟨b, hb⟩ := exists_not_bddAbove_fiber hS f
  exact ⟨_, inter_subset_left, hb, fun _ hξ _ hη ↦
    (show f _ = b from hξ.2).trans (show f _ = b from hη.2).symm⟩

/-- Enumeration without repetitions of the coordinates of a petal. -/
structure ListsPetal (s : Finset Ω) {k : ℕ} (a : Fin k → Ω) : Prop where
  /-- No repetitions. -/
  inj : Function.Injective a
  /-- The range is the specified finite set. -/
  image_eq : Finset.univ.image a = s

theorem ListsPetal.mem {s : Finset Ω} {k : ℕ} {a : Fin k → Ω}
    (h : ListsPetal s a) (i : Fin k) : a i ∈ s := by
  rw [← h.image_eq]
  exact Finset.mem_image_of_mem _ (Finset.mem_univ _)

theorem ListsPetal.card {s : Finset Ω} {k : ℕ} {a : Fin k → Ω}
    (h : ListsPetal s a) : s.card = k := by
  rw [← h.image_eq, Finset.card_image_of_injective _ h.inj, Finset.card_univ, Fintype.card_fin]

/-- Thin to a fixed number of coordinates, then list them in increasing order. -/
theorem thin_list {S : Set Ω} (hS : ¬BddAbove S) (f : Ω → Finset Ω) :
    ∃ T ⊆ S, ¬BddAbove T ∧
      ∃ (k : ℕ) (a : Ω → Fin k → Ω), ∀ ξ ∈ T, ListsPetal (f ξ) (a ξ) := by
  obtain ⟨k, hk⟩ := exists_not_bddAbove_fiber hS fun ξ ↦ (f ξ).card
  let a : Ω → Fin k → Ω := fun ξ ↦
    if h : (f ξ).card = k then (f ξ).orderEmbOfFin h else fun _ ↦ ⊥
  refine ⟨_, inter_subset_left, hk, k, a, ?_⟩
  intro ξ hξ
  have h : (f ξ).card = k := hξ.2
  have he : a ξ = (f ξ).orderEmbOfFin h := dite_eq_left h
  rw [he]
  refine ⟨(Finset.orderEmbOfFin _ _).injective, ?_⟩
  rw [← Finset.coe_inj, Finset.coe_image, Finset.coe_univ, image_univ,
    Finset.range_orderEmbOfFin]

/-- Transfer the matrix property to two different indices, with the row index earlier.
The two families need not have equal sizes or be nonempty at each index. -/
theorem match_petals {d : Ω → ℕ} {c : Ω → Ω → Color} (hc : RowPattern d c)
    {J : Ω → Finset Ω} (hJ : ∀ ξ, ξ ∈ J ξ)
    {R : Finset Ω} {S : Set Ω} (hS : ¬BddAbove S) (hs : SeparatedPetals J R S)
    {k l : ℕ} (a : Ω → Fin k → Ω) (b : Ω → Fin l → Ω)
    (ha : ∀ ξ ∈ S, Function.Injective (a ξ) ∧ ∀ i, a ξ i ∈ J ξ \ R)
    (hb : ∀ ξ ∈ S, Function.Injective (b ξ) ∧ ∀ j, b ξ j ∈ J ξ \ R)
    (hd : ∀ ξ ∈ S, ∀ i, l ≤ d (a ξ i)) (M : Fin k → Fin l → Color) :
    ∃ ξ ∈ S, ∃ η ∈ S, ξ < η ∧ ∀ i j, weight c (a ξ i) (b η j) = (M i j).val := by
  have high {m : ℕ} (f : Ω → Fin m → Ω) (hf : ∀ ξ ∈ S, ∀ i, f ξ i ∈ J ξ \ R)
      {T : Set Ω} (hTS : T ⊆ S) (hT : ¬BddAbove T) (γ : Ω) :
      ∃ t ∈ f '' T, ∀ i, γ < t i := by
    obtain ⟨ξ, hξ, hx⟩ := not_bddAbove_iff.mp hT γ
    obtain ⟨η, hη, hy⟩ := not_bddAbove_iff.mp hT ξ
    exact ⟨_, ⟨η, hη, rfl⟩, fun i ↦ hx.trans
      ((hs ξ (hTS hξ) η (hTS hη) hy ξ (hJ ξ)).2 _ (hf η (hTS hη) i))⟩
  by_cases hkl : 0 < k ∧ 0 < l
  · obtain ⟨U, hUS, V, hVS, huv, hU, hV⟩ := exists_split hS
    obtain ⟨_, ⟨ξ, hξ, rfl⟩, _, ⟨η, hη, rfl⟩, hlt, hval⟩ :=
      hc.2 k l hkl.1 hkl.2 (a '' U) (b '' V)
        (high a (fun ξ hξ ↦ (ha ξ hξ).2) hUS hU)
        (high b (fun ξ hξ ↦ (hb ξ hξ).2) hVS hV)
        (by rintro _ ⟨ξ, hξ, rfl⟩; exact (ha ξ (hUS hξ)).1)
        (by rintro _ ⟨η, hη, rfl⟩; exact (hb η (hVS hη)).1)
        (by rintro _ ⟨ξ, hξ, rfl⟩; exact hd ξ (hUS hξ)) M
    have hne : ξ ≠ η := fun h ↦ disjoint_left.mp huv hξ (h.symm ▸ hη)
    have hx := hUS hξ
    have hy := hVS hη
    refine ⟨ξ, hx, η, hy, hne.lt_or_gt.resolve_right ?_, fun i j ↦ ?_⟩
    · intro h
      let i : Fin k := ⟨0, hkl.1⟩
      let j : Fin l := ⟨0, hkl.2⟩
      exact (hlt i j).asymm ((hs η hy ξ hx h _ (Finset.sdiff_subset ((hb η hy).2 j))).2
        _ ((ha ξ hx).2 i))
    · rw [weight, ite_eq_left (hlt i j), hval i j]
  · obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hS
    obtain ⟨η, hη, hlt⟩ := not_bddAbove_iff.mp hS ξ
    exact ⟨ξ, hξ, η, hη, hlt, fun i j ↦ (hkl ⟨i.pos, j.pos⟩).elim⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0326
