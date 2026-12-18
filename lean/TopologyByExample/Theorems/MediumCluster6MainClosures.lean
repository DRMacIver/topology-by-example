/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.SparseTwin025
public import TopologyByExample.Spaces.CorkscrewDispersionTreeNonUrysohn
public import TopologyByExample.Spaces.DispersionTailRudinDowker
public import TopologyByExample.Spaces.SparseTwin040
public import TopologyByExample.Spaces.SparseTwin041
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for medium-cluster-6 base spaces

This file closes unknown main properties for the 18 base spaces in:
- `CompactHausdorffBatch8EfimovDiversity2` (9 spaces)
- `CofiniteWithDiscreteTail`
- `CompactT1NonCompactOpenHomeoSpace`
- `ReverseNatExtensionOmegaOne`
- `CorkscrewDispersionTreeNonUrysohn`
- `DispersionTailRudinDowker`
- `KModifiedHewittBernsteinTPD`
- `KModifiedHewittCorkscrew`
- `SplitOriginHewittBernsteinTPD`
- `SplitOriginHewittCorkscrew`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function TopologyByExample.OrdinalCombinatorics
open scoped Cardinal OnePoint

namespace TopologyByExample.MediumCluster6MainClosures

/-! ## Shared helpers -/

/-- A space with an uncountable pairwise disjoint family of nontrivial preconnected sets has no
countable dispersion set. -/
private theorem not_hasCountableDispersionSet_of_disjoint_family {X : Type*} {ι : Type*}
    [TopologicalSpace X] (hI : ¬Countable ι) (A : ι → Set X)
    (hconn : ∀ i, IsPreconnected (A i)) (hnt : ∀ i, (A i).Nontrivial)
    (hdisj : Pairwise fun i j ↦ Disjoint (A i) (A j)) :
    ¬HasCountableDispersionSet X := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hhit_cnt : ({i : ι | (A i ∩ D).Nonempty}).Countable := by
    choose f hf using fun i : {i : ι | (A i ∩ D).Nonempty} ↦ i.property
    have : Countable D := hDcnt.to_subtype
    let g : ↥{i : ι | (A i ∩ D).Nonempty} → D := fun i ↦ ⟨f i, (hf i).2⟩
    have hginj : Injective g := by
      intro i j hij
      by_contra hne
      have hne' : i.val ≠ j.val := fun h ↦ hne (Subtype.ext h)
      have hfj : f i = f j := congrArg Subtype.val hij
      exact disjoint_left.1 (hdisj hne') (hf i).1 (hfj ▸ (hf j).1)
    exact countable_coe_iff.1 hginj.countable
  have hex : ∃ i : ι, ¬(A i ∩ D).Nonempty := by
    by_contra hall
    push Not at hall
    have huniv : ({i : ι | (A i ∩ D).Nonempty} : Set ι) = univ :=
      eq_univ_of_forall hall
    rw [huniv] at hhit_cnt
    exact hI (countable_univ_iff.1 hhit_cnt)
  obtain ⟨i, hi⟩ := hex
  have hsub : A i ⊆ Dᶜ := fun x hx hxD ↦ hi ⟨x, hx, hxD⟩
  obtain ⟨a, ha, b, hb, hab⟩ := hnt i
  exact hab (hDtd (A i) hsub (hconn i) ha hb)

/-- Boundary-bumping: in a compact Hausdorff connected space, every proper nonempty open set
contains a nontrivial preconnected subset. -/
private theorem exists_nontrivial_preconnected_subset_of_isOpen {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [PreconnectedSpace X] {U : Set X}
    (hUo : IsOpen U) (hUne : U.Nonempty) (hUproper : U ≠ univ) :
    ∃ C : Set X, C ⊆ U ∧ IsPreconnected C ∧ C.Nontrivial := by
  classical
  obtain ⟨x, hxU⟩ := hUne
  have hUc_ne : Uᶜ.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    exact hUproper hemp
  obtain ⟨y, hyU⟩ := hUc_ne
  obtain ⟨K, hKnhd, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset (hUo.mem_nhds hxU)
  obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.1 hKnhd
  let M : Set X := closure V
  have hMcl : IsClosed M := isClosed_closure
  have hMsub : M ⊆ U := (closure_minimal hVK hKc).trans hKU
  have hMcomp : IsCompact M := hMcl.isCompact
  let _ : CompactSpace M := isCompact_iff_compactSpace.1 hMcomp
  let xM : M := ⟨x, subset_closure hxV⟩
  let C : Set X := Subtype.val '' connectedComponent xM
  refine ⟨C, ?_, isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn, ?_⟩
  · rintro _ ⟨z, -, rfl⟩
    exact hMsub z.property
  · by_contra hnot
    have hsub : C.Subsingleton := fun a ha b hb ↦ by
      by_contra hab
      exact hnot ⟨a, ha, b, hb, hab⟩
    have hCeq : connectedComponent xM = {xM} := by
      apply Subset.antisymm
      · intro z hz
        have hzx : z.val = x := hsub ⟨z, hz, rfl⟩ ⟨xM, mem_connectedComponent, rfl⟩
        exact mem_singleton_iff.2 (Subtype.ext hzx)
      · exact singleton_subset_iff.2 mem_connectedComponent
    have hVopenM : IsOpen (Subtype.val ⁻¹' V : Set M) := hVo.preimage continuous_subtypeVal
    have hclopen_basis : ∃ W : Set M, IsClopen W ∧ xM ∈ W ∧ W ⊆ Subtype.val ⁻¹' V := by
      by_contra hno
      push Not at hno
      have hdir : Directed (· ⊇ ·)
          (fun W : {W : Set M // IsClopen W ∧ xM ∈ W} ↦ W.val \ (Subtype.val ⁻¹' V)) := by
        intro W₁ W₂
        refine ⟨⟨W₁.val ∩ W₂.val, W₁.property.1.inter W₂.property.1,
          ⟨W₁.property.2, W₂.property.2⟩⟩, ?_, ?_⟩
        · exact fun z hz ↦ ⟨hz.1.1, hz.2⟩
        · exact fun z hz ↦ ⟨hz.1.2, hz.2⟩
      have hne : ∀ W : {W : Set M // IsClopen W ∧ xM ∈ W},
          (W.val \ (Subtype.val ⁻¹' V)).Nonempty := by
        intro W
        by_contra hemp
        rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
        exact hno W.val W.property.1 W.property.2 hemp
      have : Nonempty {W : Set M // IsClopen W ∧ xM ∈ W} :=
        ⟨⟨univ, isClopen_univ, mem_univ xM⟩⟩
      obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun W : {W : Set M // IsClopen W ∧ xM ∈ W} ↦ W.val \ (Subtype.val ⁻¹' V))
        hdir hne
        (fun W ↦ (W.property.1.isClosed.sdiff hVopenM).isCompact)
        (fun W ↦ W.property.1.isClosed.sdiff hVopenM)
      have hz_mem_all : ∀ W : Set M, IsClopen W → xM ∈ W → z ∈ W := fun W hWc hxW ↦
        (mem_iInter.1 hz ⟨W, hWc, hxW⟩).1
      have hz_cc : z ∈ connectedComponent xM := by
        rw [connectedComponent_eq_iInter_isClopen]
        exact mem_iInter.2 fun W ↦ hz_mem_all W.val W.property.1 W.property.2
      rw [hCeq, mem_singleton_iff] at hz_cc
      have hz_notV : z ∉ (Subtype.val ⁻¹' V : Set M) :=
        (mem_iInter.1 hz ⟨univ, isClopen_univ, mem_univ xM⟩).2
      exact hz_notV (hz_cc.symm ▸ hxV)
    obtain ⟨W, hWclopen, hxW, hWV⟩ := hclopen_basis
    let W' : Set X := Subtype.val '' W
    have hW'cl : IsClosed W' :=
      hMcl.isClosedEmbedding_subtypeVal.isClosedMap _ hWclopen.isClosed
    have hW'open : IsOpen W' := by
      have hW'sub : W' ⊆ V := by
        rintro _ ⟨z, hzW, rfl⟩
        exact hWV hzW
      obtain ⟨O, hOo, hOW⟩ := isOpen_induced_iff.1 hWclopen.isOpen
      have hEq : W' = O ∩ V := by
        apply Subset.antisymm
        · rintro _ ⟨z, hzW, rfl⟩
          have hzO : z ∈ Subtype.val ⁻¹' O := by rwa [hOW]
          exact ⟨hzO, hWV hzW⟩
        · intro a ⟨haO, haV⟩
          have haM : a ∈ M := subset_closure haV
          have : (⟨a, haM⟩ : M) ∈ W := by rwa [← hOW]
          exact ⟨⟨a, haM⟩, this, rfl⟩
      rw [hEq]
      exact hOo.inter hVo
    have hW'ne : W'.Nonempty := ⟨x, xM, hxW, rfl⟩
    have hW'univ : W' = univ := isClopen_iff.1 ⟨hW'cl, hW'open⟩ |>.resolve_left hW'ne.ne_empty
    have hyW' : y ∈ W' := hW'univ.symm ▸ mem_univ y
    rcases hyW' with ⟨z, -, rfl⟩
    exact hyU (hMsub z.property)

/-- A compact Hausdorff connected space failing the countable chain condition has no countable
dispersion set. -/
private theorem not_hasCountableDispersionSet_of_compact_t2_connected_not_ccc {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [PreconnectedSpace X]
    (hnotccc : ¬∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ¬HasCountableDispersionSet X := by
  push Not at hnotccc
  obtain ⟨S, hSopen, hSdisj, hSunc⟩ := hnotccc
  have hproper : ∀ s : S, s.val ≠ univ := by
    intro s hs
    have hSnt : ∃ t ∈ S, t ≠ s.val := by
      by_contra h
      push Not at h
      have hsub : S ⊆ {s.val} := fun t ht ↦ mem_singleton_iff.2 (h t ht)
      exact hSunc ((finite_singleton s.val).countable.mono hsub)
    obtain ⟨t, htS, hts⟩ := hSnt
    obtain ⟨x, hxt⟩ := (hSopen t htS).2
    have hxs : x ∈ s.val := hs.symm ▸ mem_univ x
    exact disjoint_left.1 (hSdisj htS s.property hts) hxt hxs
  choose C hCsub hCconn hCnt using fun s : S ↦
    exists_nontrivial_preconnected_subset_of_isOpen (hSopen s.val s.property).1
      (hSopen s.val s.property).2 (hproper s)
  refine not_hasCountableDispersionSet_of_disjoint_family
    (fun h ↦ hSunc (Set.countable_coe_iff.1 h)) C hCconn hCnt ?_
  intro s t hst
  have hst' : s.val ≠ t.val := fun h ↦ hst (Subtype.ext h)
  exact (hSdisj s.property t.property hst').mono (hCsub s) (hCsub t)

/-- `ℝ` is uncountable. -/
private theorem not_countable_real : ¬Countable ℝ := fun h ↦ by
  have hle : #ℝ ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_real] at hle
  exact (Cardinal.aleph0_lt_continuum).not_ge hle

/-! ## 1. `CompactHausdorffBatch8EfimovDiversity2` (4 provable; 16 blocked by opaque `Space`) -/

section EfimovDiversity2

/-- `EfimovNonTightOrdADCone.Space h` has no countable dispersion set. -/
theorem efimovNonTightOrdADCone_not_hasCountableDispersionSet (h : Diamond) :
    ¬HasCountableDispersionSet (EfimovNonTightOrdADCone.Space h) := by
  have := EfimovNonTightOrdADCone.compactSpace (h := h)
  have := EfimovNonTightOrdADCone.t2Space (h := h)
  have := EfimovNonTightOrdADCone.preconnectedSpace (h := h)
  exact not_hasCountableDispersionSet_of_compact_t2_connected_not_ccc
    (EfimovNonTightOrdADCone.not_ccc (h := h))

/-- `EfimovNonTightOrdCone.Space h` has no countable dispersion set. -/
theorem efimovNonTightOrdCone_not_hasCountableDispersionSet (h : Diamond) :
    ¬HasCountableDispersionSet (EfimovNonTightOrdCone.Space h) := by
  have := EfimovNonTightOrdCone.compactSpace (h := h)
  have := EfimovNonTightOrdCone.t2Space (h := h)
  have := EfimovNonTightOrdCone.preconnectedSpace (h := h)
  exact not_hasCountableDispersionSet_of_compact_t2_connected_not_ccc
    (EfimovNonTightOrdCone.not_ccc (h := h))

/-- `FedorchukStalkDupFull.Space h` has no countable dispersion set. -/
theorem fedorchukStalkDupFull_not_hasCountableDispersionSet (h : Diamond) :
    ¬HasCountableDispersionSet (FedorchukStalkDupFull.Space h) := by
  have := FedorchukStalkDupFull.instCompactSpace h
  have := FedorchukStalkDupFull.instT2Space h
  have := FedorchukStalkDupFull.preconnectedSpace (h := h)
  exact not_hasCountableDispersionSet_of_compact_t2_connected_not_ccc
    (FedorchukStalkDupFull.not_ccc (h := h))

/-- `FedorchukStalkDupPart.Space h` has no countable dispersion set. -/
theorem fedorchukStalkDupPart_not_hasCountableDispersionSet (h : Diamond) :
    ¬HasCountableDispersionSet (FedorchukStalkDupPart.Space h) := by
  have := FedorchukStalkDupPart.instCompactSpace h
  have := FedorchukStalkDupPart.instT2Space h
  have := FedorchukStalkDupPart.preconnectedSpace (h := h)
  exact not_hasCountableDispersionSet_of_compact_t2_connected_not_ccc
    (FedorchukStalkDupPart.not_ccc (h := h))

end EfimovDiversity2

/-! ## 2. `CofiniteWithDiscreteTail` -/

section CofiniteWithDiscreteTailClosures

open CofiniteWithDiscreteTail

private theorem cofiniteTail_isCompact_of_finite_inr {K : Set CofiniteWithDiscreteTail}
    (hfin : (inr ⁻¹' K).Finite) : IsCompact K := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
  by_cases hreal : (K ∩ range inl).Nonempty
  · obtain ⟨x, hxK, r, rfl⟩ := hreal
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hxK)
    have hUi₀_fin : (inl ⁻¹' U i₀)ᶜ.Finite :=
      (isOpen_iff.1 (hUo i₀)).resolve_left (ne_empty_iff_nonempty.2 ⟨inl r, hi₀⟩)
    have hrem_fin : (K \ U i₀).Finite := by
      refine ((hUi₀_fin.image inl).union (hfin.image inr)).subset ?_
      rintro y ⟨hyK, hyU⟩
      rcases eq_inl_or_inr y with ⟨s, rfl⟩ | ⟨n, rfl⟩
      · exact Or.inl ⟨s, hyU, rfl⟩
      · exact Or.inr ⟨n, hyK, rfl⟩
    obtain ⟨t, ht⟩ := hrem_fin.isCompact.elim_finite_subcover U hUo (sdiff_subset.trans hcov)
    refine ⟨insert i₀ t, fun y hyK ↦ ?_⟩
    by_cases hyU : y ∈ U i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hyU⟩
    · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 (ht ⟨hyK, hyU⟩)
      exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hyj⟩
  · have hKfin : K.Finite := by
      refine (hfin.image inr).subset fun y hyK ↦ ?_
      rcases eq_inl_or_inr y with ⟨r, rfl⟩ | ⟨n, rfl⟩
      · exact (hreal ⟨inl r, hyK, r, rfl⟩).elim
      · exact ⟨n, hyK, rfl⟩
    exact hKfin.isCompact.elim_finite_subcover U hUo hcov

/-- `CofiniteWithDiscreteTail` has cardinality `𝔠`. -/
theorem cofiniteTail_card : #CofiniteWithDiscreteTail = 𝔠 := by
  change #(ℝ ⊕ ℕ) = 𝔠
  rw [Cardinal.mk_sum, Cardinal.lift_uzero, Cardinal.lift_uzero, Cardinal.mk_real,
    Cardinal.mk_denumerable,
    Cardinal.add_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum]

/-- `CofiniteWithDiscreteTail` is σ-compact. -/
theorem cofiniteTail_sigmaCompactSpace : SigmaCompactSpace CofiniteWithDiscreteTail := by
  refine ⟨fun n ↦ range inl ∪ {inr n}, fun n ↦ ?_, ?_⟩
  · apply cofiniteTail_isCompact_of_finite_inr
    refine (finite_singleton n).subset fun k hk ↦ ?_
    rcases hk with ⟨r, hr⟩ | hk
    · exact (inl_ne_inr r k hr).elim
    · exact inr_injective hk
  · ext x
    simp only [mem_iUnion, mem_union, mem_range, mem_singleton_iff, mem_univ, iff_true]
    rcases eq_inl_or_inr x with ⟨r, rfl⟩ | ⟨n, rfl⟩
    · exact ⟨0, Or.inl ⟨r, rfl⟩⟩
    · exact ⟨n, Or.inr rfl⟩

/-- `CofiniteWithDiscreteTail` is locally compact. -/
theorem cofiniteTail_locallyCompactSpace : LocallyCompactSpace CofiniteWithDiscreteTail := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨W, hWs, hWo, hxW⟩ := mem_nhds_iff.1 hs
  let K : Set CofiniteWithDiscreteTail := W ∩ (range inl ∪ {x})
  have hKo : IsOpen K := by
    rw [isOpen_iff]
    refine Or.inr ?_
    have hWf : (inl ⁻¹' W)ᶜ.Finite :=
      (isOpen_iff.1 hWo).resolve_left (ne_empty_iff_nonempty.2 ⟨x, hxW⟩)
    refine hWf.subset fun r hr ↦ ?_
    intro hrW
    exact hr ⟨hrW, Or.inl ⟨r, rfl⟩⟩
  have hKc : IsCompact K := by
    apply cofiniteTail_isCompact_of_finite_inr
    refine ((finite_singleton x).preimage inr_injective.injOn).subset fun n hn ↦ ?_
    rcases hn.2 with ⟨r, hr⟩ | hx'
    · exact (inl_ne_inr r n hr).elim
    · exact hx'
  exact ⟨K, hKo.mem_nhds ⟨hxW, Or.inr rfl⟩, inter_subset_left.trans hWs, hKc⟩

/-- `CofiniteWithDiscreteTail` is separable. -/
theorem cofiniteTail_separableSpace : SeparableSpace CofiniteWithDiscreteTail := by
  refine ⟨⟨range (fun n : ℕ ↦ inl (n : ℝ)), countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have hUf : (inl ⁻¹' U)ᶜ.Finite := (isOpen_iff.1 hUo).resolve_left hUne.ne_empty
  have hpre : (fun n : ℕ ↦ (n : ℝ)) ⁻¹' (inl ⁻¹' U)ᶜ |>.Finite :=
    hUf.preimage Nat.cast_injective.injOn
  obtain ⟨n, hn⟩ := hpre.exists_notMem
  exact ⟨inl (n : ℝ), not_not.1 hn, ⟨n, rfl⟩⟩

/-- `CofiniteWithDiscreteTail` is Fréchet–Urysohn. -/
theorem cofiniteTail_frechetUrysohnSpace : FrechetUrysohnSpace CofiniteWithDiscreteTail := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ hxA, tendsto_const_nhds⟩
  · have hinf : (inl ⁻¹' A).Infinite := by
      intro hfin
      have hAcl : IsClosed A := isClosed_iff.2 (Or.inr hfin)
      rw [hAcl.closure_eq] at hx
      exact hxA hx
    have : Infinite ↥(inl ⁻¹' A) := hinf.to_subtype
    let g := Infinite.natEmbedding ↥(inl ⁻¹' A)
    let f : ℕ → ℝ := fun n ↦ (g n).val
    have hfinj : Injective f := fun a b hab ↦ g.injective (Subtype.ext hab)
    refine ⟨fun n ↦ inl (f n), fun n ↦ (g n).property, ?_⟩
    rw [tendsto_nhds]
    intro U hUo hxU
    have hUf : (inl ⁻¹' U)ᶜ.Finite :=
      (isOpen_iff.1 hUo).resolve_left (ne_empty_iff_nonempty.2 ⟨x, hxU⟩)
    have hbad : (f ⁻¹' (inl ⁻¹' U)ᶜ).Finite := hUf.preimage hfinj.injOn
    obtain ⟨N, hN⟩ := hbad.bddAbove
    refine eventually_atTop.2 ⟨N + 1, fun n hn ↦ ?_⟩
    by_contra hnot
    have : n ≤ N := hN hnot
    omega

/-- `CofiniteWithDiscreteTail` is not first-countable. -/
theorem cofiniteTail_not_firstCountableTopology :
    ¬FirstCountableTopology CofiniteWithDiscreteTail := by
  intro hfc
  obtain ⟨b, hb⟩ := (nhds (inl 0)).exists_antitone_basis
  have hopen : ∀ n : ℕ, ∃ U : Set CofiniteWithDiscreteTail,
      IsOpen U ∧ inl 0 ∈ U ∧ U ⊆ b n := fun n ↦
    let ⟨U, hUb, hUo, h0U⟩ := mem_nhds_iff.1 (hb.mem n)
    ⟨U, hUo, h0U, hUb⟩
  choose U hUo h0U hUb using hopen
  have hbad_cnt : (⋃ n : ℕ, (inl ⁻¹' U n)ᶜ).Countable :=
    countable_iUnion fun n ↦
      ((isOpen_iff.1 (hUo n)).resolve_left (ne_empty_iff_nonempty.2 ⟨inl 0, h0U n⟩)).countable
  have hex : ∃ r : ℝ, r ≠ 0 ∧ r ∉ ⋃ n : ℕ, (inl ⁻¹' U n)ᶜ := by
    by_contra hall
    push Not at hall
    have huniv : ({(0 : ℝ)} ∪ ⋃ n : ℕ, (inl ⁻¹' U n)ᶜ) = univ := by
      ext r
      simp only [mem_union, mem_singleton_iff, mem_univ, iff_true]
      by_cases h0 : r = 0
      · exact Or.inl h0
      · exact Or.inr (hall r h0)
    have hcnt : (univ : Set ℝ).Countable :=
      huniv ▸ (countable_singleton (0 : ℝ)).union hbad_cnt
    exact not_countable_real (countable_univ_iff.1 hcnt)
  obtain ⟨r, hr0, hrnot⟩ := hex
  have hVo : IsOpen ({inl r}ᶜ : Set CofiniteWithDiscreteTail) := isClosed_singleton.isOpen_compl
  have h0V : inl 0 ∈ ({inl r}ᶜ : Set CofiniteWithDiscreteTail) :=
    fun h ↦ hr0 (inl_injective h).symm
  obtain ⟨n, hn⟩ := hb.mem_iff.1 (hVo.mem_nhds h0V)
  have hrU : inl r ∈ U n := by
    by_contra hnot
    exact hrnot (mem_iUnion.2 ⟨n, hnot⟩)
  exact hn (hUb n hrU) rfl

/-- `CofiniteWithDiscreteTail` is not a KC space. -/
theorem cofiniteTail_not_kcSpace : ¬KCSpace CofiniteWithDiscreteTail := by
  intro hkc
  have hcomp : IsCompact (range inl) := by
    apply cofiniteTail_isCompact_of_finite_inr
    have heq : inr ⁻¹' range inl = ∅ := by
      ext n; simp only [mem_preimage, mem_range, mem_empty_iff_false, iff_false]
      rintro ⟨r, hr⟩; exact inl_ne_inr r n hr
    rw [heq]; exact finite_empty
  have hcl : IsClosed (range inl) := hkc.isClosed_of_isCompact (range inl) hcomp
  rcases isClosed_iff.1 hcl with huniv | hfin
  · have : inr 0 ∈ range inl := huniv.symm ▸ mem_univ _
    rcases this with ⟨r, hr⟩
    exact inl_ne_inr r 0 hr
  · rw [preimage_range] at hfin
    exact not_countable_real (countable_univ_iff.1 hfin.countable)

/-- `CofiniteWithDiscreteTail` does not have unique sequential limits. -/
theorem cofiniteTail_not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace CofiniteWithDiscreteTail := by
  intro hu
  have htend (x : CofiniteWithDiscreteTail) :
      Tendsto (fun n : ℕ ↦ inl (n : ℝ)) atTop (𝓝 x) := by
    rw [tendsto_nhds]
    intro U hUo hxU
    have hUf : (inl ⁻¹' U)ᶜ.Finite :=
      (isOpen_iff.1 hUo).resolve_left (ne_empty_iff_nonempty.2 ⟨x, hxU⟩)
    have hbad : ((fun n : ℕ ↦ (n : ℝ)) ⁻¹' (inl ⁻¹' U)ᶜ).Finite :=
      hUf.preimage Nat.cast_injective.injOn
    obtain ⟨N, hN⟩ := hbad.bddAbove
    refine eventually_atTop.2 ⟨N + 1, fun n hn ↦ ?_⟩
    by_contra hnot
    have : n ≤ N := hN hnot
    omega
  exact inl_ne_inr 0 0 (hu.eq_of_tendsto (htend (inl 0)) (htend (inr 0)))

/-- `CofiniteWithDiscreteTail` is second category. -/
theorem cofiniteTail_secondCategory : ¬IsMeagre (univ : Set CofiniteWithDiscreteTail) := by
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnd, hScnt, hScov⟩ := hm
  have hfin : ∀ s ∈ S, (inl ⁻¹' closure s).Finite := fun s hs ↦ by
    rcases isClosed_iff.1 (isClosed_closure (s := s)) with huniv | hfin
    · have hemp : interior (closure s) = ∅ := hSnd s hs
      rw [huniv, interior_univ] at hemp
      exact absurd (eq_empty_iff_forall_notMem.1 hemp (inl 0)) (not_not.2 trivial)
    · exact hfin
  have hcnt : (⋃ s ∈ S, inl ⁻¹' closure s).Countable :=
    Set.Countable.biUnion hScnt fun s hs ↦ (hfin s hs).countable
  have huniv : (univ : Set ℝ) ⊆ ⋃ s ∈ S, inl ⁻¹' closure s := fun r _ ↦ by
    obtain ⟨s, hsS, hrs⟩ := mem_sUnion.1 (hScov (mem_univ (inl r)))
    exact mem_biUnion hsS (subset_closure hrs)
  exact not_countable_real (countable_univ_iff.1 (hcnt.mono huniv))

/-- `CofiniteWithDiscreteTail` has no countable dispersion set. -/
theorem cofiniteTail_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet CofiniteWithDiscreteTail := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hDreal : (inl ⁻¹' D).Countable := hDcnt.preimage inl_injective
  have hinf : (inl ⁻¹' D)ᶜ.Infinite := fun hfin ↦ by
    have huniv : (univ : Set ℝ) = (inl ⁻¹' D) ∪ (inl ⁻¹' D)ᶜ := (union_compl_self _).symm
    exact not_countable_real (countable_univ_iff.1 (huniv ▸ hDreal.union hfin.countable))
  obtain ⟨r₁, hr₁, r₂, hr₂, hrne⟩ := hinf.nontrivial
  have hconn : IsPreconnected (Dᶜ : Set CofiniteWithDiscreteTail) := by
    intro U V hUo hVo hcov ⟨x, hxD, hxU⟩ ⟨y, hyD, hyV⟩
    have hUf : (inl ⁻¹' U)ᶜ.Finite :=
      (isOpen_iff.1 hUo).resolve_left (ne_empty_iff_nonempty.2 ⟨x, hxU⟩)
    have hVf : (inl ⁻¹' V)ᶜ.Finite :=
      (isOpen_iff.1 hVo).resolve_left (ne_empty_iff_nonempty.2 ⟨y, hyV⟩)
    have hbad : ((inl ⁻¹' U)ᶜ ∪ (inl ⁻¹' V)ᶜ ∪ inl ⁻¹' D).Countable :=
      (hUf.countable.union hVf.countable).union hDreal
    have hex : ∃ r : ℝ, r ∉ (inl ⁻¹' U)ᶜ ∪ (inl ⁻¹' V)ᶜ ∪ inl ⁻¹' D := by
      by_contra hall
      push Not at hall
      exact not_countable_real (countable_univ_iff.1 (hbad.mono fun r _ ↦ hall r))
    obtain ⟨r, hr⟩ := hex
    simp only [mem_union, mem_compl_iff, mem_preimage, not_or, not_not] at hr
    exact ⟨inl r, hr.2, hr.1.1, hr.1.2⟩
  exact hrne (inl_injective (hDtd Dᶜ Subset.rfl hconn hr₁ hr₂))

/-- `CofiniteWithDiscreteTail` is coherent (every intersection of compact sets is compact). -/
theorem cofiniteTail_coherentSpace : CoherentSpace CofiniteWithDiscreteTail := by
  classical
  refine ⟨fun K₁ K₂ hK₁ _ hK₂ _ ↦ ?_⟩
  -- Every compact subset has finite trace on `range inr`.
  have hfin₁ : (inr ⁻¹' K₁).Finite := by
    let U (n : ℕ) : Set CofiniteWithDiscreteTail := insert (inr n) (range inl)
    have hUo (n : ℕ) : IsOpen (U n) := by
      rw [isOpen_iff]; right
      have hpre : inl ⁻¹' U n = univ := by ext r; simp only [mem_preimage, mem_insert_iff,
          mem_range, exists_apply_eq_apply, or_true, mem_univ, U]
      rw [hpre, compl_univ]; exact finite_empty
    have hcov : K₁ ⊆ ⋃ n : ℕ, U n := fun x _ ↦ by
      cases x with
      | inl r => exact mem_iUnion.2 ⟨0, Or.inr ⟨r, rfl⟩⟩
      | inr n => exact mem_iUnion.2 ⟨n, Or.inl rfl⟩
    obtain ⟨t, ht⟩ := hK₁.elim_finite_subcover U hUo hcov
    refine t.finite_toSet.subset fun n hn ↦ ?_
    obtain ⟨m, hm, hmem⟩ := mem_iUnion₂.1 (ht hn)
    rcases hmem with hEq | ⟨r, hr⟩
    · cases hEq; exact hm
    · cases hr
  have hfin : (inr ⁻¹' (K₁ ∩ K₂)).Finite := hfin₁.subset (preimage_mono inter_subset_left)
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  by_cases hne : ∃ i : ι, (U i).Nonempty
  · obtain ⟨i₀, hi₀⟩ := hne
    have hfinU₀ : (inl ⁻¹' U i₀).Finiteᶜ ∨ (inl ⁻¹' U i₀)ᶜ.Finite :=
      Or.inr ((isOpen_iff.1 (hUo i₀)).resolve_left hi₀.ne_empty)
    have hbad_inl : ((inl ⁻¹' (K₁ ∩ K₂)) \ (inl ⁻¹' U i₀)).Finite :=
      ((isOpen_iff.1 (hUo i₀)).resolve_left hi₀.ne_empty).subset fun _ h ↦ h.2
    have hbad : ((K₁ ∩ K₂) \ U i₀).Finite := by
      have hsub : (K₁ ∩ K₂) \ U i₀ ⊆
          (inl '' ((inl ⁻¹' (K₁ ∩ K₂)) \ (inl ⁻¹' U i₀))) ∪ (inr '' (inr ⁻¹' (K₁ ∩ K₂))) := by
        intro x ⟨hxK, hxU⟩
        cases x with
        | inl r => exact Or.inl ⟨r, ⟨hxK, hxU⟩, rfl⟩
        | inr n => exact Or.inr ⟨n, hxK, rfl⟩
      exact ((hbad_inl.image _).union (hfin.image _)).subset hsub
    have hex : ∀ x : ↥((K₁ ∩ K₂) \ U i₀), ∃ i : ι, x.val ∈ U i := fun x ↦
      mem_iUnion.1 (hcov x.property.1)
    choose f hf using hex
    let _ : Fintype ↥((K₁ ∩ K₂) \ U i₀) := hbad.fintype
    refine ⟨insert i₀ (Finset.univ.image f), fun x hx ↦ ?_⟩
    by_cases hx₀ : x ∈ U i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hx₀⟩
    · exact mem_iUnion₂.2 ⟨f ⟨x, hx, hx₀⟩,
        Finset.mem_insert_of_mem (Finset.mem_image_of_mem f (Finset.mem_univ _)), hf ⟨x, hx, hx₀⟩⟩
  · push Not at hne
    refine ⟨∅, fun x hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hx)
    exact (hne i ▸ hi).elim

end CofiniteWithDiscreteTailClosures

/-! ## 3. `CompactT1NonCompactOpenHomeoSpace` -/

section CompactT1NonCompactOpenHomeoSpaceClosures

open Spaces.CompactT1NonCompactOpenHomeoSpace
open Spaces.CompactT1NonCompactOpenHomeoSpace.Point

private theorem compactT1_isOpen_cell (i : ℕ) (j : ℤ) : IsOpen ({cell i j} : Set Point) :=
  ⟨fun h ↦ by simp at h, fun h ↦ by simp at h⟩

private theorem compactT1_isCompact_of_cofinite_at {K : Set Point} {p : Point} (hp : p ∈ K)
    (h : ∀ U : Set Point, IsOpen U → p ∈ U → (K \ U).Finite) : IsCompact K := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hp)
  obtain ⟨t, ht⟩ := (h _ (hUo i) hi).isCompact.elim_finite_subcover U hUo (sdiff_subset.trans hcov)
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hxi⟩
  · obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.1 (ht ⟨hx, hxi⟩)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hjx⟩

private theorem compactT1_countable : Countable Point := by
  let f : Point → Option (Option (ℕ × ℤ))
    | apex => none
    | infinity => some none
    | cell i j => some (some (i, j))
  have hfinj : Injective f := by
    intro a b h
    cases a <;> cases b <;> dsimp [f] at h
    · rfl
    · cases h
    · cases h
    · cases h
    · rfl
    · cases h
    · cases h
    · cases h
    · cases h; rfl
  exact hfinj.countable

private theorem compactT1_not_t2Space : ¬T2Space Point := fun _ ↦
  inversion_fails HomeoGroups.compact_t2_compactOpenHomeoGroup

private theorem compactT1_half_infinite : half.Infinite := by
  intro hfin
  apply compactT1_not_t2Space
  refine ⟨fun x y hxy ↦ ?_⟩
  have ha_open : IsOpen ({apex} : Set Point) :=
    ⟨fun h ↦ by simp only [mem_singleton_iff, reduceCtorEq] at h, fun _ ↦ hfin.subset sdiff_subset⟩
  cases x with
  | cell i j =>
    exact ⟨{cell i j}, {cell i j}ᶜ, compactT1_isOpen_cell i j, isClosed_singleton.isOpen_compl,
      rfl, hxy.symm, disjoint_compl_right⟩
  | apex =>
    exact ⟨{apex}, {apex}ᶜ, ha_open, isClosed_singleton.isOpen_compl,
      rfl, hxy.symm, disjoint_compl_right⟩
  | infinity =>
    cases y with
    | infinity => exact (hxy rfl).elim
    | apex =>
      exact ⟨{apex}ᶜ, {apex}, isClosed_singleton.isOpen_compl, ha_open,
        hxy, rfl, disjoint_compl_left⟩
    | cell i j =>
      exact ⟨{cell i j}ᶜ, {cell i j}, isClosed_singleton.isOpen_compl, compactT1_isOpen_cell i j,
        hxy, rfl, disjoint_compl_left⟩

/-- `CompactT1NonCompactOpenHomeoSpace.Point` is second-countable. -/
theorem compactT1_secondCountableTopology : SecondCountableTopology Point := by
  classical
  have : Countable Point := compactT1_countable
  have : Countable (Finset Point) :=
    Function.Surjective.countable (f := List.toFinset) fun F ↦ ⟨F.toList, Finset.toList_toFinset F⟩
  let B₁ : Set (Set Point) := range fun p : ℕ × ℤ ↦ ({cell p.1 p.2} : Set Point)
  let B₂ : Set (Set Point) := range fun F : Finset Point ↦ (Fᶜ : Set Point)
  let B₃ : Set (Set Point) :=
    range fun F : Finset Point ↦ insert apex (half \ (insert infinity F : Set Point))
  refine ⟨⟨B₁ ∪ B₂ ∪ B₃, ?_, ?_⟩⟩
  · exact ((countable_range _).union (countable_range _)).union (countable_range _)
  · refine (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_).eq_generateFrom
    · rintro U ((⟨⟨i, j⟩, rfl⟩ | ⟨F, rfl⟩) | ⟨F, rfl⟩)
      · exact compactT1_isOpen_cell i j
      · exact F.finite_toSet.isClosed.isOpen_compl
      · refine ⟨fun h ↦ ?_, fun _ ↦ ?_⟩
        · rcases h with h1 | ⟨-, h2⟩
          · cases h1
          · exact (h2 (Or.inl rfl)).elim
        · exact ((F.finite_toSet).insert infinity).subset fun x hx ↦ by
            by_contra hnot
            exact hx.2 (Or.inr ⟨hx.1, hnot⟩)
    · intro x U hxU hUo
      cases x with
      | cell i j =>
        exact ⟨{cell i j}, Or.inl (Or.inl ⟨(i, j), rfl⟩), rfl, singleton_subset_iff.2 hxU⟩
      | infinity =>
        let F : Finset Point := (hUo.1 hxU).toFinset
        refine ⟨(Fᶜ : Set Point), Or.inl (Or.inr ⟨F, rfl⟩), ?_, ?_⟩
        · simp only [Finite.coe_toFinset, compl_compl, hxU, F]
        · intro y hy
          simpa [F] using hy
      | apex =>
        let F : Finset Point := (hUo.2 hxU).toFinset
        refine ⟨insert apex (half \ (insert infinity F : Set Point)), Or.inr ⟨F, rfl⟩,
          Or.inl rfl, ?_⟩
        rintro y (rfl | ⟨hyh, hynot⟩)
        · exact hxU
        · by_contra hyU
          exact hynot (Or.inr (by simp [F, hyh, hyU]))

/-- `CompactT1NonCompactOpenHomeoSpace.Point` is locally compact. -/
theorem compactT1_locallyCompactSpace : LocallyCompactSpace Point := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨W, hWs, hWo, hxW⟩ := mem_nhds_iff.1 hs
  cases x with
  | cell i j =>
    exact ⟨{cell i j}, (compactT1_isOpen_cell i j).mem_nhds rfl,
      (singleton_subset_iff.2 hxW).trans hWs, isCompact_singleton⟩
  | infinity =>
    have hKc : IsCompact W := compactT1_isCompact_of_cofinite_at hxW fun U hUo hiU ↦
      (hUo.1 hiU).subset fun y hy ↦ hy.2
    exact ⟨W, hWo.mem_nhds hxW, hWs, hKc⟩
  | apex =>
    let H : Set Point := insert apex (half \ {infinity})
    have hHo : IsOpen H := by
      refine ⟨fun h ↦ ?_, fun _ ↦ ?_⟩
      · rcases h with h1 | ⟨-, h2⟩
        · cases h1
        · exact (h2 rfl).elim
      · exact (finite_singleton infinity).subset fun y hy ↦ by
          by_contra hnot
          exact hy.2 (Or.inr ⟨hy.1, hnot⟩)
    have hKc : IsCompact (H ∩ W) :=
      compactT1_isCompact_of_cofinite_at ⟨Or.inl rfl, hxW⟩ fun U hUo haU ↦
        ((hUo.2 haU).insert apex).subset fun y hy ↦ by
          rcases hy.1.1 with rfl | ⟨hyh, -⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨hyh, hy.2⟩
    exact ⟨H ∩ W, (hHo.inter hWo).mem_nhds ⟨Or.inl rfl, hxW⟩,
      inter_subset_right.trans hWs, hKc⟩

/-- `CompactT1NonCompactOpenHomeoSpace.Point` is scattered. -/
theorem compactT1_scatteredSpace : ScatteredSpace Point := by
  refine ⟨fun A hA ↦ ?_⟩
  by_contra hne
  obtain ⟨x, hxA⟩ := ne_empty_iff_nonempty.1 hne
  by_cases hcell : ∃ i j, cell i j ∈ A
  · obtain ⟨i, j, hij⟩ := hcell
    have hacc := hA (cell i j) hij
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, hy1, hy2⟩ := hacc {cell i j} ((compactT1_isOpen_cell i j).mem_nhds rfl)
    exact hy2 (mem_singleton_iff.1 hy1.1)
  · push Not at hcell
    have hAsub : A ⊆ {apex, infinity} := fun z hzA ↦ by
      cases z with
      | apex => exact Or.inl rfl
      | infinity => exact Or.inr rfl
      | cell i j => exact (hcell i j hzA).elim
    have hAfin : A.Finite := ((finite_singleton infinity).insert apex).subset hAsub
    have hacc := hA x hxA
    rw [accPt_iff_nhds] at hacc
    have hUo : IsOpen ((A \ {x})ᶜ : Set Point) := (hAfin.sdiff).isClosed.isOpen_compl
    obtain ⟨y, hyU, hyne⟩ := hacc _ (hUo.mem_nhds fun h ↦ h.2 rfl)
    exact hyU.1 ⟨hyU.2, hyne⟩

/-- `CompactT1NonCompactOpenHomeoSpace.Point` is totally disconnected. -/
theorem compactT1_totallyDisconnectedSpace : TotallyDisconnectedSpace Point := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hxy
  have hsep_cell : ∀ i j, cell i j ∈ s → False := fun i j hij ↦ by
    have hclopen : IsClopen ({cell i j} : Set Point) :=
      ⟨isClosed_singleton, compactT1_isOpen_cell i j⟩
    have hcov : s ⊆ ({cell i j} : Set Point) ∪ ({cell i j}ᶜ : Set Point) := fun z _ ↦
      em (z = cell i j)
    have hsub := hs.subset_left_of_subset_union hclopen.isOpen hclopen.isClosed.isOpen_compl
      (by simp) hcov ⟨cell i j, hij, rfl⟩
    by_cases hne : x = cell i j
    · subst hne
      exact hxy ((mem_singleton_iff.1 (hsub hy)).symm)
    · exact hne (mem_singleton_iff.1 (hsub hx))
  have hs_sub : s ⊆ {apex, infinity} := fun z hz ↦ by
    cases z with
    | apex => exact Or.inl rfl
    | infinity => exact Or.inr rfl
    | cell i j => exact (hsep_cell i j hz).elim
  have hU : IsOpen ({y}ᶜ : Set Point) := isClosed_singleton.isOpen_compl
  have hV : IsOpen ({x}ᶜ : Set Point) := isClosed_singleton.isOpen_compl
  have hcov : s ⊆ ({y}ᶜ : Set Point) ∪ ({x}ᶜ : Set Point) := fun z _ ↦ by
    by_cases hzy : z = y
    · exact Or.inr (fun hzx ↦ hxy (hzx.symm.trans hzy))
    · exact Or.inl hzy
  obtain ⟨z, hzs, hzy, hzx⟩ := hs _ _ hU hV hcov ⟨x, hx, hxy⟩ ⟨y, hy, fun h ↦ hxy h.symm⟩
  rcases hs_sub hzs with rfl | rfl
  · rcases hs_sub hx with hx' | hx' <;> rcases hs_sub hy with hy' | hy'
    · exact hxy (hx'.trans hy'.symm)
    · exact hzx hx'.symm
    · exact hzy hy'.symm
    · exact hxy (hx'.trans hy'.symm)
  · rcases hs_sub hx with hx' | hx' <;> rcases hs_sub hy with hy' | hy'
    · exact hxy (hx'.trans hy'.symm)
    · exact hzy hy'.symm
    · exact hzx hx'.symm
    · exact hxy (hx'.trans hy'.symm)

/-- `CompactT1NonCompactOpenHomeoSpace.Point` is not locally connected. -/
theorem compactT1_not_locallyConnectedSpace : ¬LocallyConnectedSpace Point := by
  intro hlc
  have : TotallyDisconnectedSpace Point := compactT1_totallyDisconnectedSpace
  obtain ⟨U, hUmem, hUconn, -⟩ :=
    locallyConnectedSpace_iff_connected_subsets.1 hlc infinity univ univ_mem
  obtain ⟨V, hVU, hVo, hiV⟩ := mem_nhds_iff.1 hUmem
  have hVsub : V.Subsingleton :=
    (TotallyDisconnectedSpace.isTotallyDisconnected_univ U (subset_univ _) hUconn).anti hVU
  have hVfin : V.Finite := hVsub.finite
  have hVcfin : Vᶜ.Finite := hVo.1 hiV
  have huniv_fin : (univ : Set Point).Finite := (union_compl_self V) ▸ hVfin.union hVcfin
  have hinj : Injective (fun n : ℕ ↦ cell n 0) := fun a b h ↦ by cases h; rfl
  have hinf : Infinite Point := Infinite.of_injective _ hinj
  exact hinf.not_finite (finite_univ_iff.1 huniv_fin)

/-- `CompactT1NonCompactOpenHomeoSpace.Point` is not extremally disconnected. -/
theorem compactT1_not_extremallyDisconnected : ¬ExtremallyDisconnected Point := by
  intro hed
  let U : Set Point := {p | ∃ n : ℕ, p = cell (2 * n) (-1)}
  have hUo : IsOpen U := by
    refine ⟨?_, ?_⟩
    · rintro ⟨_, h⟩; cases h
    · rintro ⟨_, h⟩; cases h
  have hcl_open : IsOpen (closure U) := hed.open_closure U hUo
  have hi_cl : infinity ∈ closure U := by
    rw [mem_closure_iff]
    intro V hVo hiV
    have hVfin : Vᶜ.Finite := hVo.1 hiV
    have hinj : Injective (fun n : ℕ ↦ cell (2 * n) (-1)) := fun a b h ↦ by
      have : 2 * a = 2 * b := by injection h
      omega
    have hpre : ((fun n : ℕ ↦ cell (2 * n) (-1)) ⁻¹' Vᶜ).Finite :=
      hVfin.preimage hinj.injOn
    obtain ⟨n, hn⟩ := hpre.exists_notMem
    exact ⟨cell (2 * n) (-1), not_not.1 hn, ⟨n, rfl⟩⟩
  have hcl_cfin : (closure U)ᶜ.Finite := hcl_open.1 hi_cl
  have hodd_disj : ∀ n : ℕ, cell (2 * n + 1) (-1) ∉ closure U := fun n hmem ↦ by
    obtain ⟨z, hz1, hzU⟩ := mem_closure_iff.1 hmem {cell (2 * n + 1) (-1)}
      (compactT1_isOpen_cell _ _) rfl
    rcases hzU with ⟨m, hm⟩
    have heq : cell (2 * n + 1) (-1) = cell (2 * m) (-1) := (mem_singleton_iff.1 hz1).symm.trans hm
    have : 2 * n + 1 = 2 * m := by injection heq
    omega
  have hinj_odd : Injective (fun n : ℕ ↦ cell (2 * n + 1) (-1)) := fun a b h ↦ by
    have : 2 * a + 1 = 2 * b + 1 := by injection h
    omega
  have hinf : (closure U)ᶜ.Infinite :=
    (infinite_range_of_injective hinj_odd).mono (by rintro _ ⟨n, rfl⟩; exact hodd_disj n)
  exact hinf hcl_cfin

/-- `CompactT1NonCompactOpenHomeoSpace.Point` is not semiregular. -/
theorem compactT1_not_semiregularSpace : ¬SemiregularSpace Point := by
  intro hsr
  have hUo : IsOpen ({apex}ᶜ : Set Point) := isClosed_singleton.isOpen_compl
  have hiU : infinity ∈ ({apex}ᶜ : Set Point) := by intro h; cases h
  obtain ⟨V, hVreg, hiV, hVU⟩ :=
    (semiregularSpace_iff Point).1 hsr |>.isOpen_iff.1 hUo infinity hiU
  have hVo : IsOpen V := hVreg ▸ isOpen_interior
  have hVcfin : Vᶜ.Finite := hVo.1 hiV
  have ha_cl : apex ∈ closure V := by
    rw [mem_closure_iff]
    intro W hWo haW
    have hWfin : (half \ W).Finite := hWo.2 haW
    have hbad : (Vᶜ ∪ (half \ W)).Finite := hVcfin.union hWfin
    have hrem : (half \ (Vᶜ ∪ (half \ W))).Infinite := compactT1_half_infinite.sdiff hbad
    obtain ⟨z, hzh, hznot⟩ := hrem.nonempty
    simp only [mem_union, mem_compl_iff, Set.mem_sdiff, not_or, not_not, not_and] at hznot
    exact ⟨z, hznot.2 hzh, hznot.1⟩
  have hcl_open : IsOpen (closure V) := by
    refine ⟨fun _ ↦ hVcfin.subset (compl_subset_compl.2 subset_closure), fun _ ↦ ?_⟩
    exact hVcfin.subset fun x hx ↦ fun hxV ↦ hx.2 (subset_closure hxV)
  have ha_int : apex ∈ interior (closure V) :=
    hcl_open.interior_eq.symm ▸ ha_cl
  rw [hVreg] at ha_int
  exact hVU ha_int rfl

/-- `CompactT1NonCompactOpenHomeoSpace.Point` does not have unique sequential limits. -/
theorem compactT1_not_uniqueSequentialLimitsSpace : ¬UniqueSequentialLimitsSpace Point := by
  intro hu
  have hinf : (half \ ({apex, infinity} : Set Point)).Infinite :=
    compactT1_half_infinite.sdiff ((finite_singleton infinity).insert apex)
  have : Infinite ↥(half \ ({apex, infinity} : Set Point)) := hinf.to_subtype
  let g := Infinite.natEmbedding ↥(half \ ({apex, infinity} : Set Point))
  let f : ℕ → Point := fun n ↦ (g n).val
  have hfinj : Injective f := fun a b hab ↦ g.injective (Subtype.ext hab)
  have h1 : Tendsto f atTop (𝓝 apex) := by
    rw [tendsto_nhds]
    intro U hUo haU
    have hbad : (f ⁻¹' (half \ U)).Finite := (hUo.2 haU).preimage hfinj.injOn
    obtain ⟨N, hN⟩ := hbad.bddAbove
    refine eventually_atTop.2 ⟨N + 1, fun n hn ↦ ?_⟩
    by_contra hnot
    have : n ≤ N := hN ⟨(g n).property.1, hnot⟩
    omega
  have h2 : Tendsto f atTop (𝓝 infinity) := by
    rw [tendsto_nhds]
    intro U hUo hiU
    have hbad : (f ⁻¹' Uᶜ).Finite := (hUo.1 hiU).preimage hfinj.injOn
    obtain ⟨N, hN⟩ := hbad.bddAbove
    refine eventually_atTop.2 ⟨N + 1, fun n hn ↦ ?_⟩
    by_contra hnot
    have : n ≤ N := hN hnot
    omega
  have heq : apex = infinity := hu.eq_of_tendsto h1 h2
  cases heq

/-- `CompactT1NonCompactOpenHomeoSpace.Point` is not a KC space. -/
theorem compactT1_not_kcSpace : ¬KCSpace Point := by
  intro hkc
  have hinf : (half \ ({apex, infinity} : Set Point)).Infinite :=
    compactT1_half_infinite.sdiff ((finite_singleton infinity).insert apex)
  have : Infinite ↥(half \ ({apex, infinity} : Set Point)) := hinf.to_subtype
  let g := Infinite.natEmbedding ↥(half \ ({apex, infinity} : Set Point))
  let f : ℕ → Point := fun n ↦ (g n).val
  let K : Set Point := insert apex (range f)
  have hKc : IsCompact K := compactT1_isCompact_of_cofinite_at (Or.inl rfl) fun U hUo haU ↦
    ((hUo.2 haU).insert apex).subset fun y hy ↦ by
      rcases hy.1 with rfl | ⟨n, rfl⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨(g n).property.1, hy.2⟩
  have hKcl : IsClosed K := hkc.isClosed_of_isCompact K hKc
  have hi_notK : infinity ∉ K := by
    rintro (h | ⟨n, hn⟩)
    · cases h
    · exact (g n).property.2 (Or.inr (mem_singleton_iff.2 hn))
  have hKfin : K.Finite := by
    have hco : IsOpen Kᶜ := hKcl.isOpen_compl
    simpa only [compl_compl] using hco.1 hi_notK
  have hfinj : Injective f := fun a b hab ↦ g.injective (Subtype.ext hab)
  exact (infinite_range_of_injective hfinj).mono (subset_insert apex (range f)) hKfin

/-- `CompactT1NonCompactOpenHomeoSpace.Point` is second category. -/
theorem compactT1_secondCategory : ¬IsMeagre (univ : Set Point) :=
  have : HasIsolatedPoint Point := ⟨⟨cell 0 0, compactT1_isOpen_cell 0 0⟩⟩
  not_isMeagre_univ_of_hasIsolatedPoint

end CompactT1NonCompactOpenHomeoSpaceClosures

/-! ## 4. `ReverseNatExtensionOmegaOne` -/

section ReverseNatExtensionOmegaOneClosures

open ReverseNatExtension

private theorem isCompact_upTo_omegaOne (n : ℕ) :
    IsCompact (upTo (X := OmegaOne) n) := by
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
  have hmem : inr n ∈ upTo (X := OmegaOne) n := show n ≤ n from le_rfl
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hmem)
  refine ⟨{i}, fun x hx ↦ mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  cases x with
  | inl α => exact (hUo i).2.2 ⟨n, hi⟩ α
  | inr k => exact (hUo i).2.1 n k hx hi

/-- `ReverseNatExtensionOmegaOne` has cardinality `ℵ₁`. -/
theorem reverseNatExtensionOmegaOne_card : #ReverseNatExtensionOmegaOne = ℵ₁ := by
  change #(OmegaOne ⊕ ℕ) = ℵ₁
  rw [Cardinal.mk_sum, Cardinal.lift_uzero, Cardinal.lift_uzero, OrdinalCardinalities.omegaOne,
    Cardinal.mk_denumerable,
    Cardinal.add_eq_left (Cardinal.aleph0_le_aleph 1) (Cardinal.aleph0_le_aleph 1)]

/-- `ReverseNatExtensionOmegaOne` has cardinality at most `2 ^ 𝔠`. -/
theorem reverseNatExtensionOmegaOne_card_le : #ReverseNatExtensionOmegaOne ≤ 2 ^ 𝔠 := by
  rw [reverseNatExtensionOmegaOne_card]
  exact Cardinal.aleph_one_le_continuum.trans (Cardinal.cantor 𝔠).le

/-- `ReverseNatExtensionOmegaOne` is σ-compact. -/
theorem reverseNatExtensionOmegaOne_sigmaCompactSpace :
    SigmaCompactSpace ReverseNatExtensionOmegaOne := by
  refine ⟨fun n ↦ upTo (X := OmegaOne) n, isCompact_upTo_omegaOne, ?_⟩
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  cases x with
  | inl _ => exact ⟨0, trivial⟩
  | inr n => exact ⟨n, show n ≤ n from le_rfl⟩

/-- `ReverseNatExtensionOmegaOne` is locally compact. -/
theorem reverseNatExtensionOmegaOne_locallyCompactSpace :
    LocallyCompactSpace ReverseNatExtensionOmegaOne := by
  have : LocallyCompactSpace OmegaOne := inferInstance
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨W, hWs, hWo, hxW⟩ := mem_nhds_iff.1 hs
  cases x with
  | inl α =>
    obtain ⟨K, hKnhd, hKW, hKc⟩ :=
      LocallyCompactSpace.local_compact_nhds α (inl ⁻¹' W) (hWo.1.mem_nhds hxW)
    refine ⟨inl '' K, ?_, (image_subset_iff.2 hKW).trans hWs, hKc.image continuous_inl⟩
    obtain ⟨V, hVK, hVo, hαV⟩ := mem_nhds_iff.1 hKnhd
    have hVopen : IsOpen (inl '' V : Set ReverseNatExtensionOmegaOne) :=
      ⟨by rwa [preimage_image_eq V inl_injective],
       fun k _ _ ⟨_, _, h⟩ ↦ (inl_ne_inr _ _ h).elim,
       fun ⟨k, _, _, h⟩ ↦ (inl_ne_inr _ _ h).elim⟩
    exact mem_of_superset (hVopen.mem_nhds ⟨α, hαV, rfl⟩) (image_mono hVK)
  | inr n =>
    have hsub : upTo (X := OmegaOne) n ⊆ W := by
      intro y hy
      cases y with
      | inl α => exact hWo.2.2 ⟨n, hxW⟩ α
      | inr k => exact hWo.2.1 n k hy hxW
    exact ⟨upTo (X := OmegaOne) n, (isOpen_upTo n).mem_nhds (show n ≤ n from le_rfl),
      hsub.trans hWs, isCompact_upTo_omegaOne n⟩

/-- `ReverseNatExtensionOmegaOne` is first-countable. -/
theorem reverseNatExtensionOmegaOne_firstCountableTopology :
    FirstCountableTopology ReverseNatExtensionOmegaOne := by
  have : FirstCountableTopology OmegaOne := inferInstance
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | inl α =>
    obtain ⟨B, hB⟩ := (nhds α).exists_antitone_basis
    refine ⟨⟨range (fun n : ℕ ↦ inl '' B n), countable_range _, ?_⟩⟩
    ext s
    rw [mem_generate_iff]
    constructor
    · intro hs
      obtain ⟨W, hWs, hWo, hαW⟩ := mem_nhds_iff.1 hs
      obtain ⟨n, hn⟩ := hB.mem_iff.1 (hWo.1.mem_nhds hαW)
      refine ⟨{inl '' B n}, by simp, finite_singleton _, ?_⟩
      simp only [sInter_singleton]
      exact (image_subset_iff.2 hn).trans hWs
    · rintro ⟨t, ht, htfin, hts⟩
      refine mem_of_superset ?_ hts
      rw [sInter_mem htfin]
      intro u hu
      obtain ⟨n, rfl⟩ := ht hu
      obtain ⟨V, hVB, hVo, hαV⟩ := mem_nhds_iff.1 (hB.mem n)
      have hVopen : IsOpen (inl '' V : Set ReverseNatExtensionOmegaOne) :=
        ⟨by rwa [preimage_image_eq V inl_injective],
         fun k _ _ ⟨_, _, h⟩ ↦ (inl_ne_inr _ _ h).elim,
         fun ⟨k, _, _, h⟩ ↦ (inl_ne_inr _ _ h).elim⟩
      exact mem_of_superset (hVopen.mem_nhds ⟨α, hαV, rfl⟩) (image_mono hVB)
  | inr n =>
    refine ⟨⟨{upTo (X := OmegaOne) n}, countable_singleton _, ?_⟩⟩
    ext s
    rw [mem_generate_iff]
    constructor
    · intro hs
      obtain ⟨W, hWs, hWo, hnW⟩ := mem_nhds_iff.1 hs
      refine ⟨{upTo (X := OmegaOne) n}, Subset.rfl, finite_singleton _, ?_⟩
      rw [sInter_singleton]
      intro y hy
      apply hWs
      cases y with
      | inl α => exact hWo.2.2 ⟨n, hnW⟩ α
      | inr k => exact hWo.2.1 n k hy hnW
    · rintro ⟨t, ht, htfin, hts⟩
      refine mem_of_superset ?_ hts
      rw [sInter_mem htfin]
      intro u hu
      rw [mem_singleton_iff.1 (ht hu)]
      exact (isOpen_upTo n).mem_nhds (show n ≤ n from le_rfl)

/-- `ReverseNatExtensionOmegaOne` is not anticompact. -/
theorem reverseNatExtensionOmegaOne_not_anticompactSpace :
    ¬AnticompactSpace ReverseNatExtensionOmegaOne := by
  intro hac
  have hfin : (upTo (X := OmegaOne) 0).Finite :=
    hac.finite_of_isCompact (upTo (X := OmegaOne) 0) (isCompact_upTo_omegaOne 0)
  have hcnt : (univ : Set OmegaOne).Countable := by
    have hpre : (inl ⁻¹' upTo (X := OmegaOne) 0 : Set OmegaOne) = univ := rfl
    exact hpre ▸ (hfin.preimage inl_injective.injOn).countable
  have hle : #OmegaOne ≤ ℵ₀ := by
    have : Countable OmegaOne := countable_univ_iff.1 hcnt
    exact Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

/-- `ReverseNatExtensionOmegaOne` fails the countable chain condition. -/
theorem reverseNatExtensionOmegaOne_not_ccc :
    ¬∀ S : Set (Set ReverseNatExtensionOmegaOne),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let U : OmegaOne → Set ReverseNatExtensionOmegaOne := fun α ↦ {inl (Order.succ α)}
  have hUo (α : OmegaOne) : IsOpen (U α) := by
    have hso : IsOpen ({Order.succ α} : Set OmegaOne) := by
      have heq : ({Order.succ α} : Set OmegaOne) = Ioi α ∩ Iic (Order.succ α) := by
        ext β
        simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic]
        constructor
        · rintro rfl; exact ⟨Order.lt_succ α, le_rfl⟩
        · rintro ⟨h1, h2⟩; exact le_antisymm h2 (Order.succ_le_of_lt h1)
      rw [heq]
      exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)
    refine ⟨?_, fun k _ _ hk ↦ (inl_ne_inr _ _ hk.symm).elim,
      fun ⟨k, hk⟩ ↦ (inl_ne_inr _ _ hk.symm).elim⟩
    have hpre : inl ⁻¹' U α = {Order.succ α} := by
      ext β; simp only [mem_preimage, mem_singleton_iff, inl_injective.eq_iff, U]
    rw [hpre]; exact hso
  have hUinj : Injective U := fun α β h ↦ by
    have hmem : inl (Order.succ α) ∈ U β := h ▸ rfl
    exact Order.succ_injective (inl_injective hmem)
  have hScnt : (range U).Countable := by
    refine hccc (range U) ?_ ?_
    · rintro _ ⟨α, rfl⟩; exact ⟨hUo α, singleton_nonempty _⟩
    · rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne
      exact disjoint_singleton.2 fun h ↦ hne (congrArg U (Order.succ_injective (inl_injective h)))
  have hcnt : (univ : Set OmegaOne).Countable :=
    (hScnt.preimage hUinj).mono (show (univ : Set OmegaOne) ⊆ U ⁻¹' range U from
      fun α _ ↦ mem_range_self α)
  have hle : #OmegaOne ≤ ℵ₀ := by
    have : Countable OmegaOne := countable_univ_iff.1 hcnt
    exact Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

/-- `ReverseNatExtensionOmegaOne` is not semiregular. -/
theorem reverseNatExtensionOmegaOne_not_semiregularSpace :
    ¬SemiregularSpace ReverseNatExtensionOmegaOne := by
  intro hsr
  obtain ⟨V, hVreg, h0V, hVsub⟩ :=
    (semiregularSpace_iff ReverseNatExtensionOmegaOne).1 hsr |>.isOpen_iff.1 (isOpen_upTo 0)
      (inr 0) (show 0 ≤ 0 from le_rfl)
  have hVo : IsOpen V := hVreg ▸ isOpen_interior
  have hcl : closure V = univ := by
    ext z
    simp only [mem_univ, iff_true]
    rcases z with α | k
    · exact subset_closure (hVo.2.2 ⟨0, h0V⟩ α)
    · change inr k ∈ closure V
      rw [mem_closure_iff]
      intro W hWo hkW
      exact ⟨inl ⊥, hWo.2.2 ⟨k, hkW⟩ ⊥, hVo.2.2 ⟨0, h0V⟩ ⊥⟩
  have hVuniv : V = univ := by
    rw [← hVreg, hcl, interior_univ]
  have h1 : inr 1 ∈ upTo (X := OmegaOne) 0 := hVsub (hVuniv.symm ▸ mem_univ (inr 1))
  exact Nat.not_succ_le_zero 0 h1

/-- `ReverseNatExtensionOmegaOne` has a countable dispersion set (`range inr`). -/
theorem reverseNatExtensionOmegaOne_hasCountableDispersionSet :
    HasCountableDispersionSet ReverseNatExtensionOmegaOne := by
  refine ⟨range inr, countable_range _, ?_⟩
  have hcompl : (range inr : Set ReverseNatExtensionOmegaOne)ᶜ = range inl := by
    ext x
    rcases x with α | n
    · constructor
      · intro _; exact ⟨α, rfl⟩
      · rintro _ ⟨m, hm⟩; exact inl_ne_inr α m hm.symm
    · constructor
      · intro h; exact (h ⟨n, rfl⟩).elim
      · rintro ⟨α, hα⟩; exact (inl_ne_inr α n hα).elim
  rw [hcompl]
  have hemb : Topology.IsEmbedding (inl : OmegaOne → ReverseNatExtensionOmegaOne) := by
    refine ⟨Topology.IsInducing.mk (TopologicalSpace.ext (funext fun U ↦ propext ?_)),
      inl_injective⟩
    constructor
    · intro hUo
      refine ⟨inl '' U, ⟨by rwa [preimage_image_eq U inl_injective],
        fun k _ _ ⟨_, _, h⟩ ↦ (inl_ne_inr _ _ h).elim,
        fun ⟨k, _, _, h⟩ ↦ (inl_ne_inr _ _ h).elim⟩,
        preimage_image_eq U inl_injective⟩
    · rintro ⟨V, hVo, rfl⟩; exact hVo.1
  exact hemb.isTotallyDisconnected_range.2 inferInstance

/-- `ReverseNatExtensionOmegaOne` is not locally relatively compact: every nonempty open set has
`range inr` in its closure, which is not compact. -/
theorem reverseNatExtensionOmegaOne_not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace ReverseNatExtensionOmegaOne := by
  intro ⟨h⟩
  obtain ⟨U, hUo, h0U, hKc⟩ := h (inl (⊥ : OmegaOne))
  have hrng : range (inr : ℕ → ReverseNatExtensionOmegaOne) ⊆ closure U := by
    rintro _ ⟨n, rfl⟩
    rw [mem_closure_iff]
    intro V hVo hnV
    exact ⟨inl ⊥, hVo.2.2 ⟨n, hnV⟩ ⊥, h0U⟩
  have hcov : closure U ⊆ ⋃ n : ℕ, upTo (X := OmegaOne) n := fun x _ ↦ by
    cases x with
    | inl _ => exact mem_iUnion.2 ⟨0, trivial⟩
    | inr n => exact mem_iUnion.2 ⟨n, show n ≤ n from le_rfl⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover (upTo (X := OmegaOne)) isOpen_upTo hcov
  let M : ℕ := t.sup id + 1
  obtain ⟨k, hk, hmem⟩ := mem_iUnion₂.1 (ht (hrng ⟨M, rfl⟩))
  have hle : M ≤ k := hmem
  have hkle : k ≤ t.sup id := Finset.le_sup (f := id) hk
  omega

/-- `ReverseNatExtensionOmegaOne` is coherent. -/
theorem reverseNatExtensionOmegaOne_coherentSpace : CoherentSpace ReverseNatExtensionOmegaOne := by
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  have hcov_all : ∀ K : Set ReverseNatExtensionOmegaOne, K ⊆ ⋃ n : ℕ, upTo (X := OmegaOne) n :=
    fun _ x _ ↦ by
      cases x with
      | inl _ => exact mem_iUnion.2 ⟨0, trivial⟩
      | inr n => exact mem_iUnion.2 ⟨n, show n ≤ n from le_rfl⟩
  by_cases h1 : (inr ⁻¹' K₁).Nonempty
  · obtain ⟨t₁, ht₁⟩ := hK₁.elim_finite_subcover (upTo (X := OmegaOne)) isOpen_upTo (hcov_all K₁)
    have hbdd₁ : ∀ n ∈ inr ⁻¹' K₁, n ≤ t₁.sup id := fun n hn ↦ by
      obtain ⟨k, hk, hle⟩ := mem_iUnion₂.1 (ht₁ hn)
      exact le_trans hle (Finset.le_sup (f := id) hk)
    have hfin₁ : (inr ⁻¹' K₁).Finite := (finite_le_nat (t₁.sup id)).subset hbdd₁
    let M₁ : ℕ := hfin₁.toFinset.max' (by rwa [Set.Finite.toFinset_nonempty])
    have hM₁ : inr M₁ ∈ K₁ := hfin₁.mem_toFinset.1 (Finset.max'_mem _ _)
    have hK₁_eq : K₁ = upTo (X := OmegaOne) M₁ := by
      apply Subset.antisymm
      · intro x hx
        cases x with
        | inl _ => trivial
        | inr n => exact Finset.le_max' _ _ (hfin₁.mem_toFinset.2 hx)
      · intro x hx
        rw [← hS₁]
        simp only [saturation, mem_sInter, mem_ofPred_eq]
        rintro U ⟨hUo, hK₁U⟩
        cases x with
        | inl α => exact hUo.2.2 ⟨M₁, hK₁U hM₁⟩ α
        | inr n => exact hUo.2.1 M₁ n hx (hK₁U hM₁)
    by_cases h2 : (inr ⁻¹' K₂).Nonempty
    · obtain ⟨t₂, ht₂⟩ := hK₂.elim_finite_subcover (upTo (X := OmegaOne)) isOpen_upTo (hcov_all K₂)
      have hbdd₂ : ∀ n ∈ inr ⁻¹' K₂, n ≤ t₂.sup id := fun n hn ↦ by
        obtain ⟨k, hk, hle⟩ := mem_iUnion₂.1 (ht₂ hn)
        exact le_trans hle (Finset.le_sup (f := id) hk)
      have hfin₂ : (inr ⁻¹' K₂).Finite := (finite_le_nat (t₂.sup id)).subset hbdd₂
      let M₂ : ℕ := hfin₂.toFinset.max' (by rwa [Set.Finite.toFinset_nonempty])
      have hM₂ : inr M₂ ∈ K₂ := hfin₂.mem_toFinset.1 (Finset.max'_mem _ _)
      have hK₂_eq : K₂ = upTo (X := OmegaOne) M₂ := by
        apply Subset.antisymm
        · intro x hx
          cases x with
          | inl _ => trivial
          | inr n => exact Finset.le_max' _ _ (hfin₂.mem_toFinset.2 hx)
        · intro x hx
          rw [← hS₂]
          simp only [saturation, mem_sInter, mem_ofPred_eq]
          rintro U ⟨hUo, hK₂U⟩
          cases x with
          | inl α => exact hUo.2.2 ⟨M₂, hK₂U hM₂⟩ α
          | inr n => exact hUo.2.1 M₂ n hx (hK₂U hM₂)
      have hinter : K₁ ∩ K₂ = upTo (X := OmegaOne) (min M₁ M₂) := by
        rw [hK₁_eq, hK₂_eq]
        ext x
        cases x with
        | inl _ => exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨trivial, trivial⟩⟩
        | inr n => exact ⟨fun ⟨h1, h2⟩ ↦ show n ≤ min M₁ M₂ from le_min h1 h2,
            fun h ↦ ⟨show n ≤ M₁ from le_trans h (min_le_left _ _),
              show n ≤ M₂ from le_trans h (min_le_right _ _)⟩⟩
      rw [hinter]; exact isCompact_upTo_omegaOne (min M₁ M₂)
    · have hK₂_sub : K₂ ⊆ upTo (X := OmegaOne) M₁ := fun x hx ↦ by
        cases x with
        | inl _ => trivial
        | inr n => exact (h2 ⟨n, hx⟩).elim
      rw [hK₁_eq, inter_eq_right.2 hK₂_sub]
      exact hK₂
  · have hK₁_sub : K₁ ⊆ range inl := fun x hx ↦ by
      cases x with
      | inl α => exact ⟨α, rfl⟩
      | inr n => exact (h1 ⟨n, hx⟩).elim
    by_cases h2 : (inr ⁻¹' K₂).Nonempty
    · obtain ⟨m, hm⟩ := h2
      have hK₁_sub2 : K₁ ⊆ K₂ := fun x hx ↦ by
        obtain ⟨α, rfl⟩ := hK₁_sub hx
        rw [← hS₂]
        simp only [saturation, mem_sInter, mem_ofPred_eq]
        rintro U ⟨hUo, hK₂U⟩
        exact hUo.2.2 ⟨m, hK₂U hm⟩ α
      rw [inter_eq_left.2 hK₁_sub2]
      exact hK₁
    · have hK₂_sub : K₂ ⊆ range inl := fun x hx ↦ by
        cases x with
        | inl α => exact ⟨α, rfl⟩
        | inr n => exact (h2 ⟨n, hx⟩).elim
      have hemb : Topology.IsEmbedding (inl : OmegaOne → ReverseNatExtensionOmegaOne) := by
        refine ⟨Topology.IsInducing.mk (TopologicalSpace.ext (funext fun U ↦ propext ?_)),
          inl_injective⟩
        constructor
        · intro hUo
          refine ⟨inl '' U, ⟨by rwa [preimage_image_eq U inl_injective],
            fun _ _ _ ⟨_, _, h⟩ ↦ (inl_ne_inr _ _ h).elim,
            fun ⟨_, _, _, h⟩ ↦ (inl_ne_inr _ _ h).elim⟩,
            preimage_image_eq U inl_injective⟩
        · rintro ⟨V, hVo, rfl⟩; exact hVo.1
      have hC₁ : IsCompact (inl ⁻¹' K₁) :=
        hemb.isCompact_iff.2 (by rwa [image_preimage_eq_iff.2 hK₁_sub])
      have hC₂ : IsCompact (inl ⁻¹' K₂) :=
        hemb.isCompact_iff.2 (by rwa [image_preimage_eq_iff.2 hK₂_sub])
      have hinter : K₁ ∩ K₂ = inl '' (inl ⁻¹' K₁ ∩ inl ⁻¹' K₂) := by
        rw [← preimage_inter, image_preimage_eq_iff.2 (inter_subset_left.trans hK₁_sub)]
      rw [hinter]
      exact (hC₁.inter hC₂).image hemb.continuous

/-- `ReverseNatExtensionOmegaOne` has no σ-locally finite base (since its open subspace `OmegaOne`
is countably compact and not compact). -/
theorem reverseNatExtensionOmegaOne_not_sigmaLocallyFiniteBase :
    ¬SigmaLocallyFiniteBase ReverseNatExtensionOmegaOne := by
  classical
  intro h
  have hemb : Topology.IsEmbedding (inl : OmegaOne → ReverseNatExtensionOmegaOne) := by
    refine ⟨Topology.IsInducing.mk (TopologicalSpace.ext (funext fun U ↦ propext ?_)),
      inl_injective⟩
    constructor
    · intro hUo
      refine ⟨inl '' U, ⟨by rwa [preimage_image_eq U inl_injective],
        fun _ _ _ ⟨_, _, h⟩ ↦ (inl_ne_inr _ _ h).elim,
        fun ⟨_, _, _, h⟩ ↦ (inl_ne_inr _ _ h).elim⟩,
        preimage_image_eq U inl_injective⟩
    · rintro ⟨V, hVo, rfl⟩; exact hVo.1
  have hO : SigmaLocallyFiniteBase OmegaOne :=
    sigmaLocallyFiniteBase_of_isInducing hemb.isInducing
  obtain ⟨B, hBbasis, hBlf⟩ := hO.exists_basis
  have hfin : ∀ n : ℕ, {U ∈ B n | U.Nonempty}.Finite := fun n ↦ by
    by_contra hinf
    have : Infinite ↥{U ∈ B n | U.Nonempty} := Set.Infinite.to_subtype hinf
    let e : ℕ ↪ ↥{U ∈ B n | U.Nonempty} := Infinite.natEmbedding _
    let x : ℕ → OmegaOne := fun k ↦ (e k).property.2.some
    have hxU : ∀ k, x k ∈ (e k).val := fun k ↦ (e k).property.2.some_mem
    obtain ⟨p, -, hp⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x (by simp)
    obtain ⟨V, hVnhds, hVfin⟩ := hBlf n p
    have hinf_idx : {k : ℕ | x k ∈ V}.Infinite := by
      rw [MapClusterPt, clusterPt_iff_nonempty] at hp
      refine Set.infinite_of_forall_exists_gt fun m ↦ ?_
      have htail : x '' Ici (m + 1) ∈ Filter.map x atTop :=
        Filter.mem_map.2 (Filter.mem_of_superset (Filter.Ici_mem_atTop (m + 1)) fun k hk ↦
          ⟨k, hk, rfl⟩)
      obtain ⟨y, hyV, k, hk, rfl⟩ := hp hVnhds htail
      exact ⟨k, hyV, Nat.lt_of_succ_le hk⟩
    have hsub : (fun k ↦ (⟨(e k).val, (e k).property.1⟩ : B n)) '' {k : ℕ | x k ∈ V} ⊆
        {b : B n | ((b : Set OmegaOne) ∩ V).Nonempty} := by
      rintro _ ⟨k, hkV, rfl⟩; exact ⟨x k, hxU k, hkV⟩
    have hinj : Injective (fun k ↦ (⟨(e k).val, (e k).property.1⟩ : B n)) := fun a b hEq ↦
      e.injective (Subtype.ext (congrArg (Subtype.val : B n → Set OmegaOne) hEq))
    exact (hinf_idx.image hinj.injOn).not_finite (hVfin.subset hsub)
  have hcnt : (⋃ n : ℕ, {U ∈ B n | U.Nonempty}).Countable :=
    countable_iUnion fun n ↦ (hfin n).countable
  have h2nd : SecondCountableTopology OmegaOne := by
    refine ⟨⟨⋃ n : ℕ, {U ∈ B n | U.Nonempty}, hcnt, ?_⟩⟩
    refine (isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ ?_)
      fun a U haU hUo ↦ ?_).eq_generateFrom
    · obtain ⟨n, hn, _⟩ := mem_iUnion.1 hU
      exact hBbasis.isOpen (mem_iUnion.2 ⟨n, hn⟩)
    · obtain ⟨V, hV, haV, hVU⟩ := hBbasis.exists_subset_of_mem_open haU hUo
      obtain ⟨n, hn⟩ := mem_iUnion.1 hV
      exact ⟨V, mem_iUnion.2 ⟨n, hn, ⟨a, haV⟩⟩, haV, hVU⟩
  exact OmegaOne.not_lindelofSpace inferInstance

end ReverseNatExtensionOmegaOneClosures

/-! ## 5. `CorkscrewDispersionTreeNonUrysohn` (`S1ClusterCT2NonUrysohnCM`) -/

section CorkscrewDispersionTreeNonUrysohnClosures

open CorkscrewDispersionTree

private def cdtBaseNode : Node NonUrysohn := .base (.pole false)

private def cdtPlankEmb : DeletedTychonoffPlank → S1ClusterCT2NonUrysohnCM :=
  fun y ↦ bandMap (B := NonUrysohn) 0 ⟨cdtBaseNode, y⟩

private theorem isClosedEmbedding_cdtPlankEmb : IsClosedEmbedding cdtPlankEmb :=
  (closedEmbedding_bandMap (B := NonUrysohn) 0).comp (IsClosedEmbedding.sigmaMk (i := cdtBaseNode))

private theorem isEmbedding_not_countablyTight {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f)
    (hX : ¬CountablyTightSpace X) : ¬CountablyTightSpace Y := by
  intro hY
  apply hX
  refine ⟨fun A x hx ↦ ?_⟩
  have hx' : f x ∈ closure (f '' A) :=
    hf.continuous.closure_preimage_subset (f '' A) (by rwa [preimage_image_eq A hf.injective])
  obtain ⟨C, hCA, hCc, hxC⟩ := hY.out (f '' A) (f x) hx'
  refine ⟨f ⁻¹' C, fun y hy ↦ hf.injective.mem_set_image.1 (hCA hy),
    hCc.preimage hf.injective, ?_⟩
  rw [mem_closure_iff]
  intro U hUo hxU
  obtain ⟨V, hVo, rfl⟩ := hf.isInducing.isOpen_iff.1 hUo
  obtain ⟨z, hzV, hzC⟩ := mem_closure_iff.1 hxC V hVo hxU
  obtain ⟨y, _, rfl⟩ := hCA hzC
  exact ⟨y, hzV, hzC⟩

/-- `S1ClusterCT2NonUrysohnCM` is not countably paracompact. -/
theorem cdtNonUrysohn_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace S1ClusterCT2NonUrysohnCM := fun _ ↦
  DeletedTychonoffPlank.not_countablyParacompactSpace
    isClosedEmbedding_cdtPlankEmb.countablyParacompactSpace

/-- `S1ClusterCT2NonUrysohnCM` is not metacompact. -/
theorem cdtNonUrysohn_not_metacompactSpace :
    ¬MetacompactSpace S1ClusterCT2NonUrysohnCM := fun _ ↦
  DeletedTychonoffPlank.not_metacompactSpace
    isClosedEmbedding_cdtPlankEmb.metacompactSpace

/-- `S1ClusterCT2NonUrysohnCM` is not sequentially discrete. -/
theorem cdtNonUrysohn_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace S1ClusterCT2NonUrysohnCM := by
  intro hsd
  apply DeletedTychonoffPlank.not_sequentiallyDiscreteSpace
  refine ⟨fun u x hux ↦ ?_⟩
  have h1 := hsd.eventually_eq_of_tendsto _ _
    (isClosedEmbedding_cdtPlankEmb.continuous.continuousAt.tendsto.comp hux)
  filter_upwards [h1] with n hn
  exact isClosedEmbedding_cdtPlankEmb.injective hn

/-- `S1ClusterCT2NonUrysohnCM` is not anticompact. -/
theorem cdtNonUrysohn_not_anticompactSpace :
    ¬AnticompactSpace S1ClusterCT2NonUrysohnCM := by
  intro hac
  have hnot : ¬SequentiallyDiscreteSpace S1ClusterCT2NonUrysohnCM :=
    cdtNonUrysohn_not_sequentiallyDiscreteSpace
  apply hnot
  refine ⟨fun u x hux ↦ ?_⟩
  have hfin : (insert x (range u)).Finite :=
    hac.finite_of_isCompact _ hux.isCompact_insert_range
  have : T1Space S1ClusterCT2NonUrysohnCM := S1ClusterCT2NonUrysohnCM.t2Space.t1Space
  have hcl : IsClosed (range u \ {x}) :=
    (hfin.subset (sdiff_subset.trans (subset_insert _ _))).isClosed
  have hopen : IsOpen ((range u \ {x})ᶜ) := hcl.isOpen_compl
  have hxmem : x ∈ (range u \ {x})ᶜ := fun h ↦ h.2 rfl
  filter_upwards [hux (hopen.mem_nhds hxmem)] with n hn
  by_contra hne
  exact hn ⟨⟨n, rfl⟩, hne⟩

/-- `DeletedTychonoffPlank` is not countably tight. -/
private theorem deletedTychonoffPlank_not_countablyTightSpace :
    ¬CountablyTightSpace DeletedTychonoffPlank := by
  classical
  intro hct
  let z0 : OnePoint ℕ := ((0 : ℕ) : OnePoint ℕ)
  let p : DeletedTychonoffPlank := DeletedTychonoffPlank.mkNat ∞ 0
  let A : Set DeletedTychonoffPlank := range fun α : OmegaOne ↦ DeletedTychonoffPlank.mkCoe α z0
  have hpcl : p ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hpU
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
    obtain ⟨W₁, W₂, hW₁o, hW₂o, htopW₁, h0W₂, hWsub⟩ :=
      isOpen_prod_iff.1 hVo ∞ z0 hpU
    have hKcomp : IsCompact (((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' W₁)ᶜ) :=
      (OnePoint.isOpen_iff_of_mem htopW₁).1 hW₁o |>.2
    obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover (fun α : OmegaOne ↦ Iio α)
      (fun _ ↦ isOpen_Iio) fun α _ ↦ mem_iUnion.2 ⟨Order.succ α, Order.lt_succ α⟩
    let β : OmegaOne := t.sup id
    have hsucc : ((Order.succ β : OmegaOne) : OnePoint OmegaOne) ∈ W₁ := by
      by_contra hnot
      obtain ⟨γ, hγt, hlt⟩ := mem_iUnion₂.1 (ht hnot)
      exact (Order.lt_succ β).not_ge (hlt.le.trans (Finset.le_sup (f := id) hγt))
    exact ⟨DeletedTychonoffPlank.mkCoe (Order.succ β) z0, hWsub ⟨hsucc, h0W₂⟩, Order.succ β, rfl⟩
  obtain ⟨C, hCA, hCc, hpC⟩ := hct.out A p hpcl
  have hbdd : ∃ β : OmegaOne, ∀ q ∈ C, ∃ α : OmegaOne,
      q = DeletedTychonoffPlank.mkCoe α z0 ∧ α ≤ β := by
    choose g hg using fun q : C ↦ hCA q.property
    have : Countable C := hCc.to_subtype
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
    refine ⟨β, fun q hq ↦ ⟨g ⟨q, hq⟩, (hg ⟨q, hq⟩).symm, hβ ⟨⟨q, hq⟩, rfl⟩⟩⟩
  obtain ⟨β, hβ⟩ := hbdd
  let W₁ : Set (OnePoint OmegaOne) := (OnePoint.some '' Iic β)ᶜ
  have hW₁o : IsOpen W₁ := by
    have hinf : (∞ : OnePoint OmegaOne) ∈ W₁ := by rintro ⟨α, _, h⟩; cases h
    rw [OnePoint.isOpen_iff_of_mem hinf]
    have hpre : ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' W₁)ᶜ = Iic β := by
      ext α; simp only [preimage_compl, compl_compl, mem_preimage, mem_image, mem_Iic,
          OnePoint.some_eq_iff, exists_eq_right, W₁]
    rw [hpre]
    exact ⟨isClosed_Iic, OmegaOne.isCompact_Iic β⟩
  have hVo : IsOpen (Subtype.val ⁻¹' (W₁ ×ˢ univ) : Set DeletedTychonoffPlank) :=
    (hW₁o.prod isOpen_univ).preimage continuous_subtypeVal
  have hpV : p ∈ Subtype.val ⁻¹' (W₁ ×ˢ univ) := by
    refine ⟨?_, trivial⟩
    rintro ⟨α, _, h⟩; cases h
  obtain ⟨q, hqV, hqC⟩ := mem_closure_iff.1 hpC _ hVo hpV
  obtain ⟨α, rfl, hαβ⟩ := hβ q hqC
  exact hqV.1 ⟨α, hαβ, rfl⟩

/-- `S1ClusterCT2NonUrysohnCM` is not countably tight. -/
theorem cdtNonUrysohn_not_countablyTightSpace :
    ¬CountablyTightSpace S1ClusterCT2NonUrysohnCM :=
  isEmbedding_not_countablyTight isClosedEmbedding_cdtPlankEmb.isEmbedding
    deletedTychonoffPlank_not_countablyTightSpace

/-- Uncountable closed discrete family in `S1ClusterCT2NonUrysohnCM`. -/
private def cdtClosedDiscrete : OmegaOne → S1ClusterCT2NonUrysohnCM :=
  fun α ↦ bandMap (B := NonUrysohn) 0
    ⟨.child cdtBaseNode 0 (DeletedTychonoffPlank.mkCoe α ((0 : ℕ) : OnePoint ℕ)),
     DeletedTychonoffPlank.mkCoe ⊥ ((0 : ℕ) : OnePoint ℕ)⟩

private theorem cdtClosedDiscrete_injective : Injective cdtClosedDiscrete := by
  intro α β h
  have h1 := (closedEmbedding_bandMap (B := NonUrysohn) 0).injective h
  have h2 := (Sigma.mk.inj h1).1
  have h3 := (Node.child.inj h2).2.2
  have h4 := congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1) h3
  exact OnePoint.coe_injective h4

private theorem isClosed_image_cdtClosedDiscrete (S : Set OmegaOne) :
    IsClosed (cdtClosedDiscrete '' S) := by
  let z0 : OnePoint ℕ := ((0 : ℕ) : OnePoint ℕ)
  let y₀ : DeletedTychonoffPlank := DeletedTychonoffPlank.mkCoe ⊥ z0
  let g : OmegaOne → Σ _ : Node NonUrysohn, DeletedTychonoffPlank :=
    fun α ↦ ⟨.child cdtBaseNode 0 (DeletedTychonoffPlank.mkCoe α z0), y₀⟩
  have heq : cdtClosedDiscrete '' S = bandMap (B := NonUrysohn) 0 '' (g '' S) := by
    ext z; simp only [cdtClosedDiscrete, mem_image, image_image, g, z0, y₀]
  rw [heq]
  refine (closedEmbedding_bandMap (B := NonUrysohn) 0).isClosedMap _ ?_
  rw [isClosed_sigma_iff]
  intro w
  by_cases hw : ∃ α ∈ S, w = .child cdtBaseNode 0 (DeletedTychonoffPlank.mkCoe α z0)
  · obtain ⟨α, hαS, rfl⟩ := hw
    have hpre : Sigma.mk (.child cdtBaseNode 0 (DeletedTychonoffPlank.mkCoe α z0)) ⁻¹' (g '' S) =
        {y₀} := by
      ext y
      simp only [mem_preimage, mem_image, mem_singleton_iff]
      constructor
      · rintro ⟨β, _, hβ⟩
        exact (eq_of_heq (Sigma.mk.inj hβ).2).symm
      · rintro rfl
        exact ⟨α, hαS, rfl⟩
    rw [hpre]
    exact isClosed_singleton
  · have hpre : Sigma.mk w ⁻¹' (g '' S) = ∅ := by
      ext y
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro α hαS h
      exact hw ⟨α, hαS, (Sigma.mk.inj h).1.symm⟩
    rw [hpre]
    exact isClosed_empty

/-- `S1ClusterCT2NonUrysohnCM` is not limit point compact. -/
theorem cdtNonUrysohn_not_limitPointCompactSpace :
    ¬∀ s : Set S1ClusterCT2NonUrysohnCM, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro hlpc
  have : Infinite OmegaOne := by
    by_contra hfin
    rw [not_infinite_iff_finite] at hfin
    have hle : #OmegaOne ≤ ℵ₀ := (Cardinal.lt_aleph0_of_finite _).le
    rw [OrdinalCardinalities.omegaOne] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  let f := Infinite.natEmbedding OmegaOne
  have hinf : (cdtClosedDiscrete '' range f).Infinite :=
    (infinite_range_of_injective (cdtClosedDiscrete_injective.comp f.injective)).mono
      (by rintro _ ⟨n, rfl⟩; exact ⟨f n, ⟨n, rfl⟩, rfl⟩)
  obtain ⟨x, hx⟩ := hlpc _ hinf
  rw [accPt_iff_nhds] at hx
  by_cases hxm : ∃ α ∈ range f, cdtClosedDiscrete α = x
  · obtain ⟨α, hα, rfl⟩ := hxm
    have hcl : IsClosed (cdtClosedDiscrete '' (range f \ {α})) :=
      isClosed_image_cdtClosedDiscrete _
    have hxU : cdtClosedDiscrete α ∈ (cdtClosedDiscrete '' (range f \ {α}))ᶜ := by
      rintro ⟨β, ⟨_, hβα⟩, hEq⟩
      exact hβα (cdtClosedDiscrete_injective hEq)
    obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ := hx _ (hcl.isOpen_compl.mem_nhds hxU)
    obtain ⟨β, hβ, rfl⟩ := hy2
    exact hy1 ⟨β, ⟨hβ, fun h ↦ hyne (congrArg cdtClosedDiscrete h)⟩, rfl⟩
  · have hcl : IsClosed (cdtClosedDiscrete '' range f) := isClosed_image_cdtClosedDiscrete _
    have hxU : x ∈ (cdtClosedDiscrete '' range f)ᶜ := fun ⟨α, hα, hEq⟩ ↦ hxm ⟨α, hα, hEq⟩
    obtain ⟨y, ⟨hy1, hy2⟩, _⟩ := hx _ (hcl.isOpen_compl.mem_nhds hxU)
    exact hy1 hy2

/-- `S1ClusterCT2NonUrysohnCM` is not Lindelöf. -/
theorem cdtNonUrysohn_not_lindelofSpace :
    ¬LindelofSpace S1ClusterCT2NonUrysohnCM := by
  intro hL
  let S : Set S1ClusterCT2NonUrysohnCM := cdtClosedDiscrete '' univ
  have hScl : IsClosed S := isClosed_image_cdtClosedDiscrete univ
  have hSL : IsLindelof S := isLindelof_univ.of_isClosed_subset hScl (subset_univ _)
  let U : OmegaOne → Set S1ClusterCT2NonUrysohnCM :=
    fun α ↦ (cdtClosedDiscrete '' ({α}ᶜ : Set OmegaOne))ᶜ
  have hUo (α : OmegaOne) : IsOpen (U α) := (isClosed_image_cdtClosedDiscrete _).isOpen_compl
  have hScov : S ⊆ ⋃ α, U α := by
    rintro _ ⟨α, -, rfl⟩
    refine mem_iUnion.2 ⟨α, ?_⟩
    rintro ⟨β, hβα, hEq⟩
    exact hβα (cdtClosedDiscrete_injective hEq)
  obtain ⟨t, htcnt, htcov⟩ := hSL.elim_countable_subcover U hUo hScov
  have hsub : (univ : Set OmegaOne) ⊆ t := fun α _ ↦ by
    obtain ⟨β, hβt, hαU⟩ := mem_iUnion₂.1 (htcov ⟨α, trivial, rfl⟩)
    have hαβ : α = β := by
      by_contra hne
      exact hαU ⟨α, hne, rfl⟩
    exact hαβ.symm ▸ hβt
  have hcnt : Countable OmegaOne := countable_univ_iff.1 (htcnt.mono hsub)
  have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

/-- `S1ClusterCT2NonUrysohnCM` fails the countable chain condition. -/
theorem cdtNonUrysohn_not_ccc :
    ¬∀ S : Set (Set S1ClusterCT2NonUrysohnCM),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let z0 : OnePoint ℕ := ((0 : ℕ) : OnePoint ℕ)
  let pt (α : OmegaOne) : DeletedTychonoffPlank := DeletedTychonoffPlank.mkCoe (Order.succ α) z0
  let W (α : OmegaOne) : Set Cork := {TychonoffCorkscrew.gluing.chart 0 (pt α)}
  have hWclopen (α : OmegaOne) : IsClopen (W α) := by
    refine ⟨isClosed_singleton, ?_⟩
    have hso : IsOpen ({Order.succ α} : Set OmegaOne) := by
      have heq : ({Order.succ α} : Set OmegaOne) = Ioi α ∩ Iic (Order.succ α) := by
        ext β
        simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic]
        exact ⟨by rintro rfl; exact ⟨Order.lt_succ α, le_rfl⟩,
          fun ⟨h1, h2⟩ ↦ le_antisymm h2 (Order.succ_le_of_lt h1)⟩
      rw [heq]
      exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)
    have heq : W α = (TychonoffCorkscrew.gluing.chart 0 ∘
        fun a : OmegaOne ↦ DeletedTychonoffPlank.mkCoe a z0) '' {Order.succ α} := by
      simp only [comp_apply, image_singleton, W, pt]
    rw [heq]
    exact TychonoffCorkscrew.openEmbedding_ordinals.isOpenMap _ hso
  let U (α : OmegaOne) : Set S1ClusterCT2NonUrysohnCM := nodeHull cdtBaseNode (W α)
  have hUo (α : OmegaOne) : IsOpen (U α) := by
    have hcl := isClopen_nodeHull cdtBaseNode (hWclopen α)
      (fun h ↦ by cases h) (fun h ↦ by cases h)
    have hapex : IsOpen ({.apex}ᶜ : Set S1ClusterCT2NonUrysohnCM) :=
      isClosed_singleton.isOpen_compl
    have heq : U α = Subtype.val '' ((Subtype.val : ({.apex}ᶜ : Set _) → _) ⁻¹' U α) := by
      ext x
      cases x with
      | apex => simp only [nodeHull, Subtype.exists, mem_compl_iff, mem_singleton_iff, Prod.exists,
          Prod.mk.injEq, not_and, mem_ofPred_eq, preimage_ofPred_eq, mem_image, exists_and_left,
          exists_prop, not_and_self, and_false, exists_const, U]
      | node w => simp only [Subtype.image_preimage_coe, mem_inter_iff, mem_compl_iff,
          mem_singleton_iff, reduceCtorEq, not_false_eq_true, true_and, U]
    rw [heq]
    exact hapex.isOpenMap_subtypeVal _ hcl.isOpen
  have hUne (α : OmegaOne) : (U α).Nonempty :=
    ⟨.node (.child cdtBaseNode (TychonoffCorkscrew.gluing.slot 0 (pt α)) (pt α)),
      TychonoffCorkscrew.gluing.slot 0 (pt α), pt α, by simp only [childStep, ↓reduceIte], rfl⟩
  have hUdisj : Pairwise fun α β ↦ Disjoint (U α) (U β) := by
    intro α β hne
    refine disjoint_left.2 fun x hxα hxβ ↦ ?_
    cases x with
    | apex => exact hxα
    | node u =>
      rcases hxα with ⟨k₁, y₁, hs₁, hW₁⟩
      rcases hxβ with ⟨k₂, y₂, hs₂, hW₂⟩
      rw [hs₁] at hs₂
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj hs₂)
      have h1 : y₁ = pt α := (DoubleJones.Space.point.inj hW₁).2
      have h2 : y₁ = pt β := (DoubleJones.Space.point.inj hW₂).2
      have h3 : Order.succ α = Order.succ β :=
        OnePoint.coe_injective
          (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1) (h1.symm.trans h2))
      exact hne (Order.succ_injective h3)
  have hUinj : Injective U := fun α β h ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hUne α
    exact disjoint_left.1 (hUdisj hne) hx (h ▸ hx)
  have hScnt : (range U).Countable := hccc (range U)
    (by rintro _ ⟨α, rfl⟩; exact ⟨hUo α, hUne α⟩)
    (by rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne; exact hUdisj fun h ↦ hne (congrArg U h))
  have hcnt : Countable OmegaOne :=
    countable_univ_iff.1 ((hScnt.preimage hUinj).mono
      (show (univ : Set OmegaOne) ⊆ U ⁻¹' range U from fun α _ ↦ mem_range_self α))
  have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

/-- `S1ClusterCT2NonUrysohnCM` is first category (not second category). -/
theorem cdtNonUrysohn_not_secondCategory :
    ¬¬IsMeagre (univ : Set S1ClusterCT2NonUrysohnCM) := by
  apply not_not_intro
  rw [isMeagre_iff_countable_union_isNowhereDense]
  let S : Set (Set S1ClusterCT2NonUrysohnCM) :=
    {{.apex}, range base} ∪ range (fun n : ℤ ↦ range (bandMap (B := NonUrysohn) n))
  refine ⟨S, ?_, ?_, ?_⟩
  · rintro F ((rfl | rfl) | ⟨n, rfl⟩)
    · rw [IsNowhereDense, isClosed_singleton.closure_eq]
      apply eq_empty_of_forall_notMem
      intro x hx
      have hxap : x = .apex := interior_subset hx
      subst hxap
      have hpos : IsOpen (copy cdtBaseNode ⁻¹' interior ({.apex} : Set S1ClusterCT2NonUrysohnCM)) :=
        (isOpen_iff.1 isOpen_interior).2 cdtBaseNode
      have hpre : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
          (copy cdtBaseNode ⁻¹' interior ({.apex} : Set S1ClusterCT2NonUrysohnCM))) :=
        hpos.preimage TychonoffCorkscrew.gluing.isQuotientMap.continuous
      obtain ⟨M, hM⟩ := hpre.2.2 hx
      have hmem : TychonoffCorkscrew.gluing.chart M
            (DeletedTychonoffPlank.mkCoe ⊥ ((0 : ℕ) : OnePoint ℕ)) ∈
          copy cdtBaseNode ⁻¹' interior ({.apex} : Set S1ClusterCT2NonUrysohnCM) :=
        hM M le_rfl (DeletedTychonoffPlank.mkCoe ⊥ ((0 : ℕ) : OnePoint ℕ))
      have hsub := interior_subset hmem
      cases hsub
    · rw [IsNowhereDense, isClosedEmbedding_base.isClosed_range.closure_eq]
      apply eq_empty_of_forall_notMem
      intro x hx
      obtain ⟨b, rfl⟩ := interior_subset hx
      have hneg : IsOpen (copy (.base b) ⁻¹' interior (range base)) :=
        (isOpen_iff.1 isOpen_interior).2 (.base b)
      have hpre : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
          (copy (.base b) ⁻¹' interior (range base))) :=
        hneg.preimage TychonoffCorkscrew.gluing.isQuotientMap.continuous
      obtain ⟨M, hM⟩ := hpre.2.1 hx
      have hmem : TychonoffCorkscrew.gluing.chart M
            (DeletedTychonoffPlank.mkCoe ⊥ ((0 : ℕ) : OnePoint ℕ)) ∈
          copy (.base b) ⁻¹' interior (range base) :=
        hM M le_rfl (DeletedTychonoffPlank.mkCoe ⊥ ((0 : ℕ) : OnePoint ℕ))
      obtain ⟨b', hb'⟩ := interior_subset hmem
      cases hb'
    · rw [IsNowhereDense, (closedEmbedding_bandMap (B := NonUrysohn) n).isClosed_range.closure_eq]
      apply eq_empty_of_forall_notMem
      intro x hx
      obtain ⟨⟨w, y⟩, rfl⟩ := interior_subset hx
      let w' : Node NonUrysohn := .child w (TychonoffCorkscrew.gluing.slot n y) y
      have hneg : IsOpen (copy w' ⁻¹' interior (range (bandMap (B := NonUrysohn) n))) :=
        (isOpen_iff.1 isOpen_interior).2 w'
      have hpre : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
          (copy w' ⁻¹' interior (range (bandMap (B := NonUrysohn) n)))) :=
        hneg.preimage TychonoffCorkscrew.gluing.isQuotientMap.continuous
      obtain ⟨M, hM⟩ := hpre.2.1 hx
      let m : ℤ := min M (min (2 * n - 10) (-2 * n - 10))
      let z₀ : DeletedTychonoffPlank := DeletedTychonoffPlank.mkCoe ⊥ ((0 : ℕ) : OnePoint ℕ)
      have hmem : TychonoffCorkscrew.gluing.chart m z₀ ∈
          copy w' ⁻¹' interior (range (bandMap (B := NonUrysohn) n)) :=
        hM m (min_le_left _ _) z₀
      obtain ⟨⟨w₁, y₁⟩, h1⟩ := interior_subset hmem
      change CorkscrewDispersionTree.node (.child w₁ (TychonoffCorkscrew.gluing.slot n y₁) y₁) =
        .node (.child w' (TychonoffCorkscrew.gluing.slot m z₀) z₀) at h1
      obtain ⟨_, hslot, _⟩ := Node.child.inj (CorkscrewDispersionTree.node.inj h1)
      have hm1 : m ≤ 2 * n - 10 := (min_le_right _ _).trans (min_le_left _ _)
      have hm2 : m ≤ -2 * n - 10 := (min_le_right _ _).trans (min_le_right _ _)
      have hslot_m : TychonoffCorkscrew.gluing.slot m z₀ ≤ m / 2 + 1 := by
        unfold DoubleJones.Data.slot
        split_ifs <;> omega
      have hslot_n : min n (-n) - 1 ≤ TychonoffCorkscrew.gluing.slot n y₁ := by
        unfold DoubleJones.Data.slot
        split_ifs <;> omega
      omega
  · exact ((countable_singleton _).union (countable_singleton _)).union (countable_range _)
  · intro x _
    cases x with
    | apex => exact mem_sUnion.2 ⟨{.apex}, Or.inl (Or.inl rfl), rfl⟩
    | node w =>
      cases w with
      | base b => exact mem_sUnion.2 ⟨range base, Or.inl (Or.inr rfl), ⟨b, rfl⟩⟩
      | child u k y =>
        obtain ⟨r, hr⟩ := TychonoffCorkscrew.gluing.surjective_quotient (.point k y)
        cases r with
        | neg => cases hr
        | pos => cases hr
        | layer n z =>
          have h1 := DoubleJones.Space.point.inj hr
          refine mem_sUnion.2 ⟨range (bandMap (B := NonUrysohn) n), Or.inr ⟨n, rfl⟩, ⟨⟨u, z⟩, ?_⟩⟩
          change CorkscrewDispersionTree.node (.child u (TychonoffCorkscrew.gluing.slot n z) z) =
            .node (.child u k y)
          rw [h1.1, h1.2]

private theorem isRegularOpen_interior_closure {X : Type*} [TopologicalSpace X] (U : Set X) :
    interior (closure (interior (closure U))) = interior (closure U) := by
  apply Subset.antisymm
  · exact interior_mono (closure_minimal (interior_subset.trans Subset.rfl) isClosed_closure)
  · exact interior_maximal subset_closure isOpen_interior

/-- `S1ClusterCT2NonUrysohnCM` is semiregular. -/
theorem cdtNonUrysohn_semiregularSpace : SemiregularSpace S1ClusterCT2NonUrysohnCM := by
  classical
  rw [semiregularSpace_iff]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU ▸ isOpen_interior) ?_
  intro x U hxU hUo
  let boundNeg (w : Node NonUrysohn) : Set Cork :=
    {DoubleJones.Space.pos}ᶜ ∩ (if .node w ∈ U then copy w ⁻¹' U else univ)
  let boundPos (w : Node NonUrysohn) : Set Cork :=
    {DoubleJones.Space.neg}ᶜ ∩ (if .apex ∈ U then copy w ⁻¹' U else univ)
  have hboundNeg (w : Node NonUrysohn) : boundNeg w ∈ 𝓝 (DoubleJones.Space.neg : Cork) := by
    refine inter_mem (isOpen_compl_singleton.mem_nhds (by intro h; cases h)) ?_
    by_cases hw : .node w ∈ U
    · simpa only [hw, ↓reduceIte] using ((isOpen_iff.mp hUo).2 w).mem_nhds hw
    · simp only [hw, ↓reduceIte, univ_mem]
  have hboundPos (w : Node NonUrysohn) : boundPos w ∈ 𝓝 (DoubleJones.Space.pos : Cork) := by
    refine inter_mem (isOpen_compl_singleton.mem_nhds (by intro h; cases h)) ?_
    by_cases ha : .apex ∈ U
    · simpa only [ha, ↓reduceIte] using ((isOpen_iff.mp hUo).2 w).mem_nhds ha
    · simp only [ha, ↓reduceIte, univ_mem]
  choose Tneg hTneg hTnegSub using fun w ↦ (hasBasis_opens_closure _).mem_iff.mp (hboundNeg w)
  choose Tpos hTpos hTposSub using fun w ↦ (hasBasis_opens_closure _).mem_iff.mp (hboundPos w)
  have hnegCl (w : Node NonUrysohn) :
      DoubleJones.Space.neg ∈ closure (Tneg w) ∧ DoubleJones.Space.pos ∉ closure (Tneg w) :=
    ⟨subset_closure (hTneg w).1, fun h ↦ (hTnegSub w h).1 rfl⟩
  have hnegOp (w : Node NonUrysohn) :
      DoubleJones.Space.neg ∈ Tneg w ∧ DoubleJones.Space.pos ∉ Tneg w :=
    ⟨(hTneg w).1, fun h ↦ (hnegCl w).2 (subset_closure h)⟩
  have hposCl (w : Node NonUrysohn) :
      DoubleJones.Space.pos ∈ closure (Tpos w) ∧ DoubleJones.Space.neg ∉ closure (Tpos w) :=
    ⟨subset_closure (hTpos w).1, fun h ↦ (hTposSub w h).1 rfl⟩
  have hposOp (w : Node NonUrysohn) :
      DoubleJones.Space.pos ∈ Tpos w ∧ DoubleJones.Space.neg ∉ Tpos w :=
    ⟨(hTpos w).1, fun h ↦ (hposCl w).2 (subset_closure h)⟩
  cases x with
  | apex =>
    let O := grow True (∅ : Set NonUrysohn) (fun _ ↦ ∅) Tneg Tpos
    let F := grow True (∅ : Set NonUrysohn) (fun _ ↦ ∅)
      (fun w ↦ closure (Tneg w)) (fun w ↦ closure (Tpos w))
    have hOo : IsOpen O := isOpen_grow (fun _ ↦ ⟨id, id⟩) hnegOp hposOp isOpen_empty
      (fun _ ↦ isOpen_empty) (fun w ↦ (hTneg w).2) (fun w ↦ (hTpos w).2)
    have hFcl : IsClosed F := isClosed_grow (fun _ ↦ ⟨id, id⟩) hnegCl hposCl isClosed_empty
      (fun _ ↦ isClosed_empty) (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure)
    have hOF : O ⊆ F := grow_mono id Subset.rfl (fun _ ↦ Subset.rfl)
      (fun _ ↦ subset_closure) (fun _ ↦ subset_closure)
    have hFU : F ⊆ U := grow_subset (fun _ ↦ hxU) (fun _ h ↦ False.elim h)
      (fun _ _ _ h ↦ False.elim h)
      (fun w k y hw hy ↦ by simpa only [hw, ↓reduceIte, mem_preimage, copy] using (hTnegSub w hy).2)
      (fun w k y _ hy ↦ by simpa only [hxU, ↓reduceIte, mem_preimage, copy] using (hTposSub w hy).2)
    refine ⟨interior (closure O), isRegularOpen_interior_closure O,
      interior_maximal subset_closure hOo (Reached.apexSeed trivial),
      interior_subset.trans ((closure_minimal hOF hFcl).trans hFU)⟩
  | node u =>
    cases u with
    | base b₀ =>
      obtain ⟨S₀, hS₀reg, hb₀S₀, hS₀sub⟩ :=
        (semiregularSpace_iff NonUrysohn).1 inferInstance |>.isOpen_iff.1
          (isOpen_iff.1 hUo).1 b₀ hxU
      have hS₀o : IsOpen S₀ := hS₀reg ▸ isOpen_interior
      let O := grow False S₀ (fun _ ↦ ∅) Tneg Tpos
      let Gcl := grow False S₀ (fun _ ↦ ∅) (fun w ↦ closure (Tneg w)) (fun w ↦ closure (Tpos w))
      let F := Gcl ∪ base '' (closure S₀ \ S₀)
      have hOo : IsOpen O := isOpen_grow (fun _ ↦ ⟨id, id⟩) hnegOp hposOp hS₀o
        (fun _ ↦ isOpen_empty) (fun w ↦ (hTneg w).2) (fun w ↦ (hTpos w).2)
      have hGclU : Gcl ⊆ U := grow_subset False.elim (fun _ hb ↦ hS₀sub hb)
        (fun _ _ _ h ↦ False.elim h)
        (fun w k y hw hy ↦ by
          simpa only [hw, ↓reduceIte, mem_preimage, copy] using (hTnegSub w hy).2)
        (fun _ _ _ h _ ↦ False.elim h)
      have hFcl : IsClosed F := by
        refine isClosed_iff.2 ⟨?_, fun w ↦ ?_⟩
        · have hpre : base ⁻¹' F = closure S₀ := by
            ext b
            simp only [F, mem_preimage, mem_union, mem_image, Set.mem_sdiff]
            rw [show base b ∈ Gcl ↔ b ∈ S₀ from by
              exact iff_of_eq (congrArg (fun s : Set NonUrysohn ↦ b ∈ s) (preimage_base_grow
                (a := False) (S₀ := S₀) (S := fun _ ↦ ∅) (Tneg := fun w ↦ closure (Tneg w))
                (Tpos := fun w ↦ closure (Tpos w))))]
            constructor
            · rintro (hb | ⟨b', ⟨hb', _⟩, hEq⟩)
              · exact subset_closure hb
              · exact base_injective hEq ▸ hb'
            · intro hb
              by_cases hbS : b ∈ S₀
              · exact Or.inl hbS
              · exact Or.inr ⟨b, ⟨hb, hbS⟩, rfl⟩
          rw [hpre]
          exact isClosed_closure
        · have hGpre : copy w ⁻¹' Gcl = ⋃ (_ : .node w ∈ Gcl), closure (Tneg w) := by
            rw [preimage_copy_grow (fun _ ↦ ⟨id, id⟩) hnegCl hposCl]
            ext t
            exact ⟨fun h ↦ by
              rcases h with (h | h) | h
              · exact h.elim
              · exact h
              · rcases mem_iUnion.1 h with ⟨ha, _⟩; exact ha.elim,
              fun h ↦ Or.inl (Or.inr h)⟩
          have hEpre : copy w ⁻¹' (base '' (closure S₀ \ S₀)) =
              ⋃ (_ : .node w ∈ base '' (closure S₀ \ S₀)), {DoubleJones.Space.neg} := by
            ext t
            cases t with
            | neg => simp only [mem_preimage, copy, mem_image, Set.mem_sdiff, iUnion_exists,
                mem_iUnion, mem_singleton_iff, exists_prop, and_true]
            | pos =>
              simp only [mem_preimage, copy, mem_image, mem_iUnion, mem_singleton_iff]
              constructor
              · rintro ⟨_, _, h⟩; cases h
              · rintro ⟨_, h⟩; cases h
            | point k y => simp only [base, mem_preimage, copy, mem_image, Set.mem_sdiff,
                node.injEq, reduceCtorEq, and_false, exists_false, iUnion_exists, mem_iUnion,
                mem_singleton_iff]
          rw [preimage_union, hGpre, hEpre]
          exact (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure).union
            (isClosed_iUnion_of_finite fun _ ↦ isClosed_singleton)
      have hOF : O ⊆ F := (grow_mono id Subset.rfl (fun _ ↦ Subset.rfl)
        (fun _ ↦ subset_closure) (fun _ ↦ subset_closure)).trans subset_union_left
      refine ⟨interior (closure O), isRegularOpen_interior_closure O,
        interior_maximal subset_closure hOo (Reached.baseSeed b₀ hb₀S₀), ?_⟩
      intro z hz
      have hzF : z ∈ F := (closure_minimal hOF hFcl) (interior_subset hz)
      rcases hzF with hzG | ⟨b, ⟨_, _⟩, rfl⟩
      · exact hGclU hzG
      · have hopen_pre : IsOpen (base ⁻¹' interior (closure O)) :=
          isOpen_interior.preimage continuous_base
        have hsub_pre : base ⁻¹' interior (closure O) ⊆ closure S₀ := fun b' hb' ↦ by
          have hb'F : base b' ∈ F := (closure_minimal hOF hFcl) (interior_subset hb')
          rcases hb'F with hb'G | ⟨b'', ⟨hb'', _⟩, hEq⟩
          · have hb'S : b' ∈ S₀ :=
              (iff_of_eq (congrArg (fun s : Set NonUrysohn ↦ b' ∈ s) (preimage_base_grow
                (a := False) (S₀ := S₀) (S := fun _ ↦ ∅) (Tneg := fun w ↦ closure (Tneg w))
                (Tpos := fun w ↦ closure (Tpos w))))).1 hb'G
            exact subset_closure hb'S
          · exact base_injective hEq ▸ hb''
        have hbS₀ : b ∈ S₀ := hS₀reg ▸ interior_maximal hsub_pre hopen_pre hz
        exact hS₀sub hbS₀
    | child w₀ k₀ y₀ =>
      let boundPt : Set Cork :=
        ({DoubleJones.Space.neg, DoubleJones.Space.pos}ᶜ : Set Cork) ∩ (copy w₀ ⁻¹' U)
      have hboundPt : boundPt ∈ 𝓝 (DoubleJones.Space.point k₀ y₀ : Cork) := by
        refine inter_mem ?_ (((isOpen_iff.1 hUo).2 w₀).mem_nhds hxU)
        have hco : IsOpen ({DoubleJones.Space.neg, DoubleJones.Space.pos}ᶜ : Set Cork) :=
          ((finite_singleton _).insert _).isClosed.isOpen_compl
        exact hco.mem_nhds (by rintro (h | h) <;> cases h)
      obtain ⟨S₀, ⟨hxS₀, hS₀o⟩, hS₀sub⟩ := (hasBasis_opens_closure _).mem_iff.mp hboundPt
      let S_op (w : Node NonUrysohn) : Set Cork := if w = w₀ then S₀ else ∅
      let S_cl (w : Node NonUrysohn) : Set Cork := if w = w₀ then closure S₀ else ∅
      have hS_cl : ∀ w, DoubleJones.Space.neg ∉ S_cl w ∧ DoubleJones.Space.pos ∉ S_cl w :=
        fun w ↦ by
        by_cases hw : w = w₀
        · subst hw; simp only [S_cl, ↓reduceIte]
          exact ⟨fun h ↦ (hS₀sub h).1 (Or.inl rfl), fun h ↦ (hS₀sub h).1 (Or.inr rfl)⟩
        · simp only [hw, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, and_self, S_cl]
      have hS_op : ∀ w, DoubleJones.Space.neg ∉ S_op w ∧ DoubleJones.Space.pos ∉ S_op w :=
        fun w ↦ by
        by_cases hw : w = w₀
        · subst hw; simp only [S_op, ↓reduceIte]
          exact ⟨fun h ↦ (hS₀sub (subset_closure h)).1 (Or.inl rfl),
            fun h ↦ (hS₀sub (subset_closure h)).1 (Or.inr rfl)⟩
        · simp only [hw, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, and_self, S_op]
      let O := grow False (∅ : Set NonUrysohn) S_op Tneg Tpos
      let F := grow False (∅ : Set NonUrysohn) S_cl
        (fun w ↦ closure (Tneg w)) (fun w ↦ closure (Tpos w))
      have hOo : IsOpen O := isOpen_grow hS_op hnegOp hposOp isOpen_empty
        (fun w ↦ by by_cases hw : w = w₀ <;> simp [S_op, hw, hS₀o])
        (fun w ↦ (hTneg w).2) (fun w ↦ (hTpos w).2)
      have hFcl : IsClosed F := isClosed_grow hS_cl hnegCl hposCl isClosed_empty
        (fun w ↦ by by_cases hw : w = w₀ <;> simp [S_cl, hw, isClosed_closure])
        (fun _ ↦ isClosed_closure) (fun _ ↦ isClosed_closure)
      have hOF : O ⊆ F := grow_mono id Subset.rfl
        (fun w ↦ by by_cases hw : w = w₀ <;> simp [S_op, S_cl, hw, subset_closure])
        (fun _ ↦ subset_closure) (fun _ ↦ subset_closure)
      have hFU : F ⊆ U := grow_subset False.elim (fun _ h ↦ False.elim h)
        (fun w k y hy ↦ by
          by_cases hw : w = w₀
          · subst hw; simp only [S_cl, ↓reduceIte] at hy; exact (hS₀sub hy).2
          · simp only [hw, ↓reduceIte, mem_empty_iff_false, S_cl] at hy)
        (fun w k y hw hy ↦ by
          simpa only [hw, ↓reduceIte, mem_preimage, copy] using (hTnegSub w hy).2)
        (fun _ _ _ h _ ↦ False.elim h)
      refine ⟨interior (closure O), isRegularOpen_interior_closure O,
        interior_maximal subset_closure hOo (Reached.corkSeed w₀ k₀ y₀ (by simp [S_op, hxS₀])),
        interior_subset.trans ((closure_minimal hOF hFcl).trans hFU)⟩

end CorkscrewDispersionTreeNonUrysohnClosures

/-! ## 6. `DispersionTailRudinDowker` -/

section DispersionTailRudinDowkerClosures

open DispersionTail

private theorem isClosed_of_countable_rudin {C : Set RudinDowker.Space} (hCc : C.Countable) :
    IsClosed C := by
  rw [← isOpen_compl_iff]
  have : Countable C := hCc.to_subtype
  have heq : Cᶜ = ⋂ y : C, ({y.val}ᶜ : Set RudinDowker.Space) := by
    ext z
    simp only [mem_compl_iff, mem_iInter, Subtype.forall]
    exact ⟨fun hz y hy hzy ↦ hz (hzy ▸ hy), fun h hz ↦ h z hz rfl⟩
  rw [heq]
  exact PSpace.isOpen_iInter _ fun y ↦ isClosed_singleton.isOpen_compl

private theorem rudin_anticompact : AnticompactSpace RudinDowker.Space := by
  refine ⟨fun K hKc ↦ ?_⟩
  by_contra hinf
  have hinf' : K.Infinite := hinf
  let f : ℕ → RudinDowker.Space := fun n ↦ ((hinf'.natEmbedding) n).val
  have hfinj : Injective f := Subtype.val_injective.comp hinf'.natEmbedding.injective
  have hcl_sub : ∀ S ⊆ range f, IsClosed S := fun S hS ↦
    isClosed_of_countable_rudin ((countable_range f).mono hS)
  have hrf_comp : IsCompact (range f) :=
    hKc.of_isClosed_subset (hcl_sub _ Subset.rfl)
      (by rintro _ ⟨n, rfl⟩; exact ((hinf'.natEmbedding) n).property)
  obtain ⟨t, ht⟩ := hrf_comp.elim_finite_subcover (fun n : ℕ ↦ (range f \ {f n})ᶜ)
    (fun n ↦ (hcl_sub _ sdiff_subset).isOpen_compl) (fun _ ⟨n, hn⟩ ↦ by
      subst hn; exact mem_iUnion.2 ⟨n, fun h ↦ h.2 rfl⟩)
  let M := t.sup id + 1
  obtain ⟨n, hnt, hnM⟩ := mem_iUnion₂.1 (ht ⟨M, rfl⟩)
  have hle : n ≤ t.sup id := Finset.le_sup (f := id) hnt
  have hne : f M ≠ f n := fun h ↦ by
    have hMn : M = n := hfinj h
    omega
  exact hnM ⟨⟨M, rfl⟩, hne⟩

private theorem rudin_exists_nonIsolated :
    ∃ r : RudinDowker.Space, ¬IsOpen ({r} : Set RudinDowker.Space) := by
  by_contra hall
  push Not at hall
  apply RudinDowker.not_scatteredSpace
  refine ⟨fun s hs ↦ eq_empty_of_forall_notMem fun x hxs ↦ ?_⟩
  obtain ⟨y, ⟨hy1, _⟩, hyx⟩ := accPt_iff_nhds.1 (hs x hxs) {x} ((hall x).mem_nhds rfl)
  exact hyx hy1

private theorem isClosedEmbedding_lim_rudin :
    IsClosedEmbedding (lim : RudinDowker.Space → DispersionTailRudinDowker) :=
  DispersionTail.isClosedEmbedding_lim

/-- `DispersionTailRudinDowker` is second category. -/
theorem dispersionTailRudinDowker_secondCategory :
    ¬IsMeagre (univ : Set DispersionTailRudinDowker) := by
  obtain ⟨r₀⟩ := (inferInstance : Nonempty RudinDowker.Space)
  have : HasIsolatedPoint DispersionTailRudinDowker :=
    ⟨⟨iso r₀ 0, isOpen_singleton_iso r₀ 0⟩⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint

/-- `DispersionTailRudinDowker` is not anticompact. -/
theorem dispersionTailRudinDowker_not_anticompactSpace :
    ¬AnticompactSpace DispersionTailRudinDowker := by
  classical
  intro hac
  obtain ⟨r₀⟩ := (inferInstance : Nonempty RudinDowker.Space)
  let K : Set DispersionTailRudinDowker :=
    insert (DispersionTail.lim r₀) (range fun n : ℕ ↦ iso r₀ n)
  have hKc : IsCompact K := by
    refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (Or.inl rfl))
    obtain ⟨V, _, hr₀V, _, m, hiso⟩ := (hUo i₀).1 r₀ hi₀
    have hrem : (K \ U i₀).Finite := by
      refine ((Finset.range m).finite_toSet.image (fun n ↦ iso r₀ n)).subset ?_
      rintro y ⟨hyK, hyU⟩
      rcases hyK with rfl | ⟨n, rfl⟩
      · exact (hyU hi₀).elim
      · refine ⟨n, ?_, rfl⟩
        by_contra hlt
        simp only [Finset.mem_coe, Finset.mem_range, not_lt] at hlt
        exact hyU (hiso r₀ hr₀V n hlt)
    obtain ⟨t, ht⟩ := hrem.isCompact.elim_finite_subcover U hUo (sdiff_subset.trans hcov)
    refine ⟨insert i₀ t, fun y hyK ↦ ?_⟩
    by_cases hyU : y ∈ U i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hyU⟩
    · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 (ht ⟨hyK, hyU⟩)
      exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hyj⟩
  have hKfin : K.Finite := hac.finite_of_isCompact K hKc
  have hinj : Injective (fun n : ℕ ↦ iso r₀ n) := fun _ _ h ↦ by cases h; rfl
  exact (infinite_range_of_injective hinj).mono (subset_insert _ _) hKfin

/-- `DispersionTailRudinDowker` is not semiregular. -/
theorem dispersionTailRudinDowker_not_semiregularSpace :
    ¬SemiregularSpace DispersionTailRudinDowker := by
  intro hsr
  obtain ⟨r₀⟩ := (inferInstance : Nonempty RudinDowker.Space)
  let U : Set DispersionTailRudinDowker :=
    {x | match x with | DispersionTail.lim _ => False | _ => True}
  have hUo : IsOpen U := ⟨fun _ h ↦ False.elim h, fun _ _ _ ↦ trivial⟩
  obtain ⟨V, hVreg, hapexV, hVU⟩ :=
    (semiregularSpace_iff DispersionTailRudinDowker).1 hsr |>.isOpen_iff.1 hUo apex trivial
  have hVo : IsOpen V := hVreg ▸ isOpen_interior
  have hcl : closure V = univ := by
    ext x
    simp only [mem_univ, iff_true]
    cases x with
    | apex => exact subset_closure hapexV
    | iso r n => exact subset_closure (hVo.2 hapexV r n)
    | lim r =>
      rw [mem_closure_iff]
      intro W hWo hrW
      obtain ⟨O, _, hrO, _, m, hiso⟩ := hWo.1 r hrW
      exact ⟨iso r m, hiso r hrO m le_rfl, hVo.2 hapexV r m⟩
  have hVuniv : V = univ := by rw [← hVreg, hcl, interior_univ]
  exact hVU (hVuniv.symm ▸ mem_univ (DispersionTail.lim r₀))

/-- `DispersionTailRudinDowker` fails the countable chain condition. -/
theorem dispersionTailRudinDowker_not_ccc :
    ¬∀ S : Set (Set DispersionTailRudinDowker),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let U : RudinDowker.Space → Set DispersionTailRudinDowker := fun r ↦ {iso r 0}
  have hUinj : Injective U := fun r₁ r₂ h ↦ by
    have hmem : iso r₁ 0 ∈ U r₂ := h ▸ rfl
    cases mem_singleton_iff.1 hmem
    rfl
  have hScnt : (range U).Countable := hccc (range U)
    (by rintro _ ⟨r, rfl⟩; exact ⟨isOpen_singleton_iso r 0, singleton_nonempty _⟩)
    (by rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne; exact disjoint_singleton.2 fun h ↦
      hne (congrArg U (by cases h; rfl)))
  have hcnt : Countable RudinDowker.Space :=
    countable_univ_iff.1 ((hScnt.preimage hUinj).mono (show (univ : Set RudinDowker.Space) ⊆
      U ⁻¹' range U from fun r _ ↦ mem_range_self r))
  exact RudinDowker.not_cardinality_less_than_continuum
    (Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum)

/-- `DispersionTailRudinDowker` is not Lindelöf. -/
theorem dispersionTailRudinDowker_not_lindelofSpace :
    ¬LindelofSpace DispersionTailRudinDowker := by
  intro hL
  have hR_lindelof : LindelofSpace RudinDowker.Space := by
    have h1 : IsLindelof (range (lim : RudinDowker.Space → DispersionTailRudinDowker)) :=
      isLindelof_univ.of_isClosed_subset isClosedEmbedding_lim_rudin.isClosed_range (subset_univ _)
    rw [← image_univ] at h1
    exact ⟨isClosedEmbedding_lim_rudin.isEmbedding.isInducing.isLindelof_iff.2 h1⟩
  have : ParacompactSpace RudinDowker.Space := inferInstance
  exact RudinDowker.not_countablyParacompactSpace inferInstance

/-- `DispersionTailRudinDowker` is not limit point compact. -/
theorem dispersionTailRudinDowker_not_limitPointCompactSpace :
    ¬∀ s : Set DispersionTailRudinDowker, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro hlpc
  have hinf : Infinite RudinDowker.Space := by
    by_contra hfin
    rw [not_infinite_iff_finite] at hfin
    exact RudinDowker.not_cardinality_less_than_continuum
      ((Cardinal.lt_aleph0_of_finite _).trans Cardinal.aleph0_lt_continuum)
  let g := Infinite.natEmbedding RudinDowker.Space
  let S : Set DispersionTailRudinDowker := range (fun n : ℕ ↦ DispersionTail.lim (g n))
  have hSinf : S.Infinite := infinite_range_of_injective (lim_injective.comp g.injective)
  obtain ⟨x, hx⟩ := hlpc S hSinf
  rw [accPt_iff_nhds] at hx
  have hcl_sub : ∀ A : Set ℕ, IsClosed (DispersionTail.lim '' (g '' A)) := fun A ↦
    isClosedEmbedding_lim_rudin.isClosedMap _ (isClosed_of_countable_rudin ((countable_range g).mono
      (image_subset_range _ _)))
  by_cases hxm : ∃ n : ℕ, DispersionTail.lim (g n) = x
  · obtain ⟨n, rfl⟩ := hxm
    have hcl : IsClosed (DispersionTail.lim '' (g '' ({n}ᶜ : Set ℕ))) := hcl_sub _
    have hxU : DispersionTail.lim (g n) ∈ (DispersionTail.lim '' (g '' ({n}ᶜ : Set ℕ)))ᶜ := by
      rintro ⟨_, ⟨m, hmn, rfl⟩, hEq⟩
      exact hmn (g.injective (lim_injective hEq))
    obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ := hx _ (hcl.isOpen_compl.mem_nhds hxU)
    obtain ⟨m, rfl⟩ := hy2
    exact hy1 ⟨g m, ⟨m, fun h ↦ hyne (congrArg (fun k ↦ DispersionTail.lim (g k)) h), rfl⟩, rfl⟩
  · have hcl : IsClosed (DispersionTail.lim '' (g '' univ)) := hcl_sub univ
    have heq : DispersionTail.lim '' (g '' univ) = S := by ext z; simp only [image_univ, mem_image,
        mem_range, exists_exists_eq_and, S]
    rw [heq] at hcl
    have hxU : x ∈ Sᶜ := fun ⟨n, hn⟩ ↦ hxm ⟨n, hn⟩
    obtain ⟨y, ⟨hy1, hy2⟩, _⟩ := hx _ (hcl.isOpen_compl.mem_nhds hxU)
    exact hy1 hy2

/-- `DispersionTailRudinDowker` is not countably tight. -/
theorem dispersionTailRudinDowker_not_countablyTightSpace :
    ¬CountablyTightSpace DispersionTailRudinDowker := by
  refine isEmbedding_not_countablyTight isClosedEmbedding_lim_rudin.isEmbedding fun hct ↦ ?_
  obtain ⟨x, hx_not_open⟩ := rudin_exists_nonIsolated
  have hxcl : x ∈ closure ({x}ᶜ : Set RudinDowker.Space) := by
    rw [mem_closure_iff]
    intro U hUo hxU
    by_contra hempty
    apply hx_not_open
    have heq : U = {x} := subset_antisymm (fun y hyU ↦ by
      by_contra hyx
      exact hempty ⟨y, hyU, hyx⟩) (singleton_subset_iff.2 hxU)
    exact heq ▸ hUo
  obtain ⟨C, hCsub, hCc, hxC⟩ := hct.out ({x}ᶜ) x hxcl
  have hCcl : IsClosed C := isClosed_of_countable_rudin hCc
  rw [hCcl.closure_eq] at hxC
  exact hCsub hxC rfl

/-- `DispersionTailRudinDowker` is not coherent. -/
theorem dispersionTailRudinDowker_not_coherentSpace :
    ¬CoherentSpace DispersionTailRudinDowker := by
  classical
  intro hcoh
  obtain ⟨r₀⟩ := (inferInstance : Nonempty RudinDowker.Space)
  let K₁ : Set DispersionTailRudinDowker :=
    insert (DispersionTail.lim r₀) (range fun n : ℕ ↦ iso r₀ n)
  let K₂ : Set DispersionTailRudinDowker :=
    {x | match x with | DispersionTail.lim _ => False | _ => True}
  have hK₁c : IsCompact K₁ := by
    refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (Or.inl rfl))
    obtain ⟨V, _, hr₀V, _, m, hiso⟩ := (hUo i₀).1 r₀ hi₀
    have hrem : (K₁ \ U i₀).Finite := by
      refine ((Finset.range m).finite_toSet.image (fun n ↦ iso r₀ n)).subset ?_
      rintro y ⟨hyK, hyU⟩
      rcases hyK with rfl | ⟨n, rfl⟩
      · exact (hyU hi₀).elim
      · refine ⟨n, ?_, rfl⟩
        by_contra hlt
        simp only [Finset.mem_coe, Finset.mem_range, not_lt] at hlt
        exact hyU (hiso r₀ hr₀V n hlt)
    obtain ⟨t, ht⟩ := hrem.isCompact.elim_finite_subcover U hUo (sdiff_subset.trans hcov)
    refine ⟨insert i₀ t, fun y hyK ↦ ?_⟩
    by_cases hyU : y ∈ U i₀
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hyU⟩
    · obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 (ht ⟨hyK, hyU⟩)
      exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hyj⟩
  have hK₁sat : IsSaturated K₁ := by
    apply Subset.antisymm _ (subset_saturation K₁)
    intro y hy
    by_contra hyK
    have hsep : ∃ U : Set DispersionTailRudinDowker, IsOpen U ∧ K₁ ⊆ U ∧ y ∉ U := by
      cases y with
      | apex =>
        refine ⟨liftSet univ, ?_, ?_, fun h ↦ h⟩
        · exact ⟨fun r _ ↦ ⟨univ, isOpen_univ, mem_univ r, fun _ _ ↦ trivial, 0,
            fun _ _ _ _ ↦ trivial⟩, fun h ↦ False.elim h⟩
        · rintro _ (rfl | ⟨n, rfl⟩) <;> trivial
      | lim r =>
        have hne : r ≠ r₀ := fun h ↦ hyK (Or.inl (congrArg DispersionTail.lim h))
        refine ⟨liftSet ({r}ᶜ : Set RudinDowker.Space), ?_, ?_, fun h ↦ h rfl⟩
        · exact ⟨fun r' hr' ↦ ⟨{r}ᶜ, isClosed_singleton.isOpen_compl, hr', fun _ h ↦ h, 0,
            fun _ h _ _ ↦ h⟩, fun h ↦ False.elim h⟩
        · rintro _ (rfl | ⟨n, rfl⟩) <;> exact hne.symm
      | iso r n =>
        refine ⟨liftSet univ \ {iso r n}, ?_, ?_, fun h ↦ h.2 rfl⟩
        · refine ⟨fun r' _ ↦ ⟨univ, isOpen_univ, mem_univ r', fun r'' _ ↦ ⟨trivial, ?_⟩, n + 1,
            fun r'' _ k hk ↦ ⟨trivial, ?_⟩⟩, fun h ↦ False.elim h.1⟩
          · intro h; rw [mem_singleton_iff] at h; cases h
          · intro h; rw [mem_singleton_iff] at h; cases h; omega
        · rintro _ (rfl | ⟨m, rfl⟩)
          · exact ⟨trivial, fun h ↦ by rw [mem_singleton_iff] at h; cases h⟩
          · exact ⟨trivial, fun h ↦ hyK (Or.inr ⟨m, mem_singleton_iff.1 h⟩)⟩
    obtain ⟨U, hUo, hK₁U, hyU⟩ := hsep
    exact hyU (mem_sInter.1 hy U ⟨hUo, hK₁U⟩)
  have hK₂o : IsOpen K₂ := ⟨fun _ h ↦ False.elim h, fun _ _ _ ↦ trivial⟩
  have hK₂sat : IsSaturated K₂ := IsOpen.isSaturated hK₂o
  have hK₂c : IsCompact K₂ := by
    refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (show apex ∈ K₂ from trivial))
    refine ⟨{i₀}, fun x hx ↦ mem_iUnion₂.2 ⟨i₀, Finset.mem_singleton_self _, ?_⟩⟩
    cases x with
    | apex => exact hi₀
    | iso r n => exact (hUo i₀).2 hi₀ r n
    | lim r => exact False.elim hx
  have hinter : IsCompact (K₁ ∩ K₂) := hcoh.isCompact_inter K₁ K₂ hK₁c hK₁sat hK₂c hK₂sat
  have heq : K₁ ∩ K₂ = range (fun n : ℕ ↦ iso r₀ n) := by
    ext x
    simp only [mem_inter_iff, K₁, K₂, mem_insert_iff, mem_range]
    cases x with
    | apex => simp only [reduceCtorEq, exists_const, or_self, mem_ofPred_eq, and_true]
    | lim r => simp only [lim.injEq, reduceCtorEq, exists_const, or_false, mem_ofPred_eq, and_false]
    | iso r n => simp only [reduceCtorEq, iso.injEq, exists_eq_right, false_or, mem_ofPred_eq,
        and_true]
  rw [heq] at hinter
  obtain ⟨t, ht⟩ := hinter.elim_finite_subcover (fun n : ℕ ↦ {iso r₀ n})
    (fun n ↦ isOpen_singleton_iso r₀ n) (fun _ ⟨n, hn⟩ ↦ by subst hn; exact mem_iUnion.2 ⟨n, rfl⟩)
  let M := t.sup id + 1
  obtain ⟨n, hnt, hnM⟩ := mem_iUnion₂.1 (ht ⟨M, rfl⟩)
  have hle : n ≤ t.sup id := Finset.le_sup (f := id) hnt
  have : M = n := by cases mem_singleton_iff.1 hnM; rfl
  omega

/-- `DispersionTailRudinDowker` is not weakly locally compact. -/
theorem dispersionTailRudinDowker_not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace DispersionTailRudinDowker := by
  intro hwlc
  obtain ⟨x, hx_not_open⟩ := rudin_exists_nonIsolated
  obtain ⟨K, hKc, hKnhd⟩ := hwlc.exists_compact_mem_nhds (lim x)
  have hKpre_comp : IsCompact (lim ⁻¹' K) := isClosedEmbedding_lim_rudin.isCompact_preimage hKc
  have hKpre_fin : (lim ⁻¹' K).Finite := rudin_anticompact.finite_of_isCompact _ hKpre_comp
  have hxnhd : lim ⁻¹' K ∈ 𝓝 x :=
    isClosedEmbedding_lim_rudin.continuous.continuousAt.preimage_mem_nhds hKnhd
  obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.1 hxnhd
  have hUfin : (U \ {x}).Finite := (hKpre_fin.subset hUK).sdiff
  have hopen : IsOpen ({x} : Set RudinDowker.Space) := by
    have heq : ({x} : Set RudinDowker.Space) = U \ (U \ {x}) := by
      ext y; simp only [mem_singleton_iff, Set.mem_sdiff, not_and, not_not]
      constructor
      · rintro rfl; exact ⟨hxU, fun _ ↦ rfl⟩
      · rintro ⟨hyU, h⟩; exact h hyU
    rw [heq]
    exact hUo.sdiff hUfin.isClosed
  exact hx_not_open hopen

end DispersionTailRudinDowkerClosures

/-! ## Shared helpers for Hewitt condensed corkscrew variants (Sections 7–10) -/

section HewittSharedHelpers

/-- A locally connected T₁ space with no isolated points that fails CCC has no countable dispersion
set. -/
private theorem not_hasCountableDispersionSet_of_locallyConnected_not_ccc {X : Type*}
    [TopologicalSpace X] [LocallyConnectedSpace X]
    (hnoiso : ∀ x : X, ¬IsOpen ({x} : Set X))
    (hnotccc : ¬∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ¬HasCountableDispersionSet X := by
  push Not at hnotccc
  obtain ⟨S, hSopen, hSdisj, hSunc⟩ := hnotccc
  have hconn : ∀ s : S, ∃ C : Set X, C ⊆ s.val ∧ IsPreconnected C ∧ C.Nontrivial := by
    intro s
    obtain ⟨x, hxs⟩ := (hSopen s.val s.property).2
    let C := connectedComponentIn s.val x
    have hCo : IsOpen C :=
      (hSopen s.val s.property).1.connectedComponentIn
    have hxC : x ∈ C := mem_connectedComponentIn hxs
    have hCnt : C.Nontrivial := by
      by_contra hnot
      have hsub : C = {x} := Subset.antisymm
        (fun y hy ↦ mem_singleton_iff.2 (by
          by_contra hyx; exact hnot ⟨y, hy, x, hxC, hyx⟩))
        (singleton_subset_iff.2 hxC)
      exact hnoiso x (hsub ▸ hCo)
    exact ⟨C, connectedComponentIn_subset s.val x, isPreconnected_connectedComponentIn, hCnt⟩
  choose C hCsub hCconn hCnt using hconn
  refine not_hasCountableDispersionSet_of_disjoint_family
    (fun h ↦ hSunc (Set.countable_coe_iff.1 h)) C hCconn hCnt ?_
  intro s t hst
  exact (hSdisj s.property t.property fun h ↦ hst (Subtype.ext h)).mono (hCsub s) (hCsub t)

/-- Any `DoubleJones.Space d` over a sequential space `Y` is sequential. -/
private theorem sequentialSpace_doubleJones {Y : Type*} [TopologicalSpace Y] [SequentialSpace Y]
    (d : DoubleJones.Data Y) : SequentialSpace (DoubleJones.Space d) := by
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff, d.isOpen_iff]
  refine ⟨fun j ↦ ?_, fun hneg ↦ ?_, fun hpos ↦ ?_⟩
  · rw [preimage_compl, isOpen_compl_iff]
    refine IsSeqClosed.isClosed fun u y hu hlim ↦ ?_
    exact hF (x := fun n ↦ d.chart j (u n)) hu
      ((d.continuous_chart j).continuousAt.tendsto.comp hlim)
  · by_contra hno
    push Not at hno
    have hex : ∀ n : ℕ, ∃ j : ℤ, j ≤ -(n : ℤ) ∧ ∃ y : Y, d.chart j y ∈ F := fun n ↦ by
      obtain ⟨j, hj, y, hy⟩ := hno (-(n : ℤ))
      exact ⟨j, hj, y, not_not.1 hy⟩
    choose j hj y hy using hex
    have hlim : Tendsto (fun n : ℕ ↦ d.chart (j n) (y n)) atTop (𝓝 DoubleJones.Space.neg) := by
      rw [tendsto_nhds]
      intro U hUo hnegU
      obtain ⟨N, hN⟩ := (d.isOpen_iff.1 hUo).2.1 hnegU
      exact eventually_atTop.2 ⟨Int.toNat (-N), fun n hn ↦ hN (j n) (by
        have h1 : -N ≤ (n : ℤ) := by omega
        linarith [hj n]) (y n)⟩
    exact hneg (hF hy hlim)
  · by_contra hno
    push Not at hno
    have hex : ∀ n : ℕ, ∃ j : ℤ, (n : ℤ) ≤ j ∧ ∃ y : Y, d.chart j y ∈ F := fun n ↦ by
      obtain ⟨j, hj, y, hy⟩ := hno (n : ℤ)
      exact ⟨j, hj, y, not_not.1 hy⟩
    choose j hj y hy using hex
    have hlim : Tendsto (fun n : ℕ ↦ d.chart (j n) (y n)) atTop (𝓝 DoubleJones.Space.pos) := by
      rw [tendsto_nhds]
      intro U hUo hposU
      obtain ⟨N, hN⟩ := (d.isOpen_iff.1 hUo).2.2 hposU
      exact eventually_atTop.2 ⟨Int.toNat N, fun n hn ↦ hN (j n) (by
        have h1 : N ≤ (n : ℤ) := by omega
        linarith [hj n]) (y n)⟩
    exact hpos (hF hy hlim)

/-- Open negative-end neighbourhood `{.neg} ∪ {.point k _ | k ≤ -N}` in `DoubleJones.Space d`
for `N ≥ 2`. -/
private theorem isOpen_djNegBand {Y : Type*} [TopologicalSpace Y] (d : DoubleJones.Data Y)
    {N : ℤ} (hN : 2 ≤ N) :
    IsOpen ({w : DoubleJones.Space d | match w with
      | .neg => True
      | .pos => False
      | .point k _ => k ≤ -N}) := by
  rw [d.isOpen_iff]
  refine ⟨fun j ↦ ?_, fun _ ↦ ⟨-2 * N - 4, fun m hm y ↦ ?_⟩, fun h ↦ False.elim h⟩
  · by_cases h1 : (j + 1) / 2 ≤ -N
    · have hpre : d.chart j ⁻¹' {w : DoubleJones.Space d | match w with
          | .neg => True | .pos => False | .point k _ => k ≤ -N} = univ := by
        ext y; simp only [mem_preimage, mem_univ, iff_true, DoubleJones.Data.chart, mem_ofPred_eq]
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      rw [hpre]; exact isOpen_univ
    · by_cases h2 : j / 2 ≤ -N
      · have hpre : d.chart j ⁻¹' {w : DoubleJones.Space d | match w with
            | .neg => True | .pos => False | .point k _ => k ≤ -N} = d.Kᶜ := by
          ext y; simp only [mem_preimage, DoubleJones.Data.chart, mem_ofPred_eq, mem_compl_iff]
          unfold DoubleJones.Data.slot
          by_cases hH : y ∈ d.H
          · have hK : y ∉ d.K := disjoint_left.1 d.disjoint hH
            simp only [hH, ↓reduceIte, h2, hK, not_false_eq_true]
          · by_cases hK : y ∈ d.K <;> simp [hH, hK, h1]
            omega
        rw [hpre]; exact d.closedK.isOpen_compl
      · by_cases h3 : j ≤ -N
        · have hpre : d.chart j ⁻¹' {w : DoubleJones.Space d | match w with
              | .neg => True | .pos => False | .point k _ => k ≤ -N} = (d.H ∪ d.K)ᶜ := by
            ext y
            simp only [mem_preimage, DoubleJones.Data.chart, mem_ofPred_eq, mem_compl_iff,
              mem_union]
            unfold DoubleJones.Data.slot
            by_cases hH : y ∈ d.H
            · simp only [hH, ↓reduceIte, h2, true_or, not_true_eq_false]
            · by_cases hK : y ∈ d.K <;> simp [hH, hK, h1, h3]
          rw [hpre]; exact (d.closedH.union d.closedK).isOpen_compl
        · have hpre : d.chart j ⁻¹' {w : DoubleJones.Space d | match w with
              | .neg => True | .pos => False | .point k _ => k ≤ -N} = ∅ := by
            ext y; simp only [mem_preimage, DoubleJones.Data.chart, mem_ofPred_eq,
              mem_empty_iff_false, iff_false]
            unfold DoubleJones.Data.slot; split_ifs <;> omega
          rw [hpre]; exact isOpen_empty
  · change d.slot m y ≤ -N
    unfold DoubleJones.Data.slot; split_ifs <;> omega

/-- Open positive-end neighbourhood `{.pos} ∪ {.point k _ | N ≤ k}` in `DoubleJones.Space d`
for `N ≥ 2`. -/
private theorem isOpen_djPosBand {Y : Type*} [TopologicalSpace Y] (d : DoubleJones.Data Y)
    {N : ℤ} (hN : 2 ≤ N) :
    IsOpen ({w : DoubleJones.Space d | match w with
      | .neg => False
      | .pos => True
      | .point k _ => N ≤ k}) := by
  rw [d.isOpen_iff]
  refine ⟨fun j ↦ ?_, fun h ↦ False.elim h, fun _ ↦ ⟨2 * N + 4, fun m hm y ↦ ?_⟩⟩
  · by_cases h1 : N ≤ j / 2
    · have hpre : d.chart j ⁻¹' {w : DoubleJones.Space d | match w with
          | .neg => False | .pos => True | .point k _ => N ≤ k} = univ := by
        ext y; simp only [mem_preimage, mem_univ, iff_true, DoubleJones.Data.chart, mem_ofPred_eq]
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      rw [hpre]; exact isOpen_univ
    · by_cases h2 : N ≤ (j + 1) / 2
      · have hpre : d.chart j ⁻¹' {w : DoubleJones.Space d | match w with
            | .neg => False | .pos => True | .point k _ => N ≤ k} = d.Hᶜ := by
          ext y; simp only [mem_preimage, DoubleJones.Data.chart, mem_ofPred_eq, mem_compl_iff]
          unfold DoubleJones.Data.slot
          by_cases hH : y ∈ d.H
          · simp only [hH, ↓reduceIte, h1, not_true_eq_false]
          · by_cases hK : y ∈ d.K <;> simp [hH, hK, h2]
            omega
        rw [hpre]; exact d.closedH.isOpen_compl
      · by_cases h3 : N ≤ j
        · have hpre : d.chart j ⁻¹' {w : DoubleJones.Space d | match w with
              | .neg => False | .pos => True | .point k _ => N ≤ k} = (d.H ∪ d.K)ᶜ := by
            ext y
            simp only [mem_preimage, DoubleJones.Data.chart, mem_ofPred_eq, mem_compl_iff,
              mem_union]
            unfold DoubleJones.Data.slot
            by_cases hH : y ∈ d.H
            · simp only [hH, ↓reduceIte, h1, true_or, not_true_eq_false]
            · by_cases hK : y ∈ d.K <;> simp [hH, hK, h2, h3]
          rw [hpre]; exact (d.closedH.union d.closedK).isOpen_compl
        · have hpre : d.chart j ⁻¹' {w : DoubleJones.Space d | match w with
              | .neg => False | .pos => True | .point k _ => N ≤ k} = ∅ := by
            ext y; simp only [mem_preimage, DoubleJones.Data.chart, mem_ofPred_eq,
              mem_empty_iff_false, iff_false]
            unfold DoubleJones.Data.slot; split_ifs <;> omega
          rw [hpre]; exact isOpen_empty
  · change N ≤ d.slot m y
    unfold DoubleJones.Data.slot; split_ifs <;> omega

/-- `DoubleJones.Space d` over a first-countable space `Y` is Fréchet–Urysohn. -/
private theorem frechetUrysohnSpace_doubleJones {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] (d : DoubleJones.Data Y) :
    FrechetUrysohnSpace (DoubleJones.Space d) := by
  classical
  refine ⟨fun A t ht ↦ ?_⟩
  by_cases htA : t ∈ A
  · exact ⟨fun _ ↦ t, fun _ ↦ htA, tendsto_const_nhds⟩
  cases t with
  | neg =>
    have hex : ∀ n : ℕ, ∃ j : ℤ, j ≤ -(n : ℤ) ∧ ∃ y : Y, d.chart j y ∈ A := by
      intro n
      let N : ℤ := (n : ℤ) + 3
      let U : Set (DoubleJones.Space d) :=
        {w | match w with | .neg => True | .pos => False | .point k _ => k ≤ -N}
      have hUo : IsOpen U := isOpen_djNegBand d (by omega)
      obtain ⟨w, hwU, hwA⟩ := mem_closure_iff.1 ht U hUo trivial
      cases w with
      | neg => exact (htA hwA).elim
      | pos => exact False.elim hwU
      | point k y =>
        obtain ⟨r, hr⟩ := d.surjective_quotient (.point k y)
        cases r with
        | neg => cases hr
        | pos => cases hr
        | layer j z =>
          have h1 := DoubleJones.Space.point.inj hr
          have hle : j ≤ -(n : ℤ) := by
            have hk : k ≤ -N := hwU
            have hslot : d.slot j z = k := h1.1
            unfold DoubleJones.Data.slot at hslot
            split_ifs at hslot <;> omega
          exact ⟨j, hle, z, by rw [show d.chart j z = .point k y from hr]; exact hwA⟩
    choose j hj y hy using hex
    refine ⟨fun n ↦ d.chart (j n) (y n), hy, ?_⟩
    rw [tendsto_nhds]
    intro U hUo hnegU
    obtain ⟨M, hM⟩ := (d.isOpen_iff.1 hUo).2.1 hnegU
    exact eventually_atTop.2 ⟨Int.toNat (-M), fun n hn ↦ hM (j n) (by
      have h1 : -M ≤ (n : ℤ) := by omega
      linarith [hj n]) (y n)⟩
  | pos =>
    have hex : ∀ n : ℕ, ∃ j : ℤ, (n : ℤ) ≤ j ∧ ∃ y : Y, d.chart j y ∈ A := by
      intro n
      let N : ℤ := (n : ℤ) + 3
      let U : Set (DoubleJones.Space d) :=
        {w | match w with | .neg => False | .pos => True | .point k _ => N ≤ k}
      have hUo : IsOpen U := isOpen_djPosBand d (by omega)
      obtain ⟨w, hwU, hwA⟩ := mem_closure_iff.1 ht U hUo trivial
      cases w with
      | neg => exact False.elim hwU
      | pos => exact (htA hwA).elim
      | point k y =>
        obtain ⟨r, hr⟩ := d.surjective_quotient (.point k y)
        cases r with
        | neg => cases hr
        | pos => cases hr
        | layer j z =>
          have h1 := DoubleJones.Space.point.inj hr
          have hle : (n : ℤ) ≤ j := by
            have hk : N ≤ k := hwU
            have hslot : d.slot j z = k := h1.1
            unfold DoubleJones.Data.slot at hslot
            split_ifs at hslot <;> omega
          exact ⟨j, hle, z, by rw [show d.chart j z = .point k y from hr]; exact hwA⟩
    choose j hj y hy using hex
    refine ⟨fun n ↦ d.chart (j n) (y n), hy, ?_⟩
    rw [tendsto_nhds]
    intro U hUo hposU
    obtain ⟨M, hM⟩ := (d.isOpen_iff.1 hUo).2.2 hposU
    exact eventually_atTop.2 ⟨Int.toNat M, fun n hn ↦ hM (j n) (by
      have h1 : M ≤ (n : ℤ) := by omega
      linarith [hj n]) (y n)⟩
  | point k p =>
    -- Every `.point k p` lies in `d.chart j p` for at most two layers `j ∈ {2k-1, 2k, 2k+1, k}`;
    -- if `p` were not in the closure of `d.chart j ⁻¹' A` for any layer `j` with `d.slot j p = k`,
    -- then `(closure_A)ᶜ` would contain an open neighbourhood of `.point k p` disjoint from `A`!
    let J : Finset ℤ := {2 * k - 1, 2 * k, 2 * k + 1, k}
    have hhit : ∃ j ∈ J, d.slot j p = k ∧ p ∈ closure (d.chart j ⁻¹' A) := by
      by_contra hno
      push Not at hno
      have hopen_j : ∀ j ∈ J, d.slot j p = k →
          ∃ V : Set Y, IsOpen V ∧ p ∈ V ∧ Disjoint V (d.chart j ⁻¹' A) := fun j hj hslot ↦ by
        have h1 := hno j hj hslot
        rw [mem_closure_iff] at h1
        push Not at h1
        obtain ⟨V, hVo, hpV, hemp⟩ := h1
        exact ⟨V, hVo, hpV, disjoint_iff_inter_eq_empty.2 hemp⟩
      let W0 : Set Y :=
        (⋂ (j : ℤ) (_ : j ∈ J) (_ : d.slot j p = k),
          if h : j ∈ J ∧ d.slot j p = k then (hopen_j j h.1 h.2).choose else univ) ∩
        (if p ∈ d.H then univ else d.Hᶜ) ∩ (if p ∈ d.K then univ else d.Kᶜ)
      have hW0o : IsOpen W0 := by
        refine (IsOpen.inter (IsOpen.inter ?_ ?_) ?_)
        · refine isOpen_biInter_finset fun j hj ↦ ?_
          by_cases hslot : d.slot j p = k
          · simp only [hslot, iInter_true, hj, and_self, ↓reduceDIte]
            exact (hopen_j j hj hslot).choose_spec.1
          · simp only [hslot, and_false, ↓reduceDIte, iInter_of_empty, isOpen_univ]
        · split_ifs <;> [exact isOpen_univ; exact d.closedH.isOpen_compl]
        · split_ifs <;> [exact isOpen_univ; exact d.closedK.isOpen_compl]
      have hpW0 : p ∈ W0 := by
        refine ⟨⟨?_, ?_⟩, ?_⟩
        · simp only [mem_iInter]
          intro j hj hslot
          simp only [hj, hslot, and_self, ↓reduceDIte]
          exact (hopen_j j hj hslot).choose_spec.2.1
        · split_ifs with h <;> [exact trivial; exact h]
        · split_ifs with h <;> [exact trivial; exact h]
      let U : Set (DoubleJones.Space d) :=
        ⋃ (j ∈ J) (_ : d.slot j p = k), d.chart j '' W0
      have hUo : IsOpen U := by
        rw [d.isOpen_iff]
        refine ⟨fun l ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
        · have hpre : d.chart l ⁻¹' U =
              if l ∈ J ∧ d.slot l p = k then W0 else ∅ := by
            ext y
            by_cases hl : l ∈ J ∧ d.slot l p = k
            · simp only [hl, and_self, ↓reduceIte, mem_preimage, U, mem_iUnion, mem_image]
              constructor
              · rintro ⟨j, _, _, z, hzW0, hEq⟩
                have hyz : z = y := (DoubleJones.Space.point.inj hEq).2
                exact hyz ▸ hzW0
              · intro hyW0
                exact ⟨l, hl.1, hl.2, y, hyW0, rfl⟩
            · simp only [hl, ↓reduceIte, mem_preimage, U, mem_iUnion, mem_image,
                mem_empty_iff_false, iff_false, not_exists]
              rintro j hj hslot z ⟨hzW0, hEq⟩
              have h1 := DoubleJones.Space.point.inj hEq
              have hyz : z = y := h1.2
              subst hyz
              have hcases : l ∈ J ∧ d.slot l p = k := by
                have hslot_eq : d.slot j z = d.slot l z := h1.1
                by_cases hzH : z ∈ d.H
                · have hpH : p ∈ d.H := by
                    by_contra hnot
                    have h := hzW0.1.2
                    simp only [hnot, ↓reduceIte] at h
                    exact h hzH
                  have h1' : j / 2 = l / 2 := by simpa only [DoubleJones.Data.slot, hzH,
                      ↓reduceIte] using hslot_eq
                  have h2' : j / 2 = k := by simpa only [DoubleJones.Data.slot, hpH,
                      ↓reduceIte] using hslot
                  refine ⟨?_, by simp only [DoubleJones.Data.slot, hpH, ↓reduceIte, ← h1', h2']⟩
                  have hl_eq : l = 2 * k ∨ l = 2 * k + 1 := by omega
                  rcases hl_eq with rfl | rfl <;> simp [J]
                · by_cases hzK : z ∈ d.K
                  · have hpK : p ∈ d.K := by
                      by_contra hnot
                      have h := hzW0.2
                      simp only [hnot, ↓reduceIte] at h
                      exact h hzK
                    have hpH : p ∉ d.H := disjoint_right.1 d.disjoint hpK
                    have h1' : (j + 1) / 2 = (l + 1) / 2 := by
                      simpa only [DoubleJones.Data.slot, hzH, ↓reduceIte, hzK] using hslot_eq
                    have h2' : (j + 1) / 2 = k := by
                      simpa only [DoubleJones.Data.slot, hpH, ↓reduceIte, hpK] using hslot
                    refine ⟨?_, by simp [DoubleJones.Data.slot, hpH, hpK, ← h1', h2']⟩
                    have hl_eq : l = 2 * k - 1 ∨ l = 2 * k := by omega
                    rcases hl_eq with rfl | rfl <;> simp [J]
                  · have hjl : j = l := by simpa only [DoubleJones.Data.slot, hzH, ↓reduceIte,
                      hzK] using hslot_eq
                    exact hjl ▸ ⟨hj, hslot⟩
              exact hl hcases
          rw [hpre]
          split_ifs <;> [exact hW0o; exact isOpen_empty]
        · simp only [U, mem_iUnion, mem_image] at h
          rcases h with ⟨_, _, _, _, _, hEq⟩; cases hEq
        · simp only [U, mem_iUnion, mem_image] at h
          rcases h with ⟨_, _, _, _, _, hEq⟩; cases hEq
      have htU : DoubleJones.Space.point k p ∈ U := by
        obtain ⟨r, hr⟩ := d.surjective_quotient (.point k p)
        cases r with
        | neg => cases hr
        | pos => cases hr
        | layer j z =>
          have h1 := DoubleJones.Space.point.inj hr
          have hz : z = p := h1.2
          have hjJ : j ∈ J := by
            have hslot : d.slot j z = k := h1.1
            unfold DoubleJones.Data.slot at hslot
            split_ifs at hslot
            · have : j = 2 * k ∨ j = 2 * k + 1 := by omega
              rcases this with rfl | rfl <;> simp [J]
            · have : j = 2 * k - 1 ∨ j = 2 * k := by omega
              rcases this with rfl | rfl <;> simp [J]
            · subst hslot; simp only [Finset.mem_insert, Finset.mem_singleton, or_true, J]
          exact mem_iUnion₂.2 ⟨j, hjJ, mem_iUnion.2 ⟨hz ▸ h1.1, p, hpW0,
            by simpa only [DoubleJones.Data.quotient, hz] using hr⟩⟩
      obtain ⟨w, hwU, hwA⟩ := mem_closure_iff.1 ht U hUo htU
      obtain ⟨j, hslot, hjJ, z, hzW0, rfl⟩ :
          ∃ j, d.slot j p = k ∧ j ∈ J ∧ ∃ z ∈ W0, d.chart j z = w := by
        simpa [U, mem_iUnion, mem_image] using hwU
      have hzV : z ∈ (hopen_j j hjJ hslot).choose := by
        have h1 := mem_iInter.1 (mem_iInter.1 (mem_iInter.1 hzW0.1.1 j) hjJ) hslot
        simpa only [hjJ, hslot, and_self, ↓reduceDIte] using h1
      exact disjoint_left.1 (hopen_j j hjJ hslot).choose_spec.2.2 hzV hwA
    obtain ⟨j, _, hslot, hpcl⟩ := hhit
    obtain ⟨u, huA, hulim⟩ := mem_closure_iff_seq_limit.1 hpcl
    refine ⟨fun n ↦ d.chart j (u n), huA, ?_⟩
    have hlim := (d.continuous_chart j).continuousAt.tendsto.comp hulim
    have hEq : d.chart j p = DoubleJones.Space.point k p := by
      simp only [DoubleJones.Data.chart, hslot]
    rwa [hEq] at hlim

/-- Open negative-end neighbourhood in `DoubleJones.Space d` avoiding `level = 0` and `.pos`. -/
private def djNegEnd {Y : Type*} [TopologicalSpace Y] (d : DoubleJones.Data Y) :
    Set (DoubleJones.Space d) :=
  {t | match t with
    | .neg => True
    | .pos => False
    | .point k _ => k ≤ -2}

/-- Open positive-end neighbourhood in `DoubleJones.Space d` avoiding `level = 0` and `.neg`. -/
private def djPosEnd {Y : Type*} [TopologicalSpace Y] (d : DoubleJones.Data Y) :
    Set (DoubleJones.Space d) :=
  {t | match t with
    | .neg => False
    | .pos => True
    | .point k _ => 2 ≤ k}

private theorem isOpen_djNegEnd {Y : Type*} [TopologicalSpace Y] (d : DoubleJones.Data Y) :
    IsOpen (djNegEnd d) := isOpen_djNegBand d le_rfl

private theorem isOpen_djPosEnd {Y : Type*} [TopologicalSpace Y] (d : DoubleJones.Data Y) :
    IsOpen (djPosEnd d) := isOpen_djPosBand d le_rfl

/-- `BernsteinTPDCorkscrew.Level` is separable (dense subset of `ℝ²` in `{y > 0}`). -/
private theorem separableSpace_level : SeparableSpace BernsteinTPDCorkscrew.Level := by
  let U : Set BernsteinTPDCorkscrew.Level := {p | 0 < (BernsteinTPDCorkscrew.toPlane p).2}
  have hU_sep : SeparableSpace U := by
    have hemb : Topology.IsEmbedding (fun p : U ↦ BernsteinTPDCorkscrew.toPlane p.val) :=
      BernsteinTPDCorkscrew.isEmbedding_toPlane_upper
    have : SecondCountableTopology U := hemb.secondCountableTopology
    exact inferInstance
  obtain ⟨D, hDcnt, hDdense⟩ := hU_sep.exists_countable_dense
  refine ⟨⟨Subtype.val '' D, hDcnt.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro W hWo hWne
  obtain ⟨p, hpW⟩ := hWne
  -- Every nonempty open set in `Level` meets `U` (since `BernsteinPlane.carrier` is dense in `ℝ²`).
  have hWU : (W ∩ U).Nonempty := by
    by_cases hpU : p ∈ U
    · exact ⟨p, hpW, hpU⟩
    · have hp0 : (BernsteinTPDCorkscrew.toPlane p).2 = 0 :=
        le_antisymm (not_lt.1 hpU) (BernsteinTPDCorkscrew.snd_nonneg p)
      obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hWo
      have hpax : p.val = Niemytzki.axisPt (BernsteinTPDCorkscrew.toPlane p).1 := by
        apply Niemytzki.toPlane_injective
        exact Prod.ext rfl (by simpa [BernsteinTPDCorkscrew.toPlane] using hp0)
      have hVnhd : V ∈ 𝓝 (Niemytzki.axisPt (BernsteinTPDCorkscrew.toPlane p).1) :=
        hVo.mem_nhds (by rwa [← hpax])
      obtain ⟨r, hrpos, hrsub⟩ :=
        (Niemytzki.hasBasis_nhds_axisPt (BernsteinTPDCorkscrew.toPlane p).1).mem_iff.1 hVnhd
      obtain ⟨q, hqD, hqB⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
        (Niemytzki.planeDisc (BernsteinTPDCorkscrew.toPlane p).1 r)
        (Niemytzki.isOpen_planeDisc _ _)
        ⟨((BernsteinTPDCorkscrew.toPlane p).1, r), by
          change ((BernsteinTPDCorkscrew.toPlane p).1 - (BernsteinTPDCorkscrew.toPlane p).1) ^ 2 +
            r ^ 2 < 2 * r * r
          nlinarith⟩
      have hqpos : 0 < q.2 := by
        have h1 : (q.1 - (BernsteinTPDCorkscrew.toPlane p).1) ^ 2 + q.2 ^ 2 < 2 * r * q.2 := hqD
        nlinarith [sq_nonneg (q.1 - (BernsteinTPDCorkscrew.toPlane p).1)]
      let p' := BernsteinTPDCorkscrew.ofCarrier hqpos.le hqB
      refine ⟨p', ?_, by simpa [U, p', BernsteinTPDCorkscrew.toPlane_ofCarrier] using hqpos⟩
      apply hrsub
      right
      change (BernsteinTPDCorkscrew.toPlane p') ∈
        Niemytzki.planeDisc (BernsteinTPDCorkscrew.toPlane p).1 r
      rwa [BernsteinTPDCorkscrew.toPlane_ofCarrier]
  obtain ⟨q, hqW, hqU⟩ := hWU
  obtain ⟨d, hdW, hdD⟩ := hDdense.inter_open_nonempty (Subtype.val ⁻¹' W)
    (hWo.preimage continuous_subtypeVal) ⟨⟨q, hqU⟩, hqW⟩
  exact ⟨d.val, hdW, d, hdD, rfl⟩

/-- `BernsteinTPDCorkscrew.Level` is not Lindelöf. -/
private theorem level_not_lindelofSpace : ¬LindelofSpace BernsteinTPDCorkscrew.Level := by
  intro hL
  let A : Set BernsteinTPDCorkscrew.Level := range BernsteinTPDCorkscrew.axis
  have hAcl : IsClosed A := by
    have : A = BernsteinTPDCorkscrew.axis '' univ := image_univ.symm
    rw [this]; exact BernsteinTPDCorkscrew.isClosed_axis_image univ
  have hAL : IsLindelof A := isLindelof_univ.of_isClosed_subset hAcl (subset_univ _)
  let U : ℝ → Set BernsteinTPDCorkscrew.Level :=
    fun r ↦ (BernsteinTPDCorkscrew.axis '' ({r}ᶜ : Set ℝ))ᶜ
  have hUo (r : ℝ) : IsOpen (U r) := (BernsteinTPDCorkscrew.isClosed_axis_image _).isOpen_compl
  have hAcov : A ⊆ ⋃ r, U r := by
    rintro _ ⟨r, rfl⟩
    refine mem_iUnion.2 ⟨r, ?_⟩
    rintro ⟨s, hsr, hEq⟩
    exact hsr (BernsteinTPDCorkscrew.axis_injective hEq)
  obtain ⟨t, htcnt, htcov⟩ := hAL.elim_countable_subcover U hUo hAcov
  have hsub : (univ : Set ℝ) ⊆ t := fun r _ ↦ by
    obtain ⟨s, hst, hrU⟩ := mem_iUnion₂.1 (htcov ⟨r, rfl⟩)
    have hrs : r = s := by by_contra hne; exact hrU ⟨r, hne, rfl⟩
    exact hrs.symm ▸ hst
  exact not_countable_real (countable_univ_iff.1 (htcnt.mono hsub))

/-- `BernsteinTPDCorkscrew.Level` is not metacompact. -/
private theorem level_not_metacompactSpace :
    ¬MetacompactSpace BernsteinTPDCorkscrew.Level := fun _ ↦
  have := separableSpace_level
  level_not_lindelofSpace lindelofSpace_of_separableSpace_of_metacompactSpace

/-- `BernsteinTPDCorkscrew.Level` is not countably paracompact. -/
private theorem level_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace BernsteinTPDCorkscrew.Level := by
  have := separableSpace_level
  have hcl : IsClosed (range BernsteinTPDCorkscrew.axis) := by
    have : range BernsteinTPDCorkscrew.axis = BernsteinTPDCorkscrew.axis '' univ := image_univ.symm
    rw [this]; exact BernsteinTPDCorkscrew.isClosed_axis_image univ
  have hcard : 𝔠 ≤ #(range BernsteinTPDCorkscrew.axis) := by
    rw [Cardinal.mk_range_eq _ BernsteinTPDCorkscrew.axis_injective, Cardinal.mk_real]
  have : DiscreteTopology (range BernsteinTPDCorkscrew.axis) := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, r, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨(BernsteinTPDCorkscrew.axis '' ({r}ᶜ : Set ℝ))ᶜ,
      (BernsteinTPDCorkscrew.isClosed_axis_image _).isOpen_compl, ?_⟩
    ext ⟨_, s, rfl⟩
    simp only [mem_preimage, mem_compl_iff, mem_image, mem_singleton_iff]
    constructor
    · intro hnot
      by_contra hsr
      exact hnot ⟨s, fun h ↦ hsr (Subtype.ext (congrArg BernsteinTPDCorkscrew.axis h)), rfl⟩
    · intro hEq ⟨t, htr, htEq⟩
      exact htr (BernsteinTPDCorkscrew.axis_injective (htEq.trans (congrArg Subtype.val hEq)))
  exact hcl.not_countablyParacompactSpace_of_continuum_le_mk hcard

/-- `Niemytzki` is not Lindelöf. -/
private theorem niemytzki_not_lindelofSpace : ¬LindelofSpace Niemytzki := by
  intro hL
  let A : Set Niemytzki := range Niemytzki.axisPt
  have hAcl : IsClosed A := by
    have : A = Niemytzki.axisPt '' univ := image_univ.symm
    rw [this]; exact BernsteinNiemytzkiCorkscrew.isClosed_axisPt_image univ
  have hAL : IsLindelof A := isLindelof_univ.of_isClosed_subset hAcl (subset_univ _)
  let U : ℝ → Set Niemytzki := fun r ↦ (Niemytzki.axisPt '' ({r}ᶜ : Set ℝ))ᶜ
  have hUo (r : ℝ) : IsOpen (U r) :=
    (BernsteinNiemytzkiCorkscrew.isClosed_axisPt_image _).isOpen_compl
  have hAcov : A ⊆ ⋃ r, U r := by
    rintro _ ⟨r, rfl⟩
    refine mem_iUnion.2 ⟨r, ?_⟩
    rintro ⟨s, hsr, hEq⟩
    exact hsr (BernsteinNiemytzkiCorkscrew.axisPt_injective hEq)
  obtain ⟨t, htcnt, htcov⟩ := hAL.elim_countable_subcover U hUo hAcov
  have hsub : (univ : Set ℝ) ⊆ t := fun r _ ↦ by
    obtain ⟨s, hst, hrU⟩ := mem_iUnion₂.1 (htcov ⟨r, rfl⟩)
    have hrs : r = s := by by_contra hne; exact hrU ⟨r, hne, rfl⟩
    exact hrs.symm ▸ hst
  exact not_countable_real (countable_univ_iff.1 (htcnt.mono hsub))

/-- `Niemytzki` is not metacompact. -/
private theorem niemytzki_not_metacompactSpace : ¬MetacompactSpace Niemytzki := fun _ ↦
  niemytzki_not_lindelofSpace lindelofSpace_of_separableSpace_of_metacompactSpace

/-- `BernsteinTPDCorkscrew.Level` is not limit point compact. -/
private theorem level_not_limitPointCompactSpace :
    ¬∀ s : Set BernsteinTPDCorkscrew.Level, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro hlpc
  let S : Set BernsteinTPDCorkscrew.Level := range (fun n : ℕ ↦ BernsteinTPDCorkscrew.axis (n : ℝ))
  have hSinf : S.Infinite :=
    infinite_range_of_injective (BernsteinTPDCorkscrew.axis_injective.comp Nat.cast_injective)
  obtain ⟨x, hx⟩ := hlpc S hSinf
  rw [accPt_iff_nhds] at hx
  by_cases hxm : ∃ n : ℕ, BernsteinTPDCorkscrew.axis (n : ℝ) = x
  · obtain ⟨n, rfl⟩ := hxm
    have hcl : IsClosed (BernsteinTPDCorkscrew.axis '' (range (Nat.cast : ℕ → ℝ) \ {(n : ℝ)})) :=
      BernsteinTPDCorkscrew.isClosed_axis_image _
    have hxU : BernsteinTPDCorkscrew.axis (n : ℝ) ∈
        (BernsteinTPDCorkscrew.axis '' (range (Nat.cast : ℕ → ℝ) \ {(n : ℝ)}))ᶜ := by
      rintro ⟨r, ⟨_, hrn⟩, hEq⟩
      exact hrn (BernsteinTPDCorkscrew.axis_injective hEq)
    obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ := hx _ (hcl.isOpen_compl.mem_nhds hxU)
    obtain ⟨m, rfl⟩ := hy2
    exact hy1 ⟨(m : ℝ), ⟨⟨m, rfl⟩, fun h ↦ hyne (congrArg BernsteinTPDCorkscrew.axis h)⟩, rfl⟩
  · have hcl : IsClosed S := by
      have heq : S = BernsteinTPDCorkscrew.axis '' range (Nat.cast : ℕ → ℝ) := by
        ext z; simp only [mem_range, mem_image, exists_exists_eq_and, S]
      rw [heq]; exact BernsteinTPDCorkscrew.isClosed_axis_image _
    have hxU : x ∈ Sᶜ := fun ⟨n, hn⟩ ↦ hxm ⟨n, hn⟩
    obtain ⟨y, ⟨hy1, hy2⟩, _⟩ := hx _ (hcl.isOpen_compl.mem_nhds hxU)
    exact hy1 hy2

/-- `Niemytzki` is not limit point compact. -/
private theorem niemytzki_not_limitPointCompactSpace :
    ¬∀ s : Set Niemytzki, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro hlpc
  let S : Set Niemytzki := range (fun n : ℕ ↦ Niemytzki.axisPt (n : ℝ))
  have hSinf : S.Infinite :=
    infinite_range_of_injective
      (BernsteinNiemytzkiCorkscrew.axisPt_injective.comp Nat.cast_injective)
  obtain ⟨x, hx⟩ := hlpc S hSinf
  rw [accPt_iff_nhds] at hx
  by_cases hxm : ∃ n : ℕ, Niemytzki.axisPt (n : ℝ) = x
  · obtain ⟨n, rfl⟩ := hxm
    have hcl : IsClosed (Niemytzki.axisPt '' (range (Nat.cast : ℕ → ℝ) \ {(n : ℝ)})) :=
      BernsteinNiemytzkiCorkscrew.isClosed_axisPt_image _
    have hxU : Niemytzki.axisPt (n : ℝ) ∈
        (Niemytzki.axisPt '' (range (Nat.cast : ℕ → ℝ) \ {(n : ℝ)}))ᶜ := by
      rintro ⟨r, ⟨_, hrn⟩, hEq⟩
      exact hrn (BernsteinNiemytzkiCorkscrew.axisPt_injective hEq)
    obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ := hx _ (hcl.isOpen_compl.mem_nhds hxU)
    obtain ⟨m, rfl⟩ := hy2
    exact hy1 ⟨(m : ℝ), ⟨⟨m, rfl⟩, fun h ↦ hyne (congrArg Niemytzki.axisPt h)⟩, rfl⟩
  · have hcl : IsClosed S := by
      have heq : S = Niemytzki.axisPt '' range (Nat.cast : ℕ → ℝ) := by ext z; simp only [
          mem_range, mem_image, exists_exists_eq_and, S]
      rw [heq]; exact BernsteinNiemytzkiCorkscrew.isClosed_axisPt_image _
    have hxU : x ∈ Sᶜ := fun ⟨n, hn⟩ ↦ hxm ⟨n, hn⟩
    obtain ⟨y, ⟨hy1, hy2⟩, _⟩ := hx _ (hcl.isOpen_compl.mem_nhds hxU)
    exact hy1 hy2

private theorem isClosedEmbedding_not_limitPointCompact {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsClosedEmbedding f)
    (hX : ¬∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ¬∀ s : Set Y, s.Infinite → ∃ y, AccPt y (𝓟 s) := by
  intro hY
  apply hX
  intro s hs
  obtain ⟨y, hy⟩ := hY (f '' s) (hs.image hf.injective.injOn)
  have hyr : y ∈ range f := by
    have : y ∈ closure (f '' s) := hy.clusterPt.mem_closure
    exact hf.isClosed_range.closure_subset_iff.2 (image_subset_range f s) this
  obtain ⟨x, rfl⟩ := hyr
  refine ⟨x, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
  obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.1 hU
  obtain ⟨V, hVo, hVU₀⟩ := hf.isInducing.isOpen_iff.1 hU₀o
  have hxV : f x ∈ V := by rwa [← mem_preimage, hVU₀]
  obtain ⟨z, ⟨hzV, ⟨x', hx's, rfl⟩⟩, hne⟩ := accPt_iff_nhds.1 hy V (hVo.mem_nhds hxV)
  have hx'U₀ : x' ∈ U₀ := by rwa [← hVU₀]
  exact ⟨x', ⟨hU₀U hx'U₀, hx's⟩, fun h ↦ hne (congrArg f h)⟩

private theorem isClosedEmbedding_not_lindelof {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsClosedEmbedding f)
    (hX : ¬LindelofSpace X) : ¬LindelofSpace Y := fun _ ↦ by
  apply hX
  have h1 : IsLindelof (range f) :=
    isLindelof_univ.of_isClosed_subset hf.isClosed_range (subset_univ _)
  rw [← image_univ] at h1
  exact ⟨hf.isEmbedding.isInducing.isLindelof_iff.2 h1⟩

/-- `HewittBernsteinTPD.Condensed attach` is sequential for every `attach`. -/
private theorem sequentialSpace_hewittTPD
    {attach : ℝ → HewittBernsteinTPD.Point × HewittBernsteinTPD.Point} :
    SequentialSpace (HewittBernsteinTPD.Condensed attach) := by
  have : FirstCountableTopology BernsteinTPDCorkscrew.Level :=
    ⟨fun x ↦ by
      have : FirstCountableTopology Niemytzki := Niemytzki.firstCountableTopology
      rw [nhds_induced]
      exact inferInstance⟩
  have : SequentialSpace BernsteinTPDCorkscrew.Space :=
    sequentialSpace_doubleJones BernsteinTPDCorkscrew.gluing
  refine ⟨fun F hF ↦ ?_⟩
  rw [HewittBernsteinTPD.isClosed_iff]
  intro i
  refine IsSeqClosed.isClosed fun u t hu hlim ↦ ?_
  exact hF (x := HewittBernsteinTPD.copy attach i ∘ u) hu
    ((HewittBernsteinTPD.continuous_copy (attach := attach) i).continuousAt.tendsto.comp hlim)

/-- `HewittCondensedBernsteinNiemytzki.Condensed attach` is sequential for every `attach`. -/
private theorem sequentialSpace_hewittCork
    {attach : ℝ →
      HewittCondensedBernsteinNiemytzki.Point × HewittCondensedBernsteinNiemytzki.Point} :
    SequentialSpace (HewittCondensedBernsteinNiemytzki.Condensed attach) := by
  have : SequentialSpace BernsteinNiemytzkiCorkscrew.Space :=
    sequentialSpace_doubleJones BernsteinNiemytzkiCorkscrew.gluing
  refine ⟨fun F hF ↦ ?_⟩
  rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
  intro i
  refine IsSeqClosed.isClosed fun u t hu hlim ↦ ?_
  exact hF (x := HewittCondensedBernsteinNiemytzki.copy attach i ∘ u) hu
    ((HewittCondensedBernsteinNiemytzki.continuous_copy
      (attach := attach) i).continuousAt.tendsto.comp hlim)

/-- Core Arens `S_2` obstruction to Fréchet–Urysohn on any space mapping continuously to
`HewittBernsteinTPD.Condensed attach`. -/
private theorem not_frechetUrysohnSpace_hewittTPD_core
    {attach : ℝ → HewittBernsteinTPD.Point × HewittBernsteinTPD.Point}
    {X : Type*} [TopologicalSpace X]
    (toBase : X → HewittBernsteinTPD.Condensed attach) (htb : Continuous toBase)
    (p : X) (pPt : HewittBernsteinTPD.Point) (hp : toBase p = ⟨pPt⟩) (hp0 : pPt.level = 0)
    (i₀ : ℝ) (j : ℕ → ℝ) (hj_inj : Injective j)
    (r : ℕ → ℕ → X)
    (hq_def : ∀ m, attach (j m) =
      (⟨i₀, BernsteinTPDCorkscrew.gluing.slot (-(2 * (m : ℤ) + 4))
          (BernsteinTPDCorkscrew.axis 0), BernsteinTPDCorkscrew.axis 0⟩,
       ⟨i₀, BernsteinTPDCorkscrew.gluing.slot (-(2 * (m : ℤ) + 4))
          (BernsteinTPDCorkscrew.axis 0), BernsteinTPDCorkscrew.axis 0⟩))
    (hr_def : ∀ m n, toBase (r m n) =
      ⟨⟨j m, BernsteinTPDCorkscrew.gluing.slot (-(2 * (n : ℤ) + 4))
          (BernsteinTPDCorkscrew.axis 0), BernsteinTPDCorkscrew.axis 0⟩⟩)
    (hp_cl : p ∈ closure {z : X | ∃ m n : ℕ, z = r m n}) :
    ¬FrechetUrysohnSpace X := by
  intro hfu
  let Base := HewittBernsteinTPD.Condensed attach
  let qPt (m : ℕ) : HewittBernsteinTPD.Point :=
    ⟨i₀, BernsteinTPDCorkscrew.gluing.slot (-(2 * (m : ℤ) + 4))
      (BernsteinTPDCorkscrew.axis 0), BernsteinTPDCorkscrew.axis 0⟩
  let rPt (m n : ℕ) : HewittBernsteinTPD.Point :=
    ⟨j m, BernsteinTPDCorkscrew.gluing.slot (-(2 * (n : ℤ) + 4))
      (BernsteinTPDCorkscrew.axis 0), BernsteinTPDCorkscrew.axis 0⟩
  obtain ⟨u, huA, hulim⟩ := hfu.closure_subset_seqClosure _ hp_cl
  choose m n hmn using huA
  have hslot_le (k : ℕ) :
      BernsteinTPDCorkscrew.gluing.slot (-(2 * (k : ℤ) + 4))
        (BernsteinTPDCorkscrew.axis 0) ≤ -2 := by
    unfold DoubleJones.Data.slot; split_ifs <;> omega
  have hq_ne_p (m' : ℕ) : qPt m' ≠ pPt := fun h ↦ by
    have hlev := congrArg HewittBernsteinTPD.Point.level h
    have h1 := hslot_le m'; dsimp only [qPt] at hlev; omega
  have hr_ne_p (m' n' : ℕ) : rPt m' n' ≠ pPt := fun h ↦ by
    have hlev := congrArg HewittBernsteinTPD.Point.level h
    have h1 := hslot_le n'; dsimp only [rPt] at hlev; omega
  by_cases hbdd : ∃ M : ℕ, ∀ k : ℕ, m k ≤ M
  · obtain ⟨M, hM⟩ := hbdd
    let F : Set Base := {z | ∃ m' ≤ M, z = ⟨qPt m'⟩ ∨ ∃ n' : ℕ, z = ⟨rPt m' n'⟩}
    have hFcl : IsClosed F := by
      rw [HewittBernsteinTPD.isClosed_iff]
      intro i
      rw [← isOpen_compl_iff, BernsteinTPDCorkscrew.gluing.isOpen_iff]
      refine ⟨fun l ↦ ?_, fun hneg ↦ ?_, fun hpos ↦ ?_⟩
      · rw [preimage_compl, isOpen_compl_iff]
        have hsub : BernsteinTPDCorkscrew.gluing.chart l ⁻¹'
            (HewittBernsteinTPD.copy attach i ⁻¹' F) ⊆ {BernsteinTPDCorkscrew.axis 0} := by
          intro x hx
          rcases hx with ⟨m', _, hEq | ⟨n', hEq⟩⟩ <;>
            exact congrArg (fun z : Base ↦ z.toPoint.coord) hEq
        exact ((finite_singleton _).subset hsub).isClosed
      · by_cases hi : ∃ m' ≤ M, i = j m'
        · obtain ⟨m', hm', rfl⟩ := hi
          exact (hneg ⟨m', hm', Or.inl (by
            apply HewittBernsteinTPD.Condensed.ext
            simp only [HewittBernsteinTPD.copy, hq_def m', neg_add_rev, Int.reduceNeg, qPt])⟩).elim
        · push Not at hi
          refine ⟨-4 * (M : ℤ) - 20, fun l hl x hmem ↦ ?_⟩
          rcases hmem with ⟨m', hm', hEq | ⟨n', hEq⟩⟩
          · have hlev := congrArg (fun z : Base ↦ z.toPoint.level) hEq
            dsimp only [DoubleJones.Data.chart, HewittBernsteinTPD.copy, qPt] at hlev
            have h1 : BernsteinTPDCorkscrew.gluing.slot l x ≤ l / 2 + 1 := by
              unfold DoubleJones.Data.slot; split_ifs <;> omega
            have h2 : -(2 * (m' : ℤ) + 4) - 1 ≤ BernsteinTPDCorkscrew.gluing.slot
                (-(2 * (m' : ℤ) + 4)) (BernsteinTPDCorkscrew.axis 0) := by
              unfold DoubleJones.Data.slot; split_ifs <;> omega
            have hm'le : (m' : ℤ) ≤ M := Nat.cast_le.2 hm'
            omega
          · exact hi m' hm' (congrArg (fun z : Base ↦ z.toPoint.index) hEq)
      · by_cases hi : ∃ m' ≤ M, i = j m'
        · obtain ⟨m', hm', rfl⟩ := hi
          exact (hpos ⟨m', hm', Or.inl (by
            apply HewittBernsteinTPD.Condensed.ext
            simp only [HewittBernsteinTPD.copy, hq_def m', neg_add_rev, Int.reduceNeg, qPt])⟩).elim
        · refine ⟨10, fun l hl x hmem ↦ ?_⟩
          have h1 : 2 ≤ BernsteinTPDCorkscrew.gluing.slot l x := by
            unfold DoubleJones.Data.slot; split_ifs <;> omega
          rcases hmem with ⟨m', _, hEq | ⟨n', hEq⟩⟩
          · have hlev := congrArg (fun z : Base ↦ z.toPoint.level) hEq
            dsimp only [DoubleJones.Data.chart, HewittBernsteinTPD.copy, qPt] at hlev
            have h2 := hslot_le m'; omega
          · have hlev := congrArg (fun z : Base ↦ z.toPoint.level) hEq
            dsimp only [DoubleJones.Data.chart, HewittBernsteinTPD.copy, rPt] at hlev
            have h2 := hslot_le n'; omega
    have hpnotF : toBase p ∉ F := by
      rw [hp]
      rintro ⟨m', _, hEq | ⟨n', hEq⟩⟩
      · exact hq_ne_p m' (congrArg HewittBernsteinTPD.Condensed.toPoint hEq).symm
      · exact hr_ne_p m' n' (congrArg HewittBernsteinTPD.Condensed.toPoint hEq).symm
    obtain ⟨K, hK⟩ := eventually_atTop.1
      (hulim ((hFcl.isOpen_compl.preimage htb).mem_nhds hpnotF))
    exact hK K le_rfl ⟨m K, hM K, Or.inr ⟨n K, by rw [hmn K, hr_def]⟩⟩
  · push Not at hbdd
    have hex_next : ∀ k : ℕ, ∃ l : ℕ, k < l ∧ m k < m l := fun k ↦ by
      let B := (Finset.range (k + 1)).sup m
      obtain ⟨l, hl⟩ := hbdd (max (m k) B)
      refine ⟨l, ?_, lt_of_le_of_lt (le_max_left _ _) hl⟩
      by_contra hle
      have hl' : l ∈ Finset.range (k + 1) :=
        Finset.mem_range.2 (Nat.lt_succ_of_le (not_lt.1 hle))
      exact (lt_of_le_of_lt (le_max_right _ _) hl).not_ge (Finset.le_sup (f := m) hl')
    let φ : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ (hex_next prev).choose
    have hφ_strict : StrictMono φ :=
      strictMono_nat_of_lt_succ fun k ↦ (hex_next (φ k)).choose_spec.1
    have hmφ_strict : StrictMono (m ∘ φ) :=
      strictMono_nat_of_lt_succ fun k ↦ (hex_next (φ k)).choose_spec.2
    let S : Set Base := range fun k : ℕ ↦ toBase (u (φ k))
    have hScl : IsClosed S := by
      rw [HewittBernsteinTPD.isClosed_iff]
      intro i
      have hsub : ((HewittBernsteinTPD.copy attach i ⁻¹' S) \
          {DoubleJones.Space.neg, DoubleJones.Space.pos}).Subsingleton := by
        intro t₁ ht₁ t₂ ht₂
        cases t₁ with
        | neg => exact (ht₁.2 (Or.inl rfl)).elim
        | pos => exact (ht₁.2 (Or.inr rfl)).elim
        | point l₁ p₁ =>
          cases t₂ with
          | neg => exact (ht₂.2 (Or.inl rfl)).elim
          | pos => exact (ht₂.2 (Or.inr rfl)).elim
          | point l₂ p₂ =>
            obtain ⟨k₁, hk₁⟩ := ht₁.1; obtain ⟨k₂, hk₂⟩ := ht₂.1
            dsimp only at hk₁ hk₂
            rw [hmn (φ k₁), hr_def] at hk₁; rw [hmn (φ k₂), hr_def] at hk₂
            have hi₁ : j (m (φ k₁)) = i := congrArg (fun z : Base ↦ z.toPoint.index) hk₁
            have hi₂ : j (m (φ k₂)) = i := congrArg (fun z : Base ↦ z.toPoint.index) hk₂
            have hk : k₁ = k₂ := hmφ_strict.injective (hj_inj (hi₁.trans hi₂.symm))
            subst hk
            have hEq := congrArg HewittBernsteinTPD.Condensed.toPoint (hk₁.symm.trans hk₂)
            have hl : l₁ = l₂ := congrArg HewittBernsteinTPD.Point.level hEq
            have hp : p₁ = p₂ := congrArg HewittBernsteinTPD.Point.coord hEq
            rw [hl, hp]
      exact ((hsub.finite.union ((finite_singleton _).insert _)).subset fun t ht ↦ by
        by_cases htip : t ∈ ({DoubleJones.Space.neg, DoubleJones.Space.pos} : Set _)
        · exact Or.inr htip
        · exact Or.inl ⟨ht, htip⟩).isClosed
    have hpnotS : toBase p ∉ S := by
      rintro ⟨k, hk⟩; dsimp only at hk
      rw [hmn (φ k), hr_def, hp] at hk
      exact hr_ne_p (m (φ k)) (n (φ k)) (congrArg HewittBernsteinTPD.Condensed.toPoint hk)
    obtain ⟨K, hK⟩ := eventually_atTop.1
      ((hulim.comp hφ_strict.tendsto_atTop) ((hScl.isOpen_compl.preimage htb).mem_nhds hpnotS))
    exact hK K le_rfl ⟨K, rfl⟩

/-- Core Arens `S_2` obstruction to Fréchet–Urysohn on any space mapping continuously to
`HewittCondensedBernsteinNiemytzki.Condensed attach`. -/
private theorem not_frechetUrysohnSpace_hewittCork_core
    {attach : ℝ →
      HewittCondensedBernsteinNiemytzki.Point × HewittCondensedBernsteinNiemytzki.Point}
    {X : Type*} [TopologicalSpace X]
    (toBase : X → HewittCondensedBernsteinNiemytzki.Condensed attach) (htb : Continuous toBase)
    (p : X) (pPt : HewittCondensedBernsteinNiemytzki.Point)
    (hp : toBase p = ⟨pPt⟩) (hp0 : pPt.level = 0)
    (i₀ : ℝ) (j : ℕ → ℝ) (hj_inj : Injective j)
    (r : ℕ → ℕ → X)
    (hq_def : ∀ m, attach (j m) =
      (⟨i₀, BernsteinNiemytzkiCorkscrew.gluing.slot (-(2 * (m : ℤ) + 4))
          (Niemytzki.axisPt 0), Niemytzki.axisPt 0⟩,
       ⟨i₀, BernsteinNiemytzkiCorkscrew.gluing.slot (-(2 * (m : ℤ) + 4))
          (Niemytzki.axisPt 0), Niemytzki.axisPt 0⟩))
    (hr_def : ∀ m n, toBase (r m n) =
      ⟨⟨j m, BernsteinNiemytzkiCorkscrew.gluing.slot (-(2 * (n : ℤ) + 4))
          (Niemytzki.axisPt 0), Niemytzki.axisPt 0⟩⟩)
    (hp_cl : p ∈ closure {z : X | ∃ m n : ℕ, z = r m n}) :
    ¬FrechetUrysohnSpace X := by
  intro hfu
  let Base := HewittCondensedBernsteinNiemytzki.Condensed attach
  let qPt (m : ℕ) : HewittCondensedBernsteinNiemytzki.Point :=
    ⟨i₀, BernsteinNiemytzkiCorkscrew.gluing.slot (-(2 * (m : ℤ) + 4))
      (Niemytzki.axisPt 0), Niemytzki.axisPt 0⟩
  let rPt (m n : ℕ) : HewittCondensedBernsteinNiemytzki.Point :=
    ⟨j m, BernsteinNiemytzkiCorkscrew.gluing.slot (-(2 * (n : ℤ) + 4))
      (Niemytzki.axisPt 0), Niemytzki.axisPt 0⟩
  obtain ⟨u, huA, hulim⟩ := hfu.closure_subset_seqClosure _ hp_cl
  choose m n hmn using huA
  have hslot_le (k : ℕ) :
      BernsteinNiemytzkiCorkscrew.gluing.slot (-(2 * (k : ℤ) + 4))
        (Niemytzki.axisPt 0) ≤ -2 := by
    unfold DoubleJones.Data.slot; split_ifs <;> omega
  have hq_ne_p (m' : ℕ) : qPt m' ≠ pPt := fun h ↦ by
    have hlev := congrArg HewittCondensedBernsteinNiemytzki.Point.level h
    have h1 := hslot_le m'; dsimp only [qPt] at hlev; omega
  have hr_ne_p (m' n' : ℕ) : rPt m' n' ≠ pPt := fun h ↦ by
    have hlev := congrArg HewittCondensedBernsteinNiemytzki.Point.level h
    have h1 := hslot_le n'; dsimp only [rPt] at hlev; omega
  by_cases hbdd : ∃ M : ℕ, ∀ k : ℕ, m k ≤ M
  · obtain ⟨M, hM⟩ := hbdd
    let F : Set Base := {z | ∃ m' ≤ M, z = ⟨qPt m'⟩ ∨ ∃ n' : ℕ, z = ⟨rPt m' n'⟩}
    have hFcl : IsClosed F := by
      rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
      intro i
      rw [← isOpen_compl_iff, BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff]
      refine ⟨fun l ↦ ?_, fun hneg ↦ ?_, fun hpos ↦ ?_⟩
      · rw [preimage_compl, isOpen_compl_iff]
        have hsub : BernsteinNiemytzkiCorkscrew.gluing.chart l ⁻¹'
            (HewittCondensedBernsteinNiemytzki.copy attach i ⁻¹' F) ⊆ {Niemytzki.axisPt 0} := by
          intro x hx
          rcases hx with ⟨m', _, hEq | ⟨n', hEq⟩⟩ <;>
            exact congrArg (fun z : Base ↦ z.toPoint.coord) hEq
        exact ((finite_singleton _).subset hsub).isClosed
      · by_cases hi : ∃ m' ≤ M, i = j m'
        · obtain ⟨m', hm', rfl⟩ := hi
          exact (hneg ⟨m', hm', Or.inl (by
            apply HewittCondensedBernsteinNiemytzki.Condensed.ext
            simp [HewittCondensedBernsteinNiemytzki.copy, hq_def m', qPt])⟩).elim
        · push Not at hi
          refine ⟨-4 * (M : ℤ) - 20, fun l hl x hmem ↦ ?_⟩
          rcases hmem with ⟨m', hm', hEq | ⟨n', hEq⟩⟩
          · have hlev := congrArg (fun z : Base ↦ z.toPoint.level) hEq
            dsimp only [DoubleJones.Data.chart, HewittCondensedBernsteinNiemytzki.copy, qPt] at hlev
            have h1 : BernsteinNiemytzkiCorkscrew.gluing.slot l x ≤ l / 2 + 1 := by
              unfold DoubleJones.Data.slot; split_ifs <;> omega
            have h2 : -(2 * (m' : ℤ) + 4) - 1 ≤ BernsteinNiemytzkiCorkscrew.gluing.slot
                (-(2 * (m' : ℤ) + 4)) (Niemytzki.axisPt 0) := by
              unfold DoubleJones.Data.slot; split_ifs <;> omega
            have hm'le : (m' : ℤ) ≤ M := Nat.cast_le.2 hm'
            omega
          · exact hi m' hm' (congrArg (fun z : Base ↦ z.toPoint.index) hEq)
      · by_cases hi : ∃ m' ≤ M, i = j m'
        · obtain ⟨m', hm', rfl⟩ := hi
          exact (hpos ⟨m', hm', Or.inl (by
            apply HewittCondensedBernsteinNiemytzki.Condensed.ext
            simp [HewittCondensedBernsteinNiemytzki.copy, hq_def m', qPt])⟩).elim
        · refine ⟨10, fun l hl x hmem ↦ ?_⟩
          have h1 : 2 ≤ BernsteinNiemytzkiCorkscrew.gluing.slot l x := by
            unfold DoubleJones.Data.slot; split_ifs <;> omega
          rcases hmem with ⟨m', _, hEq | ⟨n', hEq⟩⟩
          · have hlev := congrArg (fun z : Base ↦ z.toPoint.level) hEq
            dsimp only [DoubleJones.Data.chart, HewittCondensedBernsteinNiemytzki.copy, qPt] at hlev
            have h2 := hslot_le m'; omega
          · have hlev := congrArg (fun z : Base ↦ z.toPoint.level) hEq
            dsimp only [DoubleJones.Data.chart, HewittCondensedBernsteinNiemytzki.copy, rPt] at hlev
            have h2 := hslot_le n'; omega
    have hpnotF : toBase p ∉ F := by
      rw [hp]
      rintro ⟨m', _, hEq | ⟨n', hEq⟩⟩
      · exact hq_ne_p m' (congrArg HewittCondensedBernsteinNiemytzki.Condensed.toPoint hEq).symm
      · exact hr_ne_p m' n' (congrArg HewittCondensedBernsteinNiemytzki.Condensed.toPoint hEq).symm
    obtain ⟨K, hK⟩ := eventually_atTop.1
      (hulim ((hFcl.isOpen_compl.preimage htb).mem_nhds hpnotF))
    exact hK K le_rfl ⟨m K, hM K, Or.inr ⟨n K, by rw [hmn K, hr_def]⟩⟩
  · push Not at hbdd
    have hex_next : ∀ k : ℕ, ∃ l : ℕ, k < l ∧ m k < m l := fun k ↦ by
      let B := (Finset.range (k + 1)).sup m
      obtain ⟨l, hl⟩ := hbdd (max (m k) B)
      refine ⟨l, ?_, lt_of_le_of_lt (le_max_left _ _) hl⟩
      by_contra hle
      have hl' : l ∈ Finset.range (k + 1) :=
        Finset.mem_range.2 (Nat.lt_succ_of_le (not_lt.1 hle))
      exact (lt_of_le_of_lt (le_max_right _ _) hl).not_ge (Finset.le_sup (f := m) hl')
    let φ : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ (hex_next prev).choose
    have hφ_strict : StrictMono φ :=
      strictMono_nat_of_lt_succ fun k ↦ (hex_next (φ k)).choose_spec.1
    have hmφ_strict : StrictMono (m ∘ φ) :=
      strictMono_nat_of_lt_succ fun k ↦ (hex_next (φ k)).choose_spec.2
    let S : Set Base := range fun k : ℕ ↦ toBase (u (φ k))
    have hScl : IsClosed S := by
      rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
      intro i
      have hsub : ((HewittCondensedBernsteinNiemytzki.copy attach i ⁻¹' S) \
          {DoubleJones.Space.neg, DoubleJones.Space.pos}).Subsingleton := by
        intro t₁ ht₁ t₂ ht₂
        cases t₁ with
        | neg => exact (ht₁.2 (Or.inl rfl)).elim
        | pos => exact (ht₁.2 (Or.inr rfl)).elim
        | point l₁ p₁ =>
          cases t₂ with
          | neg => exact (ht₂.2 (Or.inl rfl)).elim
          | pos => exact (ht₂.2 (Or.inr rfl)).elim
          | point l₂ p₂ =>
            obtain ⟨k₁, hk₁⟩ := ht₁.1; obtain ⟨k₂, hk₂⟩ := ht₂.1
            dsimp only at hk₁ hk₂
            rw [hmn (φ k₁), hr_def] at hk₁; rw [hmn (φ k₂), hr_def] at hk₂
            have hi₁ : j (m (φ k₁)) = i := congrArg (fun z : Base ↦ z.toPoint.index) hk₁
            have hi₂ : j (m (φ k₂)) = i := congrArg (fun z : Base ↦ z.toPoint.index) hk₂
            have hk : k₁ = k₂ := hmφ_strict.injective (hj_inj (hi₁.trans hi₂.symm))
            subst hk
            have hEq :=
              congrArg HewittCondensedBernsteinNiemytzki.Condensed.toPoint (hk₁.symm.trans hk₂)
            have hl : l₁ = l₂ := congrArg HewittCondensedBernsteinNiemytzki.Point.level hEq
            have hp : p₁ = p₂ := congrArg HewittCondensedBernsteinNiemytzki.Point.coord hEq
            rw [hl, hp]
      exact ((hsub.finite.union ((finite_singleton _).insert _)).subset fun t ht ↦ by
        by_cases htip : t ∈ ({DoubleJones.Space.neg, DoubleJones.Space.pos} : Set _)
        · exact Or.inr htip
        · exact Or.inl ⟨ht, htip⟩).isClosed
    have hpnotS : toBase p ∉ S := by
      rintro ⟨k, hk⟩; dsimp only at hk
      rw [hmn (φ k), hr_def, hp] at hk
      exact hr_ne_p (m (φ k)) (n (φ k))
        (congrArg HewittCondensedBernsteinNiemytzki.Condensed.toPoint hk)
    obtain ⟨K, hK⟩ := eventually_atTop.1
      ((hulim.comp hφ_strict.tendsto_atTop) ((hScl.isOpen_compl.preimage htb).mem_nhds hpnotS))
    exact hK K le_rfl ⟨K, rfl⟩

end HewittSharedHelpers

/-! ## 7. `KModifiedHewittBernsteinTPD` -/

section KModifiedHewittBernsteinTPDClosures

open KModifiedHewittBernsteinTPD

private def kModTPDChart1 : BernsteinTPDCorkscrew.Level → KModifiedHewittBernsteinTPD.Space :=
  fun p ↦ ⟨HewittBernsteinTPD.copy attachOffSeq 1 (BernsteinTPDCorkscrew.gluing.chart 0 p)⟩

private theorem isClosedEmbedding_kModTPDChart1 : IsClosedEmbedding kModTPDChart1 := by
  have hbase : IsClosedEmbedding (HewittBernsteinTPD.copy attachOffSeq 1 ∘
      BernsteinTPDCorkscrew.gluing.chart 0) :=
    HewittBernsteinTPD.closedEmbedding_chart 1 0
  have hdisj : Disjoint (range (HewittBernsteinTPD.copy attachOffSeq 1 ∘
      BernsteinTPDCorkscrew.gluing.chart 0)) seqSet := by
    refine disjoint_left.2 ?_
    rintro _ ⟨p, rfl⟩ hseq
    have hidx : (1 : ℝ) = 0 := hseq.1
    norm_num at hidx
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap ?_ ?_ ?_
  · rw [continuous_def]
    intro U hUo
    rcases hUo with ⟨V, W, hVo, hWo, hEq⟩
    have hpre : kModTPDChart1 ⁻¹' U =
        (HewittBernsteinTPD.copy attachOffSeq 1 ∘ BernsteinTPDCorkscrew.gluing.chart 0) ⁻¹'
          (V ∪ W) := by
      ext p
      simp only [mem_preimage, kModTPDChart1, Function.comp_apply, mem_union]
      have hmem : (⟨HewittBernsteinTPD.copy attachOffSeq 1
          (BernsteinTPDCorkscrew.gluing.chart 0 p)⟩ : Space) ∈ U ↔
          HewittBernsteinTPD.copy attachOffSeq 1 (BernsteinTPDCorkscrew.gluing.chart 0 p) ∈
            V ∪ (W \ seqSet) :=
        iff_of_eq (congrArg (fun s : Set Base ↦
          HewittBernsteinTPD.copy attachOffSeq 1 (BernsteinTPDCorkscrew.gluing.chart 0 p) ∈ s) hEq)
      rw [hmem]
      have hnot : HewittBernsteinTPD.copy attachOffSeq 1
          (BernsteinTPDCorkscrew.gluing.chart 0 p) ∉ seqSet :=
        disjoint_left.1 hdisj ⟨p, rfl⟩
      simp only [mem_union, Set.mem_sdiff, hnot, not_false_eq_true, and_true]
    rw [hpre]
    exact (hVo.union hWo).preimage hbase.continuous
  · intro p q h
    exact hbase.injective (congrArg Space.toBase h)
  · intro F hF
    have hcl_base : IsClosed (Space.toBase '' (kModTPDChart1 '' F)) := by
      have heq : Space.toBase '' (kModTPDChart1 '' F) =
          (HewittBernsteinTPD.copy attachOffSeq 1 ∘ BernsteinTPDCorkscrew.gluing.chart 0) '' F := by
        ext x; simp only [kModTPDChart1, image_image, mem_image, Subtype.exists, comp_apply]
      rw [heq]
      exact hbase.isClosedMap F hF
    have hpre : Space.toBase ⁻¹' (Space.toBase '' (kModTPDChart1 '' F)) = kModTPDChart1 '' F :=
      preimage_image_eq _ fun a b h ↦ by cases a; cases b; cases h; rfl
    rw [← hpre]
    exact hcl_base.preimage continuous_toBase

/-- `KModifiedHewittBernsteinTPD.Space` is not metacompact. -/
theorem kModTPD_not_metacompactSpace : ¬MetacompactSpace Space := fun _ ↦
  level_not_metacompactSpace isClosedEmbedding_kModTPDChart1.metacompactSpace

/-- `KModifiedHewittBernsteinTPD.Space` is not countably paracompact. -/
theorem kModTPD_not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := fun _ ↦
  level_not_countablyParacompactSpace isClosedEmbedding_kModTPDChart1.countablyParacompactSpace

/-- `KModifiedHewittBernsteinTPD.Space` is not Lindelöf. -/
theorem kModTPD_not_lindelofSpace : ¬LindelofSpace Space :=
  isClosedEmbedding_not_lindelof isClosedEmbedding_kModTPDChart1 level_not_lindelofSpace

/-- `KModifiedHewittBernsteinTPD.Space` is not limit point compact. -/
theorem kModTPD_not_limitPointCompactSpace :
    ¬∀ s : Set Space, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  isClosedEmbedding_not_limitPointCompact isClosedEmbedding_kModTPDChart1
    level_not_limitPointCompactSpace

/-- `KModifiedHewittBernsteinTPD.Space` is not sequentially discrete. -/
theorem kModTPD_not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Space := by
  intro hsd
  -- Pick a sequence in `Level` converging to `baseLevel` in `index = 1`!
  have hseq : ∀ n : ℕ, ∃ q : ℝ × ℝ, q ∈ BernsteinPlane.carrier ∧
      dist q HewittBernsteinTPD.basePlane < 1 / (n + 2 : ℝ) ∧ q ≠ HewittBernsteinTPD.basePlane := by
    intro n
    have hpos : (0 : ℝ) < 1 / (n + 2 : ℝ) := by positivity
    let O : Set (ℝ × ℝ) := Metric.ball HewittBernsteinTPD.basePlane (1 / (n + 2 : ℝ)) \
      {HewittBernsteinTPD.basePlane}
    have hOo : IsOpen O := Metric.isOpen_ball.sdiff isClosed_singleton
    have hOne : O.Nonempty := ⟨(HewittBernsteinTPD.basePlane.1 + 1 / (2 * (n + 2 : ℝ)),
      HewittBernsteinTPD.basePlane.2), by
        refine ⟨?_, fun h ↦ ?_⟩
        · have hpos2 : (0 : ℝ) < 1 / (2 * ((n : ℝ) + 2)) := by positivity
          rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq,
            add_sub_cancel_left, sub_self, abs_zero, abs_of_pos hpos2, max_eq_left hpos2.le]
          apply one_div_lt_one_div_of_lt (by positivity)
          linarith
        · have h1 : HewittBernsteinTPD.basePlane.1 + 1 / (2 * ((n : ℝ) + 2)) =
              HewittBernsteinTPD.basePlane.1 := congrArg Prod.fst h
          have : (0 : ℝ) < 1 / (2 * ((n : ℝ) + 2)) := by positivity
          linarith⟩
    obtain ⟨q, hqO, hqB⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty O hOo hOne
    exact ⟨q, hqB, hqO.1, hqO.2⟩
  choose q hqB hqdist hqne using hseq
  have hqpos (n : ℕ) : 0 < (q n).2 := by
    have h1 := HewittBernsteinTPD.one_lt_basePlane_snd
    have h2 : |(q n).2 - HewittBernsteinTPD.basePlane.2| < 1 / (n + 2 : ℝ) :=
      lt_of_le_of_lt (le_max_right _ _) (by simpa [Prod.dist_eq, Real.dist_eq] using hqdist n)
    have h3 : (1 : ℝ) / (n + 2 : ℝ) ≤ 1 / 2 :=
      one_div_le_one_div_of_le (by norm_num) (by linarith)
    have h4 := (abs_lt.1 h2).1
    linarith
  let u : ℕ → BernsteinTPDCorkscrew.Level := fun n ↦
    BernsteinTPDCorkscrew.ofCarrier (hqpos n).le (hqB n)
  let x₀ : BernsteinTPDCorkscrew.Level :=
    BernsteinTPDCorkscrew.ofCarrier (by linarith [HewittBernsteinTPD.one_lt_basePlane_snd])
      HewittBernsteinTPD.basePlane_mem_carrier
  have htend : Tendsto u atTop (𝓝 x₀) := by
    have htend_plane : Tendsto (fun n ↦ BernsteinTPDCorkscrew.toPlane (u n)) atTop
        (𝓝 (BernsteinTPDCorkscrew.toPlane x₀)) := by
      rw [Metric.tendsto_atTop]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N, fun n hn ↦ ?_⟩
      simp only [u, x₀, BernsteinTPDCorkscrew.toPlane_ofCarrier]
      refine (hqdist n).trans_le ?_
      have h1 : (1 : ℝ) / (n + 2 : ℝ) ≤ 1 / (N + 1 : ℝ) := by
        apply one_div_le_one_div_of_le (by positivity)
        have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn
        linarith
      exact h1.trans hN.le
    have hsub : Tendsto (fun n ↦ (⟨u n,
        by simpa only [BernsteinTPDCorkscrew.toPlane_ofCarrier, u] using hqpos n⟩ :
        {p : BernsteinTPDCorkscrew.Level // 0 < (BernsteinTPDCorkscrew.toPlane p).2})) atTop
        (𝓝 ⟨x₀, by simpa [x₀, BernsteinTPDCorkscrew.toPlane_ofCarrier] using
          (by linarith [HewittBernsteinTPD.one_lt_basePlane_snd] :
            (0 : ℝ) < HewittBernsteinTPD.basePlane.2)⟩) :=
      BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.tendsto_nhds_iff.2 htend_plane
    exact continuous_subtypeVal.continuousAt.tendsto.comp hsub
  have h1 := hsd.eventually_eq_of_tendsto _ _
    (isClosedEmbedding_kModTPDChart1.continuous.continuousAt.tendsto.comp htend)
  obtain ⟨N, hN⟩ := eventually_atTop.1 h1
  have heq := isClosedEmbedding_kModTPDChart1.injective (hN N le_rfl)
  have hpeq : q N = HewittBernsteinTPD.basePlane := by
    simpa [u, x₀, BernsteinTPDCorkscrew.toPlane_ofCarrier] using
      congrArg BernsteinTPDCorkscrew.toPlane heq
  exact hqne N hpeq

/-- `KModifiedHewittBernsteinTPD.Space` is not anticompact. -/
theorem kModTPD_not_anticompactSpace : ¬AnticompactSpace Space := by
  intro hac
  apply kModTPD_not_sequentiallyDiscreteSpace
  refine ⟨fun u x hux ↦ ?_⟩
  have hfin : (insert x (range u)).Finite :=
    hac.finite_of_isCompact _ hux.isCompact_insert_range
  have : T1Space Space := t25Space.t2Space.t1Space
  have hcl : IsClosed (range u \ {x}) :=
    (hfin.subset (sdiff_subset.trans (subset_insert _ _))).isClosed
  have hopen : IsOpen ((range u \ {x})ᶜ) := hcl.isOpen_compl
  have hxmem : x ∈ (range u \ {x})ᶜ := fun h ↦ h.2 rfl
  filter_upwards [hux (hopen.mem_nhds hxmem)] with n hn
  by_contra hne
  exact hn ⟨⟨n, rfl⟩, hne⟩

/-- `KModifiedHewittBernsteinTPD.Space` fails the countable chain condition. -/
theorem kModTPD_not_ccc :
    ¬∀ S : Set (Set Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro hccc
  let B₀ : Set BernsteinTPDCorkscrew.Level :=
    {p | 1 < (BernsteinTPDCorkscrew.toPlane p).2}
  have hB₀o : IsOpen B₀ := isOpen_lt continuous_const
    (continuous_snd.comp BernsteinTPDCorkscrew.continuous_toPlane)
  let S₀ (r i : ℝ) : Set BernsteinTPDCorkscrew.Space :=
    if i = r then BernsteinTPDCorkscrew.gluing.chart 0 '' B₀ else ∅
  let T (_ : ℝ) (b : Bool) : Set BernsteinTPDCorkscrew.Space :=
    if b then djPosEnd BernsteinTPDCorkscrew.gluing else djNegEnd BernsteinTPDCorkscrew.gluing
  have hSo (r i : ℝ) : IsOpen (S₀ r i) := by
    by_cases hi : i = r
    · subst hi; simp only [S₀, ↓reduceIte]
      rw [BernsteinTPDCorkscrew.gluing.isOpen_iff]
      refine ⟨fun j ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
      · by_cases hj : j = 0
        · subst hj
          have hpre : BernsteinTPDCorkscrew.gluing.chart 0 ⁻¹'
              (BernsteinTPDCorkscrew.gluing.chart 0 '' B₀) = B₀ :=
            preimage_image_eq B₀ (BernsteinTPDCorkscrew.gluing.closedEmbedding_chart 0).injective
          rwa [hpre]
        · have hpre : BernsteinTPDCorkscrew.gluing.chart j ⁻¹'
              (BernsteinTPDCorkscrew.gluing.chart 0 '' B₀) = ∅ := by
            ext p
            simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
            intro q hq hEq
            have h1 := DoubleJones.Space.point.inj hEq
            have hq' : 1 < (BernsteinTPDCorkscrew.toPlane q).2 := hq
            have hslot_q : BernsteinTPDCorkscrew.gluing.slot 0 q = 0 :=
              BernsteinTPDCorkscrew.slot_of_pos_snd 0 (by linarith)
            have hslot_p : BernsteinTPDCorkscrew.gluing.slot j p = j :=
              BernsteinTPDCorkscrew.slot_of_pos_snd j (by rw [← h1.2]; linarith)
            exact hj (hslot_p.symm.trans (h1.1.symm.trans hslot_q))
          rw [hpre]; exact isOpen_empty
      · rcases h with ⟨q, _, hEq⟩; cases hEq
      · rcases h with ⟨q, _, hEq⟩; cases hEq
    · simp only [hi, ↓reduceIte, isOpen_empty, S₀]
  have hSnot (r i : ℝ) (b : Bool) : HewittBernsteinTPD.tip b ∉ S₀ r i := by
    by_cases hi : i = r
    · subst hi; simp only [S₀, ↓reduceIte]; rintro ⟨q, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S₀]
  have hTo (i : ℝ) (b : Bool) : IsOpen (T i b) := by
    cases b <;> simp [T, isOpen_djNegEnd, isOpen_djPosEnd]
  have hTtip (i : ℝ) (b c : Bool) : HewittBernsteinTPD.tip c ∈ T i b ↔ c = b := by
    cases b <;> cases c <;> simp [T, HewittBernsteinTPD.tip, djNegEnd, djPosEnd]
  let U (r : ℝ) : Set Space := Space.toBase ⁻¹' (HewittBernsteinTPD.grow attachOffSeq (S₀ r) T)
  have hUo (r : ℝ) : IsOpen (U r) :=
    (HewittBernsteinTPD.isOpen_grow (hSnot r) hTtip (hSo r) hTo).preimage continuous_toBase
  let baseL : BernsteinTPDCorkscrew.Level :=
    BernsteinTPDCorkscrew.ofCarrier (by linarith [HewittBernsteinTPD.one_lt_basePlane_snd])
      HewittBernsteinTPD.basePlane_mem_carrier
  have hUne (r : ℝ) : (U r).Nonempty := by
    refine ⟨⟨⟨⟨r, 0, baseL⟩⟩⟩, HewittBernsteinTPD.Reached.seed _ ?_⟩
    simp only [S₀, ↓reduceIte, HewittBernsteinTPD.ordinary]
    refine ⟨baseL, by simpa [B₀, baseL, BernsteinTPDCorkscrew.toPlane_ofCarrier] using
      HewittBernsteinTPD.one_lt_basePlane_snd, ?_⟩
    change DoubleJones.Space.point (BernsteinTPDCorkscrew.gluing.slot 0 baseL) baseL =
      DoubleJones.Space.point 0 baseL
    rw [BernsteinTPDCorkscrew.slot_of_pos_snd 0
      (by simpa [baseL, BernsteinTPDCorkscrew.toPlane_ofCarrier] using
        (by linarith [HewittBernsteinTPD.one_lt_basePlane_snd] :
          (0 : ℝ) < HewittBernsteinTPD.basePlane.2))]
  have hUdisj : Pairwise fun r₁ r₂ ↦ Disjoint (U r₁) (U r₂) := by
    have haux : ∀ {r₁ r₂ : ℝ} {x : Base},
        HewittBernsteinTPD.Reached attachOffSeq (S₀ r₁) T x →
        HewittBernsteinTPD.Reached attachOffSeq (S₀ r₂) T x → r₁ = r₂ := by
      intro r₁ r₂ x h₁
      induction h₁ with
      | seed x hx =>
        intro h₂
        cases h₂ with
        | seed _ hx₂ =>
          by_cases h1 : x.toPoint.index = r₁
          · by_cases h2 : x.toPoint.index = r₂
            · exact h1.symm.trans h2
            · simp only [h2, ↓reduceIte, mem_empty_iff_false, S₀] at hx₂
          · simp only [h1, ↓reduceIte, mem_empty_iff_false, S₀] at hx
        | child _ b _ ht =>
          have h0 : x.toPoint.level = 0 := by
            by_cases h1 : x.toPoint.index = r₁
            · simp only [S₀, h1, ↓reduceIte] at hx
              rcases hx with ⟨q, hq, hEq⟩
              have hq' : 1 < (BernsteinTPDCorkscrew.toPlane q).2 := hq
              have hslot := BernsteinTPDCorkscrew.slot_of_pos_snd 0 (by linarith)
              exact (DoubleJones.Space.point.inj hEq).1.symm.trans hslot
            · simp only [h1, ↓reduceIte, mem_empty_iff_false, S₀] at hx
          cases b <;> simp only [T, HewittBernsteinTPD.ordinary, djNegEnd, djPosEnd,
            mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht <;> omega
      | child x b hp ht ih =>
        intro h₂
        cases h₂ with
        | seed _ hx₂ =>
          have h0 : x.toPoint.level = 0 := by
            by_cases h2 : x.toPoint.index = r₂
            · simp only [S₀, h2, ↓reduceIte] at hx₂
              rcases hx₂ with ⟨q, hq, hEq⟩
              have hq' : 1 < (BernsteinTPDCorkscrew.toPlane q).2 := hq
              have hslot := BernsteinTPDCorkscrew.slot_of_pos_snd 0 (by linarith)
              exact (DoubleJones.Space.point.inj hEq).1.symm.trans hslot
            · simp only [h2, ↓reduceIte, mem_empty_iff_false, S₀] at hx₂
          cases b <;> simp only [T, HewittBernsteinTPD.ordinary, djNegEnd, djPosEnd,
            mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht <;> omega
        | child _ b' hp' ht' =>
          have hbb' : b = b' := by
            cases b <;> cases b' <;> simp only [T, HewittBernsteinTPD.ordinary, djNegEnd, djPosEnd,
              mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht ht' <;> first | rfl | omega
          subst hbb'
          exact ih hp'
    intro r₁ r₂ hne
    exact disjoint_left.2 fun x hx₁ hx₂ ↦ hne (haux hx₁ hx₂)
  have hUinj : Injective U := fun r₁ r₂ h ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hUne r₁
    exact disjoint_left.1 (hUdisj hne) hx (h ▸ hx)
  have hScnt : (range U).Countable := hccc (range U)
    (by rintro _ ⟨r, rfl⟩; exact ⟨hUo r, hUne r⟩)
    (by rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne; exact hUdisj fun h ↦ hne (congrArg U h))
  exact not_countable_real (countable_univ_iff.1 ((hScnt.preimage hUinj).mono
    (show (univ : Set ℝ) ⊆ U ⁻¹' range U from fun r _ ↦ mem_range_self r)))

/-- `KModifiedHewittBernsteinTPD.Space` has no isolated points. -/
private theorem kModTPD_no_isolated (x : Space) : ¬IsOpen ({x} : Set Space) := by
  intro hxo
  have hconn := stronglyConnectedSpace.preconnectedSpace
  have hcl : IsClosed ({x} : Set Space) := t25Space.t2Space.t1Space.t1 x
  have huniv : ({x} : Set Space) = univ :=
    (isClopen_iff.1 ⟨hcl, hxo⟩).resolve_left (singleton_nonempty x).ne_empty
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.1 (huniv.symm ▸ mem_univ y))

/-- `KModifiedHewittBernsteinTPD.Space` has no countable dispersion set. -/
theorem kModTPD_not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space := by
  have : T1Space Space := t25Space.t2Space.t1Space
  have : LocallyConnectedSpace Space := locallyConnectedSpace
  exact not_hasCountableDispersionSet_of_locallyConnected_not_ccc
    kModTPD_no_isolated kModTPD_not_ccc

private theorem kModTPD_tendsto_seq :
    Tendsto (fun n : ℕ ↦ (⟨⟨0, 0, seqLevel n⟩⟩ : Base)) atTop (𝓝 ⟨HewittBernsteinTPD.basePt⟩) := by
  let baseL : BernsteinTPDCorkscrew.Level :=
    BernsteinTPDCorkscrew.ofCarrier (by linarith [HewittBernsteinTPD.one_lt_basePlane_snd])
      HewittBernsteinTPD.basePlane_mem_carrier
  have htend_plane : Tendsto seqPlane atTop (𝓝 HewittBernsteinTPD.basePlane) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun m hm ↦ ?_⟩
    have hdist : dist (seqPlane m) HewittBernsteinTPD.basePlane < 1 / ((m : ℝ) + 2) :=
      (exists_seqPlane m).choose_spec.1.2
    have hle : (1 : ℝ) / ((m : ℝ) + 2) ≤ 1 / ((N : ℝ) + 1) := by
      apply one_div_le_one_div_of_le (by positivity)
      have : (N : ℝ) ≤ (m : ℝ) := Nat.cast_le.2 hm
      linarith
    exact hdist.trans_le (hle.trans hN.le)
  have h1 : Tendsto seqLevel atTop (𝓝 baseL) := by
    have hsub : Tendsto (fun m ↦ (⟨seqLevel m, by
        simpa only [seqLevel, BernsteinTPDCorkscrew.toPlane_ofCarrier] using seqPlane_snd_pos m⟩ :
        {p : BernsteinTPDCorkscrew.Level // 0 < (BernsteinTPDCorkscrew.toPlane p).2})) atTop
        (𝓝 ⟨baseL, by simpa [baseL, BernsteinTPDCorkscrew.toPlane_ofCarrier] using
          (by linarith [HewittBernsteinTPD.one_lt_basePlane_snd] :
            (0 : ℝ) < HewittBernsteinTPD.basePlane.2)⟩) := by
      rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.tendsto_nhds_iff]
      have hcomp : ((fun p : {p : BernsteinTPDCorkscrew.Level //
          0 < (BernsteinTPDCorkscrew.toPlane p).2} ↦ BernsteinTPDCorkscrew.toPlane p.val) ∘
          fun m ↦ ⟨seqLevel m, by
            simpa [seqLevel, BernsteinTPDCorkscrew.toPlane_ofCarrier] using seqPlane_snd_pos m⟩) =
          seqPlane := funext fun m ↦
            BernsteinTPDCorkscrew.toPlane_ofCarrier (seqPlane_snd_pos m).le (seqPlane_mem_carrier m)
      rw [hcomp, BernsteinTPDCorkscrew.toPlane_ofCarrier]
      exact htend_plane
    exact continuous_subtypeVal.continuousAt.tendsto.comp hsub
  have h2 := ((HewittBernsteinTPD.closedEmbedding_chart
    (attach := attachOffSeq) 0 0).continuous.continuousAt.tendsto).comp h1
  have hfn : (HewittBernsteinTPD.copy attachOffSeq 0 ∘ BernsteinTPDCorkscrew.gluing.chart 0) ∘
      seqLevel = fun n : ℕ ↦ (⟨⟨0, 0, seqLevel n⟩⟩ : Base) := by
    funext n
    simp only [Function.comp_apply, HewittBernsteinTPD.copy, DoubleJones.Data.chart]
    apply HewittBernsteinTPD.Condensed.ext
    apply HewittBernsteinTPD.Point.ext
    · rfl
    · change BernsteinTPDCorkscrew.gluing.slot 0 (seqLevel n) = 0
      exact BernsteinTPDCorkscrew.slot_of_pos_snd 0
        (by simpa only [seqLevel, BernsteinTPDCorkscrew.toPlane_ofCarrier] using seqPlane_snd_pos n)
    · rfl
  have hlim_eq :
      (HewittBernsteinTPD.copy attachOffSeq 0 ∘ BernsteinTPDCorkscrew.gluing.chart 0) baseL =
      (⟨HewittBernsteinTPD.basePt⟩ : Base) := by
    simp only [Function.comp_apply, HewittBernsteinTPD.copy, DoubleJones.Data.chart]
    apply HewittBernsteinTPD.Condensed.ext
    apply HewittBernsteinTPD.Point.ext
    · rfl
    · exact BernsteinTPDCorkscrew.slot_of_pos_snd 0
        (by simpa [baseL, BernsteinTPDCorkscrew.toPlane_ofCarrier] using
          (by linarith [HewittBernsteinTPD.one_lt_basePlane_snd] :
            (0 : ℝ) < HewittBernsteinTPD.basePlane.2))
    · rfl
  rwa [hfn, hlim_eq] at h2

private theorem kModTPD_seq_isolated {y : Base} (hy : y ∈ seqSet) :
    ∃ O : Set Base, IsOpen O ∧ y ∈ O ∧ O ∩ seqSet = {y} := by
  have hne : y ≠ ⟨HewittBernsteinTPD.basePt⟩ := fun h ↦ by
    have hy' : y.toPoint ∈ seqPoint := hy
    rw [h] at hy'
    exact basePt_notMem_seqPoint hy'
  obtain ⟨O₁, O₂, hO₁o, hO₂o, hyO₁, hbO₂, hdisj⟩ := t2_separation hne
  obtain ⟨N, hN⟩ := eventually_atTop.1 (kModTPD_tendsto_seq (hO₂o.mem_nhds hbO₂))
  let Fbad : Set Base :=
    (fun m : ℕ ↦ (⟨⟨0, 0, seqLevel m⟩⟩ : Base)) '' (Finset.range N : Set ℕ) \ {y}
  have hFbad_cl : IsClosed Fbad := (((Finset.range N).finite_toSet.image _).sdiff).isClosed
  refine ⟨O₁ \ Fbad, hO₁o.sdiff hFbad_cl, ⟨hyO₁, fun h ↦ h.2 rfl⟩, ?_⟩
  apply Subset.antisymm
  · rintro z ⟨⟨hzO₁, hzF⟩, hzseq⟩
    by_contra hne'
    rcases hzseq with ⟨hz0, hzlev, m, hm⟩
    have hzeq : z = ⟨⟨0, 0, seqLevel m⟩⟩ := by
      apply HewittBernsteinTPD.Condensed.ext
      apply HewittBernsteinTPD.Point.ext <;> simp [hz0, hzlev, hm]
    subst hzeq
    by_cases hmN : m < N
    · exact hzF ⟨⟨m, Finset.mem_range.2 hmN, rfl⟩, hne'⟩
    · exact disjoint_left.1 hdisj hzO₁ (hN m (not_lt.1 hmN))
  · exact singleton_subset_iff.2 ⟨⟨hyO₁, fun h ↦ h.2 rfl⟩, hy⟩

private theorem kModTPD_baseOpen_not_subset_seqSet {V : Set Base} (hVo : IsOpen V)
    (hVne : V.Nonempty) : (V \ seqSet).Nonempty := by
  by_contra hemp
  rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
  obtain ⟨y, hyV⟩ := hVne
  obtain ⟨O, hOo, hyO, hOinter⟩ := kModTPD_seq_isolated (hemp hyV)
  apply kModTPD_no_isolated ⟨y⟩
  have heq : ({⟨y⟩} : Set Space) = Space.toBase ⁻¹' (V ∩ O) := by
    ext z
    simp only [mem_singleton_iff, mem_preimage, mem_inter_iff]
    constructor
    · rintro rfl; exact ⟨hyV, hyO⟩
    · rintro ⟨hzV, hzO⟩
      have hEq' : z.toBase = y := mem_singleton_iff.1 (hOinter ▸ ⟨hzO, hemp hzV⟩)
      cases z; cases hEq'; rfl
  rw [heq]
  exact (hVo.inter hOo).preimage continuous_toBase

/-- `KModifiedHewittBernsteinTPD.Space` is first category (not second category). -/
theorem kModTPD_not_secondCategory : ¬¬IsMeagre (univ : Set Space) := by
  apply not_not_intro
  rw [isMeagre_iff_countable_union_isNowhereDense]
  let B (n : ℤ) : Set Space := Space.toBase ⁻¹' range (HewittBernsteinTPD.bandMap attachOffSeq n)
  let S : Set (Set Space) := range B ∪ {Space.toBase ⁻¹' seqSet}
  refine ⟨S, ?_, ?_, ?_⟩
  · rintro F (⟨n, rfl⟩ | rfl)
    · have hBcl : IsClosed (B n) :=
        (HewittBernsteinTPD.closedEmbedding_bandMap n).isClosed_range.preimage continuous_toBase
      rw [IsNowhereDense, hBcl.closure_eq]
      apply eq_empty_of_forall_notMem
      intro x hx
      have hopen : IsOpen (interior (B n)) := isOpen_interior
      rcases hopen with ⟨V, W, hVo, hWo, hEq⟩
      have hmem : x.toBase ∈ V ∪ (W \ seqSet) :=
        (iff_of_eq (congrArg (fun s : Set Base ↦ x.toBase ∈ s) hEq)).1 hx
      obtain ⟨y, hyU, hynot⟩ : ∃ y : Base, y ∈ V ∪ (W \ seqSet) ∧ y ∉ seqSet := by
        rcases hmem with hxV | ⟨hxW, hxnot⟩
        · obtain ⟨y, hyV, hynot⟩ := kModTPD_baseOpen_not_subset_seqSet hVo ⟨x.toBase, hxV⟩
          exact ⟨y, Or.inl hyV, hynot⟩
        · exact ⟨x.toBase, Or.inr ⟨hxW, hxnot⟩, hxnot⟩
      let yOff : OffSeq := ⟨y.toPoint, hynot⟩
      let i : ℝ := pairsOffSeq.symm (yOff, yOff)
      have hi : attachOffSeq i = (y.toPoint, y.toPoint) := by simp only [attachOffSeq,
          Equiv.apply_symm_apply, i, yOff]
      have hyVW : y ∈ V ∪ W := by
        rcases hyU with h | ⟨h, _⟩
        · exact Or.inl h
        · exact Or.inr h
      have hopen_i : IsOpen (HewittBernsteinTPD.copy attachOffSeq i ⁻¹' (V ∪ W)) :=
        (HewittBernsteinTPD.isOpen_iff.1 (hVo.union hWo) i)
      have hneg_mem :
          DoubleJones.Space.neg ∈ HewittBernsteinTPD.copy attachOffSeq i ⁻¹' (V ∪ W) := by
        change HewittBernsteinTPD.copy attachOffSeq i .neg ∈ V ∪ W
        have hEq' : HewittBernsteinTPD.copy attachOffSeq i .neg = y := by
          apply HewittBernsteinTPD.Condensed.ext; simp only [HewittBernsteinTPD.copy, hi]
        rwa [hEq']
      obtain ⟨M, hM⟩ := (BernsteinTPDCorkscrew.gluing.isOpen_iff.1 hopen_i).2.1 hneg_mem
      let m : ℤ := min M (min (2 * n - 10) (-2 * n - 10))
      let p₀ := BernsteinTPDCorkscrew.axis 0
      have hmemVW : HewittBernsteinTPD.copy attachOffSeq i
          (BernsteinTPDCorkscrew.gluing.chart m p₀) ∈ V ∪ W :=
        hM m (min_le_left _ _) p₀
      have hnot_seq : HewittBernsteinTPD.copy attachOffSeq i
          (BernsteinTPDCorkscrew.gluing.chart m p₀) ∉ seqSet := by
        rintro ⟨_, _, k, hk⟩
        have h0 : (0 : ℝ) = (seqPlane k).2 := by
          have hc := congrArg (fun p ↦ (BernsteinTPDCorkscrew.toPlane p).2) hk
          change (BernsteinTPDCorkscrew.toPlane (seqLevel k)).2 =
            (BernsteinTPDCorkscrew.toPlane p₀).2 at hc
          simpa [p₀, seqLevel, BernsteinTPDCorkscrew.toPlane_axis,
            BernsteinTPDCorkscrew.toPlane_ofCarrier] using hc.symm
        linarith [seqPlane_snd_pos k]
      have hmemU : (⟨HewittBernsteinTPD.copy attachOffSeq i
          (BernsteinTPDCorkscrew.gluing.chart m p₀)⟩ : Space) ∈ interior (B n) := by
        have h1 : HewittBernsteinTPD.copy attachOffSeq i
            (BernsteinTPDCorkscrew.gluing.chart m p₀) ∈ V ∪ (W \ seqSet) := by
          rcases hmemVW with h | h
          · exact Or.inl h
          · exact Or.inr ⟨h, hnot_seq⟩
        exact (iff_of_eq (congrArg (fun s : Set Base ↦
          HewittBernsteinTPD.copy attachOffSeq i
            (BernsteinTPDCorkscrew.gluing.chart m p₀) ∈ s) hEq)).2 h1
      obtain ⟨⟨j, q⟩, hband⟩ := interior_subset hmemU
      have hslot := congrArg (fun z : Base ↦ z.toPoint.level) hband
      simp only [HewittBernsteinTPD.bandMap, HewittBernsteinTPD.copy,
        DoubleJones.Data.chart] at hslot
      have hm1 : m ≤ 2 * n - 10 := (min_le_right _ _).trans (min_le_left _ _)
      have hm2 : m ≤ -2 * n - 10 := (min_le_right _ _).trans (min_le_right _ _)
      have hslot_m : BernsteinTPDCorkscrew.gluing.slot m p₀ ≤ m / 2 + 1 := by
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      have hslot_n : min n (-n) - 1 ≤ BernsteinTPDCorkscrew.gluing.slot n q := by
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      omega
    · have hScl : IsClosed (Space.toBase ⁻¹' seqSet) := by
        rw [← isOpen_compl_iff]
        refine ⟨∅, univ, isOpen_empty, isOpen_univ, ?_⟩
        ext x; simp only [preimage_compl, mem_compl_iff, mem_preimage, empty_subset,
            sup_of_le_right, Set.mem_sdiff, mem_univ, true_and]
      rw [IsNowhereDense, hScl.closure_eq]
      apply eq_empty_of_forall_notMem
      intro x hx
      have hopen : IsOpen (interior (Space.toBase ⁻¹' seqSet)) := isOpen_interior
      rcases hopen with ⟨V, W, hVo, hWo, hEq⟩
      have hx_in : x.toBase ∈ V ∪ (W \ seqSet) :=
        (iff_of_eq (congrArg (fun s : Set Base ↦ x.toBase ∈ s) hEq)).1 hx
      have hx_seq : x.toBase ∈ seqSet := interior_subset (s := Space.toBase ⁻¹' seqSet) hx
      have hxV : x.toBase ∈ V := hx_in.resolve_right fun h ↦ h.2 hx_seq
      obtain ⟨y, hyV, hynot⟩ := kModTPD_baseOpen_not_subset_seqSet hVo ⟨x.toBase, hxV⟩
      have hy : (⟨y⟩ : Space) ∈ interior (Space.toBase ⁻¹' seqSet) :=
        (iff_of_eq (congrArg (fun s : Set Base ↦ y ∈ s) hEq)).2 (Or.inl hyV)
      exact hynot (interior_subset (s := Space.toBase ⁻¹' seqSet) hy)
  · exact (countable_range _).union (countable_singleton _)
  · intro x _
    have hx := HewittBernsteinTPD.iUnion_band (attach := attachOffSeq)
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hx.symm ▸ mem_univ x.toBase)
    exact mem_sUnion.2 ⟨B n, Or.inl ⟨n, rfl⟩, hn⟩

/-- `KModifiedHewittBernsteinTPD.Space` is not semiregular. -/
theorem kModTPD_not_semiregularSpace : ¬SemiregularSpace Space := by
  intro hsr
  let U : Set Space := Space.toBase ⁻¹' seqSetᶜ
  have hUo : IsOpen U := ⟨∅, univ, isOpen_empty, isOpen_univ, by ext x; simp [U]⟩
  have h0U : origin ∈ U := fun h ↦ basePt_notMem_seqPoint h
  obtain ⟨O, hOreg, h0O, hOU⟩ :=
    (semiregularSpace_iff Space).1 hsr |>.isOpen_iff.1 hUo origin h0U
  have hOo : IsOpen O := hOreg ▸ isOpen_interior
  rcases hOo with ⟨V, W, hVo, hWo, hEq⟩
  have h0VW : origin.toBase ∈ V ∪ W := by
    have hmem : origin.toBase ∈ V ∪ (W \ seqSet) :=
      (iff_of_eq (congrArg (fun s : Set Base ↦ origin.toBase ∈ s) hEq)).1 h0O
    rcases hmem with h | ⟨h, _⟩
    · exact Or.inl h
    · exact Or.inr h
  have hVW_cl : Space.toBase ⁻¹' (V ∪ W) ⊆ closure O := by
    intro y hy
    by_cases hys : y.toBase ∈ seqSet
    · rw [mem_closure_iff]
      intro G hGo hyG
      rcases hGo with ⟨V', W', hV'o, hW'o, hEq'⟩
      have hyV' : y.toBase ∈ V' := by
        have hmem : y.toBase ∈ V' ∪ (W' \ seqSet) :=
          (iff_of_eq (congrArg (fun s : Set Base ↦ y.toBase ∈ s) hEq')).1 hyG
        exact hmem.resolve_right fun h ↦ h.2 hys
      obtain ⟨z, ⟨hz1, hz2⟩, hznot⟩ :=
        kModTPD_baseOpen_not_subset_seqSet ((hVo.union hWo).inter hV'o) ⟨y.toBase, hy, hyV'⟩
      refine ⟨⟨z⟩, ?_, ?_⟩
      · exact (iff_of_eq (congrArg (fun s : Set Base ↦ z ∈ s) hEq')).2 (Or.inl hz2)
      · have hzO : z ∈ V ∪ (W \ seqSet) := by
          rcases hz1 with h | h
          · exact Or.inl h
          · exact Or.inr ⟨h, hznot⟩
        exact (iff_of_eq (congrArg (fun s : Set Base ↦ z ∈ s) hEq)).2 hzO
    · apply subset_closure
      have hyO : y.toBase ∈ V ∪ (W \ seqSet) := by
        rcases hy with h | h
        · exact Or.inl h
        · exact Or.inr ⟨h, hys⟩
      exact (iff_of_eq (congrArg (fun s : Set Base ↦ y.toBase ∈ s) hEq)).2 hyO
  have hVW_sub_O : Space.toBase ⁻¹' (V ∪ W) ⊆ O :=
    hOreg ▸ interior_maximal hVW_cl ((hVo.union hWo).preimage continuous_toBase)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (kModTPD_tendsto_seq ((hVo.union hWo).mem_nhds h0VW))
  have hN_in_O : (⟨⟨⟨0, 0, seqLevel N⟩⟩⟩ : Space) ∈ O := hVW_sub_O (hN N le_rfl)
  exact hOU hN_in_O ⟨rfl, rfl, N, rfl⟩

/-- `KModifiedHewittBernsteinTPD.Space` is sequential. -/
theorem kModTPD_sequentialSpace : SequentialSpace Space := by
  classical
  have : FirstCountableTopology BernsteinTPDCorkscrew.Level :=
    ⟨fun x ↦ by
      have : FirstCountableTopology Niemytzki := Niemytzki.firstCountableTopology
      rw [nhds_induced]
      exact inferInstance⟩
  have : SequentialSpace BernsteinTPDCorkscrew.Space :=
    sequentialSpace_doubleJones BernsteinTPDCorkscrew.gluing
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff]
  let U : Set Base := Space.mk ⁻¹' Fᶜ
  let E : Set Base := Space.mk ⁻¹' F \ seqSet
  let K₀ : Set BernsteinTPDCorkscrew.Space :=
    closure (HewittBernsteinTPD.copy attachOffSeq 0 ⁻¹' E)
  let C : Set Base := E ∪ (seqSet ∩ (HewittBernsteinTPD.copy attachOffSeq 0 '' K₀))
  have hcopy_tendsto_space : ∀ (i : ℝ) (u : ℕ → BernsteinTPDCorkscrew.Space)
      (t : BernsteinTPDCorkscrew.Space),
      (∀ n, HewittBernsteinTPD.copy attachOffSeq i (u n) ∉ seqSet) →
      Tendsto u atTop (𝓝 t) →
      Tendsto (fun n ↦ (⟨HewittBernsteinTPD.copy attachOffSeq i (u n)⟩ : Space)) atTop
        (𝓝 ⟨HewittBernsteinTPD.copy attachOffSeq i t⟩) := fun i u t hunot hlim ↦ by
    have hbase := (HewittBernsteinTPD.continuous_copy
      (attach := attachOffSeq) i).continuousAt.tendsto.comp hlim
    rw [tendsto_nhds]
    intro G hGo htG
    rcases hGo with ⟨V, W, hVo, hWo, hEq⟩
    have htVW : HewittBernsteinTPD.copy attachOffSeq i t ∈ V ∪ W := by
      have hmem : HewittBernsteinTPD.copy attachOffSeq i t ∈ V ∪ (W \ seqSet) :=
        (iff_of_eq (congrArg (fun s : Set Base ↦
          HewittBernsteinTPD.copy attachOffSeq i t ∈ s) hEq)).1 htG
      rcases hmem with h | ⟨h, _⟩
      · exact Or.inl h
      · exact Or.inr h
    filter_upwards [hbase ((hVo.union hWo).mem_nhds htVW)] with n hn
    have hmem' : HewittBernsteinTPD.copy attachOffSeq i (u n) ∈ V ∪ (W \ seqSet) := by
      rcases hn with h | h
      · exact Or.inl h
      · exact Or.inr ⟨h, hunot n⟩
    exact (iff_of_eq (congrArg (fun s : Set Base ↦
      HewittBernsteinTPD.copy attachOffSeq i (u n) ∈ s) hEq)).2 hmem'
  have hCcl : IsClosed C := by
    rw [HewittBernsteinTPD.isClosed_iff]
    intro i
    by_cases hi : i = 0
    · subst hi
      have hpre : HewittBernsteinTPD.copy attachOffSeq 0 ⁻¹' C = K₀ := by
        apply Subset.antisymm
        · rintro t (htE | ⟨htseq, s, hsK₀, hsEq⟩)
          · exact subset_closure htE
          · have htord : t = s := by
              cases t with
              | neg =>
                have h1 : (pairsOffSeq 0).2.val ∈ seqPoint := by
                  dsimp only [seqSet, HewittBernsteinTPD.copy, attachOffSeq, mem_ofPred_eq] at htseq
                  exact htseq
                exact ((pairsOffSeq 0).2.property h1).elim
              | pos =>
                have h1 : (pairsOffSeq 0).1.val ∈ seqPoint := by
                  dsimp only [seqSet, HewittBernsteinTPD.copy, attachOffSeq, mem_ofPred_eq] at htseq
                  exact htseq
                exact ((pairsOffSeq 0).1.property h1).elim
              | point k₁ p₁ =>
                cases s with
                | neg =>
                  have htseq' : HewittBernsteinTPD.copy attachOffSeq 0 DoubleJones.Space.neg ∈
                      seqSet := hsEq ▸ htseq
                  dsimp only [seqSet, HewittBernsteinTPD.copy, attachOffSeq,
                      mem_ofPred_eq] at htseq'
                  exact ((pairsOffSeq 0).2.property htseq').elim
                | pos =>
                  have htseq' : HewittBernsteinTPD.copy attachOffSeq 0 DoubleJones.Space.pos ∈
                      seqSet := hsEq ▸ htseq
                  dsimp only [seqSet, HewittBernsteinTPD.copy, attachOffSeq,
                      mem_ofPred_eq] at htseq'
                  exact ((pairsOffSeq 0).1.property htseq').elim
                | point k₂ p₂ =>
                  have hEq := congrArg HewittBernsteinTPD.Condensed.toPoint hsEq
                  have hk : k₂ = k₁ := congrArg HewittBernsteinTPD.Point.level hEq
                  have hp : p₂ = p₁ := congrArg HewittBernsteinTPD.Point.coord hEq
                  rw [hk, hp]
            exact htord ▸ hsK₀
        · intro t htK₀
          by_cases htseq : HewittBernsteinTPD.copy attachOffSeq 0 t ∈ seqSet
          · exact Or.inr ⟨htseq, t, htK₀, rfl⟩
          · have hfu : FrechetUrysohnSpace BernsteinTPDCorkscrew.Space :=
              frechetUrysohnSpace_doubleJones BernsteinTPDCorkscrew.gluing
            obtain ⟨u, huE, hulim⟩ := hfu.closure_subset_seqClosure _ htK₀
            have hlim := hcopy_tendsto_space 0 u t (fun n ↦ (huE n).2) hulim
            exact Or.inl ⟨hF (fun n ↦ (huE n).1) hlim, htseq⟩
      rw [hpre]
      exact isClosed_closure
    · have hdisj : Disjoint (range (HewittBernsteinTPD.copy attachOffSeq i)) seqSet := by
        refine disjoint_left.2 ?_
        rintro _ ⟨t, rfl⟩ htseq
        cases t with
        | neg =>
          dsimp only [seqSet, HewittBernsteinTPD.copy, attachOffSeq, mem_ofPred_eq] at htseq
          exact (pairsOffSeq i).2.property htseq
        | pos =>
          dsimp only [seqSet, HewittBernsteinTPD.copy, attachOffSeq, mem_ofPred_eq] at htseq
          exact (pairsOffSeq i).1.property htseq
        | point k p => exact hi htseq.1
      have hpre : HewittBernsteinTPD.copy attachOffSeq i ⁻¹' C =
          HewittBernsteinTPD.copy attachOffSeq i ⁻¹' E := by
        ext t
        simp only [mem_preimage, C, mem_union, mem_inter_iff]
        have hnot : HewittBernsteinTPD.copy attachOffSeq i t ∉ seqSet :=
          disjoint_left.1 hdisj ⟨t, rfl⟩
        simp only [hnot, mem_image, false_and, or_false]
      rw [hpre]
      refine IsSeqClosed.isClosed fun u t hu hlim ↦ ?_
      have hlim' := hcopy_tendsto_space i u t (fun n ↦ (hu n).2) hlim
      exact ⟨hF (fun n ↦ (hu n).1) hlim', disjoint_left.1 hdisj ⟨t, rfl⟩⟩
  let W : Set Base := Cᶜ
  have hWo : IsOpen W := hCcl.isOpen_compl
  have hVex : ∀ x ∈ U ∩ seqSet, ∃ O : Set Base, IsOpen O ∧ x ∈ O ∧ O ⊆ U := by
    intro x ⟨hxU, hxseq⟩
    obtain ⟨O, hOo, hxO, hOinter⟩ := kModTPD_seq_isolated hxseq
    have hxnotC : x ∉ C := by
      rintro (hxE | ⟨_, t, htK₀, htEq⟩)
      · exact hxE.2 hxseq
      · have hfu : FrechetUrysohnSpace BernsteinTPDCorkscrew.Space :=
          frechetUrysohnSpace_doubleJones BernsteinTPDCorkscrew.gluing
        obtain ⟨u, huE, hulim⟩ := hfu.closure_subset_seqClosure _ htK₀
        have hlim := hcopy_tendsto_space 0 u t (fun n ↦ (huE n).2) hulim
        rw [htEq] at hlim
        exact hxU (hF (fun n ↦ (huE n).1) hlim)
    refine ⟨W ∩ O, hWo.inter hOo, ⟨hxnotC, hxO⟩, fun y ⟨hyW, hyO⟩ ↦ ?_⟩
    by_cases hys : y ∈ seqSet
    · have hyeq : y = x := mem_singleton_iff.1 (hOinter ▸ ⟨hyO, hys⟩)
      exact hyeq ▸ hxU
    · by_contra hynotU
      exact hyW (Or.inl ⟨not_not.1 hynotU, hys⟩)
  choose O hOo hxO hOsub using fun x : ↥(U ∩ seqSet) ↦ hVex x.val x.property
  let V : Set Base := ⋃ x : ↥(U ∩ seqSet), O x
  refine ⟨V, W, isOpen_iUnion hOo, hWo, ?_⟩
  ext x
  simp only [mem_preimage, mem_union, Set.mem_sdiff, V, mem_iUnion]
  constructor
  · intro hx
    by_cases hxs : x ∈ seqSet
    · exact Or.inl ⟨⟨x, hx, hxs⟩, hxO ⟨x, hx, hxs⟩⟩
    · refine Or.inr ⟨?_, hxs⟩
      rintro (hxE | ⟨hxseq, _⟩)
      · exact hx hxE.1
      · exact hxs hxseq
  · rintro (⟨y, hxy⟩ | ⟨hxW, hxs⟩)
    · exact hOsub y hxy
    · by_contra hxnotU
      exact hxW (Or.inl ⟨not_not.1 hxnotU, hxs⟩)

/-- `KModifiedHewittBernsteinTPD.Space` is not Fréchet–Urysohn. -/
theorem kModTPD_not_frechetUrysohnSpace : ¬FrechetUrysohnSpace Space := by
  let pPt : HewittBernsteinTPD.Point := ⟨1, 0, BernsteinTPDCorkscrew.axis 0⟩
  have hpnot : pPt ∉ seqPoint := fun h ↦ by
    have h1 : (1 : ℝ) = 0 := h.1; norm_num at h1
  let pOff : OffSeq := ⟨pPt, hpnot⟩
  let i₀ : ℝ := pairsOffSeq.symm (pOff, pOff)
  have hi₀ : attachOffSeq i₀ = (pPt, pPt) := by simp only [attachOffSeq, Equiv.apply_symm_apply,
      i₀, pOff]
  let qPt (m : ℕ) : HewittBernsteinTPD.Point :=
    ⟨i₀, BernsteinTPDCorkscrew.gluing.slot (-(2 * (m : ℤ) + 4))
      (BernsteinTPDCorkscrew.axis 0), BernsteinTPDCorkscrew.axis 0⟩
  have hqnot (m : ℕ) : qPt m ∉ seqPoint := fun ⟨_, _, k, hk⟩ ↦ by
    have h0 : (0 : ℝ) = (seqPlane k).2 := by
      have hc := congrArg (fun p ↦ (BernsteinTPDCorkscrew.toPlane p).2) hk
      change (BernsteinTPDCorkscrew.toPlane (seqLevel k)).2 =
        (BernsteinTPDCorkscrew.toPlane (BernsteinTPDCorkscrew.axis 0)).2 at hc
      simpa [seqLevel, BernsteinTPDCorkscrew.toPlane_axis,
        BernsteinTPDCorkscrew.toPlane_ofCarrier] using hc.symm
    linarith [seqPlane_snd_pos k]
  let qOff (m : ℕ) : OffSeq := ⟨qPt m, hqnot m⟩
  have hqOff_inj : Injective qOff := fun a b h ↦ by
    have hlev : (qPt a).level = (qPt b).level := congrArg (fun z : OffSeq ↦ z.val.level) h
    dsimp [qPt] at hlev; unfold DoubleJones.Data.slot at hlev; split_ifs at hlev <;> omega
  let j (m : ℕ) : ℝ := pairsOffSeq.symm (qOff m, qOff m)
  have hj_inj : Injective j := fun a b h ↦
    hqOff_inj (Prod.mk.inj (pairsOffSeq.symm.injective h)).1
  have hj (m : ℕ) : attachOffSeq (j m) = (qPt m, qPt m) := by simp only [attachOffSeq,
      Equiv.apply_symm_apply, j, qOff]
  let rPt (m n : ℕ) : HewittBernsteinTPD.Point :=
    ⟨j m, BernsteinTPDCorkscrew.gluing.slot (-(2 * (n : ℤ) + 4))
      (BernsteinTPDCorkscrew.axis 0), BernsteinTPDCorkscrew.axis 0⟩
  refine not_frechetUrysohnSpace_hewittTPD_core Space.toBase continuous_toBase
    ⟨⟨pPt⟩⟩ pPt rfl rfl i₀ j hj_inj (fun m n ↦ ⟨⟨rPt m n⟩⟩) hj (fun _ _ ↦ rfl) ?_
  rw [mem_closure_iff]
  intro U hUo hpU
  rcases hUo with ⟨V, W, hVo, hWo, hEq⟩
  have hpVW : (⟨pPt⟩ : Base) ∈ V ∪ W := by
    have hmem : (⟨pPt⟩ : Base) ∈ V ∪ (W \ seqSet) :=
      (iff_of_eq (congrArg (fun s : Set Base ↦ (⟨pPt⟩ : Base) ∈ s) hEq)).1 hpU
    rcases hmem with h | ⟨h, _⟩
    · exact Or.inl h
    · exact Or.inr h
  have hneg_i₀ :
      DoubleJones.Space.neg ∈ HewittBernsteinTPD.copy attachOffSeq i₀ ⁻¹' (V ∪ W) := by
    change HewittBernsteinTPD.copy attachOffSeq i₀ .neg ∈ V ∪ W
    have hEq' : HewittBernsteinTPD.copy attachOffSeq i₀ .neg = ⟨pPt⟩ := by
      apply HewittBernsteinTPD.Condensed.ext; simp only [HewittBernsteinTPD.copy, hi₀]
    rwa [hEq']
  obtain ⟨M, hM⟩ := (BernsteinTPDCorkscrew.gluing.isOpen_iff.1
    (HewittBernsteinTPD.isOpen_iff.1 (hVo.union hWo) i₀)).2.1 hneg_i₀
  let m : ℕ := Int.toNat (-M)
  have hqVW : (⟨qPt m⟩ : Base) ∈ V ∪ W :=
    hM (-(2 * (m : ℤ) + 4)) (by omega) (BernsteinTPDCorkscrew.axis 0)
  have hneg_jm :
      DoubleJones.Space.neg ∈ HewittBernsteinTPD.copy attachOffSeq (j m) ⁻¹' (V ∪ W) := by
    change HewittBernsteinTPD.copy attachOffSeq (j m) .neg ∈ V ∪ W
    have hEq' : HewittBernsteinTPD.copy attachOffSeq (j m) .neg = ⟨qPt m⟩ := by
      apply HewittBernsteinTPD.Condensed.ext; simp only [HewittBernsteinTPD.copy, hj m]
    rwa [hEq']
  obtain ⟨N, hN⟩ := (BernsteinTPDCorkscrew.gluing.isOpen_iff.1
    (HewittBernsteinTPD.isOpen_iff.1 (hVo.union hWo) (j m))).2.1 hneg_jm
  let n : ℕ := Int.toNat (-N)
  have hrVW : (⟨rPt m n⟩ : Base) ∈ V ∪ W :=
    hN (-(2 * (n : ℤ) + 4)) (by omega) (BernsteinTPDCorkscrew.axis 0)
  have hrnot : (⟨rPt m n⟩ : Base) ∉ seqSet := fun ⟨_, _, k, hk⟩ ↦ by
    have h0 : (0 : ℝ) = (seqPlane k).2 := by
      have hc := congrArg (fun p ↦ (BernsteinTPDCorkscrew.toPlane p).2) hk
      change (BernsteinTPDCorkscrew.toPlane (seqLevel k)).2 =
        (BernsteinTPDCorkscrew.toPlane (BernsteinTPDCorkscrew.axis 0)).2 at hc
      simpa [seqLevel, BernsteinTPDCorkscrew.toPlane_axis,
        BernsteinTPDCorkscrew.toPlane_ofCarrier] using hc.symm
    linarith [seqPlane_snd_pos k]
  refine ⟨⟨⟨rPt m n⟩⟩, ?_, m, n, rfl⟩
  have hmem' : (⟨rPt m n⟩ : Base) ∈ V ∪ (W \ seqSet) := by
    rcases hrVW with h | h
    · exact Or.inl h
    · exact Or.inr ⟨h, hrnot⟩
  exact (iff_of_eq (congrArg (fun s : Set Base ↦ (⟨rPt m n⟩ : Base) ∈ s) hEq)).2 hmem'

end KModifiedHewittBernsteinTPDClosures

/-! ## 8. `KModifiedHewittCorkscrew` -/

section KModifiedHewittCorkscrewClosures

open KModifiedHewittCorkscrew

/-- `KModifiedHewittCorkscrew.Space` has cardinality `𝔠`. -/
theorem kModCork_card : #Space = 𝔠 := by
  have heq : Space ≃ HewittCondensedBernsteinNiemytzki.Point :=
    { toFun := fun x ↦ x.toBase.toPoint
      invFun := fun p ↦ ⟨⟨p⟩⟩
      left_inv := fun ⟨⟨_⟩⟩ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr heq]
  exact HewittCondensedBernsteinNiemytzki.cardinal_point

private def kModCorkChart1 : Niemytzki → KModifiedHewittCorkscrew.Space :=
  fun p ↦ ⟨HewittCondensedBernsteinNiemytzki.copy attachOffSeq 1
    (BernsteinNiemytzkiCorkscrew.gluing.chart 0 p)⟩

private theorem isClosedEmbedding_kModCorkChart1 : IsClosedEmbedding kModCorkChart1 := by
  have hbase : IsClosedEmbedding (HewittCondensedBernsteinNiemytzki.copy attachOffSeq 1 ∘
      BernsteinNiemytzkiCorkscrew.gluing.chart 0) :=
    HewittCondensedBernsteinNiemytzki.closedEmbedding_chart (attach := attachOffSeq) 1 0
  have hcont : Continuous kModCorkChart1 := by
    rw [continuous_def]
    intro U hUo
    rcases hUo with ⟨V, W, hVo, hWo, hEq⟩
    have hpre : kModCorkChart1 ⁻¹' U =
        (HewittCondensedBernsteinNiemytzki.copy attachOffSeq 1 ∘
          BernsteinNiemytzkiCorkscrew.gluing.chart 0) ⁻¹' (V ∪ W) := by
      ext p
      have hnot : HewittCondensedBernsteinNiemytzki.copy attachOffSeq 1
          (BernsteinNiemytzkiCorkscrew.gluing.chart 0 p) ∉ seqSet := fun h ↦ by
        have h1 : (1 : ℝ) = 0 := h.1; norm_num at h1
      have hmem : kModCorkChart1 p ∈ U ↔
          HewittCondensedBernsteinNiemytzki.copy attachOffSeq 1
            (BernsteinNiemytzkiCorkscrew.gluing.chart 0 p) ∈ V ∪ (W \ seqSet) :=
        iff_of_eq (congrArg (fun s : Set Base ↦
          HewittCondensedBernsteinNiemytzki.copy attachOffSeq 1
            (BernsteinNiemytzkiCorkscrew.gluing.chart 0 p) ∈ s) hEq)
      rw [mem_preimage, hmem]
      simp only [mem_union, Set.mem_sdiff, hnot, not_false_eq_true, and_true, preimage_union,
          mem_preimage, comp_apply]
    rw [hpre]
    exact (hVo.union hWo).preimage hbase.continuous
  refine ⟨⟨⟨?_⟩, fun _ _ h ↦ hbase.injective (congrArg Space.toBase h)⟩, ?_⟩
  · refine le_antisymm hcont.le_induced ?_
    intro U hUo
    obtain ⟨V, hVo, hVU⟩ := hbase.isEmbedding.isInducing.isOpen_iff.1 hUo
    exact ⟨Space.toBase ⁻¹' V, hVo.preimage continuous_toBase, hVU⟩
  · have hrng : range kModCorkChart1 = Space.toBase ⁻¹'
        range (HewittCondensedBernsteinNiemytzki.copy attachOffSeq 1 ∘
          BernsteinNiemytzkiCorkscrew.gluing.chart 0) := by
      ext ⟨z⟩; simp only [mem_range, kModCorkChart1, Space.mk.injEq, mem_preimage, comp_apply]
    rw [hrng]
    exact hbase.isClosed_range.preimage continuous_toBase

/-- `KModifiedHewittCorkscrew.Space` is not metacompact. -/
theorem kModCork_not_metacompactSpace : ¬MetacompactSpace Space := fun _ ↦
  niemytzki_not_metacompactSpace isClosedEmbedding_kModCorkChart1.metacompactSpace

/-- `KModifiedHewittCorkscrew.Space` is not countably paracompact. -/
theorem kModCork_not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := fun _ ↦
  Niemytzki.not_countablyParacompactSpace
    isClosedEmbedding_kModCorkChart1.countablyParacompactSpace

/-- `KModifiedHewittCorkscrew.Space` is not Lindelöf. -/
theorem kModCork_not_lindelofSpace : ¬LindelofSpace Space :=
  isClosedEmbedding_not_lindelof isClosedEmbedding_kModCorkChart1 niemytzki_not_lindelofSpace

/-- `KModifiedHewittCorkscrew.Space` is not limit point compact. -/
theorem kModCork_not_limitPointCompactSpace :
    ¬∀ s : Set Space, s.Infinite → ∃ x : Space, AccPt x (𝓟 s) :=
  isClosedEmbedding_not_limitPointCompact isClosedEmbedding_kModCorkChart1
    niemytzki_not_limitPointCompactSpace

/-- `KModifiedHewittCorkscrew.Space` fails the countable chain condition. -/
theorem kModCork_not_ccc :
    ¬∀ S : Set (Set Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro hccc
  let B₀ : Set Niemytzki := {p | 1 < p.toPlane.2}
  have hB₀o : IsOpen B₀ := isOpen_lt continuous_const
    (continuous_snd.comp Niemytzki.continuous_toPlane)
  let S₀ (r i : ℝ) : Set BernsteinNiemytzkiCorkscrew.Space :=
    if i = r then BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' B₀ else ∅
  let T (_ : ℝ) (b : Bool) : Set BernsteinNiemytzkiCorkscrew.Space :=
    if b then djPosEnd BernsteinNiemytzkiCorkscrew.gluing
    else djNegEnd BernsteinNiemytzkiCorkscrew.gluing
  have hSo (r i : ℝ) : IsOpen (S₀ r i) := by
    by_cases hi : i = r
    · subst hi; simp only [S₀, ↓reduceIte]
      rw [BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff]
      refine ⟨fun j ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
      · by_cases hj : j = 0
        · subst hj
          have hpre : BernsteinNiemytzkiCorkscrew.gluing.chart 0 ⁻¹'
              (BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' B₀) = B₀ :=
            preimage_image_eq B₀
              (BernsteinNiemytzkiCorkscrew.gluing.closedEmbedding_chart 0).injective
          rwa [hpre]
        · have hpre : BernsteinNiemytzkiCorkscrew.gluing.chart j ⁻¹'
              (BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' B₀) = ∅ := by
            ext p
            simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists,
              not_and]
            intro q hq hEq
            have h1 := DoubleJones.Space.point.inj hEq
            have hq' : 1 < q.toPlane.2 := hq
            have hslot_q : BernsteinNiemytzkiCorkscrew.gluing.slot 0 q = 0 :=
              HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by linarith)
            have hslot_p : BernsteinNiemytzkiCorkscrew.gluing.slot j p = j :=
              HewittCondensedBernsteinNiemytzki.slot_of_pos_snd j (by rw [← h1.2]; linarith)
            exact hj (hslot_p.symm.trans (h1.1.symm.trans hslot_q))
          rw [hpre]; exact isOpen_empty
      · rcases h with ⟨q, _, hEq⟩; cases hEq
      · rcases h with ⟨q, _, hEq⟩; cases hEq
    · simp only [hi, ↓reduceIte, isOpen_empty, S₀]
  have hSnot (r i : ℝ) (b : Bool) : HewittCondensedBernsteinNiemytzki.tip b ∉ S₀ r i := by
    by_cases hi : i = r
    · subst hi; simp only [S₀, ↓reduceIte]; rintro ⟨q, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S₀]
  have hTo (i : ℝ) (b : Bool) : IsOpen (T i b) := by
    cases b <;> simp [T, isOpen_djNegEnd, isOpen_djPosEnd]
  have hTtip (i : ℝ) (b c : Bool) :
      HewittCondensedBernsteinNiemytzki.tip c ∈ T i b ↔ c = b := by
    cases b <;> cases c <;>
      simp [T, HewittCondensedBernsteinNiemytzki.tip, djNegEnd, djPosEnd]
  let U (r : ℝ) : Set Space :=
    Space.toBase ⁻¹' (HewittCondensedBernsteinNiemytzki.grow attachOffSeq (S₀ r) T)
  have hUo (r : ℝ) : IsOpen (U r) :=
    (HewittCondensedBernsteinNiemytzki.isOpen_grow (hSnot r) hTtip (hSo r) hTo).preimage
      continuous_toBase
  let baseN : Niemytzki := Niemytzki.ofPlane (0, 2)
  have hUne (r : ℝ) : (U r).Nonempty := by
    refine ⟨⟨⟨⟨r, 0, baseN⟩⟩⟩, HewittCondensedBernsteinNiemytzki.Reached.seed _ ?_⟩
    simp only [S₀, ↓reduceIte, HewittCondensedBernsteinNiemytzki.ordinary]
    refine ⟨baseN, by
      change 1 < (Niemytzki.ofPlane (0, 2)).toPlane.2
      rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num, ?_⟩
    change DoubleJones.Space.point (BernsteinNiemytzkiCorkscrew.gluing.slot 0 baseN) baseN =
      DoubleJones.Space.point 0 baseN
    rw [HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by
      rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num)]
  have hUdisj : Pairwise fun r₁ r₂ ↦ Disjoint (U r₁) (U r₂) := by
    have haux : ∀ {r₁ r₂ : ℝ} {x : Base},
        HewittCondensedBernsteinNiemytzki.Reached attachOffSeq (S₀ r₁) T x →
        HewittCondensedBernsteinNiemytzki.Reached attachOffSeq (S₀ r₂) T x → r₁ = r₂ := by
      intro r₁ r₂ x h₁
      induction h₁ with
      | seed x hx =>
        intro h₂
        cases h₂ with
        | seed _ hx₂ =>
          by_cases h1 : x.toPoint.index = r₁
          · by_cases h2 : x.toPoint.index = r₂
            · exact h1.symm.trans h2
            · simp only [h2, ↓reduceIte, mem_empty_iff_false, S₀] at hx₂
          · simp only [h1, ↓reduceIte, mem_empty_iff_false, S₀] at hx
        | child _ b _ ht =>
          have h0 : x.toPoint.level = 0 := by
            by_cases h1 : x.toPoint.index = r₁
            · simp only [S₀, h1, ↓reduceIte] at hx
              rcases hx with ⟨q, hq, hEq⟩
              have hq' : 1 < q.toPlane.2 := hq
              have hslot := HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by linarith)
              exact (DoubleJones.Space.point.inj hEq).1.symm.trans hslot
            · simp only [h1, ↓reduceIte, mem_empty_iff_false, S₀] at hx
          cases b <;> simp only [T, HewittCondensedBernsteinNiemytzki.ordinary, djNegEnd, djPosEnd,
            mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht <;> omega
      | child x b hp ht ih =>
        intro h₂
        cases h₂ with
        | seed _ hx₂ =>
          have h0 : x.toPoint.level = 0 := by
            by_cases h2 : x.toPoint.index = r₂
            · simp only [S₀, h2, ↓reduceIte] at hx₂
              rcases hx₂ with ⟨q, hq, hEq⟩
              have hq' : 1 < q.toPlane.2 := hq
              have hslot := HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by linarith)
              exact (DoubleJones.Space.point.inj hEq).1.symm.trans hslot
            · simp only [h2, ↓reduceIte, mem_empty_iff_false, S₀] at hx₂
          cases b <;> simp only [T, HewittCondensedBernsteinNiemytzki.ordinary, djNegEnd, djPosEnd,
            mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht <;> omega
        | child _ b' hp' ht' =>
          have hbb' : b = b' := by
            cases b <;> cases b' <;> simp only [T, HewittCondensedBernsteinNiemytzki.ordinary,
              djNegEnd, djPosEnd, mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht ht' <;>
              first | rfl | omega
          subst hbb'
          exact ih hp'
    intro r₁ r₂ hne
    rw [disjoint_left]
    intro x hx₁ hx₂
    exact hne (haux hx₁ hx₂)
  have hUinj : Injective U := fun r₁ r₂ hEq ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hUne r₁
    exact disjoint_left.1 (hUdisj hne) hx (hEq ▸ hx)
  have hcnt : (range U).Countable := hccc (range U)
    (by rintro _ ⟨r, rfl⟩; exact ⟨hUo r, hUne r⟩)
    (by rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne; exact hUdisj (fun h ↦ hne (congrArg U h)))
  exact not_countable_real (countable_univ_iff.1 ((hcnt.preimage hUinj).mono
    (show (univ : Set ℝ) ⊆ U ⁻¹' range U from fun r _ ↦ mem_range_self r)))

private theorem kModCork_no_isolated (x : Space) : ¬IsOpen ({x} : Set Space) := by
  intro hxo
  have hconn := stronglyConnectedSpace.preconnectedSpace
  have hcl : IsClosed ({x} : Set Space) := t25Space.t2Space.t1Space.t1 x
  have huniv : ({x} : Set Space) = univ :=
    (isClopen_iff.1 ⟨hcl, hxo⟩).resolve_left (singleton_nonempty x).ne_empty
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.1 (huniv.symm ▸ mem_univ y))

/-- `KModifiedHewittCorkscrew.Space` has no countable dispersion set. -/
theorem kModCork_not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space := by
  have : T1Space Space := t25Space.t2Space.t1Space
  have : LocallyPathConnectedSpace Space := locallyPathConnectedSpace
  have : LocallyConnectedSpace Space := inferInstance
  exact not_hasCountableDispersionSet_of_locallyConnected_not_ccc
    kModCork_no_isolated kModCork_not_ccc

private theorem kModCork_tendsto_seq :
    Tendsto (fun n : ℕ ↦ (⟨⟨0, 0, seqPt n⟩⟩ : Base)) atTop
      (𝓝 ⟨HewittCondensedBernsteinNiemytzki.basePt⟩) := by
  have htend_plane : Tendsto (fun n : ℕ ↦ ((1 / ((n : ℝ) + 2), (2 : ℝ)) : ℝ × ℝ))
      atTop (𝓝 (0, 2)) := by
    refine Tendsto.prodMk_nhds ?_ tendsto_const_nhds
    have h1 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 2) atTop atTop :=
      tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
    simpa only [Function.comp_def, one_div] using tendsto_inv_atTop_zero.comp h1
  have h1 : Tendsto seqPt atTop (𝓝 (Niemytzki.ofPlane (0, 2))) :=
    (Niemytzki.continuousAt_ofPlane (by norm_num)).tendsto.comp htend_plane
  have h2 := ((HewittCondensedBernsteinNiemytzki.closedEmbedding_chart
    (attach := attachOffSeq) 0 0).continuous.continuousAt.tendsto).comp h1
  have hfn : (HewittCondensedBernsteinNiemytzki.copy attachOffSeq 0 ∘
      BernsteinNiemytzkiCorkscrew.gluing.chart 0) ∘ seqPt =
      fun n : ℕ ↦ (⟨⟨0, 0, seqPt n⟩⟩ : Base) := by
    funext n
    simp only [Function.comp_apply, HewittCondensedBernsteinNiemytzki.copy, DoubleJones.Data.chart]
    apply HewittCondensedBernsteinNiemytzki.Condensed.ext
    apply HewittCondensedBernsteinNiemytzki.Point.ext
    · rfl
    · change BernsteinNiemytzkiCorkscrew.gluing.slot 0 (seqPt n) = 0
      exact HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by
        rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((n : ℝ) + 2), 2)) (by norm_num)]
        norm_num)
    · rfl
  have hlim_eq : (HewittCondensedBernsteinNiemytzki.copy attachOffSeq 0 ∘
      BernsteinNiemytzkiCorkscrew.gluing.chart 0) (Niemytzki.ofPlane (0, 2)) =
      (⟨HewittCondensedBernsteinNiemytzki.basePt⟩ : Base) := by
    simp only [Function.comp_apply, HewittCondensedBernsteinNiemytzki.copy, DoubleJones.Data.chart]
    apply HewittCondensedBernsteinNiemytzki.Condensed.ext
    apply HewittCondensedBernsteinNiemytzki.Point.ext
    · rfl
    · exact HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by
        rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num)
    · rfl
  rwa [hfn, hlim_eq] at h2

private theorem kModCork_seq_isolated {y : Base} (hy : y ∈ seqSet) :
    ∃ O : Set Base, IsOpen O ∧ y ∈ O ∧ O ∩ seqSet = {y} := by
  have hne : y ≠ ⟨HewittCondensedBernsteinNiemytzki.basePt⟩ := fun h ↦ by
    have hy' : y.toPoint ∈ seqPoint := hy
    rw [h] at hy'
    exact basePt_notMem_seqPoint hy'
  obtain ⟨O₁, O₂, hO₁o, hO₂o, hyO₁, hbO₂, hdisj⟩ := t2_separation hne
  obtain ⟨N, hN⟩ := eventually_atTop.1 (kModCork_tendsto_seq (hO₂o.mem_nhds hbO₂))
  let Fbad : Set Base :=
    (fun m : ℕ ↦ (⟨⟨0, 0, seqPt m⟩⟩ : Base)) '' (Finset.range N : Set ℕ) \ {y}
  have hFbad_cl : IsClosed Fbad := (((Finset.range N).finite_toSet.image _).sdiff).isClosed
  refine ⟨O₁ \ Fbad, hO₁o.sdiff hFbad_cl, ⟨hyO₁, fun h ↦ h.2 rfl⟩, ?_⟩
  apply Subset.antisymm
  · rintro z ⟨⟨hzO₁, hzF⟩, hzseq⟩
    by_contra hne'
    rcases hzseq with ⟨hz0, hzlev, m, hm⟩
    have hzeq : z = ⟨⟨0, 0, seqPt m⟩⟩ := by
      apply HewittCondensedBernsteinNiemytzki.Condensed.ext
      apply HewittCondensedBernsteinNiemytzki.Point.ext <;> simp [hz0, hzlev, hm]
    subst hzeq
    by_cases hmN : m < N
    · exact hzF ⟨⟨m, Finset.mem_range.2 hmN, rfl⟩, hne'⟩
    · exact disjoint_left.1 hdisj hzO₁ (hN m (not_lt.1 hmN))
  · exact singleton_subset_iff.2 ⟨⟨hyO₁, fun h ↦ h.2 rfl⟩, hy⟩

private theorem kModCork_baseOpen_not_subset_seqSet {V : Set Base} (hVo : IsOpen V)
    (hVne : V.Nonempty) : (V \ seqSet).Nonempty := by
  by_contra hemp
  rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
  obtain ⟨x, hxV⟩ := hVne
  obtain ⟨hidx, hlev, k, hk⟩ := hemp hxV
  let q : Niemytzki := Niemytzki.ofPlane (1 / ((k : ℝ) + 2), 2)
  have hq_eq : x.toPoint = ⟨0, 0, q⟩ := by
    cases hpx : x.toPoint with
    | mk idx lev coord =>
      rw [hpx] at hidx hlev hk
      dsimp only at hidx hlev hk; subst hidx; subst hlev
      exact congrArg (HewittCondensedBernsteinNiemytzki.Point.mk 0 0) hk.symm
  let φ : Niemytzki → Base := HewittCondensedBernsteinNiemytzki.copy attachOffSeq 0 ∘
    BernsteinNiemytzkiCorkscrew.gluing.chart 0
  have hφq : φ q = x := by
    apply HewittCondensedBernsteinNiemytzki.Condensed.ext
    rw [hq_eq]
    change (⟨0, BernsteinNiemytzkiCorkscrew.gluing.slot 0 q, q⟩ :
      HewittCondensedBernsteinNiemytzki.Point) = ⟨0, 0, q⟩
    rw [HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by
      rw [Niemytzki.toPlane_ofPlane (q := (1 / ((k : ℝ) + 2), 2)) (by norm_num)]; norm_num)]
  have hopen : IsOpen (φ ⁻¹' V) :=
    hVo.preimage (HewittCondensedBernsteinNiemytzki.closedEmbedding_chart 0 0).continuous
  have hnhds : Niemytzki.ofPlane ⁻¹' (φ ⁻¹' V) ∈ 𝓝 ((1 / ((k : ℝ) + 2), (2 : ℝ)) : ℝ × ℝ) :=
    (Niemytzki.continuousAt_ofPlane (by norm_num)).preimage_mem_nhds
      (hopen.mem_nhds (by rwa [mem_preimage, hφq]))
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hnhds
  let q' : Niemytzki := Niemytzki.ofPlane (1 / ((k : ℝ) + 2), 2 + δ / 2)
  have hq'V : φ q' ∈ V := hball (by
    rw [Metric.mem_ball, Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq]
    have hsub : 2 + δ / 2 - 2 = δ / 2 := by ring
    rw [hsub, abs_of_pos (half_pos hδ)]; exact half_lt_self hδ)
  rcases hemp hq'V with ⟨_, _, m, hm⟩
  have h2 := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hm
  change (seqPt m).toPlane.2 = q'.toPlane.2 at h2
  rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((m : ℝ) + 2), 2)) (by norm_num),
    Niemytzki.toPlane_ofPlane (q := (1 / ((k : ℝ) + 2), 2 + δ / 2)) (by linarith)] at h2
  linarith

/-- `KModifiedHewittCorkscrew.Space` is first category (not second category). -/
theorem kModCork_not_secondCategory : ¬¬IsMeagre (univ : Set Space) := by
  rw [not_not, isMeagre_iff_countable_union_isNowhereDense]
  let B (n : ℤ) : Set Space :=
    Space.toBase ⁻¹' range (HewittCondensedBernsteinNiemytzki.bandMap attachOffSeq n)
  refine ⟨range B ∪ {Space.toBase ⁻¹' seqSet}, ?_, ?_, ?_⟩
  · rintro S (⟨n, rfl⟩ | rfl)
    · have hBcl : IsClosed (B n) :=
        (HewittCondensedBernsteinNiemytzki.closedEmbedding_bandMap
          (attach := attachOffSeq) n).isClosed_range.preimage continuous_toBase
      rw [IsNowhereDense, hBcl.closure_eq]
      apply eq_empty_of_forall_notMem
      intro x hx
      have hopen : IsOpen (interior (B n)) := isOpen_interior
      rcases hopen with ⟨V, W, hVo, hWo, hEq⟩
      have hx_in : x.toBase ∈ V ∪ (W \ seqSet) :=
        (iff_of_eq (congrArg (fun s : Set Base ↦ x.toBase ∈ s) hEq)).1 hx
      have hex_y : ∃ y : Base, y ∈ V ∪ W ∧ y ∉ seqSet := by
        rcases hx_in with hxV | ⟨hxW, hxnot⟩
        · obtain ⟨y, hyV, hynot⟩ := kModCork_baseOpen_not_subset_seqSet hVo ⟨x.toBase, hxV⟩
          exact ⟨y, Or.inl hyV, hynot⟩
        · exact ⟨x.toBase, Or.inr hxW, hxnot⟩
      obtain ⟨y, hyVW, hynot⟩ := hex_y
      let i : ℝ := pairsOffSeq.symm (⟨y.toPoint, hynot⟩, ⟨y.toPoint, hynot⟩)
      have hi : attachOffSeq i = (y.toPoint, y.toPoint) := by simp only [attachOffSeq,
          Equiv.apply_symm_apply, i]
      have hopen_i : IsOpen (HewittCondensedBernsteinNiemytzki.copy attachOffSeq i ⁻¹' (V ∪ W)) :=
        HewittCondensedBernsteinNiemytzki.isOpen_iff.1 (hVo.union hWo) i
      have hneg_mem :
          DoubleJones.Space.neg ∈
            HewittCondensedBernsteinNiemytzki.copy attachOffSeq i ⁻¹' (V ∪ W) := by
        change HewittCondensedBernsteinNiemytzki.copy attachOffSeq i .neg ∈ V ∪ W
        have hEq' : HewittCondensedBernsteinNiemytzki.copy attachOffSeq i .neg = y := by
          apply HewittCondensedBernsteinNiemytzki.Condensed.ext
          simp only [HewittCondensedBernsteinNiemytzki.copy, hi]
        rwa [hEq']
      obtain ⟨M, hM⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1 hopen_i).2.1 hneg_mem
      let m : ℤ := min M (min (2 * n - 10) (-2 * n - 10))
      let p₀ := Niemytzki.axisPt 0
      have hmemVW : HewittCondensedBernsteinNiemytzki.copy attachOffSeq i
          (BernsteinNiemytzkiCorkscrew.gluing.chart m p₀) ∈ V ∪ W :=
        hM m (min_le_left _ _) p₀
      have hnot_seq : HewittCondensedBernsteinNiemytzki.copy attachOffSeq i
          (BernsteinNiemytzkiCorkscrew.gluing.chart m p₀) ∉ seqSet := by
        rintro ⟨_, _, k, hk⟩
        have h0 : (0 : ℝ) = 2 := by
          have hc := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hk
          change (seqPt k).toPlane.2 = p₀.toPlane.2 at hc
          rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((k : ℝ) + 2), 2)) (by norm_num),
            Niemytzki.toPlane_axisPt] at hc
          exact hc.symm
        norm_num at h0
      have hmemU : (⟨HewittCondensedBernsteinNiemytzki.copy attachOffSeq i
          (BernsteinNiemytzkiCorkscrew.gluing.chart m p₀)⟩ : Space) ∈ interior (B n) := by
        have h1 : HewittCondensedBernsteinNiemytzki.copy attachOffSeq i
            (BernsteinNiemytzkiCorkscrew.gluing.chart m p₀) ∈ V ∪ (W \ seqSet) := by
          rcases hmemVW with h | h
          · exact Or.inl h
          · exact Or.inr ⟨h, hnot_seq⟩
        exact (iff_of_eq (congrArg (fun s : Set Base ↦
          HewittCondensedBernsteinNiemytzki.copy attachOffSeq i
            (BernsteinNiemytzkiCorkscrew.gluing.chart m p₀) ∈ s) hEq)).2 h1
      obtain ⟨⟨j, q⟩, hband⟩ := interior_subset hmemU
      have hslot := congrArg (fun z : Base ↦ z.toPoint.level) hband
      simp only [HewittCondensedBernsteinNiemytzki.bandMap,
        HewittCondensedBernsteinNiemytzki.copy, DoubleJones.Data.chart] at hslot
      have hm1 : m ≤ 2 * n - 10 := (min_le_right _ _).trans (min_le_left _ _)
      have hm2 : m ≤ -2 * n - 10 := (min_le_right _ _).trans (min_le_right _ _)
      have hslot_m : BernsteinNiemytzkiCorkscrew.gluing.slot m p₀ ≤ m / 2 + 1 := by
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      have hslot_n : min n (-n) - 1 ≤ BernsteinNiemytzkiCorkscrew.gluing.slot n q := by
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      omega
    · have hScl : IsClosed (Space.toBase ⁻¹' seqSet) := by
        rw [← isOpen_compl_iff]
        refine ⟨∅, univ, isOpen_empty, isOpen_univ, ?_⟩
        ext x; simp only [preimage_compl, mem_compl_iff, mem_preimage, empty_subset,
            sup_of_le_right, Set.mem_sdiff, mem_univ, true_and]
      rw [IsNowhereDense, hScl.closure_eq]
      apply eq_empty_of_forall_notMem
      intro x hx
      have hopen : IsOpen (interior (Space.toBase ⁻¹' seqSet)) := isOpen_interior
      rcases hopen with ⟨V, W, hVo, hWo, hEq⟩
      have hx_in : x.toBase ∈ V ∪ (W \ seqSet) :=
        (iff_of_eq (congrArg (fun s : Set Base ↦ x.toBase ∈ s) hEq)).1 hx
      have hx_seq : x.toBase ∈ seqSet := interior_subset (s := Space.toBase ⁻¹' seqSet) hx
      have hxV : x.toBase ∈ V := hx_in.resolve_right fun h ↦ h.2 hx_seq
      obtain ⟨y, hyV, hynot⟩ := kModCork_baseOpen_not_subset_seqSet hVo ⟨x.toBase, hxV⟩
      have hy : (⟨y⟩ : Space) ∈ interior (Space.toBase ⁻¹' seqSet) :=
        (iff_of_eq (congrArg (fun s : Set Base ↦ y ∈ s) hEq)).2 (Or.inl hyV)
      exact hynot (interior_subset (s := Space.toBase ⁻¹' seqSet) hy)
  · exact (countable_range _).union (countable_singleton _)
  · intro x _
    have hx := HewittCondensedBernsteinNiemytzki.iUnion_band (attach := attachOffSeq)
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hx.symm ▸ mem_univ x.toBase)
    exact mem_sUnion.2 ⟨B n, Or.inl ⟨n, rfl⟩, hn⟩

/-- `KModifiedHewittCorkscrew.Space` is not semiregular. -/
theorem kModCork_not_semiregularSpace : ¬SemiregularSpace Space := by
  intro hsr
  let U : Set Space := Space.toBase ⁻¹' seqSetᶜ
  have hUo : IsOpen U := ⟨∅, univ, isOpen_empty, isOpen_univ, by ext x; simp [U]⟩
  have h0U : origin ∈ U := fun h ↦ basePt_notMem_seqPoint h
  obtain ⟨O, hOreg, h0O, hOU⟩ :=
    (semiregularSpace_iff Space).1 hsr |>.isOpen_iff.1 hUo origin h0U
  have hOo : IsOpen O := hOreg ▸ isOpen_interior
  rcases hOo with ⟨V, W, hVo, hWo, hEq⟩
  have h0VW : origin.toBase ∈ V ∪ W := by
    have hmem : origin.toBase ∈ V ∪ (W \ seqSet) :=
      (iff_of_eq (congrArg (fun s : Set Base ↦ origin.toBase ∈ s) hEq)).1 h0O
    rcases hmem with h | ⟨h, _⟩
    · exact Or.inl h
    · exact Or.inr h
  have hVW_cl : Space.toBase ⁻¹' (V ∪ W) ⊆ closure O := by
    intro y hy
    by_cases hys : y.toBase ∈ seqSet
    · rw [mem_closure_iff]
      intro G hGo hyG
      rcases hGo with ⟨V', W', hV'o, hW'o, hEq'⟩
      have hyV' : y.toBase ∈ V' := by
        have hmem : y.toBase ∈ V' ∪ (W' \ seqSet) :=
          (iff_of_eq (congrArg (fun s : Set Base ↦ y.toBase ∈ s) hEq')).1 hyG
        exact hmem.resolve_right fun h ↦ h.2 hys
      obtain ⟨z, hzV, hznot⟩ :=
        kModCork_baseOpen_not_subset_seqSet ((hVo.union hWo).inter hV'o) ⟨y.toBase, hy, hyV'⟩
      refine ⟨⟨z⟩, ?_, ?_⟩
      · exact (iff_of_eq (congrArg (fun s : Set Base ↦ z ∈ s) hEq')).2 (Or.inl hzV.2)
      · have hmem : z ∈ V ∪ (W \ seqSet) := by
          rcases hzV.1 with h | h
          · exact Or.inl h
          · exact Or.inr ⟨h, hznot⟩
        exact (iff_of_eq (congrArg (fun s : Set Base ↦ z ∈ s) hEq)).2 hmem
    · apply subset_closure
      have hmem : y.toBase ∈ V ∪ (W \ seqSet) := by
        rcases hy with h | h
        · exact Or.inl h
        · exact Or.inr ⟨h, hys⟩
      exact (iff_of_eq (congrArg (fun s : Set Base ↦ y.toBase ∈ s) hEq)).2 hmem
  have hVW_O : Space.toBase ⁻¹' (V ∪ W) ⊆ O := by
    rw [← hOreg]
    exact interior_maximal hVW_cl ((hVo.union hWo).preimage continuous_toBase)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (kModCork_tendsto_seq ((hVo.union hWo).mem_nhds h0VW))
  have hseqO : (⟨⟨⟨0, 0, seqPt N⟩⟩⟩ : Space) ∈ O := hVW_O (hN N le_rfl)
  exact hOU hseqO ⟨rfl, rfl, N, rfl⟩

/-- `KModifiedHewittCorkscrew.Space` is sequential. -/
theorem kModCork_sequentialSpace : SequentialSpace Space := by
  have hseqDJ : SequentialSpace BernsteinNiemytzkiCorkscrew.Space :=
    sequentialSpace_doubleJones BernsteinNiemytzkiCorkscrew.gluing
  have hcopy_tendsto_space :
      ∀ (i : ℝ) (u : ℕ → BernsteinNiemytzkiCorkscrew.Space)
        (t : BernsteinNiemytzkiCorkscrew.Space),
        (∀ n, HewittCondensedBernsteinNiemytzki.copy attachOffSeq i (u n) ∉ seqSet) →
        Tendsto u atTop (𝓝 t) →
        Tendsto (fun n ↦ (⟨HewittCondensedBernsteinNiemytzki.copy attachOffSeq i (u n)⟩ : Space))
          atTop (𝓝 ⟨HewittCondensedBernsteinNiemytzki.copy attachOffSeq i t⟩) := by
    intro i u t hunot hlim
    rw [tendsto_nhds]
    intro U hUo htU
    rcases hUo with ⟨V, W, hVo, hWo, hEq⟩
    have htVW : HewittCondensedBernsteinNiemytzki.copy attachOffSeq i t ∈ V ∪ W := by
      have hmem : HewittCondensedBernsteinNiemytzki.copy attachOffSeq i t ∈ V ∪ (W \ seqSet) :=
        (iff_of_eq (congrArg (fun s : Set Base ↦
          HewittCondensedBernsteinNiemytzki.copy attachOffSeq i t ∈ s) hEq)).1 htU
      rcases hmem with h | ⟨h, _⟩
      · exact Or.inl h
      · exact Or.inr h
    have hlim' := (HewittCondensedBernsteinNiemytzki.continuous_copy
      (attach := attachOffSeq) i).continuousAt.tendsto.comp hlim
    filter_upwards [hlim' ((hVo.union hWo).mem_nhds htVW)] with n hn
    have hmem : HewittCondensedBernsteinNiemytzki.copy attachOffSeq i (u n) ∈ V ∪ (W \ seqSet) := by
      rcases hn with h | h
      · exact Or.inl h
      · exact Or.inr ⟨h, hunot n⟩
    exact (iff_of_eq (congrArg (fun s : Set Base ↦
      HewittCondensedBernsteinNiemytzki.copy attachOffSeq i (u n) ∈ s) hEq)).2 hmem
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff]
  let U : Set Base := Space.mk ⁻¹' Fᶜ
  let E : Set Base := {x : Base | ⟨x⟩ ∈ F ∧ x ∉ seqSet}
  let K₀ : Set BernsteinNiemytzkiCorkscrew.Space :=
    closure (HewittCondensedBernsteinNiemytzki.copy attachOffSeq 0 ⁻¹' E)
  let C : Set Base := E ∪ (seqSet ∩ HewittCondensedBernsteinNiemytzki.copy attachOffSeq 0 '' K₀)
  have hCcl : IsClosed C := by
    rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
    intro i
    by_cases hi : i = 0
    · subst hi
      have hpre : HewittCondensedBernsteinNiemytzki.copy attachOffSeq 0 ⁻¹' C = K₀ := by
        ext t
        constructor
        · rintro (htE | ⟨htseq, s, hsK₀, hsEq⟩)
          · exact subset_closure htE
          · have htord : s = t := by
              cases t with
              | neg =>
                dsimp only [seqSet, HewittCondensedBernsteinNiemytzki.copy, attachOffSeq,
                    mem_ofPred_eq] at htseq
                exact ((pairsOffSeq 0).2.property htseq).elim
              | pos =>
                dsimp only [seqSet, HewittCondensedBernsteinNiemytzki.copy, attachOffSeq,
                    mem_ofPred_eq] at htseq
                exact ((pairsOffSeq 0).1.property htseq).elim
              | point k₁ p₁ =>
                cases s with
                | neg =>
                  have htseq' : HewittCondensedBernsteinNiemytzki.copy attachOffSeq 0 .neg ∈
                      seqSet := hsEq.symm ▸ htseq
                  dsimp only [seqSet, HewittCondensedBernsteinNiemytzki.copy, attachOffSeq,
                      mem_ofPred_eq] at htseq'
                  exact ((pairsOffSeq 0).2.property htseq').elim
                | pos =>
                  have htseq' : HewittCondensedBernsteinNiemytzki.copy attachOffSeq 0 .pos ∈
                      seqSet := hsEq.symm ▸ htseq
                  dsimp only [seqSet, HewittCondensedBernsteinNiemytzki.copy, attachOffSeq,
                      mem_ofPred_eq] at htseq'
                  exact ((pairsOffSeq 0).1.property htseq').elim
                | point k₂ p₂ =>
                  have hEq := congrArg HewittCondensedBernsteinNiemytzki.Condensed.toPoint hsEq
                  have hk : k₂ = k₁ := congrArg HewittCondensedBernsteinNiemytzki.Point.level hEq
                  have hp : p₂ = p₁ := congrArg HewittCondensedBernsteinNiemytzki.Point.coord hEq
                  rw [hk, hp]
            exact htord ▸ hsK₀
        · intro htK₀
          by_cases htseq : HewittCondensedBernsteinNiemytzki.copy attachOffSeq 0 t ∈ seqSet
          · exact Or.inr ⟨htseq, t, htK₀, rfl⟩
          · have hfu : FrechetUrysohnSpace BernsteinNiemytzkiCorkscrew.Space :=
              frechetUrysohnSpace_doubleJones BernsteinNiemytzkiCorkscrew.gluing
            obtain ⟨u, huE, hulim⟩ := hfu.closure_subset_seqClosure _ htK₀
            have hlim := hcopy_tendsto_space 0 u t (fun n ↦ (huE n).2) hulim
            exact Or.inl ⟨hF (fun n ↦ (huE n).1) hlim, htseq⟩
      rw [hpre]
      exact isClosed_closure
    · have hdisj : Disjoint (range (HewittCondensedBernsteinNiemytzki.copy attachOffSeq i))
          seqSet := by
        refine disjoint_left.2 ?_
        rintro _ ⟨t, rfl⟩ htseq
        cases t with
        | neg =>
          dsimp only [seqSet, HewittCondensedBernsteinNiemytzki.copy, attachOffSeq,
              mem_ofPred_eq] at htseq
          exact (pairsOffSeq i).2.property htseq
        | pos =>
          dsimp only [seqSet, HewittCondensedBernsteinNiemytzki.copy, attachOffSeq,
              mem_ofPred_eq] at htseq
          exact (pairsOffSeq i).1.property htseq
        | point k p => exact hi htseq.1
      have hpre : HewittCondensedBernsteinNiemytzki.copy attachOffSeq i ⁻¹' C =
          HewittCondensedBernsteinNiemytzki.copy attachOffSeq i ⁻¹' E := by
        ext t
        simp only [mem_preimage, C, mem_union, mem_inter_iff]
        have hnot : HewittCondensedBernsteinNiemytzki.copy attachOffSeq i t ∉ seqSet :=
          disjoint_left.1 hdisj ⟨t, rfl⟩
        simp only [hnot, mem_image, false_and, or_false]
      rw [hpre]
      refine IsSeqClosed.isClosed fun u t hu hlim ↦ ?_
      have hlim' := hcopy_tendsto_space i u t (fun n ↦ (hu n).2) hlim
      exact ⟨hF (fun n ↦ (hu n).1) hlim', disjoint_left.1 hdisj ⟨t, rfl⟩⟩
  let W : Set Base := Cᶜ
  have hWo : IsOpen W := hCcl.isOpen_compl
  have hVex : ∀ x ∈ U ∩ seqSet, ∃ O : Set Base, IsOpen O ∧ x ∈ O ∧ O ⊆ U := by
    intro x ⟨hxU, hxseq⟩
    obtain ⟨O, hOo, hxO, hOinter⟩ := kModCork_seq_isolated hxseq
    have hxnotC : x ∉ C := by
      rintro (hxE | ⟨_, t, htK₀, htEq⟩)
      · exact hxE.2 hxseq
      · have hfu : FrechetUrysohnSpace BernsteinNiemytzkiCorkscrew.Space :=
          frechetUrysohnSpace_doubleJones BernsteinNiemytzkiCorkscrew.gluing
        obtain ⟨u, huE, hulim⟩ := hfu.closure_subset_seqClosure _ htK₀
        have hlim := hcopy_tendsto_space 0 u t (fun n ↦ (huE n).2) hulim
        rw [htEq] at hlim
        exact hxU (hF (fun n ↦ (huE n).1) hlim)
    refine ⟨W ∩ O, hWo.inter hOo, ⟨hxnotC, hxO⟩, fun y ⟨hyW, hyO⟩ ↦ ?_⟩
    by_cases hys : y ∈ seqSet
    · have hyeq : y = x := mem_singleton_iff.1 (hOinter ▸ ⟨hyO, hys⟩)
      exact hyeq ▸ hxU
    · by_contra hynotU
      exact hyW (Or.inl ⟨not_not.1 hynotU, hys⟩)
  choose O hOo hxO hOsub using fun x : ↥(U ∩ seqSet) ↦ hVex x.val x.property
  let V : Set Base := ⋃ x : ↥(U ∩ seqSet), O x
  refine ⟨V, W, isOpen_iUnion hOo, hWo, ?_⟩
  ext x
  simp only [mem_preimage, mem_union, Set.mem_sdiff, V, mem_iUnion]
  constructor
  · intro hx
    by_cases hxs : x ∈ seqSet
    · exact Or.inl ⟨⟨x, hx, hxs⟩, hxO ⟨x, hx, hxs⟩⟩
    · refine Or.inr ⟨?_, hxs⟩
      rintro (hxE | ⟨hxseq, _⟩)
      · exact hx hxE.1
      · exact hxs hxseq
  · rintro (⟨y, hxy⟩ | ⟨hxW, hxs⟩)
    · exact hOsub y hxy
    · by_contra hxnotU
      exact hxW (Or.inl ⟨not_not.1 hxnotU, hxs⟩)

/-- `KModifiedHewittCorkscrew.Space` is not Fréchet–Urysohn. -/
theorem kModCork_not_frechetUrysohnSpace : ¬FrechetUrysohnSpace Space := by
  let pPt : HewittCondensedBernsteinNiemytzki.Point := ⟨1, 0, Niemytzki.axisPt 0⟩
  have hpnot : pPt ∉ seqPoint := fun h ↦ by
    have h1 : (1 : ℝ) = 0 := h.1; norm_num at h1
  let pOff : OffSeq := ⟨pPt, hpnot⟩
  let i₀ : ℝ := pairsOffSeq.symm (pOff, pOff)
  have hi₀ : attachOffSeq i₀ = (pPt, pPt) := by simp only [attachOffSeq, Equiv.apply_symm_apply,
      i₀, pOff]
  let qPt (m : ℕ) : HewittCondensedBernsteinNiemytzki.Point :=
    ⟨i₀, BernsteinNiemytzkiCorkscrew.gluing.slot (-(2 * (m : ℤ) + 4))
      (Niemytzki.axisPt 0), Niemytzki.axisPt 0⟩
  have hqnot (m : ℕ) : qPt m ∉ seqPoint := fun ⟨_, _, k, hk⟩ ↦ by
    have h0 : (0 : ℝ) = 2 := by
      have hc := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hk
      change (seqPt k).toPlane.2 = (Niemytzki.axisPt 0).toPlane.2 at hc
      rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((k : ℝ) + 2), 2)) (by norm_num),
        Niemytzki.toPlane_axisPt] at hc
      exact hc.symm
    norm_num at h0
  let qOff (m : ℕ) : OffSeq := ⟨qPt m, hqnot m⟩
  have hqOff_inj : Injective qOff := fun a b h ↦ by
    have hlev : (qPt a).level = (qPt b).level := congrArg (fun z : OffSeq ↦ z.val.level) h
    dsimp [qPt] at hlev; unfold DoubleJones.Data.slot at hlev; split_ifs at hlev <;> omega
  let j (m : ℕ) : ℝ := pairsOffSeq.symm (qOff m, qOff m)
  have hj_inj : Injective j := fun a b h ↦
    hqOff_inj (Prod.mk.inj (pairsOffSeq.symm.injective h)).1
  have hj (m : ℕ) : attachOffSeq (j m) = (qPt m, qPt m) := by simp only [attachOffSeq,
      Equiv.apply_symm_apply, j, qOff]
  let rPt (m n : ℕ) : HewittCondensedBernsteinNiemytzki.Point :=
    ⟨j m, BernsteinNiemytzkiCorkscrew.gluing.slot (-(2 * (n : ℤ) + 4))
      (Niemytzki.axisPt 0), Niemytzki.axisPt 0⟩
  refine not_frechetUrysohnSpace_hewittCork_core Space.toBase continuous_toBase
    ⟨⟨pPt⟩⟩ pPt rfl rfl i₀ j hj_inj (fun m n ↦ ⟨⟨rPt m n⟩⟩) hj (fun _ _ ↦ rfl) ?_
  rw [mem_closure_iff]
  intro U hUo hpU
  rcases hUo with ⟨V, W, hVo, hWo, hEq⟩
  have hpVW : (⟨pPt⟩ : Base) ∈ V ∪ W := by
    have hmem : (⟨pPt⟩ : Base) ∈ V ∪ (W \ seqSet) :=
      (iff_of_eq (congrArg (fun s : Set Base ↦ (⟨pPt⟩ : Base) ∈ s) hEq)).1 hpU
    rcases hmem with h | ⟨h, _⟩
    · exact Or.inl h
    · exact Or.inr h
  have hneg_i₀ :
      DoubleJones.Space.neg ∈ HewittCondensedBernsteinNiemytzki.copy attachOffSeq i₀ ⁻¹' (V ∪ W) :=
    by
      change HewittCondensedBernsteinNiemytzki.copy attachOffSeq i₀ .neg ∈ V ∪ W
      have hEq' : HewittCondensedBernsteinNiemytzki.copy attachOffSeq i₀ .neg = ⟨pPt⟩ := by
        apply HewittCondensedBernsteinNiemytzki.Condensed.ext
        simp only [HewittCondensedBernsteinNiemytzki.copy, hi₀]
      rwa [hEq']
  obtain ⟨M, hM⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
    (HewittCondensedBernsteinNiemytzki.isOpen_iff.1 (hVo.union hWo) i₀)).2.1 hneg_i₀
  let m : ℕ := Int.toNat (-M)
  have hqVW : (⟨qPt m⟩ : Base) ∈ V ∪ W :=
    hM (-(2 * (m : ℤ) + 4)) (by omega) (Niemytzki.axisPt 0)
  have hneg_jm :
      DoubleJones.Space.neg ∈
        HewittCondensedBernsteinNiemytzki.copy attachOffSeq (j m) ⁻¹' (V ∪ W) := by
    change HewittCondensedBernsteinNiemytzki.copy attachOffSeq (j m) .neg ∈ V ∪ W
    have hEq' : HewittCondensedBernsteinNiemytzki.copy attachOffSeq (j m) .neg = ⟨qPt m⟩ := by
      apply HewittCondensedBernsteinNiemytzki.Condensed.ext
      simp only [HewittCondensedBernsteinNiemytzki.copy, hj m]
    rwa [hEq']
  obtain ⟨N, hN⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
    (HewittCondensedBernsteinNiemytzki.isOpen_iff.1 (hVo.union hWo) (j m))).2.1 hneg_jm
  let n : ℕ := Int.toNat (-N)
  have hrVW : (⟨rPt m n⟩ : Base) ∈ V ∪ W :=
    hN (-(2 * (n : ℤ) + 4)) (by omega) (Niemytzki.axisPt 0)
  have hrnot : (⟨rPt m n⟩ : Base) ∉ seqSet := fun ⟨_, _, k, hk⟩ ↦ by
    have h0 : (0 : ℝ) = 2 := by
      have hc := congrArg (fun p : Niemytzki ↦ p.toPlane.2) hk
      change (seqPt k).toPlane.2 = (Niemytzki.axisPt 0).toPlane.2 at hc
      rw [seqPt, Niemytzki.toPlane_ofPlane (q := (1 / ((k : ℝ) + 2), 2)) (by norm_num),
        Niemytzki.toPlane_axisPt] at hc
      exact hc.symm
    norm_num at h0
  refine ⟨⟨⟨rPt m n⟩⟩, ?_, m, n, rfl⟩
  have hmem' : (⟨rPt m n⟩ : Base) ∈ V ∪ (W \ seqSet) := by
    rcases hrVW with h | h
    · exact Or.inl h
    · exact Or.inr ⟨h, hrnot⟩
  exact (iff_of_eq (congrArg (fun s : Set Base ↦ (⟨rPt m n⟩ : Base) ∈ s) hEq)).2 hmem'

end KModifiedHewittCorkscrewClosures

/-! ## 9. `SplitOriginHewittBernsteinTPD` -/

section SplitOriginHewittBernsteinTPDClosures

open SplitOriginHewittBernsteinTPD

private theorem splitTPD_chart1_ne_basePt (p : BernsteinTPDCorkscrew.Level) :
    HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 1
      (BernsteinTPDCorkscrew.gluing.chart 0 p) ≠ ⟨HewittBernsteinTPD.basePt⟩ := by
  intro h
  have h1 : (1 : ℝ) = 0 := congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.index) h
  norm_num at h1

private def splitTPDChart1 : BernsteinTPDCorkscrew.Level → SplitOriginHewittBernsteinTPD.Space :=
  fun p ↦ Space.old ⟨HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 1
    (BernsteinTPDCorkscrew.gluing.chart 0 p), splitTPD_chart1_ne_basePt p⟩

private theorem isClosedEmbedding_splitTPDChart1 : IsClosedEmbedding splitTPDChart1 := by
  have hbase : IsClosedEmbedding (HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 1 ∘
      BernsteinTPDCorkscrew.gluing.chart 0) :=
    HewittBernsteinTPD.closedEmbedding_chart (attach := HewittBernsteinTPD.pairs) 1 0
  let f : BernsteinTPDCorkscrew.Level → Punctured :=
    fun p ↦ ⟨HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 1
      (BernsteinTPDCorkscrew.gluing.chart 0 p), splitTPD_chart1_ne_basePt p⟩
  have hf_emb : Topology.IsEmbedding f := by
    refine ⟨⟨?_⟩, fun _ _ h ↦ hbase.injective (congrArg Subtype.val h)⟩
    change _ = induced f (induced Subtype.val _)
    rw [induced_compose]
    exact hbase.isEmbedding.isInducing.eq_induced
  have hf_cl : IsClosed (range f) := by
    have hpre : range f = Subtype.val ⁻¹'
        range (HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 1 ∘
          BernsteinTPDCorkscrew.gluing.chart 0) := by
      ext ⟨z, hz⟩; simp only [ne_eq, mem_range, Subtype.mk.injEq, Subtype.exists, mem_preimage,
          comp_apply, f]
    rw [hpre]
    exact hbase.isClosed_range.preimage continuous_subtypeVal
  have hemb : Topology.IsEmbedding splitTPDChart1 := isOpenEmbedding_old.isEmbedding.comp hf_emb
  refine ⟨hemb, ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, ?_, ?_⟩
  · have hpre : Space.old ⁻¹' (range splitTPDChart1)ᶜ = (range f)ᶜ := by
      ext x; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_range, splitTPDChart1,
          ne_eq, Space.old.injEq, Subtype.exists, not_exists, f]
    rw [hpre]; exact hf_cl.isOpen_compl
  · intro _
    refine ⟨1 / 2, by norm_num, le_rfl, ?_⟩
    rintro x ⟨p, _, hpx⟩ ⟨q, hq⟩
    have hEq : x.val = HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 1
        (BernsteinTPDCorkscrew.gluing.chart 0 q) := by
      have := congrArg (fun z : Space ↦ z) hq
      cases this; rfl
    have h0 : (0 : ℝ) = 1 :=
      congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.index) (hpx.trans hEq)
    norm_num at h0
  · intro _
    refine ⟨1 / 2, by norm_num, le_rfl, ?_⟩
    rintro x ⟨p, _, hpx⟩ ⟨q, hq⟩
    have hEq : x.val = HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 1
        (BernsteinTPDCorkscrew.gluing.chart 0 q) := by
      have := congrArg (fun z : Space ↦ z) hq
      cases this; rfl
    have h0 : (0 : ℝ) = 1 :=
      congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.index) (hpx.trans hEq)
    norm_num at h0

/-- `SplitOriginHewittBernsteinTPD.Space` is not metacompact. -/
theorem splitTPD_not_metacompactSpace : ¬MetacompactSpace Space := fun _ ↦
  level_not_metacompactSpace isClosedEmbedding_splitTPDChart1.metacompactSpace

/-- `SplitOriginHewittBernsteinTPD.Space` is not countably paracompact. -/
theorem splitTPD_not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := fun _ ↦
  level_not_countablyParacompactSpace isClosedEmbedding_splitTPDChart1.countablyParacompactSpace

/-- `SplitOriginHewittBernsteinTPD.Space` is not Lindelöf. -/
theorem splitTPD_not_lindelofSpace : ¬LindelofSpace Space :=
  isClosedEmbedding_not_lindelof isClosedEmbedding_splitTPDChart1 level_not_lindelofSpace

/-- `SplitOriginHewittBernsteinTPD.Space` is not limit point compact. -/
theorem splitTPD_not_limitPointCompactSpace :
    ¬∀ s : Set Space, s.Infinite → ∃ x : Space, AccPt x (𝓟 s) :=
  isClosedEmbedding_not_limitPointCompact isClosedEmbedding_splitTPDChart1
    level_not_limitPointCompactSpace

/-- `SplitOriginHewittBernsteinTPD.Space` is not sequentially discrete. -/
theorem splitTPD_not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Space := by
  intro hsd
  have h1 := BernsteinTPDCorkscrew.isEmbedding_toPlane_upper
  have hopen : IsOpen ({q : ℝ × ℝ | 0 < q.2}) := isOpen_lt continuous_const continuous_snd
  obtain ⟨q₀, hq₀pos, hq₀car⟩ :=
    BernsteinPlane.dense_carrier.inter_open_nonempty _ hopen ⟨(0, 2), by norm_num⟩
  have hseq : ∀ n : ℕ, ∃ q : ℝ × ℝ, q ∈ Metric.ball q₀ (1 / ((n : ℝ) + 1)) ∧
      0 < q.2 ∧ q ≠ q₀ ∧ q ∈ BernsteinPlane.carrier := fun n ↦ by
    let U := (Metric.ball q₀ (1 / ((n : ℝ) + 1)) ∩ {q : ℝ × ℝ | 0 < q.2}) \ {q₀}
    have hUo : IsOpen U := (Metric.isOpen_ball.inter hopen).sdiff isClosed_singleton
    let δ : ℝ := min (1 / (2 * ((n : ℝ) + 1))) (q₀.2 / 2)
    have hδ : 0 < δ := lt_min (by positivity) (half_pos hq₀pos)
    have hUne : U.Nonempty := by
      refine ⟨(q₀.1 + δ, q₀.2), ⟨⟨?_, hq₀pos⟩, fun h ↦ ?_⟩⟩
      · rw [Metric.mem_ball, Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
        have hsub : q₀.1 + δ - q₀.1 = δ := by ring
        rw [hsub, abs_of_pos hδ]
        exact (min_le_left _ _).trans_lt (by
          rw [div_lt_div_iff₀ (by positivity) (by positivity)]; nlinarith)
      · have := congrArg Prod.fst h; linarith
    obtain ⟨q, ⟨⟨h1, h2⟩, h3⟩, h4⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty U hUo hUne
    exact ⟨q, h1, h2, h3, h4⟩
  choose q hqball hqpos hqne hqcar using hseq
  let u : ℕ → BernsteinTPDCorkscrew.Level := fun n ↦
    BernsteinTPDCorkscrew.ofCarrier (hqpos n).le (hqcar n)
  let x₀ : BernsteinTPDCorkscrew.Level := BernsteinTPDCorkscrew.ofCarrier hq₀pos.le hq₀car
  have htend : Tendsto u atTop (𝓝 x₀) := by
    have hsub : Tendsto (fun n ↦ (⟨u n, by
        simpa only [BernsteinTPDCorkscrew.toPlane_ofCarrier, u] using hqpos n⟩ :
        {p : BernsteinTPDCorkscrew.Level // 0 < (BernsteinTPDCorkscrew.toPlane p).2})) atTop
        (𝓝 ⟨x₀, by simpa [x₀, BernsteinTPDCorkscrew.toPlane_ofCarrier] using hq₀pos⟩) := by
      rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.tendsto_nhds_iff]
      have hcomp : ((fun p : {p : BernsteinTPDCorkscrew.Level //
          0 < (BernsteinTPDCorkscrew.toPlane p).2} ↦ BernsteinTPDCorkscrew.toPlane p.val) ∘
          fun n ↦ ⟨u n, by simpa only [BernsteinTPDCorkscrew.toPlane_ofCarrier, u] using hqpos n⟩) =
          q := funext fun n ↦ BernsteinTPDCorkscrew.toPlane_ofCarrier (hqpos n).le (hqcar n)
      rw [hcomp, BernsteinTPDCorkscrew.toPlane_ofCarrier, Metric.tendsto_atTop]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N, fun n hn ↦ (Metric.mem_ball.1 (hqball n)).trans_le ?_⟩
      exact (one_div_le_one_div_of_le (by positivity) (by
        have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn; linarith)).trans hN.le
    exact continuous_subtypeVal.continuousAt.tendsto.comp hsub
  have hlim : Tendsto (splitTPDChart1 ∘ u) atTop (𝓝 (splitTPDChart1 x₀)) :=
    isClosedEmbedding_splitTPDChart1.continuous.continuousAt.tendsto.comp htend
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (hsd.eventually_eq_of_tendsto (splitTPDChart1 ∘ u) (splitTPDChart1 x₀) hlim)
  have heq : u N = x₀ := isClosedEmbedding_splitTPDChart1.injective (hN N le_rfl)
  have hqeq : q N = q₀ := by
    have h := congrArg BernsteinTPDCorkscrew.toPlane heq
    simpa [u, x₀, BernsteinTPDCorkscrew.toPlane_ofCarrier] using h
  exact hqne N hqeq

/-- `SplitOriginHewittBernsteinTPD.Space` is not anticompact. -/
theorem splitTPD_not_anticompactSpace : ¬AnticompactSpace Space := by
  intro hac
  apply splitTPD_not_sequentiallyDiscreteSpace
  refine ⟨fun u x hux ↦ ?_⟩
  have hfin : (insert x (range u)).Finite :=
    hac.finite_of_isCompact _ hux.isCompact_insert_range
  have : T1Space Space := t2Space.t1Space
  have hcl : IsClosed (range u \ {x}) :=
    (hfin.subset (sdiff_subset.trans (subset_insert _ _))).isClosed
  have hopen : IsOpen ((range u \ {x})ᶜ) := hcl.isOpen_compl
  have hxmem : x ∈ (range u \ {x})ᶜ := fun h ↦ h.2 rfl
  filter_upwards [hux (hopen.mem_nhds hxmem)] with n hn
  by_contra hne
  exact hn ⟨⟨n, rfl⟩, hne⟩

/-- `SplitOriginHewittBernsteinTPD.Space` fails the countable chain condition. -/
theorem splitTPD_not_ccc :
    ¬∀ S : Set (Set Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro hccc
  let B₀ : Set BernsteinTPDCorkscrew.Level :=
    {p | 1 < (BernsteinTPDCorkscrew.toPlane p).2}
  have hB₀o : IsOpen B₀ := isOpen_lt continuous_const
    (continuous_snd.comp BernsteinTPDCorkscrew.continuous_toPlane)
  let S₀ (r i : ℝ) : Set BernsteinTPDCorkscrew.Space :=
    if i = r then BernsteinTPDCorkscrew.gluing.chart 0 '' B₀ else ∅
  let T (_ : ℝ) (b : Bool) : Set BernsteinTPDCorkscrew.Space :=
    if b then djPosEnd BernsteinTPDCorkscrew.gluing else djNegEnd BernsteinTPDCorkscrew.gluing
  have hSo (r i : ℝ) : IsOpen (S₀ r i) := by
    by_cases hi : i = r
    · subst hi; simp only [S₀, ↓reduceIte]
      rw [BernsteinTPDCorkscrew.gluing.isOpen_iff]
      refine ⟨fun j ↦ ?_, fun h ↦ by (rcases h with ⟨_, _, hEq⟩; cases hEq),
        fun h ↦ by (rcases h with ⟨_, _, hEq⟩; cases hEq)⟩
      by_cases hj : j = 0
      · subst hj
        rwa [preimage_image_eq B₀
          (BernsteinTPDCorkscrew.gluing.closedEmbedding_chart 0).injective]
      · have hpre : BernsteinTPDCorkscrew.gluing.chart j ⁻¹'
            (BernsteinTPDCorkscrew.gluing.chart 0 '' B₀) = ∅ := by
          ext p
          simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro q hq hEq
          have h1 := DoubleJones.Space.point.inj hEq
          have hq' : 1 < (BernsteinTPDCorkscrew.toPlane q).2 := hq
          have hslot_q : BernsteinTPDCorkscrew.gluing.slot 0 q = 0 :=
            BernsteinTPDCorkscrew.slot_of_pos_snd 0 (by linarith)
          have hslot_p : BernsteinTPDCorkscrew.gluing.slot j p = j :=
            BernsteinTPDCorkscrew.slot_of_pos_snd j (by rw [← h1.2]; linarith)
          exact hj (hslot_p.symm.trans (h1.1.symm.trans hslot_q))
        rw [hpre]; exact isOpen_empty
    · simp only [hi, ↓reduceIte, isOpen_empty, S₀]
  have hSnot (r i : ℝ) (b : Bool) : HewittBernsteinTPD.tip b ∉ S₀ r i := by
    by_cases hi : i = r
    · subst hi; simp only [S₀, ↓reduceIte]; rintro ⟨_, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S₀]
  have hTo (i : ℝ) (b : Bool) : IsOpen (T i b) := by
    cases b <;> simp [T, isOpen_djNegEnd, isOpen_djPosEnd]
  have hTtip (i : ℝ) (b c : Bool) : HewittBernsteinTPD.tip c ∈ T i b ↔ c = b := by
    cases b <;> cases c <;> simp [T, HewittBernsteinTPD.tip, djNegEnd, djPosEnd]
  let U (r : {r : ℝ // r ≠ 0}) : Set Space :=
    Space.old '' (Subtype.val ⁻¹' HewittBernsteinTPD.grow HewittBernsteinTPD.pairs (S₀ r.val) T)
  have hUo (r : {r : ℝ // r ≠ 0}) : IsOpen (U r) :=
    isOpenEmbedding_old.isOpenMap _
      ((HewittBernsteinTPD.isOpen_grow (hSnot r.val) hTtip (hSo r.val) hTo).preimage
        continuous_subtypeVal)
  let baseL : BernsteinTPDCorkscrew.Level :=
    BernsteinTPDCorkscrew.ofCarrier (by linarith [HewittBernsteinTPD.one_lt_basePlane_snd])
      HewittBernsteinTPD.basePlane_mem_carrier
  have hUne (r : {r : ℝ // r ≠ 0}) : (U r).Nonempty := by
    have hne : (⟨⟨r.val, 0, baseL⟩⟩ : HewittBernsteinTPD.Space) ≠ ⟨HewittBernsteinTPD.basePt⟩ :=
      fun h ↦ r.property (congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.index) h)
    refine ⟨Space.old ⟨⟨⟨r.val, 0, baseL⟩⟩, hne⟩, ⟨⟨⟨r.val, 0, baseL⟩⟩, hne⟩,
      HewittBernsteinTPD.Reached.seed _ ?_, rfl⟩
    simp only [S₀, ↓reduceIte, HewittBernsteinTPD.ordinary]
    refine ⟨baseL, by simpa [B₀, baseL, BernsteinTPDCorkscrew.toPlane_ofCarrier] using
      HewittBernsteinTPD.one_lt_basePlane_snd, ?_⟩
    change DoubleJones.Space.point (BernsteinTPDCorkscrew.gluing.slot 0 baseL) baseL =
      DoubleJones.Space.point 0 baseL
    rw [BernsteinTPDCorkscrew.slot_of_pos_snd 0
      (by simpa [baseL, BernsteinTPDCorkscrew.toPlane_ofCarrier] using
        (by linarith [HewittBernsteinTPD.one_lt_basePlane_snd] :
          (0 : ℝ) < HewittBernsteinTPD.basePlane.2))]
  have hUdisj : Pairwise fun r₁ r₂ ↦ Disjoint (U r₁) (U r₂) := by
    have haux : ∀ {r₁ r₂ : ℝ} {x : HewittBernsteinTPD.Space},
        HewittBernsteinTPD.Reached HewittBernsteinTPD.pairs (S₀ r₁) T x →
        HewittBernsteinTPD.Reached HewittBernsteinTPD.pairs (S₀ r₂) T x → r₁ = r₂ := by
      intro r₁ r₂ x h₁
      induction h₁ with
      | seed x hx =>
        intro h₂
        cases h₂ with
        | seed _ hx₂ =>
          by_cases h1 : x.toPoint.index = r₁
          · by_cases h2 : x.toPoint.index = r₂
            · exact h1.symm.trans h2
            · simp only [h2, ↓reduceIte, mem_empty_iff_false, S₀] at hx₂
          · simp only [h1, ↓reduceIte, mem_empty_iff_false, S₀] at hx
        | child _ b _ ht =>
          have h0 : x.toPoint.level = 0 := by
            by_cases h1 : x.toPoint.index = r₁
            · simp only [S₀, h1, ↓reduceIte] at hx
              rcases hx with ⟨q, hq, hEq⟩
              have hq' : 1 < (BernsteinTPDCorkscrew.toPlane q).2 := hq
              have hslot := BernsteinTPDCorkscrew.slot_of_pos_snd 0 (by linarith)
              exact (DoubleJones.Space.point.inj hEq).1.symm.trans hslot
            · simp only [h1, ↓reduceIte, mem_empty_iff_false, S₀] at hx
          cases b <;> simp only [T, HewittBernsteinTPD.ordinary, djNegEnd, djPosEnd,
            mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht <;> omega
      | child x b hp ht ih =>
        intro h₂
        cases h₂ with
        | seed _ hx₂ =>
          have h0 : x.toPoint.level = 0 := by
            by_cases h2 : x.toPoint.index = r₂
            · simp only [S₀, h2, ↓reduceIte] at hx₂
              rcases hx₂ with ⟨q, hq, hEq⟩
              have hq' : 1 < (BernsteinTPDCorkscrew.toPlane q).2 := hq
              have hslot := BernsteinTPDCorkscrew.slot_of_pos_snd 0 (by linarith)
              exact (DoubleJones.Space.point.inj hEq).1.symm.trans hslot
            · simp only [h2, ↓reduceIte, mem_empty_iff_false, S₀] at hx₂
          cases b <;> simp only [T, HewittBernsteinTPD.ordinary, djNegEnd, djPosEnd,
            mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht <;> omega
        | child _ b' hp' ht' =>
          have hbb' : b = b' := by
            cases b <;> cases b' <;> simp only [T, HewittBernsteinTPD.ordinary,
              djNegEnd, djPosEnd, mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht ht' <;>
              first | rfl | omega
          subst hbb'
          exact ih hp'
    intro r₁ r₂ hne
    rw [disjoint_left]
    rintro _ ⟨x, hx₁, rfl⟩ ⟨y, hy₂, hxy⟩
    cases hxy
    exact hne (Subtype.ext (haux hx₁ hy₂))
  have hUinj : Injective U := fun r₁ r₂ hEq ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hUne r₁
    exact disjoint_left.1 (hUdisj hne) hx (hEq ▸ hx)
  have hcnt : (range U).Countable := hccc (range U)
    (by rintro _ ⟨r, rfl⟩; exact ⟨hUo r, hUne r⟩)
    (by rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne; exact hUdisj fun h ↦ hne (congrArg U h))
  have hsubcnt : ({r : ℝ | r ≠ 0}).Countable := by
    have h1 : Countable {r : ℝ // r ≠ 0} :=
      countable_univ_iff.1 ((hcnt.preimage hUinj).mono
        (show (univ : Set {r : ℝ // r ≠ 0}) ⊆ U ⁻¹' range U from fun r _ ↦ mem_range_self r))
    exact countable_coe_iff.1 h1
  exact not_countable_real (countable_univ_iff.1 ((hsubcnt.union (countable_singleton (0 : ℝ))).mono
    fun r _ ↦ by
      by_cases h : r = 0
      · exact Or.inr h
      · exact Or.inl h))

private theorem splitTPD_no_isolated (x : Space) : ¬IsOpen ({x} : Set Space) := by
  intro hxo
  have hconn := stronglyConnectedSpace.preconnectedSpace
  have hcl : IsClosed ({x} : Set Space) := t2Space.t1Space.t1 x
  have huniv : ({x} : Set Space) = univ :=
    (isClopen_iff.1 ⟨hcl, hxo⟩).resolve_left (singleton_nonempty x).ne_empty
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.1 (huniv.symm ▸ mem_univ y))

/-- `SplitOriginHewittBernsteinTPD.Space` has no countable dispersion set. -/
theorem splitTPD_not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space := by
  have : T1Space Space := t2Space.t1Space
  have : LocallyConnectedSpace Space := locallyConnectedSpace
  exact not_hasCountableDispersionSet_of_locallyConnected_not_ccc
    splitTPD_no_isolated splitTPD_not_ccc

/-- `SplitOriginHewittBernsteinTPD.Space` is first category (not second category). -/
theorem splitTPD_not_secondCategory : ¬¬IsMeagre (univ : Set Space) := by
  rw [not_not, isMeagre_iff_countable_union_isNowhereDense]
  let B (n : ℤ) : Set Space :=
    {Space.posOrigin, Space.negOrigin} ∪
      Space.old '' (Subtype.val ⁻¹' range (HewittBernsteinTPD.bandMap HewittBernsteinTPD.pairs n))
  refine ⟨range B, ?_, countable_range _, ?_⟩
  · rintro _ ⟨n, rfl⟩
    have hBcl : IsClosed (B n) := by
      rw [← isOpen_compl_iff]
      have hEq : (B n)ᶜ = Space.old ''
          (Subtype.val ⁻¹' (range (HewittBernsteinTPD.bandMap HewittBernsteinTPD.pairs n))ᶜ) := by
        ext z
        cases z with
        | old x => simp only [ne_eq, compl_sup, mem_inter_iff, mem_compl_iff, mem_insert_iff,
            reduceCtorEq, mem_singleton_iff, or_self, not_false_eq_true, mem_image, mem_preimage,
            mem_range, Sigma.exists, Subtype.exists, Space.old.injEq, exists_eq_right, not_exists,
            true_and, preimage_compl, B]
        | posOrigin => simp only [ne_eq, compl_sup, mem_inter_iff, mem_compl_iff, mem_insert_iff,
            mem_singleton_iff, reduceCtorEq, or_false, not_true_eq_false, mem_image, mem_preimage,
            mem_range, Sigma.exists, Subtype.exists, and_false, exists_false, not_false_eq_true,
            and_true, preimage_compl, not_exists, B]
        | negOrigin => simp only [ne_eq, compl_sup, mem_inter_iff, mem_compl_iff, mem_insert_iff,
            reduceCtorEq, mem_singleton_iff, or_true, not_true_eq_false, mem_image, mem_preimage,
            mem_range, Sigma.exists, Subtype.exists, and_false, exists_false, not_false_eq_true,
            and_true, preimage_compl, not_exists, B]
      rw [hEq]
      exact isOpenEmbedding_old.isOpenMap _
        ((HewittBernsteinTPD.closedEmbedding_bandMap
          (attach := HewittBernsteinTPD.pairs) n).isClosed_range.isOpen_compl.preimage
          continuous_subtypeVal)
    rw [IsNowhereDense, hBcl.closure_eq]
    apply eq_empty_of_forall_notMem
    intro z hz
    have hne_old : (Space.old ⁻¹' interior (B n)).Nonempty := by
      cases z with
      | old x => exact ⟨x, hz⟩
      | posOrigin =>
        obtain ⟨ε, hε, _, hsub⟩ := (isOpen_iff.1 isOpen_interior).2.1 hz
        have hne : (quadPosPlane ε).Nonempty :=
          ⟨(HewittBernsteinTPD.basePlane.1 + ε / 2, HewittBernsteinTPD.basePlane.2 + ε / 2),
            ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
        obtain ⟨q, hq, hqcar⟩ :=
          BernsteinPlane.dense_carrier.inter_open_nonempty _ (isOpen_Ioo.prod isOpen_Ioo) hne
        have hqpos : 0 < q.2 := by linarith [HewittBernsteinTPD.one_lt_basePlane_snd, hq.2.1]
        let p : BernsteinTPDCorkscrew.Level := BernsteinTPDCorkscrew.ofCarrier hqpos.le hqcar
        have hpne : chartBase p ≠ ⟨HewittBernsteinTPD.basePt⟩ := fun h ↦ by
          have hc := congrArg (fun w : HewittBernsteinTPD.Space ↦
            (BernsteinTPDCorkscrew.toPlane w.toPoint.coord).1) h
          dsimp [chartBase, HewittBernsteinTPD.copy, DoubleJones.Data.chart,
            HewittBernsteinTPD.basePt, p] at hc
          rw [BernsteinTPDCorkscrew.toPlane_ofCarrier,
            HewittBernsteinTPD.toPlane_baseLevel] at hc
          linarith [hq.1.1]
        exact ⟨⟨chartBase p, hpne⟩, hsub ⟨p, by
          change BernsteinTPDCorkscrew.toPlane p ∈ quadPosPlane ε
          rwa [BernsteinTPDCorkscrew.toPlane_ofCarrier], rfl⟩⟩
      | negOrigin =>
        obtain ⟨ε, hε, hle, hsub⟩ := (isOpen_iff.1 isOpen_interior).2.2 hz
        have hne : (quadNegPlane ε).Nonempty :=
          ⟨(HewittBernsteinTPD.basePlane.1 + ε / 2, HewittBernsteinTPD.basePlane.2 - ε / 2),
            ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
        obtain ⟨q, hq, hqcar⟩ :=
          BernsteinPlane.dense_carrier.inter_open_nonempty _ (isOpen_Ioo.prod isOpen_Ioo) hne
        have hqpos : 0 < q.2 := by linarith [HewittBernsteinTPD.one_lt_basePlane_snd, hq.2.1]
        let p : BernsteinTPDCorkscrew.Level := BernsteinTPDCorkscrew.ofCarrier hqpos.le hqcar
        have hpne : chartBase p ≠ ⟨HewittBernsteinTPD.basePt⟩ := fun h ↦ by
          have hc := congrArg (fun w : HewittBernsteinTPD.Space ↦
            (BernsteinTPDCorkscrew.toPlane w.toPoint.coord).1) h
          dsimp [chartBase, HewittBernsteinTPD.copy, DoubleJones.Data.chart,
            HewittBernsteinTPD.basePt, p] at hc
          rw [BernsteinTPDCorkscrew.toPlane_ofCarrier,
            HewittBernsteinTPD.toPlane_baseLevel] at hc
          linarith [hq.1.1]
        exact ⟨⟨chartBase p, hpne⟩, hsub ⟨p, by
          change BernsteinTPDCorkscrew.toPlane p ∈ quadNegPlane ε
          rwa [BernsteinTPDCorkscrew.toPlane_ofCarrier], rfl⟩⟩
    obtain ⟨y, hyV⟩ := hne_old
    let V : Set HewittBernsteinTPD.Space := Subtype.val '' (Space.old ⁻¹' interior (B n))
    have hVo : IsOpen V :=
      (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).isOpenMap _
        (isOpen_iff.1 isOpen_interior).1
    have hyV' : y.val ∈ V := ⟨y, hyV, rfl⟩
    let i : ℝ := HewittBernsteinTPD.pairs.symm (y.val.toPoint, y.val.toPoint)
    have hi : HewittBernsteinTPD.pairs i = (y.val.toPoint, y.val.toPoint) := by
      simp only [ne_eq, Equiv.apply_symm_apply, i]
    have hnegV : DoubleJones.Space.neg ∈
        HewittBernsteinTPD.copy HewittBernsteinTPD.pairs i ⁻¹' V := by
      change HewittBernsteinTPD.copy HewittBernsteinTPD.pairs i .neg ∈ V
      have hEq' : HewittBernsteinTPD.copy HewittBernsteinTPD.pairs i .neg = y.val := by
        apply HewittBernsteinTPD.Condensed.ext; simp only [HewittBernsteinTPD.copy, hi, ne_eq]
      rwa [hEq']
    obtain ⟨M, hM⟩ := (BernsteinTPDCorkscrew.gluing.isOpen_iff.1
      (HewittBernsteinTPD.isOpen_iff.1 hVo i)).2.1 hnegV
    let m : ℤ := min M (min (2 * n - 10) (-2 * n - 10))
    let p₀ := BernsteinTPDCorkscrew.axis 0
    obtain ⟨w, hwB, hwEq⟩ := hM m (min_le_left _ _) p₀
    have hw_in : Space.old w ∈ B n := interior_subset hwB
    rcases hw_in with (h | h) | ⟨w', ⟨⟨j, q⟩, hband⟩, hww'⟩
    · cases h
    · cases h
    · cases hww'
      have hslot := congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.level)
        (hband.trans hwEq)
      simp only [HewittBernsteinTPD.bandMap, HewittBernsteinTPD.copy,
        DoubleJones.Data.chart] at hslot
      have hm1 : m ≤ 2 * n - 10 := (min_le_right _ _).trans (min_le_left _ _)
      have hm2 : m ≤ -2 * n - 10 := (min_le_right _ _).trans (min_le_right _ _)
      have hslot_m : BernsteinTPDCorkscrew.gluing.slot m p₀ ≤ m / 2 + 1 := by
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      have hslot_n : min n (-n) - 1 ≤ BernsteinTPDCorkscrew.gluing.slot n q := by
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      omega
  · intro z _
    cases z with
    | posOrigin => exact mem_sUnion.2 ⟨B 0, ⟨0, rfl⟩, Or.inl (Or.inl rfl)⟩
    | negOrigin => exact mem_sUnion.2 ⟨B 0, ⟨0, rfl⟩, Or.inl (Or.inr rfl)⟩
    | old x =>
      have hx := HewittBernsteinTPD.iUnion_band (attach := HewittBernsteinTPD.pairs)
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hx.symm ▸ mem_univ x.val)
      exact mem_sUnion.2 ⟨B n, ⟨n, rfl⟩, Or.inr ⟨x, hn, rfl⟩⟩

/-- `SplitOriginHewittBernsteinTPD.Space` is sequential. -/
theorem splitTPD_sequentialSpace : SequentialSpace Space := by
  have hseqBase : SequentialSpace HewittBernsteinTPD.Space := sequentialSpace_hewittTPD
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, ?_, ?_⟩
  · -- `Space.old ⁻¹' F` is sequentially closed in `Punctured` (open subspace of sequential `Base`).
    rw [preimage_compl, isOpen_compl_iff]
    let G : Set HewittBernsteinTPD.Space :=
      insert ⟨HewittBernsteinTPD.basePt⟩ (Subtype.val '' (Space.old ⁻¹' F))
    have hGcl : IsClosed G := by
      refine IsSeqClosed.isClosed fun u x hu hlim ↦ ?_
      by_cases hx : x = ⟨HewittBernsteinTPD.basePt⟩
      · exact Or.inl hx
      · have hopen : IsOpen ({y : HewittBernsteinTPD.Space | y ≠ ⟨HewittBernsteinTPD.basePt⟩}) :=
          isOpen_compl_singleton
        obtain ⟨N, hN⟩ := eventually_atTop.1 (hlim (hopen.mem_nhds hx))
        let v : ℕ → Punctured := fun k ↦ ⟨u (k + N), hN (k + N) (Nat.le_add_left N k)⟩
        have hvF : ∀ k, Space.old (v k) ∈ F := fun k ↦ by
          rcases hu (k + N) with h | ⟨w, hwF, hwu⟩
          · exact (hN (k + N) (Nat.le_add_left N k) h).elim
          · have hvw : v k = w := Subtype.ext hwu.symm
            exact hvw ▸ hwF
        have hvlim : Tendsto (Space.old ∘ v) atTop (𝓝 (Space.old ⟨x, hx⟩)) := by
          refine isOpenEmbedding_old.continuous.continuousAt.tendsto.comp ?_
          rw [tendsto_subtype_rng]
          exact hlim.comp (tendsto_add_atTop_nat N)
        exact Or.inr ⟨⟨x, hx⟩, hF hvF hvlim, rfl⟩
    have hpre : Space.old ⁻¹' F = Subtype.val ⁻¹' G := by
      ext x
      simp only [mem_preimage, G, mem_insert_iff, mem_image]
      exact ⟨fun h ↦ Or.inr ⟨x, h, rfl⟩,
        fun h ↦ h.elim (fun h0 ↦ (x.property h0).elim) fun ⟨w, hw, hEq⟩ ↦
          (Subtype.ext hEq) ▸ hw⟩
    rw [hpre]
    exact hGcl.preimage continuous_subtypeVal
  · intro hpos
    by_contra hno
    push Not at hno
    have hex : ∀ n : ℕ, ∃ x : Punctured, x ∈ quadPos (1 / ((n : ℝ) + 2)) ∧ Space.old x ∈ F :=
      fun n ↦ by
        have h1 : ¬(quadPos (1 / ((n : ℝ) + 2)) ⊆ Space.old ⁻¹' Fᶜ) :=
          hno (1 / ((n : ℝ) + 2)) (by positivity) (by
            rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith)
        rw [not_subset] at h1
        obtain ⟨x, hx1, hx2⟩ := h1
        exact ⟨x, hx1, not_not.1 hx2⟩
    choose x hxQ hxF using hex
    have hlim : Tendsto (Space.old ∘ x) atTop (𝓝 Space.posOrigin) := by
      rw [tendsto_nhds]
      intro U hUo hposU
      obtain ⟨ε, hε, _, hsub⟩ := (isOpen_iff.1 hUo).2.1 hposU
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      filter_upwards [eventually_ge_atTop N] with n hn
      have hle : (1 : ℝ) / ((n : ℝ) + 2) ≤ ε := by
        have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn
        exact (one_div_le_one_div_of_le (by positivity) (by linarith)).trans hN.le
      have hxQ' : x n ∈ quadPos ε := by
        rcases hxQ n with ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hp⟩
        exact ⟨p, ⟨⟨h1, h2.trans_le (by linarith)⟩, ⟨h3, h4.trans_le (by linarith)⟩⟩, hp⟩
      exact hsub hxQ'
    exact hpos (hF hxF hlim)
  · intro hneg
    by_contra hno
    push Not at hno
    have hex : ∀ n : ℕ, ∃ x : Punctured, x ∈ quadNeg (1 / ((n : ℝ) + 2)) ∧ Space.old x ∈ F :=
      fun n ↦ by
        have h1 : ¬(quadNeg (1 / ((n : ℝ) + 2)) ⊆ Space.old ⁻¹' Fᶜ) :=
          hno (1 / ((n : ℝ) + 2)) (by positivity) (by
            rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith)
        rw [not_subset] at h1
        obtain ⟨x, hx1, hx2⟩ := h1
        exact ⟨x, hx1, not_not.1 hx2⟩
    choose x hxQ hxF using hex
    have hlim : Tendsto (Space.old ∘ x) atTop (𝓝 Space.negOrigin) := by
      rw [tendsto_nhds]
      intro U hUo hnegU
      obtain ⟨ε, hε, _, hsub⟩ := (isOpen_iff.1 hUo).2.2 hnegU
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      filter_upwards [eventually_ge_atTop N] with n hn
      have hle : (1 : ℝ) / ((n : ℝ) + 2) ≤ ε := by
        have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn
        exact (one_div_le_one_div_of_le (by positivity) (by linarith)).trans hN.le
      have hxQ' : x n ∈ quadNeg ε := by
        rcases hxQ n with ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hp⟩
        exact ⟨p, ⟨⟨h1, h2.trans_le (by linarith)⟩, ⟨by linarith, h4⟩⟩, hp⟩
      exact hsub hxQ'
    exact hneg (hF hxF hlim)

/-- `SplitOriginHewittBernsteinTPD.Space` is not Fréchet–Urysohn. -/
theorem splitTPD_not_frechetUrysohnSpace : ¬FrechetUrysohnSpace Space := by
  let toBase : Space → HewittBernsteinTPD.Space := fun z ↦
    match z with
    | .old x => x.val
    | .posOrigin => ⟨HewittBernsteinTPD.basePt⟩
    | .negOrigin => ⟨HewittBernsteinTPD.basePt⟩
  have htb : Continuous toBase := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_iff]
    refine ⟨hUo.preimage continuous_subtypeVal, fun hpos ↦ ?_, fun hneg ↦ ?_⟩
    · have hbase : (⟨HewittBernsteinTPD.basePt⟩ : HewittBernsteinTPD.Space) ∈ U := hpos
      let Upper : Set BernsteinTPDCorkscrew.Level :=
        {p | 0 < (BernsteinTPDCorkscrew.toPlane p).2}
      have hbaseU : HewittBernsteinTPD.baseLevel ∈ Upper := by
        change 0 < (BernsteinTPDCorkscrew.toPlane HewittBernsteinTPD.baseLevel).2
        rw [HewittBernsteinTPD.toPlane_baseLevel]
        linarith [HewittBernsteinTPD.one_lt_basePlane_snd]
      have hopen_sub : IsOpen ((Subtype.val : Upper → BernsteinTPDCorkscrew.Level) ⁻¹'
          (chartBase ⁻¹' U)) :=
        (hUo.preimage (HewittBernsteinTPD.closedEmbedding_chart 0 0).continuous).preimage
          continuous_subtypeVal
      rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.isOpen_iff] at hopen_sub
      obtain ⟨G, hGo, hGeq⟩ := hopen_sub
      have hbaseG : HewittBernsteinTPD.basePlane ∈ G := by
        have hchart : chartBase HewittBernsteinTPD.baseLevel = ⟨HewittBernsteinTPD.basePt⟩ := by
          apply HewittBernsteinTPD.Condensed.ext
          change (⟨0, BernsteinTPDCorkscrew.gluing.slot 0 HewittBernsteinTPD.baseLevel,
            HewittBernsteinTPD.baseLevel⟩ : HewittBernsteinTPD.Point) = HewittBernsteinTPD.basePt
          rw [BernsteinTPDCorkscrew.slot_of_pos_snd 0 hbaseU]; rfl
        have hmem : (⟨HewittBernsteinTPD.baseLevel, hbaseU⟩ : Upper) ∈
            (fun p : Upper ↦ BernsteinTPDCorkscrew.toPlane p.val) ⁻¹' G :=
          hGeq.symm ▸ (by simpa only [mem_preimage, hchart] using hbase)
        simpa only [mem_preimage, HewittBernsteinTPD.toPlane_baseLevel] using hmem
      obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.1 hGo _ hbaseG
      let ε : ℝ := min (ε₀ / 2) (1 / 2)
      refine ⟨ε, lt_min (half_pos hε₀) (by norm_num), min_le_right _ _, ?_⟩
      rintro w ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hpw⟩
      have hε_lt : ε < ε₀ := (min_le_left _ _).trans_lt (half_lt_self hε₀)
      have hd : dist (BernsteinTPDCorkscrew.toPlane p) HewittBernsteinTPD.basePlane < ε₀ := by
        rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_of_pos (by linarith),
          abs_of_pos (by linarith)]
        exact ⟨by linarith, by linarith⟩
      have hp_pos : 0 < (BernsteinTPDCorkscrew.toPlane p).2 := by
        linarith [HewittBernsteinTPD.one_lt_basePlane_snd]
      have hmem : chartBase p ∈ U := (Set.ext_iff.1 hGeq ⟨p, hp_pos⟩).1 (hball hd)
      change w.val ∈ U; exact hpw ▸ hmem
    · have hbase : (⟨HewittBernsteinTPD.basePt⟩ : HewittBernsteinTPD.Space) ∈ U := hneg
      let Upper : Set BernsteinTPDCorkscrew.Level :=
        {p | 0 < (BernsteinTPDCorkscrew.toPlane p).2}
      have hbaseU : HewittBernsteinTPD.baseLevel ∈ Upper := by
        change 0 < (BernsteinTPDCorkscrew.toPlane HewittBernsteinTPD.baseLevel).2
        rw [HewittBernsteinTPD.toPlane_baseLevel]
        linarith [HewittBernsteinTPD.one_lt_basePlane_snd]
      have hopen_sub : IsOpen ((Subtype.val : Upper → BernsteinTPDCorkscrew.Level) ⁻¹'
          (chartBase ⁻¹' U)) :=
        (hUo.preimage (HewittBernsteinTPD.closedEmbedding_chart 0 0).continuous).preimage
          continuous_subtypeVal
      rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.isOpen_iff] at hopen_sub
      obtain ⟨G, hGo, hGeq⟩ := hopen_sub
      have hbaseG : HewittBernsteinTPD.basePlane ∈ G := by
        have hchart : chartBase HewittBernsteinTPD.baseLevel = ⟨HewittBernsteinTPD.basePt⟩ := by
          apply HewittBernsteinTPD.Condensed.ext
          change (⟨0, BernsteinTPDCorkscrew.gluing.slot 0 HewittBernsteinTPD.baseLevel,
            HewittBernsteinTPD.baseLevel⟩ : HewittBernsteinTPD.Point) = HewittBernsteinTPD.basePt
          rw [BernsteinTPDCorkscrew.slot_of_pos_snd 0 hbaseU]; rfl
        have hmem : (⟨HewittBernsteinTPD.baseLevel, hbaseU⟩ : Upper) ∈
            (fun p : Upper ↦ BernsteinTPDCorkscrew.toPlane p.val) ⁻¹' G :=
          hGeq.symm ▸ (by simpa only [mem_preimage, hchart] using hbase)
        simpa only [mem_preimage, HewittBernsteinTPD.toPlane_baseLevel] using hmem
      obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.1 hGo _ hbaseG
      let ε : ℝ := min (ε₀ / 2) (1 / 2)
      refine ⟨ε, lt_min (half_pos hε₀) (by norm_num), min_le_right _ _, ?_⟩
      rintro w ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hpw⟩
      have hε_lt : ε < ε₀ := (min_le_left _ _).trans_lt (half_lt_self hε₀)
      have hd : dist (BernsteinTPDCorkscrew.toPlane p) HewittBernsteinTPD.basePlane < ε₀ := by
        rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_of_pos (by linarith),
          abs_of_neg (by linarith)]
        exact ⟨by linarith, by linarith⟩
      have hp_pos : 0 < (BernsteinTPDCorkscrew.toPlane p).2 := by
        linarith [HewittBernsteinTPD.one_lt_basePlane_snd, min_le_right (ε₀ / 2) (1 / 2)]
      have hmem : chartBase p ∈ U := (Set.ext_iff.1 hGeq ⟨p, hp_pos⟩).1 (hball hd)
      change w.val ∈ U; exact hpw ▸ hmem
  let pPt : HewittBernsteinTPD.Point := ⟨1, 0, BernsteinTPDCorkscrew.axis 0⟩
  have hpne : (⟨pPt⟩ : HewittBernsteinTPD.Space) ≠ ⟨HewittBernsteinTPD.basePt⟩ := fun h ↦ by
    have h1 : (1 : ℝ) = 0 := congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.index) h
    norm_num at h1
  let i₀ : ℝ := HewittBernsteinTPD.pairs.symm (pPt, pPt)
  have hi₀ : HewittBernsteinTPD.pairs i₀ = (pPt, pPt) := by simp only [Equiv.apply_symm_apply, i₀]
  let qPt (m : ℕ) : HewittBernsteinTPD.Point :=
    ⟨i₀, BernsteinTPDCorkscrew.gluing.slot (-(2 * (m : ℤ) + 4))
      (BernsteinTPDCorkscrew.axis 0), BernsteinTPDCorkscrew.axis 0⟩
  have hqPt_inj : Injective qPt := fun a b h ↦ by
    have hlev := congrArg HewittBernsteinTPD.Point.level h
    dsimp [qPt] at hlev; unfold DoubleJones.Data.slot at hlev; split_ifs at hlev <;> omega
  let j (m : ℕ) : ℝ := HewittBernsteinTPD.pairs.symm (qPt m, qPt m)
  have hj_inj : Injective j := fun a b h ↦
    hqPt_inj (Prod.mk.inj (HewittBernsteinTPD.pairs.symm.injective h)).1
  have hj (m : ℕ) : HewittBernsteinTPD.pairs (j m) = (qPt m, qPt m) := by simp only [
      Equiv.apply_symm_apply, j]
  let rPt (m n : ℕ) : HewittBernsteinTPD.Point :=
    ⟨j m, BernsteinTPDCorkscrew.gluing.slot (-(2 * (n : ℤ) + 4))
      (BernsteinTPDCorkscrew.axis 0), BernsteinTPDCorkscrew.axis 0⟩
  have hrne (m n : ℕ) : (⟨rPt m n⟩ : HewittBernsteinTPD.Space) ≠ ⟨HewittBernsteinTPD.basePt⟩ :=
    fun h ↦ by
      have hlev := congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.level) h
      dsimp only [HewittBernsteinTPD.basePt, rPt] at hlev
      unfold DoubleJones.Data.slot at hlev; split_ifs at hlev <;> omega
  have hqne (m : ℕ) : (⟨qPt m⟩ : HewittBernsteinTPD.Space) ≠ ⟨HewittBernsteinTPD.basePt⟩ :=
    fun h ↦ by
      have hlev := congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.level) h
      dsimp only [HewittBernsteinTPD.basePt, qPt] at hlev
      unfold DoubleJones.Data.slot at hlev; split_ifs at hlev <;> omega
  refine not_frechetUrysohnSpace_hewittTPD_core toBase htb
    (Space.old ⟨⟨pPt⟩, hpne⟩) pPt rfl rfl i₀ j hj_inj
    (fun m n ↦ Space.old ⟨⟨rPt m n⟩, hrne m n⟩) hj (fun _ _ ↦ rfl) ?_
  rw [mem_closure_iff]
  intro U hUo hpU
  let V : Set HewittBernsteinTPD.Space := Subtype.val '' (Space.old ⁻¹' U)
  have hVo : IsOpen V :=
    (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).isOpenMap _ (isOpen_iff.1 hUo).1
  have hpV : (⟨pPt⟩ : HewittBernsteinTPD.Space) ∈ V := ⟨⟨⟨pPt⟩, hpne⟩, hpU, rfl⟩
  have hneg_i₀ :
      DoubleJones.Space.neg ∈ HewittBernsteinTPD.copy HewittBernsteinTPD.pairs i₀ ⁻¹' V := by
    change HewittBernsteinTPD.copy HewittBernsteinTPD.pairs i₀ .neg ∈ V
    have hEq' : HewittBernsteinTPD.copy HewittBernsteinTPD.pairs i₀ .neg = ⟨pPt⟩ := by
      apply HewittBernsteinTPD.Condensed.ext; simp only [HewittBernsteinTPD.copy, hi₀]
    rwa [hEq']
  obtain ⟨M, hM⟩ := (BernsteinTPDCorkscrew.gluing.isOpen_iff.1
    (HewittBernsteinTPD.isOpen_iff.1 hVo i₀)).2.1 hneg_i₀
  let m : ℕ := Int.toNat (-M)
  have hqV : (⟨qPt m⟩ : HewittBernsteinTPD.Space) ∈ V :=
    hM (-(2 * (m : ℤ) + 4)) (by omega) (BernsteinTPDCorkscrew.axis 0)
  have hneg_jm :
      DoubleJones.Space.neg ∈ HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (j m) ⁻¹' V := by
    change HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (j m) .neg ∈ V
    have hEq' : HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (j m) .neg = ⟨qPt m⟩ := by
      apply HewittBernsteinTPD.Condensed.ext; simp only [HewittBernsteinTPD.copy, hj m]
    rwa [hEq']
  obtain ⟨N, hN⟩ := (BernsteinTPDCorkscrew.gluing.isOpen_iff.1
    (HewittBernsteinTPD.isOpen_iff.1 hVo (j m))).2.1 hneg_jm
  let n : ℕ := Int.toNat (-N)
  obtain ⟨w, hwU, hwEq⟩ := hN (-(2 * (n : ℤ) + 4)) (by omega) (BernsteinTPDCorkscrew.axis 0)
  have hweq : w = ⟨⟨rPt m n⟩, hrne m n⟩ := Subtype.ext hwEq
  exact ⟨Space.old w, hwU, m, n, by rw [hweq]⟩

/-- If `q` lies on the boundary of a closed rectangle `[a, b] × [c, d]`, every open ball around `q`
contains a nonempty open set disjoint from `[a, b] × [c, d]`. -/
private theorem exists_open_disjoint_Icc_prod {a b c d : ℝ} {q : ℝ × ℝ}
    (hq : q ∈ Icc a b ×ˢ Icc c d) (hnot : q ∉ Ioo a b ×ˢ Ioo c d) {δ : ℝ} (hδ : 0 < δ) :
    ∃ W : Set (ℝ × ℝ), IsOpen W ∧ W.Nonempty ∧ W ⊆ Metric.ball q δ ∧
      Disjoint W (Icc a b ×ˢ Icc c d) := by
  have hface : q.1 = a ∨ q.1 = b ∨ q.2 = c ∨ q.2 = d := by
    by_contra h
    push Not at h
    exact hnot ⟨⟨lt_of_le_of_ne hq.1.1 (Ne.symm h.1), lt_of_le_of_ne hq.1.2 h.2.1⟩,
      ⟨lt_of_le_of_ne hq.2.1 (Ne.symm h.2.2.1), lt_of_le_of_ne hq.2.2 h.2.2.2⟩⟩
  rcases hface with h1 | h2 | h3 | h4
  · refine ⟨Metric.ball (q.1 - δ / 2, q.2) (δ / 4), Metric.isOpen_ball,
      ⟨_, Metric.mem_ball_self (by positivity)⟩, fun p hp ↦ ?_, disjoint_left.2 fun p hp hrect ↦ ?_⟩
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff] at hp ⊢
      have hfst : |p.1 - (q.1 - δ / 2)| < δ / 4 := by
        have h' := hp.1; rwa [Real.dist_eq] at h'
      have hsnd : dist p.2 q.2 < δ / 4 := hp.2
      exact ⟨by rw [Real.dist_eq]; exact abs_lt.2 ⟨by linarith [(abs_lt.1 hfst).1],
        by linarith [(abs_lt.1 hfst).2]⟩, by linarith⟩
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq] at hp
      linarith [(abs_lt.1 hp.1).2, hrect.1.1]
  · refine ⟨Metric.ball (q.1 + δ / 2, q.2) (δ / 4), Metric.isOpen_ball,
      ⟨_, Metric.mem_ball_self (by positivity)⟩, fun p hp ↦ ?_, disjoint_left.2 fun p hp hrect ↦ ?_⟩
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff] at hp ⊢
      have hfst : |p.1 - (q.1 + δ / 2)| < δ / 4 := by
        have h' := hp.1; rwa [Real.dist_eq] at h'
      have hsnd : dist p.2 q.2 < δ / 4 := hp.2
      exact ⟨by rw [Real.dist_eq]; exact abs_lt.2 ⟨by linarith [(abs_lt.1 hfst).1],
        by linarith [(abs_lt.1 hfst).2]⟩, by linarith⟩
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq] at hp
      linarith [(abs_lt.1 hp.1).1, hrect.1.2]
  · refine ⟨Metric.ball (q.1, q.2 - δ / 2) (δ / 4), Metric.isOpen_ball,
      ⟨_, Metric.mem_ball_self (by positivity)⟩, fun p hp ↦ ?_, disjoint_left.2 fun p hp hrect ↦ ?_⟩
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff] at hp ⊢
      have hfst : dist p.1 q.1 < δ / 4 := hp.1
      have hsnd : |p.2 - (q.2 - δ / 2)| < δ / 4 := by
        have h' := hp.2; rwa [Real.dist_eq] at h'
      exact ⟨by linarith, by rw [Real.dist_eq]; exact abs_lt.2 ⟨by linarith [(abs_lt.1 hsnd).1],
        by linarith [(abs_lt.1 hsnd).2]⟩⟩
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq] at hp
      linarith [(abs_lt.1 hp.2).2, hrect.2.1]
  · refine ⟨Metric.ball (q.1, q.2 + δ / 2) (δ / 4), Metric.isOpen_ball,
      ⟨_, Metric.mem_ball_self (by positivity)⟩, fun p hp ↦ ?_, disjoint_left.2 fun p hp hrect ↦ ?_⟩
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff] at hp ⊢
      have hfst : dist p.1 q.1 < δ / 4 := hp.1
      have hsnd : |p.2 - (q.2 + δ / 2)| < δ / 4 := by
        have h' := hp.2; rwa [Real.dist_eq] at h'
      exact ⟨by linarith, by rw [Real.dist_eq]; exact abs_lt.2 ⟨by linarith [(abs_lt.1 hsnd).1],
        by linarith [(abs_lt.1 hsnd).2]⟩⟩
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq] at hp
      linarith [(abs_lt.1 hp.2).1, hrect.2.2]

private theorem splitTPD_exists_tails {U₀ : Set HewittBernsteinTPD.Space} (hU₀o : IsOpen U₀)
    {E : Set BernsteinTPDCorkscrew.Space} (hEcl : IsClosed E)
    (hEtip : ∀ b : Bool, HewittBernsteinTPD.tip b ∉ E) (i : ℝ) (b : Bool) :
    ∃ W : Set BernsteinTPDCorkscrew.Space,
      IsOpen W ∧ HewittBernsteinTPD.tip b ∈ W ∧ HewittBernsteinTPD.tip (!b) ∉ closure W ∧
      Disjoint (closure W) E ∧
      (HewittBernsteinTPD.anchor HewittBernsteinTPD.pairs i b ∈ U₀ →
        closure W ⊆ HewittBernsteinTPD.copy HewittBernsteinTPD.pairs i ⁻¹' U₀) := by
  classical
  let target : Set BernsteinTPDCorkscrew.Space :=
    (Eᶜ ∩ ({HewittBernsteinTPD.tip (!b)}ᶜ)) ∩
      (if HewittBernsteinTPD.anchor HewittBernsteinTPD.pairs i b ∈ U₀ then
        HewittBernsteinTPD.copy HewittBernsteinTPD.pairs i ⁻¹' U₀ else univ)
  have hto : IsOpen target := by
    refine (hEcl.isOpen_compl.inter isClosed_singleton.isOpen_compl).inter ?_
    split_ifs
    · exact hU₀o.preimage (HewittBernsteinTPD.continuous_copy i)
    · exact isOpen_univ
  have htip_mem : HewittBernsteinTPD.tip b ∈ target := by
    refine ⟨⟨hEtip b, fun h ↦ by cases b <;> cases h⟩, ?_⟩
    split_ifs with hanc
    · simpa only [HewittBernsteinTPD.tip, mem_preimage, HewittBernsteinTPD.copy,
        HewittBernsteinTPD.anchor] using hanc
    · trivial
  obtain ⟨C, hCnhd, hCcl, hCsub⟩ := exists_mem_nhds_isClosed_subset (hto.mem_nhds htip_mem)
  obtain ⟨W, hWC, hWo, htipW⟩ := mem_nhds_iff.1 hCnhd
  have hclW : closure W ⊆ target := (closure_minimal hWC hCcl).trans hCsub
  refine ⟨W, hWo, htipW, fun h ↦ (hclW h).1.2 rfl,
    disjoint_left.2 fun z hz hE ↦ (hclW hz).1.1 hE, fun hanc z hz ↦ ?_⟩
  have := (hclW hz).2; simp only [hanc, ↓reduceIte] at this; exact this

private theorem splitTPD_isClosed_chartBase_union_grow
    {Qopen Qcl : Set BernsteinTPDCorkscrew.Level} (hQcl : IsClosed Qcl) (hsub : Qopen ⊆ Qcl)
    {T : ℝ → Bool → Set BernsteinTPDCorkscrew.Space}
    (hTtip_cl : ∀ i b c, HewittBernsteinTPD.tip c ∈ closure (T i b) ↔ c = b) :
    let S : ℝ → Set BernsteinTPDCorkscrew.Space :=
      fun i ↦ if i = 0 then BernsteinTPDCorkscrew.gluing.chart 0 '' Qopen else ∅
    IsClosed ((chartBase '' Qcl) ∪
      HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S (fun i b ↦ closure (T i b))) := by
  classical
  intro S
  have hSnot (i : ℝ) (b : Bool) : HewittBernsteinTPD.tip b ∉ S i := by
    by_cases hi : i = 0
    · subst hi; simp only [S, ↓reduceIte]; rintro ⟨_, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S]
  rw [HewittBernsteinTPD.isClosed_iff]
  intro i
  let G := HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S (fun i b ↦ closure (T i b))
  have hGpre := HewittBernsteinTPD.preimage_grow (attach := HewittBernsteinTPD.pairs)
    (S := S) (T := fun i b ↦ closure (T i b)) hSnot hTtip_cl i
  rw [preimage_union, hGpre]
  have hQcl_closed : IsClosed (HewittBernsteinTPD.copy HewittBernsteinTPD.pairs i ⁻¹'
      (chartBase '' Qcl)) := by
    by_cases hi : i = 0
    · subst hi
      have hsub' : HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 0 ⁻¹' (chartBase '' Qcl) ⊆
          (BernsteinTPDCorkscrew.gluing.chart 0 '' Qcl) ∪
            {DoubleJones.Space.neg, DoubleJones.Space.pos} := by
        intro t ht
        cases t with
        | neg => exact Or.inr (Or.inl rfl)
        | pos => exact Or.inr (Or.inr rfl)
        | point l p =>
          left
          rcases ht with ⟨q, hq, hEq⟩
          have h1 := congrArg HewittBernsteinTPD.Condensed.toPoint hEq
          have hcoord : q = p := congrArg HewittBernsteinTPD.Point.coord h1
          have hlev : BernsteinTPDCorkscrew.gluing.slot 0 q = l :=
            congrArg HewittBernsteinTPD.Point.level h1
          subst hcoord; exact ⟨q, hq, by dsimp only [DoubleJones.Data.chart]; rw [hlev]⟩
      have hQcl_img : IsClosed (BernsteinTPDCorkscrew.gluing.chart 0 '' Qcl) :=
        (BernsteinTPDCorkscrew.gluing.closedEmbedding_chart 0).isClosedMap _ hQcl
      have hEq : HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 0 ⁻¹' (chartBase '' Qcl) =
          (BernsteinTPDCorkscrew.gluing.chart 0 '' Qcl) ∪
            (HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 0 ⁻¹' (chartBase '' Qcl) ∩
              {DoubleJones.Space.neg, DoubleJones.Space.pos}) := by
        ext t; constructor
        · intro ht
          rcases hsub' ht with h | h
          · exact Or.inl h
          · exact Or.inr ⟨ht, h⟩
        · rintro (⟨q, hq, rfl⟩ | ⟨ht, _⟩)
          · exact ⟨q, hq, rfl⟩
          · exact ht
      rw [hEq]
      exact hQcl_img.union
        ((((finite_singleton _).insert _).subset inter_subset_right).isClosed)
    · have hsub' : HewittBernsteinTPD.copy HewittBernsteinTPD.pairs i ⁻¹' (chartBase '' Qcl) ⊆
          {DoubleJones.Space.neg, DoubleJones.Space.pos} := by
        intro t ht
        cases t with
        | neg => exact Or.inl rfl
        | pos => exact Or.inr rfl
        | point l p =>
          rcases ht with ⟨q, _, hEq⟩
          exact (hi (congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.index) hEq).symm).elim
      exact (((finite_singleton _).insert _).subset hsub').isClosed
  by_cases hi : i = 0
  · subst hi
    have hSsub : S 0 ⊆ HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 0 ⁻¹'
        (chartBase '' Qcl) := fun _ ht ↦ by
      simp only [S, ↓reduceIte] at ht
      rcases ht with ⟨p, hp, rfl⟩
      exact ⟨p, hsub hp, rfl⟩
    have hEq : HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 0 ⁻¹' (chartBase '' Qcl) ∪
        (S 0 ∪ ⋃ b, ⋃ (_ : HewittBernsteinTPD.anchor HewittBernsteinTPD.pairs 0 b ∈ G),
          closure (T 0 b)) =
        HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 0 ⁻¹' (chartBase '' Qcl) ∪
        ⋃ b, ⋃ (_ : HewittBernsteinTPD.anchor HewittBernsteinTPD.pairs 0 b ∈ G),
          closure (T 0 b) := by
      ext t; simp only [mem_union]; tauto
    rw [hEq]
    exact hQcl_closed.union
      (isClosed_iUnion_of_finite fun b ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)
  · simp only [S, hi, ↓reduceIte, empty_union]
    exact hQcl_closed.union
      (isClosed_iUnion_of_finite fun b ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)

private theorem splitTPD_semiregular_boundary {isPos : Bool} {ε : ℝ} (hε : 0 < ε)
    (hεle : ε ≤ 1 / 2)
    {T : ℝ → Bool → Set BernsteinTPDCorkscrew.Space}
    (hTtip_cl : ∀ i b c, HewittBernsteinTPD.tip c ∈ closure (T i b) ↔ c = b)
    (hTdisj : ∀ i b, Disjoint (closure (T i b))
      (BernsteinTPDCorkscrew.gluing.chart 0 '' (BernsteinTPDCorkscrew.toPlane ⁻¹'
        (Icc (HewittBernsteinTPD.basePlane.1 - 3 / 4) (HewittBernsteinTPD.basePlane.1 + 3 / 4) ×ˢ
         Icc (HewittBernsteinTPD.basePlane.2 - 3 / 4) (HewittBernsteinTPD.basePlane.2 + 3 / 4)))))
    {x : Punctured} {p : BernsteinTPDCorkscrew.Level}
    (hpQcl : BernsteinTPDCorkscrew.toPlane p ∈
      Icc HewittBernsteinTPD.basePlane.1 (HewittBernsteinTPD.basePlane.1 + ε / 2) ×ˢ
      Icc (if isPos then HewittBernsteinTPD.basePlane.2 else HewittBernsteinTPD.basePlane.2 - ε / 2)
        (if isPos then HewittBernsteinTPD.basePlane.2 + ε / 2 else HewittBernsteinTPD.basePlane.2))
    (hpQ : BernsteinTPDCorkscrew.toPlane p ∉
      Ioo HewittBernsteinTPD.basePlane.1 (HewittBernsteinTPD.basePlane.1 + ε / 2) ×ˢ
      Ioo (if isPos then HewittBernsteinTPD.basePlane.2 else HewittBernsteinTPD.basePlane.2 - ε / 2)
        (if isPos then HewittBernsteinTPD.basePlane.2 + ε / 2 else HewittBernsteinTPD.basePlane.2))
    (hpx : chartBase p = x.val) :
    let Qopen : Set BernsteinTPDCorkscrew.Level := BernsteinTPDCorkscrew.toPlane ⁻¹'
      (Ioo HewittBernsteinTPD.basePlane.1 (HewittBernsteinTPD.basePlane.1 + ε / 2) ×ˢ
       Ioo (if isPos then HewittBernsteinTPD.basePlane.2
            else HewittBernsteinTPD.basePlane.2 - ε / 2)
        (if isPos then HewittBernsteinTPD.basePlane.2 + ε / 2
         else HewittBernsteinTPD.basePlane.2))
    let Qcl : Set BernsteinTPDCorkscrew.Level := BernsteinTPDCorkscrew.toPlane ⁻¹'
      (Icc HewittBernsteinTPD.basePlane.1 (HewittBernsteinTPD.basePlane.1 + ε / 2) ×ˢ
       Icc (if isPos then HewittBernsteinTPD.basePlane.2
            else HewittBernsteinTPD.basePlane.2 - ε / 2)
        (if isPos then HewittBernsteinTPD.basePlane.2 + ε / 2
         else HewittBernsteinTPD.basePlane.2))
    let S : ℝ → Set BernsteinTPDCorkscrew.Space :=
      fun i ↦ if i = 0 then BernsteinTPDCorkscrew.gluing.chart 0 '' Qopen else ∅
    let F₀ : Set HewittBernsteinTPD.Space :=
      (chartBase '' Qcl) ∪
        HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S (fun i b ↦ closure (T i b))
    let F : Set Space :=
      insert (if isPos then Space.posOrigin else Space.negOrigin)
        (Space.old '' (Subtype.val ⁻¹' F₀))
    Space.old x ∈ interior F → False := by
  classical
  intro Qopen Qcl S F₀ F hzint
  let Eplane : Set (ℝ × ℝ) :=
    Icc (HewittBernsteinTPD.basePlane.1 - 3 / 4) (HewittBernsteinTPD.basePlane.1 + 3 / 4) ×ˢ
    Icc (HewittBernsteinTPD.basePlane.2 - 3 / 4) (HewittBernsteinTPD.basePlane.2 + 3 / 4)
  have hQopen_sub_Qcl : Qopen ⊆ Qcl :=
    preimage_mono (prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self)
  have hSnot (i : ℝ) (b : Bool) : HewittBernsteinTPD.tip b ∉ S i := by
    by_cases hi : i = 0
    · subst hi; simp only [S, ↓reduceIte]; rintro ⟨_, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S]
  have hV₀o : IsOpen (Subtype.val '' (Space.old ⁻¹' interior F)) :=
    (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).isOpenMap _
      (isOpen_iff.1 isOpen_interior).1
  let Upper : Set BernsteinTPDCorkscrew.Level :=
    {q | 0 < (BernsteinTPDCorkscrew.toPlane q).2}
  have hpU : p ∈ Upper := by
    change 0 < (BernsteinTPDCorkscrew.toPlane p).2
    cases isPos <;> simp only [mem_prod, mem_Icc, Bool.false_eq_true, ↓reduceIte] at hpQcl <;>
      linarith [HewittBernsteinTPD.one_lt_basePlane_snd, hε, hεle]
  have hopen_sub : IsOpen ((Subtype.val : Upper → BernsteinTPDCorkscrew.Level) ⁻¹'
      (chartBase ⁻¹' (Subtype.val '' (Space.old ⁻¹' interior F)))) :=
    (hV₀o.preimage (HewittBernsteinTPD.closedEmbedding_chart 0 0).continuous).preimage
      continuous_subtypeVal
  rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.isOpen_iff] at hopen_sub
  obtain ⟨Gpl, hGplo, hGpleq⟩ := hopen_sub
  have hpGpl : BernsteinTPDCorkscrew.toPlane p ∈ Gpl := by
    have hmem : (⟨p, hpU⟩ : Upper) ∈
        (fun q : Upper ↦ BernsteinTPDCorkscrew.toPlane q.val) ⁻¹' Gpl :=
      hGpleq.symm ▸ (by
        change chartBase p ∈ Subtype.val '' (Space.old ⁻¹' interior F)
        rw [hpx]; exact ⟨x, hzint, rfl⟩)
    exact hmem
  obtain ⟨δ₀, hδ₀, hball⟩ := Metric.isOpen_iff.1 hGplo _ hpGpl
  let δ : ℝ := min δ₀ (1 / 8)
  obtain ⟨W, hWo, hWne, hWball, hWdisj⟩ :=
    exists_open_disjoint_Icc_prod (δ := δ) hpQcl hpQ (lt_min hδ₀ (by norm_num))
  obtain ⟨q, hqW, hqcar⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty W hWo hWne
  have hqball : q ∈ Metric.ball (BernsteinTPDCorkscrew.toPlane p) δ := hWball hqW
  have hqE : q ∈ Eplane := by
    have hd : dist q (BernsteinTPDCorkscrew.toPlane p) < 1 / 8 :=
      (Metric.mem_ball.1 hqball).trans_le (min_le_right _ _)
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq] at hd
    cases isPos <;>
      simp only [Eplane, mem_prod, mem_Icc, Bool.false_eq_true, ↓reduceIte] at hpQcl ⊢ <;>
      constructor <;> constructor <;>
      linarith [(abs_lt.1 hd.1).1, (abs_lt.1 hd.1).2, (abs_lt.1 hd.2).1, (abs_lt.1 hd.2).2,
        hε, hεle]
  have hqpos : 0 < q.2 := by linarith [HewittBernsteinTPD.one_lt_basePlane_snd, hqE.2.1]
  let p' : BernsteinTPDCorkscrew.Level := BernsteinTPDCorkscrew.ofCarrier hqpos.le hqcar
  have hp'in : chartBase p' ∈ Subtype.val '' (Space.old ⁻¹' interior F) := by
    have h1 : q ∈ Gpl := hball ((Metric.mem_ball.1 hqball).trans_le (min_le_left _ _))
    have h2 : BernsteinTPDCorkscrew.toPlane p' ∈ Gpl := by
      rwa [BernsteinTPDCorkscrew.toPlane_ofCarrier]
    exact (Set.ext_iff.1 hGpleq ⟨p', by rwa [BernsteinTPDCorkscrew.toPlane_ofCarrier]⟩).1 h2
  obtain ⟨w, hwint, hwp'⟩ := hp'in
  have hwF : Space.old w ∈ F := interior_subset hwint
  have hp'F₀ : chartBase p' ∈ F₀ := by
    rcases hwF with h | ⟨w', hw', hww'⟩
    · cases isPos <;> cases h
    · cases hww'; rwa [← hwp']
  rcases hp'F₀ with ⟨q', hq'Qcl, hq'Eq⟩ | hp'G
  · have hcoord : q' = p' :=
      congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.coord) hq'Eq
    subst hcoord
    exact disjoint_left.1 hWdisj hqW
      (by simpa [Qcl, p', BernsteinTPDCorkscrew.toPlane_ofCarrier] using hq'Qcl)
  · have hGpre := HewittBernsteinTPD.preimage_grow (attach := HewittBernsteinTPD.pairs)
      (S := S) (T := fun i b ↦ closure (T i b)) hSnot hTtip_cl 0
    have hp'G' : BernsteinTPDCorkscrew.gluing.chart 0 p' ∈
        HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 0 ⁻¹'
          HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S (fun i b ↦ closure (T i b)) := hp'G
    rw [hGpre] at hp'G'
    simp only [S, ↓reduceIte] at hp'G'
    rcases hp'G' with ⟨q', hq'Q, hEq⟩ | hchild
    · have hcoord : q' = p' := (DoubleJones.Space.point.inj hEq).2
      subst hcoord
      exact disjoint_left.1 hWdisj hqW
        (by simpa [Qcl, p', BernsteinTPDCorkscrew.toPlane_ofCarrier] using hQopen_sub_Qcl hq'Q)
    · simp only [mem_iUnion] at hchild
      obtain ⟨b, _, htb⟩ := hchild
      exact disjoint_left.1 (hTdisj 0 b) htb
        ⟨p', by simpa [Eplane, p', BernsteinTPDCorkscrew.toPlane_ofCarrier] using hqE, rfl⟩

private theorem splitTPD_disj_other_quad {isPos : Bool} {ε : ℝ}
    {T : ℝ → Bool → Set BernsteinTPDCorkscrew.Space}
    (hTtip_cl : ∀ i b c, HewittBernsteinTPD.tip c ∈ closure (T i b) ↔ c = b)
    (hTdisj : ∀ i b, Disjoint (closure (T i b))
      (BernsteinTPDCorkscrew.gluing.chart 0 '' (BernsteinTPDCorkscrew.toPlane ⁻¹'
        (Icc (HewittBernsteinTPD.basePlane.1 - 3 / 4) (HewittBernsteinTPD.basePlane.1 + 3 / 4) ×ˢ
         Icc (HewittBernsteinTPD.basePlane.2 - 3 / 4) (HewittBernsteinTPD.basePlane.2 + 3 / 4))))) :
    let a : ℝ := HewittBernsteinTPD.basePlane.1
    let b : ℝ := HewittBernsteinTPD.basePlane.1 + ε / 2
    let c : ℝ := if isPos then HewittBernsteinTPD.basePlane.2
      else HewittBernsteinTPD.basePlane.2 - ε / 2
    let d : ℝ := if isPos then HewittBernsteinTPD.basePlane.2 + ε / 2
      else HewittBernsteinTPD.basePlane.2
    let Qopen : Set BernsteinTPDCorkscrew.Level :=
      BernsteinTPDCorkscrew.toPlane ⁻¹' (Ioo a b ×ˢ Ioo c d)
    let Qcl : Set BernsteinTPDCorkscrew.Level :=
      BernsteinTPDCorkscrew.toPlane ⁻¹' (Icc a b ×ˢ Icc c d)
    let S : ℝ → Set BernsteinTPDCorkscrew.Space :=
      fun i ↦ if i = 0 then BernsteinTPDCorkscrew.gluing.chart 0 '' Qopen else ∅
    let F₀ : Set HewittBernsteinTPD.Space :=
      (chartBase '' Qcl) ∪
        HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S (fun i b ↦ closure (T i b))
    (if isPos then quadNeg (1 / 2) else quadPos (1 / 2)) ⊆ Subtype.val ⁻¹' F₀ᶜ := by
  classical
  intro a b c d Qopen Qcl S F₀
  have hSnot (i : ℝ) (b : Bool) : HewittBernsteinTPD.tip b ∉ S i := by
    by_cases hi : i = 0
    · subst hi; simp only [S, ↓reduceIte]; rintro ⟨_, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S]
  rintro x hx (⟨q, hq, hqx⟩ | hxG)
  · cases isPos
    · rcases hx with ⟨p, hp, hpx⟩
      have hcoord : q = p :=
        congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.coord) (hqx.trans hpx.symm)
      subst hcoord
      simp only [Qcl, mem_preimage, mem_prod, mem_Icc, c, d, Bool.false_eq_true, ↓reduceIte] at hq
      linarith [hp.2.1]
    · rcases hx with ⟨p, hp, hpx⟩
      have hcoord : q = p :=
        congrArg (fun z : HewittBernsteinTPD.Space ↦ z.toPoint.coord) (hqx.trans hpx.symm)
      subst hcoord
      simp only [Qcl, mem_preimage, mem_prod, mem_Icc, c, d, ↓reduceIte] at hq
      linarith [hp.2.2]
  · have hGpre := HewittBernsteinTPD.preimage_grow (attach := HewittBernsteinTPD.pairs)
      (S := S) (T := fun i b ↦ closure (T i b)) hSnot hTtip_cl 0
    cases isPos
    · rcases hx with ⟨p, hp, hpx⟩
      have hpG : BernsteinTPDCorkscrew.gluing.chart 0 p ∈
          HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 0 ⁻¹'
            HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S (fun i b ↦ closure (T i b)) := by
        change chartBase p ∈
          HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S (fun i b ↦ closure (T i b))
        rwa [hpx]
      rw [hGpre] at hpG; simp only [S, ↓reduceIte] at hpG
      rcases hpG with ⟨q, hq, hEq⟩ | hchild
      · have hcoord : q = p := (DoubleJones.Space.point.inj hEq).2; subst hcoord
        simp only [Qopen, mem_preimage, mem_prod, mem_Ioo, c, d,
          Bool.false_eq_true, ↓reduceIte] at hq
        linarith [hp.2.1]
      · simp only [mem_iUnion] at hchild; obtain ⟨b', _, htb⟩ := hchild
        exact disjoint_left.1 (hTdisj 0 b') htb ⟨p, by
          simp only [mem_preimage, mem_prod, mem_Icc]
          constructor <;> constructor <;> linarith [hp.1.1, hp.1.2, hp.2.1, hp.2.2], rfl⟩
    · rcases hx with ⟨p, hp, hpx⟩
      have hpG : BernsteinTPDCorkscrew.gluing.chart 0 p ∈
          HewittBernsteinTPD.copy HewittBernsteinTPD.pairs 0 ⁻¹'
            HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S (fun i b ↦ closure (T i b)) := by
        change chartBase p ∈
          HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S (fun i b ↦ closure (T i b))
        rwa [hpx]
      rw [hGpre] at hpG; simp only [S, ↓reduceIte] at hpG
      rcases hpG with ⟨q, hq, hEq⟩ | hchild
      · have hcoord : q = p := (DoubleJones.Space.point.inj hEq).2; subst hcoord
        simp only [Qopen, mem_preimage, mem_prod, mem_Ioo, c, d, ↓reduceIte] at hq
        linarith [hp.2.2]
      · simp only [mem_iUnion] at hchild; obtain ⟨b', _, htb⟩ := hchild
        exact disjoint_left.1 (hTdisj 0 b') htb ⟨p, by
          simp only [mem_preimage, mem_prod, mem_Icc]
          constructor <;> constructor <;> linarith [hp.1.1, hp.1.2, hp.2.1, hp.2.2], rfl⟩

/-- Helper for semiregularity at `posOrigin` and `negOrigin` of
`SplitOriginHewittBernsteinTPD.Space`. -/
private theorem splitTPD_semiregular_origin {isPos : Bool} {U : Set Space} (hUo : IsOpen U)
    (hxU : (if isPos then Space.posOrigin else Space.negOrigin) ∈ U) :
    ∃ O : Set Space, IsRegularOpen O ∧
      (if isPos then Space.posOrigin else Space.negOrigin) ∈ O ∧ O ⊆ U := by
  classical
  have hQ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧
      (if isPos then quadPos ε else quadNeg ε) ⊆ Space.old ⁻¹' U := by
    cases isPos
    · exact (isOpen_iff.1 hUo).2.2 hxU
    · exact (isOpen_iff.1 hUo).2.1 hxU
  obtain ⟨ε, hε, hεle, hQsub⟩ := hQ
  let U₀ : Set HewittBernsteinTPD.Space := Subtype.val '' (Space.old ⁻¹' U)
  have hU₀o : IsOpen U₀ :=
    (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).isOpenMap _ (isOpen_iff.1 hUo).1
  let a : ℝ := HewittBernsteinTPD.basePlane.1
  let b : ℝ := HewittBernsteinTPD.basePlane.1 + ε / 2
  let c : ℝ := if isPos then HewittBernsteinTPD.basePlane.2
    else HewittBernsteinTPD.basePlane.2 - ε / 2
  let d : ℝ := if isPos then HewittBernsteinTPD.basePlane.2 + ε / 2
    else HewittBernsteinTPD.basePlane.2
  let Qopen : Set BernsteinTPDCorkscrew.Level :=
    BernsteinTPDCorkscrew.toPlane ⁻¹' (Ioo a b ×ˢ Ioo c d)
  let Qcl : Set BernsteinTPDCorkscrew.Level :=
    BernsteinTPDCorkscrew.toPlane ⁻¹' (Icc a b ×ˢ Icc c d)
  let Eplane : Set (ℝ × ℝ) :=
    Icc (HewittBernsteinTPD.basePlane.1 - 3 / 4) (HewittBernsteinTPD.basePlane.1 + 3 / 4) ×ˢ
    Icc (HewittBernsteinTPD.basePlane.2 - 3 / 4) (HewittBernsteinTPD.basePlane.2 + 3 / 4)
  let Elev : Set BernsteinTPDCorkscrew.Level := BernsteinTPDCorkscrew.toPlane ⁻¹' Eplane
  let E : Set BernsteinTPDCorkscrew.Space := BernsteinTPDCorkscrew.gluing.chart 0 '' Elev
  have hEcl : IsClosed E :=
    (BernsteinTPDCorkscrew.gluing.closedEmbedding_chart 0).isClosedMap _
      ((isClosed_Icc.prod isClosed_Icc).preimage BernsteinTPDCorkscrew.continuous_toPlane)
  have hQopen_sub_Qcl : Qopen ⊆ Qcl :=
    preimage_mono (prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self)
  have hQopen_pos : ∀ p ∈ Qopen, 0 < (BernsteinTPDCorkscrew.toPlane p).2 := fun p hp ↦ by
    cases isPos <;> simp only [Qopen, mem_preimage, mem_prod, mem_Ioo, c, d,
      Bool.false_eq_true, ↓reduceIte] at hp <;>
      linarith [HewittBernsteinTPD.one_lt_basePlane_snd]
  have hS_sub_U₀ : chartBase '' Qopen ⊆ U₀ := by
    rintro _ ⟨p, hp, rfl⟩
    have hpne : chartBase p ≠ ⟨HewittBernsteinTPD.basePt⟩ := fun h ↦ by
      have hc := congrArg (fun w : HewittBernsteinTPD.Space ↦
        (BernsteinTPDCorkscrew.toPlane w.toPoint.coord).1) h
      dsimp [chartBase, HewittBernsteinTPD.copy, DoubleJones.Data.chart,
        HewittBernsteinTPD.basePt] at hc
      rw [HewittBernsteinTPD.toPlane_baseLevel] at hc
      linarith [hp.1.1]
    refine ⟨⟨chartBase p, hpne⟩, hQsub ?_, rfl⟩
    cases isPos <;>
      simp only [Qopen, mem_preimage, mem_prod, mem_Ioo, a, b, c, d,
        Bool.false_eq_true, ↓reduceIte] at hp
    · exact ⟨p, ⟨⟨hp.1.1, by linarith [hp.1.2]⟩, ⟨by linarith [hp.2.1], hp.2.2⟩⟩, rfl⟩
    · exact ⟨p, ⟨⟨hp.1.1, by linarith [hp.1.2]⟩, ⟨hp.2.1, by linarith [hp.2.2]⟩⟩, rfl⟩
  let S (i : ℝ) : Set BernsteinTPDCorkscrew.Space :=
    if i = 0 then BernsteinTPDCorkscrew.gluing.chart 0 '' Qopen else ∅
  have hSo (i : ℝ) : IsOpen (S i) := by
    by_cases hi : i = 0
    · subst hi; simp only [S, ↓reduceIte]
      rw [BernsteinTPDCorkscrew.gluing.isOpen_iff]
      refine ⟨fun j ↦ ?_, fun h ↦ by (rcases h with ⟨_, _, hEq⟩; cases hEq),
        fun h ↦ by (rcases h with ⟨_, _, hEq⟩; cases hEq)⟩
      by_cases hj : j = 0
      · subst hj
        rw [preimage_image_eq Qopen
          (BernsteinTPDCorkscrew.gluing.closedEmbedding_chart 0).injective]
        exact (isOpen_Ioo.prod isOpen_Ioo).preimage BernsteinTPDCorkscrew.continuous_toPlane
      · have hpre : BernsteinTPDCorkscrew.gluing.chart j ⁻¹'
            (BernsteinTPDCorkscrew.gluing.chart 0 '' Qopen) = ∅ := by
          ext p
          simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro q hq hEq
          have h1 := DoubleJones.Space.point.inj hEq
          have hslot_q := BernsteinTPDCorkscrew.slot_of_pos_snd 0 (hQopen_pos q hq)
          have hslot_p := BernsteinTPDCorkscrew.slot_of_pos_snd j (h1.2 ▸ hQopen_pos q hq)
          exact hj (hslot_p.symm.trans (h1.1.symm.trans hslot_q))
        rw [hpre]; exact isOpen_empty
    · simp only [hi, ↓reduceIte, isOpen_empty, S]
  have hSnot (i : ℝ) (b : Bool) : HewittBernsteinTPD.tip b ∉ S i := by
    by_cases hi : i = 0
    · subst hi; simp only [S, ↓reduceIte]; rintro ⟨_, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S]
  choose T hTo hTmem hTnot hTdisj hTsub using
    fun i b ↦ splitTPD_exists_tails hU₀o hEcl (fun c ⟨_, _, h⟩ ↦ by cases c <;> cases h) i b
  have hTtip (i : ℝ) (b c : Bool) : HewittBernsteinTPD.tip c ∈ T i b ↔ c = b := by
    cases b <;> cases c
    · simp only [hTmem]
    · exact ⟨fun h ↦ (hTnot i false (subset_closure h)).elim, by simp⟩
    · exact ⟨fun h ↦ (hTnot i true (subset_closure h)).elim, by simp⟩
    · simp only [hTmem]
  have hTtip_cl (i : ℝ) (b c : Bool) : HewittBernsteinTPD.tip c ∈ closure (T i b) ↔ c = b := by
    cases b <;> cases c
    · simp only [subset_closure (hTmem i false)]
    · exact ⟨fun h ↦ (hTnot i false h).elim, by simp only [Bool.true_eq_false, IsEmpty.forall_iff]⟩
    · exact ⟨fun h ↦ (hTnot i true h).elim, by simp only [Bool.false_eq_true, IsEmpty.forall_iff]⟩
    · simp only [subset_closure (hTmem i true)]
  let O₀ : Set HewittBernsteinTPD.Space := HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S T
  let G : Set HewittBernsteinTPD.Space :=
    HewittBernsteinTPD.grow HewittBernsteinTPD.pairs S (fun i b ↦ closure (T i b))
  have hO₀o : IsOpen O₀ := HewittBernsteinTPD.isOpen_grow hSnot hTtip hSo hTo
  have hO₀G : O₀ ⊆ G :=
    HewittBernsteinTPD.grow_mono (fun _ ↦ Subset.rfl) (fun _ _ ↦ subset_closure)
  have hGU₀ : G ⊆ U₀ := by
    refine HewittBernsteinTPD.grow_subset (fun x hx ↦ ?_) (fun x b hanc ht ↦ ?_)
    · by_cases hi : x.toPoint.index = 0
      · simp only [S, hi, ↓reduceIte, HewittBernsteinTPD.ordinary] at hx
        rcases hx with ⟨p, hp, hEq⟩
        have hxEq : x = chartBase p := by
          apply HewittBernsteinTPD.Condensed.ext
          cases hpx : x.toPoint with
          | mk xi xl xc =>
            rw [hpx] at hi hEq; subst hi
            have h1 := DoubleJones.Space.point.inj hEq
            apply HewittBernsteinTPD.Point.ext
            · rfl
            · exact h1.1.symm
            · exact h1.2.symm
        exact hxEq ▸ hS_sub_U₀ ⟨p, hp, rfl⟩
      · simp only [hi, ↓reduceIte, mem_empty_iff_false, S] at hx
    · exact hTsub x.toPoint.index b hanc ht
  let F₀ : Set HewittBernsteinTPD.Space := (chartBase '' Qcl) ∪ G
  have hF₀cl : IsClosed F₀ :=
    splitTPD_isClosed_chartBase_union_grow
      ((isClosed_Icc.prod isClosed_Icc).preimage BernsteinTPDCorkscrew.continuous_toPlane)
      hQopen_sub_Qcl hTtip_cl
  let O : Set Space :=
    insert (if isPos then Space.posOrigin else Space.negOrigin)
      (Space.old '' (Subtype.val ⁻¹' O₀))
  have hO_old : Space.old ⁻¹' O = Subtype.val ⁻¹' O₀ := by
    ext x; cases isPos <;> simp [O]
  have hQhalf_sub_O₀ : (if isPos then quadPos (ε / 2) else quadNeg (ε / 2)) ⊆
      Subtype.val ⁻¹' O₀ := by
    rintro x hx
    have hx' : x.val ∈ chartBase '' Qopen := by
      cases isPos <;> exact hx
    rcases hx' with ⟨p, hp, hpx⟩
    change x.val ∈ O₀
    rw [← hpx]
    refine HewittBernsteinTPD.Reached.seed _ ?_
    simp only [S, ↓reduceIte, HewittBernsteinTPD.ordinary, chartBase, HewittBernsteinTPD.copy,
      DoubleJones.Data.chart]
    exact ⟨p, hp, rfl⟩
  have hOo : IsOpen O := by
    rw [isOpen_iff, hO_old]
    refine ⟨hO₀o.preimage continuous_subtypeVal, fun hpos ↦ ?_, fun hneg ↦ ?_⟩
    · cases isPos
      · simp only [Bool.false_eq_true, ↓reduceIte, mem_insert_iff, reduceCtorEq, mem_image,
          mem_preimage, and_false, exists_false, or_self, O] at hpos
      · exact ⟨ε / 2, half_pos hε, by linarith, hQhalf_sub_O₀⟩
    · cases isPos
      · exact ⟨ε / 2, half_pos hε, by linarith, hQhalf_sub_O₀⟩
      · simp only [↓reduceIte, mem_insert_iff, reduceCtorEq, mem_image, mem_preimage, and_false,
          exists_false, or_self, O] at hneg
  let F : Set Space :=
    insert (if isPos then Space.posOrigin else Space.negOrigin)
      (Space.old '' (Subtype.val ⁻¹' F₀))
  have hF_disj_other : (if isPos then quadNeg (1 / 2) else quadPos (1 / 2)) ⊆
      Subtype.val ⁻¹' F₀ᶜ := splitTPD_disj_other_quad hTtip_cl hTdisj
  have hFcl : IsClosed F := by
    rw [← isOpen_compl_iff, isOpen_iff]
    have hF_old : Space.old ⁻¹' Fᶜ = Subtype.val ⁻¹' F₀ᶜ := by
      ext x; cases isPos <;> simp [F]
    rw [hF_old]
    refine ⟨hF₀cl.isOpen_compl.preimage continuous_subtypeVal, fun hpos ↦ ?_, fun hneg ↦ ?_⟩
    · cases isPos
      · exact ⟨1 / 2, by norm_num, le_rfl, hF_disj_other⟩
      · simp only [↓reduceIte, mem_compl_iff, mem_insert_iff, mem_image, mem_preimage,
          reduceCtorEq, and_false, exists_false, or_false, not_true_eq_false, F] at hpos
    · cases isPos
      · simp only [Bool.false_eq_true, ↓reduceIte, mem_compl_iff, mem_insert_iff, mem_image,
          mem_preimage, reduceCtorEq, and_false, exists_false, or_false, not_true_eq_false,
          F] at hneg
      · exact ⟨1 / 2, by norm_num, le_rfl, hF_disj_other⟩
  have hOF : O ⊆ F := by
    rintro z (rfl | ⟨x, hx, rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr ⟨x, Or.inr (hO₀G hx), rfl⟩
  refine ⟨interior (closure O), isRegularOpen_interior_closure O,
    interior_maximal subset_closure hOo (Or.inl rfl), ?_⟩
  intro z hz
  have hzF : z ∈ F := (closure_minimal hOF hFcl) (interior_subset hz)
  rcases hzF with rfl | ⟨x, hxF₀, rfl⟩
  · exact hxU
  · rcases hxF₀ with ⟨p, hpQcl, hpx⟩ | hxG
    · by_cases hpQ : p ∈ Qopen
      · obtain ⟨w, hwU, hwx⟩ := hS_sub_U₀ ⟨p, hpQ, rfl⟩
        have hweq : w = x := Subtype.ext (hwx.trans hpx)
        exact hweq ▸ hwU
      · exact (splitTPD_semiregular_boundary hε hεle hTtip_cl hTdisj hpQcl hpQ hpx
          (interior_mono (closure_minimal hOF hFcl) hz)).elim
    · obtain ⟨w, hwU, hwx⟩ := hGU₀ hxG
      have hweq : w = x := Subtype.ext hwx
      exact hweq ▸ hwU

/-- `SplitOriginHewittBernsteinTPD.Space` is semiregular. -/
theorem splitTPD_semiregularSpace : SemiregularSpace Space := by
  rw [semiregularSpace_iff]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h ▸ isOpen_interior)
    fun x U hxU hUo ↦ ?_
  cases x with
  | posOrigin => exact splitTPD_semiregular_origin (isPos := true) hUo hxU
  | negOrigin => exact splitTPD_semiregular_origin (isPos := false) hUo hxU
  | old w =>
    let U₀ : Set HewittBernsteinTPD.Space := Subtype.val '' (Space.old ⁻¹' U)
    have hU₀o : IsOpen U₀ :=
      (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).isOpenMap _ (isOpen_iff.1 hUo).1
    have hwU₀ : w.val ∈ U₀ := ⟨w, hxU, rfl⟩
    obtain ⟨C, hCnhd, hCcl, hCU₀⟩ := exists_mem_nhds_isClosed_subset (hU₀o.mem_nhds hwU₀)
    obtain ⟨V, hVC, hVo, hwV⟩ := mem_nhds_iff.1 hCnhd
    let O : Set Space := Space.old '' (Subtype.val ⁻¹' V)
    have hOo : IsOpen O := isOpenEmbedding_old.isOpenMap _ (hVo.preimage continuous_subtypeVal)
    let F : Set Space := Space.old '' (Subtype.val ⁻¹' C)
    have hbaseC : (⟨HewittBernsteinTPD.basePt⟩ : HewittBernsteinTPD.Space) ∈ Cᶜ := fun h ↦ by
      obtain ⟨w', _, hw'⟩ := hCU₀ h
      exact w'.property hw'
    have hFcl : IsClosed F := by
      rw [← isOpen_compl_iff, isOpen_iff]
      have hpre : Space.old ⁻¹' Fᶜ = Subtype.val ⁻¹' Cᶜ := by ext z; simp only [ne_eq,
          preimage_compl, mem_compl_iff, mem_preimage, mem_image, Space.old.injEq, exists_eq_right,
          F]
      rw [hpre]
      -- Use continuity of the collapse map to get `quadPos ε` and `quadNeg ε` inside `Cᶜ`.
      let Upper : Set BernsteinTPDCorkscrew.Level :=
        {p | 0 < (BernsteinTPDCorkscrew.toPlane p).2}
      have hbaseU : HewittBernsteinTPD.baseLevel ∈ Upper := by
        change 0 < (BernsteinTPDCorkscrew.toPlane HewittBernsteinTPD.baseLevel).2
        rw [HewittBernsteinTPD.toPlane_baseLevel]
        linarith [HewittBernsteinTPD.one_lt_basePlane_snd]
      have hopen_sub : IsOpen ((Subtype.val : Upper → BernsteinTPDCorkscrew.Level) ⁻¹'
          (chartBase ⁻¹' Cᶜ)) :=
        (hCcl.isOpen_compl.preimage
          (HewittBernsteinTPD.closedEmbedding_chart 0 0).continuous).preimage continuous_subtypeVal
      rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.isOpen_iff] at hopen_sub
      obtain ⟨G, hGo, hGeq⟩ := hopen_sub
      have hbaseG : HewittBernsteinTPD.basePlane ∈ G := by
        have hchart : chartBase HewittBernsteinTPD.baseLevel = ⟨HewittBernsteinTPD.basePt⟩ := by
          apply HewittBernsteinTPD.Condensed.ext
          change (⟨0, BernsteinTPDCorkscrew.gluing.slot 0 HewittBernsteinTPD.baseLevel,
            HewittBernsteinTPD.baseLevel⟩ : HewittBernsteinTPD.Point) = HewittBernsteinTPD.basePt
          rw [BernsteinTPDCorkscrew.slot_of_pos_snd 0 hbaseU]; rfl
        have hmem : (⟨HewittBernsteinTPD.baseLevel, hbaseU⟩ : Upper) ∈
            (fun p : Upper ↦ BernsteinTPDCorkscrew.toPlane p.val) ⁻¹' G :=
          hGeq.symm ▸ (by simpa [hchart] using hbaseC)
        simpa only [mem_preimage, HewittBernsteinTPD.toPlane_baseLevel] using hmem
      obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.1 hGo _ hbaseG
      let ε : ℝ := min (ε₀ / 2) (1 / 2)
      refine ⟨hCcl.isOpen_compl.preimage continuous_subtypeVal,
        fun _ ↦ ⟨ε, lt_min (half_pos hε₀) (by norm_num), min_le_right _ _, ?_⟩,
        fun _ ↦ ⟨ε, lt_min (half_pos hε₀) (by norm_num), min_le_right _ _, ?_⟩⟩
      · rintro z ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hpz⟩
        have hε_lt : ε < ε₀ := (min_le_left _ _).trans_lt (half_lt_self hε₀)
        have hd : dist (BernsteinTPDCorkscrew.toPlane p) HewittBernsteinTPD.basePlane < ε₀ := by
          rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_of_pos (by linarith),
            abs_of_pos (by linarith)]
          exact ⟨by linarith, by linarith⟩
        have hp_pos : 0 < (BernsteinTPDCorkscrew.toPlane p).2 := by
          linarith [HewittBernsteinTPD.one_lt_basePlane_snd]
        have hmem : chartBase p ∈ Cᶜ := (Set.ext_iff.1 hGeq ⟨p, hp_pos⟩).1 (hball hd)
        change z.val ∈ Cᶜ; exact hpz ▸ hmem
      · rintro z ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hpz⟩
        have hε_lt : ε < ε₀ := (min_le_left _ _).trans_lt (half_lt_self hε₀)
        have hd : dist (BernsteinTPDCorkscrew.toPlane p) HewittBernsteinTPD.basePlane < ε₀ := by
          rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_of_pos (by linarith),
            abs_of_neg (by linarith)]
          exact ⟨by linarith, by linarith⟩
        have hp_pos : 0 < (BernsteinTPDCorkscrew.toPlane p).2 := by
          linarith [HewittBernsteinTPD.one_lt_basePlane_snd, min_le_right (ε₀ / 2) (1 / 2)]
        have hmem : chartBase p ∈ Cᶜ := (Set.ext_iff.1 hGeq ⟨p, hp_pos⟩).1 (hball hd)
        change z.val ∈ Cᶜ; exact hpz ▸ hmem
    have hOF : O ⊆ F := fun _ ⟨z, hz, hEq⟩ ↦ ⟨z, hVC hz, hEq⟩
    have hFU : F ⊆ U := by
      rintro _ ⟨z, hzC, rfl⟩
      obtain ⟨w', hw'U, hEq⟩ := hCU₀ hzC
      have : w' = z := Subtype.ext hEq
      exact this ▸ hw'U
    exact ⟨interior (closure O), isRegularOpen_interior_closure O,
      interior_maximal subset_closure hOo ⟨w, hwV, rfl⟩,
      interior_subset.trans ((closure_minimal hOF hFcl).trans hFU)⟩

end SplitOriginHewittBernsteinTPDClosures

/-! ## 10. `SplitOriginHewittCorkscrew` -/

section SplitOriginHewittCorkscrewClosures

open SplitOriginHewittCorkscrew

/-- `SplitOriginHewittCorkscrew.Space` has cardinality `𝔠`. -/
theorem splitCork_card : #Space = 𝔠 := by
  apply le_antisymm
  · let f : Space → Option (Option HewittCondensedBernsteinNiemytzki.Point) := fun z ↦
      match z with
      | .old x => some (some x.val.toPoint)
      | .posOrigin => some none
      | .negOrigin => none
    have hf : Injective f := fun a b h ↦ by
      cases a <;> cases b <;> simp only [f, Option.some.injEq, reduceCtorEq] at h
      · exact congrArg Space.old (Subtype.ext (HewittCondensedBernsteinNiemytzki.Condensed.ext h))
      · rfl
      · rfl
    calc #Space ≤ #(Option (Option HewittCondensedBernsteinNiemytzki.Point)) :=
          Cardinal.mk_le_of_injective hf
      _ = #HewittCondensedBernsteinNiemytzki.Point + 1 + 1 := by simp only [Cardinal.mk_option]
      _ = 𝔠 + 1 + 1 := by rw [HewittCondensedBernsteinNiemytzki.cardinal_point]
      _ = 𝔠 := by
          have h1 : (1 : Cardinal) ≤ 𝔠 :=
            Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum
          rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum h1,
            Cardinal.add_eq_left Cardinal.aleph0_le_continuum h1]
  · calc 𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #Space := Cardinal.mk_le_of_injective
          (f := fun r : ℝ ↦ Space.old ⟨⟨⟨1, 0, Niemytzki.axisPt r⟩⟩, fun h ↦ by
            have h1 : (1 : ℝ) = 0 :=
              congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.index) h
            norm_num at h1⟩)
          fun r s h ↦ by
            have hEq : (⟨⟨1, 0, Niemytzki.axisPt r⟩⟩ : HewittCondensedBernsteinNiemytzki.Space) =
                ⟨⟨1, 0, Niemytzki.axisPt s⟩⟩ := by cases h; rfl
            exact BernsteinNiemytzkiCorkscrew.axisPt_injective
              (congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.coord) hEq)

private theorem splitCork_chart1_ne_basePt (p : Niemytzki) :
    HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs 1
      (BernsteinNiemytzkiCorkscrew.gluing.chart 0 p) ≠
      ⟨HewittCondensedBernsteinNiemytzki.basePt⟩ := by
  intro h
  have h1 : (1 : ℝ) = 0 :=
    congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.index) h
  norm_num at h1

private def splitCorkChart1 : Niemytzki → SplitOriginHewittCorkscrew.Space :=
  fun p ↦ Space.old ⟨HewittCondensedBernsteinNiemytzki.copy
    HewittCondensedBernsteinNiemytzki.pairs 1 (BernsteinNiemytzkiCorkscrew.gluing.chart 0 p),
    splitCork_chart1_ne_basePt p⟩

private theorem isClosedEmbedding_splitCorkChart1 : IsClosedEmbedding splitCorkChart1 := by
  have hbase : IsClosedEmbedding (HewittCondensedBernsteinNiemytzki.copy
      HewittCondensedBernsteinNiemytzki.pairs 1 ∘
      BernsteinNiemytzkiCorkscrew.gluing.chart 0) :=
    HewittCondensedBernsteinNiemytzki.closedEmbedding_chart
      (attach := HewittCondensedBernsteinNiemytzki.pairs) 1 0
  let f : Niemytzki → Punctured :=
    fun p ↦ ⟨HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs 1
      (BernsteinNiemytzkiCorkscrew.gluing.chart 0 p), splitCork_chart1_ne_basePt p⟩
  have hf_emb : Topology.IsEmbedding f := by
    refine ⟨⟨?_⟩, fun _ _ h ↦ hbase.injective (congrArg Subtype.val h)⟩
    change _ = induced f (induced Subtype.val _)
    rw [induced_compose]
    exact hbase.isEmbedding.isInducing.eq_induced
  have hf_cl : IsClosed (range f) := by
    have hpre : range f = Subtype.val ⁻¹'
        range (HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs 1 ∘
          BernsteinNiemytzkiCorkscrew.gluing.chart 0) := by
      ext ⟨z, hz⟩; simp only [ne_eq, mem_range, Subtype.mk.injEq, mem_preimage, comp_apply, f]
    rw [hpre]
    exact hbase.isClosed_range.preimage continuous_subtypeVal
  have hemb : Topology.IsEmbedding splitCorkChart1 := isOpenEmbedding_old.isEmbedding.comp hf_emb
  refine ⟨hemb, ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, ?_, ?_⟩
  · have hpre : Space.old ⁻¹' (range splitCorkChart1)ᶜ = (range f)ᶜ := by
      ext x; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_range, splitCorkChart1,
          ne_eq, Space.old.injEq, not_exists, f]
    rw [hpre]; exact hf_cl.isOpen_compl
  · intro _
    refine ⟨1 / 2, by norm_num, le_rfl, ?_⟩
    rintro x ⟨p, _, hpx⟩ ⟨q, hq⟩
    have hEq : x.val = HewittCondensedBernsteinNiemytzki.copy
        HewittCondensedBernsteinNiemytzki.pairs 1
        (BernsteinNiemytzkiCorkscrew.gluing.chart 0 q) := by cases hq; rfl
    have h0 : (0 : ℝ) = 1 :=
      congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.index) (hpx.trans hEq)
    norm_num at h0
  · intro _
    refine ⟨1 / 2, by norm_num, le_rfl, ?_⟩
    rintro x ⟨p, _, hpx⟩ ⟨q, hq⟩
    have hEq : x.val = HewittCondensedBernsteinNiemytzki.copy
        HewittCondensedBernsteinNiemytzki.pairs 1
        (BernsteinNiemytzkiCorkscrew.gluing.chart 0 q) := by cases hq; rfl
    have h0 : (0 : ℝ) = 1 :=
      congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.index) (hpx.trans hEq)
    norm_num at h0

/-- `SplitOriginHewittCorkscrew.Space` is not metacompact. -/
theorem splitCork_not_metacompactSpace : ¬MetacompactSpace Space := fun _ ↦
  niemytzki_not_metacompactSpace isClosedEmbedding_splitCorkChart1.metacompactSpace

/-- `SplitOriginHewittCorkscrew.Space` is not countably paracompact. -/
theorem splitCork_not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := fun _ ↦
  Niemytzki.not_countablyParacompactSpace
    isClosedEmbedding_splitCorkChart1.countablyParacompactSpace

/-- `SplitOriginHewittCorkscrew.Space` is not Lindelöf. -/
theorem splitCork_not_lindelofSpace : ¬LindelofSpace Space :=
  isClosedEmbedding_not_lindelof isClosedEmbedding_splitCorkChart1 niemytzki_not_lindelofSpace

/-- `SplitOriginHewittCorkscrew.Space` is not limit point compact. -/
theorem splitCork_not_limitPointCompactSpace :
    ¬∀ s : Set Space, s.Infinite → ∃ x : Space, AccPt x (𝓟 s) :=
  isClosedEmbedding_not_limitPointCompact isClosedEmbedding_splitCorkChart1
    niemytzki_not_limitPointCompactSpace

/-- `SplitOriginHewittCorkscrew.Space` fails the countable chain condition. -/
theorem splitCork_not_ccc :
    ¬∀ S : Set (Set Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro hccc
  let B₀ : Set Niemytzki := {p | 1 < p.toPlane.2}
  have hB₀o : IsOpen B₀ := isOpen_lt continuous_const
    (continuous_snd.comp Niemytzki.continuous_toPlane)
  let S₀ (r i : ℝ) : Set BernsteinNiemytzkiCorkscrew.Space :=
    if i = r then BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' B₀ else ∅
  let T (_ : ℝ) (b : Bool) : Set BernsteinNiemytzkiCorkscrew.Space :=
    if b then djPosEnd BernsteinNiemytzkiCorkscrew.gluing
    else djNegEnd BernsteinNiemytzkiCorkscrew.gluing
  have hSo (r i : ℝ) : IsOpen (S₀ r i) := by
    by_cases hi : i = r
    · subst hi; simp only [S₀, ↓reduceIte]
      rw [BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff]
      refine ⟨fun j ↦ ?_, fun h ↦ by (rcases h with ⟨_, _, hEq⟩; cases hEq),
        fun h ↦ by (rcases h with ⟨_, _, hEq⟩; cases hEq)⟩
      by_cases hj : j = 0
      · subst hj
        rwa [preimage_image_eq B₀
          (BernsteinNiemytzkiCorkscrew.gluing.closedEmbedding_chart 0).injective]
      · have hpre : BernsteinNiemytzkiCorkscrew.gluing.chart j ⁻¹'
            (BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' B₀) = ∅ := by
          ext p
          simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro q hq hEq
          have h1 := DoubleJones.Space.point.inj hEq
          have hq' : 1 < q.toPlane.2 := hq
          have hslot_q : BernsteinNiemytzkiCorkscrew.gluing.slot 0 q = 0 :=
            HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by linarith)
          have hslot_p : BernsteinNiemytzkiCorkscrew.gluing.slot j p = j :=
            HewittCondensedBernsteinNiemytzki.slot_of_pos_snd j (by rw [← h1.2]; linarith)
          exact hj (hslot_p.symm.trans (h1.1.symm.trans hslot_q))
        rw [hpre]; exact isOpen_empty
    · simp only [hi, ↓reduceIte, isOpen_empty, S₀]
  have hSnot (r i : ℝ) (b : Bool) : HewittCondensedBernsteinNiemytzki.tip b ∉ S₀ r i := by
    by_cases hi : i = r
    · subst hi; simp only [S₀, ↓reduceIte]; rintro ⟨_, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S₀]
  have hTo (i : ℝ) (b : Bool) : IsOpen (T i b) := by
    cases b <;> simp [T, isOpen_djNegEnd, isOpen_djPosEnd]
  have hTtip (i : ℝ) (b c : Bool) :
      HewittCondensedBernsteinNiemytzki.tip c ∈ T i b ↔ c = b := by
    cases b <;> cases c <;>
      simp [T, HewittCondensedBernsteinNiemytzki.tip, djNegEnd, djPosEnd]
  let U (r : {r : ℝ // r ≠ 0}) : Set Space :=
    Space.old '' (Subtype.val ⁻¹' HewittCondensedBernsteinNiemytzki.grow
      HewittCondensedBernsteinNiemytzki.pairs (S₀ r.val) T)
  have hUo (r : {r : ℝ // r ≠ 0}) : IsOpen (U r) :=
    isOpenEmbedding_old.isOpenMap _
      ((HewittCondensedBernsteinNiemytzki.isOpen_grow (hSnot r.val) hTtip (hSo r.val) hTo).preimage
        continuous_subtypeVal)
  let baseN : Niemytzki := Niemytzki.ofPlane (0, 2)
  have hUne (r : {r : ℝ // r ≠ 0}) : (U r).Nonempty := by
    have hne : (⟨⟨r.val, 0, baseN⟩⟩ : HewittCondensedBernsteinNiemytzki.Space) ≠
        ⟨HewittCondensedBernsteinNiemytzki.basePt⟩ :=
      fun h ↦ r.property
        (congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.index) h)
    refine ⟨Space.old ⟨⟨⟨r.val, 0, baseN⟩⟩, hne⟩, ⟨⟨⟨r.val, 0, baseN⟩⟩, hne⟩,
      HewittCondensedBernsteinNiemytzki.Reached.seed _ ?_, rfl⟩
    simp only [S₀, ↓reduceIte, HewittCondensedBernsteinNiemytzki.ordinary]
    refine ⟨baseN, by
      change 1 < (Niemytzki.ofPlane (0, 2)).toPlane.2
      rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num, ?_⟩
    change DoubleJones.Space.point (BernsteinNiemytzkiCorkscrew.gluing.slot 0 baseN) baseN =
      DoubleJones.Space.point 0 baseN
    rw [HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by
      rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num)]
  have hUdisj : Pairwise fun r₁ r₂ ↦ Disjoint (U r₁) (U r₂) := by
    have haux : ∀ {r₁ r₂ : ℝ} {x : HewittCondensedBernsteinNiemytzki.Space},
        HewittCondensedBernsteinNiemytzki.Reached
          HewittCondensedBernsteinNiemytzki.pairs (S₀ r₁) T x →
        HewittCondensedBernsteinNiemytzki.Reached
          HewittCondensedBernsteinNiemytzki.pairs (S₀ r₂) T x → r₁ = r₂ := by
      intro r₁ r₂ x h₁
      induction h₁ with
      | seed x hx =>
        intro h₂
        cases h₂ with
        | seed _ hx₂ =>
          by_cases h1 : x.toPoint.index = r₁
          · by_cases h2 : x.toPoint.index = r₂
            · exact h1.symm.trans h2
            · simp only [h2, ↓reduceIte, mem_empty_iff_false, S₀] at hx₂
          · simp only [h1, ↓reduceIte, mem_empty_iff_false, S₀] at hx
        | child _ b _ ht =>
          have h0 : x.toPoint.level = 0 := by
            by_cases h1 : x.toPoint.index = r₁
            · simp only [S₀, h1, ↓reduceIte] at hx
              rcases hx with ⟨q, hq, hEq⟩
              have hq' : 1 < q.toPlane.2 := hq
              have hslot := HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by linarith)
              exact (DoubleJones.Space.point.inj hEq).1.symm.trans hslot
            · simp only [h1, ↓reduceIte, mem_empty_iff_false, S₀] at hx
          cases b <;> simp only [T, HewittCondensedBernsteinNiemytzki.ordinary, djNegEnd, djPosEnd,
            mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht <;> omega
      | child x b hp ht ih =>
        intro h₂
        cases h₂ with
        | seed _ hx₂ =>
          have h0 : x.toPoint.level = 0 := by
            by_cases h2 : x.toPoint.index = r₂
            · simp only [S₀, h2, ↓reduceIte] at hx₂
              rcases hx₂ with ⟨q, hq, hEq⟩
              have hq' : 1 < q.toPlane.2 := hq
              have hslot := HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by linarith)
              exact (DoubleJones.Space.point.inj hEq).1.symm.trans hslot
            · simp only [h2, ↓reduceIte, mem_empty_iff_false, S₀] at hx₂
          cases b <;> simp only [T, HewittCondensedBernsteinNiemytzki.ordinary, djNegEnd, djPosEnd,
            mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht <;> omega
        | child _ b' hp' ht' =>
          have hbb' : b = b' := by
            cases b <;> cases b' <;> simp only [T, HewittCondensedBernsteinNiemytzki.ordinary,
              djNegEnd, djPosEnd, mem_ofPred_eq, Bool.false_eq_true, ↓reduceIte] at ht ht' <;>
              first | rfl | omega
          subst hbb'
          exact ih hp'
    intro r₁ r₂ hne
    rw [disjoint_left]
    rintro _ ⟨x, hx₁, rfl⟩ ⟨y, hy₂, hxy⟩
    cases hxy
    exact hne (Subtype.ext (haux hx₁ hy₂))
  have hUinj : Injective U := fun r₁ r₂ hEq ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hUne r₁
    exact disjoint_left.1 (hUdisj hne) hx (hEq ▸ hx)
  have hcnt : (range U).Countable := hccc (range U)
    (by rintro _ ⟨r, rfl⟩; exact ⟨hUo r, hUne r⟩)
    (by rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne; exact hUdisj fun h ↦ hne (congrArg U h))
  have hsubcnt : ({r : ℝ | r ≠ 0}).Countable := by
    have h1 : Countable {r : ℝ // r ≠ 0} :=
      countable_univ_iff.1 ((hcnt.preimage hUinj).mono
        (show (univ : Set {r : ℝ // r ≠ 0}) ⊆ U ⁻¹' range U from fun r _ ↦ mem_range_self r))
    exact countable_coe_iff.1 h1
  exact not_countable_real (countable_univ_iff.1 ((hsubcnt.union (countable_singleton (0 : ℝ))).mono
    fun r _ ↦ by
      by_cases h : r = 0
      · exact Or.inr h
      · exact Or.inl h))

private theorem splitCork_no_isolated (x : Space) : ¬IsOpen ({x} : Set Space) := by
  intro hxo
  have hconn := stronglyConnectedSpace.preconnectedSpace
  have hcl : IsClosed ({x} : Set Space) := t2Space.t1Space.t1 x
  have huniv : ({x} : Set Space) = univ :=
    (isClopen_iff.1 ⟨hcl, hxo⟩).resolve_left (singleton_nonempty x).ne_empty
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.1 (huniv.symm ▸ mem_univ y))

/-- `SplitOriginHewittCorkscrew.Space` has no countable dispersion set. -/
theorem splitCork_not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space := by
  have : T1Space Space := t2Space.t1Space
  have : LocallyPathConnectedSpace Space := locallyPathConnectedSpace
  have : LocallyConnectedSpace Space := inferInstance
  exact not_hasCountableDispersionSet_of_locallyConnected_not_ccc
    splitCork_no_isolated splitCork_not_ccc

/-- `SplitOriginHewittCorkscrew.Space` is first category (not second category). -/
theorem splitCork_not_secondCategory : ¬¬IsMeagre (univ : Set Space) := by
  rw [not_not, isMeagre_iff_countable_union_isNowhereDense]
  let B (n : ℤ) : Set Space :=
    {Space.posOrigin, Space.negOrigin} ∪
      Space.old '' (Subtype.val ⁻¹' range (HewittCondensedBernsteinNiemytzki.bandMap
        HewittCondensedBernsteinNiemytzki.pairs n))
  refine ⟨range B, ?_, countable_range _, ?_⟩
  · rintro _ ⟨n, rfl⟩
    have hBcl : IsClosed (B n) := by
      rw [← isOpen_compl_iff]
      have hEq : (B n)ᶜ = Space.old ''
          (Subtype.val ⁻¹' (range (HewittCondensedBernsteinNiemytzki.bandMap
            HewittCondensedBernsteinNiemytzki.pairs n))ᶜ) := by
        ext z; cases z <;> simp [B]
      rw [hEq]
      exact isOpenEmbedding_old.isOpenMap _
        ((HewittCondensedBernsteinNiemytzki.closedEmbedding_bandMap
          (attach := HewittCondensedBernsteinNiemytzki.pairs) n).isClosed_range.isOpen_compl
            |>.preimage continuous_subtypeVal)
    rw [IsNowhereDense, hBcl.closure_eq]
    apply eq_empty_of_forall_notMem
    intro z hz
    have hne_old : (Space.old ⁻¹' interior (B n)).Nonempty := by
      cases z with
      | old x => exact ⟨x, hz⟩
      | posOrigin =>
        obtain ⟨ε, hε, _, hsub⟩ := (isOpen_iff.1 isOpen_interior).2.1 hz
        let p : Niemytzki := Niemytzki.ofPlane (ε / 2, 2 + ε / 2)
        have hpne : chartBase p ≠ ⟨HewittCondensedBernsteinNiemytzki.basePt⟩ := fun h ↦ by
          have hc := congrArg (fun w : HewittCondensedBernsteinNiemytzki.Space ↦
            w.toPoint.coord.toPlane.1) h
          dsimp [chartBase, HewittCondensedBernsteinNiemytzki.copy, DoubleJones.Data.chart,
            HewittCondensedBernsteinNiemytzki.basePt, p] at hc
          rw [Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 + ε / 2)) (by linarith),
            Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)] at hc
          linarith
        exact ⟨⟨chartBase p, hpne⟩, hsub ⟨p, by
          dsimp only [quadPosNiem, mem_ofPred_eq, p]
          rw [Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 + ε / 2)) (by linarith)]
          exact ⟨by linarith, by linarith, by linarith, by linarith⟩, rfl⟩⟩
      | negOrigin =>
        obtain ⟨ε, hε, hle, hsub⟩ := (isOpen_iff.1 isOpen_interior).2.2 hz
        let p : Niemytzki := Niemytzki.ofPlane (ε / 2, 2 - ε / 2)
        have hpne : chartBase p ≠ ⟨HewittCondensedBernsteinNiemytzki.basePt⟩ := fun h ↦ by
          have hc := congrArg (fun w : HewittCondensedBernsteinNiemytzki.Space ↦
            w.toPoint.coord.toPlane.1) h
          dsimp [chartBase, HewittCondensedBernsteinNiemytzki.copy, DoubleJones.Data.chart,
            HewittCondensedBernsteinNiemytzki.basePt, p] at hc
          rw [Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 - ε / 2)) (by linarith),
            Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)] at hc
          linarith
        exact ⟨⟨chartBase p, hpne⟩, hsub ⟨p, by
          dsimp only [quadNegNiem, mem_ofPred_eq, p]
          rw [Niemytzki.toPlane_ofPlane (q := (ε / 2, 2 - ε / 2)) (by linarith)]
          exact ⟨by linarith, by linarith, by linarith, by linarith⟩, rfl⟩⟩
    obtain ⟨y, hyV⟩ := hne_old
    let V : Set HewittCondensedBernsteinNiemytzki.Space :=
      Subtype.val '' (Space.old ⁻¹' interior (B n))
    have hVo : IsOpen V :=
      (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).isOpenMap _
        (isOpen_iff.1 isOpen_interior).1
    have hyV' : y.val ∈ V := ⟨y, hyV, rfl⟩
    let i : ℝ := HewittCondensedBernsteinNiemytzki.pairs.symm (y.val.toPoint, y.val.toPoint)
    have hi : HewittCondensedBernsteinNiemytzki.pairs i = (y.val.toPoint, y.val.toPoint) := by
      simp only [ne_eq, Equiv.apply_symm_apply, i]
    have hnegV : DoubleJones.Space.neg ∈
        HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs i ⁻¹' V := by
      change HewittCondensedBernsteinNiemytzki.copy
        HewittCondensedBernsteinNiemytzki.pairs i .neg ∈ V
      have hEq' : HewittCondensedBernsteinNiemytzki.copy
          HewittCondensedBernsteinNiemytzki.pairs i .neg = y.val := by
        apply HewittCondensedBernsteinNiemytzki.Condensed.ext
        simp only [HewittCondensedBernsteinNiemytzki.copy, hi, ne_eq]
      rwa [hEq']
    obtain ⟨M, hM⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
      (HewittCondensedBernsteinNiemytzki.isOpen_iff.1 hVo i)).2.1 hnegV
    let m : ℤ := min M (min (2 * n - 10) (-2 * n - 10))
    let p₀ := Niemytzki.axisPt 0
    obtain ⟨w, hwB, hwEq⟩ := hM m (min_le_left _ _) p₀
    have hw_in : Space.old w ∈ B n := interior_subset hwB
    rcases hw_in with (h | h) | ⟨w', ⟨⟨j, q⟩, hband⟩, hww'⟩
    · cases h
    · cases h
    · cases hww'
      have hslot := congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.level)
        (hband.trans hwEq)
      simp only [HewittCondensedBernsteinNiemytzki.bandMap,
        HewittCondensedBernsteinNiemytzki.copy, DoubleJones.Data.chart] at hslot
      have hm1 : m ≤ 2 * n - 10 := (min_le_right _ _).trans (min_le_left _ _)
      have hm2 : m ≤ -2 * n - 10 := (min_le_right _ _).trans (min_le_right _ _)
      have hslot_m : BernsteinNiemytzkiCorkscrew.gluing.slot m p₀ ≤ m / 2 + 1 := by
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      have hslot_n : min n (-n) - 1 ≤ BernsteinNiemytzkiCorkscrew.gluing.slot n q := by
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      omega
  · intro z _
    cases z with
    | posOrigin => exact mem_sUnion.2 ⟨B 0, ⟨0, rfl⟩, Or.inl (Or.inl rfl)⟩
    | negOrigin => exact mem_sUnion.2 ⟨B 0, ⟨0, rfl⟩, Or.inl (Or.inr rfl)⟩
    | old x =>
      have hx := HewittCondensedBernsteinNiemytzki.iUnion_band
        (attach := HewittCondensedBernsteinNiemytzki.pairs)
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hx.symm ▸ mem_univ x.val)
      exact mem_sUnion.2 ⟨B n, ⟨n, rfl⟩, Or.inr ⟨x, hn, rfl⟩⟩

/-- `SplitOriginHewittCorkscrew.Space` is sequential. -/
theorem splitCork_sequentialSpace : SequentialSpace Space := by
  have hseqBase : SequentialSpace HewittCondensedBernsteinNiemytzki.Space :=
    sequentialSpace_hewittCork
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨?_, ?_, ?_⟩
  · rw [preimage_compl, isOpen_compl_iff]
    let G : Set HewittCondensedBernsteinNiemytzki.Space :=
      insert ⟨HewittCondensedBernsteinNiemytzki.basePt⟩ (Subtype.val '' (Space.old ⁻¹' F))
    have hGcl : IsClosed G := by
      refine IsSeqClosed.isClosed fun u x hu hlim ↦ ?_
      by_cases hx : x = ⟨HewittCondensedBernsteinNiemytzki.basePt⟩
      · exact Or.inl hx
      · have hopen : IsOpen ({y : HewittCondensedBernsteinNiemytzki.Space |
            y ≠ ⟨HewittCondensedBernsteinNiemytzki.basePt⟩}) := isOpen_compl_singleton
        obtain ⟨N, hN⟩ := eventually_atTop.1 (hlim (hopen.mem_nhds hx))
        let v : ℕ → Punctured := fun k ↦ ⟨u (k + N), hN (k + N) (Nat.le_add_left N k)⟩
        have hvF : ∀ k, Space.old (v k) ∈ F := fun k ↦ by
          rcases hu (k + N) with h | ⟨w, hwF, hwu⟩
          · exact (hN (k + N) (Nat.le_add_left N k) h).elim
          · have hvw : v k = w := Subtype.ext hwu.symm
            exact hvw ▸ hwF
        have hvlim : Tendsto (Space.old ∘ v) atTop (𝓝 (Space.old ⟨x, hx⟩)) := by
          refine isOpenEmbedding_old.continuous.continuousAt.tendsto.comp ?_
          rw [tendsto_subtype_rng]
          exact hlim.comp (tendsto_add_atTop_nat N)
        exact Or.inr ⟨⟨x, hx⟩, hF hvF hvlim, rfl⟩
    have hpre : Space.old ⁻¹' F = Subtype.val ⁻¹' G := by
      ext x
      simp only [mem_preimage, G, mem_insert_iff, mem_image]
      exact ⟨fun h ↦ Or.inr ⟨x, h, rfl⟩,
        fun h ↦ h.elim (fun h0 ↦ (x.property h0).elim) fun ⟨w, hw, hEq⟩ ↦
          (Subtype.ext hEq) ▸ hw⟩
    rw [hpre]
    exact hGcl.preimage continuous_subtypeVal
  · intro hpos
    by_contra hno
    push Not at hno
    have hex : ∀ n : ℕ, ∃ x : Punctured, x ∈ quadPos (1 / ((n : ℝ) + 2)) ∧ Space.old x ∈ F :=
      fun n ↦ by
        have h1 : ¬(quadPos (1 / ((n : ℝ) + 2)) ⊆ Space.old ⁻¹' Fᶜ) :=
          hno (1 / ((n : ℝ) + 2)) (by positivity) (by
            rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith)
        rw [not_subset] at h1
        obtain ⟨x, hx1, hx2⟩ := h1
        exact ⟨x, hx1, not_not.1 hx2⟩
    choose x hxQ hxF using hex
    have hlim : Tendsto (Space.old ∘ x) atTop (𝓝 Space.posOrigin) := by
      rw [tendsto_nhds]
      intro U hUo hposU
      obtain ⟨ε, hε, _, hsub⟩ := (isOpen_iff.1 hUo).2.1 hposU
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      filter_upwards [eventually_ge_atTop N] with n hn
      have hle : (1 : ℝ) / ((n : ℝ) + 2) ≤ ε := by
        have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn
        exact (one_div_le_one_div_of_le (by positivity) (by linarith)).trans hN.le
      have hxQ' : x n ∈ quadPos ε := by
        rcases hxQ n with ⟨p, ⟨h1, h2, h3, h4⟩, hp⟩
        exact ⟨p, ⟨h1, h2.trans_le hle, h3, h4.trans_le (by linarith)⟩, hp⟩
      exact hsub hxQ'
    exact hpos (hF hxF hlim)
  · intro hneg
    by_contra hno
    push Not at hno
    have hex : ∀ n : ℕ, ∃ x : Punctured, x ∈ quadNeg (1 / ((n : ℝ) + 2)) ∧ Space.old x ∈ F :=
      fun n ↦ by
        have h1 : ¬(quadNeg (1 / ((n : ℝ) + 2)) ⊆ Space.old ⁻¹' Fᶜ) :=
          hno (1 / ((n : ℝ) + 2)) (by positivity) (by
            rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith)
        rw [not_subset] at h1
        obtain ⟨x, hx1, hx2⟩ := h1
        exact ⟨x, hx1, not_not.1 hx2⟩
    choose x hxQ hxF using hex
    have hlim : Tendsto (Space.old ∘ x) atTop (𝓝 Space.negOrigin) := by
      rw [tendsto_nhds]
      intro U hUo hnegU
      obtain ⟨ε, hε, _, hsub⟩ := (isOpen_iff.1 hUo).2.2 hnegU
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      filter_upwards [eventually_ge_atTop N] with n hn
      have hle : (1 : ℝ) / ((n : ℝ) + 2) ≤ ε := by
        have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn
        exact (one_div_le_one_div_of_le (by positivity) (by linarith)).trans hN.le
      have hxQ' : x n ∈ quadNeg ε := by
        rcases hxQ n with ⟨p, ⟨h1, h2, h3, h4⟩, hp⟩
        exact ⟨p, ⟨h1, h2.trans_le hle, by linarith, h4⟩, hp⟩
      exact hsub hxQ'
    exact hneg (hF hxF hlim)

private theorem splitCork_exists_quads {U₀ : Set HewittCondensedBernsteinNiemytzki.Space}
    (hU₀ : IsOpen U₀) (hbase : (⟨HewittCondensedBernsteinNiemytzki.basePt⟩ :
      HewittCondensedBernsteinNiemytzki.Space) ∈ U₀) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧
      quadPos ε ⊆ Subtype.val ⁻¹' U₀ ∧ quadNeg ε ⊆ Subtype.val ⁻¹' U₀ := by
  have hchart : chartBase (Niemytzki.ofPlane (0, 2)) =
      ⟨HewittCondensedBernsteinNiemytzki.basePt⟩ := by
    apply HewittCondensedBernsteinNiemytzki.Condensed.ext
    change (⟨0, BernsteinNiemytzkiCorkscrew.gluing.slot 0 (Niemytzki.ofPlane (0, 2)),
      Niemytzki.ofPlane (0, 2)⟩ : HewittCondensedBernsteinNiemytzki.Point) =
      HewittCondensedBernsteinNiemytzki.basePt
    rw [HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (by
      rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num)]
    rfl
  have hopen : IsOpen (chartBase ⁻¹' U₀) :=
    hU₀.preimage (HewittCondensedBernsteinNiemytzki.closedEmbedding_chart 0 0).continuous
  have hnhds : Niemytzki.ofPlane ⁻¹' (chartBase ⁻¹' U₀) ∈ 𝓝 ((0 : ℝ), (2 : ℝ)) :=
    (Niemytzki.continuousAt_ofPlane (by norm_num)).preimage_mem_nhds
      (hopen.mem_nhds (by rwa [mem_preimage, hchart]))
  obtain ⟨ε₀, hε₀, hball⟩ := Metric.mem_nhds_iff.1 hnhds
  let ε : ℝ := min (ε₀ / 2) (1 / 2)
  have hε_lt : ε < ε₀ := (min_le_left _ _).trans_lt (half_lt_self hε₀)
  refine ⟨ε, lt_min (half_pos hε₀) (by norm_num), min_le_right _ _, ?_, ?_⟩
  · rintro w ⟨p, ⟨h1, h2, h3, h4⟩, hpw⟩
    have hmem : p.toPlane ∈ Metric.ball ((0 : ℝ), (2 : ℝ)) ε₀ := by
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, sub_zero,
        abs_of_pos h1, abs_of_pos (by linarith)]
      exact ⟨by linarith, by linarith⟩
    have hof : Niemytzki.ofPlane p.toPlane = p := Niemytzki.ofPlane_toPlane p
    have hU : chartBase p ∈ U₀ := by simpa only [mem_preimage, hof] using hball hmem
    change w.val ∈ U₀; exact hpw ▸ hU
  · rintro w ⟨p, ⟨h1, h2, h3, h4⟩, hpw⟩
    have hmem : p.toPlane ∈ Metric.ball ((0 : ℝ), (2 : ℝ)) ε₀ := by
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, sub_zero,
        abs_of_pos h1, abs_of_neg (by linarith)]
      exact ⟨by linarith, by linarith⟩
    have hof : Niemytzki.ofPlane p.toPlane = p := Niemytzki.ofPlane_toPlane p
    have hU : chartBase p ∈ U₀ := by simpa only [mem_preimage, hof] using hball hmem
    change w.val ∈ U₀; exact hpw ▸ hU

/-- `SplitOriginHewittCorkscrew.Space` is not Fréchet–Urysohn. -/
theorem splitCork_not_frechetUrysohnSpace : ¬FrechetUrysohnSpace Space := by
  let toBase : Space → HewittCondensedBernsteinNiemytzki.Space := fun z ↦
    match z with
    | .old x => x.val
    | .posOrigin => ⟨HewittCondensedBernsteinNiemytzki.basePt⟩
    | .negOrigin => ⟨HewittCondensedBernsteinNiemytzki.basePt⟩
  have htb : Continuous toBase := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_iff]
    refine ⟨hUo.preimage continuous_subtypeVal, fun hpos ↦ ?_, fun hneg ↦ ?_⟩
    · obtain ⟨ε, hε, hle, hq, _⟩ := splitCork_exists_quads hUo hpos
      exact ⟨ε, hε, hle, hq⟩
    · obtain ⟨ε, hε, hle, _, hq⟩ := splitCork_exists_quads hUo hneg
      exact ⟨ε, hε, hle, hq⟩
  let pPt : HewittCondensedBernsteinNiemytzki.Point := ⟨1, 0, Niemytzki.axisPt 0⟩
  have hpne : (⟨pPt⟩ : HewittCondensedBernsteinNiemytzki.Space) ≠
      ⟨HewittCondensedBernsteinNiemytzki.basePt⟩ := fun h ↦ by
    have h1 : (1 : ℝ) = 0 :=
      congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.index) h
    norm_num at h1
  let i₀ : ℝ := HewittCondensedBernsteinNiemytzki.pairs.symm (pPt, pPt)
  have hi₀ : HewittCondensedBernsteinNiemytzki.pairs i₀ = (pPt, pPt) := by simp only [
      Equiv.apply_symm_apply, i₀]
  let qPt (m : ℕ) : HewittCondensedBernsteinNiemytzki.Point :=
    ⟨i₀, BernsteinNiemytzkiCorkscrew.gluing.slot (-(2 * (m : ℤ) + 4))
      (Niemytzki.axisPt 0), Niemytzki.axisPt 0⟩
  have hqPt_inj : Injective qPt := fun a b h ↦ by
    have hlev := congrArg HewittCondensedBernsteinNiemytzki.Point.level h
    dsimp [qPt] at hlev; unfold DoubleJones.Data.slot at hlev; split_ifs at hlev <;> omega
  let j (m : ℕ) : ℝ := HewittCondensedBernsteinNiemytzki.pairs.symm (qPt m, qPt m)
  have hj_inj : Injective j := fun a b h ↦
    hqPt_inj (Prod.mk.inj (HewittCondensedBernsteinNiemytzki.pairs.symm.injective h)).1
  have hj (m : ℕ) : HewittCondensedBernsteinNiemytzki.pairs (j m) = (qPt m, qPt m) := by simp only [
      Equiv.apply_symm_apply, j]
  let rPt (m n : ℕ) : HewittCondensedBernsteinNiemytzki.Point :=
    ⟨j m, BernsteinNiemytzkiCorkscrew.gluing.slot (-(2 * (n : ℤ) + 4))
      (Niemytzki.axisPt 0), Niemytzki.axisPt 0⟩
  have hrne (m n : ℕ) : (⟨rPt m n⟩ : HewittCondensedBernsteinNiemytzki.Space) ≠
      ⟨HewittCondensedBernsteinNiemytzki.basePt⟩ := fun h ↦ by
    have hlev := congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.level) h
    dsimp only [HewittCondensedBernsteinNiemytzki.basePt, rPt] at hlev
    unfold DoubleJones.Data.slot at hlev; split_ifs at hlev <;> omega
  refine not_frechetUrysohnSpace_hewittCork_core toBase htb
    (Space.old ⟨⟨pPt⟩, hpne⟩) pPt rfl rfl i₀ j hj_inj
    (fun m n ↦ Space.old ⟨⟨rPt m n⟩, hrne m n⟩) hj (fun _ _ ↦ rfl) ?_
  rw [mem_closure_iff]
  intro U hUo hpU
  let V : Set HewittCondensedBernsteinNiemytzki.Space := Subtype.val '' (Space.old ⁻¹' U)
  have hVo : IsOpen V :=
    (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).isOpenMap _ (isOpen_iff.1 hUo).1
  have hpV : (⟨pPt⟩ : HewittCondensedBernsteinNiemytzki.Space) ∈ V := ⟨⟨⟨pPt⟩, hpne⟩, hpU, rfl⟩
  have hneg_i₀ :
      DoubleJones.Space.neg ∈
        HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs i₀ ⁻¹' V :=
    by
      change HewittCondensedBernsteinNiemytzki.copy
        HewittCondensedBernsteinNiemytzki.pairs i₀ .neg ∈ V
      have hEq' : HewittCondensedBernsteinNiemytzki.copy
          HewittCondensedBernsteinNiemytzki.pairs i₀ .neg = ⟨pPt⟩ := by
        apply HewittCondensedBernsteinNiemytzki.Condensed.ext
        simp only [HewittCondensedBernsteinNiemytzki.copy, hi₀]
      rwa [hEq']
  obtain ⟨M, hM⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
    (HewittCondensedBernsteinNiemytzki.isOpen_iff.1 hVo i₀)).2.1 hneg_i₀
  let m : ℕ := Int.toNat (-M)
  have hqV : (⟨qPt m⟩ : HewittCondensedBernsteinNiemytzki.Space) ∈ V :=
    hM (-(2 * (m : ℤ) + 4)) (by omega) (Niemytzki.axisPt 0)
  have hneg_jm :
      DoubleJones.Space.neg ∈
        HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs (j m) ⁻¹'
          V := by
    change HewittCondensedBernsteinNiemytzki.copy
      HewittCondensedBernsteinNiemytzki.pairs (j m) .neg ∈ V
    have hEq' : HewittCondensedBernsteinNiemytzki.copy
        HewittCondensedBernsteinNiemytzki.pairs (j m) .neg = ⟨qPt m⟩ := by
      apply HewittCondensedBernsteinNiemytzki.Condensed.ext
      simp only [HewittCondensedBernsteinNiemytzki.copy, hj m]
    rwa [hEq']
  obtain ⟨N, hN⟩ := (BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff.1
    (HewittCondensedBernsteinNiemytzki.isOpen_iff.1 hVo (j m))).2.1 hneg_jm
  let n : ℕ := Int.toNat (-N)
  obtain ⟨w, hwU, hwEq⟩ := hN (-(2 * (n : ℤ) + 4)) (by omega) (Niemytzki.axisPt 0)
  have hweq : w = ⟨⟨rPt m n⟩, hrne m n⟩ := Subtype.ext hwEq
  exact ⟨Space.old w, hwU, m, n, by rw [hweq]⟩

private theorem splitCork_exists_tails {U₀ : Set HewittCondensedBernsteinNiemytzki.Space}
    (hU₀o : IsOpen U₀) {E : Set BernsteinNiemytzkiCorkscrew.Space} (hEcl : IsClosed E)
    (hEtip : ∀ b : Bool, HewittCondensedBernsteinNiemytzki.tip b ∉ E) (i : ℝ) (b : Bool) :
    ∃ W : Set BernsteinNiemytzkiCorkscrew.Space,
      IsOpen W ∧ HewittCondensedBernsteinNiemytzki.tip b ∈ W ∧
      HewittCondensedBernsteinNiemytzki.tip (!b) ∉ closure W ∧
      Disjoint (closure W) E ∧
      (HewittCondensedBernsteinNiemytzki.anchor HewittCondensedBernsteinNiemytzki.pairs i b ∈ U₀ →
        closure W ⊆ HewittCondensedBernsteinNiemytzki.copy
          HewittCondensedBernsteinNiemytzki.pairs i ⁻¹' U₀) := by
  classical
  let target : Set BernsteinNiemytzkiCorkscrew.Space :=
    (Eᶜ ∩ ({HewittCondensedBernsteinNiemytzki.tip (!b)}ᶜ)) ∩
      (if HewittCondensedBernsteinNiemytzki.anchor
          HewittCondensedBernsteinNiemytzki.pairs i b ∈ U₀ then
        HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs i ⁻¹' U₀
      else univ)
  have hto : IsOpen target := by
    refine (hEcl.isOpen_compl.inter isClosed_singleton.isOpen_compl).inter ?_
    split_ifs
    · exact hU₀o.preimage (HewittCondensedBernsteinNiemytzki.continuous_copy i)
    · exact isOpen_univ
  have htip_mem : HewittCondensedBernsteinNiemytzki.tip b ∈ target := by
    refine ⟨⟨hEtip b, fun h ↦ by cases b <;> cases h⟩, ?_⟩
    split_ifs with hanc
    · simpa [HewittCondensedBernsteinNiemytzki.anchor, HewittCondensedBernsteinNiemytzki.copy,
        HewittCondensedBernsteinNiemytzki.tip] using hanc
    · trivial
  obtain ⟨C, hCnhd, hCcl, hCsub⟩ := exists_mem_nhds_isClosed_subset (hto.mem_nhds htip_mem)
  obtain ⟨W, hWC, hWo, htipW⟩ := mem_nhds_iff.1 hCnhd
  have hclW : closure W ⊆ target := (closure_minimal hWC hCcl).trans hCsub
  refine ⟨W, hWo, htipW, fun h ↦ (hclW h).1.2 rfl,
    disjoint_left.2 fun z hz hE ↦ (hclW hz).1.1 hE, fun hanc z hz ↦ ?_⟩
  have := (hclW hz).2; simp only [hanc, ↓reduceIte] at this; exact this

private theorem splitCork_isClosed_chartBase_union_grow
    {Qopen Qcl : Set Niemytzki} (hQcl : IsClosed Qcl) (hsub : Qopen ⊆ Qcl)
    {T : ℝ → Bool → Set BernsteinNiemytzkiCorkscrew.Space}
    (hTtip_cl : ∀ i b c, HewittCondensedBernsteinNiemytzki.tip c ∈ closure (T i b) ↔ c = b) :
    let S : ℝ → Set BernsteinNiemytzkiCorkscrew.Space :=
      fun i ↦ if i = 0 then BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' Qopen else ∅
    IsClosed ((chartBase '' Qcl) ∪
      HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S
        (fun i b ↦ closure (T i b))) := by
  classical
  intro S
  have hSnot (i : ℝ) (b : Bool) : HewittCondensedBernsteinNiemytzki.tip b ∉ S i := by
    by_cases hi : i = 0
    · subst hi; simp only [S, ↓reduceIte]; rintro ⟨_, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S]
  rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
  intro i
  let G := HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S
    (fun i b ↦ closure (T i b))
  have hGpre := HewittCondensedBernsteinNiemytzki.preimage_grow
    (attach := HewittCondensedBernsteinNiemytzki.pairs)
    (S := S) (T := fun i b ↦ closure (T i b)) hSnot hTtip_cl i
  rw [preimage_union, hGpre]
  have hQcl_closed : IsClosed (HewittCondensedBernsteinNiemytzki.copy
      HewittCondensedBernsteinNiemytzki.pairs i ⁻¹' (chartBase '' Qcl)) := by
    by_cases hi : i = 0
    · subst hi
      have hsub' : HewittCondensedBernsteinNiemytzki.copy
          HewittCondensedBernsteinNiemytzki.pairs 0 ⁻¹' (chartBase '' Qcl) ⊆
          (BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' Qcl) ∪
            {DoubleJones.Space.neg, DoubleJones.Space.pos} := by
        intro t ht
        cases t with
        | neg => exact Or.inr (Or.inl rfl)
        | pos => exact Or.inr (Or.inr rfl)
        | point l p =>
          left
          rcases ht with ⟨q, hq, hEq⟩
          have h1 := congrArg HewittCondensedBernsteinNiemytzki.Condensed.toPoint hEq
          have hcoord : q = p := congrArg HewittCondensedBernsteinNiemytzki.Point.coord h1
          have hlev : BernsteinNiemytzkiCorkscrew.gluing.slot 0 q = l :=
            congrArg HewittCondensedBernsteinNiemytzki.Point.level h1
          subst hcoord; exact ⟨q, hq, by dsimp only [DoubleJones.Data.chart]; rw [hlev]⟩
      have hQcl_img : IsClosed (BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' Qcl) :=
        (BernsteinNiemytzkiCorkscrew.gluing.closedEmbedding_chart 0).isClosedMap _ hQcl
      have hEq : HewittCondensedBernsteinNiemytzki.copy
          HewittCondensedBernsteinNiemytzki.pairs 0 ⁻¹' (chartBase '' Qcl) =
          (BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' Qcl) ∪
            (HewittCondensedBernsteinNiemytzki.copy
              HewittCondensedBernsteinNiemytzki.pairs 0 ⁻¹' (chartBase '' Qcl) ∩
              {DoubleJones.Space.neg, DoubleJones.Space.pos}) := by
        ext t; constructor
        · intro ht
          rcases hsub' ht with h | h
          · exact Or.inl h
          · exact Or.inr ⟨ht, h⟩
        · rintro (⟨q, hq, rfl⟩ | ⟨ht, _⟩)
          · exact ⟨q, hq, rfl⟩
          · exact ht
      rw [hEq]
      exact hQcl_img.union
        ((((finite_singleton _).insert _).subset inter_subset_right).isClosed)
    · have hsub' : HewittCondensedBernsteinNiemytzki.copy
          HewittCondensedBernsteinNiemytzki.pairs i ⁻¹' (chartBase '' Qcl) ⊆
          {DoubleJones.Space.neg, DoubleJones.Space.pos} := by
        intro t ht
        cases t with
        | neg => exact Or.inl rfl
        | pos => exact Or.inr rfl
        | point l p =>
          rcases ht with ⟨q, _, hEq⟩
          exact (hi (congrArg
            (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.index) hEq).symm).elim
      exact (((finite_singleton _).insert _).subset hsub').isClosed
  by_cases hi : i = 0
  · subst hi
    have hSsub : S 0 ⊆ HewittCondensedBernsteinNiemytzki.copy
        HewittCondensedBernsteinNiemytzki.pairs 0 ⁻¹' (chartBase '' Qcl) := fun _ ht ↦ by
      simp only [S, ↓reduceIte] at ht
      rcases ht with ⟨p, hp, rfl⟩
      exact ⟨p, hsub hp, rfl⟩
    have hEq : HewittCondensedBernsteinNiemytzki.copy
        HewittCondensedBernsteinNiemytzki.pairs 0 ⁻¹' (chartBase '' Qcl) ∪
        (S 0 ∪ ⋃ b, ⋃ (_ : HewittCondensedBernsteinNiemytzki.anchor
          HewittCondensedBernsteinNiemytzki.pairs 0 b ∈ G), closure (T 0 b)) =
        HewittCondensedBernsteinNiemytzki.copy
        HewittCondensedBernsteinNiemytzki.pairs 0 ⁻¹' (chartBase '' Qcl) ∪
        ⋃ b, ⋃ (_ : HewittCondensedBernsteinNiemytzki.anchor
          HewittCondensedBernsteinNiemytzki.pairs 0 b ∈ G), closure (T 0 b) := by
      ext t; simp only [mem_union]; tauto
    rw [hEq]
    exact hQcl_closed.union
      (isClosed_iUnion_of_finite fun b ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)
  · simp only [S, hi, ↓reduceIte, empty_union]
    exact hQcl_closed.union
      (isClosed_iUnion_of_finite fun b ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)

private theorem splitCork_semiregular_boundary {isPos : Bool} {ε : ℝ} (hε : 0 < ε)
    (hεle : ε ≤ 1 / 2)
    {T : ℝ → Bool → Set BernsteinNiemytzkiCorkscrew.Space}
    (hTtip_cl : ∀ i b c, HewittCondensedBernsteinNiemytzki.tip c ∈ closure (T i b) ↔ c = b)
    (hTdisj : ∀ i b, Disjoint (closure (T i b))
      (BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' (Niemytzki.toPlane ⁻¹'
        (Icc (-3 / 4 : ℝ) (3 / 4) ×ˢ Icc (5 / 4 : ℝ) (11 / 4)))))
    {x : Punctured} {p : Niemytzki}
    (hpQcl : p.toPlane ∈
      Icc (0 : ℝ) (ε / 2) ×ˢ
      Icc (if isPos then (2 : ℝ) else 2 - ε / 2) (if isPos then 2 + ε / 2 else 2))
    (hpQ : p.toPlane ∉
      Ioo (0 : ℝ) (ε / 2) ×ˢ
      Ioo (if isPos then (2 : ℝ) else 2 - ε / 2) (if isPos then 2 + ε / 2 else 2))
    (hpx : chartBase p = x.val) :
    let Qopen : Set Niemytzki := Niemytzki.toPlane ⁻¹'
      (Ioo (0 : ℝ) (ε / 2) ×ˢ
       Ioo (if isPos then (2 : ℝ) else 2 - ε / 2) (if isPos then 2 + ε / 2 else 2))
    let Qcl : Set Niemytzki := Niemytzki.toPlane ⁻¹'
      (Icc (0 : ℝ) (ε / 2) ×ˢ
       Icc (if isPos then (2 : ℝ) else 2 - ε / 2) (if isPos then 2 + ε / 2 else 2))
    let S : ℝ → Set BernsteinNiemytzkiCorkscrew.Space :=
      fun i ↦ if i = 0 then BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' Qopen else ∅
    let F₀ : Set HewittCondensedBernsteinNiemytzki.Space :=
      (chartBase '' Qcl) ∪
        HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S
          (fun i b ↦ closure (T i b))
    let F : Set Space :=
      insert (if isPos then Space.posOrigin else Space.negOrigin)
        (Space.old '' (Subtype.val ⁻¹' F₀))
    Space.old x ∈ interior F → False := by
  classical
  intro Qopen Qcl S F₀ F hzint
  let Eplane : Set (ℝ × ℝ) := Icc (-3 / 4 : ℝ) (3 / 4) ×ˢ Icc (5 / 4 : ℝ) (11 / 4)
  have hQopen_sub_Qcl : Qopen ⊆ Qcl :=
    preimage_mono (prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self)
  have hSnot (i : ℝ) (b : Bool) : HewittCondensedBernsteinNiemytzki.tip b ∉ S i := by
    by_cases hi : i = 0
    · subst hi; simp only [S, ↓reduceIte]; rintro ⟨_, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S]
  have hV₀o : IsOpen (Subtype.val '' (Space.old ⁻¹' interior F)) :=
    (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).isOpenMap _
      (isOpen_iff.1 isOpen_interior).1
  have hppos : 0 < p.toPlane.2 := by
    cases isPos <;> simp only [mem_prod, mem_Icc, Bool.false_eq_true, ↓reduceIte] at hpQcl <;>
      linarith [hε, hεle]
  have hopen : IsOpen (chartBase ⁻¹' (Subtype.val '' (Space.old ⁻¹' interior F))) :=
    hV₀o.preimage (HewittCondensedBernsteinNiemytzki.closedEmbedding_chart 0 0).continuous
  have hnhds : Niemytzki.ofPlane ⁻¹'
      (chartBase ⁻¹' (Subtype.val '' (Space.old ⁻¹' interior F))) ∈ 𝓝 p.toPlane :=
    (Niemytzki.continuousAt_ofPlane hppos).preimage_mem_nhds
      (hopen.mem_nhds (by
        rw [mem_preimage, Niemytzki.ofPlane_toPlane, hpx]; exact ⟨x, hzint, rfl⟩))
  obtain ⟨δ₀, hδ₀, hball⟩ := Metric.mem_nhds_iff.1 hnhds
  obtain ⟨W, _, ⟨q, hqW⟩, hWball, hWdisj⟩ :=
    exists_open_disjoint_Icc_prod (δ := min δ₀ (1 / 8)) hpQcl hpQ (lt_min hδ₀ (by norm_num))
  have hqball : q ∈ Metric.ball p.toPlane (min δ₀ (1 / 8)) := hWball hqW
  have hqE : q ∈ Eplane := by
    have hd : dist q p.toPlane < 1 / 8 := (Metric.mem_ball.1 hqball).trans_le (min_le_right _ _)
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq] at hd
    cases isPos <;>
      simp only [Eplane, mem_prod, mem_Icc, Bool.false_eq_true, ↓reduceIte] at hpQcl ⊢ <;>
      constructor <;> constructor <;>
      linarith [(abs_lt.1 hd.1).1, (abs_lt.1 hd.1).2, (abs_lt.1 hd.2).1, (abs_lt.1 hd.2).2,
        hε, hεle]
  have hqpos : 0 ≤ q.2 := by linarith [hqE.2.1]
  let p' : Niemytzki := Niemytzki.ofPlane q
  have hp'plane : p'.toPlane = q := Niemytzki.toPlane_ofPlane hqpos
  have hp'in : chartBase p' ∈ Subtype.val '' (Space.old ⁻¹' interior F) :=
    hball (Metric.mem_ball.2 ((Metric.mem_ball.1 hqball).trans_le (min_le_left _ _)))
  obtain ⟨w, hwint, hwp'⟩ := hp'in
  have hwF : Space.old w ∈ F := interior_subset hwint
  have hp'F₀ : chartBase p' ∈ F₀ := by
    rcases hwF with h | ⟨w', hw', hww'⟩
    · cases isPos <;> cases h
    · cases hww'; rwa [← hwp']
  rcases hp'F₀ with ⟨q', hq'Qcl, hq'Eq⟩ | hp'G
  · have hcoord : q' = p' :=
      congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.coord) hq'Eq
    subst hcoord
    exact disjoint_left.1 hWdisj hqW (hp'plane ▸ hq'Qcl)
  · have hGpre := HewittCondensedBernsteinNiemytzki.preimage_grow
      (attach := HewittCondensedBernsteinNiemytzki.pairs)
      (S := S) (T := fun i b ↦ closure (T i b)) hSnot hTtip_cl 0
    have hp'G' : BernsteinNiemytzkiCorkscrew.gluing.chart 0 p' ∈
        HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs 0 ⁻¹'
          HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S
            (fun i b ↦ closure (T i b)) := hp'G
    rw [hGpre] at hp'G'
    simp only [S, ↓reduceIte] at hp'G'
    rcases hp'G' with ⟨q', hq'Q, hEq⟩ | hchild
    · have hcoord : q' = p' := (DoubleJones.Space.point.inj hEq).2
      subst hcoord
      exact disjoint_left.1 hWdisj hqW (hp'plane ▸ hQopen_sub_Qcl hq'Q)
    · simp only [mem_iUnion] at hchild
      obtain ⟨b, _, htb⟩ := hchild
      exact disjoint_left.1 (hTdisj 0 b) htb ⟨p', by simpa [Eplane, hp'plane] using hqE, rfl⟩

private theorem splitCork_disj_other_quad {isPos : Bool} {ε : ℝ}
    {T : ℝ → Bool → Set BernsteinNiemytzkiCorkscrew.Space}
    (hTtip_cl : ∀ i b c, HewittCondensedBernsteinNiemytzki.tip c ∈ closure (T i b) ↔ c = b)
    (hTdisj : ∀ i b, Disjoint (closure (T i b))
      (BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' (Niemytzki.toPlane ⁻¹'
        (Icc (-3 / 4 : ℝ) (3 / 4) ×ˢ Icc (5 / 4 : ℝ) (11 / 4))))) :
    let a : ℝ := 0
    let b : ℝ := ε / 2
    let c : ℝ := if isPos then 2 else 2 - ε / 2
    let d : ℝ := if isPos then 2 + ε / 2 else 2
    let Qopen : Set Niemytzki := Niemytzki.toPlane ⁻¹' (Ioo a b ×ˢ Ioo c d)
    let Qcl : Set Niemytzki := Niemytzki.toPlane ⁻¹' (Icc a b ×ˢ Icc c d)
    let S : ℝ → Set BernsteinNiemytzkiCorkscrew.Space :=
      fun i ↦ if i = 0 then BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' Qopen else ∅
    let F₀ : Set HewittCondensedBernsteinNiemytzki.Space :=
      (chartBase '' Qcl) ∪
        HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S
          (fun i b ↦ closure (T i b))
    (if isPos then quadNeg (1 / 2) else quadPos (1 / 2)) ⊆ Subtype.val ⁻¹' F₀ᶜ := by
  classical
  intro a b c d Qopen Qcl S F₀
  have hSnot (i : ℝ) (b : Bool) : HewittCondensedBernsteinNiemytzki.tip b ∉ S i := by
    by_cases hi : i = 0
    · subst hi; simp only [S, ↓reduceIte]; rintro ⟨_, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S]
  rintro x hx (⟨q, hq, hqx⟩ | hxG)
  · cases isPos
    · rcases hx with ⟨p, hp, hpx⟩
      have hcoord : q = p :=
        congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.coord)
          (hqx.trans hpx.symm)
      subst hcoord
      simp only [Qcl, mem_preimage, mem_prod, mem_Icc, c, d, Bool.false_eq_true, ↓reduceIte] at hq
      linarith [hp.2.2.1]
    · rcases hx with ⟨p, hp, hpx⟩
      have hcoord : q = p :=
        congrArg (fun z : HewittCondensedBernsteinNiemytzki.Space ↦ z.toPoint.coord)
          (hqx.trans hpx.symm)
      subst hcoord
      simp only [Qcl, mem_preimage, mem_prod, mem_Icc, c, d, ↓reduceIte] at hq
      linarith [hp.2.2.2]
  · have hGpre := HewittCondensedBernsteinNiemytzki.preimage_grow
      (attach := HewittCondensedBernsteinNiemytzki.pairs)
      (S := S) (T := fun i b ↦ closure (T i b)) hSnot hTtip_cl 0
    cases isPos
    · rcases hx with ⟨p, hp, hpx⟩
      have hpG : BernsteinNiemytzkiCorkscrew.gluing.chart 0 p ∈
          HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs 0 ⁻¹'
            HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S
              (fun i b ↦ closure (T i b)) := by
        change chartBase p ∈
          HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S
            (fun i b ↦ closure (T i b))
        rwa [hpx]
      rw [hGpre] at hpG; simp only [S, ↓reduceIte] at hpG
      rcases hpG with ⟨q, hq, hEq⟩ | hchild
      · have hcoord : q = p := (DoubleJones.Space.point.inj hEq).2; subst hcoord
        simp only [Qopen, mem_preimage, mem_prod, mem_Ioo, c, d,
          Bool.false_eq_true, ↓reduceIte] at hq
        linarith [hp.2.2.1]
      · simp only [mem_iUnion] at hchild; obtain ⟨b', _, htb⟩ := hchild
        exact disjoint_left.1 (hTdisj 0 b') htb ⟨p, by
          simp only [mem_preimage, mem_prod, mem_Icc]
          constructor <;> constructor <;> linarith [hp.1, hp.2.1, hp.2.2.1, hp.2.2.2], rfl⟩
    · rcases hx with ⟨p, hp, hpx⟩
      have hpG : BernsteinNiemytzkiCorkscrew.gluing.chart 0 p ∈
          HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs 0 ⁻¹'
            HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S
              (fun i b ↦ closure (T i b)) := by
        change chartBase p ∈
          HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S
            (fun i b ↦ closure (T i b))
        rwa [hpx]
      rw [hGpre] at hpG; simp only [S, ↓reduceIte] at hpG
      rcases hpG with ⟨q, hq, hEq⟩ | hchild
      · have hcoord : q = p := (DoubleJones.Space.point.inj hEq).2; subst hcoord
        simp only [Qopen, mem_preimage, mem_prod, mem_Ioo, c, d, ↓reduceIte] at hq
        linarith [hp.2.2.2]
      · simp only [mem_iUnion] at hchild; obtain ⟨b', _, htb⟩ := hchild
        exact disjoint_left.1 (hTdisj 0 b') htb ⟨p, by
          simp only [mem_preimage, mem_prod, mem_Icc]
          constructor <;> constructor <;> linarith [hp.1, hp.2.1, hp.2.2.1, hp.2.2.2], rfl⟩

private theorem splitCork_semiregular_origin {isPos : Bool} {U : Set Space} (hUo : IsOpen U)
    (hxU : (if isPos then Space.posOrigin else Space.negOrigin) ∈ U) :
    ∃ O : Set Space, IsRegularOpen O ∧
      (if isPos then Space.posOrigin else Space.negOrigin) ∈ O ∧ O ⊆ U := by
  classical
  have hQ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧
      (if isPos then quadPos ε else quadNeg ε) ⊆ Space.old ⁻¹' U := by
    cases isPos
    · exact (isOpen_iff.1 hUo).2.2 hxU
    · exact (isOpen_iff.1 hUo).2.1 hxU
  obtain ⟨ε, hε, hεle, hQsub⟩ := hQ
  let U₀ : Set HewittCondensedBernsteinNiemytzki.Space := Subtype.val '' (Space.old ⁻¹' U)
  have hU₀o : IsOpen U₀ :=
    (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).isOpenMap _ (isOpen_iff.1 hUo).1
  let a : ℝ := 0
  let b : ℝ := ε / 2
  let c : ℝ := if isPos then 2 else 2 - ε / 2
  let d : ℝ := if isPos then 2 + ε / 2 else 2
  let Qopen : Set Niemytzki := Niemytzki.toPlane ⁻¹' (Ioo a b ×ˢ Ioo c d)
  let Qcl : Set Niemytzki := Niemytzki.toPlane ⁻¹' (Icc a b ×ˢ Icc c d)
  let Eplane : Set (ℝ × ℝ) := Icc (-3 / 4 : ℝ) (3 / 4) ×ˢ Icc (5 / 4 : ℝ) (11 / 4)
  let Eniem : Set Niemytzki := Niemytzki.toPlane ⁻¹' Eplane
  let E : Set BernsteinNiemytzkiCorkscrew.Space :=
    BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' Eniem
  have hEcl : IsClosed E :=
    (BernsteinNiemytzkiCorkscrew.gluing.closedEmbedding_chart 0).isClosedMap _
      ((isClosed_Icc.prod isClosed_Icc).preimage Niemytzki.continuous_toPlane)
  have hQopen_sub_Qcl : Qopen ⊆ Qcl :=
    preimage_mono (prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self)
  have hQopen_pos : ∀ p ∈ Qopen, 0 < p.toPlane.2 := fun p hp ↦ by
    cases isPos <;> simp only [Qopen, mem_preimage, mem_prod, mem_Ioo, c, d,
      Bool.false_eq_true, ↓reduceIte] at hp <;> linarith
  have hS_sub_U₀ : chartBase '' Qopen ⊆ U₀ := by
    rintro _ ⟨p, hp, rfl⟩
    have hpne : chartBase p ≠ ⟨HewittCondensedBernsteinNiemytzki.basePt⟩ := fun h ↦ by
      have hc := congrArg (fun w : HewittCondensedBernsteinNiemytzki.Space ↦
        w.toPoint.coord.toPlane.1) h
      dsimp [chartBase, HewittCondensedBernsteinNiemytzki.copy, DoubleJones.Data.chart,
        HewittCondensedBernsteinNiemytzki.basePt] at hc
      rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)] at hc
      linarith [hp.1.1]
    refine ⟨⟨chartBase p, hpne⟩, hQsub ?_, rfl⟩
    cases isPos <;>
      simp only [Qopen, mem_preimage, mem_prod, mem_Ioo, a, b, c, d,
        Bool.false_eq_true, ↓reduceIte] at hp
    · exact ⟨p, ⟨hp.1.1, by linarith [hp.1.2], by linarith [hp.2.1], hp.2.2⟩, rfl⟩
    · exact ⟨p, ⟨hp.1.1, by linarith [hp.1.2], hp.2.1, by linarith [hp.2.2]⟩, rfl⟩
  let S (i : ℝ) : Set BernsteinNiemytzkiCorkscrew.Space :=
    if i = 0 then BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' Qopen else ∅
  have hSo (i : ℝ) : IsOpen (S i) := by
    by_cases hi : i = 0
    · subst hi; simp only [S, ↓reduceIte]
      rw [BernsteinNiemytzkiCorkscrew.gluing.isOpen_iff]
      refine ⟨fun j ↦ ?_, fun h ↦ by (rcases h with ⟨_, _, hEq⟩; cases hEq),
        fun h ↦ by (rcases h with ⟨_, _, hEq⟩; cases hEq)⟩
      by_cases hj : j = 0
      · subst hj
        rw [preimage_image_eq Qopen
          (BernsteinNiemytzkiCorkscrew.gluing.closedEmbedding_chart 0).injective]
        exact (isOpen_Ioo.prod isOpen_Ioo).preimage Niemytzki.continuous_toPlane
      · have hpre : BernsteinNiemytzkiCorkscrew.gluing.chart j ⁻¹'
            (BernsteinNiemytzkiCorkscrew.gluing.chart 0 '' Qopen) = ∅ := by
          ext p
          simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro q hq hEq
          have h1 := DoubleJones.Space.point.inj hEq
          have hslot_q := HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (hQopen_pos q hq)
          have hslot_p := HewittCondensedBernsteinNiemytzki.slot_of_pos_snd j
            (h1.2 ▸ hQopen_pos q hq)
          exact hj (hslot_p.symm.trans (h1.1.symm.trans hslot_q))
        rw [hpre]; exact isOpen_empty
    · simp only [hi, ↓reduceIte, isOpen_empty, S]
  have hSnot (i : ℝ) (b : Bool) : HewittCondensedBernsteinNiemytzki.tip b ∉ S i := by
    by_cases hi : i = 0
    · subst hi; simp only [S, ↓reduceIte]; rintro ⟨_, _, hEq⟩; cases b <;> cases hEq
    · simp only [hi, ↓reduceIte, mem_empty_iff_false, not_false_eq_true, S]
  choose T hTo hTmem hTnot hTdisj hTsub using
    fun i b ↦ splitCork_exists_tails hU₀o hEcl (fun c ⟨_, _, h⟩ ↦ by cases c <;> cases h) i b
  have hTtip (i : ℝ) (b c : Bool) : HewittCondensedBernsteinNiemytzki.tip c ∈ T i b ↔ c = b := by
    cases b <;> cases c
    · simp only [hTmem]
    · exact ⟨fun h ↦ (hTnot i false (subset_closure h)).elim, by simp⟩
    · exact ⟨fun h ↦ (hTnot i true (subset_closure h)).elim, by simp⟩
    · simp only [hTmem]
  have hTtip_cl (i : ℝ) (b c : Bool) :
      HewittCondensedBernsteinNiemytzki.tip c ∈ closure (T i b) ↔ c = b := by
    cases b <;> cases c
    · simp only [subset_closure (hTmem i false)]
    · exact ⟨fun h ↦ (hTnot i false h).elim, by simp only [Bool.true_eq_false, IsEmpty.forall_iff]⟩
    · exact ⟨fun h ↦ (hTnot i true h).elim, by simp only [Bool.false_eq_true, IsEmpty.forall_iff]⟩
    · simp only [subset_closure (hTmem i true)]
  let O₀ : Set HewittCondensedBernsteinNiemytzki.Space :=
    HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S T
  let G : Set HewittCondensedBernsteinNiemytzki.Space :=
    HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs S
      (fun i b ↦ closure (T i b))
  have hO₀o : IsOpen O₀ := HewittCondensedBernsteinNiemytzki.isOpen_grow hSnot hTtip hSo hTo
  have hO₀G : O₀ ⊆ G :=
    HewittCondensedBernsteinNiemytzki.grow_mono (fun _ ↦ Subset.rfl) (fun _ _ ↦ subset_closure)
  have hGU₀ : G ⊆ U₀ := by
    refine HewittCondensedBernsteinNiemytzki.grow_subset (fun x hx ↦ ?_) (fun x b hanc ht ↦ ?_)
    · by_cases hi : x.toPoint.index = 0
      · simp only [S, hi, ↓reduceIte, HewittCondensedBernsteinNiemytzki.ordinary] at hx
        rcases hx with ⟨p, hp, hEq⟩
        have hxEq : x = chartBase p := by
          apply HewittCondensedBernsteinNiemytzki.Condensed.ext
          cases hpx : x.toPoint with
          | mk xi xl xc =>
            rw [hpx] at hi hEq; subst hi
            have h1 := DoubleJones.Space.point.inj hEq
            apply HewittCondensedBernsteinNiemytzki.Point.ext
            · rfl
            · exact h1.1.symm
            · exact h1.2.symm
        exact hxEq ▸ hS_sub_U₀ ⟨p, hp, rfl⟩
      · simp only [hi, ↓reduceIte, mem_empty_iff_false, S] at hx
    · exact hTsub x.toPoint.index b hanc ht
  let F₀ : Set HewittCondensedBernsteinNiemytzki.Space := (chartBase '' Qcl) ∪ G
  have hF₀cl : IsClosed F₀ :=
    splitCork_isClosed_chartBase_union_grow
      ((isClosed_Icc.prod isClosed_Icc).preimage Niemytzki.continuous_toPlane)
      hQopen_sub_Qcl hTtip_cl
  let O : Set Space :=
    insert (if isPos then Space.posOrigin else Space.negOrigin)
      (Space.old '' (Subtype.val ⁻¹' O₀))
  have hO_old : Space.old ⁻¹' O = Subtype.val ⁻¹' O₀ := by
    ext x; cases isPos <;> simp [O]
  have hQhalf_sub_O₀ : (if isPos then quadPos (ε / 2) else quadNeg (ε / 2)) ⊆
      Subtype.val ⁻¹' O₀ := by
    rintro x hx
    have hx' : x.val ∈ chartBase '' Qopen := by
      cases isPos
      · rcases hx with ⟨p, ⟨h1, h2, h3, h4⟩, hpx⟩
        exact ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hpx⟩
      · rcases hx with ⟨p, ⟨h1, h2, h3, h4⟩, hpx⟩
        exact ⟨p, ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩, hpx⟩
    rcases hx' with ⟨p, hp, hpx⟩
    change x.val ∈ O₀
    rw [← hpx]
    refine HewittCondensedBernsteinNiemytzki.Reached.seed _ ?_
    simp only [S, ↓reduceIte, HewittCondensedBernsteinNiemytzki.ordinary, chartBase,
      HewittCondensedBernsteinNiemytzki.copy, DoubleJones.Data.chart]
    exact ⟨p, hp, rfl⟩
  have hOo : IsOpen O := by
    rw [isOpen_iff, hO_old]
    refine ⟨hO₀o.preimage continuous_subtypeVal, fun hpos ↦ ?_, fun hneg ↦ ?_⟩
    · cases isPos
      · simp only [Bool.false_eq_true, ↓reduceIte, mem_insert_iff, reduceCtorEq, mem_image,
          mem_preimage, and_false, exists_false, or_self, O] at hpos
      · exact ⟨ε / 2, half_pos hε, by linarith, hQhalf_sub_O₀⟩
    · cases isPos
      · exact ⟨ε / 2, half_pos hε, by linarith, hQhalf_sub_O₀⟩
      · simp only [↓reduceIte, mem_insert_iff, reduceCtorEq, mem_image, mem_preimage, and_false,
          exists_false, or_self, O] at hneg
  let F : Set Space :=
    insert (if isPos then Space.posOrigin else Space.negOrigin)
      (Space.old '' (Subtype.val ⁻¹' F₀))
  have hF_disj_other : (if isPos then quadNeg (1 / 2) else quadPos (1 / 2)) ⊆
      Subtype.val ⁻¹' F₀ᶜ := splitCork_disj_other_quad hTtip_cl hTdisj
  have hFcl : IsClosed F := by
    rw [← isOpen_compl_iff, isOpen_iff]
    have hF_old : Space.old ⁻¹' Fᶜ = Subtype.val ⁻¹' F₀ᶜ := by
      ext x; cases isPos <;> simp [F]
    rw [hF_old]
    refine ⟨hF₀cl.isOpen_compl.preimage continuous_subtypeVal, fun hpos ↦ ?_, fun hneg ↦ ?_⟩
    · cases isPos
      · exact ⟨1 / 2, by norm_num, le_rfl, hF_disj_other⟩
      · simp only [↓reduceIte, mem_compl_iff, mem_insert_iff, mem_image, mem_preimage,
          reduceCtorEq, and_false, exists_false, or_false, not_true_eq_false, F] at hpos
    · cases isPos
      · simp only [Bool.false_eq_true, ↓reduceIte, mem_compl_iff, mem_insert_iff, mem_image,
          mem_preimage, reduceCtorEq, and_false, exists_false, or_false, not_true_eq_false,
          F] at hneg
      · exact ⟨1 / 2, by norm_num, le_rfl, hF_disj_other⟩
  have hOF : O ⊆ F := by
    rintro z (rfl | ⟨x, hx, rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr ⟨x, Or.inr (hO₀G hx), rfl⟩
  refine ⟨interior (closure O), isRegularOpen_interior_closure O,
    interior_maximal subset_closure hOo (Or.inl rfl), ?_⟩
  intro z hz
  have hzF : z ∈ F := (closure_minimal hOF hFcl) (interior_subset hz)
  rcases hzF with rfl | ⟨x, hxF₀, rfl⟩
  · exact hxU
  · rcases hxF₀ with ⟨p, hpQcl, hpx⟩ | hxG
    · by_cases hpQ : p ∈ Qopen
      · obtain ⟨w, hwU, hwx⟩ := hS_sub_U₀ ⟨p, hpQ, rfl⟩
        have hweq : w = x := Subtype.ext (hwx.trans hpx)
        exact hweq ▸ hwU
      · exact (splitCork_semiregular_boundary hε hεle hTtip_cl hTdisj hpQcl hpQ hpx
          (interior_mono (closure_minimal hOF hFcl) hz)).elim
    · obtain ⟨w, hwU, hwx⟩ := hGU₀ hxG
      have hweq : w = x := Subtype.ext hwx
      exact hweq ▸ hwU

/-- `SplitOriginHewittCorkscrew.Space` is semiregular. -/
theorem splitCork_semiregularSpace : SemiregularSpace Space := by
  rw [semiregularSpace_iff]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h ▸ isOpen_interior)
    fun x U hxU hUo ↦ ?_
  cases x with
  | posOrigin => exact splitCork_semiregular_origin (isPos := true) hUo hxU
  | negOrigin => exact splitCork_semiregular_origin (isPos := false) hUo hxU
  | old w =>
    let U₀ : Set HewittCondensedBernsteinNiemytzki.Space := Subtype.val '' (Space.old ⁻¹' U)
    have hU₀o : IsOpen U₀ :=
      (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).isOpenMap _ (isOpen_iff.1 hUo).1
    have hwU₀ : w.val ∈ U₀ := ⟨w, hxU, rfl⟩
    obtain ⟨C, hCnhd, hCcl, hCU₀⟩ := exists_mem_nhds_isClosed_subset (hU₀o.mem_nhds hwU₀)
    obtain ⟨V, hVC, hVo, hwV⟩ := mem_nhds_iff.1 hCnhd
    let O : Set Space := Space.old '' (Subtype.val ⁻¹' V)
    have hOo : IsOpen O := isOpenEmbedding_old.isOpenMap _ (hVo.preimage continuous_subtypeVal)
    let F : Set Space := Space.old '' (Subtype.val ⁻¹' C)
    have hbaseC : (⟨HewittCondensedBernsteinNiemytzki.basePt⟩ :
        HewittCondensedBernsteinNiemytzki.Space) ∈ Cᶜ := fun h ↦ by
      obtain ⟨w', _, hw'⟩ := hCU₀ h
      exact w'.property hw'
    have hFcl : IsClosed F := by
      rw [← isOpen_compl_iff, isOpen_iff]
      have hpre : Space.old ⁻¹' Fᶜ = Subtype.val ⁻¹' Cᶜ := by ext z; simp only [ne_eq,
          preimage_compl, mem_compl_iff, mem_preimage, mem_image, Space.old.injEq, exists_eq_right,
          F]
      rw [hpre]
      obtain ⟨ε, hε, hle, hqp, hqn⟩ := splitCork_exists_quads hCcl.isOpen_compl hbaseC
      exact ⟨hCcl.isOpen_compl.preimage continuous_subtypeVal,
        fun _ ↦ ⟨ε, hε, hle, hqp⟩, fun _ ↦ ⟨ε, hε, hle, hqn⟩⟩
    have hOF : O ⊆ F := fun _ ⟨z, hz, hEq⟩ ↦ ⟨z, hVC hz, hEq⟩
    have hFU : F ⊆ U := by
      rintro _ ⟨z, hzC, rfl⟩
      obtain ⟨w', hw'U, hEq⟩ := hCU₀ hzC
      have : w' = z := Subtype.ext hEq
      exact this ▸ hw'U
    exact ⟨interior (closure O), isRegularOpen_interior_closure O,
      interior_maximal subset_closure hOo ⟨w, hwV, rfl⟩,
      interior_subset.trans ((closure_minimal hOF hFcl).trans hFU)⟩

end SplitOriginHewittCorkscrewClosures

end TopologyByExample.MediumCluster6MainClosures
