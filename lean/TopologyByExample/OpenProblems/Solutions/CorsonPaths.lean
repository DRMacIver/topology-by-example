/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import all TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider
import TopologyByExample.Theorems.CompleteLocallyConnected

/-!
# Paths in locally connected Corson compacta

Take two points of a connected open set inside a basic cylinder. Retract
onto countably many coordinates containing their supports and the finite
list of coordinates defining the cylinder. The image is compact metrizable
and locally connected, so we can join the two points inside the cylinder.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CorsonPaths

open FrontierMined

private theorem in_range {X Γ : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [LocallyConnectedSpace X]
    {e : X → (Γ → ℝ)} (he : IsEmbedding e)
    {r : X → X} (hr : Continuous r) (A : Set Γ) (ha : A.Countable)
    (hz : ∀ x : X, ∀ i ∉ A, e (r x) i = 0) :
    LocallyPathConnectedSpace (range r) := by
  have : CompactSpace (range r) := isCompact_iff_compactSpace.mp (isCompact_range hr)
  have hf := hr.rangeFactorization
  have : LocallyConnectedSpace (range r) :=
    (hf.isClosedMap.isQuotientMap hf
      rangeFactorization_surjective).isCoinducing.locallyConnectedSpace
  let g := fun z : range r ↦ fun i : A ↦ e z.val i.val
  have hg : Continuous g := continuous_pi fun _ ↦ (continuous_apply _).comp
    (he.continuous.comp continuous_subtypeVal)
  have hi : Function.Injective g := by
    rintro ⟨_,x,rfl⟩ ⟨_,y,rfl⟩ h
    apply Subtype.ext
    apply he.injective
    ext i
    by_cases hai : i ∈ A
    · exact congrFun h ⟨i,hai⟩
    exact (hz x i hai).trans (hz y i hai).symm
  have : Countable A := ha
  have := (hg.isClosedEmbedding hi).IsCompletelyMetrizableSpace
  exact locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

private theorem join {X Γ : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [LocallyConnectedSpace X]
    {e : X → (Γ → ℝ)} (he : IsEmbedding e)
    (hs : ∀ x : X, {i | e x i ≠ 0}.Countable)
    (F : Finset Γ) (T : Γ → Set ℝ) {U V : Set X} (ho : IsOpen U)
    (hu : e ⁻¹' ((F : Set Γ).pi T) ⊆ U) (hv : V ⊆ e ⁻¹' ((F : Set Γ).pi T))
    (hc : IsConnected V) {x y : X} (hx : x ∈ V) (hy : y ∈ V) :
    JoinedIn U x y := by
  let B := (F : Set Γ) ∪ {i | e x i ≠ 0} ∪ {i | e y i ≠ 0}
  have hb : B.Countable := (F.countable_toSet.union (hs x)).union (hs y)
  obtain ⟨A,r,ha,hcard,hr,hrin,hout⟩ :=
    CompactHausdorff.corson_retract_exists he hs B
  have ha' : A.Countable := Cardinal.le_aleph0_iff_set_countable.mp
    (hcard.trans (max_le (Cardinal.le_aleph0_iff_set_countable.mpr hb) le_rfl))
  have := in_range he hr A ha' hout
  have fix (z) (hz : {i | e z i ≠ 0} ⊆ B) : r z = z := by
    apply he.injective
    ext i
    by_cases hai : i ∈ A
    · exact hrin z i hai
    exact (hout z i hai).trans (not_not.mp (fun h ↦ hai (ha (hz h)))).symm
  let q := rangeFactorization r
  let W := (Subtype.val ⁻¹' U : Set (range r))
  have hw : IsOpen W := ho.preimage continuous_subtypeVal
  have sub : q '' V ⊆ W := by
    rintro _ ⟨z,hz,rfl⟩
    apply hu
    intro i hi
    change e (r z) i ∈ T i
    rw [hrin _ i (ha (Or.inl (Or.inl hi)))]
    exact hv hz i hi
  have hq : IsConnected (q '' V) := hc.image _ hr.rangeFactorization.continuousOn
  have hx' := mem_image_of_mem q hx
  have hy' := mem_image_of_mem q hy
  have hcomp := hq.isPreconnected.subset_connectedComponentIn hx' sub
  have hp := (hw.connectedComponentIn (x := q x)).isConnected_iff_isPathConnected.mp
    (isConnected_connectedComponentIn_iff.mpr (sub hx'))
  have hpath := (hp.joinedIn _ (hcomp hx') _ (hcomp hy')).map continuous_subtypeVal.continuousOn
  have h : JoinedIn U (r x) (r y) :=
    hpath.mono (image_subset_iff.mpr (connectedComponentIn_subset _ _))
  rwa [fix x (fun _ hi ↦ Or.inl (Or.inr hi)),fix y (fun _ hi ↦ Or.inr hi)] at h

/-- TBE-OP-10839. Every locally connected Corson compactum is locally path connected. -/
public theorem op10839 : ¬Curated100Frontier10839 := by
  rintro ⟨X,t,hc,hl,hn⟩
  obtain ⟨hk,ht,Γ,e,he,hs⟩ := hc.out
  apply hn
  constructor
  intro x
  rw [hasBasis_self]
  intro N hN
  obtain ⟨U,hsub,hu,hx⟩ := mem_nhds_iff.mp hN
  have h := hu.mem_nhds hx
  rw [he.nhds_eq_comap,mem_comap,nhds_pi] at h
  obtain ⟨D,hd,hd'⟩ := h
  obtain ⟨F,T,hT,hF⟩ := Filter.mem_pi'.mp hd
  have hm : e ⁻¹' ((F : Set Γ).pi T) ∈ 𝓝 x :=
    he.continuous.continuousAt.preimage_mem_nhds
      (set_pi_mem_nhds F.finite_toSet fun i _ ↦ hT i)
  obtain ⟨V,hv,ho,hx',hc'⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    hl x _ hm
  refine ⟨pathComponentIn U x,Filter.mem_of_superset (ho.mem_nhds hx') ?_,
    isPathConnected_pathComponentIn hx,pathComponentIn_subset.trans hsub⟩
  intro y hy
  exact join he hs F T hu ((preimage_mono hF).trans hd') hv hc' hx' hy

end TopologyByExample.OpenProblems.Solutions.CorsonPaths
