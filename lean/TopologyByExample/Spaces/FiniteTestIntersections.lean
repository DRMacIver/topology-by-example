/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestBoxes

/-!
# Meeting the requirements by transfinite recursion

Every stage before the first uncountable ordinal extends only
countably many earlier prescriptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Box

open Set Cardinal

variable {Y : Type}

theorem along_omega (E : OmegaOne → Set (Set Y)) (he : ∀ i, DenseRequirement (E i)) :
    ∃ Z, ∀ i, Z ∈ E i := by
  classical
  have step (i : OmegaOne) (a : ∀ j, j < i → Box Y) :
      ∃ B : Box Y, (∀ u v hv, ∀ h : u < v, (a v hv).Extends (a u (h.trans hv))) →
        (∀ j hj, B.Extends (a j hj)) ∧ ∀ Z, B.Allows Z → Z ∈ E i := by
    by_cases h : ∀ u v hv, ∀ e : u < v, (a v hv).Extends (a u (e.trans hv))
    · have := (OmegaOne.countable_Iio i).to_subtype
      obtain ⟨A, ha⟩ := bound (fun j : Iio i ↦ a j.val j.property)
        (fun u v huv ↦ h u.val v.val v.property huv)
      obtain ⟨B, hb, hh⟩ := he i A
      exact ⟨B, fun _ ↦ ⟨fun j hj ↦ ⟨(ha ⟨j, hj⟩).1.trans hb.1,
        (ha ⟨j, hj⟩).2.trans hb.2⟩, hh⟩⟩
    exact ⟨⟨∅, ∅, countable_empty, countable_empty, disjoint_empty _⟩, fun e ↦ (h e).elim⟩
  choose pick hp using step
  let a := WellFoundedLT.fix (motive := fun _ : OmegaOne ↦ Box Y) pick
  have hall (i) : (∀ j < i, (a i).Extends (a j)) ∧ ∀ Z, (a i).Allows Z → Z ∈ E i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      rw [show a i = pick i (fun j _ ↦ a j) from WellFoundedLT.fix_eq _ i]
      exact hp i (fun j _ ↦ a j) fun u v hv huv ↦ (ih v hv).1 u huv
  have hd := compatible a fun j i hij ↦ (hall i).1 j hij
  exact ⟨_, fun i ↦ (hall i).2 _ ⟨subset_iUnion (fun j ↦ (a j).yes) i,
    hd.mono_right (subset_iUnion (fun j ↦ (a j).no) i)⟩⟩

theorem intersection_aleph_two (Y : Type) : Intersection Y (Order.succ ℵ₁) := by
  intro I hi E he
  rcases isEmpty_or_nonempty I with hempty | hnonempty
  · exact ⟨∅, isEmptyElim⟩
  have h : #I ≤ #OmegaOne := by
    change #I ≤ #(Ordinal.omega 1).ToType
    rw [mk_toType, Ordinal.card_omega]
    exact Order.lt_succ_iff.mp hi
  obtain ⟨u⟩ := h
  let f := Function.invFun u
  have hf : Function.Surjective f := (Function.leftInverse_invFun u.injective).surjective
  obtain ⟨Z, hz⟩ := along_omega (E ∘ f) fun i ↦ he (f i)
  refine ⟨Z, fun i ↦ ?_⟩
  obtain ⟨j, rfl⟩ := hf i
  exact hz j

end TopologyByExample.FiniteTests.Box
