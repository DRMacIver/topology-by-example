/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.LocallyCompactRegular
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.UltrafilterSpace
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CountablyCompactSeqCompact

/-!
# Batch 51: Sequential compactness of P/radial spaces, UltrafilterSpace, and CWStar × I

This module resolves 9 frontier-mined open problems in ZFC:

1. **4 disproofs via `CountablyCompactSeqCompact.lean`** (zero separation axioms):
   - `TBE-OP-10735` (compact, P-space, not sequentially compact)
   - `TBE-OP-10736` (compact, radial, not sequentially compact)
   - `TBE-OP-10978` (countably compact, P-space, not sequentially compact)
   - `TBE-OP-10980` (countably compact, radial, not sequentially compact)

2. **3 proofs via `UltrafilterSpace`** (non-principal ultrafilter topology):
   - `TBE-OP-10940` (biconnected, not cardinality ≤ 2^𝔠, not sober)
   - `TBE-OP-10942` (biconnected, not sober, not weight ≤ 𝔠)
   - `TBE-OP-11096` (biconnected, cardinality = 𝔠, not sober)

3. **2 proofs via `CWStar ℕ × CWStar (Fin 1)`** (countable CW-star × closed interval):
   - `TBE-OP-10823` (Baire, CW-complex, not Fréchet–Urysohn)
   - `TBE-OP-10841` (CW-complex, hereditarily separable, not Fréchet–Urysohn)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval Cardinal
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.Batch51

/-! ### Part 1: Disproofs via `CountablyCompactSeqCompact` -/

/-- Disproof of TBE-OP-10735: every compact P-space is sequentially compact. -/
theorem tbe_op_10735 : ¬Curated100Frontier10735 := by
  rintro ⟨X, _, _, _, hnot⟩
  exact hnot seqCompactSpace_of_countablyCompactSpace_of_pSpace

/-- Disproof of TBE-OP-10736: every compact radial space is sequentially compact. -/
theorem tbe_op_10736 : ¬Curated100Frontier10736 := by
  rintro ⟨X, _, _, _, hnot⟩
  exact hnot seqCompactSpace_of_countablyCompactSpace_of_radialSpace

/-- Disproof of TBE-OP-10978: every countably compact P-space is sequentially compact. -/
theorem tbe_op_10978 : ¬Curated100Frontier10978 := by
  rintro ⟨X, _, _, _, hnot⟩
  exact hnot seqCompactSpace_of_countablyCompactSpace_of_pSpace

/-- Disproof of TBE-OP-10980: every countably compact radial space is sequentially compact. -/
theorem tbe_op_10980 : ¬Curated100Frontier10980 := by
  rintro ⟨X, _, _, _, hnot⟩
  exact hnot seqCompactSpace_of_countablyCompactSpace_of_radialSpace

/-! ### Part 2: Proofs via `UltrafilterSpace` -/

private abbrev BigSet : Type := Set (Set ℝ)

private lemma not_card_bigSet_le : ¬(#BigSet ≤ 2 ^ Cardinal.continuum) := by
  have h1 : #BigSet = (2 : Cardinal) ^ ((2 : Cardinal) ^ Cardinal.continuum) := by
    simp [BigSet, Cardinal.mk_set, Cardinal.mk_real]
  rw [h1, not_le]
  exact Cardinal.cantor (2 ^ Cardinal.continuum)

private instance : Infinite BigSet := by
  rw [Cardinal.infinite_iff]
  have h1 : Cardinal.aleph0 ≤ 2 ^ Cardinal.continuum :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor Cardinal.continuum).le
  have h2 : 2 ^ Cardinal.continuum < #BigSet := not_le.mp not_card_bigSet_le
  exact h1.trans h2.le

/-- Resolution of TBE-OP-10940: `UltrafilterSpace BigSet 𝒰` is biconnected, has cardinality
strictly exceeding `2 ^ 𝔠`, and is not sober. -/
theorem tbe_op_10940 : Curated100Frontier10940 := by
  obtain ⟨𝒰, hfree⟩ := UltrafilterSpace.exists_free_ultrafilter BigSet
  refine ⟨UltrafilterSpace BigSet 𝒰, inferInstance,
    UltrafilterSpace.biconnectedSpace, ?_,
    UltrafilterSpace.not_soberSpace hfree⟩
  rw [Cardinal.mk_congr UltrafilterSpace.equiv]
  exact not_card_bigSet_le

