/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Algebra.Group.ContinuousDiv

/-!
# Translates of connected sets in groups with a countable dispersion set

If a set meets every left translate of a nontrivial connected set, its
elements index a cover by translates of the inverse set. A countable
dispersion set does this simultaneously for every such connected set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DispersionGroups

variable {X : Type*} [TopologicalSpace X]

/-- The translates of the inverse set indexed by a dispersion set cover the group. -/
theorem cover [Group X] [IsTopologicalGroup X] {D K : Set X}
    (hd : IsTotallyDisconnected Dᶜ) (hc : IsPreconnected K) (hn : ¬ K.Subsingleton) :
    (⋃ d : D, Homeomorph.divLeft d.val '' K) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  have hi : ¬ ((x * ·) '' K) ⊆ Dᶜ := by
    intro hs
    have ht := hd _ hs (hc.image _ (continuous_const.mul continuous_id).continuousOn)
    exact hn fun _ ha _ hb ↦ mul_left_cancel (ht (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  obtain ⟨_, ⟨y, hy, rfl⟩, h⟩ := not_subset.mp hi
  exact mem_iUnion.mpr ⟨⟨x * y, not_not.mp h⟩, y, hy, mul_div_cancel_right x y⟩

variable [h : AdmitsTopologicalGroupStructure X] [hd : HasCountableDispersionSet X]

/-- A single nondegenerate compact connected subset gives a countable compact cover. -/
theorem sigmaCompact (hp : ¬ PunctiformSpace X) : SigmaCompactSpace X := by
  obtain ⟨g, hg⟩ := h.out
  obtain ⟨D, hc, ht⟩ := hd.exists_set
  have : Countable D := hc
  by_contra hn
  refine hp ⟨fun K hk hK ↦ ?_⟩
  by_contra hs
  apply hn
  rw [← isSigmaCompact_univ_iff, ← cover ht hK hs]
  exact isSigmaCompact_iUnion_of_isCompact _ fun d ↦
    hk.image (Homeomorph.divLeft d.val).continuous

/-- A nonconstant path gives a countable network without a separation axiom. -/
theorem network (hp : ¬ TotallyPathDisconnectedSpace X) : CountableNetwork X := by
  obtain ⟨g, hg⟩ := h.out
  obtain ⟨D, hc, ht⟩ := hd.exists_set
  have : Countable D := hc
  by_contra hn
  refine hp ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ⟩ := hxy
  by_contra hne
  have hr : ¬ (range γ).Subsingleton :=
    fun hs ↦ hne (hs ⟨0, γ.source⟩ ⟨1, γ.target⟩)
  have he := cover ht (isPreconnected_range γ.continuous) hr
  let f (d : D) := Homeomorph.divLeft d.val ∘ γ
  obtain ⟨B, hb, -, hb'⟩ := exists_countable_basis unitInterval
  refine hn ⟨⋃ d : D, (f d '' ·) '' B, countable_iUnion fun _ ↦ hb.image _, ?_⟩
  intro z U ho hz
  obtain ⟨d, t', ⟨t, rfl⟩, rfl⟩ := mem_iUnion.mp (he.ge (mem_univ z))
  have hf : Continuous (f d) := (Homeomorph.divLeft d.val).continuous.comp γ.continuous
  obtain ⟨V, hv, htV, hvU⟩ := hb'.exists_subset_of_mem_open
    (show t ∈ f d ⁻¹' U from hz) (ho.preimage hf)
  exact ⟨_, mem_iUnion.mpr ⟨d, V, hv, rfl⟩, mem_image_of_mem _ htV, image_subset_iff.mpr hvU⟩

/-- When the group is of second category and not totally disconnected, its
components are open. -/
theorem openComponents (hm : ¬ IsMeagre (univ : Set X)) (ht : ¬ TotallyDisconnectedSpace X) :
    LocalHomotopy.OpenComponents X := by
  obtain ⟨g, hg⟩ := h.out
  obtain ⟨D, hc, hd'⟩ := hd.exists_set
  have : Countable D := hc
  by_contra hn
  refine ht ⟨fun K _ hk a ha b hb ↦ ?_⟩
  by_contra hne
  let S := connectedComponent a
  have hs : ¬ S.Subsingleton :=
    fun h ↦ hne (h mem_connectedComponent (hk.subset_connectedComponent ha hb))
  have hu := cover hd' isPreconnected_connectedComponent hs
  apply hm
  rw [← hu]
  apply isMeagre_iUnion
  intro d
  apply IsNowhereDense.isMeagre
  have hcl := (Homeomorph.divLeft d.val).isClosedMap _ (isClosed_connectedComponent (x := a))
  rw [IsNowhereDense, hcl.closure_eq]
  apply eq_empty_of_forall_notMem
  intro z hz
  apply hn
  intro x
  let e := Homeomorph.mulLeft (x / z)
  have he : e z = x := div_mul_cancel x z
  rw [← he]
  exact ⟨_, e.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hz),
    (isConnected_connectedComponent.image _
      (Homeomorph.divLeft d.val).continuous.continuousOn).image _ e.continuous.continuousOn⟩

end TopologyByExample.DispersionGroups
