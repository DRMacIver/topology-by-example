/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties

/-!
# $C$-spaces, Scott spaces, quasi-sober spaces and $k_2$-Hausdorff spaces

* In a $C$-space, and in a space with the Scott topology, every continuous real function is locally
  constant. Hence every cozero set is clopen, so the space is basically disconnected. A $C$-space is
  locally connected, and a Scott space has open components, because the specialisation order
  components are open and connected.
* Every quasi-sober space is well-filtered.
* A $k_2$-Hausdorff space in which two points have compact Hausdorff neighbourhoods separates them
  by disjoint neighbourhoods. Consequently a $k_2$-Hausdorff, locally Hausdorff space with a basis
  of compact open sets is Hausdorff.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.SatF

open ZeroSets

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Order components -/

/-- A continuous real function takes the same value at points related by specialisation. -/
theorem apply_eq_of_specLE {f : X → ℝ} (hf : Continuous f) {a b : X} (h : SpecLE a b) :
    f a = f b := by
  have h' : b ⤳ a := specLE_iff_specializes.1 h
  exact (h'.map hf).eq.symm

/-- A continuous real function takes the same value at points in the same order component. -/
theorem apply_eq_of_eqvGen {f : X → ℝ} (hf : Continuous f) {a b : X}
    (h : Relation.EqvGen SpecLE a b) : f a = f b := by
  induction h with
  | rel _ _ h => exact apply_eq_of_specLE hf h
  | refl _ => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

/-- Points in the same order component lie in the same connected component. -/
theorem connectedComponent_eq_of_eqvGen {a b : X} (h : Relation.EqvGen SpecLE a b) :
    connectedComponent a = connectedComponent b := by
  induction h with
  | rel a b h =>
    have hpre : IsPreconnected (closure ({b} : Set X)) := isPreconnected_singleton.closure
    have hsub := hpre.subset_connectedComponent (x := a) h
    exact connectedComponent_eq (hsub (subset_closure rfl))
  | refl _ => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

/-- If every continuous real function is locally constant, the space is basically disconnected. -/
theorem basicallyDisconnected_of_locallyConstant
    (h : ∀ f : X → ℝ, Continuous f → IsLocallyConstant f) : BasicallyDisconnectedSpace X := by
  refine ⟨fun U hU ↦ ?_⟩
  obtain ⟨f, hf, hfU⟩ := hU
  have hUeq : U = f ⁻¹' ({0}ᶜ : Set ℝ) := by
    rw [preimage_compl, hfU, compl_compl]
  have hclosed : IsClosed U := by
    rw [← isOpen_compl_iff, ← hfU]
    exact h f hf {0}
  rw [hclosed.closure_eq, hUeq]
  exact h f hf _

/-! ### $C$-spaces -/

/-- Every continuous real function on a $C$-space is locally constant. -/
theorem isLocallyConstant_of_cSpace [CSpace X] {f : X → ℝ} (hf : Continuous f) :
    IsLocallyConstant f := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  obtain ⟨y, -, hy⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x trivial
  filter_upwards [mem_interior_iff_mem_nhds.1 hy] with z hz
  have hxy : SpecLE y x := by
    simpa [saturation_singleton_eq] using interior_subset hy
  have hzy : SpecLE y z := by
    simpa [saturation_singleton_eq] using hz
  rw [← apply_eq_of_specLE hf hxy, ← apply_eq_of_specLE hf hzy]

/-- Every cozero set of a $C$-space has open closure (indeed it is clopen). -/
theorem basicallyDisconnected_of_cSpace [CSpace X] : BasicallyDisconnectedSpace X :=
  basicallyDisconnected_of_locallyConstant fun _ hf ↦ isLocallyConstant_of_cSpace hf

/-- A principal upper set is connected. -/
theorem isPreconnected_saturation_singleton (y : X) :
    IsPreconnected (saturation ({y} : Set X)) := by
  refine isPreconnected_of_forall y fun z hz ↦ ?_
  have hyz : SpecLE y z := by simpa [saturation_singleton_eq] using hz
  refine ⟨{y, z}, ?_, by simp, by simp, ?_⟩
  · rintro w (rfl | rfl)
    · exact mem_saturation_singleton w
    · exact hz
  · refine isPreconnected_singleton.subset_closure (s := {z}) (t := {y, z}) ?_ ?_
    · simp
    · rintro w (rfl | rfl)
      · exact hyz
      · exact subset_closure rfl

/-- A $C$-space is locally connected: the principal upper sets are connected neighbourhoods
forming neighbourhood bases. -/
theorem locallyConnectedSpace_of_cSpace [CSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_connected_basis]
  intro x
  refine Filter.hasBasis_iff.2 fun t ↦ ⟨fun ht ↦ ?_, fun ⟨i, ⟨hi, _⟩, hit⟩ ↦ ?_⟩
  swap
  · exact Filter.mem_of_superset hi hit
  obtain ⟨U, hUt, hUo, hxU⟩ := mem_nhds_iff.1 ht
  obtain ⟨y, hyU, hy⟩ := CSpace.exists_mem_interior_saturation U hUo x hxU
  refine ⟨saturation ({y} : Set X), ⟨mem_interior_iff_mem_nhds.1 hy,
    isPreconnected_saturation_singleton y⟩, ?_⟩
  intro z hz
  apply hUt
  have hyz : SpecLE y z := by simpa [saturation_singleton_eq] using hz
  exact specLE_iff_forall_isOpen.1 hyz U hUo hyU

/-! ### Spaces with the Scott topology -/

/-- The order component of a point (the class of the equivalence relation generated by
comparability in the specialisation order) is open in a space with the Scott topology. -/
theorem isOpen_orderComponent_of_scott [ScottTopologySpace X] (x : X) :
    IsOpen {z | Relation.EqvGen SpecLE x z} := by
  rw [ScottTopologySpace.isOpen_iff_isScottOpenSpec]
  refine ⟨isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_, ?_⟩
  · exact Relation.EqvGen.trans _ _ _ ha (Relation.EqvGen.rel _ _ hab)
  · intro D ⟨d, hd⟩ _ s hs hsx
    refine ⟨d, hd, ?_⟩
    exact Relation.EqvGen.trans _ _ _ hsx
      (Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ (hs.1 d hd)))

