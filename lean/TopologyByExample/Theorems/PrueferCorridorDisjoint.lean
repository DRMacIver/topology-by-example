/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferCorridorMotion
public import Mathlib.Topology.LocallyFinite

/-!
# Simultaneous motions in disjoint locally finite supports

Homeomorphisms supported on a locally finite family of closed sets can be
performed simultaneously when the supports lie in pairwise disjoint open sets.
The resulting homeomorphism agrees with each local motion and fixes everything
outside their supports. This allows compact fibre envelopes to be moved into
the original strip without a countable composition or convergence assumption.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {ι : Type*} [TopologicalSpace Y]

/-- Apply the motion belonging to the unique open piece containing the point, if there is one. -/
def disjointMotionMap (U : ι → Set Y) (h : ι → Y ≃ₜ Y) (x : Y) : Y := by
  classical
  exact if hx : ∃ i, x ∈ U i then h hx.choose x else x

/-- On each disjoint piece, the simultaneous map agrees with its prescribed motion. -/
theorem disjointMotionMap_apply_mem {U : ι → Set Y}
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j)) (h : ι → Y ≃ₜ Y)
    {i : ι} {x : Y} (hx : x ∈ U i) : disjointMotionMap U h x = h i x := by
  classical
  have hex : ∃ j, x ∈ U j := ⟨i, hx⟩
  have hi : hex.choose = i := by
    by_contra hne
    exact (Set.disjoint_left.1 (hdis hne)) hex.choose_spec hx
  simp only [disjointMotionMap, dite_eq_left hex, hi]

/-- A point outside every piece is fixed. -/
theorem disjointMotionMap_apply_notMem (U : ι → Set Y) (h : ι → Y ≃ₜ Y)
    {x : Y} (hx : ∀ i, x ∉ U i) : disjointMotionMap U h x = x := by
  classical
  simp only [disjointMotionMap, show ¬(∃ i, x ∈ U i) from fun ⟨i, hi⟩ ↦ hx i hi,
    dite_false]

/-- Outside every closed support, the simultaneous map is the identity. -/
theorem disjointMotionMap_eq_of_notMem (U K : ι → Set Y) (h : ι → Y ≃ₜ Y)
    (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) {x : Y} (hx : ∀ i, x ∉ K i) :
    disjointMotionMap U h x = x := by
  classical
  unfold disjointMotionMap
  split_ifs with hex
  · exact hfix hex.choose (hx hex.choose)
  · rfl

/-- The simultaneous map is continuous, including at points outside all open pieces. -/
theorem continuous_disjointMotionMap {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) :
    Continuous (disjointMotionMap U h) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : ∃ i, x ∈ U i
  · obtain ⟨i, hxi⟩ := hx
    apply (h i).continuous.continuousAt.congr_of_eventuallyEq
    filter_upwards [(hU i).mem_nhds hxi] with y hy
    exact disjointMotionMap_apply_mem hdis h hy
  · have hxK : x ∈ (⋃ i, K i)ᶜ := by
      intro hxK
      obtain ⟨i, hi⟩ := mem_iUnion.mp hxK
      exact hx ⟨i, hKU i hi⟩
    apply continuousAt_id.congr_of_eventuallyEq
    filter_upwards [(hlocal.isClosed_iUnion hK).isOpen_compl.mem_nhds hxK] with y hy
    exact disjointMotionMap_eq_of_notMem U K h hfix
      (fun i hi ↦ hy (mem_iUnion.mpr ⟨i, hi⟩))

/-- Fixing the complement of a closed support is preserved by inversion. -/
theorem symm_eqOn_compl {K : Set Y} (h : Y ≃ₜ Y) (hfix : EqOn h id Kᶜ) :
    EqOn h.symm id Kᶜ := by
  intro x hx
  apply h.injective
  simpa only [h.apply_symm_apply, id_eq] using (hfix hx).symm

/-- Simultaneously performing the inverse motions reverses the simultaneous map. -/
theorem disjointMotionMap_leftInverse {U K : ι → Set Y}
    (hKU : ∀ i, K i ⊆ U i) (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) :
    Function.LeftInverse (disjointMotionMap U fun i ↦ (h i).symm) (disjointMotionMap U h) := by
  intro x
  by_cases hx : ∃ i, x ∈ U i
  · obtain ⟨i, hxi⟩ := hx
    have hfixU : EqOn (h i) id (U i)ᶜ := fun y hy ↦ hfix i (fun hyK ↦ hy (hKU i hyK))
    have himage := BrownMonotone.image_eq_self_of_eqOn_compl (h i) hfixU
    have hmem : h i x ∈ U i := himage ▸ mem_image_of_mem (h i) hxi
    rw [disjointMotionMap_apply_mem hdis h hxi,
      disjointMotionMap_apply_mem hdis (fun i ↦ (h i).symm) hmem]
    exact (h i).symm_apply_apply x
  · have hnot : ∀ i, x ∉ U i := fun i hi ↦ hx ⟨i, hi⟩
    rw [disjointMotionMap_apply_notMem U h hnot,
      disjointMotionMap_apply_notMem U (fun i ↦ (h i).symm) hnot]

/-- Simultaneous homeomorphisms on disjoint open pieces with locally finite closed supports. -/
def disjointMotion {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ) : Y ≃ₜ Y where
  toFun := disjointMotionMap U h
  invFun := disjointMotionMap U fun i ↦ (h i).symm
  left_inv := disjointMotionMap_leftInverse hKU hdis h hfix
  right_inv := disjointMotionMap_leftInverse hKU hdis (fun i ↦ (h i).symm)
    (fun i ↦ symm_eqOn_compl (h i) (hfix i))
  continuous_toFun := continuous_disjointMotionMap hU hK hKU hlocal hdis h hfix
  continuous_invFun := continuous_disjointMotionMap hU hK hKU hlocal hdis
    (fun i ↦ (h i).symm) (fun i ↦ symm_eqOn_compl (h i) (hfix i))

/-- The glued homeomorphism retains every prescribed local motion. -/
theorem disjointMotion_apply_mem {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ)
    {i : ι} {x : Y} (hx : x ∈ U i) :
    disjointMotion hU hK hKU hlocal hdis h hfix x = h i x :=
  disjointMotionMap_apply_mem hdis h hx

/-- The glued homeomorphism fixes the complement of the union of its closed supports. -/
theorem disjointMotion_eq_of_notMem {U K : ι → Set Y}
    (hU : ∀ i, IsOpen (U i)) (hK : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) (hlocal : LocallyFinite K)
    (hdis : Pairwise fun i j ↦ Disjoint (U i) (U j))
    (h : ι → Y ≃ₜ Y) (hfix : ∀ i, EqOn (h i) id (K i)ᶜ)
    {x : Y} (hx : ∀ i, x ∉ K i) :
    disjointMotion hU hK hKU hlocal hdis h hfix x = x :=
  disjointMotionMap_eq_of_notMem U K h hfix hx

end TopologyByExample.PrueferAttachment
