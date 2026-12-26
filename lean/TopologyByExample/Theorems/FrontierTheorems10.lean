/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.CdhPairs
public import TopologyByExample.Theorems.CdhSeparation
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.ConnectedCoreCompact
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionLocallyCompact
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomogeneousCutBlocks
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.ParacompactRelative
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore

/-!
# Round 6 Additional Frontier Theorems (Harvested from `pilot_hard_v7`)

Six general ZFC theorems extracted from the `pilot_hard_v7` blinded evaluation audits:
1. Prespectral space with a countable `k`-network ⇒ second countable.
2. Core-compact, hereditarily paracompact space ⇒ locally compact.
3. Connected, core-compact, hereditarily paracompact space with a `σ`-locally finite
   `k`-network ⇒ second countable.
4. Connected, `T₁`, locally countable, pseudonormal space ⇒ subsingleton.
5. Compact, connected, separable, countable dense homogeneous space with a countable
   dispersion set ⇒ Hausdorff.
6. Compact, locally connected, totally path disconnected, countable dense homogeneous
   space with a countable dispersion set ⇒ semiregular.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

/-! ### 1. Prespectral with a countable `k`-network ⇒ second countable -/

/-- Every prespectral space (having a basis of compact open sets) with a countable `k`-network
is second countable. -/
theorem secondCountableTopology_of_prespectral_countableKNetwork
    {X : Type u} [TopologicalSpace X]
    [PrespectralSpace X] [hknet : CountableKNetwork X] :
    SecondCountableTopology X := by
  obtain ⟨N, hNc, hNk⟩ := hknet.out
  have hB_count : ({ U : Set X | IsOpen U ∧ IsCompact U }).Countable := by
    refine ((Set.countable_ofPred_finite_subset hNc).image Set.sUnion).mono ?_
    rintro U ⟨hUo, hUc⟩
    obtain ⟨F, hFN, hFfin, hUF, hFU⟩ := hNk U hUc U hUo Set.Subset.rfl
    exact ⟨F, ⟨hFfin, hFN⟩, Set.Subset.antisymm hFU hUF⟩
  exact (PrespectralSpace.isTopologicalBasis (X := X)).secondCountableTopology hB_count

/-! ### 2. Core-compact, hereditarily paracompact ⇒ locally compact -/

