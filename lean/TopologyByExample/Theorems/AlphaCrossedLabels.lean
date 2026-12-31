/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectors
public import TopologyByExample.Spaces.PairAlphaSlice

/-!
# Two systems of tests from a labelled maximal almost disjoint family

Reserve countably many members of the third label for the standard
rows. Split everything else between two sides, keeping a whole label
on each side. Avoiding either side forces finite support on the full
family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Alpha.Crossed.Labels

open MADSlicing

/-- Distinct members of the label class 2. -/
def blocks : ℕ ↪ Slice.part 2 :=
  (Slice.pair (m := 0) (n := 2) (by decide)).many.natEmbedding

/-- The reserved members. -/
def block (i : ℕ) : Set ℕ := (blocks i).val

theorem block_mem (i : ℕ) : block i ∈ labelledFamily.family := (blocks i).property.1

theorem block_inj : Injective block := Subtype.val_injective.comp blocks.injective

/-- The zero class on one side and all other unreserved members on the other. -/
def side (i : Bool) : Set (Set ℕ) :=
  {a ∈ labelledFamily.family | a ∉ range block ∧ (labelledFamily.label a = 0 ↔ i = false)}

theorem cover {a : Set ℕ} (ha : a ∈ labelledFamily.family) (h : a ∉ range block) :
    a ∈ side false ∨ a ∈ side true := by
  by_cases he : labelledFamily.label a = 0
  · exact Or.inl ⟨ha, h, iff_of_true he rfl⟩
  · exact Or.inr ⟨ha, h, iff_of_false he (by decide)⟩

private theorem whole (i : Bool) : Slice.part (if i then 1 else 0) ⊆ side i := by
  rintro a ⟨ha, he⟩
  refine ⟨ha, ?_, ?_⟩
  · rintro ⟨n, rfl⟩
    have h2 : labelledFamily.label (block n) = 2 := (blocks n).property.2
    cases i <;> simp [h2] at he
  cases i <;> simp [he]

/-- Even one of the two avoidance requirements forces finite support. -/
theorem finite_support {i : Bool} {S : Set ℕ} (h : Orthogonal.Avoids (side i) S) :
    (support labelledFamily.family S).Finite := by
  by_contra hx
  obtain ⟨a, ha, hinf⟩ :=
    (labelledFamily.captures (if i then 1 else 0) S (subset_univ _) hx).nonempty
  exact hinf (by rw [inter_comm]; exact h a (whole i ha))

theorem across {i : Bool} {a : Set ℕ} (ha : a ∈ side (!i)) :
    Orthogonal.Avoids (side i) a := by
  intro b hb
  refine labelledFamily.maximal.finite_inter ha.1 hb.1 fun he ↦ ?_
  subst b
  have hm := ha.2.2.symm.trans hb.2.2
  cases i <;> simp at hm

/-- The two sides satisfy the hypotheses of the α₄ transversal theorem. -/
theorem pair (i : Bool) : Orthogonal.Pair (side i) (side (!i)) := by
  have h := labelledFamily.maximal
  have hp := positive_univ h.toIsAlmostDisjointFamily labelledFamily.infinite
  have hq : Positive (Slice.part (if !i then 1 else 0)) univ :=
    labelledFamily.captures _ univ subset_rfl hp
  refine ⟨hq.mono ((support_subset _ _).trans (whole (!i))),
    fun _ ha ↦ h.infinite_members _ ha.1, fun _ ha ↦ across ha, ?_, ?_⟩
  · exact fun _ hh ↦ (finite_support hh).subset fun _ ha ↦ ⟨ha.1.1, ha.2⟩
  · exact fun _ hh ↦ (finite_support hh).subset fun _ ha ↦ ⟨ha.1.1, ha.2⟩

end TopologyByExample.Alpha.Crossed.Labels
