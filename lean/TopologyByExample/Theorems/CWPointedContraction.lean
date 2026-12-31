/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.CWFirstHomology
import TopologyByExample.Theorems.Consolidated.AsphericalCW

/-!
# Open neighbourhoods contracting relative to their centre

After attaching a cell of positive dimension, project the punctured disk
radially onto its boundary. A neighbourhood in the old space pulls back
to an open neighbourhood which retracts onto it, since the projection is
constant along each radial track. This construction works for arbitrary
attaching maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology Metric

namespace TopologyByExample.CWComplexes

open WedgeAt
open scoped unitInterval

universe u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def Good (x : X) : Prop :=
  ∃ A : Set X, IsOpen A ∧ ∃ hx : x ∈ A, Nonempty (PointedContraction (⟨x, hx⟩ : A))

private theorem Good.map {x : X} (h : Good x) {f : X → Y}
    (hf : IsOpenEmbedding f) : Good (f x) := by
  obtain ⟨U, hu, hx, ⟨H⟩⟩ := h
  let e := hf.isEmbedding.homeomorphImage U
  let x₀ : U := ⟨x, hx⟩
  refine ⟨_, hf.isOpenMap _ hu, (e x₀).property, ?_⟩
  change Nonempty (PointedContraction (e x₀))
  refine ⟨⟨⟨fun p ↦ e (H.map (p.1, e.symm p.2)), by fun_prop⟩, ?_, ?_, ?_⟩⟩
  · intro z
    exact congrArg e (H.start _)
  · intro z
    exact (congrArg e (H.finish _)).trans (e.apply_symm_apply z)
  · intro t
    change e (H.map (t, e.symm (e x₀))) = _
    rw [e.symm_apply_apply, H.fixed]