/-- Every core-compact, hereditarily paracompact space is locally compact. -/
theorem locallyCompactSpace_of_coreCompact_hereditarilyParacompact
    {X : Type u} [TopologicalSpace X]
    [CoreCompactSpace X] [HereditarilyParacompactSpace X] :
    LocallyCompactSpace X where
  local_compact_nhds x n hn := by
    obtain ⟨O, hOn, hOo, hxO⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hVo, hxV, hVO⟩ :=
      CoreCompactSpace.exists_wayBelowOpen O hOo x hxO
    have : ParacompactSpace O := HereditarilyParacompactSpace.out O
    let A : Set O := Subtype.val ⁻¹' V
    have hA : WayBelowOpen A (univ : Set O) := by
      refine ⟨subset_univ _, fun 𝒰 h𝒰 hcov ↦ ?_⟩
      let 𝒰' : Set (Set X) := (Set.image (Subtype.val : O → X)) '' 𝒰
      have h𝒰' : ∀ W' ∈ 𝒰', IsOpen W' := by
        rintro _ ⟨W, hW, rfl⟩
        exact hOo.isOpenMap_subtypeVal W (h𝒰 W hW)
      have hOcov : O ⊆ ⋃₀ 𝒰' := by
        intro y hy
        obtain ⟨W, hW, hyW⟩ := mem_sUnion.mp (hcov (mem_univ (⟨y, hy⟩ : O)))
        exact mem_sUnion.mpr ⟨Subtype.val '' W, ⟨W, hW, rfl⟩, ⟨⟨y, hy⟩, hyW, rfl⟩⟩
      obtain ⟨ℱ', hℱ'sub, hℱ'fin, hVcov⟩ := hVO.2 𝒰' h𝒰' hOcov
      let ℱ : Set (Set O) := {W ∈ 𝒰 | Subtype.val '' W ∈ ℱ'}
      refine ⟨ℱ, fun _ hW ↦ hW.1, ?_, ?_⟩
      · have hinj : Function.Injective (Set.image (Subtype.val : O → X)) :=
          Set.image_injective.mpr Subtype.val_injective
        exact (hℱ'fin.preimage hinj.injOn).subset fun _ hW ↦ hW.2
      · intro z hz
        obtain ⟨W', hW'ℱ', hzW'⟩ := mem_sUnion.mp (hVcov (show z.val ∈ V from hz))
        obtain ⟨W, hW𝒰, rfl⟩ := hℱ'sub hW'ℱ'
        obtain ⟨w, hwW, hzw⟩ := hzW'
        have hweq : w = z := Subtype.ext hzw
        exact mem_sUnion.mpr ⟨W, ⟨hW𝒰, hW'ℱ'⟩, hweq ▸ hwW⟩
    have hKc : IsCompact (closure A) :=
      WayBelowOpen.isCompact_closure_of_paracompact hA
    refine ⟨Subtype.val '' closure A, ?_, ?_, hKc.image continuous_subtypeVal⟩
    · refine Filter.mem_of_superset (hVo.mem_nhds hxV) fun y hy ↦ ?_
      have hyA : (⟨y, hVO.1 hy⟩ : O) ∈ A := hy
      exact ⟨⟨y, hVO.1 hy⟩, subset_closure hyA, rfl⟩
    · rintro _ ⟨y, _, rfl⟩
      exact hOn y.property

/-! ### 3. Connected, core-compact, hered. paracompact, `σ`-LF `k`-network ⇒ second countable -/

/-- Every connected, core-compact, hereditarily paracompact space with a `σ`-locally finite
`k`-network is second countable. -/
theorem secondCountable_of_conn_coreCompact_heredPara_sigmaLFKNet
    {X : Type u} [TopologicalSpace X]
    [PreconnectedSpace X] [CoreCompactSpace X]
    [HereditarilyParacompactSpace X] [SigmaLocallyFiniteKNetwork X] :
    SecondCountableTopology X := by
  have : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
  have : ParaLindelofSpace X := para_of_paracompact
  have : LindelofSpace X := lindelof_of_connected_coreCompact_paraLindelof
  have hknet : CountableKNetwork X := SigmaLocallyFiniteKNetwork.countable_of_lindelof
  have hlc : LocallyCompactSpace X := locallyCompactSpace_of_coreCompact_hereditarilyParacompact
  obtain ⟨N, hNc, hNk⟩ := hknet.out
  let M : Set (Set X) := Set.sUnion '' {F : Set (Set X) | F.Finite ∧ F ⊆ N}
  have hMc : M.Countable := (Set.countable_ofPred_finite_subset hNc).image Set.sUnion
  have hbasis : IsTopologicalBasis (interior '' M) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨A, _, rfl⟩
      exact isOpen_interior
    · intro x U hx hU
      obtain ⟨K, hKnhds, hKU, hKcomp⟩ :=
        hlc.local_compact_nhds x U (hU.mem_nhds hx)
      obtain ⟨F, hFN, hFfin, hKF, hFU⟩ := hNk K hKcomp U hU hKU
      refine ⟨interior (⋃₀ F), ⟨⋃₀ F, ⟨F, ⟨hFfin, hFN⟩, rfl⟩, rfl⟩, ?_,
        interior_subset.trans hFU⟩
      exact interior_mono hKF (mem_interior_iff_mem_nhds.mpr hKnhds)
  exact ⟨⟨interior '' M, hMc.image interior, hbasis.eq_generateFrom⟩⟩

/-! ### 4. Connected, `T₁`, locally countable, pseudonormal ⇒ subsingleton -/

/-- Every connected, `T₁`, locally countable, pseudonormal space is a subsingleton. -/
theorem subsingleton_of_preconnected_t1_locallyCountable_pseudonormal
    {X : Type u} [TopologicalSpace X]
    [PreconnectedSpace X] [T1Space X]
    [hlc : LocallyCountableSpace X] [hpseudo : PseudonormalSpace X] :
    Subsingleton X := by
  classical
  have : RegularSpace X := PseudonormalSpace.regular
  refine ⟨fun x y ↦ by_contra fun hxy ↦ ?_⟩
  obtain ⟨s, hs, hsc⟩ := hlc.out x
  let U : Set X := interior s ∩ {y}ᶜ
  have hUo : IsOpen U := isOpen_interior.inter isClosed_singleton.isOpen_compl
  have hxU : x ∈ U := ⟨mem_interior_iff_mem_nhds.mpr hs, hxy⟩
  have hUc : U.Countable := hsc.mono (inter_subset_left.trans interior_subset)
  have hyU : y ∉ U := fun h ↦ h.2 rfl
  have hxcl : IsClosed ({x} : Set X) := isClosed_singleton
  obtain ⟨V, W, hVo, hWo, hxV, hUcW, hdisj⟩ :=
    hpseudo.out (countable_singleton x) hxcl hUo.isClosed_compl
      (disjoint_compl_right.mono_left (singleton_subset_iff.mpr hxU))
  have hclV : closure V ⊆ U := by
    simpa only [compl_compl] using ((hdisj.closure_left hWo).mono_right hUcW).subset_compl_right
  let K : Set X := closure V
  have hKc : IsClosed K := isClosed_closure
  have hKcount : K.Countable := hUc.mono hclV
  have : Countable K := hKcount.to_subtype
  have : PseudonormalSpace K :=
    PseudonormalSpace.of_isClosedEmbedding hKc.isClosedEmbedding_subtypeVal
  have : NormalSpace K := PseudonormalSpace.normal
  obtain ⟨g, hzero, hone, _⟩ := exists_continuous_zero_one_of_isClosed
    (hVo.isClosed_compl.preimage (continuous_subtypeVal (p := (· ∈ K))))
    (hxcl.preimage continuous_subtypeVal)
    (Disjoint.preimage Subtype.val
      (disjoint_singleton_right.mpr fun h ↦ h (hxV rfl) : Disjoint Vᶜ {x}))
  let f (z : X) : ℝ := if hz : z ∈ K then g ⟨z, hz⟩ else 0
  have h0 (z : X) (hz : z ∉ V) : f z = 0 := by
    dsimp only [f]
    by_cases hzK : z ∈ K
    · rw [dite_eq_left hzK]
      exact hzero hz
    · rw [dite_eq_right hzK]
  have hf : Continuous f := by
    have hcov : K ∪ Vᶜ = univ := eq_univ_of_forall fun z ↦
      or_iff_not_imp_right.mpr fun h ↦ subset_closure (not_not.mp h)
    rw [← continuousOn_univ, ← hcov, continuousOn_union_iff_of_isClosed hKc hVo.isClosed_compl]
    refine ⟨continuousOn_iff_continuous_domRestrict.mpr ?_, continuousOn_const.congr h0⟩
    refine g.continuous.congr fun z ↦ ?_
    change g z = f z
    dsimp only [f]
    rw [dite_eq_left z.property]
  have hfx : f x = 1 := by
    have hxK : x ∈ K := subset_closure (hxV rfl)
    dsimp only [f]
    rw [dite_eq_left hxK]
    exact hone rfl
  have hfy : f y = 0 := h0 y fun hyV ↦ hyU (hclV (subset_closure hyV))
  have hfr : (range f).Countable :=
    ((countable_range g).insert 0).mono fun r hr ↦ by
      obtain ⟨z, rfl⟩ := hr
      dsimp only [f]
      by_cases hzK : z ∈ K
      · rw [dite_eq_left hzK]
        exact mem_insert_of_mem 0 (mem_range_self (⟨z, hzK⟩ : K))
      · rw [dite_eq_right hzK]
        exact mem_insert 0 (range g)
  have heq : f x = f y :=
    hfr.isTotallyDisconnected (range f) subset_rfl
      (isPreconnected_range hf) (mem_range_self x) (mem_range_self y)
  rw [hfx, hfy] at heq
  exact one_ne_zero heq

/-! ### 5. Compact, connected, separable, CDH with countable dispersion set ⇒ Hausdorff -/

/-- Every compact, connected, separable, countable dense homogeneous space with a countable
dispersion set is Hausdorff. -/
theorem t2Space_of_compact_preconnected_separable_cdh_countableDispersionSet
    {C : Type u} [TopologicalSpace C]
    [CompactSpace C] [PreconnectedSpace C] [SeparableSpace C]
    [CountableDenseHomogeneousSpace C] [HasCountableDispersionSet C] :
    T2Space C := by
  by_contra hNotT2
  have hS2H : StronglyTwoHomogeneousSpace C :=
    PolishSpaces.compact_connected_separable_cdh_stronglyTwoHomogeneous
  have hPair : ∃ a b : C, a ≠ b ∧
      ∀ U V : Set C, IsOpen U → IsOpen V → a ∈ U → b ∈ V → (U ∩ V).Nonempty := by
    by_contra hall
    apply hNotT2
    refine ⟨fun x y hxy ↦ ?_⟩
    by_contra hsep
    apply hall
    refine ⟨x, y, hxy, fun U V hU hV hxU hyV ↦ ?_⟩
    by_contra hempty
    apply hsep
    exact ⟨U, V, hU, hV, hxU, hyV, disjoint_left.mpr fun z hzU hzV ↦ hempty ⟨z, hzU, hzV⟩⟩
  obtain ⟨a, b, hab, hpair⟩ := hPair
  have hHyper : ∀ U V : Set C, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (U ∩ V).Nonempty := by
    intro U V hU hV ⟨u, hu⟩ ⟨v, hv⟩
    by_cases huv : u = v
    · exact ⟨u, hu, by rw [huv]; exact hv⟩
    · obtain ⟨h, hha, hhb⟩ := hS2H.out a b u v hab huv
      have haU : a ∈ h ⁻¹' U := by
        change h a ∈ U
        rw [hha]
        exact hu
      have hbV : b ∈ h ⁻¹' V := by
        change h b ∈ V
        rw [hhb]
        exact hv
      obtain ⟨z, hzU, hzV⟩ := hpair (h ⁻¹' U) (h ⁻¹' V)
        (hU.preimage h.continuous) (hV.preimage h.continuous) haU hbV
      exact ⟨h z, hzU, hzV⟩
  have hUnc : ¬ Countable C := by
    intro hCount
    have hOpenSing : ∀ c : C, IsOpen ({c} : Set C) := by
      intro c
      by_contra hNotOpen
      have hDenseCompl : Dense ({c}ᶜ : Set C) := by
        rw [dense_iff_inter_open]
        intro U hU ⟨u, hu⟩
        by_cases huc : u = c
        · by_contra hEmpty
          apply hNotOpen
          have hEq : U = {c} := by
            ext z
            refine ⟨fun hz ↦ ?_, fun hz ↦ by rw [mem_singleton_iff.mp hz, ← huc]; exact hu⟩
            by_contra hzc
            exact hEmpty ⟨z, hz, hzc⟩
          rw [← hEq]
          exact hU
        · exact ⟨u, hu, huc⟩
      obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out
        (univ : Set C) ({c}ᶜ : Set C) (Set.to_countable _)
        (dense_iff_inter_open.mpr fun U _ ⟨u, hu⟩ ↦ ⟨u, hu, trivial⟩)
        (Set.to_countable _) hDenseCompl
      have hcMem : c ∈ ({c}ᶜ : Set C) := by
        rw [← hh]
        exact ⟨h.symm c, trivial, h.apply_symm_apply c⟩
      exact hcMem rfl
    obtain ⟨z, hza, hzb⟩ := hHyper {a} {b} (hOpenSing a) (hOpenSing b) ⟨a, rfl⟩ ⟨b, rfl⟩
    exact hab ((mem_singleton_iff.mp hza).symm.trans (mem_singleton_iff.mp hzb))
  obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := C)
  have hDcNontriv : Dᶜ.Nontrivial := by
    by_contra hNotNT
    apply hUnc
    have hSub : Dᶜ.Subsingleton := Set.not_nontrivial_iff.mp hNotNT
    have hUniv : (univ : Set C).Countable := by
      rw [← Set.union_compl_self D]
      exact hDc.union (Set.Subsingleton.countable hSub)
    exact Set.countable_univ_iff.mp hUniv
  have hNotPre : ¬ IsPreconnected Dᶜ := fun hPre ↦
    hDcNontriv.not_subsingleton (hDtd Dᶜ Subset.rfl hPre)
  have hExW : ∃ W : Set C, IsOpen W ∧ W.Nonempty ∧ W ⊆ D := by
    by_contra hNoW
    apply hNotPre
    intro U V hU hV _ hDU hDV
    obtain ⟨u, _, hu⟩ := hDU
    obtain ⟨v, _, hv⟩ := hDV
    obtain ⟨w, hwU, hwV⟩ := hHyper U V hU hV ⟨u, hu⟩ ⟨v, hv⟩
    by_contra hEmpty
    apply hNoW
    refine ⟨U ∩ V, hU.inter hV, ⟨w, hwU, hwV⟩, fun z hz ↦ ?_⟩
    by_contra hzDc
    exact hEmpty ⟨z, hzDc, hz⟩
  obtain ⟨W, hWo, hWne, hWD⟩ := hExW
  have hWc : W.Countable := hDc.mono hWD
  have hWdense : Dense W := dense_iff_inter_open.mpr fun U hU hUne ↦
    let ⟨z, hzU, hzW⟩ := hHyper U W hU hWo hUne hWne
    ⟨z, hzU, hzW⟩
  have hOpenIns : ∀ x : C, IsOpen (insert x W) := by
    intro x
    have hInsDense : Dense (insert x W) := dense_iff_inter_open.mpr fun U hU hUne ↦
      let ⟨z, hzU, hzW⟩ := hHyper U W hU hWo hUne hWne
      ⟨z, hzU, Or.inr hzW⟩
    obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out
      W (insert x W) hWc hWdense (hWc.insert x) hInsDense
    rw [← hh]
    exact h.isOpenMap W hWo
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover
    (fun x : C ↦ insert x W) hOpenIns
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_insert x W⟩)
  apply hUnc
  have hUnivSub : (univ : Set C) ⊆ W ∪ (F : Set C) := by
    intro x _
    obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.mp (hF (mem_univ x))
    rcases mem_insert_iff.mp hxy with rfl | hxW
    · exact Or.inr (Finset.mem_coe.mpr hyF)
    · exact Or.inl hxW
  exact Set.countable_univ_iff.mp ((hWc.union F.countable_toSet).mono hUnivSub)