/-- Every continuous real function on a space with the Scott topology is locally constant. -/
theorem isLocallyConstant_of_scott [ScottTopologySpace X] {f : X → ℝ} (hf : Continuous f) :
    IsLocallyConstant f := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  filter_upwards [(isOpen_orderComponent_of_scott x).mem_nhds (Relation.EqvGen.refl x)] with z hz
  exact (apply_eq_of_eqvGen hf hz).symm

/-- Every cozero set of a space with the Scott topology has open closure. -/
theorem basicallyDisconnected_of_scott [ScottTopologySpace X] : BasicallyDisconnectedSpace X :=
  basicallyDisconnected_of_locallyConstant fun _ hf ↦ isLocallyConstant_of_scott hf

/-- A space with the Scott topology has open components. -/
theorem openComponents_of_scott [ScottTopologySpace X] : LocalHomotopy.OpenComponents X := by
  refine fun x ↦ ⟨connectedComponent x, ?_, isConnected_connectedComponent⟩
  refine Filter.mem_of_superset
    ((isOpen_orderComponent_of_scott x).mem_nhds (Relation.EqvGen.refl x)) fun z hz ↦ ?_
  rw [connectedComponent_eq_of_eqvGen hz]
  exact mem_connectedComponent

/-! ### Quasi-sober spaces -/

/-- Every quasi-sober space is well-filtered. -/
theorem wellFilteredSpace_of_quasiSober [QuasiSober X] : WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦 U hU hsub := by
    by_contra h
    push Not at h
    have hmeet : ∀ K ∈ 𝒦, (K ∩ Uᶜ).Nonempty := fun K hK ↦ by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      exact h K hK (sdiff_eq_empty.1 hempty)
    obtain ⟨A, hAU, hAcl, hAirr, hAmeet⟩ :=
      exists_irreducible_closed_inter_nonempty h𝒦ne h𝒦dir h𝒦 hU.isClosed_compl hmeet
    obtain ⟨x, hxgen⟩ := QuasiSober.sober hAirr hAcl
    have hxU : x ∉ U := hAU hxgen.mem
    have hxInter : x ∈ ⋂₀ 𝒦 := fun K hK ↦ by
      obtain ⟨y, hyK, hyA⟩ := hAmeet K hK
      have hyx : SpecLE y x := by
        rw [SpecLE, hxgen.def]
        exact hyA
      exact isSaturated_iff_forall_specLE.1 (h𝒦 K hK).2 y hyK x hyx
    exact hxU (hsub hxInter)

/-! ### $k_2$-Hausdorff spaces -/

