/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctionsPatches
public import TopologyByExample.Spaces.BingFunctionsCompact
public import TopologyByExample.Theorems.CollectionwiseNormal
import Mathlib.Tactic.TypeStar

/-!
# Every map from a collectionwise normal space contracts

Expand the fibres over the principal evaluations and flatten them.
An arbitrary system of neighbourhoods bounds the size of the patches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A X : Type*} [TopologicalSpace X] [CollectionwiseNormalSpace X]

open scoped unitInterval

omit [CollectionwiseNormalSpace X] in
private theorem discrete_fibres (f : C(X, Space A)) :
    IsDiscreteFamily (fun a ↦ f ⁻¹' {point a}) := by
  apply isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
  · intro a b h
    exact disjoint_left.mpr fun _ ha hb ↦
      h (point_injective ((mem_singleton_iff.mp ha).symm.trans (mem_singleton_iff.mp hb)))
  · intro J
    have he : (⋃ a ∈ J, f ⁻¹' {point a}) = f ⁻¹' (point '' J) := by
      ext x
      simp [eq_comm]
    rw [he]
    exact (isClosed_of_subset_discrete_closed (image_subset_range _ _)
      isDiscrete_points isClosed_points).preimage f.continuous

/-- Given a neighbourhood of every point of the source, deform the map
by segments from the value at a point to a value at some point whose
neighbourhood contains it. The end map is continuous in the uniform topology. -/
theorem flatten_all (f : C(X, Space A)) (V : X → Set X) (ho : ∀ x, IsOpen (V x))
    (hm : ∀ x, x ∈ V x) :
    ∃ H : C(I × X, Space A), (∀ x, H (0, x) = f x) ∧
      (Continuous fun y ↦ (H (1, y)).val) ∧
      ∀ t x, ∃ y, x ∈ V y ∧ ∃ u, H (t, x) = segment u (f x) (f y) := by
  obtain ⟨W, hw, hs, hd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun a ↦ f ⁻¹' {point a}) (fun _ ↦ isClosed_singleton.preimage f.continuous)
    (discrete_fibres f)
  let U (a : ↥(univ : Set A)) := W a.val ∩ ⋃ y ∈ f ⁻¹' {point a.val}, V y
  have hu (a) : IsOpen (U a) :=
    (hw _).inter (isOpen_biUnion fun y _ ↦ ho y)
  have hd' : Pairwise fun a b ↦ Disjoint (U a) (U b) :=
    fun _ _ hn ↦ (hd (mt Subtype.ext hn)).mono inter_subset_left inter_subset_left
  have hf (a : ↥(univ : Set A)) (x) (h : f x = point a.val) : x ∈ U a :=
    ⟨hs _ h, mem_iUnion₂.mpr ⟨x, h, hm x⟩⟩
  have he (a) (x) (hx : x ∈ U a) (hp : f x ∈ range point) : f x = point a.val := by
    obtain ⟨b, hb⟩ := hp
    have h : a.val = b := by_contra fun hn ↦ disjoint_left.mp (hd hn) hx.1 (hs b hb.symm)
    exact hb.symm.trans (congrArg point h.symm)
  obtain ⟨H, h₀, -, hc, hq⟩ := flatten f univ U hu hd' hf he
  refine ⟨H, h₀, continuous_iff_continuousAt.mpr fun x ↦ hc x (by rw [image_univ]; exact em _),
    fun t x ↦ ?_⟩
  rcases hq t x with h | ⟨a, ha, u, heq⟩
  · exact ⟨x, hm x, 0, h.trans (segment_zero _ _).symm⟩
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp ha.2
  exact ⟨y, hx, u, by rw [show f y = point a.val from hy]; exact heq⟩

/-- Every map from a collectionwise normal space to a finite-range
function space is nullhomotopic. -/
theorem null_of_collectionwiseNormal (f : C(X, Space A)) : f.Nullhomotopic := by
  obtain ⟨H, h₀, hc, -⟩ := flatten_all f (fun _ ↦ univ) (fun _ ↦ isOpen_univ) (fun _ ↦ trivial)
  let g : C(X, Space A) :=
    ⟨fun x ↦ H (1, x), H.continuous.comp (continuous_const.prodMk continuous_id)⟩
  have hh : f.Homotopic g :=
    ⟨{ toContinuousMap := H, map_zero_left := h₀, map_one_left := fun _ ↦ rfl }⟩
  obtain ⟨z, hz⟩ := null_of_val g hc
  exact ⟨z, hh.trans hz⟩

end TopologyByExample.BingFunctions
