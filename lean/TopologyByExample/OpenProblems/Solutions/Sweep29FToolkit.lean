/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# Transfer lemmas for sums and products used in the Polish spaces rows of this sweep

Short general facts about topological sums and binary products, used to exhibit witnesses for
open rows of the Polish spaces study:

* local connectedness of a sum, and its failure in a sum or a product with a factor that is not
  locally connected;
* total path-disconnectedness of sums and products;
* local compactness of a sum; failure of total disconnectedness and compactness in a sum
  with a summand failing them;
* failure of countable-dimensionality for separable metrizable spaces that are not weakly
  infinite-dimensional (the Hilbert cube and `ℝ^ℕ`);
* if `X × D` admits a topological group structure, with `X` connected and nonempty and `D`
  discrete, then so does `X` (the identity component is a copy of `X`).

All are short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep29FToolkit

open TopologyByExample TopologyByExample.PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Dimension -/

/-- A second-countable completely normal space that is not weakly infinite-dimensional is not
countable-dimensional. -/
theorem not_countableDimensional_of_not_weaklyInfiniteDimensional [SecondCountableTopology X]
    [CompletelyNormalSpace X] (h : ¬WeaklyInfiniteDimensionalSpace X) :
    ¬CountableDimensionalSpace X := fun _ ↦
  h countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- The Hilbert cube is not countable-dimensional. -/
theorem hilbertCube_not_countableDimensional :
    ¬CountableDimensionalSpace (ℕ → unitInterval) :=
  not_countableDimensional_of_not_weaklyInfiniteDimensional
    not_weaklyInfiniteDimensionalSpace_hilbertCube

/-- The countable power `ℝ^ℕ` is not countable-dimensional. -/
theorem realPower_not_countableDimensional : ¬CountableDimensionalSpace (ℕ → ℝ) :=
  not_countableDimensional_of_not_weaklyInfiniteDimensional
    not_weaklyInfiniteDimensionalSpace_realPower

/-! ### Local connectedness -/