/-- Resolution of TBE-OP-10942: `UltrafilterSpace BigSet 𝒰` is biconnected, not sober, and does
not have weight at most `𝔠`. -/
theorem tbe_op_10942 : Curated100Frontier10942 := by
  obtain ⟨𝒰, hfree⟩ := UltrafilterSpace.exists_free_ultrafilter BigSet
  exact ⟨UltrafilterSpace BigSet 𝒰, inferInstance,
    UltrafilterSpace.biconnectedSpace,
    UltrafilterSpace.not_soberSpace hfree,
    UltrafilterSpace.not_weightAtMostContinuum hfree not_card_bigSet_le⟩

/-- Resolution of TBE-OP-11096: `UltrafilterSpace ℝ 𝒰` is biconnected, has cardinality `𝔠`,
and is not sober. -/
theorem tbe_op_11096 : Curated100Frontier11096 := by
  obtain ⟨𝒰, hfree⟩ := UltrafilterSpace.exists_free_ultrafilter ℝ
  refine ⟨UltrafilterSpace ℝ 𝒰, inferInstance,
    UltrafilterSpace.biconnectedSpace, ?_,
    UltrafilterSpace.not_soberSpace hfree⟩
  rw [Cardinal.mk_congr UltrafilterSpace.equiv, Cardinal.mk_real]

/-! ### Part 3: Proofs via `CWStar ℕ × CWStar (Fin 1)` -/

private abbrev CWStarProdI : Type := CWStar ℕ × CWStar (Fin 1)

private lemma compactSpace_cwStar_fin1 : CompactSpace (CWStar (Fin 1)) := by
  have hsurj : Function.Surjective (CWStar.spoke (0 : Fin 1)) := by
    intro x
    cases x with
    | center => exact ⟨0, CWStar.spoke_zero 0⟩
    | pt i r =>
      have hi : i = 0 := Subsingleton.elim i 0
      subst hi
      refine ⟨⟨r.val, r.property.1.le, r.property.2⟩, ?_⟩
      exact CWStar.spoke_of_pos 0 r.property.1
  rw [← isCompact_univ_iff, ← hsurj.range_eq, ← Set.image_univ]
  exact isCompact_univ.image (CWStar.continuous_spoke 0)

private lemma cwComplexSpace_cwStarProdI : CWComplexSpace CWStarProdI := by
  have : CompactSpace (CWStar (Fin 1)) := compactSpace_cwStar_fin1
  have : LocallyCompactSpace (CWStar (Fin 1)) := inferInstance
  have : CWComplexSpace (CWStar ℕ) := CWStar.cwComplexSpace
  have : CWComplexSpace (CWStar (Fin 1)) := CWStar.cwComplexSpace
  exact CWComplexes.prod_cwComplex_of_locallyCompact_right

