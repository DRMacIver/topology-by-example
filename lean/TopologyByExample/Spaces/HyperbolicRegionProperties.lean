/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.SparseTwin022

/-!
# `TopologyByExample.Spaces.HyperbolicRegionProperties`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.HyperbolicRegion
section _Consolidated_001

/-!
# The closed hyperbolic region

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- The closed region bounded by the two branches of the hyperbola `xy = 1`. -/
def hyperbolicRegionSet : Set (ℝ × ℝ) := {p | 1 ≤ p.1 * p.2}

/-- The hyperbolic region with its Euclidean subspace topology. -/
abbrev HyperbolicRegion := ↥hyperbolicRegionSet

namespace HyperbolicRegion

/-- The region is closed in the plane. -/
theorem isClosed_set : IsClosed hyperbolicRegionSet :=
  isClosed_le continuous_const (continuous_fst.mul continuous_snd)

/-- The region is locally compact. -/
instance : LocallyCompactSpace HyperbolicRegion := isClosed_set.locallyCompactSpace

/-- The first coordinate of a point of the region cannot vanish. -/
theorem fst_ne_zero (p : HyperbolicRegion) : p.val.1 ≠ 0 := by
  intro h
  have hp := p.property
  change 1 ≤ p.val.1 * p.val.2 at hp
  rw [h, zero_mul] at hp
  norm_num at hp

/-- Multiplying the second coordinate by the first straightens the hyperbolic boundary. -/
def productHomeomorph : HyperbolicRegion ≃ₜ ({x : ℝ | x ≠ 0} × Ici (1 : ℝ)) where
  toFun p := (⟨p.val.1, fst_ne_zero p⟩, ⟨p.val.1 * p.val.2, p.property⟩)
  invFun p := ⟨(p.1.val, p.2.val / p.1.val), by
    change 1 ≤ p.1.val * (p.2.val / p.1.val)
    rw [mul_div_cancel₀ _ p.1.property]
    exact p.2.property⟩
  left_inv p := by
    apply Subtype.ext
    apply Prod.ext
    · rfl
    · exact mul_div_cancel_left₀ _ (fst_ne_zero p)
  right_inv p := by
    apply Prod.ext
    · rfl
    · apply Subtype.ext
      exact mul_div_cancel₀ _ p.1.property
  continuous_toFun := ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
    (((continuous_fst.comp continuous_subtypeVal).mul
      (continuous_snd.comp continuous_subtypeVal)).subtype_mk _)
  continuous_invFun :=
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      ((continuous_subtypeVal.comp continuous_snd).div
        (continuous_subtypeVal.comp continuous_fst) (fun p ↦ p.1.property))).subtype_mk
        (fun p ↦ by
          change 1 ≤ p.1.val * (p.2.val / p.1.val)
          rw [mul_div_cancel₀ _ p.1.property]
          exact p.2.property)

/-- The region has locally arc-connected neighbourhoods. -/
instance : LocallyInjectivelyPathConnectedSpace HyperbolicRegion := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  let : LocallyInjectivelyPathConnectedSpace {x : ℝ | x ≠ 0} :=
    locallyInjectivelyPathConnectedSpace_open isOpen_compl_singleton
  let : LocallyInjectivelyPathConnectedSpace (Ici (1 : ℝ)) :=
    locallyInjectivelyPathConnectedSpace_of_convex (convex_Ici 1)
  exact (Homeomorph.locallyInjectivelyPathConnectedSpace_iff productHomeomorph).mpr inferInstance

/-- The first projection of the region is the punctured real line. -/
theorem image_fst : Prod.fst '' hyperbolicRegionSet = ({0}ᶜ : Set ℝ) := by
  ext x
  constructor
  · rintro ⟨p, hp, rfl⟩
    exact fst_ne_zero ⟨p, hp⟩
  · intro hx
    refine ⟨(x, 1 / x), ?_, rfl⟩
    change 1 ≤ x * (1 / x)
    rw [mul_one_div_cancel hx]

/-- The image of this closed set under the first projection is not closed. -/
theorem not_isClosed_image_fst : ¬ IsClosed (Prod.fst '' hyperbolicRegionSet) := by
  rw [image_fst, isClosed_compl_iff]
  exact not_isOpen_singleton (0 : ℝ)

