/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle026
public import TopologyByExample.Spaces.RigidContinuumCube.Connected
public import TopologyByExample.Spaces.SigmaProductCantorCube
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.FixedPointProducts
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.LeafBundle017
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.UniversalSpaces
import Mathlib.Data.Finset.Sum

/-!
# Universal powers as ambient spaces

Each evaluation embedding into a power can be made nowhere dense by adding countably
many coordinates with a fixed closed value. We record the properties of that same
ambient space alongside the resulting embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SubspaceExperiment

universe u

/-- Fixing a closed value on infinitely many new coordinates gives a nowhere dense
copy of a subspace of a power, even when the coordinate space is not Hausdorff. -/
theorem nowhereDensePower {Y Z J : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [Nontrivial Z] {p : Z} (hp : IsClosed ({p} : Set Z)) {e : Y → J → Z}
    (he : IsEmbedding e) :
    ∃ f : Y → (J ⊕ ℕ → Z), IsEmbedding f ∧ range f ≠ univ ∧ IsNowhereDense (range f) := by
  classical
  let f (y : Y) : J ⊕ ℕ → Z := Sum.elim (e y) (fun _ ↦ p)
  have hc : Continuous f := by
    refine continuous_pi ?_
    rintro (i | n)
    · exact (continuous_apply i).comp he.continuous
    · exact continuous_const
  let r (z : J ⊕ ℕ → Z) (i : J) := z (.inl i)
  have hr : Continuous r := continuous_pi fun i ↦ continuous_apply (Sum.inl i)
  have hsub (n : ℕ) : closure (range f) ⊆ (fun z ↦ z (.inr n)) ⁻¹' {p} := by
    refine closure_minimal ?_ (hp.preimage (continuous_apply _))
    rintro _ ⟨y, rfl⟩
    rfl
  obtain ⟨q, hq⟩ := exists_ne p
  refine ⟨f, IsEmbedding.of_comp hc hr he, ?_, ?_⟩
  · intro h
    have hm : (fun _ ↦ q) ∈ range f := h.symm ▸ mem_univ _
    exact hq (hsub 0 (subset_closure hm))
  · refine Set.eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
    obtain ⟨F, hF⟩ := exists_finset_piecewise_mem_of_mem_nhds
      (mem_interior_iff_mem_nhds.mp hz) (fun _ ↦ q)
    obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset F.toRight
    have heq : F.piecewise z (fun _ ↦ q) (.inr n) = p := hsub n hF
    rw [F.piecewise_eq_of_notMem _ _ (mt Finset.mem_toRight.mpr hn)] at heq
    exact hq heq

/-- The finite positive coordinate tests on a Sierpiński power are open principal
upper sets. The generating point agrees with the given point on finitely many
coordinates and has value `False` elsewhere. -/
theorem bSpace_sierpinskiPower (J : Type*) : BSpace (J → Prop) := by
  constructor
  intro U hu x hx
  obtain ⟨F, V, hv, hsub⟩ := isOpen_pi_iff.mp hu x hx
  let y : J → Prop := fun i ↦ i ∈ F ∧ x i
  refine ⟨y, hsub fun i hi ↦ ?_, ?_, mem_saturation_iff.mpr ⟨y, rfl, ?_⟩⟩
  · rw [show y i = x i from propext ⟨And.right, fun h ↦ ⟨hi, h⟩⟩]
    exact (hv i hi).2
  · have heq : saturation {y} = ⋂ i ∈ F, {z : J → Prop | x i → z i} := by
      rw [saturation_singleton_eq]
      ext z
      simp only [mem_ofPred_eq, specLE_iff_specializes, FixedPointProducts.power_specializes,
        mem_iInter]
      exact ⟨fun h i hi hx' ↦ h i ⟨hi, hx'⟩, fun h i hi ↦ h i hi.1 hi.2⟩
    rw [heq]
    refine isOpen_biInter_finset fun i _ ↦ ?_
    by_cases hi : x i
    · have ht : {z : J → Prop | x i → z i} = (fun z ↦ z i) ⁻¹' {True} := by
        ext z
        simp only [mem_ofPred_eq, hi, true_implies, mem_preimage, mem_singleton_iff,
          eq_iff_iff, iff_true]
      rw [ht]
      exact isOpen_singleton_true.preimage (continuous_apply i)
    · rw [eq_univ_of_forall (s := {z : J → Prop | x i → z i})
        (fun _ h ↦ (hi h).elim)]
      exact isOpen_univ
  · exact specLE_iff_specializes.mpr (FixedPointProducts.power_specializes.mpr
      fun _ hi ↦ hi.2)

/-- Every T₀ space embeds as a nowhere dense subspace of a spectral B-space with
both a generic and a focal point and the fixed point property. -/
theorem sierpinskiPower (Y : Type u) [TopologicalSpace Y] [T0Space Y] :
    ∃ J : Type u, BSpace (J → Prop) ∧ SpectralSpace (J → Prop) ∧
      HasGenericPoint (J → Prop) ∧ HasFocalPoint (J → Prop) ∧ FixedPointProperty (J → Prop) ∧
      ∃ f : Y → (J → Prop), IsEmbedding f ∧ range f ≠ univ ∧ IsNowhereDense (range f) := by
  obtain ⟨e, he⟩ := UniversalSpaces.exists_isEmbedding_alexandroffCube
    (X := Y) (Cardinal.mk_out (Cardinals.weight Y)).ge
  have hF : IsClosed ({False} : Set Prop) := by
    rw [show ({False} : Set Prop) = {True}ᶜ by ext p; simp only [mem_singleton_iff,
      mem_compl_iff, eq_iff_iff, iff_false, iff_true]]
    exact isOpen_singleton_true.isClosed_compl
  exact ⟨(Cardinals.weight Y).out ⊕ ℕ, bSpace_sierpinskiPower _,
    BabelCube.spectralSpace_pi_of_finite,
    ⟨⊤, fun _ ↦ FixedPointProducts.power_specializes.mpr le_top⟩,
    ⟨⊥, fun _ ↦ FixedPointProducts.power_specializes.mpr bot_le⟩,
    FixedPointProducts.fixedPoint_sierpinski _, nowhereDensePower hF he⟩

/-- Powers of a nonempty dyadic space are dyadic. The Boolean coordinates for
the surjection are grouped by the index of the power. -/
theorem dyadicPower {Z : Type*} [TopologicalSpace Z] [Nonempty Z] (hz : DyadicSpace Z)
    (J : Type*) : DyadicSpace (J → Z) := by
  obtain ⟨_, _, he | ⟨K, f, hf, hs⟩⟩ := hz.out
  · exact (not_isEmpty_of_nonempty Z he).elim
  refine ⟨inferInstance, inferInstance, Or.inr ⟨J × K, fun x j ↦ f (fun k ↦ x (j, k)),
    continuous_pi fun j ↦ hf.comp (continuous_pi fun k ↦ continuous_apply (j, k)), ?_⟩⟩
  intro y
  choose z h using fun j ↦ hs (y j)
  exact ⟨Function.uncurry z, funext h⟩

/-- Every Tychonoff space embeds as a nowhere dense subspace of a contractible,
locally path connected dyadic compactum. -/
theorem tychonoffCube (Y : Type u) [TopologicalSpace Y] [T35Space Y] :
    ∃ J : Type u, DyadicSpace (J → unitInterval) ∧ ContractibleSpace (J → unitInterval) ∧
      LocallyPathConnectedSpace (J → unitInterval) ∧
      ∃ f : Y → (J → unitInterval), IsEmbedding f ∧ range f ≠ univ ∧
        IsNowhereDense (range f) := by
  obtain ⟨e, he⟩ := UniversalSpaces.exists_isEmbedding_tychonoffCube
    (X := Y) (Cardinal.mk_out (Cardinals.weight Y)).ge
  have : ContractibleSpace unitInterval := PolishSpaces.unitInterval_contractible
  have : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact ⟨(Cardinals.weight Y).out ⊕ ℕ, dyadicPower CompactHausdorff.compact_metrizable_dyadic _,
    pi_contractibleSpace, inferInstance,
    nowhereDensePower (p := 0) isClosed_singleton he⟩

/-- Every zero-dimensional T₀ space embeds as a nowhere dense subspace of a
zero-dimensional dyadic group. -/
theorem cantorCube (Y : Type u) [TopologicalSpace Y] [ZeroDimensionalSpace Y] [T0Space Y] :
    ∃ J : Type u, DyadicSpace (J → Bool) ∧ ZeroDimensionalSpace (J → Bool) ∧
      AdmitsTopologicalGroupStructure (J → Bool) ∧
      ∃ f : Y → (J → Bool), IsEmbedding f ∧ range f ≠ univ ∧ IsNowhereDense (range f) := by
  obtain ⟨e, he⟩ := UniversalSpaces.exists_isEmbedding_cantorCube_bool
    (X := Y) (Cardinal.mk_out (Cardinals.weight Y)).ge
  exact ⟨(Cardinals.weight Y).out ⊕ ℕ, inferInstance,
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi,
    boolPower_admitsTopologicalGroupStructure, nowhereDensePower (p := false) isClosed_singleton he⟩

/-- Real evaluation puts a nowhere dense copy of every Tychonoff space in a
realcompact contractible group. -/
theorem realPower (Y : Type u) [TopologicalSpace Y] [T35Space Y] :
    ∃ J : Type u, RealcompactSpace (J → ℝ) ∧ AdmitsTopologicalGroupStructure (J → ℝ) ∧
      ContractibleSpace (J → ℝ) ∧ LocallyPathConnectedSpace (J → ℝ) ∧
      ∃ f : Y → (J → ℝ), IsEmbedding f ∧ range f ≠ univ ∧ IsNowhereDense (range f) :=
  ⟨C(Y, ℝ) ⊕ ℕ, inferInstance, PolishSpaces.admitsTopologicalGroupStructure_of_addGroup,
    pi_contractibleSpace, inferInstance, nowhereDensePower (p := 0) isClosed_singleton
      (isEmbedding_realEvaluation (X := Y))⟩

end TopologyByExample.SubspaceExperiment