private lemma hereditarilySeparableSpace_cwStarProdI : HereditarilySeparableSpace CWStarProdI := by
  refine ⟨fun S ↦ ?_⟩
  let piece (n : ℕ) : Set CWStarProdI :=
    Set.range (CWStar.spoke n) ×ˢ Set.univ
  have hpiece_eq : ⋃ n : ℕ, piece n = Set.univ := by
    ext ⟨x, y⟩
    simp only [mem_iUnion, mem_univ, iff_true, piece, mem_prod, and_true]
    cases x with
    | center => exact ⟨0, 0, CWStar.spoke_zero 0⟩
    | pt n r =>
      exact ⟨n, ⟨r.val, r.property.1.le, r.property.2⟩, CWStar.spoke_of_pos n r.property.1⟩
  have hpiece_sec : ∀ n : ℕ, SecondCountableTopology (piece n) := fun n ↦ by
    have : CompactSpace (CWStar (Fin 1)) := compactSpace_cwStar_fin1
    let g : I × I → piece n := fun p ↦
      ⟨(CWStar.spoke n p.1, CWStar.spoke 0 p.2), ⟨⟨p.1, rfl⟩, trivial⟩⟩
    have hg_cont : Continuous g :=
      Continuous.subtype_mk
        ((CWStar.continuous_spoke n).comp continuous_fst |>.prodMk
          ((CWStar.continuous_spoke 0).comp continuous_snd)) _
    have hg_bij : Function.Bijective g := by
      constructor
      · rintro ⟨a₁, b₁⟩ ⟨a₂, b₂⟩ h
        have hval : (CWStar.spoke n a₁, CWStar.spoke (0 : Fin 1) b₁) =
            (CWStar.spoke n a₂, CWStar.spoke (0 : Fin 1) b₂) := by
          simpa [g] using congrArg Subtype.val h
        exact Prod.ext (CWStar.spoke_injective n (Prod.mk.inj hval).1)
          (CWStar.spoke_injective (0 : Fin 1) (Prod.mk.inj hval).2)
      · rintro ⟨⟨x, y⟩, hx, -⟩
        obtain ⟨a, ha⟩ := hx
        have hy : ∃ b : I, CWStar.spoke 0 b = y := by
          cases y with
          | center => exact ⟨0, CWStar.spoke_zero 0⟩
          | pt i r =>
            have hi : i = 0 := Subsingleton.elim i 0
            subst hi
            exact ⟨⟨r.val, r.property.1.le, r.property.2⟩, CWStar.spoke_of_pos 0 r.property.1⟩
        obtain ⟨b, hb⟩ := hy
        exact ⟨(a, b), Subtype.ext (Prod.ext ha hb)⟩
    have he : I × I ≃ₜ piece n :=
      Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g hg_bij) hg_cont
    exact he.symm.isEmbedding.secondCountableTopology
  have hpick : ∀ n : ℕ, ∃ D : Set S,
      D.Countable ∧ (Subtype.val ⁻¹' piece n : Set S) ⊆ closure D := fun n ↦ by
    have := hpiece_sec n
    let emb : (Subtype.val ⁻¹' piece n : Set S) → piece n := fun x ↦ ⟨x.val.val, x.property⟩
    have hemb : IsEmbedding emb :=
      (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal).codRestrict (piece n) fun x ↦ x.property
    have : SecondCountableTopology (Subtype.val ⁻¹' piece n : Set S) := hemb.secondCountableTopology
    obtain ⟨D₀, hD₀c, hD₀d⟩ := exists_countable_dense (Subtype.val ⁻¹' piece n : Set S)
    refine ⟨Subtype.val '' D₀, hD₀c.image _, fun x hx ↦ ?_⟩
    exact image_closure_subset_closure_image continuous_subtypeVal ⟨⟨x, hx⟩, hD₀d ⟨x, hx⟩, rfl⟩
  choose D hDc hDcov using hpick
  refine ⟨⟨⋃ n, D n, countable_iUnion hDc, fun x ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hpiece_eq.symm ▸ mem_univ x.val)
  exact closure_mono (subset_iUnion D n) (hDcov n hn)

private lemma isOpen_openSpoke_homeo {ι : Type*} (i : ι) :
    IsOpenEmbedding (fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt i r) := by
  have hcont : Continuous (fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt i r) := by
    have heq : (fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt i r) =
        CWStar.spoke i ∘ fun r : Set.Ioc (0 : ℝ) 1 ↦ ⟨r.val, r.property.1.le, r.property.2⟩ := by
      ext r
      exact (CWStar.spoke_of_pos i (t := ⟨r.val, r.property.1.le, r.property.2⟩) r.property.1).symm
    rw [heq]
    exact (CWStar.continuous_spoke i).comp (Continuous.subtype_mk continuous_subtypeVal _)
  have hinj : Function.Injective (fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt i r) := by
    intro r₁ r₂ h; cases h; rfl
  refine .of_continuous_injective_isOpenMap hcont hinj fun U hUo ↦ ?_
  rw [CWStar.isOpen_iff]
  intro j
  by_cases hji : j = i
  · subst hji
    have hpre : CWStar.spoke j ⁻¹' ((fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt j r) '' U) =
        {t : I | ∃ h : 0 < t.val, (⟨t.val, h, t.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ U} := by
      ext t
      simp only [mem_preimage, mem_image, mem_ofPred_eq]
      constructor
      · rintro ⟨r, hrU, hreq⟩
        by_cases ht : 0 < t.val
        · rw [CWStar.spoke_of_pos j ht] at hreq
          have : r = ⟨t.val, ht, t.property.2⟩ := by cases hreq; rfl
          exact ⟨ht, this ▸ hrU⟩
        · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
          rw [ht0, CWStar.spoke_zero] at hreq
          cases hreq
      · rintro ⟨ht, htU⟩
        exact ⟨⟨t.val, ht, t.property.2⟩, htU, (CWStar.spoke_of_pos j ht).symm⟩
    rw [hpre]
    obtain ⟨W, hWo, hW⟩ := isOpen_induced_iff.mp hUo
    have heq : {t : I | ∃ h : 0 < t.val, (⟨t.val, h, t.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ U} =
        Subtype.val ⁻¹' (W ∩ Set.Ioi (0 : ℝ)) := by
      ext t
      simp only [mem_ofPred_eq, mem_preimage, mem_inter_iff, mem_Ioi]
      constructor
      · rintro ⟨ht, htU⟩
        have : (⟨t.val, ht, t.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ Subtype.val ⁻¹' W := by
          rw [hW]; exact htU
        exact ⟨this, ht⟩
      · rintro ⟨htW, ht⟩
        refine ⟨ht, ?_⟩
        have : (⟨t.val, ht, t.property.2⟩ : Set.Ioc (0 : ℝ) 1) ∈ Subtype.val ⁻¹' W := htW
        rwa [hW] at this
    rw [heq]
    exact (hWo.inter isOpen_Ioi).preimage continuous_subtypeVal
  · have hpre : CWStar.spoke j ⁻¹' ((fun r : Set.Ioc (0 : ℝ) 1 ↦ CWStar.pt i r) '' U) = ∅ := by
      ext t
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro r _ hreq
      by_cases ht : 0 < t.val
      · rw [CWStar.spoke_of_pos j ht] at hreq
        cases hreq
        exact hji rfl
      · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
        rw [ht0, CWStar.spoke_zero] at hreq
        cases hreq
    rw [hpre]
    exact isOpen_empty

private lemma baireSpace_cwStarProdI : BaireSpace CWStarProdI := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro G hGo ⟨⟨x₀, y₀⟩, hGmem⟩
  -- Find a nonempty open subset of `G` contained in some open 2-cell `openSpoke n ×ˢ openSpoke 0`.
  have hdense_cell : ∃ (n : ℕ) (r s : Set.Ioc (0 : ℝ) 1), (CWStar.pt n r, CWStar.pt 0 s) ∈ G := by
    obtain ⟨V₁, V₂, hV₁o, hV₂o, hxV₁, hyV₂, hVsub⟩ := isOpen_prod_iff.mp hGo x₀ y₀ hGmem
    have hx_pt : ∃ (n : ℕ) (r : Set.Ioc (0 : ℝ) 1), CWStar.pt n r ∈ V₁ := by
      cases x₀ with
      | pt n r => exact ⟨n, r, hxV₁⟩
      | center =>
        obtain ⟨δ, hδ, hsub⟩ := CWStar.exists_starNbhd_subset hV₁o hxV₁
        let r : Set.Ioc (0 : ℝ) 1 := ⟨min (1 / 2) (δ 0 / 2), lt_min (by norm_num) (half_pos (hδ 0)),
          (min_le_left _ _).trans (by norm_num)⟩
        refine ⟨0, r, hsub ?_⟩
        change (r : ℝ) < δ 0
        exact (min_le_right _ _).trans_lt (half_lt_self (hδ 0))
    have hy_pt : ∃ s : Set.Ioc (0 : ℝ) 1, CWStar.pt 0 s ∈ V₂ := by
      cases y₀ with
      | pt i s =>
        have hi : i = 0 := Subsingleton.elim i 0
        exact ⟨s, hi ▸ hyV₂⟩
      | center =>
        obtain ⟨δ, hδ, hsub⟩ := CWStar.exists_starNbhd_subset hV₂o hyV₂
        let s : Set.Ioc (0 : ℝ) 1 := ⟨min (1 / 2) (δ 0 / 2), lt_min (by norm_num) (half_pos (hδ 0)),
          (min_le_left _ _).trans (by norm_num)⟩
        refine ⟨s, hsub ?_⟩
        change (s : ℝ) < δ 0
        exact (min_le_right _ _).trans_lt (half_lt_self (hδ 0))
    obtain ⟨n, r, hr⟩ := hx_pt
    obtain ⟨s, hs⟩ := hy_pt
    exact ⟨n, r, s, hVsub (mk_mem_prod hr hs)⟩
  obtain ⟨n, r₀, s₀, hmem₀⟩ := hdense_cell
  let emb : Set.Ioc (0 : ℝ) 1 × Set.Ioc (0 : ℝ) 1 → CWStarProdI :=
    fun p ↦ (CWStar.pt n p.1, CWStar.pt 0 p.2)
  have hemb : IsOpenEmbedding emb :=
    (isOpen_openSpoke_homeo n).prodMap (isOpen_openSpoke_homeo (0 : Fin 1))
  have hloc : IsLocallyClosed (Set.Ioc (0 : ℝ) 1) := by
    rw [← Set.Ioi_inter_Iic]
    exact isOpen_Ioi.isLocallyClosed.inter isClosed_Iic.isLocallyClosed
  have : LocallyCompactSpace (Set.Ioc (0 : ℝ) 1) := hloc.locallyCompactSpace
  have : BaireSpace (Set.Ioc (0 : ℝ) 1 × Set.Ioc (0 : ℝ) 1) := inferInstance
  have hpre_dense : ∀ k : ℕ, Dense (emb ⁻¹' U k) := fun k ↦ by
    rw [dense_iff_inter_open]
    intro V hVo ⟨p, hp⟩
    obtain ⟨_, ⟨q, hqV, rfl⟩, hqU⟩ := dense_iff_inter_open.mp (hUd k) (emb '' V)
      (hemb.isOpenMap V hVo) ⟨emb p, p, hp, rfl⟩
    exact ⟨q, hqV, hqU⟩
  have hinter_dense : Dense (⋂ k : ℕ, emb ⁻¹' U k) :=
    dense_iInter_of_isOpen (fun k ↦ (hUo k).preimage hemb.continuous) hpre_dense
  obtain ⟨p, hpG, hpU⟩ := dense_iff_inter_open.mp hinter_dense (emb ⁻¹' G)
    (hGo.preimage hemb.continuous) ⟨(r₀, s₀), hmem₀⟩
  refine ⟨emb p, hpG, mem_iInter.mpr fun k ↦ ?_⟩
  exact mem_iInter.mp hpU k

private lemma not_frechetUrysohnSpace_cwStarProdI : ¬FrechetUrysohnSpace CWStarProdI := by
  intro hfu
  let ptA (n k : ℕ) : CWStarProdI :=
    (CWStar.pt n ⟨1 / (k + 1 : ℝ), by positivity, by
      rw [div_le_one (by positivity)]; linarith⟩,
     CWStar.pt 0 ⟨1 / (n + 1 : ℝ), by positivity, by
      rw [div_le_one (by positivity)]; linarith⟩)
  let A : Set CWStarProdI := {z | ∃ n k : ℕ, z = ptA n k}
  have hcl : (CWStar.center, CWStar.center) ∈ closure A := by
    rw [mem_closure_iff]
    intro W hWo h0W
    obtain ⟨V₁, V₂, hV₁o, hV₂o, h0V₁, h0V₂, hVsub⟩ :=
      isOpen_prod_iff.mp hWo CWStar.center CWStar.center h0W
    obtain ⟨δ₁, hδ₁, hsub₁⟩ := CWStar.exists_starNbhd_subset hV₁o h0V₁
    obtain ⟨δ₂, hδ₂, hsub₂⟩ := CWStar.exists_starNbhd_subset hV₂o h0V₂
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hδ₂ 0)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (hδ₁ n)
    refine ⟨ptA n k, hVsub (mk_mem_prod (hsub₁ ?_) (hsub₂ ?_)), n, k, rfl⟩
    · exact hk
    · exact hn
  obtain ⟨u, huA, hutend⟩ := hfu.closure_subset_seqClosure A hcl
  choose n k hunk using huA
  -- For each `m`, `(u m).2 = pt 0 (1 / (n m + 1))` converges to `center`, so `n m → ∞`.
  have hn_tend : Tendsto n atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro N
    let V : Set (CWStar (Fin 1)) := CWStar.starNbhd (fun _ ↦ 1 / (N + 1 : ℝ))
    have hVo : IsOpen V := CWStar.isOpen_starNbhd fun _ ↦ by positivity
    have h0V : CWStar.center ∈ V := trivial
    have hev : ∀ᶠ m in atTop, (u m).2 ∈ V :=
      (continuous_snd.tendsto _).comp hutend (hVo.mem_nhds h0V)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp hev
    refine ⟨M, fun m hm ↦ ?_⟩
    have hmem : (u m).2 ∈ V := hM m hm
    rw [hunk m] at hmem
    have hlt : (1 : ℝ) / ((n m : ℝ) + 1) < 1 / ((N : ℝ) + 1) := hmem
    have hlt' : (N : ℝ) + 1 < (n m : ℝ) + 1 := by
      have hpos1 : (0 : ℝ) < (n m : ℝ) + 1 := by positivity
      have hpos2 : (0 : ℝ) < (N : ℝ) + 1 := by positivity
      rwa [one_div_lt_one_div hpos1 hpos2] at hlt
    exact Nat.le_of_lt (Nat.cast_lt (α := ℝ).mp (by linarith))
  -- Therefore each spoke index `j : ℕ` is hit only finitely often, so we can avoid all `u m`.
  have hfin : ∀ j : ℕ, {m : ℕ | n m = j}.Finite := fun j ↦ by
    obtain ⟨M, hM⟩ := (tendsto_atTop_atTop.mp hn_tend) (j + 1)
    refine (Set.finite_lt_nat M).subset fun m hm ↦ ?_
    by_contra hge
    have h1 : j + 1 ≤ n m := hM m (not_lt.mp hge)
    have h2 : n m = j := hm
    omega
  let δ : ℕ → ℝ := fun j ↦
    1 / ((((hfin j).toFinset.sup (fun m ↦ k m) : ℕ) : ℝ) + 2)
  have hδpos : ∀ j : ℕ, 0 < δ j := fun j ↦ by positivity
  let U : Set CWStarProdI := CWStar.starNbhd δ ×ˢ Set.univ
  have hUo : IsOpen U := (CWStar.isOpen_starNbhd hδpos).prod isOpen_univ
  have h0U : (CWStar.center, CWStar.center) ∈ U := ⟨trivial, trivial⟩
  obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp (hutend (hUo.mem_nhds h0U))
  have hmem := (hM M le_rfl).1
  rw [hunk M] at hmem
  have hlt : (1 : ℝ) / ((k M : ℝ) + 1) < δ (n M) := hmem
  have hle_sup : k M ≤ (hfin (n M)).toFinset.sup (fun m ↦ k m) :=
    Finset.le_sup (f := fun m ↦ k m) ((hfin (n M)).mem_toFinset.mpr rfl)
  have hge_denom : (k M : ℝ) + 1 < ((((hfin (n M)).toFinset.sup (fun m ↦ k m) : ℕ) : ℝ)) + 2 := by
    have : (k M : ℝ) ≤ ((((hfin (n M)).toFinset.sup (fun m ↦ k m) : ℕ) : ℝ)) :=
      Nat.cast_le.mpr hle_sup
    linarith
  have hle_inv : δ (n M) ≤ 1 / ((k M : ℝ) + 1) := by
    dsimp [δ]
    exact one_div_le_one_div_of_le (by positivity) hge_denom.le
  linarith

/-- Resolution of TBE-OP-10823: `CWStar ℕ × CWStar (Fin 1)` is a Baire CW-complex that is not
Fréchet–Urysohn. -/
theorem tbe_op_10823 : Curated100Frontier10823 :=
  ⟨CWStarProdI, inferInstance,
    baireSpace_cwStarProdI,
    cwComplexSpace_cwStarProdI,
    not_frechetUrysohnSpace_cwStarProdI⟩

/-- Resolution of TBE-OP-10841: `CWStar ℕ × CWStar (Fin 1)` is a hereditarily separable
CW-complex that is not Fréchet–Urysohn. -/
theorem tbe_op_10841 : Curated100Frontier10841 :=
  ⟨CWStarProdI, inferInstance,
    cwComplexSpace_cwStarProdI,
    hereditarilySeparableSpace_cwStarProdI,
    not_frechetUrysohnSpace_cwStarProdI⟩

end TopologyByExample.OpenProblems.Solutions.Batch51
