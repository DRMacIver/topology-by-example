/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointRoom

/-!
# Pointwise function spaces absorb their target

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

/-- The reindexing of the isolated coordinates splits off one freely
chosen value and leaves the continuity condition unchanged. -/
def absorb [Infinite D] (Y : Type) [TopologicalSpace Y] :
    I.Functions Y ≃ₜ I.Functions Y × Y := by
  let e := I.room.choose
  have he : ∀ A, I.Small A ↔ I.Small {d | e (.inl d) ∈ A} := I.room.choose_spec
  let r (f : I.Functions Y) : I.Domain → Y :=
    fun d ↦ Option.elim d (f.val I.star) (fun i ↦ f.val (I.point (e (.inl i))))
  have hr (f) : Continuous (r f) := I.continuous_iff.mpr fun V ho hv ↦
    (he {d | f.val (I.point d) ∉ V}).mp (I.continuous_iff.mp f.property V ho hv)
  let u (z : I.Functions Y × Y) :=
    Sum.elim (fun d ↦ z.1.val (I.point d)) (fun _ : Unit ↦ z.2)
  let s (z : I.Functions Y × Y) : I.Domain → Y :=
    fun d ↦ Option.elim d (z.1.val I.star) (fun i ↦ u z (e.symm i))
  have hs (z) : Continuous (s z) := by
    refine I.continuous_iff.mpr fun V ho hv ↦ (he _).mpr ?_
    have h : {d | s z (I.point (e (.inl d))) ∉ V} = {d | z.1.val (I.point d) ∉ V} := by
      ext d
      change u z (e.symm (e (.inl d))) ∉ V ↔ _
      rw [e.symm_apply_apply]
      rfl
    rw [show {d | e (.inl d) ∈ {j | s z (I.point j) ∉ V}} = _ from h]
    exact I.continuous_iff.mp z.1.property V ho hv
  refine {
    toFun := fun f ↦ (⟨r f, hr f⟩, f.val (I.point (e (.inr ()))))
    invFun := fun z ↦ ⟨s z, hs z⟩
    left_inv := ?_
    right_inv := ?_
    continuous_toFun := ?_
    continuous_invFun := ?_ }
  · intro f
    apply Subtype.ext
    funext d
    cases d with
    | none => rfl
    | some d =>
      obtain ⟨i | ⟨⟩, rfl⟩ := e.surjective d <;>
        simp [s, r, u, point]
  · intro z
    refine Prod.ext (Subtype.ext (funext ?_)) ?_
    · rintro (_ | d)
      · rfl
      change u z (e.symm (e (.inl d))) = _
      rw [e.symm_apply_apply]
      rfl
    · change u z (e.symm (e (.inr ()))) = _
      rw [e.symm_apply_apply]
      rfl
  · apply Continuous.prodMk _ (I.continuous_eval _)
    apply Continuous.subtype_mk
    apply continuous_pi
    rintro (_ | d)
    · exact I.continuous_eval _
    exact I.continuous_eval _
  · apply Continuous.subtype_mk
    apply continuous_pi
    rintro (_ | d)
    · exact (I.continuous_eval I.star).comp continuous_fst
    change Continuous fun z ↦ u z (e.symm d)
    cases e.symm d with
    | inl i => exact (I.continuous_eval (I.point i)).comp continuous_fst
    | inr => exact continuous_snd

end System

end TopologyByExample.IdealPoint