/-- In a $k_2$-Hausdorff space, two distinct points with compact Hausdorff neighbourhoods have
disjoint neighbourhoods. -/
theorem exists_disjoint_nhds_of_k2h [CompactTests.KTwoHausdorff X] {x y : X} (hxy : x ≠ y)
    {U V : Set X} (hU : U ∈ 𝓝 x) (hV : V ∈ 𝓝 y) (hUc : IsCompact U) (hVc : IsCompact V)
    [T2Space U] [T2Space V] : ∃ N ∈ 𝓝 x, ∃ M ∈ 𝓝 y, Disjoint N M := by
  by_contra hne
  push Not at hne
  have : CompactSpace U := isCompact_iff_compactSpace.1 hUc
  have : CompactSpace V := isCompact_iff_compactSpace.1 hVc
  let D : Set (U × V) := {p | p.1.val = p.2.val}
  let K : Set (U × V) := closure D
  have : CompactSpace K := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  let p0 : U × V := (⟨x, mem_of_mem_nhds hU⟩, ⟨y, mem_of_mem_nhds hV⟩)
  have hp0 : p0 ∈ K := by
    rw [mem_closure_iff_nhds]
    intro t ht
    rw [nhds_prod_eq] at ht
    obtain ⟨s1, hs1, s2, hs2, hsub⟩ := Filter.mem_prod_iff.1 ht
    obtain ⟨u1, hu1, hu1s⟩ := mem_nhds_subtype _ _ _ |>.1 hs1
    obtain ⟨u2, hu2, hu2s⟩ := mem_nhds_subtype _ _ _ |>.1 hs2
    obtain ⟨w, hw1, hw2⟩ := not_disjoint_iff.1
      (hne (u1 ∩ U) (inter_mem hu1 hU) (u2 ∩ V) (inter_mem hu2 hV))
    exact ⟨(⟨w, hw1.2⟩, ⟨w, hw2.2⟩), hsub ⟨hu1s hw1.1, hu2s hw2.1⟩, rfl⟩
  let f : K → X := fun k ↦ k.val.1.val
  let g : K → X := fun k ↦ k.val.2.val
  have hf : Continuous f := continuous_subtypeVal.comp
    (continuous_fst.comp continuous_subtypeVal)
  have hg : Continuous g := continuous_subtypeVal.comp
    (continuous_snd.comp continuous_subtypeVal)
  have hclosed : IsClosed {k : K | f k = g k} :=
    CompactTests.KTwoHausdorff.out K f g hf hg
  have hall : ∀ k : K, f k = g k := by
    intro k
    have hDK : D ⊆ K := subset_closure
    have himage : Subtype.val '' {k : K | k.val ∈ D} = D := by
      ext p
      exact ⟨fun ⟨_, hk, e⟩ ↦ e ▸ hk, fun hp ↦ ⟨⟨p, hDK hp⟩, hp, rfl⟩⟩
    have hk : k ∈ closure {k : K | k.val ∈ D} := by
      rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, himage]
      exact k.property
    exact closure_minimal (fun k hk ↦ hk) hclosed hk
  exact hxy (hall ⟨p0, hp0⟩)

/-- A point of a locally Hausdorff space with a basis of compact open sets has a compact open
neighbourhood that is Hausdorff. -/
theorem exists_compact_open_t2 [PrespectralSpace X] [LocallyHausdorffSpace X] (x : X) :
    ∃ K : Set X, IsOpen K ∧ IsCompact K ∧ x ∈ K ∧ T2Space K := by
  obtain ⟨s, hs, hT2⟩ := LocallyHausdorffSpace.out x
  obtain ⟨K, ⟨ho, hk⟩, hxK, hKsub⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
      (mem_interior_iff_mem_nhds.2 hs) isOpen_interior
  have hKs : K ⊆ s := hKsub.trans interior_subset
  have : T2Space s := hT2
  exact ⟨K, ho, hk, hxK, (Topology.IsEmbedding.inclusion hKs).t2Space⟩

/-- A $k_2$-Hausdorff, locally Hausdorff space with a basis of compact open sets is Hausdorff. -/
theorem t2Space_of_k2h_locallyHausdorff_prespectral [PrespectralSpace X]
    [CompactTests.KTwoHausdorff X] [LocallyHausdorffSpace X] : T2Space X := by
  rw [t2Space_iff_disjoint_nhds]
  intro x y hxy
  obtain ⟨U, hUo, hUc, hxU, hUT⟩ := exists_compact_open_t2 x
  obtain ⟨V, hVo, hVc, hyV, hVT⟩ := exists_compact_open_t2 y
  obtain ⟨N, hN, M, hM, hd⟩ := exists_disjoint_nhds_of_k2h hxy (hUo.mem_nhds hxU)
    (hVo.mem_nhds hyV) hUc hVc
  exact Filter.disjoint_iff.2 ⟨N, hN, M, hM, hd⟩

end TopologyByExample.SatF