/-- The projection from the Euclidean plane is not a closed map. -/
theorem not_isClosedMap_fst : ¬ IsClosedMap (Prod.fst : ℝ × ℝ → ℝ) :=
  fun h ↦ not_isClosed_image_fst (h hyperbolicRegionSet isClosed_set)

/-- The region is not compact. -/
theorem not_compactSpace : ¬ CompactSpace HyperbolicRegion := by
  intro h
  apply not_isClosed_image_fst
  have hc := (isCompact_range (continuous_fst.comp
    (continuous_subtypeVal : Continuous (Subtype.val : HyperbolicRegion → ℝ × ℝ)))).isClosed
  have he : range (fun p : HyperbolicRegion ↦ p.val.1) = Prod.fst '' hyperbolicRegionSet := by
    ext x
    constructor
    · rintro ⟨p, rfl⟩; exact ⟨p.val, p.property, rfl⟩
    · rintro ⟨p, hp, rfl⟩; exact ⟨⟨p, hp⟩, rfl⟩
  change IsClosed (range (fun p : HyperbolicRegion ↦ p.val.1)) at hc
  rwa [he] at hc

end HyperbolicRegion
end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.HyperbolicRegionProperties
section _Consolidated_002

/-!
# Separation and cardinality of the hyperbolic region

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.HyperbolicRegion

/-- The vertical ray above `(1,1)` lies in the region. -/
def verticalRay : Ici (1 : ℝ) → HyperbolicRegion :=
  fun t ↦ ⟨(1, t.val), by
    change 1 ≤ 1 * t.val
    simpa only [one_mul, mem_Ici] using t.property⟩

/-- The vertical ray is injective. -/
theorem verticalRay_injective : Function.Injective verticalRay := by
  intro s t h
  apply Subtype.ext
  exact congrArg (fun p : HyperbolicRegion ↦ p.val.2) h

/-- The region is nonempty. -/
instance : Nonempty HyperbolicRegion := ⟨verticalRay ⟨1, le_rfl⟩⟩

/-- The region has at least two points. -/
instance : Nontrivial HyperbolicRegion := by
  let : Nontrivial (Ici (1 : ℝ)) := ⟨⟨⟨1, le_rfl⟩, ⟨2, by norm_num⟩, by
    intro h
    have := congrArg Subtype.val h
    norm_num at this⟩⟩
  exact verticalRay_injective.nontrivial

/-- The two hyperbolic branches form a disconnected space. -/
theorem not_preconnectedSpace : ¬ PreconnectedSpace HyperbolicRegion := by
  intro h
  have hp := (isPreconnected_iff_preconnectedSpace.mpr h).image Prod.fst
    continuous_fst.continuousOn
  rw [image_fst] at hp
  have hz := hp.Icc_subset (show (-1 : ℝ) ∈ ({0}ᶜ : Set ℝ) by norm_num)
    (show (1 : ℝ) ∈ ({0}ᶜ : Set ℝ) by norm_num)
    (show (0 : ℝ) ∈ Icc (-1) 1 by constructor <;> norm_num)
  exact hz rfl

/-- No point of the region is isolated. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint HyperbolicRegion := by
  intro h
  have ht := (Homeomorph.hasIsolatedPoint_iff productHomeomorph).mp h
  obtain ⟨p, hp⟩ := ht.exists_isOpen_singleton
  let : Nontrivial (Ici (1 : ℝ)) := ⟨⟨⟨1, le_rfl⟩, ⟨2, by norm_num⟩, by
    intro he
    have := congrArg Subtype.val he
    norm_num at this⟩⟩
  let : ConnectedSpace (Ici (1 : ℝ)) := isConnected_iff_connectedSpace.mp isConnected_Ici
  have hsing : IsOpen ({p.2} : Set (Ici (1 : ℝ))) := by
    convert hp.preimage (continuous_const.prodMk continuous_id :
      Continuous (fun t : Ici (1 : ℝ) ↦ (p.1, t))) using 1
    ext t
    change t = p.2 ↔ (p.1, t) = p
    exact ⟨fun he ↦ by rw [he], fun he ↦ congrArg Prod.snd he⟩
  exact not_isOpen_singleton p.2 hsing

/-- The region has cardinality continuum. -/
theorem cardinalityContinuum : CardinalityContinuum HyperbolicRegion := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  simpa only [mk_Ici_real] using mk_le_of_injective verticalRay_injective

end TopologyByExample.HyperbolicRegion

end
end _Consolidated_002