/-- A sum of locally connected spaces is locally connected. -/
theorem locallyConnected_sum [LocallyConnectedSpace X] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X ⊕ Y) := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  rintro (x | y) U hU
  · obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      inferInstance x (Sum.inl ⁻¹' U) (continuous_inl.continuousAt.preimage_mem_nhds hU)
    exact ⟨Sum.inl '' V, by simpa using hVU, isOpenMap_inl _ hVo, ⟨x, hxV, rfl⟩,
      hVc.image _ continuous_inl.continuousOn⟩
  · obtain ⟨V, hVU, hVo, hyV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      inferInstance y (Sum.inr ⁻¹' U) (continuous_inr.continuousAt.preimage_mem_nhds hU)
    exact ⟨Sum.inr '' V, by simpa using hVU, isOpenMap_inr _ hVo, ⟨y, hyV, rfl⟩,
      hVc.image _ continuous_inr.continuousOn⟩

/-- A sum with a left summand that is not locally connected is not locally connected. -/
theorem not_locallyConnected_sum_left (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (X ⊕ Y) := fun _ ↦
  h (IsOpenEmbedding.inl : IsOpenEmbedding (Sum.inl : X → X ⊕ Y)).locallyConnectedSpace

/-- A sum with a right summand that is not locally connected is not locally connected. -/
theorem not_locallyConnected_sum_right (h : ¬LocallyConnectedSpace Y) :
    ¬LocallyConnectedSpace (X ⊕ Y) := fun _ ↦
  h (IsOpenEmbedding.inr : IsOpenEmbedding (Sum.inr : Y → X ⊕ Y)).locallyConnectedSpace

/-- A factor of a locally connected product with a nonempty other factor is locally connected
(the projection is open). -/
theorem locallyConnected_of_prod_left [Nonempty Y] [LocallyConnectedSpace (X × Y)] :
    LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
    inferInstance (x, y) (U ×ˢ univ) (prod_mem_nhds hU Filter.univ_mem)
  refine ⟨Prod.fst '' V, ?_, isOpenMap_fst _ hVo, ⟨_, hxV, rfl⟩,
    hVc.image _ continuous_fst.continuousOn⟩
  rintro _ ⟨p, hp, rfl⟩
  exact (hVU hp).1

/-- A product with a left factor that is not locally connected (and a nonempty right factor) is
not locally connected. -/
theorem not_locallyConnected_prod_left [Nonempty Y] (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (X × Y) := fun _ ↦ h (locallyConnected_of_prod_left (Y := Y))

/-- A product with a right factor that is not locally connected (and a nonempty left factor) is
not locally connected. -/
theorem not_locallyConnected_prod_right [Nonempty X] (h : ¬LocallyConnectedSpace Y) :
    ¬LocallyConnectedSpace (X × Y) := fun _ ↦ by
  have _ : LocallyConnectedSpace (Y × X) :=
    (Homeomorph.prodComm X Y).symm.isOpenEmbedding.locallyConnectedSpace
  exact h (locallyConnected_of_prod_left (Y := X))

/-! ### Total path-disconnectedness -/

/-- A sum of totally path-disconnected spaces is totally path-disconnected. -/
theorem totallyPathDisconnected_sum [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (X ⊕ Y) := by
  refine ⟨fun a b ⟨γ⟩ ↦ ?_⟩
  have hconst : ∀ t, (γ t).isLeft = (γ 0).isLeft := fun t ↦
    (continuous_isLeft.comp γ.continuous).isConst_of_preconnectedSpace.eq t 0
  have hb := hconst 1
  simp only [Path.source, Path.target] at hb
  rcases a with x | y <;> rcases b with x' | y'
  · let φ : X ⊕ Y → X := Sum.elim id fun _ ↦ x
    have hφ : Continuous φ := continuous_id.sumElim continuous_const
    have := TotallyPathDisconnectedSpace.eq_of_joined x x' ⟨(γ.map hφ).cast rfl rfl⟩
    rw [this]
  · simp at hb
  · simp at hb
  · let φ : X ⊕ Y → Y := Sum.elim (fun _ ↦ y) id
    have hφ : Continuous φ := continuous_const.sumElim continuous_id
    have := TotallyPathDisconnectedSpace.eq_of_joined y y' ⟨(γ.map hφ).cast rfl rfl⟩
    rw [this]

/-- A product of totally path-disconnected spaces is totally path-disconnected. -/
theorem totallyPathDisconnected_prod [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (X × Y) := by
  refine ⟨fun a b ⟨γ⟩ ↦ Prod.ext ?_ ?_⟩
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨γ.map continuous_fst⟩
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨γ.map continuous_snd⟩

/-! ### Disconnectedness and compactness of summands -/

/-- A sum with a left summand that is not totally disconnected is not totally disconnected. -/
theorem not_totallyDisconnected_sum_left (h : ¬TotallyDisconnectedSpace X) :
    ¬TotallyDisconnectedSpace (X ⊕ Y) := fun _ ↦
  h ⟨(IsEmbedding.inl : IsEmbedding (Sum.inl : X → X ⊕ Y)).isTotallyDisconnected
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

/-- A sum with a right summand that is not totally disconnected is not totally disconnected. -/
theorem not_totallyDisconnected_sum_right (h : ¬TotallyDisconnectedSpace Y) :
    ¬TotallyDisconnectedSpace (X ⊕ Y) := fun _ ↦
  h ⟨(IsEmbedding.inr : IsEmbedding (Sum.inr : Y → X ⊕ Y)).isTotallyDisconnected
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

/-- A sum of locally compact spaces is locally compact. -/
theorem locallyCompact_sum [LocallyCompactSpace X] [LocallyCompactSpace Y] :
    LocallyCompactSpace (X ⊕ Y) := by
  refine ⟨?_⟩
  rintro (x | y) n hn
  · obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds x (Sum.inl ⁻¹' n)
      (continuous_inl.continuousAt.preimage_mem_nhds hn)
    exact ⟨Sum.inl '' s, isOpenMap_inl.image_mem_nhds hs, by simpa using hsn,
      hsc.image continuous_inl⟩
  · obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds y (Sum.inr ⁻¹' n)
      (continuous_inr.continuousAt.preimage_mem_nhds hn)
    exact ⟨Sum.inr '' s, isOpenMap_inr.image_mem_nhds hs, by simpa using hsn,
      hsc.image continuous_inr⟩

/-- A sum with a left summand that is not compact is not compact. -/
theorem not_compact_sum_left (h : ¬CompactSpace X) : ¬CompactSpace (X ⊕ Y) := fun _ ↦
  h (IsClosedEmbedding.inl : IsClosedEmbedding (Sum.inl : X → X ⊕ Y)).compactSpace

/-- A sum with a right summand that is not compact is not compact. -/
theorem not_compact_sum_right (h : ¬CompactSpace Y) : ¬CompactSpace (X ⊕ Y) := fun _ ↦
  h (IsClosedEmbedding.inr : IsClosedEmbedding (Sum.inr : Y → X ⊕ Y)).compactSpace

/-- A product with a nonempty left factor and a noncompact right factor is not compact. -/
theorem not_compact_prod_right [Nonempty X] (h : ¬CompactSpace Y) : ¬CompactSpace (X × Y) :=
  fun _ ↦ h ⟨by simpa using (isCompact_univ (X := X × Y)).image continuous_snd⟩

/-- A product with a left factor that is not preconnected (and a nonempty right factor) is not
preconnected. -/
theorem not_preconnected_prod_left [Nonempty Y] (h : ¬PreconnectedSpace X) :
    ¬PreconnectedSpace (X × Y) := fun hp ↦
  h ⟨by simpa using (isPreconnected_univ (α := X × Y)).image _ continuous_fst.continuousOn⟩

/-- A product with a right factor that is not preconnected (and a nonempty left factor) is not
preconnected. -/
theorem not_preconnected_prod_right [Nonempty X] (h : ¬PreconnectedSpace Y) :
    ¬PreconnectedSpace (X × Y) := fun hp ↦
  h ⟨by simpa using (isPreconnected_univ (α := X × Y)).image _ continuous_snd.continuousOn⟩

/-! ### Group structures on products with a discrete factor -/

/-- If `X × D` admits a topological group structure, where `X` is preconnected and nonempty and
`D` is discrete, then `X` admits one: the connected component of the identity is a closed
subgroup homeomorphic to `X`. -/
theorem admitsTopologicalGroupStructure_of_prod_discrete {D : Type*} [TopologicalSpace D]
    [DiscreteTopology D] [PreconnectedSpace X] [AdmitsTopologicalGroupStructure (X × D)] :
    AdmitsTopologicalGroupStructure X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X × D)
  let _ : Group (X × D) := g
  let H := Subgroup.connectedComponentOfOne (X × D)
  set d₀ : D := (1 : X × D).2
  have hslice : connectedComponent (1 : X × D) = (Prod.snd ⁻¹' {d₀} : Set (X × D)) := by
    apply Subset.antisymm
    · exact (isClopen_discrete {d₀}).preimage continuous_snd |>.connectedComponent_subset rfl
    · intro p hp
      have hpre : IsPreconnected (range fun x : X ↦ (x, d₀)) :=
        isPreconnected_range (continuous_id.prodMk continuous_const)
      have h1 : ((1 : X × D).1, d₀) = (1 : X × D) := rfl
      have hsub := hpre.subset_connectedComponent (x := (1 : X × D)) ⟨_, h1⟩
      have : p = (p.1, d₀) := Prod.ext rfl hp
      exact hsub ⟨p.1, this.symm⟩
  have hmem : ∀ x : X, (x, d₀) ∈ H := fun x ↦ by
    change (x, d₀) ∈ connectedComponent (1 : X × D)
    rw [hslice]
    rfl
  let e : X ≃ₜ H :=
    { toFun := fun x ↦ ⟨(x, d₀), hmem x⟩
      invFun := fun p ↦ p.val.1
      left_inv := fun x ↦ rfl
      right_inv := fun p ↦ by
        have hp : p.val.2 = d₀ := by
          have : p.val ∈ connectedComponent (1 : X × D) := p.property
          rw [hslice] at this
          exact this
        exact Subtype.ext (Prod.ext rfl hp.symm)
      continuous_toFun := (continuous_id.prodMk continuous_const).subtype_mk _
      continuous_invFun := continuous_fst.comp continuous_subtypeVal }
  have _ : AdmitsTopologicalGroupStructure H := ⟨⟨inferInstance, inferInstance⟩⟩
  exact Homeomorph.admitsTopologicalGroupStructure_of_homeomorph e.symm

end TopologyByExample.OpenProblems.Solutions.Sweep29FToolkit
