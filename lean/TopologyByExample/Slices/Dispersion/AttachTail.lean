/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Attach
import Mathlib.Tactic.TypeStar

/-!
# The finite-support attachment

Attach the product over any nonempty closed site of a prism. This destroys the
Baire property while preserving fixed points over a Hausdorff base and preserving
the homotopy type relative to the original subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open scoped unitInterval ContinuousMap

namespace TopologyByExample.Pilot.Attach

open PilotTail Space

variable {X B : Type*} [TopologicalSpace X] [TopologicalSpace B] {S : Set X}

/-- The new factor can be added over any part where the old fibres were singletons. -/
theorem tailProjection [T2Space B] {q : X → B} (p : FixedProjection q)
    (hS : ∀ x ∈ S, ∀ y, q y = q x → y = x) :
    FixedProjection (q ∘ proj (S := S) (a := vertex)) := by
  apply fixedProjection p hS PilotTail.fixedPointProperty
  intro g hg t
  exact image_eq_of_meet hg fun _ _ hu hv hx hy ↦ PilotTail.meet hu hx hv hy

/-- A fixed-point-free map extends along the projection. -/
theorem fixed_base {T : Type*} [TopologicalSpace T] {a : T}
    (h : FixedPointProperty (Attach S a)) : FixedPointProperty X := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨z, hz⟩ := h.out (base S a ∘ f ∘ proj)
    (embedding_base.continuous.comp (hf.comp continuous_proj))
  exact ⟨proj z, congrArg proj hz⟩

/-- The attachment over a Hausdorff space preserves and reflects fixed points. -/
theorem fixed_tail_iff [T2Space X] :
    FixedPointProperty (Attach S vertex) ↔ FixedPointProperty X := by
  refine ⟨fixed_base, fun hx ↦ ?_⟩
  have p : FixedProjection (id : X → X) := by
    refine ⟨IsQuotientMap.id, fun g _ _ _ h ↦ congrArg g h, ?_⟩
    intro x
    refine ⟨fun f _ ↦ ⟨⟨x, rfl⟩, ?_⟩⟩
    exact Subtype.ext (f ⟨x, rfl⟩).property
  exact (tailProjection p (S := S) (fun _ _ _ h ↦ h)).fixed hx

/-- One-dimensional movement in the added factor stays inside the attachment. -/
def slide (p : I × Attach S vertex) : Attach S vertex :=
  ⟨(p.2.val.1, escape 0 p.1 p.2.val.2), p.2.property.imp_right (fun h ↦ by rw [h]; rfl)⟩

/-- The slide is jointly continuous. -/
theorem continuous_slide : Continuous (slide (S := S)) := by
  apply Continuous.subtype_mk
  exact (continuous_proj.comp continuous_snd).prodMk
    ((continuous_escape 0).comp (continuous_fst.prodMk
      (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))))

omit [TopologicalSpace X] in
/-- The slide starts at the identity. -/
theorem slide_zero (x : Attach S vertex) : slide (0, x) = x :=
  Subtype.ext (Prod.ext rfl (escape_zero 0 x.val.2))

omit [TopologicalSpace X] in
/-- The slide finishes on the original copy. -/
theorem slide_one (x : Attach S vertex) : slide (1, x) = base S vertex (proj x) :=
  Subtype.ext (Prod.ext rfl (escape_one 0 x.val.2))

omit [TopologicalSpace X] in
/-- The homotopy fixes the original copy pointwise. -/
theorem slide_base (t : I) (x : X) : slide (t, base S vertex x) = base S vertex x := rfl

/-- The original copy is a deformation retract. -/
def homotopyEquiv (S : Set X) : (Attach S vertex) ≃ₕ X where
  toFun := ⟨proj, continuous_proj⟩
  invFun := ⟨base _ _, embedding_base.continuous⟩
  left_inv := ⟨ContinuousMap.Homotopy.symm {
    toContinuousMap := ⟨slide, continuous_slide⟩
    map_zero_left := slide_zero
    map_one_left := slide_one }⟩
  right_inv := ⟨ContinuousMap.Homotopy.refl _⟩

private theorem nowhereDense_stage (hc : IsClosed S) (n : ℕ) :
    IsNowhereDense {z : Attach S vertex | proj z ∈ S ∧ z.val.2 ∈ pt '' E n} := by
  have h : IsClosed {z : Attach S vertex | proj z ∈ S ∧ z.val.2 ∈ pt '' E n} :=
    (hc.preimage continuous_proj).inter ((isOpen_compl_iff.mp (isOpen_tail n)).preimage
      (continuous_snd.comp continuous_subtypeVal))
  rw [h.isNowhereDense_iff]
  apply eq_empty_of_forall_notMem
  intro z hz
  have hs : proj z ∈ S := (interior_subset hz).1
  obtain ⟨w, hw, he⟩ := PilotTail.meet
    (isOpen_interior.preimage (embedding_fibre (a := vertex) hs).continuous)
    (x := z.val.2) hz (isOpen_tail n) (by simp)
  exact he (interior_subset (show fibre vertex hs w ∈ _ from hw)).2

/-- The open part of the new product away from the marked section is meagre. -/
theorem not_baire_tail (hc : IsClosed S) (hs : S.Nonempty) :
    ¬ BaireSpace (Attach S vertex) := by
  intro h
  let U : Set (Attach S vertex) := {z | z.val.2 ≠ vertex}
  have ho : IsOpen U := isOpen_compl_singleton.preimage
    (continuous_snd.comp continuous_subtypeVal)
  obtain ⟨x, hx⟩ := hs
  have hne : U.Nonempty := ⟨fibre vertex hx (pt (Classical.ofNonempty : Y)), by
    change pt _ ≠ vertex
    simp⟩
  apply not_isMeagre_of_isOpen ho hne
  apply IsMeagre.mono _ (isMeagre_iUnion fun n ↦ (nowhereDense_stage hc n).isMeagre)
  intro z hz
  have ht := z.property.resolve_right hz
  cases he : z.val.2 with
  | vertex => exact (hz he).elim
  | pt y =>
    obtain ⟨n, hn⟩ := exists_E y
    exact mem_iUnion.mpr ⟨n, ht, ⟨y, hn, he.symm⟩⟩

end TopologyByExample.Pilot.Attach