private theorem Good.ofChart {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (e : X ≃ₜ E) (x : X) : Good x :=
  ⟨univ, isOpen_univ, mem_univ _, ⟨chartContraction _ ((Homeomorph.Set.univ X).trans e)⟩⟩

private theorem Good.ofDeformation (j : C(X, Y)) (r : C(Y, X)) (H : C(I × Y, Y))
    (hrj : Function.LeftInverse r j)
    (h₀ : ∀ y, H (0, y) = y) (h₁ : ∀ y, H (1, y) = j (r y))
    (hfix : ∀ t x, H (t, j x) = j x) (hr : ∀ t y, r (H (t, y)) = r y)
    {x : X} (hx : Good x) : Good (j x) := by
  obtain ⟨U, hu, hx, ⟨F⟩⟩ := hx
  let V := r ⁻¹' U
  have hj (a : U) : j a ∈ V := by rw [mem_preimage, hrj a]; exact a.property
  let i : C(U, V) := ⟨fun a ↦ ⟨j a, hj a⟩, by fun_prop⟩
  let q : C(V, U) := ⟨fun a ↦ ⟨r a, a.property⟩, by fun_prop⟩
  let u : U := ⟨x, hx⟩
  let v := i u
  have hh (t : I) (a : V) : H (t, a) ∈ V := by rw [mem_preimage, hr]; exact a.property
  let A : (ContinuousMap.id V).HomotopyRel (i.comp q) {v} := {
    toFun := fun p ↦ ⟨H (p.1, p.2), hh p.1 p.2⟩
    continuous_toFun := by fun_prop
    map_zero_left := fun _ ↦ Subtype.ext (h₀ _)
    map_one_left := fun _ ↦ Subtype.ext (h₁ _)
    prop' := fun t z hz ↦ by rw [show z = v from hz]; exact Subtype.ext (hfix t x) }
  let B : (ContinuousMap.const V v).HomotopyRel (i.comp q) {v} := {
    toFun := fun p ↦ i (F.map (p.1, q p.2))
    continuous_toFun := by fun_prop
    map_zero_left := fun _ ↦ congrArg i (F.start _)
    map_one_left := fun _ ↦ congrArg i (F.finish _)
    prop' := fun t z hz ↦ by
      have he : q v = u := Subtype.ext (hrj x)
      change i (F.map (t, q z)) = v
      rw [show z = v from hz, he, F.fixed] }
  let C := B.trans A.symm
  exact ⟨V, hu.preimage r.continuous, hj u, ⟨⟨C.toHomotopy.toContinuousMap, C.apply_zero,
    C.apply_one, fun t ↦ C.eq_fst t rfl⟩⟩⟩

private theorem radial_finish {n : ℕ} (t : I) {v : Fin (n + 1) → ℝ} (hv : v ≠ 0) :
    radialPush (1, radialPush (t, v)) = radialPush (1, v) := by
  have ht : 0 < 1 - (t : ℝ) + t / ‖v‖ := by
    rcases lt_or_eq_of_le t.property.1 with h | h
    · exact add_pos_of_nonneg_of_pos (sub_nonneg.mpr t.property.2) (div_pos h (norm_pos_iff.mpr hv))
    rw [← h, zero_div, sub_zero, add_zero]
    exact zero_lt_one
  simp only [radialPush, Icc.coe_one, sub_self, zero_add, one_div, norm_smul,
    Real.norm_eq_abs, abs_of_pos ht, smul_smul]
  congr 1
  rw [mul_inv_rev, mul_assoc, inv_mul_cancel₀ ht.ne', mul_one]

private theorem retract_track [T2Space Y] {A : Set Y} {n : ℕ}
    (ca : CellAttach Y A (n + 1)) (t : I) (y : ({ca.center}ᶜ : Set Y)) :
    let H := ca.puncturedStrongDeformationRetract.val
    H (1, H (t, y)) = H (1, y) := by
  classical
  intro H
  by_cases ha : y.val ∈ A
  · rw [show H (t, y) = y from ca.puncturedStrongDeformationRetract.property.2.2 _ y ha]
  let v := ca.eBall.symm ⟨y.val, ha⟩
  let w : closedBall (0 : Fin (n + 1) → ℝ) 1 := ⟨v, ball_subset_closedBall v.property⟩
  have hv : w.val ≠ 0 := ca.eBall_symm_ne_zero y ha
  let z : ({ca.center}ᶜ : Set Y) := ⟨ca.φ w, fun h ↦ hv ((ca.φ_eq_center_iff w).mp h)⟩
  have hz : z = y := Subtype.ext <| (ca.eBall_eq v).symm.trans
    (congrArg Subtype.val (ca.eBall.apply_symm_apply ⟨y.val, ha⟩))
  rw [← hz]
  let w' : closedBall (0 : Fin (n + 1) → ℝ) 1 :=
    ⟨radialPush (t, w.val), radialPush_mem _ w.property hv⟩
  have hv' : w'.val ≠ 0 := radialPush_ne t hv
  have he : H (t, z) = (⟨ca.φ w', fun h ↦ hv' ((ca.φ_eq_center_iff w').mp h)⟩ :
      ({ca.center}ᶜ : Set Y)) := Subtype.ext (ca.puncturedDeformationFun_φ t w hv)
  rw [he]
  apply Subtype.ext
  exact (ca.puncturedDeformationFun_φ 1 w' hv').trans <|
    (congrArg ca.φ (Subtype.ext (radial_finish t hv))).trans
      (ca.puncturedDeformationFun_φ 1 w hv).symm

private theorem good_attach [T2Space X] {A : Set X} {n : ℕ} (ca : CellAttach X A n)
    (ha : ∀ a : A, Good a) (x : X) : Good x := by
  by_cases hx : x ∈ A
  · let a : A := ⟨x, hx⟩
    cases n with
    | zero =>
      have ho : IsOpen A := isClosed_compl_iff.mp (by
        rw [ca.compl_eq_singleton_zero]; exact isClosed_singleton)
      exact (ha a).map ho.isOpenEmbedding_subtypeVal
    | succ n =>
      let P : Set X := {ca.center}ᶜ
      have hp : A ⊆ P := fun _ hb he ↦ ca.center_mem_compl (he ▸ hb)
      let j := ContinuousMap.inclusion hp
      let H := ca.puncturedStrongDeformationRetract.val
      have h := ca.puncturedStrongDeformationRetract.property
      let r : C(P, A) := ⟨fun u ↦ ⟨(H (1, u)).val, h.2.1 u⟩,
        (continuous_subtypeVal.comp (H.continuous.comp
          (continuous_const.prodMk continuous_id))).subtype_mk _⟩
      have hfix (t : I) (b : A) : H (t, j b) = j b := h.2.2 t (j b) b.property
      have hrj : Function.LeftInverse r j := fun b ↦ Subtype.ext
        (congrArg (fun y : P ↦ y.val) (hfix 1 b))
      have hg := Good.ofDeformation j r H hrj h.1 (fun _ ↦ rfl) hfix
        (fun t u ↦ Subtype.ext (congrArg (fun y : P ↦ y.val) (retract_track ca t u))) (ha a)
      exact hg.map isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal
  · exact (Good.ofChart (Homeomorph.unitBall.trans ca.eBall).symm ⟨x, hx⟩).map
      ca.isClosed_A.isOpen_compl.isOpenEmbedding_subtypeVal

/-- In a compact CW-complex every point has an open neighbourhood
contracting to that point relative to it. -/
theorem exists_pointedContraction (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [CWComplexSpace X] (x : X) :
    ∃ A : Set X, IsOpen A ∧ ∃ hx : x ∈ A, Nonempty (PointedContraction (⟨x, hx⟩ : A)) := by
  refine AsphericalCW.compactCW_induction (fun Y _ ↦ ∀ y : Y, Good y)
    (fun _ _ _ y ↦ isEmptyElim y) ?_ (fun ca ↦ good_attach ca) X x
  intro Y Z _ _ e h y
  simpa using (h (e y)).map e.symm.isOpenEmbedding

end TopologyByExample.CWComplexes