/-! ### 6. Compact, LC, totally path disconnected, CDH, countable dispersion set ⇒ semiregular -/

/-- Every compact, locally connected, totally path disconnected, countable dense homogeneous space
with a countable dispersion set is semiregular. -/
theorem semiregular_of_compact_lc_tpd_cdh_countableDispersionSet
    {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [LocallyConnectedSpace X] [TotallyPathDisconnectedSpace X]
    [CountableDenseHomogeneousSpace X] [HasCountableDispersionSet X] :
    SemiregularSpace X := by
  have : PseudocompactSpace X :=
    ⟨fun f ↦ ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩
  have : SeparableSpace X :=
    separableSpace_of_pseudocompactSpace_of_hasCountableDispersionSet
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds
    (fun _ hs ↦ IsRegularOpen.isOpen hs) fun x U hx hU ↦ ?_
  have hKo : IsOpen (connectedComponent x) := isOpen_connectedComponent
  have hKc : IsClosed (connectedComponent x) := isClosed_connectedComponent
  have : CompactSpace (connectedComponent x) := isCompact_iff_compactSpace.mp hKc.isCompact
  have : PreconnectedSpace (connectedComponent x) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
  have : SeparableSpace (connectedComponent x) :=
    hKo.isOpenEmbedding_subtypeVal.separableSpace
  have : CountableDenseHomogeneousSpace (connectedComponent x) :=
    HomogeneousCut.cdh_component x
  have : HasCountableDispersionSet (connectedComponent x) := by
    obtain ⟨D, hDc, hDt⟩ := HasCountableDispersionSet.exists_set (X := X)
    refine ⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩
    intro s hs hconn a ha b hb
    have himg : (Subtype.val : connectedComponent x → X) '' s ⊆ Dᶜ := by
      rintro _ ⟨z, hz, rfl⟩
      exact hs hz
    exact Subtype.val_injective (hDt _ himg (hconn.image _ continuous_subtypeVal.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  have : T2Space (connectedComponent x) :=
    t2Space_of_compact_preconnected_separable_cdh_countableDispersionSet
  have : RegularSpace (connectedComponent x) := inferInstance
  have hsemiK : SemiregularSpace (connectedComponent x) := inferInstance
  obtain ⟨R, hR, hxR, hRU⟩ :=
    (semiregularSpace_iff_isRegularOpen.1 hsemiK).exists_subset_of_mem_open
      (show (⟨x, mem_connectedComponent⟩ : connectedComponent x) ∈ Subtype.val ⁻¹' U from hx)
      (hU.preimage continuous_subtypeVal)
  have hR' : IsRegularOpen R := hR
  refine ⟨Subtype.val '' R, ?_, ⟨⟨x, mem_connectedComponent⟩, hxR, rfl⟩, ?_⟩
  · change IsRegularOpen (Subtype.val '' R : Set X)
    rw [isRegularOpen_iff]
    have hRo : IsOpen (Subtype.val '' R : Set X) :=
      hKo.isOpenEmbedding_subtypeVal.isOpenMap R hR'.isOpen
    have hcl : closure (Subtype.val '' R : Set X) ⊆ Subtype.val '' closure R :=
      closure_minimal (image_mono subset_closure)
        (hKc.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure)
    refine Subset.antisymm ?_ (interior_maximal subset_closure hRo)
    intro y hy
    obtain ⟨z, _, rfl⟩ := hcl (interior_subset hy)
    have hzW : z ∈ (Subtype.val ⁻¹' interior (closure (Subtype.val '' R : Set X)) :
        Set (connectedComponent x)) := hy
    have hWsub : (Subtype.val ⁻¹' interior (closure (Subtype.val '' R : Set X)) :
        Set (connectedComponent x)) ⊆ closure R := by
      intro w hw
      obtain ⟨w', hw', hww'⟩ := hcl (interior_subset hw)
      rw [← Subtype.val_injective hww']
      exact hw'
    have hzInt : z ∈ interior (closure R) :=
      interior_maximal hWsub (isOpen_interior.preimage continuous_subtypeVal) hzW
    rw [isRegularOpen_iff.mp hR'] at hzInt
    exact mem_image_of_mem _ hzInt
  · rintro _ ⟨z, hz, rfl⟩
    exact hRU hz

end TopologyByExample
