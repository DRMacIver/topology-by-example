/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import all TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CWSubmetrizable
import TopologyByExample.Theorems.MetricSigmaBasis
import TopologyByExample.Theorems.OrdinalPerfectNormality
import TopologyByExample.Theorems.CWSums
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Spaces.RigidCWComponent

/-!
# Countability and metrizability of CW complexes

A locally compact CW complex splits as a topological sum of Polish
components. A σ-compact CW complex is a union of countably many
second-countable spaces, so all its subspaces are separable.

The lexicographic plane supplies a complementary example. It is a sum
of uncountably many lines, so a countable set misses an entire line.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CWCounting

open FrontierMined CWComplexes

variable {X : Type} [TopologicalSpace X] [h : CWComplexSpace X]

private theorem metrizable [WeaklyLocallyCompactSpace X] : MetrizableSpace X := by
  have := h.t2
  have := cw_locallyConnected (X := X)
  let f := fun x : X ↦ (x : ConnectedComponents X)
  have hf (i : ConnectedComponents X) : IsClopen {x | f x = i} := by
    obtain ⟨x,rfl⟩ := ConnectedComponents.surjective_coe i
    change IsClopen (f ⁻¹' {f x})
    rw [show f ⁻¹' {f x} = connectedComponent x from connectedComponents_preimage_singleton]
    exact isClopen_connectedComponent
  have (i : ConnectedComponents X) : IsCompletelyMetrizableSpace {x // f x = i} := by
    obtain ⟨x,rfl⟩ := ConnectedComponents.surjective_coe i
    change IsCompletelyMetrizableSpace ↥(f ⁻¹' {f x})
    rw [show f ⁻¹' {f x} = connectedComponent x from connectedComponents_preimage_singleton]
    have := CWComplexSpace.of_isClopen (isClopen_connectedComponent (x := x))
    have := isConnected_iff_connectedSpace.mp (isConnected_connectedComponent (x := x))
    have := (isClopen_connectedComponent (x := x)).isClosed.locallyCompactSpace
    exact cw_connected_locallyCompact_polish.1
  let e := (Equiv.sigmaFiberEquiv f).toHomeomorphOfContinuousOpen
    (continuous_sigma_iff.mpr (fun _ ↦ continuous_subtypeVal))
    (isOpenMap_sigma.mpr (fun i ↦ (hf i).isOpen.isOpenMap_subtypeVal))
  exact e.symm.isEmbedding.metrizableSpace

private theorem hereditary [SigmaCompactSpace X] : HereditarilySeparableSpace X := by
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  constructor
  intro S
  apply isSeparable_univ_iff.mp
  let K (n : ℕ) := (Subtype.val : S → X) ⁻¹' compactCovering X n
  have he : (univ : Set S) = ⋃ n, K n := by
    simp [K, ← preimage_iUnion, iUnion_compactCovering]
  rw [he]
  apply isSeparable_iUnion.mpr
  intro n
  have := cw_isCompact_secondCountable (isCompact_compactCovering X n)
  let g : K n → compactCovering X n := fun x ↦ ⟨x.val.val,x.property⟩
  have hc : Continuous g := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  have hi : IsEmbedding (fun x : K n ↦ (x.val.val : X)) :=
    (IsEmbedding.subtypeVal (p := (· ∈ S))).comp IsEmbedding.subtypeVal
  have hg : IsEmbedding g := IsEmbedding.of_comp hc continuous_subtypeVal hi
  have := hg.secondCountableTopology
  exact IsSeparable.of_subtype _

/-- TBE-OP-7093. First-countable CW complexes are metrizable. -/
public theorem op7093 : ¬Curated100Frontier7093 := by
  rintro ⟨Y,t,hy,hf,hn⟩
  have := cw_firstCountable_locallyCompact (X := Y)
  exact hn metrizable

/-- TBE-OP-7989. Locally compact CW complexes admit a σ-locally finite base. -/
public theorem op7989 : ¬Curated100Frontier7989 := by
  rintro ⟨Y,t,hy,⟨-,hl⟩,hn⟩
  have := metrizable (X := Y)
  exact hn sigmaLocallyFiniteBase_of_metrizableSpace

/-- TBE-OP-8084. σ-compact CW complexes are hereditarily separable. -/
public theorem op8084 : ¬Curated100Frontier8084 := by
  rintro ⟨Y,t,hy,⟨hs,-⟩,hn⟩
  exact hn hereditary

/-- TBE-OP-8162. Orderable CW complexes are metrizable. -/
public theorem op8162 : ¬Curated100Frontier8162 := by
  rintro ⟨Y,t,hy,ho,hn⟩
  have := cw_perfectlyNormal (X := Y)
  have := firstCountable_of_linearlyOrderable_perfectlyNormal ho
  have := cw_firstCountable_locallyCompact (X := Y)
  exact hn metrizable

/-- TBE-OP-9765. Failure of CDH implies separability, hence hereditary separability. -/
public theorem op9765 : ¬Curated100Frontier9765 := by
  rintro ⟨Y,t,hy,hc,hn⟩
  have : SeparableSpace Y := by
    by_contra h
    exact hc ⟨fun S _ hs hd _ _ ↦ (h ⟨S,hs,hd⟩).elim⟩
  have := cw_separable_sigmaCompact (X := Y)
  exact hn hereditary


open Prod.Lex

private abbrev Plane := ℝ ×ₗ ℝ
private instance : TopologicalSpace Plane := Preorder.topology Plane
private instance : OrderTopology Plane := ⟨rfl⟩

private def fibre (x t : ℝ) : Plane := toLex (x,t)

private theorem fibre_open (x : ℝ) : IsOpenEmbedding (fibre x) := by
  have mono : StrictMono (fibre x) := fun _ _ h ↦ toLex_lt_toLex.mpr (.inr ⟨rfl,h⟩)
  have between (a b : ℝ) : Icc (fibre x a) (fibre x b) ⊆ range (fibre x) := by
    intro z hz
    obtain ⟨⟨y,t⟩,rfl⟩ := toLex.surjective z
    have h : y = x := le_antisymm (monotone_fst _ _ hz.2) (monotone_fst _ _ hz.1)
    subst y
    exact ⟨t,rfl⟩
  have hc : OrdConnected (range (fibre x)) := by
    constructor
    rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩
    exact between a b
  refine ⟨mono.isEmbedding_of_ordConnected hc,isOpen_iff_forall_mem_open.mpr ?_⟩
  rintro _ ⟨t,rfl⟩
  obtain ⟨a,ha⟩ := exists_lt t
  obtain ⟨b,hb⟩ := exists_gt t
  exact ⟨_,Ioo_subset_Icc_self.trans (between a b),isOpen_Ioo,mono ha,mono hb⟩

private theorem plane_homeo : Nonempty ((Σ _ : ℝ, ℝ) ≃ₜ Plane) := by
  let e : (Σ _ : ℝ, ℝ) ≃ Plane :=
    { toFun := fun p ↦ fibre p.1 p.2
      invFun := fun z ↦ ⟨(ofLex z).1,(ofLex z).2⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  let h := e.toHomeomorphOfContinuousOpen
    (continuous_sigma_iff.mpr fun i ↦ (fibre_open i).continuous)
    (isOpenMap_sigma.mpr fun i ↦ (fibre_open i).isOpenMap)
  exact ⟨h⟩

private instance plane_cw : CWComplexSpace Plane := by
  obtain ⟨h⟩ := plane_homeo
  exact (Homeomorph.cwComplexSpace_iff h).mp
    (sigma_cwComplexSpace fun _ ↦ CWManifolds.realLine_cwComplexSpace)

private theorem no_dispersion : ¬HasCountableDispersionSet Plane := by
  rintro ⟨S,hs,hd⟩
  obtain ⟨x,hx⟩ : ∃ x : ℝ, x ∉ (fun z : Plane ↦ (ofLex z).1) '' S := by
    by_contra! h
    exact (not_countable_iff.mpr (inferInstance : Uncountable ℝ)) (countable_univ_iff.mp
      ((hs.image (fun z ↦ (ofLex z).1)).mono fun x _ ↦ h x))
  have sub : range (fibre x) ⊆ Sᶜ := by
    rintro _ ⟨t,rfl⟩ ht
    exact hx ⟨_,ht,rfl⟩
  have ht := hd _ sub (isPreconnected_range (fibre_open x).continuous)
  exact zero_ne_one ((fibre_open x).injective (ht (mem_range_self 0) (mem_range_self 1)))

private instance : IsCompletelyMetrizableSpace Plane := by
  obtain ⟨h⟩ := plane_homeo
  exact h.symm.isClosedEmbedding.IsCompletelyMetrizableSpace

/-- TBE-OP-9541. The lexicographic plane is perfectly normal. -/
public theorem op9541 : Curated100Frontier9541 :=
  ⟨Plane,inferInstance,⟨inferInstance,inferInstance⟩,cw_perfectlyNormal,no_dispersion⟩

/-- TBE-OP-10136. The lexicographic plane admits a metric. -/
public theorem op10136 : Curated100Frontier10136 :=
  ⟨Plane,inferInstance,⟨inferInstance,inferInstance⟩,inferInstance,no_dispersion⟩

/-- TBE-OP-10428. The lexicographic plane admits a complete metric. -/
public theorem op10428 : Curated100Frontier10428 :=
  ⟨Plane,inferInstance,inferInstance,⟨inferInstance,inferInstance⟩,no_dispersion⟩

/-- TBE-OP-10639. The lexicographic plane is submetrizable. -/
public theorem op10639 : Curated100Frontier10639 :=
  ⟨Plane,inferInstance,⟨inferInstance,inferInstance⟩,cw_submetrizable,no_dispersion⟩

/-- TBE-OP-10982. The lexicographic plane is a sum of uncountably many lines. -/
public theorem op10982 : Curated100Frontier10982 :=
  ⟨Plane,inferInstance,plane_cw,⟨inferInstance,inferInstance⟩,no_dispersion⟩

private theorem dispersion_of_separable {Y : Type} [TopologicalSpace Y]
    [LinearOrder Y] [OrderTopology Y] [SeparableSpace Y] : HasCountableDispersionSet Y := by
  obtain ⟨S,hs,hd⟩ := exists_countable_dense Y
  refine ⟨S,hs,?_⟩
  intro T ht hc
  have aux (x y : Y) (hx : x ∈ T) (hy : y ∈ T) (hxy : x < y) : False := by
    have cov : T ⊆ Iio y ∪ Ioi x := by
      intro z _
      rcases lt_or_ge z y with h|h
      · exact Or.inl h
      exact Or.inr (hxy.trans_le h)
    obtain ⟨z,_,hzy,hxz⟩ := hc _ _ isOpen_Iio isOpen_Ioi cov ⟨x,hx,hxy⟩ ⟨y,hy,hxy⟩
    obtain ⟨w,hw,hws⟩ := hd.inter_open_nonempty (Ioo x y) isOpen_Ioo ⟨z,hxz,hzy⟩
    exact ht (hc.Icc_subset hx hy (Ioo_subset_Icc_self hw)) hws
  intro x hx y hy
  exact le_antisymm (not_lt.mp (aux y x hy hx)) (not_lt.mp (aux x y hx hy))

/-- TBE-OP-9766. In a linearly ordered non-CDH space a countable dense set disperses. -/
public theorem op9766 : ¬Curated100Frontier9766 := by
  rintro ⟨Y,t,⟨o,ho⟩,hc,hn⟩
  have : SeparableSpace Y := by
    by_contra h
    exact hc ⟨fun S _ hs hd _ _ ↦ (h ⟨S,hs,hd⟩).elim⟩
  exact hn dispersion_of_separable

/-- TBE-OP-9922. Every separable ordered space has a countable dispersion set. -/
public theorem op9922 : ¬Curated100Frontier9922 := by
  rintro ⟨Y,t,⟨o,ho⟩,hs,hn⟩
  exact hn dispersion_of_separable

/-- TBE-OP-10574. Every contractible ordered space has a countable dispersion set. -/
public theorem op10574 : ¬Curated100Frontier10574 := by
  rintro ⟨Y,t,hc,⟨o,ho⟩,hn⟩
  have := separableSpace_of_contractibleSpace_orderTopology (X := Y)
  exact hn dispersion_of_separable

end TopologyByExample.OpenProblems.Solutions.CWCounting
