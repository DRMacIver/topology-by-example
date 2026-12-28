/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointModel

/-!
# An extra isolated coordinate for every infinite ideal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

open Cardinal

/-- An infinite set can absorb a single point. -/
theorem extra (B : Type) [Infinite B] : Nonempty ((B ⊕ Unit) ≃ B) := by
  rw [← Cardinal.eq, mk_sum, mk_unit, lift_id, lift_id, add_one_eq (aleph0_le_mk B)]

/-- Make room for the new point inside a given infinite set. -/
theorem inside {B : Set D} (hb : B.Infinite) :
    ∃ e : D ⊕ Unit ≃ D, ∀ d ∉ B, e (.inl d) = d := by
  classical
  let P (d : D) := d ∉ B
  let T := {d // ¬P d}
  have h : Infinite T := by
    change Infinite ↥{d | d ∉ B → False}
    simpa [not_not] using hb.to_subtype
  obtain ⟨f⟩ := extra T
  let e := Equiv.sumCompl P
  let u := (Equiv.sumCongr e.symm (Equiv.refl Unit)).trans
    ((Equiv.sumAssoc _ _ _).trans ((Equiv.sumCongr (Equiv.refl _) f).trans e))
  refine ⟨u, fun d hd ↦ ?_⟩
  have he : e.symm d = Sum.inl ⟨d, hd⟩ := Equiv.sumCompl_symm_apply_of_pos (p := P) hd
  change e (Sum.map _ _ ((Equiv.sumAssoc _ _ _) (Sum.inl (e.symm d)))) = d
  rw [he]
  rfl

/-- Every infinite ideal domain absorbs one isolated point. -/
theorem room [Infinite D] : ∃ e : D ⊕ Unit ≃ D,
    ∀ A, I.Small A ↔ I.Small {d | e (.inl d) ∈ A} := by
  classical
  by_cases h : ∃ B, I.Small B ∧ B.Infinite
  · obtain ⟨B, hb, hi⟩ := h
    obtain ⟨e, he⟩ := inside hi
    refine ⟨e, fun A ↦ ⟨fun ha ↦ I.mono ?_ (I.union hb ha),
      fun ha ↦ I.mono ?_ (I.union hb ha)⟩⟩
    · exact fun d hd ↦ or_iff_not_imp_left.mpr fun hn ↦ he d hn ▸ hd
    · exact fun d hd ↦ or_iff_not_imp_left.mpr fun hn ↦
        show e (.inl d) ∈ A from (he d hn).symm ▸ hd
  have hf (A) (ha : I.Small A) : A.Finite := by_contra fun hi ↦ h ⟨A, ha, hi⟩
  obtain ⟨e⟩ := extra D
  let g (d : D) := e (.inl d)
  have hg : Injective g := e.injective.comp Sum.inl_injective
  refine ⟨e, fun A ↦ ⟨fun ha ↦ I.small_finite ((hf _ ha).preimage hg.injOn), ?_⟩⟩
  intro ha
  apply I.small_finite
  apply (((hf _ ha).image g).insert (e (.inr ()))).subset
  intro d hd
  obtain ⟨i | ⟨⟩, rfl⟩ := e.surjective d
  · exact Or.inr ⟨i, hd, rfl⟩
  exact Or.inl rfl

end System

end TopologyByExample.IdealPoint
