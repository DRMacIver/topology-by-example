/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointedContractionLaws
import all TopologyByExample.Theorems.PointedContractionLaws
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Spaces.LeafBundle013
import Mathlib.Tactic.TypeStar

/-!
# Pointed contractions and local homotopy conditions

In a hereditarily connected space the more generic of a variable point
and a fixed point gives a common specialisation homotopy. Pointed
contractions give local contractions in larger neighbourhoods by compactness
of the interval. The open extension of the descending circles separates
this from the existence of a basis of simply connected open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample

namespace PointedContractions

variable {X : Type*} [TopologicalSpace X]

/-- In a space with totally ordered specialisations, choose the more generic point. -/
theorem of_hereditarilyConnected [HereditarilyConnectedSpace X] (x : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x} := by
  classical
  let f : X → X := fun y ↦ if x ⤳ y then x else y
  have hy (y : X) : f y ⤳ y := by
    unfold f
    split
    · assumption
    · exact specializes_refl _
  have hx (y : X) : f y ⤳ x := by
    unfold f
    split
    · exact specializes_refl _
    · exact (HereditarilyConnectedSpace.specializes_or_specializes x y).resolve_left
        (by assumption)
  have hc : Continuous f := by
    apply continuous_def.mpr
    intro U hU
    by_cases h : x ∈ U
    · rw [eq_univ_of_forall (fun y ↦ show y ∈ f ⁻¹' U from (hx y).mem_open hU h)]
      exact isOpen_univ
    · have he : f ⁻¹' U = U := by
        refine Subset.antisymm (fun y hfy ↦ ?_) (fun y h' ↦ (hy y).mem_open hU h')
        change (if x ⤳ y then x else y) ∈ U at hfy
        split at hfy
        · contradiction
        · exact hfy
      rwa [he]
  have hf : f x = x := by simp [f]
  exact (relative_of_specializes (f := ⟨f, hc⟩) (g := ContinuousMap.id X) x hy hf).symm.trans
    (relative_of_specializes x hx hf)

/-- Compactness of the time interval gives a neighbourhood contracting inside any given one. -/
theorem lc (h : ∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) :
    LocallyContractibleSpace X := by
  intro x U hu
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨H⟩ := h x
  have hsub : (univ : Set I) ×ˢ ({x} : Set X) ⊆ H ⁻¹' W := by
    rintro ⟨t, y⟩ ⟨-, hy⟩
    change y = x at hy
    subst y
    change H (t, x) ∈ W
    rw [H.eq_fst t (mem_singleton x)]
    exact hx
  obtain ⟨A, V, -, hv, ha, hxv, hAV⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton (ho.preimage H.continuous) hsub
  have hm (t : I) (y : X) (hy : y ∈ V) : H (t, y) ∈ U :=
    hw (hAV (show (t, y) ∈ A ×ˢ V from ⟨ha (mem_univ _), hy⟩))
  have hVU : V ⊆ U := fun y hy ↦ by simpa using hm 0 y hy
  refine ⟨V, hVU, hv.mem_nhds (hxv (mem_singleton x)), ⟨x, hw hx⟩, ⟨?_⟩⟩
  exact {
    toFun := fun z ↦ ⟨H (z.1, z.2.val), hm _ _ z.2.property⟩
    continuous_toFun := (H.continuous.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
    map_zero_left := fun y ↦ Subtype.ext (H.apply_zero y.val)
    map_one_left := fun y ↦ Subtype.ext (H.apply_one y.val) }

end PointedContractions

namespace OpenExtension

/-- The old space is open, and the whole extension is a contractible neighbourhood
of the new point. -/
theorem localSimple_iff {X : Type*} [TopologicalSpace X] :
    LocalHomotopy.LocalSimple (OpenExtension X) ↔ LocalHomotopy.LocalSimple X := by
  constructor
  · intro h x U hu
    obtain ⟨V, hv, ho, hsub, hs⟩ :=
      h (some x) _ (isOpenMap_some.image_mem_nhds hu)
    have he : some '' (some ⁻¹' V) = V :=
      image_preimage_eq_of_subset (hsub.trans (image_subset_range _ _))
    refine ⟨some ⁻¹' V, continuous_some.continuousAt.preimage_mem_nhds hv,
      ho.preimage continuous_some, ?_, ?_⟩
    · simpa using preimage_mono (f := some) hsub
    · apply (isEmbedding_some.homeomorphImage _).toHomotopyEquiv.simplyConnectedSpace_iff.mpr
      rwa [he]
  · intro h x U hu
    cases x with
    | point =>
      have : ContractibleSpace (OpenExtension X) := GapTransfers.contractibleSpace_openExtension
      rw [mem_nhds_point.mp hu]
      exact ⟨univ, Filter.univ_mem, isOpen_univ, subset_rfl,
        (Homeomorph.Set.univ _).toHomotopyEquiv.simplyConnectedSpace_iff.mpr inferInstance⟩
    | coe y =>
      obtain ⟨V, hv, ho, hsub, hs⟩ :=
        h y _ (continuous_some.continuousAt.preimage_mem_nhds hu)
      exact ⟨some '' V, isOpenMap_some.image_mem_nhds hv, isOpen_image_some ho,
        image_subset_iff.mpr hsub,
        (isEmbedding_some.homeomorphImage V).toHomotopyEquiv.simplyConnectedSpace_iff.mp hs⟩

end OpenExtension

namespace DescendingCircles

open Point PointedContractions OpenExtension

private noncomputable def cut (S : Set Point) (ho : IsOpen S) (f : C(Point, Point)) :
    C(OpenExtension Point, OpenExtension Point) := by
  classical
  let g : OpenExtension Point → OpenExtension Point :=
    OpenExtension.rec point (fun y ↦ if y ∈ S then OpenExtension.some (f y) else point)
  refine ⟨g, continuous_def.mpr ?_⟩
  intro U hU
  by_cases hp : point ∈ U
  · rw [eq_univ_of_isOpen_of_point_mem hU hp, preimage_univ]
    exact isOpen_univ
  refine OpenExtension.isOpen_iff.mpr ⟨?_, fun h ↦ (hp h).elim⟩
  have he : OpenExtension.some ⁻¹' (g ⁻¹' U) = S ∩ f ⁻¹' (OpenExtension.some ⁻¹' U) := by
    ext y
    change (if y ∈ S then OpenExtension.some (f y) else point) ∈ U ↔
      y ∈ S ∧ OpenExtension.some (f y) ∈ U
    split <;> simp_all
  rw [he]
  exact ho.inter (hU.1.preimage f.continuous)

private theorem cut_spec {S : Set Point} (ho : IsOpen S) {f g : C(Point, Point)}
    (h : ∀ y ∈ S, f y ⤳ g y) (z : OpenExtension Point) :
    cut S ho f z ⤳ cut S ho g z := by
  classical
  cases z with
  | point => exact specializes_refl _
  | coe y =>
    by_cases hy : y ∈ S
    · simpa [cut, OpenExtension.rec, hy] using some_specializes_some_iff.mpr (h y hy)
    · simp [cut, OpenExtension.rec, hy, specializes_refl]

private theorem to_cut {S : Set Point} (ho : IsOpen S) {f : C(Point, Point)}
    {g : C(OpenExtension Point, OpenExtension Point)}
    (h : ∀ y ∈ S, g y ⤳ OpenExtension.some (f y)) (z : OpenExtension Point) :
    g z ⤳ cut S ho f z := by
  classical
  cases z with
  | point => exact specializes_point _
  | coe y =>
    by_cases hy : y ∈ S
    · simpa [cut, OpenExtension.rec, hy] using h y hy
    · simpa [cut, OpenExtension.rec, hy] using specializes_point (g y)

private theorem pointed_p :
    HomotopicRel (ContinuousMap.id (OpenExtension Point))
      (ContinuousMap.const _ (OpenExtension.some p)) {OpenExtension.some p} := by
  let s := cut (tail 1) (tail_open 1) ⟨shift, shift_cont⟩
  let t := cut (tail 1) (tail_open 1) ⟨cross, cross_cont⟩
  let k := cut (tail 1) (tail_open 1) (ContinuousMap.const _ p)
  have hs : s p = p := by simp [s, cut, OpenExtension.rec, p_mem, shift]
  have ht : t p = p := by simp [t, cut, OpenExtension.rec, p_mem, cross]
  have hk : k p = p := by simp [k, cut, OpenExtension.rec, p_mem]
  refine (relative_of_specializes (g := s) _ ?_ hs.symm).trans
    ((relative_of_specializes (f := t) _ ?_ (ht.trans hs.symm)).symm.trans
      ((relative_of_specializes (g := k) _ ?_ (ht.trans hk.symm)).trans
        (relative_of_specializes _ ?_ hk.symm).symm))
  · apply to_cut
    intro y _
    exact some_specializes_some_iff.mpr (spec_iff.mpr (show rel (shift y) y by
      cases y <;> simp [shift, rel]))
  · exact cut_spec _ fun _ hy ↦ spec_iff.mpr (shift_cross (n := 0) hy)
  · exact cut_spec _ fun y _ ↦ spec_iff.mpr (show rel p (cross y) by cases y <;> trivial)
  · exact to_cut _ fun _ _ ↦ specializes_refl _

/-- Adding a focal point makes the local jumps into contractions at every point. -/
theorem pointed_openExtension (x : OpenExtension Point) :
    HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ x) {x} := by
  cases x with
  | point => exact relative_of_specializes _ specializes_point rfl
  | coe y =>
    by_cases hy : y = p
    · subst y
      exact pointed_p
    let S := {z | rel y z}
    have ho : IsOpen S := by
      refine ⟨fun _ hx _ h ↦ rel_trans hx h, fun hp ↦ ?_⟩
      cases y <;> contradiction
    let f := cut S ho (ContinuousMap.const _ y)
    have hf : f y = y := by simp [f, cut, OpenExtension.rec, S, rel_self]
    refine (relative_of_specializes (g := f) _ ?_ hf.symm).trans
      (relative_of_specializes _ ?_ hf.symm).symm
    · exact to_cut _ fun _ hz ↦ some_specializes_some_iff.mpr (spec_iff.mpr hz)
    · exact to_cut _ fun _ _ ↦ specializes_refl _

end DescendingCircles

end TopologyByExample
