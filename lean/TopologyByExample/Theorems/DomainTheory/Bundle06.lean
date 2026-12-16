/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Topology.Spectral.ConstructibleTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle18
import all TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.DomainTheory.Bundle06`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ScottPairs
section _Consolidated_002

/-!
# Paths in Scott spaces and a power of the Sierpiński space

The path components of an open set are Scott-open. A power indexed by subsets
of the naturals contains the ultrafilters and supports a fan of sequences with
no convergent diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- Path components of open sets are open for the Scott topology. -/
theorem ScottTopologySpace.locallyPathConnected {X : Type*} [TopologicalSpace X]
    [ScottTopologySpace X] : LocallyPathConnectedSpace X := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun x U hu ↦ ?_
  apply (isOpen_iff_isScottOpenSpec _).mpr
  refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
  · intro y hy z hyz
    have hyu : y ∈ U := pathComponentIn_subset hy
    have hzu := specLE_iff_forall_isOpen.mp hyz U hu hyu
    exact JoinedIn.trans hy ((specLE_iff_specializes.mp hyz).joinedIn hzu hyu).symm
  · intro D hne hd s hs hsu
    have hsU : s ∈ U := pathComponentIn_subset hsu
    obtain ⟨z, hz, hzu⟩ := ((isOpen_iff_isScottOpenSpec U).mp hu).2 D hne hd s hs hsU
    exact ⟨z, hz, JoinedIn.trans hsu
      ((specLE_iff_specializes.mp (hs.1 z hz)).joinedIn hsU hzu)⟩

namespace SierpinskiPower

/-- The coordinates are indexed by subsets of the natural numbers. -/
abbrev Space := Set ℕ → Prop

private theorem spec {x y : Space} : SpecLE x y ↔ ∀ i, x i → y i := by
  refine ⟨fun h i hi ↦ specLE_iff_forall_isOpen.mp h {z : Space | z i}
    (continuous_Prop.mp (continuous_apply i)) hi, fun h ↦ ?_⟩
  rw [specLE_iff_specializes, specializes_pi]
  intro i
  by_cases hx : x i
  · simp [hx, h i hx, Specializes]
  · simp [hx, Specializes]

private theorem basic {U : Set Space} (hu : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ F : Finset (Set ℕ), (fun i ↦ i ∈ F ∧ x i) ∈ U := by
  classical
  let f (F : Finset (Set ℕ)) : Space := fun i ↦ i ∈ F ∧ x i
  have ht : Tendsto f atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset (Set ℕ))] with F hF
    exact ⟨hF (Finset.mem_singleton_self _), hi⟩
  exact (ht.eventually (hu.eventually_mem hx)).exists

/-- The points of finite support generate a basis of open principal upper sets. -/
theorem bSpace : BSpace Space where
  exists_open_saturation U hu x hx := by
    classical
    obtain ⟨F, hf⟩ := basic hu hx
    refine ⟨_, hf, ?_, ?_⟩
    · rw [saturation_singleton_eq]
      have he : {z : Space | SpecLE (fun i ↦ i ∈ F ∧ x i) z} =
          ⋂ i ∈ (↑F : Set (Set ℕ)), {z : Space | x i → z i} := by
        ext z
        simp [spec, and_imp]
      rw [he]
      refine F.finite_toSet.isOpen_biInter fun i _ ↦ ?_
      by_cases hi : x i
      · simpa [hi] using (continuous_Prop.mp (continuous_apply i : Continuous fun z : Space ↦ z i))
      · simp [hi]
    · rw [saturation_singleton_eq]
      exact spec.mpr fun _ h ↦ h.2

/-- A directed family has its union as supremum and converges to it. -/
theorem dSpace : DSpace Space where
  t0 := inferInstance
  exists_lub_and_mem_closure D hne hd := by
    classical
    let x : Space := fun i ↦ ∃ f ∈ D, f i
    refine ⟨x, ⟨fun d h ↦ spec.mpr fun _ hv ↦ ⟨_, h, hv⟩, ?_⟩, ?_⟩
    · intro y hy
      exact spec.mpr fun i ⟨d, h, hv⟩ ↦ spec.mp (hy d h) i hv
    · rw [mem_closure_iff]
      intro U hu hx
      obtain ⟨F, hf⟩ := basic hu hx
      have aux (s : Finset (Set ℕ)) : ∃ d ∈ D, ∀ i ∈ s, x i → d i := by
        induction s using Finset.induction_on with
        | empty =>
          obtain ⟨d, h⟩ := hne
          exact ⟨d, h, by simp⟩
        | @insert i s _ ih =>
          obtain ⟨d, h, hds⟩ := ih
          by_cases hv : x i
          · obtain ⟨e, he, hev⟩ := hv
            obtain ⟨z, hz, hdz, hez⟩ := hd d h e he
            refine ⟨z, hz, fun j hj hjx ↦ ?_⟩
            rcases Finset.mem_insert.mp hj with rfl | hjs
            · exact spec.mp hez _ hev
            · exact spec.mp hdz _ (hds j hjs hjx)
          · exact ⟨d, h, fun j hj hjx ↦ hds j
              ((Finset.mem_insert.mp hj).resolve_left fun he ↦ hv (he ▸ hjx)) hjx⟩
      obtain ⟨d, h, hds⟩ := aux F
      exact ⟨d, specLE_iff_forall_isOpen.mp (spec.mpr fun i hi ↦ hds i hi.1 hi.2) U hu hf, h⟩

/-- The intersection of compact upper sets is their image under binary union. -/
theorem coherent : CoherentSpace Space where
  isCompact_inter K L hk hku hl hlu := by
    let f (p : Space × Space) : Space := fun i ↦ p.1 i ∨ p.2 i
    have hc : Continuous f := by
      refine continuous_pi fun i ↦ continuous_Prop.mpr ?_
      exact (continuous_Prop.mp ((continuous_apply i).comp continuous_fst)).union
        (continuous_Prop.mp ((continuous_apply i).comp continuous_snd))
    have he : f '' (K ×ˢ L) = K ∩ L := by
      ext z
      constructor
      · rintro ⟨⟨a, b⟩, ⟨ha, hb⟩, rfl⟩
        exact ⟨isSaturated_iff_forall_specLE.mp hku a ha _ (spec.mpr fun _ ↦ Or.inl),
          isSaturated_iff_forall_specLE.mp hlu b hb _ (spec.mpr fun _ ↦ Or.inr)⟩
      · exact fun hz ↦ ⟨(z, z), hz, funext fun i ↦ or_self _⟩
    exact he ▸ (hk.prod hl).image hc

/-- The tuple of all false propositions lies in no proper open set. -/
theorem compact : CompactSpace Space := by
  have h : saturation ({fun _ ↦ False} : Set Space) = univ := by
    rw [saturation_singleton_eq]
    exact eq_univ_of_forall fun _ ↦ spec.mpr fun _ ha ↦ ha.elim
  exact isCompact_univ_iff.mp (h ▸ isCompact_saturation_singleton _)

/-- Membership in subsets of the naturals gives all basic open sets of the ultrafilters. -/
theorem containsBeta : ContainsBetaNat Space := by
  let f (u : Ultrafilter ℕ) : Space := fun s ↦ s ∈ u
  have hc : Continuous f :=
    continuous_pi fun s ↦ continuous_Prop.mpr (ultrafilter_isOpen_basic s)
  refine ⟨f, isInducing_iff_nhds.mpr fun u ↦
    le_antisymm (map_le_iff_le_comap.mp hc.continuousAt) ?_, ?_⟩
  · intro V hV
    obtain ⟨_, ⟨s, rfl⟩, hu, hs⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hV
    exact mem_comap.mpr ⟨{z : Space | z s}, (continuous_Prop.mp
      (continuous_apply s : Continuous fun z : Space ↦ z s)).mem_nhds hu, hs⟩
  · intro u v h
    exact Ultrafilter.ext fun s ↦ Iff.of_eq (congrFun h s)

open Cardinal in
/-- Each diagonal misses the neighbourhood testing the coordinate that codes it. -/
theorem not_alphaFour : ¬Alpha.Space .four Space := by
  obtain ⟨c⟩ : Nonempty (Set ℕ ≃ (ℕ → ℕ)) := Cardinal.eq.mp (by
    simp [mk_set, aleph0_power_aleph0, two_power_aleph0])
  let p (n k : ℕ) : Space := fun i ↦ c i n ≠ k
  apply Alpha.not_four_of_fan (fun _ ↦ True) p
  · intro n m j k he
    obtain ⟨i, hi⟩ := c.surjective (fun _ ↦ j)
    have hjk : j = k := by simpa [p, hi] using congrFun he i
    refine ⟨?_, hjk⟩
    by_contra hn
    obtain ⟨l, hl⟩ := c.surjective (fun r ↦ if r = n then j else k + 1)
    simpa [p, hl, Ne.symm hn] using congrFun he l
  · intro n
    exact tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_true.mpr
      ((eventually_gt_atTop (c i n)).mono fun _ hk ↦ hk.ne)
  · intro d
    obtain ⟨i, hi⟩ := c.surjective d
    have ho : IsOpen {z : Space | z i} := continuous_Prop.mp (continuous_apply i)
    exact ⟨_, ho.mem_nhds (show (fun _ ↦ True) i from trivial), fun n hn ↦ hn (by rw [hi])⟩

end SierpinskiPower

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SpectralPairs
section _Consolidated_003

/-!
# Connected quasicomponents and compact generation

A basis of compact opens makes it possible to separate quasicomponents by
finite choices. The constructible topology gives compact Hausdorff tests
for the topology of a spectral space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

private def quasi (x : X) : Set X := {y | ∀ K : Set X, IsClopen K → x ∈ K → y ∈ K}

private theorem quasi_closed (x : X) : IsClosed (quasi x) := by
  have he : quasi x = ⋂ K : {K : Set X // IsClopen K ∧ x ∈ K}, K.val := by
    ext y
    exact ⟨fun h ↦ mem_iInter.mpr fun K ↦ h K.val K.property.1 K.property.2,
      fun h K hc hx ↦ mem_iInter.mp h ⟨K, hc, hx⟩⟩
  rw [he]
  exact isClosed_iInter fun K ↦ K.property.1.isClosed

private theorem quasi_avoid {x : X} {D : Set X} (hd : IsCompact D)
    (hn : ∀ y ∈ D, y ∉ quasi x) :
    ∃ K : Set X, IsClopen K ∧ x ∈ K ∧ D ⊆ Kᶜ := by
  refine hd.induction_on ⟨univ, isClopen_univ, trivial, empty_subset _⟩
    (fun _ _ hs ⟨K, hc, hx, ht⟩ ↦ ⟨K, hc, hx, hs.trans ht⟩) ?_ ?_
  · rintro _ _ ⟨K, hc, hx, ht⟩ ⟨L, hl, hx', ht'⟩
    exact ⟨_, hc.inter hl, ⟨hx, hx'⟩, fun _ hy hh ↦
      hy.elim (fun h ↦ ht h hh.1) (fun h ↦ ht' h hh.2)⟩
  intro y hy
  have h := hn y hy
  unfold quasi at h
  simp only [mem_ofPred_eq] at h
  push Not at h
  obtain ⟨K, hc, hx, hy'⟩ := h
  exact ⟨_, mem_nhdsWithin_of_mem_nhds (hc.isClosed.isOpen_compl.mem_nhds hy'),
    K, hc, hx, Subset.rfl⟩

/-- Compactness removes the points where a tentative separation of the
quasicomponent overlaps or fails to cover. -/
theorem ConnectedQuasicomponents.of_coherent [CompactSpace X] [CoherentSpace X]
    [PrespectralSpace X] : ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hx : x ∈ quasi x := fun _ _ h ↦ h
  by_contra! hn
  apply hy
  refine IsPreconnected.subset_connectedComponent (s := quasi x) ?_ hx hn
  intro U V hu hv hcover hqu hqv
  by_contra h
  obtain ⟨P, hpc, hp, hqp, hpu⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
    ((quasi_closed x).inter hv.isClosed_compl).isCompact hu
    (fun _ hz ↦ (hcover hz.1).resolve_right hz.2)
  obtain ⟨Q, hqc, hq, hqq, hqv'⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
    ((quasi_closed x).inter hu.isClosed_compl).isCompact hv
    (fun _ hz ↦ (hcover hz.1).resolve_left hz.2)
  have hc : quasi x ⊆ P ∪ Q := by
    intro z hz
    by_cases hz' : z ∈ V
    · exact .inr (hqq ⟨hz, fun h' ↦ h ⟨z, hz, h', hz'⟩⟩)
    exact .inl (hqp ⟨hz, hz'⟩)
  have hd := ((hp.union hq).isClosed_compl.isCompact).union
    (CoherentSpace.isCompact_inter P Q hpc (IsOpen.isSaturated hp) hqc (IsOpen.isSaturated hq))
  obtain ⟨K, hk, hxk, hs⟩ := quasi_avoid (x := x) hd fun z hz hz' ↦ hz.elim
    (fun h ↦ h (hc hz')) (fun h' ↦ h ⟨z, hz', hpu h'.1, hqv' h'.2⟩)
  have hk' : IsClopen (K ∩ P) := by
    have he : (K ∩ P)ᶜ = Kᶜ ∪ Q := by
      ext z
      constructor
      · intro hz
        by_cases h' : z ∈ K
        · exact .inr ((show z ∈ P ∪ Q from by_contra fun h ↦ hs (.inl h) h').resolve_left
            fun hp ↦ hz ⟨h', hp⟩)
        exact .inl h'
      exact fun hz h ↦ hz.elim (fun h' ↦ h' h.1) (fun h' ↦ hs (.inr ⟨h.2, h'⟩) h.1)
    exact ⟨isOpen_compl_iff.mp (he ▸ (hk.isClosed.isOpen_compl.union hq)), hk.isOpen.inter hp⟩
  rcases hqu with ⟨a, ha, hau⟩
  rcases hqv with ⟨b, hb, hbv⟩
  by_cases hxp : x ∈ K ∩ P
  · exact h ⟨b, hb, hpu (hb _ hk' hxp).2, hbv⟩
  exact ha _ hk'.compl hxp ⟨ha _ hk hxk, hqp ⟨ha, fun hav ↦ h ⟨a, ha, hau, hav⟩⟩⟩

namespace Spectral

private abbrev forget (X : Type*) [TopologicalSpace X] : WithConstructibleTopology X → X :=
  WithTopology.ofTopology

private theorem patch_clopen {U : Set X} (hu : IsOpen U) (hc : IsCompact U) :
    IsClopen (forget X ⁻¹' U) :=
  ⟨WithConstructibleTopology.isClosed_iff.mpr (hc.isClosed_constructibleTopology_of_isOpen hu),
   WithConstructibleTopology.isOpen_iff.mpr (hc.isOpen_constructibleTopology_of_isOpen hu)⟩

private theorem patch_t2 [T0Space X] [PrespectralSpace X] :
    T2Space (WithConstructibleTopology X) := by
  suffices h : TotallySeparatedSpace (WithConstructibleTopology X) from inferInstance
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hu, (⟨hx, hy⟩ | ⟨hy, hx⟩)⟩ :=
    exists_isOpen_xor_mem ((WithTopology.ofTopology_injective (constructibleTopology X)).ne hxy)
  · obtain ⟨V, ⟨hv, hc⟩, hx', hs⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
    exact ⟨_, patch_clopen hv hc, hx', fun h ↦ hy (hs h)⟩
  obtain ⟨V, ⟨hv, hc⟩, hy', hs⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hy hu
  exact ⟨_, (patch_clopen hv hc).compl, fun h ↦ hx (hs h), fun h ↦ h hy'⟩

private theorem patch_continuous [PrespectralSpace X] : Continuous (forget X) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨V, ⟨hv, hc⟩, hx', hs⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show forget X x ∈ U from hx) hu
  exact mem_of_superset ((patch_clopen hv hc).isOpen.mem_nhds hx') (preimage_mono hs)

private theorem test_specializes {s : Set X} {x y : X} (hy : y ⤳ x) (hx : x ∈ s)
    (h : ∀ f : ULift.{u} unitInterval → X, Continuous f → IsOpen (f ⁻¹' s)) : y ∈ s := by
  classical
  by_contra hn
  let f : ULift.{u} unitInterval → X := fun t ↦ if t.down = 0 then x else y
  have hf : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ ?_
    by_cases hxu : x ∈ U
    · have he : f ⁻¹' U = univ := eq_univ_of_forall fun t ↦ by
        simp only [mem_preimage, f]
        split
        · exact hxu
        exact hy.mem_open hu hxu
      rw [he]
      exact isOpen_univ
    by_cases hyu : y ∈ U
    · have he : f ⁻¹' U = ULift.down ⁻¹' ({0}ᶜ : Set unitInterval) := by
        ext t
        by_cases he : t.down = 0 <;> simp [f, he, hxu, hyu]
      rw [he]
      exact isOpen_compl_singleton.preimage continuous_uliftDown
    have he : f ⁻¹' U = ∅ := by
      ext t
      by_cases he : t.down = 0 <;> simp [f, he, hxu, hyu]
    rw [he]
    exact isOpen_empty
  have ht : IsOpen ({0} : Set unitInterval) := by
    have he : ULift.up ⁻¹' (f ⁻¹' s) = ({0} : Set unitInterval) := by
      ext t
      by_cases he : t = 0 <;> simp [f, he, hx, hn]
    rw [← he]
    exact (h f hf).preimage continuous_uliftUp
  exact one_ne_zero (show (1 : unitInterval) ∈ ({0} : Set unitInterval) from
    (IsClopen.eq_univ ⟨isClosed_singleton, ht⟩ (singleton_nonempty 0)).symm ▸ trivial)

/-- The constructible topology and single specialization pairs give enough
compact Hausdorff tests to detect every open subset of a spectral space. -/
theorem k2 [SpectralSpace X] : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isOpen
  intro s h
  have : T2Space (WithConstructibleTopology X) := patch_t2
  have hc := (h _ _ patch_continuous).isClosed_compl.isCompact
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  suffices ∃ U ∈ 𝓝 x, ∀ y ∈ (forget X ⁻¹' s)ᶜ, forget X y ∉ U by
    obtain ⟨U, hu, hh⟩ := this
    exact mem_of_superset hu fun y hy ↦ by_contra fun hn ↦
      hh (WithTopology.toTopology _ y) hn hy
  refine hc.induction_on ⟨univ, univ_mem, fun _ h ↦ h.elim⟩
    (fun _ _ hs ⟨U, hu, he⟩ ↦ ⟨U, hu, fun _ h ↦ he _ (hs h)⟩) ?_ ?_
  · rintro _ _ ⟨U, hu, he⟩ ⟨V, hv, he'⟩
    exact ⟨_, inter_mem hu hv, fun _ h hm ↦
      h.elim (fun h' ↦ he _ h' hm.1) (fun h' ↦ he' _ h' hm.2)⟩
  intro y hy
  have hn : ¬ forget X y ⤳ x :=
    fun h' ↦ hy (test_specializes (s := s) (y := forget X y) h' hx (h _))
  rw [specializes_iff_forall_open] at hn
  push Not at hn
  obtain ⟨U, hu, hxu, hyu⟩ := hn
  obtain ⟨V, ⟨hv, hc⟩, hxv, hs⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxu hu
  exact ⟨(forget X ⁻¹' V)ᶜ, mem_nhdsWithin_of_mem_nhds
    ((patch_clopen hv hc).isClosed.isOpen_compl.mem_nhds (fun h ↦ hyu (hs h))),
    V, hv.mem_nhds hxv, fun _ h ↦ h⟩

end Spectral

end TopologyByExample

end

end _Consolidated_003
