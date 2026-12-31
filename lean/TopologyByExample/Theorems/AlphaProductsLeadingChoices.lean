/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsLeadingCoordinates
public import TopologyByExample.Theorems.AlphaProductsLeadingLift
import all TopologyByExample.Theorems.AlphaProductsLeadingCoordinates
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Distinct representatives in prescribed open cylinders

Number the countable set of points and the coordinates. At each point,
control the initial segment of coordinates up to its number. An open
cylinder contains infinitely many points of any dense set, so the
representatives can all be chosen distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.Leading

variable {X : Type*} [TopologicalSpace X] [T1Space X] {r : X}
  {e : ℕ ≃ {x : X // x ≠ r}} {I : Type*} [Nonempty I]
  {D : Set (I → Group e)} {T : Type*}

/-- Every basic cylinder for prescribed steps has infinitely many representatives. -/
theorem infinitely_many_steps (hd : Dense D) (hn : ¬IsOpen ({r} : Set X))
    (x : I → Group e) (q : I → ℕ) {L : Set I} (hL : L.Finite) :
    {y : D | ∀ i ∈ L, Step (x i) (y.val i) (q i)}.Infinite := by
  let U := {y : I → Group e | ∀ i ∈ L, Step (x i) (y i) (q i)}
  have ho : IsOpen U := by
    let V i := {y : Group e | Step (x i) y (q i)}
    have he : U = ⋂ i ∈ L, (fun z : I → Group e ↦ z i) ⁻¹' V i := by
      ext y
      simp only [U, V, mem_ofPred_eq, mem_iInter, mem_preimage]
    rw [he]
    refine hL.isOpen_biInter fun i _ ↦ IsOpen.preimage (continuous_apply i) ?_
    refine isOpen_iff_mem_nhds.mpr fun y (hy : Step (x i) y (q i)) ↦ ?_
    filter_upwards [stable hy.ne.symm] with z hz using (hz.2 _).mpr hy
  intro hf
  have hu : U.Finite := by
    apply (hf.image Subtype.val).subset
    intro y hy
    apply (hf.image Subtype.val).isClosed.closure_subset
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨z, ⟨hz, hz'⟩, hm⟩ := mem_closure_iff_nhds.mp (hd y) _
      (inter_mem hv (ho.mem_nhds hy))
    exact ⟨z, hz, ⟨z, hm⟩, hz', rfl⟩
  obtain ⟨z, hz⟩ := simultaneous_dense_steps hd x q hL
  let i := Classical.arbitrary I
  let B := eval i '' U
  have hb : IsOpen B := isOpenMap_eval i _ ho
  have he : ({z.val i} : Set (Group e)) = B \ (B \ {z.val i}) :=
    (sdiff_sdiff_cancel_left (singleton_subset_iff.mpr (mem_image_of_mem (eval i) hz))).symm
  refine no_isolated hn e ⟨z.val i, ?_⟩
  rw [he]
  exact hb.sdiff ((hu.image _).sdiff).isClosed

omit [TopologicalSpace X] [T1Space X] in
/-- A prescribed upward step recovers its label even with downward steps marked. -/
theorem Step.marked_eq {x y : Group e} {n : ℕ} (h : Step x y n) :
    marked x y = (e n).val := by
  classical
  have hm : y ∈ basic x univ := .inr ⟨n, mem_univ _, h⟩
  rw [marked, piecewise_eq_of_mem _ _ _ hm, h.label_eq]

/-- Realize successively longer lists of exact labels while keeping
the images distinct and fixing the prescribed image of the centre. -/
theorem choose_marked (hd : Dense D) (hn : ¬IsOpen ({r} : Set X))
    (x : T) (a : D) {b : T → ℕ} (hb : Injective b) {c : I → ℕ} (hc : Injective c)
    (p : T → I → {z : X // z ≠ r}) :
    ∃ f : T → D, Injective f ∧ f x = a ∧
      ∀ t, t ≠ x → ∀ i, c i ≤ b t → marked (a.val i) ((f t).val i) = (p t i).val := by
  classical
  have : Nonempty T := ⟨x⟩
  let q t i := e.symm (p t i)
  let S (t : T) := {y : D | ∀ i ∈ c ⁻¹' Iic (b t), Step (a.val i) (y.val i) (q t i)} \ {a}
  have hi (t) : (S t).Infinite :=
    (infinitely_many_steps hd hn a.val (q t)
      ((finite_Iic _).preimage hc.injOn)).sdiff (finite_singleton _)
  obtain ⟨w, hw, hm⟩ := choose_distinct (fun n ↦ S (invFun b n)) fun _ ↦ hi _
  have h (t) : w (b t) ∈ S t := by simpa only [leftInverse_invFun hb t] using hm (b t)
  let f (t : T) := if t = x then a else w (b t)
  refine ⟨f, ?_, ite_eq_left rfl, fun t ht i hi' ↦ ?_⟩
  · intro t u he
    by_cases ht : t = x <;> by_cases hu : u = x
    · exact ht.trans hu.symm
    · exact ((h u).2 (show w (b u) = a by simpa [f, ht, hu] using he.symm)).elim
    · exact ((h t).2 (show w (b t) = a by simpa [f, ht, hu] using he)).elim
    exact hb (hw (by simpa only [f, ite_eq_right ht, ite_eq_right hu] using he))
  simp only [f, ite_eq_right ht]
  exact ((h t).1 i hi').marked_eq.trans (congrArg Subtype.val (e.apply_symm_apply _))

end TopologyByExample.Alpha.Leading
