/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.SwingleMillerMainClosures
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for dispersion, Fedorchuk, and ultrafilter-attachment spaces

This file proves the remaining main-property closures for the 11 base spaces in:

* `TopologyByExample.Spaces.SmallFedorchuk` (`SmallFedorchuk.Space`, `DoubleSmallFedorchuk.Space`,
  `DoubleFedorchuk.Space`);
* `TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion` (`DispersionTailNat`,
  `CircleDoubledSequence`, `MillerTwoLimitMadPsi`);
* `TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces` (`KnasterOmegaOneTychonoffBouquet`,
  `AttachedKnasterOmegaOneBouquet`, `AttachedKnasterOmegaOneTychonoffBouquet`);
* `TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment` (`UltrafilterCap.fanPoint`,
  `UltrafilterCap.fanPower`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.DispersionFedorchukMainClosures

open OrdinalCombinatorics

/-! ### Part 1: General topological helpers -/

/-- A space containing a nonempty open subspace of second category is itself of second category. -/
theorem not_isMeagre_of_isOpenEmbedding {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : Y → X} (hf : IsOpenEmbedding f) (hY : ¬IsMeagre (univ : Set Y)) :
    ¬IsMeagre (univ : Set X) := by
  intro hX
  apply hY
  rw [isMeagre_iff_countable_union_isNowhereDense] at hX ⊢
  obtain ⟨S, hSnd, hSc, hSuniv⟩ := hX
  refine ⟨(fun s ↦ f ⁻¹' s) '' S, ?_, hSc.image _, ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    have hnd : IsNowhereDense s := hSnd s hs
    rw [IsNowhereDense] at hnd ⊢
    rw [eq_empty_iff_forall_notMem]
    intro y hy
    have h1 : f y ∈ interior (closure s) := by
      have hopen : IsOpen (f '' interior (closure (f ⁻¹' s))) := hf.isOpenMap _ isOpen_interior
      have hsub : f '' interior (closure (f ⁻¹' s)) ⊆ closure s := by
        rintro _ ⟨z, hz, rfl⟩
        have hcl : z ∈ closure (f ⁻¹' s) := interior_subset hz
        exact closure_mono (image_preimage_subset f s)
          (mem_closure_image hf.continuous.continuousAt hcl)
      exact interior_maximal hsub hopen ⟨y, hy, rfl⟩
    rw [hnd] at h1
    exact h1
  · intro y _
    have hy : f y ∈ ⋃₀ S := hSuniv (mem_univ (f y))
    obtain ⟨s, hsS, hys⟩ := mem_sUnion.mp hy
    exact mem_sUnion.mpr ⟨f ⁻¹' s, ⟨s, hsS, rfl⟩, hys⟩

/-- Every nonempty Baire space is of second category. -/
theorem not_isMeagre_of_baireSpace {X : Type*} [TopologicalSpace X] [Nonempty X] [BaireSpace X] :
    ¬IsMeagre (univ : Set X) := by
  intro h
  have hd : Dense ((univ : Set X)ᶜ) := dense_of_mem_residual h
  simp only [compl_univ] at hd
  exact hd.nonempty.elim fun _ hx ↦ hx

/-- Every countably compact regular space is a Baire space. -/
theorem baireSpace_of_countablyCompact_regular {X : Type*} [TopologicalSpace X]
    [CountablyCompactSpace X] [RegularSpace X] : BaireSpace X where
  baire_property f hf_open hf_dense := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    have hstep : ∀ (n : ℕ) (V : Set X), IsOpen V → V.Nonempty →
        ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ V ∩ f n := by
      intro n V hVo hVne
      obtain ⟨x, hxV, hxf⟩ := (hf_dense n).exists_mem_open hVo hVne
      have hmem : V ∩ f n ∈ 𝓝 x := (hVo.inter (hf_open n)).mem_nhds ⟨hxf, hxV⟩
      obtain ⟨C, ⟨hCnhds, hCcl⟩, hCsub⟩ := (closed_nhds_basis x).mem_iff.mp hmem
      obtain ⟨W, hWC, hWo, hxW⟩ := mem_nhds_iff.mp hCnhds
      exact ⟨W, hWo, ⟨x, hxW⟩, (closure_minimal hWC hCcl).trans hCsub⟩
    let seq : ℕ → {V : Set X // IsOpen V ∧ V.Nonempty} :=
      Nat.rec
        (let h := hstep 0 U hUo hUne; ⟨h.choose, h.choose_spec.1, h.choose_spec.2.1⟩)
        (fun n prev ↦
          let h := hstep (n + 1) prev.val prev.property.1 prev.property.2
          ⟨h.choose, h.choose_spec.1, h.choose_spec.2.1⟩)
    have hcl0 : closure (seq 0).val ⊆ U ∩ f 0 := (hstep 0 U hUo hUne).choose_spec.2.2
    have hcl_succ : ∀ n, closure (seq (n + 1)).val ⊆ (seq n).val ∩ f (n + 1) :=
      fun n ↦ (hstep (n + 1) (seq n).val (seq n).property.1 (seq n).property.2).choose_spec.2.2
    have hanti : Antitone (fun n ↦ closure (seq n).val) :=
      antitone_nat_of_succ_le fun n ↦ (hcl_succ n).trans (inter_subset_left.trans subset_closure)
    let y : ℕ → X := fun n ↦ (seq n).property.2.some
    have hy_mem : ∀ n, y n ∈ closure (seq n).val :=
      fun n ↦ subset_closure (seq n).property.2.some_mem
    obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt y (by simp)
    have hx_cl : ∀ n, x ∈ closure (seq n).val := fun n ↦ by
      rw [← isClosed_closure.closure_eq, mem_closure_iff_nhds]
      intro V hV
      rw [MapClusterPt, clusterPt_iff_nonempty] at hx
      have htail : (closure (seq n).val) ∈ Filter.map y atTop := by
        rw [Filter.mem_map, Filter.mem_atTop_sets]
        exact ⟨n, fun k hk ↦ hanti hk (hy_mem k)⟩
      exact hx hV htail
    refine ⟨x, (hcl0 (hx_cl 0)).1, ?_⟩
    rw [mem_iInter]
    intro n
    cases n with
    | zero => exact (hcl0 (hx_cl 0)).2
    | succ k => exact (hcl_succ k (hx_cl (k + 1))).2

/-- Extremal disconnectedness passes to open subspaces. -/
theorem extremallyDisconnected_of_isOpenEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [ExtremallyDisconnected X] {f : Y → X} (hf : IsOpenEmbedding f) :
    ExtremallyDisconnected Y where
  open_closure U hU := by
    have hUo : IsOpen (f '' U) := hf.isOpenMap U hU
    have hcl : IsOpen (closure (f '' U)) := ExtremallyDisconnected.open_closure _ hUo
    have heq : f ⁻¹' closure (f '' U) = closure U := by
      rw [hf.isInducing.closure_eq_preimage_closure_image]
    rw [← heq]
    exact hcl.preimage hf.continuous

/-- Zero-dimensionality passes to subspaces. -/
theorem zeroDimensionalSpace_of_isInducing {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [ZeroDimensionalSpace X] {f : Y → X} (hf : IsInducing f) : ZeroDimensionalSpace Y := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp ‹ZeroDimensionalSpace X›
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen) ?_
  intro y U hyU hUo
  rw [hf.isOpen_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  obtain ⟨W, hWcl, hfyW, hWV⟩ := hB.exists_subset_of_mem_open hyU hVo
  exact ⟨f ⁻¹' W, hWcl.preimage hf.continuous, hfyW, preimage_mono hWV⟩

/-- No infinite countably compact zero-dimensional Hausdorff hereditarily separable space is
extremally disconnected: an infinite sequence of pairwise disjoint nonempty clopen sets and an
uncountable almost-disjoint family on `ℕ` produce an uncountable discrete subspace. -/
theorem not_extremallyDisconnected_of_countablyCompact_zeroDim_heredSep {X : Type}
    [TopologicalSpace X] [T2Space X] [ZeroDimensionalSpace X] [CountablyCompactSpace X]
    [Infinite X] [HereditarilySeparableSpace X] : ¬ExtremallyDisconnected X := by
  intro hed
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp ‹ZeroDimensionalSpace X›
  have hpeel : ∀ S : Set X, IsClopen S → S.Infinite →
      ∃ U : Set X, IsClopen U ∧ U ⊆ S ∧ U.Nonempty ∧ (S \ U).Infinite := by
    intro S hS hSinf
    obtain ⟨x, hxS, y, hyS, hxy⟩ := hSinf.nontrivial
    obtain ⟨V, hVcl, hxV, hyV⟩ :=
      hB.exists_subset_of_mem_open (mem_compl_singleton_iff.mpr hxy) isClosed_singleton.isOpen_compl
    have hSVcl : IsClopen (S ∩ V) := hS.inter hVcl
    have hSVne : (S ∩ V).Nonempty := ⟨x, hxS, hxV⟩
    have hSdiff_ne : (S \ V).Nonempty := ⟨y, hyS, fun hyV' ↦ hyV hyV' rfl⟩
    by_cases hinf : (S \ (S ∩ V)).Infinite
    · exact ⟨S ∩ V, hSVcl, inter_subset_left, hSVne, hinf⟩
    · have hSVinf : (S ∩ V).Infinite := by
        by_contra hfin
        have heq : S = (S ∩ V) ∪ (S \ (S ∩ V)) := by
          ext z; simp only [mem_union, mem_inter_iff, Set.mem_sdiff]; tauto
        exact hSinf (heq ▸ (not_infinite.mp hfin).union (not_infinite.mp hinf))
      refine ⟨S \ V, hS.diff hVcl, sdiff_subset, hSdiff_ne, ?_⟩
      have heq : S \ (S \ V) = S ∩ V := by
        ext z; simp only [Set.mem_sdiff, mem_inter_iff]; tauto
      rw [heq]
      exact hSVinf
  let build : ℕ → {p : Set X × Set X //
      IsClopen p.1 ∧ IsClopen p.2 ∧ p.1 ⊆ p.2 ∧ p.1.Nonempty ∧ (p.2 \ p.1).Infinite} :=
    Nat.rec
      (let h := hpeel univ isClopen_univ infinite_univ
       ⟨(h.choose, univ), h.choose_spec.1, isClopen_univ, h.choose_spec.2.1,
         h.choose_spec.2.2.1, h.choose_spec.2.2.2⟩)
      (fun _ prev ↦
        let R := prev.val.2 \ prev.val.1
        have hRcl : IsClopen R := prev.property.2.1.diff prev.property.1
        let h := hpeel R hRcl prev.property.2.2.2.2
        ⟨(h.choose, R), h.choose_spec.1, hRcl, h.choose_spec.2.1,
          h.choose_spec.2.2.1, h.choose_spec.2.2.2⟩)
  let U : ℕ → Set X := fun n ↦ (build n).val.1
  let R : ℕ → Set X := fun n ↦ (build n).val.2
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ (build n).property.1.isOpen
  have hUne : ∀ n, (U n).Nonempty := fun n ↦ (build n).property.2.2.2.1
  have hR_succ : ∀ n, R (n + 1) = R n \ U n := fun _ ↦ rfl
  have hR_anti : ∀ {m n}, m ≤ n → R n ⊆ R m := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step k _ ih => rw [hR_succ k]; exact sdiff_subset.trans ih
  have hUR : ∀ n, U n ⊆ R n := fun n ↦ (build n).property.2.2.1
  have hUdisj : Pairwise (Disjoint on U) := by
    intro m n hmn
    wlog hlt : m < n generalizing m n
    · exact (this hmn.symm (lt_of_le_of_ne (not_lt.mp hlt) hmn.symm)).symm
    have hsub : U n ⊆ R m \ U m := by
      have h1 : R n ⊆ R (m + 1) := hR_anti hlt
      exact (hUR n).trans (h1.trans (subset_of_eq (hR_succ m)))
    exact disjoint_left.mpr fun x hxm hxn ↦ (hsub hxn).2 hxm
  let a : ℕ → X := fun n ↦ (hUne n).some
  have haU : ∀ n, a n ∈ U n := fun n ↦ (hUne n).some_mem
  obtain ⟨e, he_inj⟩ := exists_injective_nat ℚ
  have hex_seq : ∀ r : ℝ, ∃ f : ℕ → ℚ, Injective f ∧ Tendsto (fun k ↦ (f k : ℝ)) atTop (𝓝 r) := by
    intro r
    have hstep : ∀ n : ℕ, ∃ q : ℚ,
        r + 1 / ((n : ℝ) + 2) < (q : ℝ) ∧ (q : ℝ) < r + 1 / ((n : ℝ) + 1) := by
      intro n
      apply exists_rat_btwn
      have : (1 : ℝ) / ((n : ℝ) + 2) < 1 / ((n : ℝ) + 1) :=
        one_div_lt_one_div_of_lt (by positivity) (by linarith)
      linarith
    choose f hf1 hf2 using hstep
    refine ⟨f, ?_, ?_⟩
    · intro m n hmn
      by_contra hne
      wlog hlt : m < n generalizing m n
      · exact this hmn.symm (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
      have hle : (m : ℝ) + 2 ≤ (n : ℝ) + 1 := by exact_mod_cast (show m + 2 ≤ n + 1 by omega)
      have hdiv : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((m : ℝ) + 2) :=
        one_div_le_one_div_of_le (by positivity) hle
      have h1 := hf1 m
      have h2 := hf2 n
      rw [hmn] at h1
      linarith
    · refine tendsto_of_tendsto_of_tendsto_of_le_of_le
        (g := fun _ : ℕ ↦ r) (h := fun n : ℕ ↦ r + 1 / ((n : ℝ) + 1)) tendsto_const_nhds ?_ ?_ ?_
      · simpa using tendsto_const_nhds.add
          (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
      · intro n; exact (by linarith [hf1 n, (show (0 : ℝ) < 1 / ((n : ℝ) + 2) by positivity)])
      · intro n; exact (hf2 n).le
  choose seq hseq_inj hseq_tendsto using hex_seq
  let M : ℝ → Set ℕ := fun r ↦ range (e ∘ seq r)
  have hM_inf : ∀ r, (M r).Infinite := fun r ↦
    infinite_range_of_injective (he_inj.comp (hseq_inj r))
  have hM_ad : ∀ {r₁ r₂ : ℝ}, r₁ ≠ r₂ → (M r₁ ∩ M r₂).Finite := by
    intro r₁ r₂ hne
    obtain ⟨V₁, V₂, hV₁o, hV₂o, hr₁, hr₂, hVdisj⟩ := t2_separation hne
    obtain ⟨N₁, hN₁⟩ := eventually_atTop.mp ((hseq_tendsto r₁).eventually (hV₁o.mem_nhds hr₁))
    obtain ⟨N₂, hN₂⟩ := eventually_atTop.mp ((hseq_tendsto r₂).eventually (hV₂o.mem_nhds hr₂))
    have hsub : M r₁ ∩ M r₂ ⊆ (e ∘ seq r₁) '' (Finset.range N₁ : Set ℕ) ∪
        (e ∘ seq r₂) '' (Finset.range N₂ : Set ℕ) := by
      rintro n ⟨⟨k₁, rfl⟩, ⟨k₂, hk₂⟩⟩
      by_cases h1 : k₁ < N₁
      · exact Or.inl ⟨k₁, Finset.mem_range.mpr h1, rfl⟩
      · by_cases h2 : k₂ < N₂
        · exact Or.inr ⟨k₂, Finset.mem_range.mpr h2, hk₂⟩
        · exfalso
          have hq : seq r₁ k₁ = seq r₂ k₂ := he_inj hk₂.symm
          have hm1 : (seq r₁ k₁ : ℝ) ∈ V₁ := hN₁ k₁ (not_lt.mp h1)
          have hm2 : (seq r₁ k₁ : ℝ) ∈ V₂ := hq ▸ hN₂ k₂ (not_lt.mp h2)
          exact disjoint_left.mp hVdisj hm1 hm2
    exact (((Finset.finite_toSet _).image _).union ((Finset.finite_toSet _).image _)).subset hsub
  have ha_inj : Injective a := fun m n hmn ↦ by
    by_contra hne
    exact disjoint_left.mp (hUdisj hne) (haU m) (hmn ▸ haU n)
  have hex_p : ∀ r : ℝ, ∃ p : X, AccPt p (𝓟 (a '' M r)) := fun r ↦ by
    obtain ⟨p, -, hp⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_univ _) ((hM_inf r).image ha_inj.injOn)
    exact ⟨p, hp⟩
  choose p hp_acc using hex_p
  let W : ℝ → Set X := fun r ↦ closure (⋃ n ∈ M r, U n)
  have hWo : ∀ r, IsOpen (W r) := fun r ↦
    ExtremallyDisconnected.open_closure _ (isOpen_biUnion fun n _ ↦ hUo n)
  have hpW : ∀ r, p r ∈ W r := fun r ↦ by
    have hmem : p r ∈ closure (a '' M r) := accPt_iff_nhds.mp (hp_acc r) |> fun h ↦
      mem_closure_iff_nhds.mpr fun V hV ↦ by
        obtain ⟨y, hy, _⟩ := h V hV
        exact ⟨y, hy⟩
    refine closure_mono ?_ hmem
    rintro _ ⟨n, hn, rfl⟩
    exact mem_biUnion hn (haU n)
  have hp_not_W : ∀ {r₁ r₂ : ℝ}, r₁ ≠ r₂ → p r₂ ∉ W r₁ := by
    intro r₁ r₂ hne hmem
    let F : Set ℕ := M r₁ ∩ M r₂
    have hFfin : F.Finite := hM_ad hne
    let G₁ : Set X := ⋃ n ∈ M r₁, U n
    let G₂ : Set X := ⋃ n ∈ M r₂ \ F, U n
    have hG₂o : IsOpen G₂ := isOpen_biUnion fun n _ ↦ hUo n
    have hGdisj : Disjoint G₁ G₂ := by
      rw [Set.disjoint_left]
      rintro x hx₁ hx₂
      rw [mem_iUnion₂] at hx₁ hx₂
      obtain ⟨n₁, hn₁, hxU₁⟩ := hx₁
      obtain ⟨n₂, hn₂, hxU₂⟩ := hx₂
      have hne' : n₁ ≠ n₂ := fun heq ↦ hn₂.2 ⟨heq ▸ hn₁, hn₂.1⟩
      exact disjoint_left.mp (hUdisj hne') hxU₁ hxU₂
    have hp₂G₂ : p r₂ ∈ closure G₂ := by
      rw [mem_closure_iff_nhds]
      intro V hV
      have hp_not_a : ∀ n, p r₂ ≠ a n := by
        intro n heq
        obtain ⟨y, ⟨hyU, ⟨k, -, rfl⟩⟩, hyne⟩ :=
          accPt_iff_nhds.mp (hp_acc r₂) (U n) ((hUo n).mem_nhds (heq ▸ haU n))
        have hkn : k = n := by
          by_contra hne'
          exact disjoint_left.mp (hUdisj hne') (haU k) hyU
        exact hyne (by rw [hkn, heq])
      have hp_not_F : p r₂ ∉ a '' F := by
        rintro ⟨n, -, hn⟩
        exact hp_not_a n hn.symm
      have hV' : V \ (a '' F) ∈ 𝓝 (p r₂) :=
        inter_mem hV ((hFfin.image a).isClosed.isOpen_compl.mem_nhds hp_not_F)
      obtain ⟨y, ⟨hyV', ⟨n, hnM₂, rfl⟩⟩, _⟩ := accPt_iff_nhds.mp (hp_acc r₂) _ hV'
      have hnnotF : n ∉ F := fun hnF ↦ hyV'.2 ⟨n, hnF, rfl⟩
      exact ⟨a n, hyV'.1, mem_biUnion ⟨hnM₂, hnnotF⟩ (haU n)⟩
    obtain ⟨z, hzW₁, hzG₂⟩ := mem_closure_iff.mp hp₂G₂ (W r₁) (hWo r₁) hmem
    obtain ⟨w, hwG₂, hwG₁⟩ := mem_closure_iff.mp hzW₁ G₂ hG₂o hzG₂
    exact disjoint_left.mp hGdisj hwG₁ hwG₂
  have hp_inj : Injective p := fun r₁ r₂ h ↦ by
    by_contra hne
    exact hp_not_W hne (h ▸ hpW r₁)
  have : SeparableSpace (range p) := HereditarilySeparableSpace.out (range p)
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (range p)
  have hsurj : range p ⊆ Subtype.val '' D := by
    rintro _ ⟨r, rfl⟩
    have hopen : IsOpen ((Subtype.val : range p → X) ⁻¹' W r) :=
      (hWo r).preimage continuous_subtypeVal
    have hne : ((Subtype.val : range p → X) ⁻¹' W r).Nonempty :=
      ⟨⟨p r, mem_range_self r⟩, hpW r⟩
    obtain ⟨⟨x, ⟨r', rfl⟩⟩, hxD, hxW⟩ := hDd.exists_mem_open hopen hne
    have hrr' : r = r' := by
      by_contra hne'
      exact hp_not_W hne' hxW
    subst hrr'
    exact ⟨⟨p r, mem_range_self r⟩, hxD, rfl⟩
  have hcount : (range p).Countable := (hDc.image Subtype.val).mono hsurj
  have hle : #ℝ ≤ ℵ₀ := by
    calc #ℝ ≤ #(range p) := Cardinal.mk_le_of_injective (f := fun r ↦ ⟨p r, mem_range_self r⟩)
          fun r₁ r₂ h ↦ hp_inj (congrArg Subtype.val h)
      _ ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr (Set.countable_coe_iff.mpr hcount)
  exact not_le_of_gt (by rw [Cardinal.mk_real]; exact Cardinal.aleph0_lt_continuum) hle

/-! ### Part 2: `SmallFedorchuk`, `DoubleSmallFedorchuk`, `DoubleFedorchuk` -/

namespace SmallFedorchukClosures

/-- `SmallFedorchuk.Space d` is zero-dimensional as a subspace of `Fedorchuk.Space d`. -/
theorem zeroDimensionalSpace (d : Diamond) : ZeroDimensionalSpace (SmallFedorchuk.Space d) :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- `SmallFedorchuk.Space d` is completely normal as a subspace of `Fedorchuk.Space d`. -/
theorem completelyNormalSpace (d : Diamond) : CompletelyNormalSpace (SmallFedorchuk.Space d) :=
  IsInducing.subtypeVal.completelyNormalSpace

/-- `SmallFedorchuk.Space d` is separable, as `Fedorchuk.Space d` is hereditarily separable. -/
theorem separableSpace (d : Diamond) : SeparableSpace (SmallFedorchuk.Space d) :=
  HereditarilySeparableSpace.out (SmallFedorchuk.carrier d)

/-- Under `Diamond` (which implies CH), `SmallFedorchuk.Space d` has cardinality `𝔠`. -/
theorem cardinality_c (d : Diamond) : #(SmallFedorchuk.Space d) = 𝔠 := by
  apply le_antisymm (SmallFedorchuk.cardinalityAtMostContinuum d)
  rw [Diamond.continuum_hypothesis d]
  by_contra hlt
  push Not at hlt
  have hle : #(SmallFedorchuk.Space d) ≤ ℵ₀ := Order.le_of_lt_succ (by simpa using hlt)
  have : Countable (SmallFedorchuk.Space d) := Cardinal.mk_le_aleph0_iff.mp hle
  have : CountablyCompactSpace (SmallFedorchuk.Space d) := SmallFedorchuk.countablyCompactSpace d
  have : CompactSpace (SmallFedorchuk.Space d) := by
    classical
    rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
    intro ι U hUo hUcov
    obtain ⟨t, htc, htcov⟩ := isLindelof_univ.elim_countable_subcover U hUo hUcov
    by_cases htne : t.Nonempty
    · obtain ⟨f, hf⟩ := htc.exists_eq_range htne
      by_contra hno
      push Not at hno
      have hne_rem : ∀ n : ℕ, ∃ x : SmallFedorchuk.Space d, x ∉ ⋃ k ∈ Finset.range n, U (f k) := by
        intro n
        by_contra hall
        push Not at hall
        apply hno ((Finset.range n).image f)
        intro x _
        obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp (hall x)
        exact mem_iUnion₂.mpr ⟨f k, Finset.mem_image_of_mem f hk, hxk⟩
      choose y hy using hne_rem
      obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt y (by simp)
      have hx' : x ∈ ⋃ i ∈ t, U i := htcov (mem_univ x)
      rw [mem_iUnion₂] at hx'
      obtain ⟨i, hit, hxi⟩ := hx'
      rw [hf] at hit
      obtain ⟨m, rfl⟩ := hit
      rw [MapClusterPt, clusterPt_iff_nonempty] at hx
      have htail : (U (f m))ᶜ ∈ Filter.map y atTop := by
        rw [Filter.mem_map, Filter.mem_atTop_sets]
        exact ⟨m + 1, fun n hn hyn ↦ hy n (mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr hn, hyn⟩)⟩
      obtain ⟨z, hz1, hz2⟩ := hx ((hUo (f m)).mem_nhds hxi) htail
      exact hz2 hz1
    · rw [Set.not_nonempty_iff_eq_empty] at htne
      refine ⟨∅, fun x hx ↦ ?_⟩
      have := htcov hx
      simp only [htne, mem_empty_iff_false, iUnion_of_empty, iUnion_empty] at this
  have : AnticompactSpace (SmallFedorchuk.Space d) := SmallFedorchuk.anticompactSpace d
  have hfin : (univ : Set (SmallFedorchuk.Space d)).Finite :=
    AnticompactSpace.finite_of_isCompact univ isCompact_univ
  exact SmallFedorchuk.not_finite d (Set.finite_univ_iff.mp hfin)

/-- Every infinite countably compact regular scattered space has a nontrivial convergent sequence;
since `SmallFedorchuk.Space d` is sequentially discrete, it is not scattered. -/
theorem not_scatteredSpace (d : Diamond) : ¬ScatteredSpace (SmallFedorchuk.Space d) := by
  intro hscat
  have : ZeroDimensionalSpace (SmallFedorchuk.Space d) := zeroDimensionalSpace d
  have : CountablyCompactSpace (SmallFedorchuk.Space d) := SmallFedorchuk.countablyCompactSpace d
  have : Infinite (SmallFedorchuk.Space d) :=
    not_finite_iff_infinite.mp (SmallFedorchuk.not_finite d)
  have : SequentiallyDiscreteSpace (SmallFedorchuk.Space d) := by
    refine ⟨fun u x hx ↦ ?_⟩
    have ht := (continuous_subtypeVal.tendsto x).comp hx
    exact ((SmallFedorchuk.sequentiallyDiscrete_ambient d).eventually_eq_of_tendsto _ _ ht).mono
      fun _ he ↦ Subtype.ext he
  let I : Set (SmallFedorchuk.Space d) := {x | IsOpen ({x} : Set (SmallFedorchuk.Space d))}
  have hIc_ne : Iᶜ.Nonempty := by
    by_contra hE
    rw [Set.not_nonempty_iff_eq_empty, compl_empty_iff] at hE
    have hdis : DiscreteTopology (SmallFedorchuk.Space d) :=
      discreteTopology_iff_forall_isOpen.mpr fun s ↦ by
        rw [← biUnion_of_singleton s]
        exact isOpen_biUnion fun x _ ↦ by
          have : x ∈ I := hE ▸ mem_univ x
          exact this
    obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_refl _) (infinite_univ : (univ : Set (SmallFedorchuk.Space d)).Infinite)
    rw [accPt_iff_nhds] at hx
    have hxI : IsOpen ({x} : Set (SmallFedorchuk.Space d)) := by
      have : x ∈ I := hE ▸ mem_univ x
      exact this
    obtain ⟨y, hy, hne⟩ := hx {x} (hxI.mem_nhds rfl)
    exact hne (mem_singleton_iff.mp hy.1)
  obtain ⟨q, hqIc, U₀, hU₀, hU₀inter⟩ :=
    (scatteredSpace_iff_exists_isolated.mp hscat) Iᶜ hIc_ne
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
    ‹ZeroDimensionalSpace (SmallFedorchuk.Space d)›
  obtain ⟨W₀, hW₀U₀, hW₀o, hqW₀⟩ := mem_nhds_iff.mp hU₀
  obtain ⟨V, hVclopen, hqV, hVW₀⟩ := hB.exists_subset_of_mem_open hqW₀ hW₀o
  have hVU₀ : V ⊆ U₀ := hVW₀.trans hW₀U₀
  have hVinter : V ∩ Iᶜ = {q} := by
    apply Subset.antisymm
    · exact (inter_subset_inter_left Iᶜ hVU₀).trans hU₀inter
    · exact singleton_subset_iff.mpr ⟨hqV, hqIc⟩
  have hVdiff_inf : (V \ {q}).Infinite := by
    by_contra hfin
    have hqopen : IsOpen ({q} : Set (SmallFedorchuk.Space d)) := by
      have : ({q} : Set (SmallFedorchuk.Space d)) = V \ (V \ {q}) := by
        ext x; by_cases hxq : x = q <;> simp [hxq, hqV]
      rw [this]
      exact hVclopen.isOpen.sdiff (not_infinite.mp hfin).isClosed
    exact hqIc hqopen
  have : Infinite ↥(V \ {q}) := hVdiff_inf.to_subtype
  let e : ℕ ↪ ↥(V \ {q}) := Infinite.natEmbedding ↥(V \ {q})
  let u : ℕ → SmallFedorchuk.Space d := fun n ↦ (e n).val
  have hu_inj : Injective u := Subtype.val_injective.comp e.injective
  have hu_tendsto : Tendsto u atTop (𝓝 q) := by
    rw [tendsto_nhds]
    intro W hWo hqW
    by_contra hnot
    have hinf_idx : {n : ℕ | u n ∉ W}.Infinite := by
      rw [Filter.mem_atTop_sets] at hnot
      push Not at hnot
      exact Set.infinite_of_forall_exists_gt fun m ↦ by
        obtain ⟨n, hn, hnu⟩ := hnot (m + 1)
        exact ⟨n, hnu, by omega⟩
    let S : Set (SmallFedorchuk.Space d) := u '' {n : ℕ | u n ∉ W}
    have hSinf : S.Infinite := hinf_idx.image hu_inj.injOn
    have hSV : S ⊆ V \ W := by
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨(e n).property.1, hn⟩
    have hcl : IsClosed (V \ W) := hVclopen.isClosed.sdiff hWo
    have hcc : IsCountablyCompact (V \ W) :=
      CountablyCompactSpace.isCountablyCompact_univ.of_isClosed_subset hcl (subset_univ _)
    obtain ⟨p, hpVW, hpacc⟩ := hcc.exists_accPt_of_infinite hSV hSinf
    have hp_ne_q : p ≠ q := fun hpq ↦ hpVW.2 (hpq ▸ hqW)
    have hpI : IsOpen ({p} : Set (SmallFedorchuk.Space d)) := by
      by_contra hpIc
      have : p ∈ V ∩ Iᶜ := ⟨hpVW.1, hpIc⟩
      rw [hVinter] at this
      exact hp_ne_q (mem_singleton_iff.mp this)
    rw [accPt_iff_nhds] at hpacc
    obtain ⟨y, hy, hyne⟩ := hpacc {p} (hpI.mem_nhds rfl)
    exact hyne (mem_singleton_iff.mp hy.1)
  have hev := SequentiallyDiscreteSpace.eventually_eq_of_tendsto u q hu_tendsto
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  have heq : u N = u (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  exact (Nat.ne_of_lt (Nat.lt_succ_self N)) (hu_inj heq)

/-- `SmallFedorchuk.Space d` is not extremally disconnected. -/
theorem not_extremallyDisconnected (d : Diamond) :
    ¬ExtremallyDisconnected (SmallFedorchuk.Space d) := by
  have : ZeroDimensionalSpace (SmallFedorchuk.Space d) := zeroDimensionalSpace d
  have : CountablyCompactSpace (SmallFedorchuk.Space d) := SmallFedorchuk.countablyCompactSpace d
  have : Infinite (SmallFedorchuk.Space d) :=
    not_finite_iff_infinite.mp (SmallFedorchuk.not_finite d)
  have : HereditarilySeparableSpace (SmallFedorchuk.Space d) := by
    refine ⟨fun s ↦ ?_⟩
    have : SeparableSpace (Subtype.val '' s : Set (Fedorchuk.Space d)) :=
      HereditarilySeparableSpace.out _
    let g : (Subtype.val '' s : Set (Fedorchuk.Space d)) → s := fun y ↦
      ⟨⟨y.val, y.property.choose_spec.2 ▸ y.property.choose.property⟩, by
        have h := y.property.choose_spec.2
        have h' : (⟨y.val, h ▸ y.property.choose.property⟩ : SmallFedorchuk.Space d) =
            y.property.choose := Subtype.ext h.symm
        rw [h']; exact y.property.choose_spec.1⟩
    have hg_surj : Surjective g := fun x ↦ ⟨⟨x.val.val, ⟨x.val, x.property, rfl⟩⟩, by
      apply Subtype.ext; apply Subtype.ext; rfl⟩
    have hg_cont : Continuous g :=
      Continuous.subtype_mk (Continuous.subtype_mk continuous_subtypeVal _) _
    exact hg_surj.denseRange.separableSpace hg_cont
  exact not_extremallyDisconnected_of_countablyCompact_zeroDim_heredSep

end SmallFedorchukClosures

/-! ### General helpers for `WithOrigins X p Bool` -/

/-- Doubling a point of a separable T₁ space preserves separability. -/
theorem withOrigins_separableSpace {X : Type*} [TopologicalSpace X] [T1Space X] [SeparableSpace X]
    {p : X} : SeparableSpace (WithOrigins X p Bool) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  refine ⟨⟨WithOrigins.chart (p := p) false '' D ∪ {WithOrigins.mk (p := p) p true},
    (hDc.image _).union (countable_singleton _), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨y, hyU⟩ := hUne
  obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk y
  cases i with
  | false =>
    have hpre_o : IsOpen (WithOrigins.chart (p := p) false ⁻¹' U) :=
      hUo.preimage (WithOrigins.isOpenEmbedding_chart (p := p) false).continuous
    obtain ⟨d, hdU, hdD⟩ := hDd.exists_mem_open hpre_o ⟨x, hyU⟩
    exact ⟨WithOrigins.chart (p := p) false d, hdD, Or.inl ⟨d, hdU, rfl⟩⟩
  | true =>
    by_cases hxp : x = p
    · subst x
      exact ⟨WithOrigins.mk (p := p) p true, hyU, Or.inr rfl⟩
    · have hpre_o : IsOpen (WithOrigins.chart (p := p) false ⁻¹' U) :=
        hUo.preimage (WithOrigins.isOpenEmbedding_chart (p := p) false).continuous
      have hx_mem : x ∈ WithOrigins.chart (p := p) false ⁻¹' U := by
        change WithOrigins.mk (p := p) x false ∈ U
        rwa [WithOrigins.mk_eq_mk_of_ne hxp false true]
      obtain ⟨d, hdU, hdD⟩ := hDd.exists_mem_open hpre_o ⟨x, hx_mem⟩
      exact ⟨WithOrigins.chart (p := p) false d, hdD, Or.inl ⟨d, hdU, rfl⟩⟩

/-- Doubling a point of a totally disconnected T₁ space preserves total disconnectedness. -/
theorem withOrigins_totallyDisconnectedSpace {X : Type*} [TopologicalSpace X] [T1Space X]
    [TotallyDisconnectedSpace X] {p : X} : TotallyDisconnectedSpace (WithOrigins X p Bool) where
  isTotallyDisconnected_univ := by
    intro s _ hs
    have hproj : (WithOrigins.proj '' s).Subsingleton :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
        (hs.image WithOrigins.proj WithOrigins.continuous_proj.continuousOn)
    intro a ha b hb
    have hpeq : WithOrigins.proj a = WithOrigins.proj b :=
      hproj (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
    obtain ⟨xa, ia, rfl⟩ := WithOrigins.exists_mk a
    obtain ⟨xb, ib, rfl⟩ := WithOrigins.exists_mk b
    simp only [WithOrigins.proj_mk] at hpeq
    subst xb
    by_cases hxp : xa = p
    · subst xa
      by_contra hne
      have hsub : s ⊆ {WithOrigins.mk (p := p) p false} ∪ {WithOrigins.mk (p := p) p true} := by
        intro z hz
        obtain ⟨xz, iz, rfl⟩ := WithOrigins.exists_mk z
        have hxz : xz = p := by
          have := hproj (mem_image_of_mem _ hz) (mem_image_of_mem _ ha)
          simpa only [WithOrigins.proj_mk] using this
        subst xz
        cases iz <;> simp
      have hdisj : Disjoint (s ∩ range (WithOrigins.chart (p := p) false))
          (s ∩ range (WithOrigins.chart (p := p) true)) := by
        rw [Set.disjoint_left]
        rintro z ⟨hzs, ⟨x₁, hx₁⟩⟩ ⟨_, ⟨x₂, hx₂⟩⟩
        have hxz : WithOrigins.proj z = p := by
          have := hproj (mem_image_of_mem _ hzs) (mem_image_of_mem _ ha)
          simpa only [WithOrigins.proj_mk] using this
        have hx1p : x₁ = p := by
          have := congrArg WithOrigins.proj hx₁
          simpa only [WithOrigins.chart_apply, WithOrigins.proj_mk, hxz] using this
        have hx2p : x₂ = p := by
          have := congrArg WithOrigins.proj hx₂
          simpa only [WithOrigins.chart_apply, WithOrigins.proj_mk, hxz] using this
        subst x₁; subst x₂
        exact Bool.false_ne_true (WithOrigins.origin_injective (hx₁.trans hx₂.symm))
      have hcov : s ⊆ range (WithOrigins.chart (p := p) false) ∪
          range (WithOrigins.chart (p := p) true) := by
        intro z hz
        rcases hsub hz with rfl | rfl
        · exact Or.inl ⟨p, rfl⟩
        · exact Or.inr ⟨p, rfl⟩
      have hne_f : (s ∩ range (WithOrigins.chart (p := p) false)).Nonempty := by
        cases ia with
        | false => exact ⟨_, ha, ⟨p, rfl⟩⟩
        | true =>
          cases ib with
          | false => exact ⟨_, hb, ⟨p, rfl⟩⟩
          | true => exact (hne rfl).elim
      have hne_t : (s ∩ range (WithOrigins.chart (p := p) true)).Nonempty := by
        cases ia with
        | true => exact ⟨_, ha, ⟨p, rfl⟩⟩
        | false =>
          cases ib with
          | true => exact ⟨_, hb, ⟨p, rfl⟩⟩
          | false => exact (hne rfl).elim
      have ⟨z, hzs, hz1, hz2⟩ := hs _ _ (WithOrigins.isOpen_range_chart (p := p) false)
        (WithOrigins.isOpen_range_chart (p := p) true) hcov hne_f hne_t
      exact disjoint_left.mp hdisj ⟨hzs, hz1⟩ ⟨hzs, hz2⟩
    · exact WithOrigins.mk_eq_mk_of_ne hxp ia ib

/-- Doubling a non-isolated point breaks semiregularity. -/
theorem withOrigins_not_semiregularSpace {X : Type*} [TopologicalSpace X] [T1Space X] {p : X}
    (hp : (𝓝[≠] p).NeBot) : ¬SemiregularSpace (WithOrigins X p Bool) := by
  intro hsr
  have hbasis := hsr.isTopologicalBasis
  have hopen : IsOpen (range (WithOrigins.chart (p := p) false)) :=
    WithOrigins.isOpen_range_chart (p := p) false
  have hmem : WithOrigins.mk (p := p) p false ∈ range (WithOrigins.chart (p := p) false) :=
    ⟨p, rfl⟩
  obtain ⟨U, hUreg, hmemU, hUsub⟩ := hbasis.exists_subset_of_mem_open hmem hopen
  have hUo : IsOpen U := by
    have : interior (closure U) = U := hUreg
    rw [← this]
    exact isOpen_interior
  let V : Set X := WithOrigins.chart (p := p) false ⁻¹' U
  have hVo : IsOpen V := hUo.preimage (WithOrigins.isOpenEmbedding_chart (p := p) false).continuous
  have hpV : p ∈ V := hmemU
  have hproj_sub : WithOrigins.proj ⁻¹' V ⊆ closure U := by
    intro z hz
    obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
    simp only [mem_preimage, WithOrigins.proj_mk] at hz
    by_cases hxp : x = p
    · subst x
      cases i with
      | false => exact subset_closure hz
      | true =>
        rw [mem_closure_iff]
        intro W hWo hWmem
        let W' : Set X := WithOrigins.chart (p := p) true ⁻¹' W
        have hW'o : IsOpen W' :=
          hWo.preimage (WithOrigins.isOpenEmbedding_chart (p := p) true).continuous
        have hpW' : p ∈ W' := hWmem
        have hVW' : V ∩ W' ∈ 𝓝 p := (hVo.inter hW'o).mem_nhds ⟨hpV, hpW'⟩
        obtain ⟨q, ⟨hqV, hqW'⟩, hqp⟩ :=
          hp.nonempty_of_mem (inter_mem (nhdsWithin_le_nhds hVW') self_mem_nhdsWithin)
        have heq : WithOrigins.mk (p := p) q false = WithOrigins.mk q true :=
          WithOrigins.mk_eq_mk_of_ne hqp false true
        exact ⟨WithOrigins.mk (p := p) q false, heq ▸ hqW', hqV⟩
    · have heq : WithOrigins.mk (p := p) x i = WithOrigins.mk x false :=
        WithOrigins.mk_eq_mk_of_ne hxp i false
      exact subset_closure (heq ▸ hz)
  have hproj_open : IsOpen (WithOrigins.proj (X := X) (p := p) (I := Bool) ⁻¹' V) :=
    hVo.preimage WithOrigins.continuous_proj
  have ht_int : WithOrigins.mk (p := p) p true ∈ interior (closure U) :=
    interior_maximal hproj_sub hproj_open (by simp only [mem_preimage, WithOrigins.proj_mk, hpV])
  rw [show interior (closure U) = U from hUreg] at ht_int
  obtain ⟨x, hx⟩ := hUsub ht_int
  have hxp : x = p := by
    have := congrArg WithOrigins.proj hx
    simpa only [WithOrigins.chart_apply, WithOrigins.proj_mk] using this
  subst x
  exact Bool.false_ne_true (WithOrigins.origin_injective hx)

/-- If `{p}` is open in a Hausdorff space `X`, then `WithOrigins X p Bool` is Hausdorff. -/
theorem withOrigins_t2Space_of_isOpen_singleton {X : Type*} [TopologicalSpace X] [T2Space X]
    {p : X} (hopen : IsOpen ({p} : Set X)) : T2Space (WithOrigins X p Bool) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hpx : WithOrigins.proj x = WithOrigins.proj y
  · obtain ⟨xa, ia, rfl⟩ := WithOrigins.exists_mk x
    obtain ⟨xb, ib, rfl⟩ := WithOrigins.exists_mk y
    simp only [WithOrigins.proj_mk] at hpx
    subst xb
    have hxp : xa = p := by
      by_contra hne
      exact hxy (WithOrigins.mk_eq_mk_of_ne hne ia ib)
    subst xa
    have hopen_orig : ∀ i : Bool, IsOpen ({WithOrigins.origin (X := X) (p := p) i} :
        Set (WithOrigins X p Bool)) := fun i ↦ by
      have heq : ({WithOrigins.origin (X := X) (p := p) i} : Set (WithOrigins X p Bool)) =
          WithOrigins.chart (p := p) i '' {p} := by
        ext z; simp only [WithOrigins.origin, mem_singleton_iff, WithOrigins.chart_apply,
            image_singleton]
      rw [heq]
      exact (WithOrigins.isOpenEmbedding_chart (p := p) i).isOpenMap _ hopen
    exact ⟨_, _, hopen_orig ia, hopen_orig ib, rfl, rfl, disjoint_singleton.mpr hxy⟩
  · obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hpx
    exact ⟨WithOrigins.proj ⁻¹' U, WithOrigins.proj ⁻¹' V,
      hUo.preimage WithOrigins.continuous_proj, hVo.preimage WithOrigins.continuous_proj,
      hxU, hyV, hUV.preimage _⟩

/-- Cardinality of `WithOrigins X p Bool` equals `#X` for infinite `X`. -/
theorem withOrigins_card_eq {X : Type*} [Infinite X] {p : X} :
    #(WithOrigins X p Bool) = #X := by
  apply le_antisymm
  · have hsurj : Surjective (fun z : X × Bool ↦ WithOrigins.mk (p := p) z.1 z.2) := fun y ↦ by
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk y
      exact ⟨(x, i), rfl⟩
    calc #(WithOrigins X p Bool) ≤ #(X × Bool) := Cardinal.mk_le_of_surjective hsurj
      _ = #X * 2 := by simp only [Cardinal.mk_prod, Cardinal.lift_uzero, Cardinal.mk_fintype,
          Fintype.card_bool, Nat.cast_ofNat, Cardinal.lift_ofNat]
      _ = #X := Cardinal.mul_eq_left (Cardinal.aleph0_le_mk X)
          ((by norm_num : (2 : Cardinal) ≤ ℵ₀).trans (Cardinal.aleph0_le_mk X)) (by norm_num)
  · exact Cardinal.mk_le_of_injective (WithOrigins.chart_injective (p := p) false)

namespace DoubleSmallFedorchukClosures

theorem cardinality_c (d : Diamond) : #(DoubleSmallFedorchuk.Space d) = 𝔠 := by
  have : Infinite (SmallFedorchuk.Space d) :=
    not_finite_iff_infinite.mp (SmallFedorchuk.not_finite d)
  rw [withOrigins_card_eq, SmallFedorchukClosures.cardinality_c d]

theorem separableSpace (d : Diamond) : SeparableSpace (DoubleSmallFedorchuk.Space d) := by
  have : SeparableSpace (SmallFedorchuk.Space d) := SmallFedorchukClosures.separableSpace d
  exact withOrigins_separableSpace

theorem totallyDisconnectedSpace (d : Diamond) :
    TotallyDisconnectedSpace (DoubleSmallFedorchuk.Space d) := by
  have : ZeroDimensionalSpace (SmallFedorchuk.Space d) :=
    SmallFedorchukClosures.zeroDimensionalSpace d
  exact withOrigins_totallyDisconnectedSpace

theorem not_scatteredSpace (d : Diamond) :
    ¬ScatteredSpace (DoubleSmallFedorchuk.Space d) := fun _ ↦
  SmallFedorchukClosures.not_scatteredSpace d
    (ScatteredSpace.of_injective
      (WithOrigins.chart_injective (p := DoubleSmallFedorchuk.point d) false)
      (WithOrigins.isOpenEmbedding_chart (p := DoubleSmallFedorchuk.point d) false).continuous)

theorem not_extremallyDisconnected (d : Diamond) :
    ¬ExtremallyDisconnected (DoubleSmallFedorchuk.Space d) := fun _ ↦
  SmallFedorchukClosures.not_extremallyDisconnected d
    (extremallyDisconnected_of_isOpenEmbedding
      (WithOrigins.isOpenEmbedding_chart (p := DoubleSmallFedorchuk.point d) false))

theorem secondCategory (d : Diamond) : ¬IsMeagre (univ : Set (DoubleSmallFedorchuk.Space d)) := by
  have : ZeroDimensionalSpace (SmallFedorchuk.Space d) :=
    SmallFedorchukClosures.zeroDimensionalSpace d
  have : CountablyCompactSpace (SmallFedorchuk.Space d) := SmallFedorchuk.countablyCompactSpace d
  have : Nonempty (SmallFedorchuk.Space d) := SmallFedorchuk.nonempty d
  have : BaireSpace (SmallFedorchuk.Space d) := baireSpace_of_countablyCompact_regular
  exact not_isMeagre_of_isOpenEmbedding
    (WithOrigins.isOpenEmbedding_chart (p := DoubleSmallFedorchuk.point d) false)
    not_isMeagre_of_baireSpace

theorem not_semiregularSpace (d : Diamond) :
    ¬SemiregularSpace (DoubleSmallFedorchuk.Space d) := by
  have hp : (𝓝[≠] DoubleSmallFedorchuk.point d).NeBot := by
    by_contra h
    rw [not_neBot] at h
    have hopen : IsOpen ({DoubleSmallFedorchuk.point d} : Set (SmallFedorchuk.Space d)) := by
      rw [isOpen_singleton_iff_nhds_eq_pure]
      exact le_antisymm (by
        intro s hs
        have h1 : s ∈ 𝓝[≠] DoubleSmallFedorchuk.point d := by rw [h]; exact trivial
        rw [mem_nhdsWithin] at h1
        obtain ⟨U, hUo, hpU, hUs⟩ := h1
        refine Filter.mem_of_superset (hUo.mem_nhds hpU) fun x hx ↦ ?_
        by_cases hxp : x = DoubleSmallFedorchuk.point d
        · exact hxp ▸ hs
        · exact hUs ⟨hx, hxp⟩) (pure_le_nhds _)
    exact DoubleSmallFedorchuk.not_t2Space d (withOrigins_t2Space_of_isOpen_singleton hopen)
  exact withOrigins_not_semiregularSpace hp

end DoubleSmallFedorchukClosures

namespace DoubleFedorchukClosures

theorem cardinality_le_two_pow_c (d : Diamond) :
    #(DoubleFedorchuk.Space d) ≤ 2 ^ 𝔠 := by
  have : Infinite (Fedorchuk.Space d) := not_finite_iff_infinite.mp (Fedorchuk.not_finite d)
  rw [withOrigins_card_eq]
  obtain ⟨B, hBbasis, ⟨hBemb⟩⟩ := (Fedorchuk.weightAtMostContinuum (h := d)).out
  have hBcard : #B ≤ 𝔠 := by
    calc #B ≤ #(ULift.{0} ℕ → ULift.{0} (Fin 2)) := Cardinal.mk_le_of_injective hBemb.injective
      _ = 2 ^ ℵ₀ := by simp only [Cardinal.mk_pi, Cardinal.mk_fintype, Fintype.card_ulift,
          Fintype.card_fin, Nat.cast_ofNat, Cardinal.prod_const, Cardinal.lift_eq_id, id_eq,
          Cardinal.mk_eq_aleph0, Cardinal.two_power_aleph0]
      _ = 𝔠 := by rw [Cardinal.two_power_aleph0]
  have hinj : Injective (fun x : Fedorchuk.Space d ↦ {U : B | x ∈ U.val}) := by
    intro x y hxy
    dsimp only at hxy
    by_contra hne
    obtain ⟨U, hUB, hxU, hyU⟩ := hBbasis.exists_subset_of_mem_open (mem_compl_singleton_iff.mpr hne)
      isClosed_singleton.isOpen_compl
    have hxmem : (⟨U, hUB⟩ : B) ∈ {V : B | x ∈ V.val} := hxU
    rw [hxy] at hxmem
    exact hyU hxmem rfl
  calc #(Fedorchuk.Space d) ≤ #(Set B) := Cardinal.mk_le_of_injective hinj
    _ = 2 ^ #B := Cardinal.mk_set
    _ ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left (by norm_num) hBcard

theorem not_cardinality_c (d : Diamond) : ¬(#(DoubleFedorchuk.Space d) = 𝔠) := by
  have : Infinite (Fedorchuk.Space d) := not_finite_iff_infinite.mp (Fedorchuk.not_finite d)
  rw [withOrigins_card_eq]
  intro h
  exact Fedorchuk.not_cardinalityAtMostContinuum (h := d) h.le

theorem not_cardinality_lt_c (d : Diamond) : ¬(#(DoubleFedorchuk.Space d) < 𝔠) := by
  have : Infinite (Fedorchuk.Space d) := not_finite_iff_infinite.mp (Fedorchuk.not_finite d)
  rw [withOrigins_card_eq]
  intro h
  exact Fedorchuk.not_cardinalityAtMostContinuum (h := d) h.le

theorem separableSpace (d : Diamond) : SeparableSpace (DoubleFedorchuk.Space d) := by
  have : SeparableSpace (univ : Set (Fedorchuk.Space d)) :=
    HereditarilySeparableSpace.out univ
  have : SeparableSpace (Fedorchuk.Space d) :=
    (Homeomorph.Set.univ (Fedorchuk.Space d)).surjective.denseRange.separableSpace
      (Homeomorph.Set.univ (Fedorchuk.Space d)).continuous
  exact withOrigins_separableSpace

theorem totallyDisconnectedSpace (d : Diamond) :
    TotallyDisconnectedSpace (DoubleFedorchuk.Space d) :=
  withOrigins_totallyDisconnectedSpace

theorem not_extremallyDisconnected (d : Diamond) :
    ¬ExtremallyDisconnected (DoubleFedorchuk.Space d) := fun _ ↦ by
  have : ExtremallyDisconnected (Fedorchuk.Space d) :=
    extremallyDisconnected_of_isOpenEmbedding
      (WithOrigins.isOpenEmbedding_chart (p := DoubleFedorchuk.point d) false)
  have : Infinite (Fedorchuk.Space d) := not_finite_iff_infinite.mp (Fedorchuk.not_finite d)
  exact not_extremallyDisconnected_of_countablyCompact_zeroDim_heredSep
    (X := Fedorchuk.Space d) inferInstance

theorem secondCategory (d : Diamond) : ¬IsMeagre (univ : Set (DoubleFedorchuk.Space d)) := by
  have : Nonempty (Fedorchuk.Space d) :=
    (not_finite_iff_infinite.mp (Fedorchuk.not_finite d)).nonempty
  have : BaireSpace (Fedorchuk.Space d) := baireSpace_of_countablyCompact_regular
  exact not_isMeagre_of_isOpenEmbedding
    (WithOrigins.isOpenEmbedding_chart (p := DoubleFedorchuk.point d) false)
    not_isMeagre_of_baireSpace

theorem not_semiregularSpace (d : Diamond) :
    ¬SemiregularSpace (DoubleFedorchuk.Space d) := by
  have hp : (𝓝[≠] DoubleFedorchuk.point d).NeBot := by
    by_contra h
    rw [not_neBot] at h
    have hopen : IsOpen ({DoubleFedorchuk.point d} : Set (Fedorchuk.Space d)) := by
      rw [isOpen_singleton_iff_nhds_eq_pure]
      exact le_antisymm (by
        intro s hs
        have h1 : s ∈ 𝓝[≠] DoubleFedorchuk.point d := by rw [h]; exact trivial
        rw [mem_nhdsWithin] at h1
        obtain ⟨U, hUo, hpU, hUs⟩ := h1
        refine Filter.mem_of_superset (hUo.mem_nhds hpU) fun x hx ↦ ?_
        by_cases hxp : x = DoubleFedorchuk.point d
        · exact hxp ▸ hs
        · exact hUs ⟨hx, hxp⟩) (pure_le_nhds _)
    have : T2Space (DoubleFedorchuk.Space d) := withOrigins_t2Space_of_isOpen_singleton hopen
    exact DoubleFedorchuk.not_coherentSpace d ⟨fun K₁ K₂ hK₁ _ hK₂ _ ↦ hK₁.inter hK₂⟩
  exact withOrigins_not_semiregularSpace hp

end DoubleFedorchukClosures

/-! ### Part 3: `DispersionTailNat`, `CircleDoubledSequence`, `MillerTwoLimitMadPsi` -/

/-- Every subset of a T₁ space is saturated. -/
private theorem isSaturated_of_t1 {X : Type*} [TopologicalSpace X] [T1Space X] (s : Set X) :
    IsSaturated s :=
  isSaturated_iff_forall_specLE.2 fun _ hx _ hxy ↦ (specLE_iff_specializes.1 hxy).eq ▸ hx

namespace DispersionTailNatClosures

/-- The open neighbourhood of `apex` consisting of `apex` and all isolated tail points is
compact, because every open set containing `apex` covers it. -/
private theorem isCompact_apexNbhd :
    IsCompact ({x : DispersionTailNat | match x with | .lim _ => False | _ => True}) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  have hapex : (DispersionTail.apex : DispersionTailNat) ∈ ⋃ i, U i := hUcov trivial
  obtain ⟨i, hi⟩ := mem_iUnion.mp hapex
  refine ⟨{i}, fun x hx ↦ ?_⟩
  rw [mem_iUnion]
  refine ⟨i, mem_iUnion.mpr ⟨Finset.mem_singleton_self i, ?_⟩⟩
  cases x with
  | apex => exact hi
  | iso n k => exact (DispersionTail.isOpen_iff.mp (hUo i)).2 hi n k
  | lim _ => exact hx.elim

/-- For each `n m : ℕ`, the tail `{lim n} ∪ {iso n k | k ≥ m}` is compact and open. -/
private def limTail (n m : ℕ) : Set DispersionTailNat :=
  {x | x = DispersionTail.lim n ∨ ∃ k ≥ m, x = DispersionTail.iso n k}

private theorem isOpen_limTail (n m : ℕ) : IsOpen (limTail n m) := by
  rw [DispersionTail.isOpen_iff]
  refine ⟨fun r hr ↦ ?_, fun h ↦ by rcases h with h | ⟨_, _, h⟩ <;> cases h⟩
  rcases hr with h | ⟨_, _, h⟩
  · have hrn : r = n := by cases h; rfl
    subst hrn
    exact ⟨{r}, isOpen_discrete _, rfl, fun r' hr' ↦ Or.inl (congrArg _ hr'),
      m, fun r' hr' k hk ↦ Or.inr ⟨k, hk, congrArg (fun a ↦ DispersionTail.iso a k) hr'⟩⟩
  · cases h

private theorem isCompact_limTail (n m : ℕ) : IsCompact (limTail n m) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  have hlim : DispersionTail.lim n ∈ ⋃ i, U i := hUcov (Or.inl rfl)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hlim
  obtain ⟨V, -, hnV, -, M, hiso⟩ := (DispersionTail.isOpen_iff.mp (hUo i₀)).1 n hi₀
  have hpick : ∀ k : Fin M, ∃ i : ι, k.val ≥ m → DispersionTail.iso n k.val ∈ U i := fun k ↦ by
    by_cases hk : k.val ≥ m
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov (Or.inr ⟨k.val, hk, rfl⟩))
      exact ⟨i, fun _ ↦ hi⟩
    · exact ⟨i₀, fun h ↦ absurd h hk⟩
  choose f hf using hpick
  classical
  refine ⟨insert i₀ (Finset.univ.image f), fun x hx ↦ ?_⟩
  rcases hx with rfl | ⟨k, hkm, rfl⟩
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases hkM : k < M
    · exact mem_iUnion₂.mpr ⟨f ⟨k, hkM⟩,
        Finset.mem_insert_of_mem (Finset.mem_image_of_mem f (Finset.mem_univ _)),
        hf ⟨k, hkM⟩ hkm⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hiso n hnV k (not_lt.mp hkM)⟩

/-- `DispersionTailNat` is locally compact: every point has a basis of compact open
neighbourhoods. -/
theorem locallyCompactSpace : LocallyCompactSpace DispersionTailNat := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  cases x with
  | iso n k =>
    refine ⟨{DispersionTail.iso n k}, ?_, singleton_subset_iff.mpr (hUs hxU), isCompact_singleton⟩
    exact (DispersionTail.isOpen_singleton_iso n k).mem_nhds rfl
  | apex =>
    let K : Set DispersionTailNat := {z | match z with | .lim _ => False | _ => True}
    have hKo : IsOpen K := by
      rw [DispersionTail.isOpen_iff]
      exact ⟨fun _ h ↦ h.elim, fun _ _ _ ↦ trivial⟩
    have hKU : K ⊆ U := by
      intro z hz
      cases z with
      | apex => exact hxU
      | iso n k => exact (DispersionTail.isOpen_iff.mp hUo).2 hxU n k
      | lim _ => exact hz.elim
    exact ⟨K, hKo.mem_nhds trivial, hKU.trans hUs, isCompact_apexNbhd⟩
  | lim n =>
    obtain ⟨V, -, hnV, -, m, hiso⟩ := (DispersionTail.isOpen_iff.mp hUo).1 n hxU
    have hsub : limTail n m ⊆ U := by
      rintro z (rfl | ⟨k, hk, rfl⟩)
      · exact hxU
      · exact hiso n hnV k hk
    exact ⟨limTail n m, (isOpen_limTail n m).mem_nhds (Or.inl rfl), hsub.trans hUs,
      isCompact_limTail n m⟩

/-- `DispersionTailNat` is not locally relatively compact: every open neighbourhood of `apex`
is dense, so its closure is the whole noncompact space. -/
theorem not_locallyRelativelyCompactSpace : ¬LocallyRelativelyCompactSpace DispersionTailNat := by
  intro h
  obtain ⟨U, hUo, hapexU, hK⟩ := h.exists_isOpen_isCompact_closure DispersionTail.apex
  have hcl : closure U = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | apex => exact subset_closure hapexU
    | iso n k => exact subset_closure ((DispersionTail.isOpen_iff.mp hUo).2 hapexU n k)
    | lim n =>
      rw [mem_closure_iff]
      intro W hWo hlimW
      obtain ⟨V, -, hnV, -, m, hiso⟩ := (DispersionTail.isOpen_iff.mp hWo).1 n hlimW
      exact ⟨DispersionTail.iso n m, hiso n hnV m le_rfl,
        (DispersionTail.isOpen_iff.mp hUo).2 hapexU n m⟩
  rw [hcl, isCompact_univ_iff] at hK
  exact DispersionTailNat.not_compactSpace hK

/-- `DispersionTailNat` is not limit point compact: `range lim` is an infinite closed discrete
subspace. -/
theorem not_limitPointCompact :
    ¬(∀ s : Set DispersionTailNat, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  have hinf : (range (DispersionTail.lim : ℕ → DispersionTailNat)).Infinite :=
    infinite_range_of_injective DispersionTail.lim_injective
  obtain ⟨x, hx⟩ := h _ hinf
  cases x with
  | iso n k =>
    rw [accPt_iff_nhds] at hx
    obtain ⟨y, ⟨hy1, ⟨m, hm⟩⟩, _⟩ := hx _ ((DispersionTail.isOpen_singleton_iso n k).mem_nhds rfl)
    rw [mem_singleton_iff] at hy1
    have : DispersionTail.lim m = DispersionTail.iso n k := hm.trans hy1
    cases this
  | apex =>
    rw [accPt_iff_nhds] at hx
    let U : Set DispersionTailNat := {z | match z with | .lim _ => False | _ => True}
    have hUo : IsOpen U := by
      rw [DispersionTail.isOpen_iff]
      exact ⟨fun _ h' ↦ h'.elim, fun _ _ _ ↦ trivial⟩
    obtain ⟨y, ⟨hyU, ⟨m, rfl⟩⟩, _⟩ := hx U (hUo.mem_nhds trivial)
    exact hyU
  | lim n =>
    rw [accPt_iff_nhds] at hx
    obtain ⟨y, ⟨hyW, ⟨m, rfl⟩⟩, hyne⟩ :=
      hx (limTail n 0) ((isOpen_limTail n 0).mem_nhds (Or.inl rfl))
    rcases hyW with hEq | ⟨k, _, hEq⟩
    · exact hyne hEq
    · cases hEq

/-- `DispersionTailNat` is not semiregular: every open neighbourhood of `apex` is dense, so its
regularization is the whole space. -/
theorem not_semiregularSpace : ¬SemiregularSpace DispersionTailNat := by
  intro hsr
  let U₀ : Set DispersionTailNat := {z | match z with | .lim _ => False | _ => True}
  have hU₀o : IsOpen U₀ := by
    rw [DispersionTail.isOpen_iff]
    exact ⟨fun _ h ↦ h.elim, fun _ _ _ ↦ trivial⟩
  obtain ⟨U, hUreg, hapexU, hUU₀⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open
    (show (DispersionTail.apex : DispersionTailNat) ∈ U₀ from trivial) hU₀o
  have hUo : IsOpen U := by
    have : interior (closure U) = U := hUreg
    rw [← this]
    exact isOpen_interior
  have hcl : closure U = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | apex => exact subset_closure hapexU
    | iso n k => exact subset_closure ((DispersionTail.isOpen_iff.mp hUo).2 hapexU n k)
    | lim n =>
      rw [mem_closure_iff]
      intro W hWo hlimW
      obtain ⟨V, -, hnV, -, m, hiso⟩ := (DispersionTail.isOpen_iff.mp hWo).1 n hlimW
      exact ⟨DispersionTail.iso n m, hiso n hnV m le_rfl,
        (DispersionTail.isOpen_iff.mp hUo).2 hapexU n m⟩
  have hUuniv : U = univ := by
    have : interior (closure U) = U := hUreg
    rw [← this, hcl, interior_univ]
  have hlim0 : DispersionTail.lim 0 ∈ U₀ := hUU₀ (hUuniv ▸ mem_univ _)
  exact hlim0

/-- `DispersionTailNat` is not coherent: the compact open sets `U₀` (around `apex`) and
`limTail 0 0` (around `lim 0`) intersect in the infinite discrete open set `{iso 0 k | k : ℕ}`. -/
theorem not_coherentSpace : ¬CoherentSpace DispersionTailNat := by
  intro hcoh
  let U₀ : Set DispersionTailNat := {z | match z with | .lim _ => False | _ => True}
  have hU₀o : IsOpen U₀ := by
    rw [DispersionTail.isOpen_iff]
    exact ⟨fun _ h ↦ h.elim, fun _ _ _ ↦ trivial⟩
  have hK : IsCompact (U₀ ∩ limTail 0 0) :=
    hcoh.isCompact_inter U₀ (limTail 0 0) isCompact_apexNbhd (IsOpen.isSaturated hU₀o)
      (isCompact_limTail 0 0) (IsOpen.isSaturated (isOpen_limTail 0 0))
  have hcov : U₀ ∩ limTail 0 0 ⊆ ⋃ k : ℕ, {DispersionTail.iso 0 k} := by
    rintro x ⟨hx1, hx2⟩
    rcases hx2 with rfl | ⟨k, _, rfl⟩
    · exact hx1.elim
    · exact mem_iUnion.mpr ⟨k, rfl⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun k : ℕ ↦ {DispersionTail.iso 0 k})
    (fun k ↦ DispersionTail.isOpen_singleton_iso 0 k) hcov
  let N : ℕ := t.sup id + 1
  have hmem : DispersionTail.iso 0 N ∈ U₀ ∩ limTail 0 0 :=
    ⟨trivial, Or.inr ⟨N, Nat.zero_le N, rfl⟩⟩
  have hmem' := ht hmem
  rw [mem_iUnion₂] at hmem'
  obtain ⟨k, hkt, hkEq⟩ := hmem'
  rw [mem_singleton_iff] at hkEq
  have hNk : N = k := by cases hkEq; rfl
  have hle : k ≤ t.sup id := Finset.le_sup (f := id) hkt
  omega

end DispersionTailNatClosures

namespace CircleDoubledSequenceClosures

/-- `CircleDoubledSequence` is second countable: pulling back a countable basis of `Circle` and
optionally puncturing a single doubled point yields a countable basis. -/
theorem secondCountableTopology : SecondCountableTopology CircleDoubledSequence := by
  obtain ⟨ℬ, hℬc, -, hℬbasis⟩ := exists_countable_basis Circle
  let 𝒞₁ : Set (Set CircleDoubledSequence) := (fun B ↦ CircleDoubledSequence.proj ⁻¹' B) '' ℬ
  let 𝒞₂ : Set (Set CircleDoubledSequence) :=
    (fun p : Set Circle × ℕ ↦
      CircleDoubledSequence.proj ⁻¹' p.1 \ {CircleDoubledSequence.twin p.2}) '' (ℬ ×ˢ univ)
  let 𝒞₃ : Set (Set CircleDoubledSequence) :=
    (fun p : Set Circle × ℕ ↦
      CircleDoubledSequence.proj ⁻¹' p.1 \
        {CircleDoubledSequence.pt (CircleDoubledSequence.seqPt p.2)}) '' (ℬ ×ˢ univ)
  let 𝒞 : Set (Set CircleDoubledSequence) := 𝒞₁ ∪ 𝒞₂ ∪ 𝒞₃
  have h𝒞c : 𝒞.Countable :=
    ((hℬc.image _).union ((hℬc.prod countable_univ).image _)).union
      ((hℬc.prod countable_univ).image _)
  have h𝒞o : ∀ W ∈ 𝒞, IsOpen W := by
    rintro W ((⟨B, hB, rfl⟩ | ⟨⟨B, n⟩, ⟨hB, -⟩, rfl⟩) | ⟨⟨B, n⟩, ⟨hB, -⟩, rfl⟩)
    · exact (hℬbasis.isOpen hB).preimage CircleDoubledSequence.continuous_proj
    · exact ((hℬbasis.isOpen hB).preimage CircleDoubledSequence.continuous_proj).sdiff
        isClosed_singleton
    · exact ((hℬbasis.isOpen hB).preimage CircleDoubledSequence.continuous_proj).sdiff
        isClosed_singleton
  have hbasis : IsTopologicalBasis 𝒞 := by
    refine isTopologicalBasis_of_isOpen_of_nhds h𝒞o fun x U hxU hUo ↦ ?_
    cases x with
    | pt z =>
      obtain ⟨ε, hε, hs⟩ := hUo.1 z hxU
      obtain ⟨B, hB, hzB, hBball⟩ :=
        hℬbasis.exists_subset_of_mem_open (Metric.mem_ball_self (x := z) hε) Metric.isOpen_ball
      by_cases hex : ∃ n : ℕ, z = CircleDoubledSequence.seqPt n
      · obtain ⟨n, rfl⟩ := hex
        refine ⟨CircleDoubledSequence.proj ⁻¹' B \ {CircleDoubledSequence.twin n},
          Or.inl (Or.inr ⟨(B, n), ⟨hB, trivial⟩, rfl⟩), ⟨hzB, fun h ↦ by cases h⟩, ?_⟩
        rintro y ⟨hyB, hyne⟩
        refine hs y (hBball hyB) fun m hm ↦ ?_
        have hmn : m = n := by
          by_contra hne
          have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
          have hpos (k : ℕ) : (0 : ℝ) ≤ CircleDoubledSequence.seqAngle k := by
            dsimp only [CircleDoubledSequence.seqAngle]; positivity
          have hle (k : ℕ) : CircleDoubledSequence.seqAngle k ≤ 1 := by
            dsimp only [CircleDoubledSequence.seqAngle]
            rw [div_le_one (by positivity)]; linarith
          have heq := Circle.exp_injOn_Icc hlt ⟨hpos m, hle m⟩ ⟨hpos n, hle n⟩ hm.symm
          dsimp only [CircleDoubledSequence.seqAngle] at heq
          have hinv := congrArg Inv.inv heq
          simp only [one_div, inv_inv] at hinv
          exact hne (by exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith))
        subst hmn
        exact hyne
      · refine ⟨CircleDoubledSequence.proj ⁻¹' B, Or.inl (Or.inl ⟨B, hB, rfl⟩), hzB, ?_⟩
        intro y hyB
        exact hs y (hBball hyB) fun m hm ↦ absurd ⟨m, hm⟩ hex
    | twin n =>
      obtain ⟨ε, hε, hs⟩ := hUo.2 n hxU
      obtain ⟨B, hB, hzB, hBball⟩ :=
        hℬbasis.exists_subset_of_mem_open (Metric.mem_ball_self hε) Metric.isOpen_ball
      refine ⟨CircleDoubledSequence.proj ⁻¹' B \
          {CircleDoubledSequence.pt (CircleDoubledSequence.seqPt n)},
        Or.inr ⟨(B, n), ⟨hB, trivial⟩, rfl⟩, ⟨hzB, fun h ↦ by cases h⟩, ?_⟩
      rintro y ⟨hyB, hyne⟩
      exact hs y (hBball hyB) hyne
  exact ⟨⟨𝒞, h𝒞c, hbasis.eq_generateFrom⟩⟩

/-- `CircleDoubledSequence` is not coherent: `range pt` and `(range pt \ {pt (seqPt 0)}) ∪ {twin 0}`
are compact (each a continuous image of `Circle`), while their intersection is not compact. -/
theorem not_coherentSpace : ¬CoherentSpace CircleDoubledSequence := by
  classical
  intro hcoh
  let K₁ : Set CircleDoubledSequence := range CircleDoubledSequence.pt
  let g : Circle → CircleDoubledSequence := fun z ↦
    if z = CircleDoubledSequence.seqPt 0 then CircleDoubledSequence.twin 0
    else CircleDoubledSequence.pt z
  have hg_cont : Continuous g := by
    rw [continuous_def]
    intro U hUo
    rw [Metric.isOpen_iff]
    intro z hz
    by_cases h0 : z = CircleDoubledSequence.seqPt 0
    · subst h0
      have htwU : CircleDoubledSequence.twin 0 ∈ U := by simpa [g] using hz
      obtain ⟨ε, hε, hs⟩ := hUo.2 0 htwU
      refine ⟨ε, hε, fun w hw ↦ ?_⟩
      by_cases hw0 : w = CircleDoubledSequence.seqPt 0
      · simpa [g, hw0] using htwU
      · change (if w = CircleDoubledSequence.seqPt 0 then CircleDoubledSequence.twin 0
          else CircleDoubledSequence.pt w) ∈ U
        simp only [hw0, ↓reduceIte]
        exact hs (CircleDoubledSequence.pt w) hw fun h ↦ hw0 (CircleDoubledSequence.pt.inj h)
    · have hptU : CircleDoubledSequence.pt z ∈ U := by simpa [g, h0] using hz
      obtain ⟨ε, hε, hs⟩ := hUo.1 z hptU
      let δ : ℝ := min ε (dist z (CircleDoubledSequence.seqPt 0))
      have hδ : 0 < δ := lt_min hε (dist_pos.mpr h0)
      refine ⟨δ, hδ, fun w hw ↦ ?_⟩
      have hw0 : w ≠ CircleDoubledSequence.seqPt 0 := by
        intro hEq
        subst hEq
        have h1 : dist (CircleDoubledSequence.seqPt 0) z < dist z (CircleDoubledSequence.seqPt 0) :=
          lt_of_lt_of_le hw (min_le_right _ _)
        rw [dist_comm] at h1
        exact lt_irrefl _ h1
      change (if w = CircleDoubledSequence.seqPt 0 then CircleDoubledSequence.twin 0
        else CircleDoubledSequence.pt w) ∈ U
      simp only [hw0, ↓reduceIte]
      exact hs (CircleDoubledSequence.pt w) (lt_of_lt_of_le hw (min_le_left _ _))
        fun _ _ h ↦ by cases h
  have hK₁ : IsCompact K₁ := isCompact_range CircleDoubledSequence.continuous_pt
  have hK₂ : IsCompact (range g) := isCompact_range hg_cont
  have hInter : IsCompact (K₁ ∩ range g) :=
    hcoh.isCompact_inter K₁ (range g) hK₁ (isSaturated_of_t1 _) hK₂ (isSaturated_of_t1 _)
  have himg : CircleDoubledSequence.proj '' (K₁ ∩ range g) =
      ({CircleDoubledSequence.seqPt 0}ᶜ : Set Circle) := by
    ext z
    constructor
    · rintro ⟨_, ⟨⟨z₁, rfl⟩, ⟨z₂, hz₂⟩⟩, rfl⟩
      intro hEq
      have hz10 : z₁ = CircleDoubledSequence.seqPt 0 := hEq
      subst hz10
      by_cases hz20 : z₂ = CircleDoubledSequence.seqPt 0
      · simp only [hz20, ↓reduceIte, reduceCtorEq, g] at hz₂
      · simp only [g, hz20, ↓reduceIte] at hz₂
        exact hz20 (CircleDoubledSequence.pt.inj hz₂)
    · intro hz
      refine ⟨CircleDoubledSequence.pt z, ⟨⟨z, rfl⟩, ⟨z, ?_⟩⟩, rfl⟩
      simp only [mem_compl_singleton_iff.mp hz, ↓reduceIte, g]
  have hcompl_comp : IsCompact ({CircleDoubledSequence.seqPt 0}ᶜ : Set Circle) := by
    rw [← himg]
    exact hInter.image CircleDoubledSequence.continuous_proj
  have hcompl_closed : IsClosed ({CircleDoubledSequence.seqPt 0}ᶜ : Set Circle) :=
    hcompl_comp.isClosed
  have hopen_s : IsOpen ({CircleDoubledSequence.seqPt 0} : Set Circle) :=
    isClosed_compl_iff.mp hcompl_closed
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hopen_s _ rfl
  -- Pick a point of `Circle` within `ε` of `seqPt 0` distinct from `seqPt 0`.
  have hcont : ContinuousAt Circle.exp (CircleDoubledSequence.seqAngle 0) :=
    Circle.exp.continuous.continuousAt
  obtain ⟨δ, hδ, hδball⟩ := Metric.continuousAt_iff.mp hcont ε hε
  let t : ℝ := min (δ / 2) (1 / 2)
  have ht_pos : 0 < t := lt_min (half_pos hδ) (by norm_num)
  have hdist : dist (Circle.exp (CircleDoubledSequence.seqAngle 0 + t))
      (CircleDoubledSequence.seqPt 0) < ε := by
    apply hδball
    rw [Real.dist_eq, add_sub_cancel_left, abs_of_pos ht_pos]
    exact (min_le_left _ _).trans_lt (half_lt_self hδ)
  have heq : Circle.exp (CircleDoubledSequence.seqAngle 0 + t) = CircleDoubledSequence.seqPt 0 :=
    hball hdist
  have hpi : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
  have ha0 : CircleDoubledSequence.seqAngle 0 = 1 / 4 := by
    dsimp only [CircleDoubledSequence.seqAngle]; norm_num
  have hmem1 : CircleDoubledSequence.seqAngle 0 + t ∈ Icc (0 : ℝ) 1 := by
    rw [ha0]; constructor <;> linarith [min_le_right (δ / 2) (1 / 2)]
  have hmem2 : CircleDoubledSequence.seqAngle 0 ∈ Icc (0 : ℝ) 1 := by
    rw [ha0]; constructor <;> norm_num
  have h0 : CircleDoubledSequence.seqAngle 0 + t = CircleDoubledSequence.seqAngle 0 :=
    Circle.exp_injOn_Icc hpi hmem1 hmem2 heq
  linarith

/-- Each point `seqPt n` is isolated in `range seqPt`. -/
private theorem seqPt_isolated (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, δ ≤ ε / 2 ∧
      ∀ m : ℕ, m ≠ n → dist (CircleDoubledSequence.seqPt m)
        (CircleDoubledSequence.seqPt n) ≥ δ := by
  classical
  have hne1 : CircleDoubledSequence.seqPt n ≠ 1 := by
    intro h
    have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hpos : (0 : ℝ) < CircleDoubledSequence.seqAngle n := by
      dsimp only [CircleDoubledSequence.seqAngle]; positivity
    have hle : CircleDoubledSequence.seqAngle n ≤ 1 := by
      dsimp only [CircleDoubledSequence.seqAngle]; rw [div_le_one (by positivity)]; linarith
    have h1 : Circle.exp (0 : ℝ) = (1 : Circle) := by simp only [Circle.exp_zero]
    exact hpos.ne' (Circle.exp_injOn_Icc hlt ⟨hpos.le, hle⟩ ⟨le_rfl, zero_le_one⟩
      (h.trans h1.symm))
  have h1 : Tendsto (fun m : ℕ ↦ (m : ℝ) + 4) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
  have hang : Tendsto CircleDoubledSequence.seqAngle atTop (𝓝 0) := by
    have hfun : CircleDoubledSequence.seqAngle = fun m : ℕ ↦ ((m : ℝ) + 4)⁻¹ :=
      funext fun m ↦ one_div _
    rw [hfun]; exact tendsto_inv_atTop_zero.comp h1
  have hseq : Tendsto CircleDoubledSequence.seqPt atTop (𝓝 (1 : Circle)) := by
    have h0 : Circle.exp (0 : ℝ) = (1 : Circle) := by simp only [Circle.exp_zero]
    rw [← h0]; exact (Circle.exp.continuous.tendsto 0).comp hang
  let r₀ : ℝ := dist (CircleDoubledSequence.seqPt n) 1 / 2
  have hr₀ : 0 < r₀ := half_pos (dist_pos.mpr hne1)
  obtain ⟨M, hM⟩ := eventually_atTop.mp (Metric.tendsto_nhds.mp hseq r₀ hr₀)
  let S : Finset ℕ := (Finset.range M).erase n
  let δ₁ : ℝ := if hS : S.Nonempty then
      S.inf' hS (fun m ↦ dist (CircleDoubledSequence.seqPt m) (CircleDoubledSequence.seqPt n))
    else r₀
  have hδ₁ : 0 < δ₁ := by
    dsimp only [δ₁]
    split_ifs with hS
    · rw [Finset.lt_inf'_iff]
      intro m hm
      have hmn : m ≠ n := (Finset.mem_erase.mp hm).1
      apply dist_pos.mpr
      intro heq
      have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
      have hpos (k : ℕ) : (0 : ℝ) ≤ CircleDoubledSequence.seqAngle k := by
        dsimp only [CircleDoubledSequence.seqAngle]; positivity
      have hle (k : ℕ) : CircleDoubledSequence.seqAngle k ≤ 1 := by
        dsimp only [CircleDoubledSequence.seqAngle]; rw [div_le_one (by positivity)]; linarith
      have heq' := Circle.exp_injOn_Icc hlt ⟨hpos m, hle m⟩ ⟨hpos n, hle n⟩ heq
      dsimp only [CircleDoubledSequence.seqAngle] at heq'
      have hinv := congrArg Inv.inv heq'
      simp only [one_div, inv_inv] at hinv
      exact hmn (by exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith))
    · exact hr₀
  refine ⟨min (min (ε / 2) r₀) δ₁, lt_min (lt_min (half_pos hε) hr₀) hδ₁,
    (min_le_left _ _).trans (min_le_left _ _), fun m hmn ↦ ?_⟩
  by_cases hmM : m < M
  · have hmS : m ∈ S := Finset.mem_erase.mpr ⟨hmn, Finset.mem_range.mpr hmM⟩
    have hS : S.Nonempty := ⟨m, hmS⟩
    have hle' : δ₁ ≤ dist (CircleDoubledSequence.seqPt m) (CircleDoubledSequence.seqPt n) := by
      dsimp only [δ₁]; rw [dite_eq_left hS]; exact Finset.inf'_le _ hmS
    exact (min_le_right _ _).trans hle'
  · have hlt' : dist (CircleDoubledSequence.seqPt m) 1 < r₀ := hM m (not_lt.mp hmM)
    have htri : dist (CircleDoubledSequence.seqPt n) 1 ≤
        dist (CircleDoubledSequence.seqPt n) (CircleDoubledSequence.seqPt m) +
        dist (CircleDoubledSequence.seqPt m) 1 := dist_triangle _ _ _
    have hge : r₀ ≤ dist (CircleDoubledSequence.seqPt m) (CircleDoubledSequence.seqPt n) := by
      rw [dist_comm]; dsimp only [r₀] at hlt' ⊢; linarith
    exact ((min_le_left _ _).trans (min_le_right _ _)).trans hge

/-- `CircleDoubledSequence` is locally compact: points outside the doubled sequence use closed
balls pulled back via `proj`, while doubled points use compact closed arcs in their respective
sheets. -/
theorem locallyCompactSpace : LocallyCompactSpace CircleDoubledSequence := by
  classical
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  cases x with
  | pt z =>
    obtain ⟨ε, hε, hball⟩ := hUo.1 z hxU
    by_cases hex : ∃ n : ℕ, z = CircleDoubledSequence.seqPt n
    · obtain ⟨n, rfl⟩ := hex
      let K : Set CircleDoubledSequence :=
        CircleDoubledSequence.pt '' Metric.closedBall (CircleDoubledSequence.seqPt n) (ε / 2)
      have hKcomp : IsCompact K :=
        (isCompact_closedBall _ _).image CircleDoubledSequence.continuous_pt
      have hKU : K ⊆ U := by
        rintro _ ⟨w, hw, rfl⟩
        exact hball (CircleDoubledSequence.pt w)
          ((Metric.mem_closedBall.mp hw).trans_lt (half_lt_self hε)) fun _ _ h ↦ by cases h
      obtain ⟨δ, hδ, hδε, hδsep⟩ := seqPt_isolated n hε
      let W : Set CircleDoubledSequence :=
        CircleDoubledSequence.proj ⁻¹' Metric.ball (CircleDoubledSequence.seqPt n) δ \
          {CircleDoubledSequence.twin n}
      have hWo : IsOpen W :=
        (Metric.isOpen_ball.preimage CircleDoubledSequence.continuous_proj).sdiff
          isClosed_singleton
      have hWK : W ⊆ K := by
        rintro y ⟨hyball, hyne⟩
        cases y with
        | pt w =>
          exact ⟨w, (Metric.mem_ball.mp hyball).le.trans hδε, rfl⟩
        | twin m =>
          have hmn : m ≠ n := fun h ↦ hyne (congrArg CircleDoubledSequence.twin h)
          have hge := hδsep m hmn
          have hlt : dist (CircleDoubledSequence.seqPt m) (CircleDoubledSequence.seqPt n) < δ :=
            Metric.mem_ball.mp hyball
          linarith
      have hKnhds : K ∈ 𝓝 (CircleDoubledSequence.pt (CircleDoubledSequence.seqPt n)) :=
        Filter.mem_of_superset (hWo.mem_nhds ⟨Metric.mem_ball_self hδ, fun h ↦ by cases h⟩) hWK
      exact ⟨K, hKnhds, hKU.trans hUs, hKcomp⟩
    · let K : Set CircleDoubledSequence :=
        CircleDoubledSequence.proj ⁻¹' Metric.closedBall z (ε / 2)
      have hKcl : IsClosed K :=
        Metric.isClosed_closedBall.preimage CircleDoubledSequence.continuous_proj
      have hKcomp : IsCompact K := hKcl.isCompact
      have hKU : K ⊆ U := by
        intro y hy
        exact hball y ((Metric.mem_closedBall.mp hy).trans_lt (half_lt_self hε))
          fun m hm ↦ absurd ⟨m, hm⟩ hex
      have hKnhds : K ∈ 𝓝 (CircleDoubledSequence.pt z) :=
        Filter.mem_of_superset
          ((Metric.isOpen_ball.preimage CircleDoubledSequence.continuous_proj).mem_nhds
            (Metric.mem_ball_self (half_pos hε)))
          (preimage_mono Metric.ball_subset_closedBall)
      exact ⟨K, hKnhds, hKU.trans hUs, hKcomp⟩
  | twin n =>
    obtain ⟨ε, hε, hball⟩ := hUo.2 n hxU
    let g : Circle → CircleDoubledSequence := fun w ↦
      if w = CircleDoubledSequence.seqPt n then CircleDoubledSequence.twin n
      else CircleDoubledSequence.pt w
    have hg_cont : Continuous g := by
      rw [continuous_def]
      intro V hVo
      rw [Metric.isOpen_iff]
      intro w hw
      by_cases hwn : w = CircleDoubledSequence.seqPt n
      · subst hwn
        have htwV : CircleDoubledSequence.twin n ∈ V := by simpa [g] using hw
        obtain ⟨r, hr, hrs⟩ := hVo.2 n htwV
        refine ⟨r, hr, fun w' hw' ↦ ?_⟩
        by_cases hw'n : w' = CircleDoubledSequence.seqPt n
        · simpa [g, hw'n] using htwV
        · change (if w' = CircleDoubledSequence.seqPt n then CircleDoubledSequence.twin n
            else CircleDoubledSequence.pt w') ∈ V
          simp only [hw'n, ↓reduceIte]
          exact hrs (CircleDoubledSequence.pt w') hw' fun h ↦ hw'n (CircleDoubledSequence.pt.inj h)
      · have hptV : CircleDoubledSequence.pt w ∈ V := by simpa [g, hwn] using hw
        obtain ⟨r, hr, hrs⟩ := hVo.1 w hptV
        let δ : ℝ := min r (dist w (CircleDoubledSequence.seqPt n))
        have hδ : 0 < δ := lt_min hr (dist_pos.mpr hwn)
        refine ⟨δ, hδ, fun w' hw' ↦ ?_⟩
        have hw'n : w' ≠ CircleDoubledSequence.seqPt n := by
          intro hEq; subst hEq
          have h1 : dist (CircleDoubledSequence.seqPt n) w <
              dist w (CircleDoubledSequence.seqPt n) := lt_of_lt_of_le hw' (min_le_right _ _)
          rw [dist_comm] at h1; exact lt_irrefl _ h1
        change (if w' = CircleDoubledSequence.seqPt n then CircleDoubledSequence.twin n
          else CircleDoubledSequence.pt w') ∈ V
        simp only [hw'n, ↓reduceIte]
        exact hrs (CircleDoubledSequence.pt w') (lt_of_lt_of_le hw' (min_le_left _ _))
          fun _ _ h ↦ by cases h
    let K : Set CircleDoubledSequence :=
      g '' Metric.closedBall (CircleDoubledSequence.seqPt n) (ε / 2)
    have hKcomp : IsCompact K := (isCompact_closedBall _ _).image hg_cont
    have hKU : K ⊆ U := by
      rintro _ ⟨w, hw, rfl⟩
      by_cases hwn : w = CircleDoubledSequence.seqPt n
      · simpa [g, hwn] using hxU
      · simp only [g, hwn, ↓reduceIte]
        exact hball (CircleDoubledSequence.pt w)
          ((Metric.mem_closedBall.mp hw).trans_lt (half_lt_self hε))
          fun h ↦ hwn (CircleDoubledSequence.pt.inj h)
    obtain ⟨δ, hδ, hδε, hδsep⟩ := seqPt_isolated n hε
    let W : Set CircleDoubledSequence :=
      CircleDoubledSequence.proj ⁻¹' Metric.ball (CircleDoubledSequence.seqPt n) δ \
        {CircleDoubledSequence.pt (CircleDoubledSequence.seqPt n)}
    have hWo : IsOpen W :=
      (Metric.isOpen_ball.preimage CircleDoubledSequence.continuous_proj).sdiff isClosed_singleton
    have hWK : W ⊆ K := by
      rintro y ⟨hyball, hyne⟩
      cases y with
      | pt w =>
        have hwn : w ≠ CircleDoubledSequence.seqPt n :=
          fun h ↦ hyne (congrArg CircleDoubledSequence.pt h)
        refine ⟨w, (Metric.mem_ball.mp hyball).le.trans hδε, ?_⟩
        simp only [hwn, ↓reduceIte, g]
      | twin m =>
        by_cases hmn : m = n
        · subst hmn
          refine ⟨CircleDoubledSequence.seqPt m, Metric.mem_closedBall_self (half_pos hε).le, ?_⟩
          simp only [↓reduceIte, g]
        · have hge := hδsep m hmn
          have hlt : dist (CircleDoubledSequence.seqPt m) (CircleDoubledSequence.seqPt n) < δ :=
            Metric.mem_ball.mp hyball
          linarith
    have hKnhds : K ∈ 𝓝 (CircleDoubledSequence.twin n) :=
      Filter.mem_of_superset (hWo.mem_nhds ⟨Metric.mem_ball_self hδ, fun h ↦ by cases h⟩) hWK
    exact ⟨K, hKnhds, hKU.trans hUs, hKcomp⟩

/-- `CircleDoubledSequence` is not semiregular: every open neighbourhood of `pt (seqPt 0)` has
`twin 0` in the interior of its closure. -/
theorem not_semiregularSpace : ¬SemiregularSpace CircleDoubledSequence := by
  intro hsr
  have hopen : IsOpen ({CircleDoubledSequence.twin 0}ᶜ : Set CircleDoubledSequence) :=
    isClosed_singleton.isOpen_compl
  obtain ⟨U, hUreg, hmemU, hUsub⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open
    (show CircleDoubledSequence.pt (CircleDoubledSequence.seqPt 0) ∈
      ({CircleDoubledSequence.twin 0}ᶜ : Set CircleDoubledSequence) from fun h ↦ by cases h) hopen
  have hUo : IsOpen U := by
    have : interior (closure U) = U := hUreg
    rw [← this]; exact isOpen_interior
  obtain ⟨ε, hε, hball⟩ := hUo.1 (CircleDoubledSequence.seqPt 0) hmemU
  let W : Set CircleDoubledSequence :=
    CircleDoubledSequence.proj ⁻¹' Metric.ball (CircleDoubledSequence.seqPt 0) ε
  have hWo : IsOpen W := Metric.isOpen_ball.preimage CircleDoubledSequence.continuous_proj
  have hWsub : W ⊆ closure U := by
    intro y hy
    by_cases hy0 : y = CircleDoubledSequence.twin 0
    · subst hy0
      rw [mem_closure_iff]
      intro V hVo htwV
      obtain ⟨r, hr, hVball⟩ := hVo.2 0 htwV
      let δ₀ : ℝ := min ε r
      have hδ₀ : 0 < δ₀ := lt_min hε hr
      have hcont : ContinuousAt Circle.exp (CircleDoubledSequence.seqAngle 0) :=
        Circle.exp.continuous.continuousAt
      obtain ⟨δ, hδ, hδball⟩ := Metric.continuousAt_iff.mp hcont δ₀ hδ₀
      let t : ℝ := min (δ / 2) (1 / 2)
      have ht_pos : 0 < t := lt_min (half_pos hδ) (by norm_num)
      let z : Circle := Circle.exp (CircleDoubledSequence.seqAngle 0 + t)
      have hdist : dist z (CircleDoubledSequence.seqPt 0) < δ₀ := by
        apply hδball
        rw [Real.dist_eq, add_sub_cancel_left, abs_of_pos ht_pos]
        exact (min_le_left _ _).trans_lt (half_lt_self hδ)
      have hzne : z ≠ CircleDoubledSequence.seqPt 0 := by
        intro heq
        have hpi : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
        have ha0 : CircleDoubledSequence.seqAngle 0 = 1 / 4 := by
          dsimp only [CircleDoubledSequence.seqAngle]; norm_num
        have hmem1 : CircleDoubledSequence.seqAngle 0 + t ∈ Icc (0 : ℝ) 1 := by
          rw [ha0]; constructor <;> linarith [min_le_right (δ / 2) (1 / 2)]
        have hmem2 : CircleDoubledSequence.seqAngle 0 ∈ Icc (0 : ℝ) 1 := by
          rw [ha0]; constructor <;> norm_num
        have h0 : CircleDoubledSequence.seqAngle 0 + t = CircleDoubledSequence.seqAngle 0 :=
          Circle.exp_injOn_Icc hpi hmem1 hmem2 heq
        linarith
      refine ⟨CircleDoubledSequence.pt z,
        hVball (CircleDoubledSequence.pt z) (lt_of_lt_of_le hdist (min_le_right _ _))
          (fun h ↦ hzne (CircleDoubledSequence.pt.inj h)),
        hball (CircleDoubledSequence.pt z) (lt_of_lt_of_le hdist (min_le_left _ _))
          (fun _ _ h ↦ by cases h)⟩
    · apply subset_closure
      refine hball y (Metric.mem_ball.mp hy) fun m hm ↦ ?_
      have hm0 : m = 0 := by
        by_contra hne
        have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
        have hpos (k : ℕ) : (0 : ℝ) ≤ CircleDoubledSequence.seqAngle k := by
          dsimp only [CircleDoubledSequence.seqAngle]; positivity
        have hle (k : ℕ) : CircleDoubledSequence.seqAngle k ≤ 1 := by
          dsimp only [CircleDoubledSequence.seqAngle]; rw [div_le_one (by positivity)]; linarith
        have heq := Circle.exp_injOn_Icc hlt ⟨hpos m, hle m⟩ ⟨hpos 0, hle 0⟩ hm.symm
        dsimp only [CircleDoubledSequence.seqAngle] at heq
        have hinv := congrArg Inv.inv heq
        simp only [one_div, inv_inv, Nat.cast_zero, zero_add] at hinv
        exact hne (by exact_mod_cast (show (m : ℝ) = 0 by linarith))
      subst hm0
      exact hy0
  have htw_int : CircleDoubledSequence.twin 0 ∈ interior (closure U) :=
    interior_maximal hWsub hWo (Metric.mem_ball_self hε)
  rw [show interior (closure U) = U from hUreg] at htw_int
  exact hUsub htw_int rfl

/-- `CircleDoubledSequence` is of second category: the left open semicircle embeds openly as a
nonempty locally compact Hausdorff (hence Baire) subspace. -/
theorem secondCategory : ¬IsMeagre (univ : Set CircleDoubledSequence) := by
  let U : Set Circle := {z | (z : ℂ).re < 0}
  have hUo : IsOpen U :=
    isOpen_lt (Complex.continuous_re.comp continuous_subtypeVal) continuous_const
  let f : U → CircleDoubledSequence := fun z ↦ CircleDoubledSequence.pt z.val
  have hf_open : IsOpenEmbedding f := by
    refine ⟨⟨?_, fun z₁ z₂ h ↦ Subtype.ext (CircleDoubledSequence.pt.inj h)⟩, ?_⟩
    · refine ⟨?_⟩
      ext s
      rw [isOpen_induced_iff]
      constructor
      · intro hs
        obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hs
        refine ⟨CircleDoubledSequence.proj ⁻¹' (V ∩ U),
          (hVo.inter hUo).preimage CircleDoubledSequence.continuous_proj, ?_⟩
        ext ⟨z, hz⟩; simp only [preimage_inter, mem_inter_iff, mem_preimage,
            CircleDoubledSequence.proj, hz, and_true, f]
      · rintro ⟨W, hWo, rfl⟩
        exact hWo.preimage (CircleDoubledSequence.continuous_pt.comp continuous_subtypeVal)
    · have hrange : range f = CircleDoubledSequence.proj ⁻¹' U := by
        ext y
        constructor
        · rintro ⟨⟨z, hz⟩, rfl⟩; exact hz
        · intro hy
          cases y with
          | pt z => exact ⟨⟨z, hy⟩, rfl⟩
          | twin n =>
            have hre : 0 < (CircleDoubledSequence.seqPt n : ℂ).re := by
              rw [CircleDoubledSequence.seqPt, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
              apply Real.cos_pos_of_mem_Ioo
              have hpos : (0 : ℝ) < CircleDoubledSequence.seqAngle n := by
                dsimp only [CircleDoubledSequence.seqAngle]; positivity
              have hle : CircleDoubledSequence.seqAngle n ≤ 1 / 4 := by
                dsimp only [CircleDoubledSequence.seqAngle]
                exact one_div_le_one_div_of_le (by norm_num) (by linarith)
              exact ⟨by linarith [Real.pi_pos], by linarith [Real.two_le_pi]⟩
            exact absurd hy (not_lt.mpr hre.le)
      rw [hrange]
      exact hUo.preimage CircleDoubledSequence.continuous_proj
  have : Nonempty U := ⟨⟨-1, by change ((-1 : Circle) : ℂ).re < 0; simp⟩⟩
  have : LocallyCompactSpace U := hUo.locallyCompactSpace
  have : BaireSpace U := BaireSpace.of_t2Space_locallyCompactSpace
  exact not_isMeagre_of_isOpenEmbedding hf_open not_isMeagre_of_baireSpace

/-- `CircleDoubledSequence` has a countable dispersion set: removing all `twin n` and all
rational-angle points `pt (Circle.exp q)` leaves a totally disconnected subspace. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet CircleDoubledSequence where
  exists_set := by
    let D : Set CircleDoubledSequence :=
      range CircleDoubledSequence.twin ∪
        range (fun q : ℚ ↦ CircleDoubledSequence.pt (Circle.exp (q : ℝ)))
    refine ⟨D, (countable_range _).union (countable_range _), ?_⟩
    intro s hsD hsc a ha b hb
    by_contra hne
    have hproj_ne : CircleDoubledSequence.proj a ≠ CircleDoubledSequence.proj b := by
      intro hpeq
      cases a with
      | twin n => exact hsD ha (Or.inl ⟨n, rfl⟩)
      | pt za =>
        cases b with
        | twin n => exact hsD hb (Or.inl ⟨n, rfl⟩)
        | pt zb => exact hne (congrArg CircleDoubledSequence.pt hpeq)
    -- Use `Complex.arg`? Even simpler: `proj '' s ⊆ Circle \ {exp q | q : ℚ}` is connected!
    -- Pick two distinct rational angles `q₁, q₂` separating `proj a` and `proj b` on `Circle`!
    let wa : Circle := CircleDoubledSequence.proj a
    let wb : Circle := CircleDoubledSequence.proj b
    let θa : ℝ := Complex.arg (wa : ℂ)
    let θb : ℝ := Complex.arg (wb : ℂ)
    have hθ_ne : θa ≠ θb := by
      intro heq
      apply hproj_ne
      apply Subtype.ext
      have h1 := Complex.norm_mul_exp_arg_mul_I (wa : ℂ)
      have h2 := Complex.norm_mul_exp_arg_mul_I (wb : ℂ)
      rw [Circle.norm_coe, Complex.ofReal_one, one_mul] at h1 h2
      rw [← h1, ← h2]
      exact congrArg (fun t : ℝ ↦ Complex.exp (↑t * Complex.I)) heq
    -- Ensure `θa < θb` by WLOG
    wlog hlt : θa < θb generalizing a b wa wb θa θb
    · exact this hb ha (Ne.symm hne) (Ne.symm hproj_ne) (Ne.symm hθ_ne)
        (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hθ_ne))
    obtain ⟨q₁, hq₁a, hq₁b⟩ := exists_rat_btwn hlt
    have hlt2 : θb < θa + 2 * Real.pi := by
      linarith [Complex.neg_pi_lt_arg (wa : ℂ), Complex.arg_le_pi (wb : ℂ)]
    obtain ⟨q₂, hq₂b, hq₂a⟩ := exists_rat_btwn hlt2
    let U₁ : Set Circle := Circle.exp '' Ioo (q₁ : ℝ) (q₂ : ℝ)
    let U₂ : Set Circle := Circle.exp '' Ioo (q₂ : ℝ) ((q₁ : ℝ) + 2 * Real.pi)
    have hexp_open : IsOpenMap Circle.exp := by
      intro V hVo
      rw [Metric.isOpen_iff]
      rintro _ ⟨t, htV, rfl⟩
      obtain ⟨δ, hδ, hδV⟩ := Metric.isOpen_iff.mp hVo t htV
      let ε : ℝ := min (δ / 2) 1
      have hε : 0 < ε := lt_min (half_pos hδ) zero_lt_one
      let g : Circle → ℝ := fun z ↦ Complex.arg ((z * (Circle.exp t)⁻¹ : Circle) : ℂ)
      have hg_cont : ContinuousAt g (Circle.exp t) := by
        have hmul : Continuous (fun z : Circle ↦ ((z * (Circle.exp t)⁻¹ : Circle) : ℂ)) :=
          continuous_subtypeVal.comp (continuous_id.mul continuous_const)
        have h1 : ((Circle.exp t * (Circle.exp t)⁻¹ : Circle) : ℂ) = 1 := by simp only [
            mul_inv_cancel, Circle.coe_one]
        have harg : ContinuousAt Complex.arg ((Circle.exp t * (Circle.exp t)⁻¹ : Circle) : ℂ) := by
          rw [h1]; exact Complex.continuousAt_arg (Or.inl (by norm_num))
        exact ContinuousAt.comp (f := fun z : Circle ↦ ((z * (Circle.exp t)⁻¹ : Circle) : ℂ))
          harg hmul.continuousAt
      have hgt : g (Circle.exp t) = 0 := by simp only [Circle.coe_mul, Circle.coe_inv,
          Circle.coe_exp, ne_eq, Complex.exp_ne_zero, not_false_eq_true, mul_inv_cancel₀,
          Complex.arg_one, g]
      obtain ⟨r, hr, hrball⟩ := Metric.continuousAt_iff.mp hg_cont ε hε
      refine ⟨r, hr, fun z hz ↦ ?_⟩
      have hgz : |g z| < ε := by simpa only [hgt, dist_zero_right, Real.norm_eq_abs] using hrball hz
      refine ⟨t + g z, hδV (by
        change dist (t + g z) t < δ
        rw [Real.dist_eq, add_sub_cancel_left]
        exact hgz.trans_le ((min_le_left _ _).trans (half_lt_self hδ).le)), ?_⟩
      rw [Circle.exp_add]
      have hexpg : Circle.exp (g z) = z * (Circle.exp t)⁻¹ := by
        apply Subtype.ext
        rw [Circle.coe_exp]
        have h := Complex.norm_mul_exp_arg_mul_I ((z * (Circle.exp t)⁻¹ : Circle) : ℂ)
        rw [Circle.norm_coe, Complex.ofReal_one, one_mul] at h
        exact h
      rw [hexpg]
      simp only [mul_inv_cancel_comm_assoc]
    have hU₁o : IsOpen U₁ := hexp_open _ isOpen_Ioo
    have hU₂o : IsOpen U₂ := hexp_open _ isOpen_Ioo
    have hdisj : Disjoint U₁ U₂ := by
      rw [Set.disjoint_left]
      rintro _ ⟨t₁, ht₁, rfl⟩ ⟨t₂, ht₂, hEq⟩
      rw [Circle.exp_eq_exp] at hEq
      obtain ⟨k, hk⟩ := hEq
      have hdiff1 : (0 : ℝ) < t₂ - t₁ := by linarith [ht₁.2, ht₂.1]
      have hdiff2 : t₂ - t₁ < 2 * Real.pi := by linarith [ht₁.1, ht₂.2]
      have hk_eq : t₂ - t₁ = (k : ℝ) * (2 * Real.pi) := by linarith
      have hk_pos : (0 : ℝ) < (k : ℝ) := by nlinarith [Real.pi_pos]
      have hk_lt : (k : ℝ) < 1 := by nlinarith [Real.pi_pos]
      have hk_int1 : 0 < k := by exact_mod_cast hk_pos
      have hk_int2 : k < (1 : ℤ) := by exact_mod_cast hk_lt
      omega
    have hcov : s ⊆ CircleDoubledSequence.proj ⁻¹' U₁ ∪ CircleDoubledSequence.proj ⁻¹' U₂ := by
      intro x hx
      let z : Circle := CircleDoubledSequence.proj x
      have hz_ne1 : z ≠ Circle.exp (q₁ : ℝ) := by
        intro hEq
        cases x with
        | twin n => exact hsD hx (Or.inl ⟨n, rfl⟩)
        | pt w =>
          have : w = Circle.exp (q₁ : ℝ) := hEq
          subst this
          exact hsD hx (Or.inr ⟨q₁, rfl⟩)
      have hz_ne2 : z ≠ Circle.exp (q₂ : ℝ) := by
        intro hEq
        cases x with
        | twin n => exact hsD hx (Or.inl ⟨n, rfl⟩)
        | pt w =>
          have : w = Circle.exp (q₂ : ℝ) := hEq
          subst this
          exact hsD hx (Or.inr ⟨q₂, rfl⟩)
      let α : ℝ := Complex.arg ((z * (Circle.exp (q₁ : ℝ))⁻¹ : Circle) : ℂ)
      let t : ℝ := if 0 ≤ α then (q₁ : ℝ) + α else (q₁ : ℝ) + α + 2 * Real.pi
      have hexp_t : Circle.exp t = z := by
        have hexp_α : Circle.exp α = z * (Circle.exp (q₁ : ℝ))⁻¹ := by
          apply Subtype.ext
          rw [Circle.coe_exp]
          have h := Complex.norm_mul_exp_arg_mul_I ((z * (Circle.exp (q₁ : ℝ))⁻¹ : Circle) : ℂ)
          rw [Circle.norm_coe, Complex.ofReal_one, one_mul] at h
          exact h
        dsimp only [t]
        split_ifs
        · rw [Circle.exp_add, hexp_α]; simp only [mul_inv_cancel_comm_assoc]
        · rw [Circle.exp_add, Circle.exp_two_pi, mul_one, Circle.exp_add, hexp_α]; simp only [
            mul_inv_cancel_comm_assoc]
      have ht_lo : (q₁ : ℝ) < t := by
        have hle : (q₁ : ℝ) ≤ t := by
          dsimp only [t]; split_ifs with h
          · linarith
          · linarith [Complex.neg_pi_lt_arg ((z * (Circle.exp (q₁ : ℝ))⁻¹ : Circle) : ℂ)]
        exact lt_of_le_of_ne hle (fun h ↦ hz_ne1 (hexp_t ▸ congrArg Circle.exp h).symm)
      have ht_hi : t < (q₁ : ℝ) + 2 * Real.pi := by
        dsimp only [t]; split_ifs with h
        · linarith [Complex.arg_le_pi ((z * (Circle.exp (q₁ : ℝ))⁻¹ : Circle) : ℂ), Real.pi_pos]
        · linarith [not_le.mp h]
      rcases lt_trichotomy t (q₂ : ℝ) with h1 | h2 | h3
      · exact Or.inl ⟨t, ⟨ht_lo, h1⟩, hexp_t⟩
      · exact absurd (hexp_t.symm.trans (congrArg Circle.exp h2)) hz_ne2
      · exact Or.inr ⟨t, ⟨h3, ht_hi⟩, hexp_t⟩
    have hb_mem : b ∈ s ∩ CircleDoubledSequence.proj ⁻¹' U₁ := by
      refine ⟨hb, θb, ⟨hq₁b, hq₂b⟩, ?_⟩
      apply Subtype.ext
      rw [Circle.coe_exp]
      have h := Complex.norm_mul_exp_arg_mul_I (wb : ℂ)
      rw [Circle.norm_coe, Complex.ofReal_one, one_mul] at h
      exact h
    have ha_mem : a ∈ s ∩ CircleDoubledSequence.proj ⁻¹' U₂ := by
      refine ⟨ha, θa + 2 * Real.pi, ⟨hq₂a, by linarith⟩, ?_⟩
      rw [Circle.exp_add, Circle.exp_two_pi, mul_one]
      apply Subtype.ext
      rw [Circle.coe_exp]
      have h := Complex.norm_mul_exp_arg_mul_I (wa : ℂ)
      rw [Circle.norm_coe, Complex.ofReal_one, one_mul] at h
      exact h
    obtain ⟨x, -, hx1, hx2⟩ := hsc _ _ (hU₁o.preimage CircleDoubledSequence.continuous_proj)
      (hU₂o.preimage CircleDoubledSequence.continuous_proj) hcov ⟨b, hb_mem⟩ ⟨a, ha_mem⟩
    exact disjoint_left.mp hdisj hx1 hx2

end CircleDoubledSequenceClosures

namespace MillerTwoLimitMadPsiClosures

/-- `MillerTwoLimitMadPsi hCH` has cardinality `𝔠`. -/
theorem cardinality_c (hCH : 𝔠 = Cardinal.aleph 1) :
    #(MillerTwoLimitMadPsi hCH) = 𝔠 := by
  let e : MillerTwoLimitMadPsi hCH ≃
      S2MillerRefinements.Punctured hCH ⊕ (TwoLimitSequence ⊕ MADPsiSpace) :=
    { toFun := fun w ↦ match w with | .old x => Sum.inl x | .rem d => Sum.inr d
      invFun := fun s ↦ match s with | .inl x => .old x | .inr d => .rem d
      left_inv := fun w ↦ by cases w <;> rfl
      right_inv := fun s ↦ by cases s <;> rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_sum, MADPsiSpace.cardinality_continuum]
  simp only [Cardinal.lift_id]
  apply le_antisymm
  · have h1 : #(S2MillerRefinements.Punctured hCH) ≤ 𝔠 := by
      obtain ⟨ℬ, hℬc, -, hℬbasis⟩ := exists_countable_basis (S2MillerRefinements.Punctured hCH)
      have hinj : Injective (fun x : S2MillerRefinements.Punctured hCH ↦ {U : ℬ | x ∈ U.val}) := by
        intro x y hxy
        dsimp only at hxy
        by_contra hne
        obtain ⟨U, hUℬ, hxU, hyU⟩ := hℬbasis.exists_subset_of_mem_open
          (mem_compl_singleton_iff.mpr hne) isClosed_singleton.isOpen_compl
        have hxmem : (⟨U, hUℬ⟩ : ℬ) ∈ {V : ℬ | x ∈ V.val} := hxU
        rw [hxy] at hxmem
        exact hyU hxmem rfl
      calc #(S2MillerRefinements.Punctured hCH) ≤ #(Set ℬ) := Cardinal.mk_le_of_injective hinj
        _ = 2 ^ #ℬ := Cardinal.mk_set
        _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left (by norm_num)
            (Cardinal.mk_le_aleph0_iff.mpr (Set.countable_coe_iff.mpr hℬc))
        _ = 𝔠 := Cardinal.two_power_aleph0
    have h2 : #TwoLimitSequence ≤ 𝔠 :=
      (Cardinal.mk_le_aleph0_iff.mpr inferInstance).trans Cardinal.aleph0_le_continuum
    have h23 : #TwoLimitSequence + 𝔠 ≤ 𝔠 :=
      (add_le_add h2 le_rfl).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_le_continuum)
    exact (add_le_add h1 h23).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_le_continuum)
  · exact le_trans (le_add_left le_rfl) (le_add_left le_rfl)

/-- `MillerTwoLimitMadPsi hCH` is separable, as its open dense subspace `Punctured hCH` is
second countable (hence separable). -/
theorem separableSpace (hCH : 𝔠 = Cardinal.aleph 1) :
    SeparableSpace (MillerTwoLimitMadPsi hCH) := by
  have : SeparableSpace (S2MillerRefinements.Punctured hCH) := inferInstance
  exact (S2MillerRefinements.MillerAttach.denseRange_old (hCH := hCH)
    (D := TwoLimitSequence ⊕ MADPsiSpace)).separableSpace
    (S2MillerRefinements.MillerAttach.isOpenEmbedding_old (hCH := hCH)
      (D := TwoLimitSequence ⊕ MADPsiSpace)).continuous

/-- `MillerTwoLimitMadPsi hCH` is not coherent, as `TwoLimitSequence` embeds as a closed
subspace. -/
theorem not_coherentSpace (hCH : 𝔠 = Cardinal.aleph 1) :
    ¬CoherentSpace (MillerTwoLimitMadPsi hCH) := by
  intro hcoh
  let f : TwoLimitSequence → MillerTwoLimitMadPsi hCH :=
    S2MillerRefinements.MillerAttach.rem (hCH := hCH) (D := TwoLimitSequence ⊕ MADPsiSpace) ∘
      Sum.inl
  have hf : IsClosedEmbedding f :=
    (S2MillerRefinements.MillerAttach.isClosedEmbedding_rem
      (hCH := hCH) (D := TwoLimitSequence ⊕ MADPsiSpace)).comp IsClosedEmbedding.inl
  have hcohT : CoherentSpace TwoLimitSequence := by
    refine ⟨fun K₁ K₂ hK₁ _ hK₂ _ ↦ ?_⟩
    have hK₁' : IsCompact (f '' K₁) := hK₁.image hf.continuous
    have hK₂' : IsCompact (f '' K₂) := hK₂.image hf.continuous
    have : T1Space (MillerTwoLimitMadPsi hCH) := MillerTwoLimitMadPsi.t1Space hCH
    have hI := hcoh.isCompact_inter _ _ hK₁' (isSaturated_of_t1 _) hK₂' (isSaturated_of_t1 _)
    rw [← image_inter hf.injective] at hI
    exact hf.isEmbedding.isCompact_iff.mpr hI
  let K₁ : Set TwoLimitSequence := {x | x ≠ TwoLimitSequence.lim true}
  let K₂ : Set TwoLimitSequence := {x | x ≠ TwoLimitSequence.lim false}
  have hK₁ : IsCompact K₁ := by
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hUcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (show TwoLimitSequence.lim false ∈ K₁ by simp [K₁]))
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((TwoLimitSequence.isOpen_iff.mp (hUo i₀)) false hi₀)
    have hpick : ∀ k : Fin N, ∃ i : ι, TwoLimitSequence.nat k.val ∈ U i := fun k ↦
      mem_iUnion.mp (hUcov (show TwoLimitSequence.nat k.val ∈ K₁ by simp [K₁]))
    choose g hg using hpick
    classical
    refine ⟨insert i₀ (Finset.univ.image g), fun x hx ↦ ?_⟩
    cases x with
    | lim b =>
      cases b with
      | false => exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      | true => exact (hx rfl).elim
    | nat k =>
      by_cases hk : k < N
      · exact mem_iUnion₂.mpr ⟨g ⟨k, hk⟩,
          Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (Finset.mem_univ _)), hg ⟨k, hk⟩⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hN k (not_lt.mp hk)⟩
  have hK₂ : IsCompact K₂ := by
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hUcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (show TwoLimitSequence.lim true ∈ K₂ by simp [K₂]))
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((TwoLimitSequence.isOpen_iff.mp (hUo i₀)) true hi₀)
    have hpick : ∀ k : Fin N, ∃ i : ι, TwoLimitSequence.nat k.val ∈ U i := fun k ↦
      mem_iUnion.mp (hUcov (show TwoLimitSequence.nat k.val ∈ K₂ by simp [K₂]))
    choose g hg using hpick
    classical
    refine ⟨insert i₀ (Finset.univ.image g), fun x hx ↦ ?_⟩
    cases x with
    | lim b =>
      cases b with
      | true => exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      | false => exact (hx rfl).elim
    | nat k =>
      by_cases hk : k < N
      · exact mem_iUnion₂.mpr ⟨g ⟨k, hk⟩,
          Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (Finset.mem_univ _)), hg ⟨k, hk⟩⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hN k (not_lt.mp hk)⟩
  have hI : IsCompact (K₁ ∩ K₂) :=
    hcohT.isCompact_inter K₁ K₂ hK₁ (isSaturated_of_t1 _) hK₂ (isSaturated_of_t1 _)
  have hcov : K₁ ∩ K₂ ⊆ ⋃ n : ℕ, {TwoLimitSequence.nat n} := by
    rintro x ⟨h1, h2⟩
    cases x with
    | nat n => exact mem_iUnion.mpr ⟨n, rfl⟩
    | lim b => cases b with | false => exact (h2 rfl).elim | true => exact (h1 rfl).elim
  obtain ⟨t, ht⟩ := hI.elim_finite_subcover (fun n : ℕ ↦ {TwoLimitSequence.nat n})
    (fun n ↦ TwoLimitSequence.isOpen_singleton_nat n) hcov
  let N : ℕ := t.sup id + 1
  have hmem : TwoLimitSequence.nat N ∈ K₁ ∩ K₂ := ⟨by simp [K₁], by simp [K₂]⟩
  obtain ⟨k, hkt, hkEq⟩ := mem_iUnion₂.mp (ht hmem)
  rw [mem_singleton_iff] at hkEq
  have hNk : N = k := by cases hkEq; rfl
  have hle : k ≤ t.sup id := Finset.le_sup (f := id) hkt
  omega

/-- `MillerTwoLimitMadPsi hCH` is not countably paracompact, as `MADPsiSpace` embeds as a closed
subspace. -/
theorem not_countablyParacompactSpace (hCH : 𝔠 = Cardinal.aleph 1) :
    ¬CountablyParacompactSpace (MillerTwoLimitMadPsi hCH) := by
  intro hcp
  have hcomp : IsClosedEmbedding
      (S2MillerRefinements.MillerAttach.rem (hCH := hCH) (D := TwoLimitSequence ⊕ MADPsiSpace) ∘
        Sum.inr) :=
    (S2MillerRefinements.MillerAttach.isClosedEmbedding_rem
      (hCH := hCH) (D := TwoLimitSequence ⊕ MADPsiSpace)).comp IsClosedEmbedding.inr
  exact MADPsiSpace.not_countablyParacompactSpace hcomp.countablyParacompactSpace

/-- `MillerTwoLimitMadPsi hCH` is not Lindelöf, as `MADPsiSpace` embeds as a closed subspace and
contains an uncountable closed discrete set. -/
theorem not_lindelofSpace (hCH : 𝔠 = Cardinal.aleph 1) :
    ¬LindelofSpace (MillerTwoLimitMadPsi hCH) := by
  intro hl
  let f : MADPsiSpace → MillerTwoLimitMadPsi hCH :=
    S2MillerRefinements.MillerAttach.rem (hCH := hCH) (D := TwoLimitSequence ⊕ MADPsiSpace) ∘
      Sum.inr
  have hf : IsClosedEmbedding f :=
    (S2MillerRefinements.MillerAttach.isClosedEmbedding_rem
      (hCH := hCH) (D := TwoLimitSequence ⊕ MADPsiSpace)).comp IsClosedEmbedding.inr
  have hL : IsLindelof (range f) := hf.isClosed_range.isLindelof
  have hLM : LindelofSpace MADPsiSpace :=
    isLindelof_univ_iff.mp (hf.isEmbedding.isLindelof_iff.mpr (by simpa only [image_univ] using hL))
  let _ : TopologicalSpace infiniteMADFamily := ⊥
  have _ : DiscreteTopology infiniteMADFamily := ⟨rfl⟩
  have hpt : IsClosedEmbedding (PsiSpace.point : infiniteMADFamily → MADPsiSpace) :=
    PsiSpace.isClosedEmbedding_point
  have hLpt : IsLindelof (range (PsiSpace.point : infiniteMADFamily → MADPsiSpace)) :=
    hpt.isClosed_range.isLindelof
  have hLfam : LindelofSpace infiniteMADFamily :=
    isLindelof_univ_iff.mp
      (hpt.isEmbedding.isLindelof_iff.mpr (by simpa only [image_univ] using hLpt))
  obtain ⟨t, htc, htcov⟩ := hLfam.isLindelof_univ.elim_countable_subcover
    (fun a : infiniteMADFamily ↦ ({a} : Set infiniteMADFamily))
    (fun _ ↦ isOpen_discrete _) (fun a _ ↦ mem_iUnion.mpr ⟨a, rfl⟩)
  have hsub : (univ : Set infiniteMADFamily) ⊆ t := fun a _ ↦ by
    obtain ⟨b, hbt, hab⟩ := mem_iUnion₂.mp (htcov (mem_univ a))
    exact (mem_singleton_iff.mp hab) ▸ hbt
  have hcount : Countable infiniteMADFamily := Set.countable_univ_iff.mp (htc.mono hsub)
  have hle : 𝔠 ≤ ℵ₀ := by
    calc 𝔠 ≤ #(ℕ → Bool) := by simp only [Cardinal.mk_pi, Cardinal.mk_fintype, Fintype.card_bool,
        Nat.cast_ofNat, Cardinal.prod_const, Cardinal.lift_eq_id, id_eq, Cardinal.mk_eq_aleph0,
        Cardinal.two_power_aleph0, Std.le_refl]
      _ ≤ #infiniteMADFamily := Cardinal.mk_le_of_injective fun x y h ↦
          MADPsiSpace.injective_binaryPoint (congrArg PsiSpace.point h)
      _ ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hcount
  exact not_le_of_gt Cardinal.aleph0_lt_continuum hle

/-- `MillerAttach hCH D` is first countable whenever `D` is first countable (and separable). -/
theorem firstCountableTopology_millerAttach {hCH : 𝔠 = Cardinal.aleph 1}
    {D : Type*} [TopologicalSpace D] [SeparableSpace D] [FirstCountableTopology D] :
    FirstCountableTopology (S2MillerRefinements.MillerAttach hCH D) where
  nhds_generated_countable w := by
    cases w with
    | old z =>
      have : (𝓝 z).IsCountablyGenerated := inferInstance
      rw [← (S2MillerRefinements.MillerAttach.isOpenEmbedding_old (hCH := hCH)
        (D := D)).map_nhds_eq z]
      exact inferInstance
    | rem d =>
      obtain ⟨V, hVbasis⟩ := Filter.exists_antitone_basis (𝓝 d)
      have hbasis : (𝓝 (S2MillerRefinements.MillerAttach.rem (hCH := hCH) d)).HasBasis
          (fun _ : ℕ × ℕ × ℕ ↦ True) (fun p ↦
            S2MillerRefinements.MillerAttach.collar (hCH := hCH) (V p.1)
              (1 / ((p.2.1 : ℝ) + 1)) (1 / ((p.2.2 : ℝ) + 1))) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨⟨j, k, m⟩, _, hCs⟩ ↦ ?_⟩⟩
        · obtain ⟨W, hWs, hWo, hdW⟩ := mem_nhds_iff.mp hs
          obtain ⟨U, ε, s₀, hUo, hdU, hε, hs₀, hs₁, hcol⟩ :=
            (S2MillerRefinements.MillerAttach.isOpen_iff.mp hWo).2 d hdW
          obtain ⟨j, -, hjU⟩ := hVbasis.toHasBasis.mem_iff.mp (hUo.mem_nhds hdU)
          obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
          obtain ⟨m, hm⟩ := exists_nat_one_div_lt hs₀
          refine ⟨(j, k, m), trivial, ?_⟩
          exact (S2MillerRefinements.MillerAttach.collar_mono hjU hk.le hm.le).trans
            (hcol.trans hWs)
        · have hVnhds : V j ∈ 𝓝 d := hVbasis.mem j
          obtain ⟨U, hUV, hUo, hdU⟩ := mem_nhds_iff.mp hVnhds
          have hε : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
          have hs₀ : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
          have hs₁ : (1 : ℝ) / ((m : ℝ) + 1) ≤ 1 := by
            rw [div_le_one (by positivity)]; linarith
          have hcol_open := S2MillerRefinements.MillerAttach.isOpen_collar
            (hCH := hCH) hUo hε hs₀ hs₁
          have hsub : S2MillerRefinements.MillerAttach.collar (hCH := hCH) U
              (1 / ((k : ℝ) + 1)) (1 / ((m : ℝ) + 1)) ⊆ s :=
            (S2MillerRefinements.MillerAttach.collar_mono hUV le_rfl le_rfl).trans hCs
          exact Filter.mem_of_superset (hcol_open.mem_nhds hdU) hsub
      exact hbasis.isCountablyGenerated

/-- `MillerTwoLimitMadPsi hCH` is first countable. -/
theorem firstCountableTopology (hCH : 𝔠 = Cardinal.aleph 1) :
    FirstCountableTopology (MillerTwoLimitMadPsi hCH) :=
  firstCountableTopology_millerAttach

/-- `MillerTwoLimitMadPsi hCH` is not weakly locally compact: otherwise `Punctured hCH` would be
locally compact and second countable (hence `σ`-compact), making `MillerBiconnectedSet` a
`σ`-compact Hausdorff normal biconnected space, hence a subsingleton. -/
theorem not_weaklyLocallyCompactSpace (hCH : 𝔠 = Cardinal.aleph 1) :
    ¬WeaklyLocallyCompactSpace (MillerTwoLimitMadPsi hCH) := by
  intro hwlc
  have hP_wlc : WeaklyLocallyCompactSpace (S2MillerRefinements.Punctured hCH) := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨K, hKcomp, hKnhds⟩ :=
      hwlc.exists_compact_mem_nhds (S2MillerRefinements.MillerAttach.old x)
    let r : ℝ := dist x.val (S2MillerRefinements.millerOffSeedPoint hCH) / 2
    have hr : 0 < r := half_pos (dist_pos.mpr x.property)
    let O : Set (MillerTwoLimitMadPsi hCH) :=
      {w | match w with
        | .rem _ => True
        | .old z => dist z.val (S2MillerRefinements.millerOffSeedPoint hCH) < r}
    have hOo : IsOpen O := by
      rw [S2MillerRefinements.MillerAttach.isOpen_iff]
      refine ⟨?_, fun d _ ↦ ⟨univ, r, 1, isOpen_univ, trivial, hr, zero_lt_one, le_rfl, ?_⟩⟩
      · have heq : S2MillerRefinements.MillerAttach.old ⁻¹' O =
            Subtype.val ⁻¹' Metric.ball (S2MillerRefinements.millerOffSeedPoint hCH) r := rfl
        rw [heq]
        exact Metric.isOpen_ball.preimage continuous_subtypeVal
      · intro w hw
        cases w with
        | rem _ => trivial
        | old z => exact Metric.mem_ball.mp hw.1
    have hKc_comp : IsCompact (K ∩ Oᶜ) := hKcomp.inter_right hOo.isClosed_compl
    have hKc_sub : K ∩ Oᶜ ⊆ range (S2MillerRefinements.MillerAttach.old (hCH := hCH)
        (D := TwoLimitSequence ⊕ MADPsiSpace)) := by
      rintro w ⟨-, hwOc⟩
      cases w with
      | rem d => exact (hwOc trivial).elim
      | old z => exact ⟨z, rfl⟩
    let K' : Set (S2MillerRefinements.Punctured hCH) :=
      S2MillerRefinements.MillerAttach.old ⁻¹' (K ∩ Oᶜ)
    have hK'comp : IsCompact K' := by
      have himg : S2MillerRefinements.MillerAttach.old '' K' = K ∩ Oᶜ :=
        image_preimage_eq_iff.mpr hKc_sub
      exact (S2MillerRefinements.MillerAttach.isOpenEmbedding_old (hCH := hCH)
        (D := TwoLimitSequence ⊕ MADPsiSpace)).isEmbedding.isCompact_iff.mpr (himg ▸ hKc_comp)
    have hK'nhds : K' ∈ 𝓝 x := by
      have h1 : S2MillerRefinements.MillerAttach.old ⁻¹' K ∈ 𝓝 x :=
        (S2MillerRefinements.MillerAttach.isOpenEmbedding_old (hCH := hCH)
          (D := TwoLimitSequence ⊕ MADPsiSpace)).continuous.continuousAt.preimage_mem_nhds hKnhds
      have h2 : S2MillerRefinements.MillerAttach.old ⁻¹' Oᶜ ∈ 𝓝 x := by
        have hopen : IsOpen ({z : S2MillerRefinements.Punctured hCH |
            r < dist z.val (S2MillerRefinements.millerOffSeedPoint hCH)}) :=
          isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)
        have hrx : r < dist x.val (S2MillerRefinements.millerOffSeedPoint hCH) := by
          dsimp only [r]; linarith [dist_pos.mpr x.property]
        refine Filter.mem_of_superset (hopen.mem_nhds hrx) ?_
        intro z hz
        exact not_lt.mpr (show r ≤ dist z.val (S2MillerRefinements.millerOffSeedPoint hCH) from
          le_of_lt hz)
      exact inter_mem h1 h2
    exact ⟨K', hK'comp, hK'nhds⟩
  have : LocallyCompactSpace (S2MillerRefinements.Punctured hCH) := inferInstance
  have : SigmaCompactSpace (S2MillerRefinements.Punctured hCH) := inferInstance
  have : SigmaCompactSpace MillerBiconnectedSet := by
    refine ⟨⟨fun n ↦ match n with
      | 0 => {S2MillerRefinements.millerOffSeedPoint hCH}
      | k + 1 => Subtype.val '' compactCovering (S2MillerRefinements.Punctured hCH) k,
      fun n ↦ by
        cases n with
        | zero => exact isCompact_singleton
        | succ k => exact (isCompact_compactCovering _ k).image continuous_subtypeVal,
      ?_⟩⟩
    apply eq_univ_of_forall
    intro x
    by_cases hx : x = S2MillerRefinements.millerOffSeedPoint hCH
    · exact mem_iUnion.mpr ⟨0, hx⟩
    · have hcov : (⟨x, hx⟩ : S2MillerRefinements.Punctured hCH) ∈
          ⋃ k, compactCovering (S2MillerRefinements.Punctured hCH) k := by
        rw [iUnion_compactCovering]; trivial
      obtain ⟨k, hk⟩ := mem_iUnion.mp hcov
      exact mem_iUnion.mpr ⟨k + 1, ⟨⟨x, hx⟩, hk, rfl⟩⟩
  have : BiconnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.biconnectedSpace hCH
  have hsub : Subsingleton MillerBiconnectedSet :=
    subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace
  exact MillerBiconnectedSet.not_isCompletelyMetrizableSpace hCH inferInstance

/-- `MillerTwoLimitMadPsi hCH` is not pseudocompact: `MillerBiconnectedSet` is noncompact in
`ℝ × ℝ`, yielding a continuous unbounded real-valued function supported away from the attached
remainder. -/
theorem not_pseudocompactSpace (hCH : 𝔠 = Cardinal.aleph 1) :
    ¬PseudocompactSpace (MillerTwoLimitMadPsi hCH) := by
  intro hp
  have hnotcomp : ¬CompactSpace MillerBiconnectedSet := fun _ ↦
    MillerBiconnectedSet.not_isCompletelyMetrizableSpace hCH inferInstance
  have hSnotcomp : ¬IsCompact (range (Subtype.val : ↥MillerBiconnectedSet → MillerPlane.carrier)) :=
    fun hc ↦ hnotcomp (isCompact_univ_iff.mp
      ((IsEmbedding.subtypeVal (p := (· ∈ MillerBiconnectedSet))).isCompact_iff.mpr (by
        simpa only [image_univ] using hc)))
  let p₀ : MillerPlane.carrier := (S2MillerRefinements.millerOffSeedPoint hCH).val
  by_cases hbdd : Bornology.IsBounded
      (range (Subtype.val : ↥MillerBiconnectedSet → MillerPlane.carrier))
  · -- Bounded and noncompact in `MillerPlane.carrier`, so not closed: pick `q ∈ closure S \ S`.
    have hnotcl : ¬IsClosed
        (range (Subtype.val : ↥MillerBiconnectedSet → MillerPlane.carrier)) := fun hcl ↦
      hSnotcomp (Metric.isCompact_of_isClosed_isBounded hcl hbdd)
    have hex_q : ∃ q ∈ closure (range (Subtype.val : ↥MillerBiconnectedSet → MillerPlane.carrier)),
        q ∉ range (Subtype.val : ↥MillerBiconnectedSet → MillerPlane.carrier) := by
      by_contra h
      push Not at h
      exact hnotcl (closure_subset_iff_isClosed.mp h)
    obtain ⟨q, hqcl, hqnot⟩ := hex_q
    have hqp₀ : q ≠ p₀ := fun h ↦ hqnot ⟨S2MillerRefinements.millerOffSeedPoint hCH, h.symm⟩
    let r : ℝ := dist q p₀ / 2
    have hr : 0 < r := half_pos (dist_pos.mpr hqp₀)
    let g : MillerTwoLimitMadPsi hCH → ℝ := fun w ↦ match w with
      | .rem _ => 0
      | .old z => max 0 (r - dist z.val.val q) / dist z.val.val q
    have hg_cont : Continuous g := by
      rw [continuous_iff_continuousAt]
      intro w
      cases w with
      | rem d =>
        have hO : IsOpen {u : MillerTwoLimitMadPsi hCH | match u with
            | .rem _ => True
            | .old z => dist z.val (S2MillerRefinements.millerOffSeedPoint hCH) < r} := by
          rw [S2MillerRefinements.MillerAttach.isOpen_iff]
          refine ⟨?_, fun d' _ ↦ ⟨univ, r, 1, isOpen_univ, trivial, hr, zero_lt_one, le_rfl, ?_⟩⟩
          · exact Metric.isOpen_ball.preimage continuous_subtypeVal
          · intro u hu; cases u with | rem _ => trivial | old z => exact Metric.mem_ball.mp hu.1
        refine (continuousAt_const (y := (0 : ℝ))).congr ?_
        filter_upwards [hO.mem_nhds trivial] with u hu
        cases u with
        | rem _ => rfl
        | old z =>
          have htri : dist q p₀ ≤ dist q z.val.val + dist z.val.val p₀ := dist_triangle _ _ _
          have hdz : dist z.val.val p₀ < r := hu
          have hge : r ≤ dist z.val.val q := by
            rw [dist_comm q z.val.val] at htri; dsimp only [r] at hdz ⊢; linarith
          change 0 = max 0 (r - dist z.val.val q) / dist z.val.val q
          rw [max_eq_left (sub_nonpos.mpr hge), zero_div]
      | old z =>
        have hne : dist z.val.val q ≠ 0 :=
          (dist_pos.mpr fun h ↦ hqnot ⟨z.val, h⟩).ne'
        have hcont_old : ContinuousAt
            (fun y : S2MillerRefinements.Punctured hCH ↦
              max 0 (r - dist y.val.val q) / dist y.val.val q) z :=
          ((continuous_const.max (continuous_const.sub
            ((continuous_subtypeVal.comp continuous_subtypeVal).dist
              continuous_const))).continuousAt).div
            (((continuous_subtypeVal.comp continuous_subtypeVal).dist
              continuous_const).continuousAt) hne
        have h1 : ContinuousAt (g ∘ S2MillerRefinements.MillerAttach.old) z := hcont_old
        exact (S2MillerRefinements.MillerAttach.isOpenEmbedding_old (hCH := hCH)
          (D := TwoLimitSequence ⊕ MADPsiSpace)).continuousAt_iff.mp h1
    obtain ⟨M, hM⟩ := (hp.bddAbove_and_bddBelow_range ⟨g, hg_cont⟩).1
    let δ : ℝ := min (r / 2) (r / (2 * (max M 0 + 1)))
    have hδ : 0 < δ := lt_min (half_pos hr) (by positivity)
    obtain ⟨y, hyball, ⟨x, rfl⟩⟩ := mem_closure_iff.mp hqcl (Metric.ball q δ) Metric.isOpen_ball
      (Metric.mem_ball_self hδ)
    have hxp₀ : x ≠ S2MillerRefinements.millerOffSeedPoint hCH := by
      intro hEq
      have h1 : dist p₀ q < r / 2 := by
        dsimp only [p₀]; rw [← hEq]
        exact (Metric.mem_ball.mp hyball).trans_le (min_le_left _ _)
      rw [dist_comm] at h1; dsimp only [r] at h1; linarith [dist_pos.mpr hqp₀]
    have hdx_pos : 0 < dist x.val q := dist_pos.mpr fun h ↦ hqnot ⟨x, h⟩
    have hdx_lt1 : dist x.val q < r / 2 := (Metric.mem_ball.mp hyball).trans_le (min_le_left _ _)
    have hdx_lt2 : dist x.val q < r / (2 * (max M 0 + 1)) :=
      (Metric.mem_ball.mp hyball).trans_le (min_le_right _ _)
    have hval : M < g (S2MillerRefinements.MillerAttach.old ⟨x, hxp₀⟩) := by
      change M < max 0 (r - dist x.val q) / dist x.val q
      have hnum : r / 2 < r - dist x.val q := by linarith
      have hmax : r / 2 < max 0 (r - dist x.val q) := hnum.trans_le (le_max_right _ _)
      have hdiv : max M 0 + 1 < (r / 2) / dist x.val q := by
        rw [lt_div_iff₀ hdx_pos]
        have hmul := (lt_div_iff₀ (by positivity : (0 : ℝ) < 2 * (max M 0 + 1))).mp hdx_lt2
        linarith
      have hdiv2 : (r / 2) / dist x.val q < max 0 (r - dist x.val q) / dist x.val q :=
        div_lt_div_of_pos_right hmax hdx_pos
      linarith [le_max_left M 0]
    exact not_le_of_gt hval (hM ⟨S2MillerRefinements.MillerAttach.old ⟨x, hxp₀⟩, rfl⟩)
  · -- Unbounded in `ℝ × ℝ`: `z ↦ max 0 (dist z p₀ - 1)` is continuous and unbounded!
    let g : MillerTwoLimitMadPsi hCH → ℝ := fun w ↦ match w with
      | .rem _ => 0
      | .old z => max 0 (dist z.val.val p₀ - 1)
    have hg_cont : Continuous g := by
      rw [continuous_iff_continuousAt]
      intro w
      cases w with
      | rem d =>
        have hO : IsOpen {u : MillerTwoLimitMadPsi hCH | match u with
            | .rem _ => True
            | .old z => dist z.val (S2MillerRefinements.millerOffSeedPoint hCH) < 1} := by
          rw [S2MillerRefinements.MillerAttach.isOpen_iff]
          refine ⟨?_, fun d' _ ↦ ⟨univ, 1, 1, isOpen_univ, trivial, zero_lt_one, zero_lt_one,
            le_rfl, ?_⟩⟩
          · exact Metric.isOpen_ball.preimage continuous_subtypeVal
          · intro u hu; cases u with | rem _ => trivial | old z => exact Metric.mem_ball.mp hu.1
        refine (continuousAt_const (y := (0 : ℝ))).congr ?_
        filter_upwards [hO.mem_nhds trivial] with u hu
        cases u with
        | rem _ => rfl
        | old z =>
          change 0 = max 0 (dist z.val.val p₀ - 1)
          exact (max_eq_left (sub_nonpos.mpr (le_of_lt hu))).symm
      | old z =>
        have hcont_old : ContinuousAt
            (fun y : S2MillerRefinements.Punctured hCH ↦ max 0 (dist y.val.val p₀ - 1)) z :=
          (continuous_const.max (((continuous_subtypeVal.comp continuous_subtypeVal).dist
            continuous_const).sub continuous_const)).continuousAt
        exact (S2MillerRefinements.MillerAttach.isOpenEmbedding_old (hCH := hCH)
          (D := TwoLimitSequence ⊕ MADPsiSpace)).continuousAt_iff.mp hcont_old
    obtain ⟨M, hM⟩ := (hp.bddAbove_and_bddBelow_range ⟨g, hg_cont⟩).1
    apply hbdd
    rw [Metric.isBounded_iff_subset_closedBall p₀]
    refine ⟨max M 0 + 1, ?_⟩
    rintro _ ⟨x, rfl⟩
    rw [Metric.mem_closedBall]
    by_cases hxp₀ : x = S2MillerRefinements.millerOffSeedPoint hCH
    · rw [hxp₀, dist_self]; linarith [le_max_right M 0]
    · have hle := hM ⟨S2MillerRefinements.MillerAttach.old ⟨x, hxp₀⟩, rfl⟩
      change max 0 (dist x.val p₀ - 1) ≤ M at hle
      linarith [le_max_right (0 : ℝ) (dist x.val p₀ - 1), le_max_left M 0]

end MillerTwoLimitMadPsiClosures

/-! ### Part 4: `KnasterOmegaOneDispersionSpaces` (3 spaces) -/

section KnasterHelpers

/-- A concrete irrational height `y₀ = √2 / 16 ∈ (1/16, 1/8)` used to build unbounded continuous
functions and closed discrete sequences on `KnasterKuratowski.params`. -/
private def irrHeight : ℝ := Real.sqrt 2 / 16

private theorem irrHeight_gt : (1 : ℝ) / 16 < irrHeight := by
  dsimp only [irrHeight]
  have h1 : (1 : ℝ) < Real.sqrt 2 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  linarith

private theorem irrHeight_lt : irrHeight < (1 : ℝ) / 8 := by
  dsimp only [irrHeight]
  have h2 : Real.sqrt 2 < 2 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  linarith

private theorem not_exists_rat_irrHeight : ¬∃ q : ℚ, (q : ℝ) = irrHeight := by
  rintro ⟨q, hq⟩
  have h16 : ((16 * q : ℚ) : ℝ) = Real.sqrt 2 := by
    push_cast
    dsimp only [irrHeight] at hq
    linarith
  exact irrational_sqrt_two ⟨16 * q, h16⟩

/-- The missing point `(someEndpoint, √2 / 16)` in `ℝ × ℝ` does not lie in
`KnasterKuratowski.params`. -/
private def missingFanPt : ℝ × ℝ := (KnasterKuratowski.someEndpoint, irrHeight)

private theorem param_val_ne_missingFanPt (q : KnasterKuratowski.params) :
    q.val ≠ missingFanPt := by
  intro h
  have h1 : q.val.1 = KnasterKuratowski.someEndpoint := congrArg Prod.fst h
  have h2 : q.val.2 = irrHeight := congrArg Prod.snd h
  have hrat : ∃ r : ℚ, (r : ℝ) = q.val.2 :=
    q.property.2.2.mp (h1 ▸ KnasterKuratowski.someEndpoint_mem)
  rw [h2] at hrat
  exact not_exists_rat_irrHeight hrat

/-- A continuous unbounded function on `KnasterKuratowski.params` supported inside the open ball of
radius `1 / 32` around `missingFanPt` (hence vanishing on `y ≥ 1 / 4` and near `y = 0`). -/
private def unboundedFanFn (q : KnasterKuratowski.params) : ℝ :=
  max 0 ((1 : ℝ) / 32 - dist q.val missingFanPt) / dist q.val missingFanPt

private theorem continuous_unboundedFanFn : Continuous unboundedFanFn := by
  refine Continuous.div ?_ (continuous_subtypeVal.dist continuous_const) fun q ↦
    (dist_pos.mpr (param_val_ne_missingFanPt q)).ne'
  exact continuous_const.max
    (continuous_const.sub (continuous_subtypeVal.dist continuous_const))

private theorem unboundedFanFn_eq_zero_of_dist_ge {q : KnasterKuratowski.params}
    (h : (1 : ℝ) / 32 ≤ dist q.val missingFanPt) : unboundedFanFn q = 0 := by
  dsimp only [unboundedFanFn]
  rw [max_eq_left (sub_nonpos.mpr h), zero_div]

private theorem unboundedFanFn_unbounded (M : ℝ) :
    ∃ q : KnasterKuratowski.params, M < unboundedFanFn q := by
  let δ : ℝ := min ((1 : ℝ) / 64) ((1 : ℝ) / (64 * (max M 0 + 1)))
  have hδ : 0 < δ := lt_min (by norm_num) (by positivity)
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show irrHeight - δ < irrHeight by linarith)
  have hr_pos : (0 : ℝ) ≤ (r : ℝ) := by
    have : δ ≤ 1 / 64 := min_le_left _ _
    linarith [irrHeight_gt]
  have hr_lt : (r : ℝ) < 1 / 2 := by linarith [irrHeight_lt]
  let q : KnasterKuratowski.params :=
    ⟨(KnasterKuratowski.someEndpoint, (r : ℝ)), KnasterKuratowski.someEndpoint_mem.1,
      ⟨hr_pos, hr_lt⟩, iff_of_true KnasterKuratowski.someEndpoint_mem ⟨r, rfl⟩⟩
  refine ⟨q, ?_⟩
  have hdist : dist q.val missingFanPt = irrHeight - (r : ℝ) := by
    change max (dist KnasterKuratowski.someEndpoint KnasterKuratowski.someEndpoint)
      (dist (r : ℝ) irrHeight) = irrHeight - (r : ℝ)
    rw [dist_self, max_eq_right dist_nonneg, Real.dist_eq,
      abs_of_neg (sub_neg.mpr hr2), neg_sub]
  have hd_pos : 0 < dist q.val missingFanPt := by rw [hdist]; linarith
  have hd_lt : dist q.val missingFanPt < δ := by rw [hdist]; linarith
  have hd_lt1 : dist q.val missingFanPt < 1 / 64 := hd_lt.trans_le (min_le_left _ _)
  have hd_lt2 : dist q.val missingFanPt < 1 / (64 * (max M 0 + 1)) :=
    hd_lt.trans_le (min_le_right _ _)
  dsimp only [unboundedFanFn]
  have hnum : (1 : ℝ) / 64 < (1 : ℝ) / 32 - dist q.val missingFanPt := by linarith
  have hmax : (1 : ℝ) / 64 < max 0 ((1 : ℝ) / 32 - dist q.val missingFanPt) :=
    hnum.trans_le (le_max_right _ _)
  have hdiv : max M 0 + 1 < ((1 : ℝ) / 64) / dist q.val missingFanPt := by
    rw [lt_div_iff₀ hd_pos]
    have hmul := (lt_div_iff₀ (by positivity : (0 : ℝ) < 64 * (max M 0 + 1))).mp hd_lt2
    linarith
  have hdiv2 : ((1 : ℝ) / 64) / dist q.val missingFanPt <
      max 0 ((1 : ℝ) / 32 - dist q.val missingFanPt) / dist q.val missingFanPt :=
    div_lt_div_of_pos_right hmax hd_pos
  linarith [le_max_left M 0]

/-- A concrete nontrivial convergent sequence in `KnasterKuratowski.params` avoiding `baseParam`. -/
private def fanSeq (n : ℕ) : KnasterKuratowski.params :=
  ⟨(KnasterKuratowski.someEndpoint, ((1 : ℚ) / 4 + 1 / ((n : ℚ) + 10) : ℚ)),
    KnasterKuratowski.someEndpoint_mem.1,
    ⟨by push_cast; positivity, by
      push_cast
      have h1 : (1 : ℝ) / ((n : ℝ) + 10) ≤ 1 / 10 :=
        one_div_le_one_div_of_le (by norm_num) (by linarith)
      linarith⟩,
    iff_of_true KnasterKuratowski.someEndpoint_mem ⟨(1 : ℚ) / 4 + 1 / ((n : ℚ) + 10), rfl⟩⟩

private theorem fanSeq_injective : Injective fanSeq := by
  intro m n h
  have h2 := congrArg (fun q : KnasterKuratowski.params ↦ q.val.2) h
  dsimp only [fanSeq] at h2
  push_cast at h2
  have hinv : (1 : ℝ) / ((m : ℝ) + 10) = 1 / ((n : ℝ) + 10) := by linarith
  have h' := congrArg Inv.inv hinv
  simp only [one_div, inv_inv] at h'
  exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)

private theorem fanSeq_tendsto : Tendsto fanSeq atTop (𝓝 KnasterDowkerBouquet.witnessParam) := by
  rw [tendsto_subtype_rng, Prod.tendsto_iff]
  refine ⟨tendsto_const_nhds, ?_⟩
  have hfun : (fun n : ℕ ↦ (fanSeq n).val.2) = fun n : ℕ ↦ (1 : ℝ) / 4 + 1 / ((n : ℝ) + 10) := by
    funext n; dsimp only [fanSeq]; push_cast; rfl
  rw [hfun]
  have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 10)) atTop (𝓝 0) := by
    have h1 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 10) atTop atTop :=
      tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
    have h2 : (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 10)) = fun n : ℕ ↦ ((n : ℝ) + 10)⁻¹ :=
      funext fun n ↦ one_div _
    rw [h2]; exact tendsto_inv_atTop_zero.comp h1
  simpa only [one_div, KnasterDowkerBouquet.witnessParam, add_zero] using tendsto_const_nhds.add h0

/-- Open embedding from `{q : KnasterKuratowski.params // q ≠ baseParam}` into
`KnasterDowkerBouquet.KInner`. -/
private def paramsToKInner (q : {q : KnasterKuratowski.params //
    q ≠ KnasterKuratowski.baseParam}) : KnasterDowkerBouquet.KInner :=
  ⟨KnasterKuratowski.toFan q.val, by
    refine ⟨?_, fun h ↦ q.property (KnasterKuratowski.isEmbedding_toFan.injective h)⟩
    have h : KnasterKuratowski.toFan q.val ∈ range KnasterKuratowski.toFan := ⟨q.val, rfl⟩
    rwa [KnasterKuratowski.range_toFan] at h⟩

private theorem isHomeomorph_paramsToKInner :
    IsHomeomorph paramsToKInner := by
  -- `toFan : params → KnasterKuratowskiFan` is an embedding with range `{kApex}ᶜ`, so
  -- `paramsToKInner : {q // q ≠ baseParam} → KInner` is a homeomorphism.
  have hEmb : IsEmbedding paramsToKInner :=
    IsEmbedding.of_comp (f := paramsToKInner) (g := Subtype.val)
      ((KnasterKuratowski.isEmbedding_toFan.continuous.comp continuous_subtypeVal).subtype_mk _)
      continuous_subtypeVal
      (KnasterKuratowski.isEmbedding_toFan.comp IsEmbedding.subtypeVal)
  have hSurj : Surjective paramsToKInner := fun z ↦ by
    have hmem : z.val ∈ range KnasterKuratowski.toFan := by
      rw [KnasterKuratowski.range_toFan]; exact z.property.1
    obtain ⟨q, hq⟩ := hmem
    have hne : q ≠ KnasterKuratowski.baseParam := fun h ↦ z.property.2 (by rw [← hq, h]; rfl)
    exact ⟨⟨q, hne⟩, Subtype.ext hq⟩
  exact (hEmb.toHomeomorphOfSurjective hSurj).isHomeomorph

/-- `KnasterDowkerBouquet.KInner` is of second category (it is homeomorphic to a nonempty open
subset of `params ≃ₜ PuncturedKnasterKuratowskiFan`, which is Baire). -/
private theorem kInner_secondCategory :
    ¬IsMeagre (univ : Set KnasterDowkerBouquet.KInner) := by
  let U : Set PuncturedKnasterKuratowskiFan :=
    {z | KnasterKuratowski.paramsHomeomorph z ≠ KnasterKuratowski.baseParam}
  have hUo : IsOpen U :=
    isClosed_singleton.isOpen_compl.preimage KnasterKuratowski.paramsHomeomorph.continuous
  have : BaireSpace PuncturedKnasterKuratowskiFan := PuncturedKnasterKuratowskiFan.baireSpace
  have : BaireSpace U := hUo.baireSpace
  have : Nonempty U := ⟨⟨KnasterKuratowski.paramsHomeomorph.symm KnasterDowkerBouquet.witnessParam,
    by
      simp only [U, mem_ofPred_eq, Homeomorph.apply_symm_apply]
      exact KnasterDowkerBouquet.witnessParam_ne_baseParam⟩⟩
  let f : U → KnasterDowkerBouquet.KInner := fun z ↦
    paramsToKInner ⟨KnasterKuratowski.paramsHomeomorph z.val, z.property⟩
  have hf_open : IsOpenEmbedding f := by
    have he1 : IsHomeomorph (fun z : U ↦
        (⟨KnasterKuratowski.paramsHomeomorph z.val, z.property⟩ :
          {q : KnasterKuratowski.params // q ≠ KnasterKuratowski.baseParam})) := by
      let e : U ≃ₜ {q : KnasterKuratowski.params // q ≠ KnasterKuratowski.baseParam} :=
        { toFun := fun z ↦ ⟨KnasterKuratowski.paramsHomeomorph z.val, z.property⟩
          invFun := fun q ↦ ⟨KnasterKuratowski.paramsHomeomorph.symm q.val, by
            simp only [U, mem_ofPred_eq, Homeomorph.apply_symm_apply]; exact q.property⟩
          left_inv := fun z ↦ Subtype.ext (KnasterKuratowski.paramsHomeomorph.symm_apply_apply _)
          right_inv := fun q ↦ Subtype.ext (KnasterKuratowski.paramsHomeomorph.apply_symm_apply _)
          continuous_toFun := continuous_induced_rng.mpr
            (KnasterKuratowski.paramsHomeomorph.continuous.comp continuous_subtypeVal)
          continuous_invFun := continuous_induced_rng.mpr
            (KnasterKuratowski.paramsHomeomorph.symm.continuous.comp continuous_subtypeVal) }
      exact e.isHomeomorph
    exact (isHomeomorph_paramsToKInner.comp he1).isOpenEmbedding
  exact not_isMeagre_of_isOpenEmbedding hf_open not_isMeagre_of_baireSpace

/-- `#KnasterDowkerBouquet.KInner = 𝔠`. -/
private theorem card_kInner : #KnasterDowkerBouquet.KInner = 𝔠 := by
  classical
  apply le_antisymm
  · calc #KnasterDowkerBouquet.KInner ≤ #KnasterKuratowskiFan := Cardinal.mk_subtype_le _
      _ ≤ #(ℝ × ℝ) := Cardinal.mk_subtype_le _
      _ = 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real,
          Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  · have h1 : #KnasterKuratowski.params ≤ #KnasterDowkerBouquet.KInner + 1 := by
      let f : KnasterKuratowski.params → KnasterDowkerBouquet.KInner ⊕ PUnit.{1} := fun q ↦
        if h : q = KnasterKuratowski.baseParam then Sum.inr PUnit.unit
        else Sum.inl (paramsToKInner ⟨q, h⟩)
      have hf : Injective f := by
        intro q₁ q₂ hEq
        dsimp only [f] at hEq
        by_cases h1 : q₁ = KnasterKuratowski.baseParam <;>
          by_cases h2 : q₂ = KnasterKuratowski.baseParam
        · exact h1.trans h2.symm
        · simp only [h1, ↓reduceDIte, h2, ne_eq, reduceCtorEq] at hEq
        · simp only [h1, ↓reduceDIte, ne_eq, h2, reduceCtorEq] at hEq
        · simp only [h1, h2, ↓reduceDIte] at hEq
          exact congrArg Subtype.val (isHomeomorph_paramsToKInner.injective (Sum.inl.inj hEq))
      simpa only [ge_iff_le, Cardinal.mk_sum, Cardinal.lift_eq_id, id_eq, Cardinal.mk_fintype,
          Fintype.card_unique, Nat.cast_one] using Cardinal.mk_le_of_injective hf
    have hcard : #KnasterKuratowski.params = 𝔠 := by
      rw [← Cardinal.mk_congr KnasterKuratowski.paramsHomeomorph.toEquiv]
      exact FanCardinality.punctured
    rw [hcard] at h1
    by_contra hlt
    push Not at hlt
    have hle : #KnasterDowkerBouquet.KInner + 1 < 𝔠 := by
      rcases lt_or_ge #KnasterDowkerBouquet.KInner ℵ₀ with hfin | hinf
      · exact (Cardinal.add_lt_aleph0 hfin Cardinal.one_lt_aleph0).trans
          Cardinal.aleph0_lt_continuum
      · rw [Cardinal.add_eq_left hinf (Cardinal.one_le_aleph0.trans hinf)]
        exact hlt
    exact not_le_of_gt hle h1

/-- `KnasterDowkerBouquet D` has cardinality `𝔠` whenever `D` is nonempty and `#D ≤ 𝔠`. -/
private theorem card_bouquet {D : Type} [Nonempty D] (hD : #D ≤ 𝔠) :
    #(KnasterDowkerBouquet D) = 𝔠 := by
  let e : KnasterDowkerBouquet D ≃ PUnit.{1} ⊕ (D ⊕ (D × KnasterDowkerBouquet.KInner)) :=
    { toFun := fun x ↦ match x with
        | .apex => Sum.inl PUnit.unit
        | .base d => Sum.inr (Sum.inl d)
        | .petal d z => Sum.inr (Sum.inr (d, z))
      invFun := fun s ↦ match s with
        | .inl _ => .apex
        | .inr (.inl d) => .base d
        | .inr (.inr (d, z)) => .petal d z
      left_inv := fun x ↦ by cases x <;> rfl
      right_inv := fun s ↦ by rcases s with ⟨⟩ | (d | ⟨d, z⟩) <;> rfl }
  rw [Cardinal.mk_congr e]
  simp only [Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_punit, Cardinal.lift_id, card_kInner]
  apply le_antisymm
  · have hmul : #D * 𝔠 ≤ 𝔠 :=
      (mul_le_mul' hD le_rfl).trans_eq (Cardinal.mul_eq_self Cardinal.aleph0_le_continuum)
    have h2 : #D + #D * 𝔠 ≤ 𝔠 :=
      (add_le_add hD hmul).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_le_continuum)
    have h1 : (1 : Cardinal) ≤ 𝔠 := Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum
    exact (add_le_add h1 h2).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_le_continuum)
  · have hpos : (1 : Cardinal) ≤ #D := Cardinal.one_le_iff_ne_zero.mpr (Cardinal.mk_ne_zero D)
    have hle : 𝔠 ≤ #D * 𝔠 := by simpa only [one_mul] using mul_le_mul' hpos (le_refl 𝔠)
    exact hle.trans (le_trans (le_add_left le_rfl) (le_add_left le_rfl))

/-- `#OmegaOne ≤ 𝔠`. -/
private theorem card_omegaOne_le_c : #OmegaOne ≤ 𝔠 := by
  have h1 : #OmegaOne = Cardinal.aleph 1 := by
    have hl : Cardinal.lift.{1, 0} #OmegaOne = Cardinal.lift.{1, 0} (Cardinal.aleph 1) := by
      have heq := Cardinal.lift_mk_eq'.mpr ⟨OmegaOne.mk.toEquiv.symm⟩
      rw [heq, Ordinal.cardinalMk_Iio, Cardinal.lift_lift, Ordinal.card_omega]
    exact Cardinal.lift_inj.mp hl
  rw [h1]
  exact Cardinal.aleph_one_le_continuum

/-- `#OmegaOneSumTychonoffPlank ≤ 𝔠`. -/
private theorem card_omegaOneSumTychonoffPlank_le_c : #OmegaOneSumTychonoffPlank ≤ 𝔠 := by
  change #(OmegaOne ⊕ (OnePoint OmegaOne × OnePoint ℕ)) ≤ 𝔠
  simp only [Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.lift_id]
  have h1 : #(OnePoint OmegaOne) ≤ 𝔠 := by
    have heq : #(OnePoint OmegaOne) = #OmegaOne + 1 := by
      change #(Option OmegaOne) = #OmegaOne + 1
      exact Cardinal.mk_option
    rw [heq]
    exact (add_le_add card_omegaOne_le_c
      (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)).trans_eq
      (Cardinal.add_eq_self Cardinal.aleph0_le_continuum)
  have h2 : #(OnePoint ℕ) ≤ 𝔠 := by
    have heq : #(OnePoint ℕ) = ℵ₀ + 1 := by
      change #(Option ℕ) = ℵ₀ + 1
      rw [Cardinal.mk_option, Cardinal.mk_nat]
    rw [heq]
    exact (add_le_add Cardinal.aleph0_le_continuum
      (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)).trans_eq
      (Cardinal.add_eq_self Cardinal.aleph0_le_continuum)
  have hprod : #(OnePoint OmegaOne) * #(OnePoint ℕ) ≤ 𝔠 :=
    (mul_le_mul' h1 h2).trans_eq (Cardinal.mul_eq_self Cardinal.aleph0_le_continuum)
  exact (add_le_add card_omegaOne_le_c hprod).trans_eq
    (Cardinal.add_eq_self Cardinal.aleph0_le_continuum)

/-- `PointAttachment p` preserves cardinality for infinite `X`. -/
private theorem card_pointAttachment {X : Type} [Infinite X] (p : X) :
    #(PointAttachment p) = #X := by
  classical
  apply le_antisymm
  · let f : PointAttachment p → X ⊕ PUnit.{1} := fun z ↦
      if z = PointAttachment.point p then Sum.inr PUnit.unit
      else Sum.inl (PointAttachment.retract p z)
    have hf : Injective f := by
      intro z₁ z₂ hEq
      dsimp only [f] at hEq
      by_cases h1 : z₁ = PointAttachment.point p <;> by_cases h2 : z₂ = PointAttachment.point p
      · exact h1.trans h2.symm
      · simp only [h1, ↓reduceIte, h2, reduceCtorEq] at hEq
      · simp only [h1, ↓reduceIte, h2, reduceCtorEq] at hEq
      · simp only [h1, h2, ↓reduceIte] at hEq
        rcases PointAttachment.eq_base_or_point p z₁ with ⟨x₁, rfl⟩ | rfl
        · rcases PointAttachment.eq_base_or_point p z₂ with ⟨x₂, rfl⟩ | rfl
          · exact congrArg (PointAttachment.base p) (Sum.inl.inj hEq)
          · exact (h2 rfl).elim
        · exact (h1 rfl).elim
    calc #(PointAttachment p) ≤ #(X ⊕ PUnit.{1}) := Cardinal.mk_le_of_injective hf
      _ = #X + 1 := by simp only [Cardinal.mk_sum, Cardinal.lift_eq_id, id_eq, Cardinal.mk_fintype,
          Fintype.card_unique, Nat.cast_one, Cardinal.aleph0_le_mk, Cardinal.add_one_of_aleph0_le]
      _ = #X := Cardinal.add_eq_left (Cardinal.aleph0_le_mk X)
          (Cardinal.one_le_aleph0.trans (Cardinal.aleph0_le_mk X))
  · exact Cardinal.mk_le_of_injective (f := PointAttachment.base p)
      fun x y h ↦ congrArg (PointAttachment.retract p) h

/-- `KnasterDowkerBouquet D` fails CCC whenever `D` is uncountable. -/
private theorem not_ccc_bouquet {D : Type} [TopologicalSpace D] (hD : ¬Countable D) :
    ¬(∀ S : Set (Set (KnasterDowkerBouquet D)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let P : D → Set (KnasterDowkerBouquet D) := fun d ↦ range (KnasterDowkerBouquet.petal d)
  have hP_inj : Injective P := fun d₁ d₂ h ↦ by
    have hmem : KnasterDowkerBouquet.petal d₁ KnasterDowkerBouquet.witnessInner ∈ P d₂ :=
      h ▸ ⟨KnasterDowkerBouquet.witnessInner, rfl⟩
    obtain ⟨z, hz⟩ := hmem
    cases hz
    rfl
  have hS : (range P).Countable := hccc (range P) (by
    rintro _ ⟨d, rfl⟩
    exact ⟨(KnasterDowkerBouquet.isOpenEmbedding_petal d).isOpen_range,
      ⟨KnasterDowkerBouquet.petal d KnasterDowkerBouquet.witnessInner,
        ⟨KnasterDowkerBouquet.witnessInner, rfl⟩⟩⟩) (by
    rintro _ ⟨d₁, rfl⟩ _ ⟨d₂, rfl⟩ hne
    rw [Function.onFun, id_eq, Set.disjoint_left]
    rintro _ ⟨z₁, rfl⟩ ⟨z₂, hEq⟩
    cases hEq
    exact hne rfl)
  apply hD
  have : Countable (range P) := Set.countable_coe_iff.mpr hS
  exact Function.Injective.countable (f := fun d ↦ (⟨P d, mem_range_self d⟩ : range P))
    fun d₁ d₂ h ↦ hP_inj (congrArg Subtype.val h)

/-- `PointAttachment apex (KnasterDowkerBouquet D)` fails CCC whenever `D` is uncountable. -/
private theorem not_ccc_attached_bouquet {D : Type} [TopologicalSpace D] (hD : ¬Countable D) :
    ¬(∀ S : Set (Set (PointAttachment (KnasterDowkerBouquet.apex : KnasterDowkerBouquet D))),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let P : D → Set (PointAttachment (KnasterDowkerBouquet.apex : KnasterDowkerBouquet D)) :=
    fun d ↦ PointAttachment.retract _ ⁻¹' range (KnasterDowkerBouquet.petal d)
  have hP_inj : Injective P := fun d₁ d₂ h ↦ by
    have hmem : PointAttachment.base _
        (KnasterDowkerBouquet.petal d₁ KnasterDowkerBouquet.witnessInner) ∈ P d₂ :=
      h ▸ ⟨KnasterDowkerBouquet.witnessInner, rfl⟩
    obtain ⟨z, hz⟩ := hmem
    cases hz
    rfl
  have hS : (range P).Countable := hccc (range P) (by
    rintro _ ⟨d, rfl⟩
    exact ⟨(KnasterDowkerBouquet.isOpenEmbedding_petal d).isOpen_range.preimage
        (PointAttachment.continuous_retract _),
      ⟨PointAttachment.base _ (KnasterDowkerBouquet.petal d KnasterDowkerBouquet.witnessInner),
        ⟨KnasterDowkerBouquet.witnessInner, rfl⟩⟩⟩) (by
    rintro _ ⟨d₁, rfl⟩ _ ⟨d₂, rfl⟩ hne
    rw [Function.onFun, id_eq, Set.disjoint_left]
    rintro _ ⟨z₁, hz₁⟩ ⟨z₂, hz₂⟩
    have hEq := hz₁.trans hz₂.symm
    cases hEq
    exact hne rfl)
  apply hD
  have : Countable (range P) := Set.countable_coe_iff.mpr hS
  exact Function.Injective.countable (f := fun d ↦ (⟨P d, mem_range_self d⟩ : range P))
    fun d₁ d₂ h ↦ hP_inj (congrArg Subtype.val h)

/-- `OmegaOne` is not countable. -/
private theorem not_countable_omegaOne : ¬Countable OmegaOne :=
  not_countable_iff.mpr inferInstance

/-- `OmegaOne` is not `FullyT4Space`. -/
private theorem omegaOne_not_fullyT4Space : ¬FullyT4Space OmegaOne := fun _ ↦
  OmegaOne.not_compactSpace compactSpace_of_countablyCompactSpace_of_fullyT4Space

/-- `OmegaOne` is not `MetacompactSpace`. -/
private theorem omegaOne_not_metacompactSpace : ¬MetacompactSpace OmegaOne := fun _ ↦
  OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- `KnasterKuratowskiFan` is not compact (otherwise `PuncturedKnasterKuratowskiFan` would be
`σ`-compact). -/
private theorem knasterFan_not_compact : ¬CompactSpace KnasterKuratowskiFan := by
  intro hc
  let toFanP : PuncturedKnasterKuratowskiFan → KnasterKuratowskiFan :=
    KnasterKuratowski.toFan ∘ KnasterKuratowski.paramsHomeomorph
  have hEmb : IsEmbedding toFanP :=
    KnasterKuratowski.isEmbedding_toFan.comp KnasterKuratowski.paramsHomeomorph.isEmbedding
  have hRange : range toFanP = ({KnasterDowkerBouquet.kApex}ᶜ : Set KnasterKuratowskiFan) := by
    rw [Set.range_comp, KnasterKuratowski.paramsHomeomorph.surjective.range_eq, Set.image_univ,
      KnasterKuratowski.range_toFan]
    rfl
  have : SigmaCompactSpace PuncturedKnasterKuratowskiFan := by
    refine ⟨⟨fun n ↦ {z : PuncturedKnasterKuratowskiFan |
        1 / ((n : ℝ) + 1) ≤ dist (toFanP z) KnasterDowkerBouquet.kApex},
      fun n ↦ ?_, ?_⟩⟩
    · have hcl : IsClosed ({z : KnasterKuratowskiFan |
          1 / ((n : ℝ) + 1) ≤ dist z KnasterDowkerBouquet.kApex}) :=
        isClosed_le continuous_const (continuous_id.dist continuous_const)
      have hcomp : IsCompact ({z : KnasterKuratowskiFan |
          1 / ((n : ℝ) + 1) ≤ dist z KnasterDowkerBouquet.kApex}) := hcl.isCompact
      have himg : toFanP ''
          {z : PuncturedKnasterKuratowskiFan |
            1 / ((n : ℝ) + 1) ≤ dist (toFanP z) KnasterDowkerBouquet.kApex} =
          {z : KnasterKuratowskiFan |
            1 / ((n : ℝ) + 1) ≤ dist z KnasterDowkerBouquet.kApex} := by
        ext z
        constructor
        · rintro ⟨w, hw, rfl⟩; exact hw
        · intro hz
          have hne : z ≠ KnasterDowkerBouquet.kApex := fun h ↦ by
            subst h
            change 1 / ((n : ℝ) + 1) ≤
              dist KnasterDowkerBouquet.kApex KnasterDowkerBouquet.kApex at hz
            rw [dist_self] at hz
            have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
            linarith
          have hmem : z ∈ range toFanP := hRange ▸ hne
          obtain ⟨w, rfl⟩ := hmem
          exact ⟨w, hz, rfl⟩
      exact hEmb.isCompact_iff.mpr (himg ▸ hcomp)
    · apply eq_univ_of_forall
      intro z
      have hne : toFanP z ≠ KnasterDowkerBouquet.kApex := by
        have h := mem_range_self (f := toFanP) z
        rw [hRange] at h
        exact h
      have hpos : 0 < dist (toFanP z) KnasterDowkerBouquet.kApex := dist_pos.mpr hne
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      exact mem_iUnion.mpr ⟨n, hn.le⟩
  exact PuncturedKnasterKuratowskiFan.not_sigmaCompactSpace this

/-- `KnasterDowkerBouquet.KInner` is not weakly locally compact (and in fact `KnasterDowkerBouquet`
is not weakly locally compact whenever `D` is nonempty, since otherwise `KInner` would be locally
compact second countable, hence `σ`-compact, making `PuncturedKnasterKuratowskiFan` `σ`-compact). -/
private theorem bouquet_not_weaklyLocallyCompactSpace {D : Type} [TopologicalSpace D] [Nonempty D] :
    ¬WeaklyLocallyCompactSpace (KnasterDowkerBouquet D) := by
  intro hwlc
  let d₀ : D := Classical.arbitrary D
  have hK_wlc : WeaklyLocallyCompactSpace KnasterDowkerBouquet.KInner := by
    refine ⟨fun z ↦ ?_⟩
    obtain ⟨K, hKcomp, hKnhds⟩ := hwlc.exists_compact_mem_nhds (KnasterDowkerBouquet.petal d₀ z)
    let r : ℝ := min (dist z.val KnasterDowkerBouquet.kApex)
      (dist z.val KnasterDowkerBouquet.kBase) / 2
    have hr : 0 < r := half_pos (lt_min (KnasterDowkerBouquet.dist_kApex_pos z)
      (KnasterDowkerBouquet.dist_kBase_pos z))
    let C : Set (KnasterDowkerBouquet D) :=
      KnasterDowkerBouquet.petal d₀ '' {w : KnasterDowkerBouquet.KInner |
        r ≤ dist w.val KnasterDowkerBouquet.kApex ∧ r ≤ dist w.val KnasterDowkerBouquet.kBase}
    have hCcl : IsClosed C := by
      rw [← isOpen_compl_iff, KnasterDowkerBouquet.isOpen_iff]
      refine ⟨?_, ?_, ?_⟩
      · intro _
        refine ⟨r, hr, fun d w hw hmem ↦ ?_⟩
        obtain ⟨w', hw', hEq⟩ := hmem
        cases hEq
        linarith [hw'.1]
      · intro d _
        refine ⟨univ, isOpen_univ, trivial, r, hr, fun _ _ hmem ↦ ?_, fun _ _ w hw hmem ↦ ?_⟩
        · obtain ⟨_, _, hEq⟩ := hmem; cases hEq
        · obtain ⟨w', hw', hEq⟩ := hmem
          cases hEq
          linarith [hw'.2]
      · intro d
        by_cases hdd : d = d₀
        · subst hdd
          have heq : KnasterDowkerBouquet.petal d₀ ⁻¹' Cᶜ =
              {w : KnasterDowkerBouquet.KInner |
                dist w.val KnasterDowkerBouquet.kApex < r ∨
                dist w.val KnasterDowkerBouquet.kBase < r} := by
            ext w
            simp only [mem_preimage, mem_compl_iff, C, mem_image, mem_ofPred_eq, not_exists,
              not_and]
            constructor
            · intro h
              by_contra h'
              push Not at h'
              exact h w h' rfl
            · intro h w' hw' hEq
              have : w' = w := KnasterDowkerBouquet.petal_injective d₀ hEq
              subst this
              rcases h with h1 | h2
              · linarith [hw'.1]
              · linarith [hw'.2]
          rw [heq]
          exact (isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const).union
            (isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const)
        · have heq : KnasterDowkerBouquet.petal d ⁻¹' Cᶜ = univ := by
            ext w
            simp only [mem_preimage, mem_compl_iff, mem_univ, iff_true, C, mem_image]
            rintro ⟨_, _, hEq⟩
            exact hdd (by cases hEq; rfl)
          rw [heq]; exact isOpen_univ
    have hKC_comp : IsCompact (K ∩ C) := hKcomp.inter_right hCcl
    have hKC_sub : K ∩ C ⊆ range (KnasterDowkerBouquet.petal d₀) := by
      rintro x ⟨-, ⟨w, -, rfl⟩⟩; exact ⟨w, rfl⟩
    let K' : Set KnasterDowkerBouquet.KInner := KnasterDowkerBouquet.petal d₀ ⁻¹' (K ∩ C)
    have hK'comp : IsCompact K' := by
      have himg : KnasterDowkerBouquet.petal d₀ '' K' = K ∩ C :=
        image_preimage_eq_iff.mpr hKC_sub
      exact (KnasterDowkerBouquet.isOpenEmbedding_petal d₀).isEmbedding.isCompact_iff.mpr
        (himg ▸ hKC_comp)
    have hK'nhds : K' ∈ 𝓝 z := by
      have h1 : KnasterDowkerBouquet.petal d₀ ⁻¹' K ∈ 𝓝 z :=
        (KnasterDowkerBouquet.isOpenEmbedding_petal d₀).continuous.continuousAt.preimage_mem_nhds
          hKnhds
      have h2 : KnasterDowkerBouquet.petal d₀ ⁻¹' C ∈ 𝓝 z := by
        have hopen : IsOpen {w : KnasterDowkerBouquet.KInner |
            r < dist w.val KnasterDowkerBouquet.kApex ∧
            r < dist w.val KnasterDowkerBouquet.kBase} :=
          (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)).inter
            (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const))
        have hzmem : r < dist z.val KnasterDowkerBouquet.kApex ∧
            r < dist z.val KnasterDowkerBouquet.kBase := by
          dsimp only [r]
          have h1 := KnasterDowkerBouquet.dist_kApex_pos z
          have h2 := KnasterDowkerBouquet.dist_kBase_pos z
          constructor <;> linarith [min_le_left (dist z.val KnasterDowkerBouquet.kApex)
            (dist z.val KnasterDowkerBouquet.kBase),
            min_le_right (dist z.val KnasterDowkerBouquet.kApex)
            (dist z.val KnasterDowkerBouquet.kBase)]
        refine Filter.mem_of_superset (hopen.mem_nhds hzmem) ?_
        intro w hw
        exact ⟨w, ⟨hw.1.le, hw.2.le⟩, rfl⟩
      exact inter_mem h1 h2
    exact ⟨K', hK'comp, hK'nhds⟩
  have : LocallyCompactSpace KnasterDowkerBouquet.KInner := inferInstance
  have : SigmaCompactSpace KnasterDowkerBouquet.KInner := inferInstance
  have : SigmaCompactSpace PuncturedKnasterKuratowskiFan := by
    let e := isHomeomorph_paramsToKInner.homeomorph
    let f : KnasterDowkerBouquet.KInner → PuncturedKnasterKuratowskiFan :=
      fun z ↦ KnasterKuratowski.paramsHomeomorph.symm (e.symm z).val
    have hf : Continuous f :=
      KnasterKuratowski.paramsHomeomorph.symm.continuous.comp
        (continuous_subtypeVal.comp e.symm.continuous)
    refine ⟨⟨fun n ↦ match n with
      | 0 => {KnasterKuratowski.paramsHomeomorph.symm KnasterKuratowski.baseParam}
      | k + 1 => f '' compactCovering KnasterDowkerBouquet.KInner k,
      fun n ↦ by
        cases n with
        | zero => exact isCompact_singleton
        | succ k => exact (isCompact_compactCovering _ k).image hf,
      ?_⟩⟩
    apply eq_univ_of_forall
    intro z
    by_cases hz : KnasterKuratowski.paramsHomeomorph z = KnasterKuratowski.baseParam
    · refine mem_iUnion.mpr ⟨0, ?_⟩
      change z = KnasterKuratowski.paramsHomeomorph.symm KnasterKuratowski.baseParam
      rw [← hz, Homeomorph.symm_apply_apply]
    · let w : KnasterDowkerBouquet.KInner := e ⟨KnasterKuratowski.paramsHomeomorph z, hz⟩
      have hcov : w ∈ ⋃ k, compactCovering KnasterDowkerBouquet.KInner k := by
        rw [iUnion_compactCovering]; trivial
      obtain ⟨k, hk⟩ := mem_iUnion.mp hcov
      refine mem_iUnion.mpr ⟨k + 1, ⟨w, hk, ?_⟩⟩
      dsimp only [f, w]
      simp only [Homeomorph.symm_apply_apply]
  exact PuncturedKnasterKuratowskiFan.not_sigmaCompactSpace this

/-- Bounded case of `bouquet_not_pseudocompactSpace`. -/
private theorem bouquet_not_pseudocompact_of_bounded {D : Type} [TopologicalSpace D] [Nonempty D]
    (hp : PseudocompactSpace (KnasterDowkerBouquet D))
    (hbdd : Bornology.IsBounded (range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ))) : False := by
  classical
  let d₀ : D := Classical.arbitrary D
  have hSnotcomp : ¬IsCompact (range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ)) := fun hc ↦
    knasterFan_not_compact (isCompact_univ_iff.mp
      ((IsEmbedding.subtypeVal :
        IsEmbedding (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ)).isCompact_iff.mpr
        (by simpa only [image_univ] using hc)))
  have hnotcl : ¬IsClosed (range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ)) := fun hcl ↦
    hSnotcomp (Metric.isCompact_of_isClosed_isBounded hcl hbdd)
  have hex_q : ∃ q ∈ closure (range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ)),
      q ∉ range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ) := by
    by_contra h; push Not at h; exact hnotcl (closure_subset_iff_isClosed.mp h)
  obtain ⟨q, hqcl, hqnot⟩ := hex_q
  have hq_apex : q ≠ KnasterDowkerBouquet.kApex.val :=
    fun h ↦ hqnot ⟨KnasterDowkerBouquet.kApex, h.symm⟩
  have hq_base : q ≠ KnasterDowkerBouquet.kBase.val :=
    fun h ↦ hqnot ⟨KnasterDowkerBouquet.kBase, h.symm⟩
  let r : ℝ := min (dist q KnasterDowkerBouquet.kApex.val)
    (dist q KnasterDowkerBouquet.kBase.val) / 2
  have hr : 0 < r := half_pos (lt_min (dist_pos.mpr hq_apex) (dist_pos.mpr hq_base))
  let g : KnasterDowkerBouquet D → ℝ := fun x ↦ match x with
    | .petal d z =>
      if d = d₀ then max 0 (r - dist z.val.val q) / dist z.val.val q else 0
    | _ => 0
  have hg_cont : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro x
    cases x with
    | apex =>
      refine (continuousAt_const (y := (0 : ℝ))).congr ?_
      filter_upwards [(KnasterDowkerBouquet.isOpen_apexBall hr).mem_nhds trivial] with u hu
      cases u with
      | apex => rfl
      | base _ => exact hu.elim
      | petal d z =>
        change 0 = if d = d₀ then max 0 (r - dist z.val.val q) / dist z.val.val q else 0
        split_ifs
        · have htri : dist q KnasterDowkerBouquet.kApex.val ≤
              dist q z.val.val + dist z.val.val KnasterDowkerBouquet.kApex.val :=
            dist_triangle _ _ _
          have hge : r ≤ dist z.val.val q := by
            have h1 : dist z.val.val KnasterDowkerBouquet.kApex.val < r := hu
            have h2 : 2 * r ≤ dist q KnasterDowkerBouquet.kApex.val := by
              dsimp only [r]; linarith [min_le_left (dist q KnasterDowkerBouquet.kApex.val)
                (dist q KnasterDowkerBouquet.kBase.val)]
            rw [dist_comm q z.val.val] at htri; linarith
          rw [max_eq_left (sub_nonpos.mpr hge), zero_div]
        · rfl
    | base d =>
      refine (continuousAt_const (y := (0 : ℝ))).congr ?_
      filter_upwards [(KnasterDowkerBouquet.isOpen_baseNbhd isOpen_univ hr).mem_nhds trivial]
        with u hu
      cases u with
      | apex => exact hu.elim
      | base _ => rfl
      | petal d' z =>
        change 0 = if d' = d₀ then max 0 (r - dist z.val.val q) / dist z.val.val q else 0
        split_ifs
        · have htri : dist q KnasterDowkerBouquet.kBase.val ≤
              dist q z.val.val + dist z.val.val KnasterDowkerBouquet.kBase.val :=
            dist_triangle _ _ _
          have hge : r ≤ dist z.val.val q := by
            have h1 : dist z.val.val KnasterDowkerBouquet.kBase.val < r := hu.2
            have h2 : 2 * r ≤ dist q KnasterDowkerBouquet.kBase.val := by
              dsimp only [r]; linarith [min_le_right (dist q KnasterDowkerBouquet.kApex.val)
                (dist q KnasterDowkerBouquet.kBase.val)]
            rw [dist_comm q z.val.val] at htri; linarith
          rw [max_eq_left (sub_nonpos.mpr hge), zero_div]
        · rfl
    | petal d z =>
      by_cases hdd : d = d₀
      · subst hdd
        have hne : dist z.val.val q ≠ 0 := (dist_pos.mpr fun h ↦ hqnot ⟨z.val, h⟩).ne'
        have hcont_p : ContinuousAt (g ∘ KnasterDowkerBouquet.petal d₀) z := by
          have heq : (g ∘ KnasterDowkerBouquet.petal d₀) =
              fun w : KnasterDowkerBouquet.KInner ↦
                max 0 (r - dist w.val.val q) / dist w.val.val q := by
            funext w; simp only [ne_eq, comp_apply, ↓reduceIte, g]
          rw [heq]
          exact ((continuous_const.max (continuous_const.sub
            ((continuous_subtypeVal.comp continuous_subtypeVal).dist
              continuous_const))).continuousAt).div
            (((continuous_subtypeVal.comp continuous_subtypeVal).dist
              continuous_const).continuousAt) hne
        exact (KnasterDowkerBouquet.isOpenEmbedding_petal d₀).continuousAt_iff.mp hcont_p
      · refine (continuousAt_const (y := (0 : ℝ))).congr ?_
        filter_upwards [(KnasterDowkerBouquet.isOpenEmbedding_petal d).isOpen_range.mem_nhds
          ⟨z, rfl⟩] with u hu
        obtain ⟨w, rfl⟩ := hu
        simp only [ne_eq, hdd, ↓reduceIte, g]
  obtain ⟨M, hM⟩ := (hp.bddAbove_and_bddBelow_range ⟨g, hg_cont⟩).1
  let δ : ℝ := min (r / 2) (r / (2 * (max M 0 + 1)))
  have hδ : 0 < δ := lt_min (half_pos hr) (by positivity)
  obtain ⟨y, hyball, ⟨z, rfl⟩⟩ := mem_closure_iff.mp hqcl (Metric.ball q δ) Metric.isOpen_ball
    (Metric.mem_ball_self hδ)
  have hz_apex : z ≠ KnasterDowkerBouquet.kApex := fun hEq ↦ by
    have h1 : dist KnasterDowkerBouquet.kApex.val q < r / 2 :=
      hEq ▸ (Metric.mem_ball.mp hyball).trans_le (min_le_left _ _)
    have h2 : 2 * r ≤ dist q KnasterDowkerBouquet.kApex.val := by
      dsimp only [r]; linarith [min_le_left (dist q KnasterDowkerBouquet.kApex.val)
        (dist q KnasterDowkerBouquet.kBase.val)]
    rw [dist_comm] at h1; linarith
  have hz_base : z ≠ KnasterDowkerBouquet.kBase := fun hEq ↦ by
    have h1 : dist KnasterDowkerBouquet.kBase.val q < r / 2 :=
      hEq ▸ (Metric.mem_ball.mp hyball).trans_le (min_le_left _ _)
    have h2 : 2 * r ≤ dist q KnasterDowkerBouquet.kBase.val := by
      dsimp only [r]; linarith [min_le_right (dist q KnasterDowkerBouquet.kApex.val)
        (dist q KnasterDowkerBouquet.kBase.val)]
    rw [dist_comm] at h1; linarith
  have hdz_pos : 0 < dist z.val q := dist_pos.mpr fun h ↦ hqnot ⟨z, h⟩
  have hdz_lt1 : dist z.val q < r / 2 := (Metric.mem_ball.mp hyball).trans_le (min_le_left _ _)
  have hdz_lt2 : dist z.val q < r / (2 * (max M 0 + 1)) :=
    (Metric.mem_ball.mp hyball).trans_le (min_le_right _ _)
  have hval : M < g (KnasterDowkerBouquet.petal d₀ ⟨z, hz_apex, hz_base⟩) := by
    simp only [g, ↓reduceIte]
    have hnum : r / 2 < r - dist z.val q := by linarith
    have hmax : r / 2 < max 0 (r - dist z.val q) := hnum.trans_le (le_max_right _ _)
    have hdiv : max M 0 + 1 < (r / 2) / dist z.val q := by
      rw [lt_div_iff₀ hdz_pos]
      have hmul := (lt_div_iff₀ (by positivity : (0 : ℝ) < 2 * (max M 0 + 1))).mp hdz_lt2
      linarith
    have hdiv2 : (r / 2) / dist z.val q < max 0 (r - dist z.val q) / dist z.val q :=
      div_lt_div_of_pos_right hmax hdz_pos
    linarith [le_max_left M 0]
  exact not_le_of_gt hval (hM ⟨KnasterDowkerBouquet.petal d₀ ⟨z, hz_apex, hz_base⟩, rfl⟩)

/-- `KnasterDowkerBouquet D` is not `PseudocompactSpace` whenever `D` is nonempty. -/
private theorem bouquet_not_pseudocompactSpace {D : Type} [TopologicalSpace D] [Nonempty D] :
    ¬PseudocompactSpace (KnasterDowkerBouquet D) := by
  classical
  intro hp
  by_cases hbdd : Bornology.IsBounded (range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ))
  · exact bouquet_not_pseudocompact_of_bounded hp hbdd
  · let d₀ : D := Classical.arbitrary D
    let R : ℝ := dist KnasterDowkerBouquet.kBase.val KnasterDowkerBouquet.kApex.val + 1
    let g : KnasterDowkerBouquet D → ℝ := fun x ↦ match x with
      | .petal d z =>
        if d = d₀ then max 0 (dist z.val.val KnasterDowkerBouquet.kApex.val - R) else 0
      | _ => 0
    have hg_cont : Continuous g := by
      rw [continuous_iff_continuousAt]
      intro x
      cases x with
      | apex =>
        refine (continuousAt_const (y := (0 : ℝ))).congr ?_
        filter_upwards [(KnasterDowkerBouquet.isOpen_apexBall zero_lt_one).mem_nhds trivial]
          with u hu
        cases u with
        | apex => rfl
        | base _ => exact hu.elim
        | petal d z =>
          change 0 = if d = d₀ then max 0 (dist z.val.val KnasterDowkerBouquet.kApex.val - R)
            else 0
          split_ifs
          · have h1 : dist z.val.val KnasterDowkerBouquet.kApex.val < 1 := hu
            have hle : dist z.val.val KnasterDowkerBouquet.kApex.val ≤ R := by
              dsimp only [R]; linarith [dist_nonneg (x := KnasterDowkerBouquet.kBase.val)
                (y := KnasterDowkerBouquet.kApex.val)]
            exact (max_eq_left (sub_nonpos.mpr hle)).symm
          · rfl
      | base d =>
        refine (continuousAt_const (y := (0 : ℝ))).congr ?_
        filter_upwards [(KnasterDowkerBouquet.isOpen_baseNbhd isOpen_univ zero_lt_one).mem_nhds
          trivial] with u hu
        cases u with
        | apex => exact hu.elim
        | base _ => rfl
        | petal d' z =>
          change 0 = if d' = d₀ then max 0 (dist z.val.val KnasterDowkerBouquet.kApex.val - R)
            else 0
          split_ifs
          · have htri : dist z.val.val KnasterDowkerBouquet.kApex.val ≤
                dist z.val.val KnasterDowkerBouquet.kBase.val +
                dist KnasterDowkerBouquet.kBase.val KnasterDowkerBouquet.kApex.val :=
              dist_triangle _ _ _
            have h1 : dist z.val.val KnasterDowkerBouquet.kBase.val < 1 := hu.2
            have hle : dist z.val.val KnasterDowkerBouquet.kApex.val ≤ R := by
              dsimp only [R]; linarith
            exact (max_eq_left (sub_nonpos.mpr hle)).symm
          · rfl
      | petal d z =>
        by_cases hdd : d = d₀
        · subst hdd
          have hcont_p : ContinuousAt (g ∘ KnasterDowkerBouquet.petal d₀) z := by
            have heq : (g ∘ KnasterDowkerBouquet.petal d₀) =
                fun w : KnasterDowkerBouquet.KInner ↦
                  max 0 (dist w.val.val KnasterDowkerBouquet.kApex.val - R) := by
              funext w; simp only [ne_eq, comp_apply, ↓reduceIte, g]
            rw [heq]
            exact (continuous_const.max (((continuous_subtypeVal.comp continuous_subtypeVal).dist
              continuous_const).sub continuous_const)).continuousAt
          exact (KnasterDowkerBouquet.isOpenEmbedding_petal d₀).continuousAt_iff.mp hcont_p
        · refine (continuousAt_const (y := (0 : ℝ))).congr ?_
          filter_upwards [(KnasterDowkerBouquet.isOpenEmbedding_petal d).isOpen_range.mem_nhds
            ⟨z, rfl⟩] with u hu
          obtain ⟨w, rfl⟩ := hu
          simp only [ne_eq, hdd, ↓reduceIte, g]
    obtain ⟨M, hM⟩ := (hp.bddAbove_and_bddBelow_range ⟨g, hg_cont⟩).1
    apply hbdd
    rw [Metric.isBounded_iff_subset_closedBall KnasterDowkerBouquet.kApex.val]
    refine ⟨max M 0 + R, ?_⟩
    rintro _ ⟨z, rfl⟩
    rw [Metric.mem_closedBall]
    by_cases hz1 : z = KnasterDowkerBouquet.kApex
    · rw [hz1, dist_self]; dsimp only [R]
      linarith [le_max_right M 0, dist_nonneg (x := KnasterDowkerBouquet.kBase.val)
        (y := KnasterDowkerBouquet.kApex.val)]
    · by_cases hz2 : z = KnasterDowkerBouquet.kBase
      · rw [hz2]; dsimp only [R]; linarith [le_max_right M 0]
      · have hle := hM ⟨KnasterDowkerBouquet.petal d₀ ⟨z, hz1, hz2⟩, rfl⟩
        change (if d₀ = d₀ then max 0 (dist z.val KnasterDowkerBouquet.kApex.val - R) else 0) ≤ M
          at hle
        rw [ite_eq_left rfl] at hle
        linarith [le_max_right (0 : ℝ) (dist z.val KnasterDowkerBouquet.kApex.val - R),
          le_max_left M 0]

/-- `KnasterDowkerBouquet D` is not `SequentiallyDiscreteSpace` whenever `D` is nonempty. -/
private theorem bouquet_not_sequentiallyDiscreteSpace {D : Type} [TopologicalSpace D] [Nonempty D] :
    ¬SequentiallyDiscreteSpace (KnasterDowkerBouquet D) := by
  intro hsd
  let d₀ : D := Classical.arbitrary D
  have hne (n : ℕ) : fanSeq n ≠ KnasterKuratowski.baseParam := fun h ↦ by
    have h2 := congrArg (fun q : KnasterKuratowski.params ↦ q.val.2) h
    dsimp only [fanSeq, KnasterKuratowski.baseParam] at h2
    push_cast at h2
    have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 10) := by positivity
    linarith
  let u : ℕ → KnasterDowkerBouquet D :=
    fun n ↦ KnasterDowkerBouquet.petal d₀ (paramsToKInner ⟨fanSeq n, hne n⟩)
  let limPt : KnasterDowkerBouquet D :=
    KnasterDowkerBouquet.petal d₀ KnasterDowkerBouquet.witnessInner
  have hu_tendsto : Tendsto u atTop (𝓝 limPt) := by
    have h1 : Tendsto (fun n ↦ paramsToKInner ⟨fanSeq n, hne n⟩) atTop
        (𝓝 KnasterDowkerBouquet.witnessInner) :=
      (isHomeomorph_paramsToKInner.continuous.tendsto
        ⟨KnasterDowkerBouquet.witnessParam, KnasterDowkerBouquet.witnessParam_ne_baseParam⟩).comp
        (tendsto_subtype_rng.mpr fanSeq_tendsto)
    exact ((KnasterDowkerBouquet.isOpenEmbedding_petal d₀).continuous.tendsto _).comp h1
  have hev := hsd.eventually_eq_of_tendsto u limPt hu_tendsto
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  have hEq : u N = u (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  have hEq' : fanSeq N = fanSeq (N + 1) :=
    congrArg Subtype.val (isHomeomorph_paramsToKInner.injective
      (KnasterDowkerBouquet.petal_injective d₀ hEq))
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (fanSeq_injective hEq')

/-- `KnasterDowkerBouquet D` is first countable whenever `D` is first countable. -/
private theorem bouquet_firstCountableTopology {D : Type} [TopologicalSpace D]
    [FirstCountableTopology D] : FirstCountableTopology (KnasterDowkerBouquet D) where
  nhds_generated_countable x := by
    cases x with
    | apex =>
      have hbasis : (𝓝 (KnasterDowkerBouquet.apex : KnasterDowkerBouquet D)).HasBasis
          (fun _ : ℕ ↦ True) (fun n : ℕ ↦ KnasterDowkerBouquet.apexBall (1 / ((n : ℝ) + 1))) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦
          Filter.mem_of_superset ((KnasterDowkerBouquet.isOpen_apexBall (by positivity)).mem_nhds
            trivial) hn⟩⟩
        obtain ⟨U, hUs, hUo, haU⟩ := mem_nhds_iff.mp hs
        obtain ⟨r, hr, hball⟩ := hUo.1 haU
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
        refine ⟨n, trivial, fun y hy ↦ hUs ?_⟩
        cases y with
        | apex => exact haU
        | base _ => exact hy.elim
        | petal d z => exact hball d z (lt_trans hy hn)
      exact hbasis.isCountablyGenerated
    | base d =>
      obtain ⟨V, hVbasis⟩ := Filter.exists_antitone_basis (𝓝 d)
      have hbasis : (𝓝 (KnasterDowkerBouquet.base d)).HasBasis
          (fun _ : ℕ × ℕ ↦ True) (fun p ↦
            KnasterDowkerBouquet.baseNbhd (V p.1) (1 / ((p.2 : ℝ) + 1))) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨⟨j, k⟩, _, hjk⟩ ↦ ?_⟩⟩
        · obtain ⟨U, hUs, hUo, hdU⟩ := mem_nhds_iff.mp hs
          obtain ⟨W, hWo, hdW, ε, hε, hbase, hpetal⟩ := hUo.2.1 d hdU
          obtain ⟨j, -, hjW⟩ := hVbasis.toHasBasis.mem_iff.mp (hWo.mem_nhds hdW)
          obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
          refine ⟨(j, k), trivial, fun y hy ↦ hUs ?_⟩
          cases y with
          | apex => exact hy.elim
          | base d' => exact hbase d' (hjW hy)
          | petal d' z => exact hpetal d' (hjW hy.1) z (lt_trans hy.2 hk)
        · obtain ⟨W, hWV, hWo, hdW⟩ := mem_nhds_iff.mp (hVbasis.mem j)
          refine Filter.mem_of_superset ((KnasterDowkerBouquet.isOpen_baseNbhd hWo
            (by positivity : (0 : ℝ) < 1 / ((k : ℝ) + 1))).mem_nhds hdW) ?_
          intro y hy
          apply hjk
          cases y with
          | apex => exact hy.elim
          | base d' => exact hWV hy
          | petal d' z => exact ⟨hWV hy.1, hy.2⟩
      exact hbasis.isCountablyGenerated
    | petal d z =>
      have : (𝓝 z).IsCountablyGenerated := inferInstance
      rw [← (KnasterDowkerBouquet.isOpenEmbedding_petal d).map_nhds_eq z]
      exact inferInstance

/-- `PointAttachment p` preserves `FirstCountableTopology`. -/
private theorem pointAttachment_firstCountableTopology {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] (p : X) : FirstCountableTopology (PointAttachment p) where
  nhds_generated_countable z := by
    rcases PointAttachment.eq_base_or_point p z with ⟨x, rfl⟩ | rfl
    · obtain ⟨V, hVbasis⟩ := Filter.exists_antitone_basis (𝓝 x)
      have hbasis : (𝓝 (PointAttachment.base p x)).HasBasis
          (fun _ : ℕ ↦ True) (fun n ↦ PointAttachment.retract p ⁻¹' V n) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦
          Filter.mem_of_superset
            ((PointAttachment.continuous_retract p).continuousAt.preimage_mem_nhds (hVbasis.mem n))
            hn⟩⟩
        obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
        have hpre : PointAttachment.base p ⁻¹' U ∈ 𝓝 x :=
          (hUo.preimage (PointAttachment.continuous_base p)).mem_nhds hxU
        obtain ⟨n, -, hn⟩ := hVbasis.toHasBasis.mem_iff.mp hpre
        refine ⟨n, trivial, fun w hw ↦ hUs ?_⟩
        exact (PointAttachment.specializes_base_retract p w).mem_open hUo (hn hw)
      exact hbasis.isCountablyGenerated
    · have hnhds : 𝓝 (PointAttachment.point p) = pure (PointAttachment.point p) := by
        rw [← isOpen_singleton_iff_nhds_eq_pure]; exact PointAttachment.isOpen_point p
      rw [hnhds]; exact inferInstance

/-- `PointAttachment p` is semiregular whenever `X` is T₁, semiregular, and `p` is non-isolated. -/
private theorem pointAttachment_semiregularSpace {X : Type*} [TopologicalSpace X] [T1Space X]
    [SemiregularSpace X] {p : X} (hp : ¬IsOpen ({p} : Set X)) :
    SemiregularSpace (PointAttachment p) := by
  have hBX := SemiregularSpace.isTopologicalBasis (X := X)
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds
    (fun s hs ↦ by rw [← hs]; exact isOpen_interior) ?_⟩
  intro z W hzW hWo
  rcases PointAttachment.eq_base_or_point p z with ⟨x, rfl⟩ | rfl
  · by_cases hxp : x = p
    · subst x
      have hU : PointAttachment.base p p ∈ W := hzW
      have hpre_o : IsOpen (PointAttachment.base p ⁻¹' W) :=
        hWo.preimage (PointAttachment.continuous_base p)
      obtain ⟨V, hVreg, hpV, hVsub⟩ := hBX.exists_subset_of_mem_open hU hpre_o
      have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
      refine ⟨PointAttachment.retract p ⁻¹' V, ?_, hpV, fun w hw ↦
        (PointAttachment.specializes_base_retract p w).mem_open hWo (hVsub hw)⟩
      -- Prove `interior (closure (retract⁻¹ V)) = retract⁻¹ V`.
      have hcl : closure (PointAttachment.retract p ⁻¹' V) =
          PointAttachment.retract p ⁻¹' closure V := by
        apply Subset.antisymm
        · exact closure_minimal (preimage_mono subset_closure)
            (isClosed_closure.preimage (PointAttachment.continuous_retract p))
        · intro w hw
          rcases PointAttachment.eq_base_or_point p w with ⟨y, rfl⟩ | rfl
          · have hy : y ∈ closure V := hw
            rw [mem_closure_iff]
            intro O hOo hyO
            have hpreO : IsOpen (PointAttachment.base p ⁻¹' O) :=
              hOo.preimage (PointAttachment.continuous_base p)
            obtain ⟨q, hqO, hqV⟩ := mem_closure_iff.mp hy _ hpreO hyO
            exact ⟨PointAttachment.base p q, hqO, hqV⟩
          · exact subset_closure hpV
      change interior (closure (PointAttachment.retract p ⁻¹' V)) = PointAttachment.retract p ⁻¹' V
      rw [hcl]
      apply Subset.antisymm
      · intro w hw
        have hopen_int : IsOpen (PointAttachment.base p ⁻¹'
            interior (PointAttachment.retract p ⁻¹' closure V)) :=
          isOpen_interior.preimage (PointAttachment.continuous_base p)
        have hsub_cl : PointAttachment.base p ⁻¹'
            interior (PointAttachment.retract p ⁻¹' closure V) ⊆ closure V := fun y hy ↦ by
          have hmem : PointAttachment.base p y ∈ PointAttachment.retract p ⁻¹' closure V :=
            interior_subset (s := PointAttachment.retract p ⁻¹' closure V) hy
          exact hmem
        have hbase_mem : PointAttachment.base p (PointAttachment.retract p w) ∈
            interior (PointAttachment.retract p ⁻¹' closure V) := by
          rcases PointAttachment.eq_base_or_point p w with ⟨y, rfl⟩ | rfl
          · exact hw
          · exact interior_maximal (preimage_mono subset_closure)
              (hVo.preimage (PointAttachment.continuous_retract p)) hpV
        have : PointAttachment.retract p w ∈ interior (closure V) :=
          interior_maximal hsub_cl hopen_int hbase_mem
        rwa [show interior (closure V) = V from hVreg] at this
      · exact interior_maximal (preimage_mono subset_closure)
          (hVo.preimage (PointAttachment.continuous_retract p))
    · have hpre_o : IsOpen (PointAttachment.base p ⁻¹' W \ {p}) :=
        (hWo.preimage (PointAttachment.continuous_base p)).sdiff isClosed_singleton
      obtain ⟨V, hVreg, hxV, hVsub⟩ := hBX.exists_subset_of_mem_open
        (show x ∈ PointAttachment.base p ⁻¹' W \ {p} from ⟨hzW, hxp⟩) hpre_o
      have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
      have hp_notV : p ∉ V := fun hpV ↦ (hVsub hpV).2 rfl
      refine ⟨PointAttachment.retract p ⁻¹' V, ?_, hxV, fun w hw ↦ ?_⟩
      · have hpt_not_cl : PointAttachment.point p ∉ closure (PointAttachment.retract p ⁻¹' V) := by
          intro hcl
          obtain ⟨u, hu1, hu2⟩ := mem_closure_iff.mp hcl {PointAttachment.point p}
            (PointAttachment.isOpen_point p) rfl
          rw [mem_singleton_iff] at hu1
          subst hu1
          exact hp_notV hu2
        have hcl_sub : closure (PointAttachment.retract p ⁻¹' V) ⊆
            PointAttachment.retract p ⁻¹' closure V :=
          closure_minimal (preimage_mono subset_closure)
            (isClosed_closure.preimage (PointAttachment.continuous_retract p))
        change interior (closure (PointAttachment.retract p ⁻¹' V)) =
          PointAttachment.retract p ⁻¹' V
        apply Subset.antisymm
        · intro w hw
          have hw_not_pt : w ≠ PointAttachment.point p :=
            fun h ↦ hpt_not_cl (h ▸ interior_subset hw)
          rcases PointAttachment.eq_base_or_point p w with ⟨y, rfl⟩ | rfl
          · have hopen_int : IsOpen (PointAttachment.base p ⁻¹'
                interior (closure (PointAttachment.retract p ⁻¹' V))) :=
              isOpen_interior.preimage (PointAttachment.continuous_base p)
            have hsub_cl : PointAttachment.base p ⁻¹'
                interior (closure (PointAttachment.retract p ⁻¹' V)) ⊆ closure V := fun q hq ↦
              hcl_sub (interior_subset hq)
            have hy : y ∈ interior (closure V) := interior_maximal hsub_cl hopen_int hw
            rwa [show interior (closure V) = V from hVreg] at hy
          · exact (hw_not_pt rfl).elim
        · exact interior_maximal subset_closure
            (hVo.preimage (PointAttachment.continuous_retract p))
      · rcases PointAttachment.eq_base_or_point p w with ⟨y, rfl⟩ | rfl
        · exact (hVsub hw).1
        · exact (hp_notV hw).elim
  · -- `z = point p`: `{point p}` is open and `closure {point p} = {point p, base p p}` has interior
    -- `{point p}` since `{p}` is not open in `X`.
    refine ⟨{PointAttachment.point p}, ?_, rfl, singleton_subset_iff.mpr hzW⟩
    apply Subset.antisymm
    · intro w hw
      by_contra hne
      rcases PointAttachment.eq_base_or_point p w with ⟨y, rfl⟩ | rfl
      · have hyp : y = p := by
          by_contra hyp'
          have hopen_compl : IsOpen (PointAttachment.retract p ⁻¹' ({p}ᶜ : Set X)) :=
            isClosed_singleton.isOpen_compl.preimage (PointAttachment.continuous_retract p)
          obtain ⟨u, hu1, hu2⟩ := mem_closure_iff.mp (interior_subset hw) _ hopen_compl hyp'
          rw [mem_singleton_iff] at hu2
          exact hu1 (by rw [hu2]; rfl)
        subst y
        -- `base p p ∈ interior (closure {point p})`, so its preimage is an open nhd of `p`.
        apply hp
        have heq : ({p} : Set X) =
            PointAttachment.base p ⁻¹' interior (closure {PointAttachment.point p}) := by
          ext q
          constructor
          · rintro rfl; exact hw
          · intro hq
            by_contra hqp
            have hopen_compl : IsOpen (PointAttachment.retract p ⁻¹' ({p}ᶜ : Set X)) :=
              isClosed_singleton.isOpen_compl.preimage (PointAttachment.continuous_retract p)
            obtain ⟨u, hu1, hu2⟩ := mem_closure_iff.mp (interior_subset hq) _ hopen_compl hqp
            rw [mem_singleton_iff] at hu2
            exact hu1 (by rw [hu2]; rfl)
        rw [heq]
        exact isOpen_interior.preimage (PointAttachment.continuous_base p)
      · exact hne rfl
    · exact interior_maximal subset_closure (PointAttachment.isOpen_point p)

/-- `PointAttachment p` is coherent whenever `X` is Hausdorff. -/
private theorem pointAttachment_coherentSpace {X : Type*} [TopologicalSpace X] [T2Space X]
    (p : X) : CoherentSpace (PointAttachment p) where
  isCompact_inter K₁ K₂ hK₁ _ hK₂ _ := by
    -- Helper: for any compact `K ⊆ PointAttachment p`, `base p ⁻¹' K` is compact in `X`!
    have hbase_comp : ∀ K : Set (PointAttachment p), IsCompact K →
        IsCompact (PointAttachment.base p ⁻¹' K) := by
      intro K hK
      have hK_diff : IsCompact (K \ {PointAttachment.point p}) :=
        hK.diff (PointAttachment.isOpen_point p)
      have himg : PointAttachment.base p '' (PointAttachment.base p ⁻¹' K) =
          K \ {PointAttachment.point p} := by
        ext z
        constructor
        · rintro ⟨x, hx, rfl⟩
          exact ⟨hx, fun h ↦ false_ne_true (congrArg (fun w : PointAttachment p ↦ w.val.2) h)⟩
        · rintro ⟨hzK, hzne⟩
          rcases PointAttachment.eq_base_or_point p z with ⟨x, rfl⟩ | rfl
          · exact ⟨x, hzK, rfl⟩
          · exact (hzne rfl).elim
      exact (PointAttachment.isClosedEmbedding_base p).isEmbedding.isCompact_iff.mpr
        (himg ▸ hK_diff)
    have h1 : IsCompact (PointAttachment.base p ⁻¹' K₁ ∩ PointAttachment.base p ⁻¹' K₂) :=
      (hbase_comp K₁ hK₁).inter (hbase_comp K₂ hK₂)
    have himg : IsCompact (PointAttachment.base p ''
        (PointAttachment.base p ⁻¹' (K₁ ∩ K₂))) :=
      h1.image (PointAttachment.continuous_base p)
    by_cases hpt : PointAttachment.point p ∈ K₁ ∩ K₂
    · have heq : K₁ ∩ K₂ = insert (PointAttachment.point p)
          (PointAttachment.base p '' (PointAttachment.base p ⁻¹' (K₁ ∩ K₂))) := by
        ext z
        constructor
        · intro hz
          rcases PointAttachment.eq_base_or_point p z with ⟨x, rfl⟩ | rfl
          · exact Or.inr ⟨x, hz, rfl⟩
          · exact Or.inl rfl
        · rintro (rfl | ⟨x, hx, rfl⟩)
          · exact hpt
          · exact hx
      rw [heq]
      exact himg.insert (PointAttachment.point p)
    · have heq : K₁ ∩ K₂ =
          PointAttachment.base p '' (PointAttachment.base p ⁻¹' (K₁ ∩ K₂)) := by
        ext z
        constructor
        · intro hz
          rcases PointAttachment.eq_base_or_point p z with ⟨x, rfl⟩ | rfl
          · exact ⟨x, hz, rfl⟩
          · exact (hpt hz).elim
        · rintro ⟨x, hx, rfl⟩; exact hx
      rw [heq]
      exact himg

/-- Bounded case for constructing a closed discrete sequence in `KnasterDowkerBouquet.KInner`
staying bounded away from `kApex` and `kBase`. -/
private theorem kInner_exists_closedDiscrete_seq_of_bounded
    (hbdd : Bornology.IsBounded (range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ))) :
    ∃ (z : ℕ → KnasterDowkerBouquet.KInner) (r : ℝ),
      0 < r ∧ Injective z ∧
      (∀ n, r ≤ dist (z n).val KnasterDowkerBouquet.kApex ∧
        r ≤ dist (z n).val KnasterDowkerBouquet.kBase) ∧
      (∀ w : KnasterDowkerBouquet.KInner, ¬AccPt w (𝓟 (range z))) := by
  classical
  have hSnotcomp : ¬IsCompact (range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ)) := fun hc ↦
    knasterFan_not_compact (isCompact_univ_iff.mp
      ((IsEmbedding.subtypeVal :
        IsEmbedding (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ)).isCompact_iff.mpr
        (by simpa only [image_univ] using hc)))
  have hnotcl : ¬IsClosed (range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ)) := fun hcl ↦
    hSnotcomp (Metric.isCompact_of_isClosed_isBounded hcl hbdd)
  have hex_q : ∃ q ∈ closure (range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ)),
      q ∉ range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ) := by
    by_contra h; push Not at h; exact hnotcl (closure_subset_iff_isClosed.mp h)
  obtain ⟨q, hqcl, hqnot⟩ := hex_q
  have hq_apex : q ≠ KnasterDowkerBouquet.kApex.val :=
    fun h ↦ hqnot ⟨KnasterDowkerBouquet.kApex, h.symm⟩
  have hq_base : q ≠ KnasterDowkerBouquet.kBase.val :=
    fun h ↦ hqnot ⟨KnasterDowkerBouquet.kBase, h.symm⟩
  let r : ℝ := min (dist q KnasterDowkerBouquet.kApex.val)
    (dist q KnasterDowkerBouquet.kBase.val) / 2
  have hr : 0 < r := half_pos (lt_min (dist_pos.mpr hq_apex) (dist_pos.mpr hq_base))
  have hstep : ∀ ε > 0, ∃ z : KnasterDowkerBouquet.KInner, dist z.val.val q < ε := fun ε hε ↦ by
    obtain ⟨y, hyball, ⟨z, rfl⟩⟩ := mem_closure_iff.mp hqcl
      (Metric.ball q (min ε r)) Metric.isOpen_ball (Metric.mem_ball_self (lt_min hε hr))
    have hd : dist z.val q < min ε r := Metric.mem_ball.mp hyball
    have hz1 : z ≠ KnasterDowkerBouquet.kApex := fun hEq ↦ by
      have h1 : dist KnasterDowkerBouquet.kApex.val q < r :=
        hEq ▸ hd.trans_le (min_le_right _ _)
      have h2 : 2 * r ≤ dist q KnasterDowkerBouquet.kApex.val := by
        dsimp only [r]; linarith [min_le_left (dist q KnasterDowkerBouquet.kApex.val)
          (dist q KnasterDowkerBouquet.kBase.val)]
      rw [dist_comm] at h1; linarith
    have hz2 : z ≠ KnasterDowkerBouquet.kBase := fun hEq ↦ by
      have h1 : dist KnasterDowkerBouquet.kBase.val q < r :=
        hEq ▸ hd.trans_le (min_le_right _ _)
      have h2 : 2 * r ≤ dist q KnasterDowkerBouquet.kBase.val := by
        dsimp only [r]; linarith [min_le_right (dist q KnasterDowkerBouquet.kApex.val)
          (dist q KnasterDowkerBouquet.kBase.val)]
      rw [dist_comm] at h1; linarith
    exact ⟨⟨z, hz1, hz2⟩, hd.trans_le (min_le_left _ _)⟩
  let stepZ : ℕ → {z : KnasterDowkerBouquet.KInner // dist z.val.val q < r} →
      {z : KnasterDowkerBouquet.KInner // dist z.val.val q < r} := fun n prev ↦
    let ε : ℝ := min (r / ((n : ℝ) + 2)) (dist prev.val.val.val q)
    have hε : 0 < ε := lt_min (by positivity) (dist_pos.mpr fun h ↦ hqnot ⟨prev.val.val, h⟩)
    let h := hstep ε hε
    ⟨h.choose, h.choose_spec.trans_le
      ((min_le_left _ _).trans (div_le_self hr.le (by linarith)))⟩
  let buildZ : ℕ → {z : KnasterDowkerBouquet.KInner // dist z.val.val q < r} :=
    Nat.rec ⟨(hstep r hr).choose, (hstep r hr).choose_spec⟩ stepZ
  let z : ℕ → KnasterDowkerBouquet.KInner := fun n ↦ (buildZ n).val
  have hz_lt_r : ∀ n, dist (z n).val.val q < r := fun n ↦ (buildZ n).property
  have hz_succ : ∀ n, dist (z (n + 1)).val.val q <
      min (r / ((n : ℝ) + 2)) (dist (z n).val.val q) := fun n ↦
    (hstep (min (r / ((n : ℝ) + 2)) (dist (buildZ n).val.val.val q))
      (lt_min (by positivity) (dist_pos.mpr fun h ↦ hqnot ⟨(buildZ n).val.val, h⟩))).choose_spec
  have hz_strict : StrictAnti (fun n ↦ dist (z n).val.val q) :=
    strictAnti_nat_of_succ_lt fun n ↦ (hz_succ n).trans_le (min_le_right _ _)
  have hz_tendsto : Tendsto (fun n ↦ (z n).val.val) atTop (𝓝 q) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (div_pos hε hr)
    rw [Filter.eventually_atTop]
    refine ⟨N + 1, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ k =>
      have hle1 : dist (z (k + 1)).val.val q < r / ((k : ℝ) + 2) :=
        (hz_succ k).trans_le (min_le_left _ _)
      have hle2 : (N : ℝ) + 1 ≤ (k : ℝ) + 2 := by exact_mod_cast (show N + 1 ≤ k + 2 by omega)
      have hdiv : (1 : ℝ) / ((k : ℝ) + 2) ≤ 1 / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) hle2
      have hmul : r * (1 / ((N : ℝ) + 1)) < ε := by
        have := (lt_div_iff₀ hr).mp hN
        linarith
      have hdiv' : r / ((k : ℝ) + 2) ≤ r * (1 / ((N : ℝ) + 1)) := by
        rw [div_eq_mul_one_div]; exact mul_le_mul_of_nonneg_left hdiv hr.le
      linarith
  refine ⟨z, r, hr, fun m n hmn ↦ hz_strict.injective
      (congrArg (fun w : KnasterDowkerBouquet.KInner ↦ dist w.val.val q) hmn),
    fun n ↦ ?_, fun w hw ↦ ?_⟩
  · rw [Subtype.dist_eq, Subtype.dist_eq]
    have h1 : 2 * r ≤ dist q KnasterDowkerBouquet.kApex.val := by
      dsimp only [r]; linarith [min_le_left (dist q KnasterDowkerBouquet.kApex.val)
        (dist q KnasterDowkerBouquet.kBase.val)]
    have h2 : 2 * r ≤ dist q KnasterDowkerBouquet.kBase.val := by
      dsimp only [r]; linarith [min_le_right (dist q KnasterDowkerBouquet.kApex.val)
        (dist q KnasterDowkerBouquet.kBase.val)]
    have ht1 : dist q KnasterDowkerBouquet.kApex.val ≤
        dist q (z n).val.val + dist (z n).val.val KnasterDowkerBouquet.kApex.val :=
      dist_triangle _ _ _
    have ht2 : dist q KnasterDowkerBouquet.kBase.val ≤
        dist q (z n).val.val + dist (z n).val.val KnasterDowkerBouquet.kBase.val :=
      dist_triangle _ _ _
    have hdz := hz_lt_r n
    rw [dist_comm] at hdz
    exact ⟨by linarith, by linarith⟩
  · have hwq : w.val.val ≠ q := fun h ↦ hqnot ⟨w.val, h⟩
    let ρ : ℝ := dist w.val.val q / 2
    have hρ : 0 < ρ := half_pos (dist_pos.mpr hwq)
    obtain ⟨N, hN⟩ := eventually_atTop.mp (Metric.tendsto_nhds.mp hz_tendsto ρ hρ)
    let F : Set KnasterDowkerBouquet.KInner := z '' (Finset.range N : Set ℕ)
    have hU : {u : KnasterDowkerBouquet.KInner | dist u.val.val w.val.val < ρ} \ (F \ {w}) ∈
        𝓝 w := by
      have h1 : {u : KnasterDowkerBouquet.KInner | dist u.val.val w.val.val < ρ} ∈ 𝓝 w :=
        (isOpen_lt ((continuous_subtypeVal.comp continuous_subtypeVal).dist continuous_const)
          continuous_const).mem_nhds (by simpa using hρ)
      have h2 : (F \ {w})ᶜ ∈ 𝓝 w :=
        (((Finset.finite_toSet _).image z).subset sdiff_subset).isClosed.isOpen_compl.mem_nhds
          (fun h ↦ h.2 rfl)
      exact inter_mem h1 h2
    rw [accPt_iff_nhds] at hw
    obtain ⟨u, ⟨⟨hu1, hu2⟩, ⟨n, rfl⟩⟩, hune⟩ := hw _ hU
    by_cases hnN : n < N
    · exact hu2 ⟨⟨n, Finset.mem_range.mpr hnN, rfl⟩, hune⟩
    · have h1 : dist (z n).val.val q < ρ := hN n (not_lt.mp hnN)
      have hu1' : dist (z n).val.val w.val.val < ρ := hu1
      have htri : dist w.val.val q ≤ dist w.val.val (z n).val.val + dist (z n).val.val q :=
        dist_triangle _ _ _
      rw [dist_comm] at hu1'
      dsimp only [ρ] at hu1' h1
      linarith

/-- `PointAttachment apex (KnasterDowkerBouquet D)` is not limit point compact whenever `D` is
nonempty: since `KnasterKuratowskiFan` is noncompact in `ℝ × ℝ`, we obtain an infinite sequence in
`KInner` with no accumulation point in the bouquet (nor at the attached open point). -/
private theorem attached_bouquet_not_limitPointCompact {D : Type} [TopologicalSpace D]
    [Nonempty D] :
    ¬(∀ s : Set (PointAttachment (KnasterDowkerBouquet.apex : KnasterDowkerBouquet D)),
      s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro hlpc
  let d₀ : D := Classical.arbitrary D
  have hex_seq : ∃ (z : ℕ → KnasterDowkerBouquet.KInner) (r : ℝ),
      0 < r ∧ Injective z ∧
      (∀ n, r ≤ dist (z n).val KnasterDowkerBouquet.kApex ∧
        r ≤ dist (z n).val KnasterDowkerBouquet.kBase) ∧
      (∀ w : KnasterDowkerBouquet.KInner, ¬AccPt w (𝓟 (range z))) := by
    by_cases hbdd : Bornology.IsBounded (range (Subtype.val : KnasterKuratowskiFan → ℝ × ℝ))
    · exact kInner_exists_closedDiscrete_seq_of_bounded hbdd
    · -- Unbounded case: pick `z n` with `dist (z n) kApex ≥ R + n`.
      let R : ℝ := dist KnasterDowkerBouquet.kBase.val KnasterDowkerBouquet.kApex.val + 2
      have hpick : ∀ n : ℕ, ∃ z : KnasterDowkerBouquet.KInner,
          R + (n : ℝ) ≤ dist z.val.val KnasterDowkerBouquet.kApex.val := fun n ↦ by
        by_contra h
        push Not at h
        apply hbdd
        rw [Metric.isBounded_iff_subset_closedBall KnasterDowkerBouquet.kApex.val]
        refine ⟨R + (n : ℝ), ?_⟩
        rintro _ ⟨z, rfl⟩
        rw [Metric.mem_closedBall]
        by_cases hz1 : z = KnasterDowkerBouquet.kApex
        · rw [hz1, dist_self]; dsimp only [R]; positivity
        · by_cases hz2 : z = KnasterDowkerBouquet.kBase
          · rw [hz2]; dsimp only [R]; linarith
          · exact (h ⟨z, hz1, hz2⟩).le
      let stepU : ℕ → KnasterDowkerBouquet.KInner → KnasterDowkerBouquet.KInner := fun _ prev ↦
        (hpick (Nat.ceil (dist prev.val.val KnasterDowkerBouquet.kApex.val) + 1)).choose
      let buildU : ℕ → KnasterDowkerBouquet.KInner := Nat.rec (hpick 0).choose stepU
      have hU_ge0 : R ≤ dist (buildU 0).val.val KnasterDowkerBouquet.kApex.val := by
        have h : R + ((0 : ℕ) : ℝ) ≤ dist (buildU 0).val.val KnasterDowkerBouquet.kApex.val :=
          (hpick 0).choose_spec
        push_cast at h
        linarith
      have hU_succ : ∀ n, dist (buildU n).val.val KnasterDowkerBouquet.kApex.val + 1 ≤
          dist (buildU (n + 1)).val.val KnasterDowkerBouquet.kApex.val := fun n ↦ by
        have h : R + ((Nat.ceil (dist (buildU n).val.val KnasterDowkerBouquet.kApex.val) + 1 : ℕ) :
            ℝ) ≤ dist (buildU (n + 1)).val.val KnasterDowkerBouquet.kApex.val :=
          (hpick _).choose_spec
        have hR : (0 : ℝ) ≤ R := by dsimp only [R]; positivity
        have hceil := Nat.le_ceil (dist (buildU n).val.val KnasterDowkerBouquet.kApex.val)
        push_cast at h
        linarith
      have hU_ge : ∀ n : ℕ,
          R + (n : ℝ) ≤ dist (buildU n).val.val KnasterDowkerBouquet.kApex.val := by
        intro n
        induction n with
        | zero => simpa only [CharP.cast_eq_zero, add_zero, ne_eq] using hU_ge0
        | succ k ih => push_cast; linarith [hU_succ k]
      have hU_strict : StrictMono
          (fun n ↦ dist (buildU n).val.val KnasterDowkerBouquet.kApex.val) :=
        strictMono_nat_of_lt_succ fun n ↦ by linarith [hU_succ n]
      refine ⟨buildU, 1, zero_lt_one, fun m n hmn ↦ hU_strict.injective
          (congrArg (fun w : KnasterDowkerBouquet.KInner ↦
            dist w.val.val KnasterDowkerBouquet.kApex.val) hmn), fun n ↦ ?_, fun w hw ↦ ?_⟩
      · rw [Subtype.dist_eq, Subtype.dist_eq]
        have h1 := hU_ge n
        have hdn : (0 : ℝ) ≤ dist KnasterDowkerBouquet.kBase.val KnasterDowkerBouquet.kApex.val :=
          dist_nonneg
        have htri : dist (buildU n).val.val KnasterDowkerBouquet.kApex.val ≤
            dist (buildU n).val.val KnasterDowkerBouquet.kBase.val +
            dist KnasterDowkerBouquet.kBase.val KnasterDowkerBouquet.kApex.val :=
          dist_triangle _ _ _
        dsimp only [R] at h1
        exact ⟨by linarith, by linarith⟩
      · let N : ℕ := Nat.ceil (dist w.val.val KnasterDowkerBouquet.kApex.val + 1)
        let F : Set KnasterDowkerBouquet.KInner := buildU '' (Finset.range N : Set ℕ)
        have hU : {u : KnasterDowkerBouquet.KInner | dist u.val.val w.val.val < 1} \ (F \ {w}) ∈
            𝓝 w := by
          have h1 : {u : KnasterDowkerBouquet.KInner | dist u.val.val w.val.val < 1} ∈ 𝓝 w :=
            (isOpen_lt ((continuous_subtypeVal.comp continuous_subtypeVal).dist continuous_const)
              continuous_const).mem_nhds (by simp)
          have h2 : (F \ {w})ᶜ ∈ 𝓝 w :=
            (((Finset.finite_toSet _).image buildU).subset
              sdiff_subset).isClosed.isOpen_compl.mem_nhds (fun h ↦ h.2 rfl)
          exact inter_mem h1 h2
        rw [accPt_iff_nhds] at hw
        obtain ⟨u, ⟨⟨hu1, hu2⟩, ⟨n, rfl⟩⟩, hune⟩ := hw _ hU
        by_cases hnN : n < N
        · exact hu2 ⟨⟨n, Finset.mem_range.mpr hnN, rfl⟩, hune⟩
        · have h1 := hU_ge n
          have hu1' : dist (buildU n).val.val w.val.val < 1 := hu1
          have h2 : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast (not_lt.mp hnN)
          have h3 : dist w.val.val KnasterDowkerBouquet.kApex.val + 1 ≤ (N : ℝ) := Nat.le_ceil _
          have htri : dist (buildU n).val.val KnasterDowkerBouquet.kApex.val ≤
              dist (buildU n).val.val w.val.val + dist w.val.val KnasterDowkerBouquet.kApex.val :=
            dist_triangle _ _ _
          have hR : (0 : ℝ) ≤ R := by dsimp only [R]; positivity
          linarith
  obtain ⟨z, r, hr, hz_inj, hz_dist, hz_no_acc⟩ := hex_seq
  let f : ℕ → PointAttachment (KnasterDowkerBouquet.apex : KnasterDowkerBouquet D) :=
    fun n ↦ PointAttachment.base _ (KnasterDowkerBouquet.petal d₀ (z n))
  have hf_inj : Injective f := fun m n h ↦
    hz_inj (KnasterDowkerBouquet.petal_injective d₀
      ((PointAttachment.isClosedEmbedding_base _).injective h))
  obtain ⟨w, hw_acc⟩ := hlpc (range f) (infinite_range_of_injective hf_inj)
  rcases PointAttachment.eq_base_or_point _ w with ⟨x, rfl⟩ | rfl
  · cases x with
    | apex =>
      rw [accPt_iff_nhds] at hw_acc
      have hopen : IsOpen (PointAttachment.retract
          (KnasterDowkerBouquet.apex : KnasterDowkerBouquet D) ⁻¹'
          KnasterDowkerBouquet.apexBall r) :=
        (KnasterDowkerBouquet.isOpen_apexBall hr).preimage
          (PointAttachment.continuous_retract _)
      obtain ⟨y, ⟨hy1, ⟨n, rfl⟩⟩, _⟩ := hw_acc _ (hopen.mem_nhds trivial)
      exact not_lt.mpr (hz_dist n).1 hy1
    | base d =>
      rw [accPt_iff_nhds] at hw_acc
      have hopen : IsOpen (PointAttachment.retract
          (KnasterDowkerBouquet.apex : KnasterDowkerBouquet D) ⁻¹'
          KnasterDowkerBouquet.baseNbhd univ r) :=
        (KnasterDowkerBouquet.isOpen_baseNbhd isOpen_univ hr).preimage
          (PointAttachment.continuous_retract _)
      obtain ⟨y, ⟨hy1, ⟨n, rfl⟩⟩, _⟩ := hw_acc _ (hopen.mem_nhds trivial)
      exact not_lt.mpr (hz_dist n).2 hy1.2
    | petal d u =>
      by_cases hdd : d = d₀
      · subst hdd
        apply hz_no_acc u
        rw [accPt_iff_nhds] at hw_acc ⊢
        intro V hV
        obtain ⟨O, hOV, hOo, huO⟩ := mem_nhds_iff.mp hV
        have hopen : IsOpen (PointAttachment.retract
            (KnasterDowkerBouquet.apex : KnasterDowkerBouquet D) ⁻¹'
            (KnasterDowkerBouquet.petal d₀ '' O)) :=
          ((KnasterDowkerBouquet.isOpenEmbedding_petal d₀).isOpenMap O hOo).preimage
            (PointAttachment.continuous_retract _)
        obtain ⟨y, ⟨hy1, ⟨n, rfl⟩⟩, hyne⟩ := hw_acc _ (hopen.mem_nhds ⟨u, huO, rfl⟩)
        obtain ⟨v, hvO, hvEq⟩ := hy1
        have hvn : v = z n := KnasterDowkerBouquet.petal_injective d₀ hvEq
        subst hvn
        exact ⟨z n, ⟨hOV hvO, ⟨n, rfl⟩⟩, fun h ↦ hyne (congrArg (fun t ↦
          PointAttachment.base _ (KnasterDowkerBouquet.petal d₀ t)) h)⟩
      · rw [accPt_iff_nhds] at hw_acc
        have hopen : IsOpen (PointAttachment.retract
            (KnasterDowkerBouquet.apex : KnasterDowkerBouquet D) ⁻¹'
            range (KnasterDowkerBouquet.petal d)) :=
          (KnasterDowkerBouquet.isOpenEmbedding_petal d).isOpen_range.preimage
            (PointAttachment.continuous_retract _)
        obtain ⟨y, ⟨⟨v, hvEq⟩, ⟨n, rfl⟩⟩, _⟩ := hw_acc _ (hopen.mem_nhds ⟨u, rfl⟩)
        exact hdd (by cases hvEq; rfl)
  · rw [accPt_iff_nhds] at hw_acc
    obtain ⟨y, ⟨hy1, ⟨n, rfl⟩⟩, _⟩ :=
      hw_acc _ ((PointAttachment.isOpen_point _).mem_nhds rfl)
    exact false_ne_true (congrArg (fun w : PointAttachment _ ↦ w.val.2) hy1)

/-- `OmegaOne` does not have a `σ`-locally finite base. -/
private theorem omegaOne_not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase OmegaOne := by
  classical
  intro ⟨B, hBbasis, hBlf⟩
  have hfin : ∀ n : ℕ, {U ∈ B n | U.Nonempty}.Finite := by
    intro n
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
      have htail : (x '' {k : ℕ | m < k}) ∈ Filter.map x atTop := by
        rw [Filter.mem_map, Filter.mem_atTop_sets]
        exact ⟨m + 1, fun k hk ↦ ⟨k, Nat.lt_of_succ_le hk, rfl⟩⟩
      obtain ⟨y, hyV, ⟨k, hk, rfl⟩⟩ := hp hVnhds htail
      exact ⟨k, hyV, hk⟩
    have hsub : (fun k : ℕ ↦ (⟨(e k).val, (e k).property.1⟩ : B n)) '' {k : ℕ | x k ∈ V} ⊆
        {U : B n | (U.val ∩ V).Nonempty} := by
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨x k, hxU k, hk⟩
    have hinj : Injective (fun k : ℕ ↦ (⟨(e k).val, (e k).property.1⟩ : B n)) := fun j k h ↦
      e.injective (Subtype.ext (congrArg (Subtype.val : B n → Set OmegaOne) h))
    exact (hinf_idx.image hinj.injOn) (hVfin.subset hsub)
  have hcount : {U ∈ ⋃ n, B n | U.Nonempty}.Countable := by
    have heq : {U ∈ ⋃ n, B n | U.Nonempty} = ⋃ n, {U ∈ B n | U.Nonempty} := by
      ext U; simp only [mem_iUnion, mem_ofPred_eq, exists_and_right]
    rw [heq]
    exact countable_iUnion fun n ↦ (hfin n).countable
  have hbasis' : IsTopologicalBasis {U ∈ ⋃ n, B n | U.Nonempty} :=
    isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hBbasis.isOpen hU.1) fun a U haU hUo ↦ by
      obtain ⟨V, hV, haV, hVU⟩ := hBbasis.exists_subset_of_mem_open haU hUo
      exact ⟨V, ⟨hV, ⟨a, haV⟩⟩, haV, hVU⟩
  have : SecondCountableTopology OmegaOne := ⟨⟨_, hcount, hbasis'.eq_generateFrom⟩⟩
  have : LindelofSpace OmegaOne := inferInstance
  have : CompactSpace OmegaOne := by
    rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
    intro ι U hUo hUcov
    obtain ⟨t, htc, htcov⟩ := isLindelof_univ.elim_countable_subcover U hUo hUcov
    by_cases htne : t.Nonempty
    · obtain ⟨f, hf⟩ := htc.exists_eq_range htne
      by_contra hno
      push Not at hno
      have hne_rem : ∀ n : ℕ, ∃ x : OmegaOne, x ∉ ⋃ k ∈ Finset.range n, U (f k) := fun n ↦ by
        by_contra hall
        push Not at hall
        apply hno ((Finset.range n).image f)
        intro x _
        obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp (hall x)
        exact mem_iUnion₂.mpr ⟨f k, Finset.mem_image_of_mem f hk, hxk⟩
      choose y hy using hne_rem
      obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt y (by simp)
      obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.mp (htcov (mem_univ x))
      rw [hf] at hit
      obtain ⟨m, rfl⟩ := hit
      rw [MapClusterPt, clusterPt_iff_nonempty] at hx
      have htail : (U (f m))ᶜ ∈ Filter.map y atTop := by
        rw [Filter.mem_map, Filter.mem_atTop_sets]
        exact ⟨m + 1, fun n hn hyn ↦ hy n (mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr hn, hyn⟩)⟩
      obtain ⟨z, hz1, hz2⟩ := hx ((hUo (f m)).mem_nhds hxi) htail
      exact hz2 hz1
    · rw [Set.not_nonempty_iff_eq_empty] at htne
      refine ⟨∅, fun x hx ↦ ?_⟩
      have := htcov hx
      simp only [htne, mem_empty_iff_false, iUnion_of_empty, iUnion_empty] at this
  exact OmegaOne.not_compactSpace this

end KnasterHelpers

namespace KnasterOmegaOneTychonoffBouquetClosures

theorem cardinality_c : #KnasterOmegaOneTychonoffBouquet = 𝔠 :=
  card_bouquet card_omegaOneSumTychonoffPlank_le_c

theorem not_ccc :
    ¬(∀ S : Set (Set KnasterOmegaOneTychonoffBouquet),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  not_ccc_bouquet fun h ↦ not_countable_omegaOne
    (@Function.Injective.countable _ _ h Sum.inl Sum.inl_injective)

theorem not_countablyTightSpace : ¬CountablyTightSpace KnasterOmegaOneTychonoffBouquet := by
  intro hct
  let f : OnePoint OmegaOne → KnasterOmegaOneTychonoffBouquet := fun x ↦
    KnasterDowkerBouquet.base (Sum.inr (x, OnePoint.some 0))
  have hf_emb : IsEmbedding f :=
    (KnasterDowkerBouquet.isClosedEmbedding_base.isEmbedding.comp IsEmbedding.inr).comp
      (Function.LeftInverse.isEmbedding (show Function.LeftInverse Prod.fst
        (fun x : OnePoint OmegaOne ↦ (x, (OnePoint.some 0 : OnePoint ℕ))) from fun _ ↦ rfl)
        continuous_fst (continuous_id.prodMk continuous_const))
  have hct_op : CountablyTightSpace (OnePoint OmegaOne) := by
    refine ⟨fun A p hp ↦ ?_⟩
    have hp' : f p ∈ closure (f '' A) := by
      rw [hf_emb.isInducing.closure_eq_preimage_closure_image] at hp
      exact hp
    obtain ⟨B, hBA, hBc, hBp⟩ := hct.out (f '' A) (f p) hp'
    refine ⟨f ⁻¹' B, (preimage_mono hBA).trans (preimage_image_eq A hf_emb.injective).le,
      hBc.preimage hf_emb.injective, ?_⟩
    rw [hf_emb.isInducing.closure_eq_preimage_closure_image,
      image_preimage_eq_of_subset (hBA.trans (image_subset_range f A))]
    exact hBp
  -- In `OnePoint OmegaOne`, `∞ ∈ closure (range some)` yet every countable subset of `OmegaOne`
  -- is bounded above by some `α`, whose compact initial segment misses `∞`.
  have hinf_cl : (OnePoint.infty : OnePoint OmegaOne) ∈
      closure (range (OnePoint.some : OmegaOne → OnePoint OmegaOne)) := by
    rw [mem_closure_iff]
    intro U hUo hinfU
    have hcomp : IsCompact ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' Uᶜ) :=
      ((OnePoint.isOpen_iff_of_mem hinfU).1 hUo).2
    by_contra hemp
    have huniv : ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' Uᶜ) = univ := by
      ext α
      simp only [mem_preimage, mem_compl_iff, mem_univ, iff_true]
      intro hαU
      exact hemp ⟨OnePoint.some α, hαU, ⟨α, rfl⟩⟩
    rw [huniv, isCompact_univ_iff] at hcomp
    exact OmegaOne.not_compactSpace hcomp
  obtain ⟨B, hBrange, hBc, hBinf⟩ := hct_op.out _ _ hinf_cl
  have hBpre_c : ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' B).Countable :=
    hBc.preimage (Option.some_injective OmegaOne)
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable hBpre_c
  have hKcomp : IsCompact (Set.Iic α) := OmegaOne.isCompact_Iic α
  have hUopen : IsOpen ((OnePoint.some '' Set.Iic α)ᶜ : Set (OnePoint OmegaOne)) :=
    (hKcomp.image OnePoint.continuous_coe).isClosed.isOpen_compl
  have hinfU : (OnePoint.infty : OnePoint OmegaOne) ∈ (OnePoint.some '' Set.Iic α)ᶜ := by
    rintro ⟨β, -, hEq⟩; exact Option.some_ne_none β hEq
  obtain ⟨y, hyU, hyB⟩ := mem_closure_iff.mp hBinf _ hUopen hinfU
  obtain ⟨β, rfl⟩ := hBrange hyB
  exact hyU ⟨β, hα hyB, rfl⟩

theorem not_fullyT4Space : ¬FullyT4Space KnasterOmegaOneTychonoffBouquet := fun _ ↦
  omegaOne_not_fullyT4Space
    (fullyT4Space_of_isClosedEmbedding
      (KnasterDowkerBouquet.isClosedEmbedding_base.comp
        (IsClosedEmbedding.inl (X := OmegaOne) (Y := OnePoint OmegaOne × OnePoint ℕ))))

theorem not_pseudocompactSpace : ¬PseudocompactSpace KnasterOmegaOneTychonoffBouquet :=
  bouquet_not_pseudocompactSpace

theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace KnasterOmegaOneTychonoffBouquet :=
  bouquet_not_sequentiallyDiscreteSpace

theorem not_metacompactSpace : ¬MetacompactSpace KnasterOmegaOneTychonoffBouquet := fun _ ↦ by
  have : MetacompactSpace OmegaOne :=
    (KnasterDowkerBouquet.isClosedEmbedding_base.comp
      (IsClosedEmbedding.inl (X := OmegaOne)
        (Y := OnePoint OmegaOne × OnePoint ℕ))).metacompactSpace
  exact omegaOne_not_metacompactSpace this

theorem secondCategory : ¬IsMeagre (univ : Set KnasterOmegaOneTychonoffBouquet) :=
  not_isMeagre_of_isOpenEmbedding
    (KnasterDowkerBouquet.isOpenEmbedding_petal
      (Sum.inl (Classical.arbitrary OmegaOne) : OmegaOneSumTychonoffPlank))
    kInner_secondCategory

end KnasterOmegaOneTychonoffBouquetClosures

namespace AttachedKnasterOmegaOneBouquetClosures

theorem cardinality_c : #AttachedKnasterOmegaOneBouquet = 𝔠 := by
  have h1 : #KnasterOmegaOneBouquet = 𝔠 := card_bouquet card_omegaOne_le_c
  have : Infinite KnasterOmegaOneBouquet := by
    rw [← Cardinal.aleph0_le_mk_iff, h1]; exact Cardinal.aleph0_le_continuum
  rw [card_pointAttachment, h1]

theorem not_ccc :
    ¬(∀ S : Set (Set AttachedKnasterOmegaOneBouquet),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  not_ccc_attached_bouquet not_countable_omegaOne

theorem firstCountableTopology : FirstCountableTopology AttachedKnasterOmegaOneBouquet := by
  have : FirstCountableTopology KnasterOmegaOneBouquet := bouquet_firstCountableTopology
  exact pointAttachment_firstCountableTopology _

theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase AttachedKnasterOmegaOneBouquet := by
  intro _
  let f : OmegaOne → AttachedKnasterOmegaOneBouquet :=
    PointAttachment.base _ ∘ KnasterDowkerBouquet.base
  have hf : IsEmbedding f :=
    (PointAttachment.isClosedEmbedding_base _).isEmbedding.comp
      KnasterDowkerBouquet.isClosedEmbedding_base.isEmbedding
  have : SigmaLocallyFiniteBase (range f) := inferInstance
  exact omegaOne_not_sigmaLocallyFiniteBase
    ((Homeomorph.sigmaLocallyFiniteBase_iff hf.toHomeomorph).mpr this)

theorem not_fullyT4Space : ¬FullyT4Space AttachedKnasterOmegaOneBouquet := fun _ ↦
  omegaOne_not_fullyT4Space
    (fullyT4Space_of_isClosedEmbedding
      ((PointAttachment.isClosedEmbedding_base
        (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet)).comp
        KnasterDowkerBouquet.isClosedEmbedding_base))

theorem not_limitPointCompact :
    ¬(∀ s : Set AttachedKnasterOmegaOneBouquet, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  attached_bouquet_not_limitPointCompact

theorem not_metacompactSpace : ¬MetacompactSpace AttachedKnasterOmegaOneBouquet := fun _ ↦ by
  have : MetacompactSpace OmegaOne :=
    ((PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet)).comp
      KnasterDowkerBouquet.isClosedEmbedding_base).metacompactSpace
  exact omegaOne_not_metacompactSpace this

theorem secondCategory : ¬IsMeagre (univ : Set AttachedKnasterOmegaOneBouquet) := by
  have : HasIsolatedPoint AttachedKnasterOmegaOneBouquet :=
    ⟨PointAttachment.point _, PointAttachment.isOpen_point _⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint

theorem semiregularSpace : SemiregularSpace AttachedKnasterOmegaOneBouquet := by
  have : RegularSpace KnasterOmegaOneBouquet := inferInstance
  have : SemiregularSpace KnasterOmegaOneBouquet := inferInstance
  have hnotopen : ¬IsOpen ({KnasterDowkerBouquet.apex} : Set KnasterOmegaOneBouquet) := by
    intro hopen
    obtain ⟨r, hr, hball⟩ := hopen.1 rfl
    -- Pick a point of `KInner` within `r` of `kApex`
    have hcl : KnasterDowkerBouquet.kApex ∈
        closure (range (Subtype.val : KnasterDowkerBouquet.KInner → KnasterKuratowskiFan)) := by
      -- Since `KnasterKuratowskiFan` is connected and nontrivial, `kApex` is not isolated!
      by_contra hnot
      have hopen_a : IsOpen ({KnasterDowkerBouquet.kApex} : Set KnasterKuratowskiFan) := by
        have hopen1 : IsOpen
            ((closure (range (Subtype.val : KnasterDowkerBouquet.KInner → KnasterKuratowskiFan)))ᶜ \
              {KnasterDowkerBouquet.kBase}) :=
          isClosed_closure.isOpen_compl.sdiff isClosed_singleton
        have heq : ({KnasterDowkerBouquet.kApex} : Set KnasterKuratowskiFan) =
            (closure (range (Subtype.val : KnasterDowkerBouquet.KInner → KnasterKuratowskiFan)))ᶜ \
              {KnasterDowkerBouquet.kBase} := by
          ext z
          constructor
          · rintro rfl; exact ⟨hnot, KnasterDowkerBouquet.kBase_ne_kApex.symm⟩
          · rintro ⟨hz1, hz2⟩
            by_contra hza
            exact hz1 (subset_closure ⟨⟨z, hza, hz2⟩, rfl⟩)
        rw [heq]; exact hopen1
      have hcl_a : IsClosed ({KnasterDowkerBouquet.kApex} : Set KnasterKuratowskiFan) :=
        isClosed_singleton
      have hpc : PreconnectedSpace KnasterKuratowskiFan :=
        KnasterKuratowskiFan.preconnectedSpace
      have hsub := preconnectedSpace_iff_clopen.mp hpc _ ⟨hcl_a, hopen_a⟩
      rcases hsub with he | hu
      · exact (Set.singleton_nonempty _).ne_empty he
      · have : KnasterDowkerBouquet.kBase ∈ ({KnasterDowkerBouquet.kApex} :
            Set KnasterKuratowskiFan) := hu ▸ mem_univ _
        exact KnasterDowkerBouquet.kBase_ne_kApex this
    obtain ⟨_, hzball, ⟨z, rfl⟩⟩ := mem_closure_iff.mp hcl
      (Metric.ball KnasterDowkerBouquet.kApex r) Metric.isOpen_ball (Metric.mem_ball_self hr)
    have hmem := hball (Classical.arbitrary OmegaOne) z (Metric.mem_ball.mp hzball)
    cases hmem
  exact pointAttachment_semiregularSpace hnotopen

theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace AttachedKnasterOmegaOneBouquet := fun _ ↦
  bouquet_not_weaklyLocallyCompactSpace (D := OmegaOne)
    ((PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneBouquet)).weaklyLocallyCompactSpace)

theorem coherentSpace : CoherentSpace AttachedKnasterOmegaOneBouquet :=
  pointAttachment_coherentSpace _

end AttachedKnasterOmegaOneBouquetClosures

namespace AttachedKnasterOmegaOneTychonoffBouquetClosures

theorem cardinality_c : #AttachedKnasterOmegaOneTychonoffBouquet = 𝔠 := by
  have h1 : #KnasterOmegaOneTychonoffBouquet = 𝔠 :=
    card_bouquet card_omegaOneSumTychonoffPlank_le_c
  have : Infinite KnasterOmegaOneTychonoffBouquet := by
    rw [← Cardinal.aleph0_le_mk_iff, h1]; exact Cardinal.aleph0_le_continuum
  rw [card_pointAttachment, h1]

theorem not_ccc :
    ¬(∀ S : Set (Set AttachedKnasterOmegaOneTychonoffBouquet),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  not_ccc_attached_bouquet fun h ↦ not_countable_omegaOne
    (@Function.Injective.countable _ _ h Sum.inl Sum.inl_injective)

theorem not_countablyTightSpace : ¬CountablyTightSpace AttachedKnasterOmegaOneTychonoffBouquet := by
  intro hct
  let f : KnasterOmegaOneTychonoffBouquet → AttachedKnasterOmegaOneTychonoffBouquet :=
    PointAttachment.base _
  have hf : IsClosedEmbedding f := PointAttachment.isClosedEmbedding_base _
  apply KnasterOmegaOneTychonoffBouquetClosures.not_countablyTightSpace
  refine ⟨fun A p hp ↦ ?_⟩
  have hp' : f p ∈ closure (f '' A) := by
    rw [hf.isEmbedding.isInducing.closure_eq_preimage_closure_image] at hp
    exact hp
  obtain ⟨B, hBA, hBc, hBp⟩ := hct.out (f '' A) (f p) hp'
  refine ⟨f ⁻¹' B, (preimage_mono hBA).trans (preimage_image_eq A hf.injective).le,
    hBc.preimage hf.injective, ?_⟩
  rw [hf.isEmbedding.isInducing.closure_eq_preimage_closure_image,
    image_preimage_eq_of_subset (hBA.trans (image_subset_range f A))]
  exact hBp

theorem not_fullyT4Space : ¬FullyT4Space AttachedKnasterOmegaOneTychonoffBouquet := fun _ ↦
  KnasterOmegaOneTychonoffBouquetClosures.not_fullyT4Space
    (fullyT4Space_of_isClosedEmbedding
      (PointAttachment.isClosedEmbedding_base
        (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet)))

theorem not_limitPointCompact :
    ¬(∀ s : Set AttachedKnasterOmegaOneTychonoffBouquet, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  attached_bouquet_not_limitPointCompact

theorem not_anticompactSpace : ¬AnticompactSpace AttachedKnasterOmegaOneTychonoffBouquet := by
  intro hac
  let d₀ : OmegaOneSumTychonoffPlank := Sum.inl (Classical.arbitrary OmegaOne)
  have hne (n : ℕ) : fanSeq n ≠ KnasterKuratowski.baseParam := fun h ↦ by
    have h2 := congrArg (fun q : KnasterKuratowski.params ↦ q.val.2) h
    dsimp only [fanSeq, KnasterKuratowski.baseParam] at h2
    push_cast at h2
    have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 10) := by positivity
    linarith
  let u : ℕ → AttachedKnasterOmegaOneTychonoffBouquet := fun n ↦
    PointAttachment.base _ (KnasterDowkerBouquet.petal d₀ (paramsToKInner ⟨fanSeq n, hne n⟩))
  let limPt : AttachedKnasterOmegaOneTychonoffBouquet :=
    PointAttachment.base _ (KnasterDowkerBouquet.petal d₀ KnasterDowkerBouquet.witnessInner)
  have hu_tendsto : Tendsto u atTop (𝓝 limPt) := by
    have h1 : Tendsto (fun n ↦ paramsToKInner ⟨fanSeq n, hne n⟩) atTop
        (𝓝 KnasterDowkerBouquet.witnessInner) :=
      (isHomeomorph_paramsToKInner.continuous.tendsto
        ⟨KnasterDowkerBouquet.witnessParam, KnasterDowkerBouquet.witnessParam_ne_baseParam⟩).comp
        (tendsto_subtype_rng.mpr fanSeq_tendsto)
    exact ((PointAttachment.continuous_base _).comp
      (KnasterDowkerBouquet.isOpenEmbedding_petal d₀).continuous).tendsto _ |>.comp h1
  have hu_inj : Injective u := fun m n h ↦
    fanSeq_injective (congrArg Subtype.val (isHomeomorph_paramsToKInner.injective
      (KnasterDowkerBouquet.petal_injective d₀
        ((PointAttachment.isClosedEmbedding_base _).injective h))))
  have hKcomp : IsCompact (insert limPt (range u)) :=
    hu_tendsto.isCompact_insert_range
  have hKfin : (insert limPt (range u)).Finite := hac.finite_of_isCompact _ hKcomp
  exact (infinite_range_of_injective hu_inj) (hKfin.subset (subset_insert _ _))

theorem not_metacompactSpace : ¬MetacompactSpace AttachedKnasterOmegaOneTychonoffBouquet :=
  fun _ ↦ KnasterOmegaOneTychonoffBouquetClosures.not_metacompactSpace
    (PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet)).metacompactSpace

theorem secondCategory : ¬IsMeagre (univ : Set AttachedKnasterOmegaOneTychonoffBouquet) := by
  have : HasIsolatedPoint AttachedKnasterOmegaOneTychonoffBouquet :=
    ⟨PointAttachment.point _, PointAttachment.isOpen_point _⟩
  exact not_isMeagre_univ_of_hasIsolatedPoint

theorem semiregularSpace : SemiregularSpace AttachedKnasterOmegaOneTychonoffBouquet := by
  have : RegularSpace KnasterOmegaOneTychonoffBouquet := inferInstance
  have : SemiregularSpace KnasterOmegaOneTychonoffBouquet := inferInstance
  have hnotopen : ¬IsOpen ({KnasterDowkerBouquet.apex} : Set KnasterOmegaOneTychonoffBouquet) := by
    intro hopen
    obtain ⟨r, hr, hball⟩ := hopen.1 rfl
    have hcl : KnasterDowkerBouquet.kApex ∈
        closure (range (Subtype.val : KnasterDowkerBouquet.KInner → KnasterKuratowskiFan)) := by
      by_contra hnot
      have hopen1 : IsOpen
          ((closure (range (Subtype.val : KnasterDowkerBouquet.KInner → KnasterKuratowskiFan)))ᶜ \
            {KnasterDowkerBouquet.kBase}) :=
        isClosed_closure.isOpen_compl.sdiff isClosed_singleton
      have heq : ({KnasterDowkerBouquet.kApex} : Set KnasterKuratowskiFan) =
          (closure (range (Subtype.val : KnasterDowkerBouquet.KInner → KnasterKuratowskiFan)))ᶜ \
            {KnasterDowkerBouquet.kBase} := by
        ext z
        constructor
        · rintro rfl; exact ⟨hnot, KnasterDowkerBouquet.kBase_ne_kApex.symm⟩
        · rintro ⟨hz1, hz2⟩
          by_contra hza
          exact hz1 (subset_closure ⟨⟨z, hza, hz2⟩, rfl⟩)
      have hopen_a : IsOpen ({KnasterDowkerBouquet.kApex} : Set KnasterKuratowskiFan) :=
        heq ▸ hopen1
      have hpc : PreconnectedSpace KnasterKuratowskiFan :=
        KnasterKuratowskiFan.preconnectedSpace
      rcases preconnectedSpace_iff_clopen.mp hpc _ ⟨isClosed_singleton, hopen_a⟩ with
        he | hu
      · exact (Set.singleton_nonempty _).ne_empty he
      · have : KnasterDowkerBouquet.kBase ∈ ({KnasterDowkerBouquet.kApex} :
            Set KnasterKuratowskiFan) := hu ▸ mem_univ _
        exact KnasterDowkerBouquet.kBase_ne_kApex this
    obtain ⟨_, hzball, ⟨z, rfl⟩⟩ := mem_closure_iff.mp hcl
      (Metric.ball KnasterDowkerBouquet.kApex r) Metric.isOpen_ball (Metric.mem_ball_self hr)
    have hmem := hball (Sum.inl (Classical.arbitrary OmegaOne)) z (Metric.mem_ball.mp hzball)
    cases hmem
  exact pointAttachment_semiregularSpace hnotopen

theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace AttachedKnasterOmegaOneTychonoffBouquet := fun _ ↦
  bouquet_not_weaklyLocallyCompactSpace (D := OmegaOneSumTychonoffPlank)
    ((PointAttachment.isClosedEmbedding_base
      (KnasterDowkerBouquet.apex : KnasterOmegaOneTychonoffBouquet)).weaklyLocallyCompactSpace)

theorem coherentSpace : CoherentSpace AttachedKnasterOmegaOneTychonoffBouquet :=
  pointAttachment_coherentSpace _

end AttachedKnasterOmegaOneTychonoffBouquetClosures

/-! ### Part 5: `PuncturedFanUltrafilterAttachment` (2 spaces) -/

section UltrafilterCapHelpers

/-- Every compact subset of `UltrafilterCap K` has finite natural-number trace. -/
private theorem ultrafilterCap_finite_nat_preimage_of_isCompact {D : Type*} [TopologicalSpace D]
    {K : Set D} {C : Set (UltrafilterCap K)} (hC : IsCompact C) :
    (UltrafilterCap.natPt (K := K) ⁻¹' C).Finite := by
  classical
  by_contra hinf
  have : Infinite ↥(UltrafilterCap.natPt (K := K) ⁻¹' C) := Set.Infinite.to_subtype hinf
  let e : ℕ ↪ ↥(UltrafilterCap.natPt (K := K) ⁻¹' C) := Infinite.natEmbedding _
  let A₁ : Set ℕ := range fun k : ℕ ↦ (e (2 * k)).val
  let A₂ : Set ℕ := range fun k : ℕ ↦ (e (2 * k + 1)).val
  have hdisj : Disjoint A₁ A₂ := by
    rw [Set.disjoint_left]
    rintro _ ⟨k₁, rfl⟩ ⟨k₂, hEq⟩
    have := e.injective (Subtype.ext hEq)
    omega
  have hnotboth : ¬(A₁ ∈ hyperfilter ℕ ∧ A₂ ∈ hyperfilter ℕ) := by
    rintro ⟨h1, h2⟩
    obtain ⟨n, hn1, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem h1 h2)
    exact disjoint_left.mp hdisj hn1 hn2
  have hexB : ∃ B : Set ℕ, B.Infinite ∧ B ⊆ UltrafilterCap.natPt (K := K) ⁻¹' C ∧
      Bᶜ ∈ hyperfilter ℕ := by
    by_cases h1 : A₁ ∈ hyperfilter ℕ
    · have h2 : A₂ ∉ hyperfilter ℕ := fun h2 ↦ hnotboth ⟨h1, h2⟩
      refine ⟨A₂, infinite_range_of_injective (fun j k h ↦ by
        have := e.injective (Subtype.ext h); omega), ?_,
        Ultrafilter.compl_mem_iff_notMem.mpr h2⟩
      rintro _ ⟨k, rfl⟩; exact (e (2 * k + 1)).property
    · refine ⟨A₁, infinite_range_of_injective (fun j k h ↦ by
        have := e.injective (Subtype.ext h); omega), ?_,
        Ultrafilter.compl_mem_iff_notMem.mpr h1⟩
      rintro _ ⟨k, rfl⟩; exact (e (2 * k)).property
  obtain ⟨B, hBinf, hBC, hBc⟩ := hexB
  let W : B → Set (UltrafilterCap K) := fun b ↦
    {x : UltrafilterCap K | ∃ n ∈ B, n ≠ b.val ∧ x = UltrafilterCap.natPt (K := K) n}ᶜ
  have hWo : ∀ b : B, IsOpen (W b) := fun b ↦ by
    apply UltrafilterCap.isOpen_of_large
    · have heq : UltrafilterCap.basePt (K := K) ⁻¹' W b = univ := by
        ext d
        simp only [W, mem_preimage, mem_compl_iff, mem_ofPred_eq, mem_univ, iff_true]
        rintro ⟨n, -, -, hEq⟩
        exact Sum.inr_ne_inl hEq
      rw [heq]; exact isOpen_univ
    · apply mem_of_superset hBc
      intro n hn ⟨m, hmB, _, hEq⟩
      exact hn (by rw [Sum.inl.inj hEq]; exact hmB)
  have hWcov : C ⊆ ⋃ b : B, W b := by
    intro x _
    cases x with
    | inr d =>
      obtain ⟨b, hb⟩ := hBinf.nonempty
      refine mem_iUnion.mpr ⟨⟨b, hb⟩, ?_⟩
      rintro ⟨n, -, -, hEq⟩
      exact Sum.inr_ne_inl hEq
    | inl n =>
      by_cases hnB : n ∈ B
      · refine mem_iUnion.mpr ⟨⟨n, hnB⟩, ?_⟩
        rintro ⟨m, -, hmn, hEq⟩
        exact hmn (Sum.inl.inj hEq).symm
      · obtain ⟨b, hb⟩ := hBinf.nonempty
        refine mem_iUnion.mpr ⟨⟨b, hb⟩, ?_⟩
        rintro ⟨m, hmB, _, hEq⟩
        exact hnB (by rw [Sum.inl.inj hEq]; exact hmB)
  obtain ⟨t, ht⟩ := hC.elim_finite_subcover W hWo hWcov
  have hsub : B ⊆ Subtype.val '' (t : Set B) := by
    intro n hnB
    have hmem := ht (hBC hnB)
    rw [mem_iUnion₂] at hmem
    obtain ⟨b, hbt, hnb⟩ := hmem
    by_cases hnb' : n = b.val
    · exact ⟨b, hbt, hnb'.symm⟩
    · exact (hnb ⟨n, hnB, hnb', rfl⟩).elim
  exact hBinf ((t.finite_toSet.image Subtype.val).subset hsub)

/-- `UltrafilterCap K` has `KCSquare` whenever `D` is Hausdorff. -/
private theorem ultrafilterCap_kcSquare {D : Type*} [TopologicalSpace D] [T2Space D] {K : Set D} :
    KCSquare (UltrafilterCap K) := by
  refine ⟨⟨fun C hC ↦ ?_⟩⟩
  let F₁ : Set ℕ := UltrafilterCap.natPt (K := K) ⁻¹' (Prod.fst '' C)
  let F₂ : Set ℕ := UltrafilterCap.natPt (K := K) ⁻¹' (Prod.snd '' C)
  have hF₁ : F₁.Finite :=
    ultrafilterCap_finite_nat_preimage_of_isCompact (hC.image continuous_fst)
  have hF₂ : F₂.Finite :=
    ultrafilterCap_finite_nat_preimage_of_isCompact (hC.image continuous_snd)
  let B_set : Set (UltrafilterCap K) := range (UltrafilterCap.basePt (K := K))
  have hBcl : IsClosed B_set := UltrafilterCap.isClosedEmbedding_basePt.isClosed_range
  let C_BB : Set (UltrafilterCap K × UltrafilterCap K) := C ∩ (B_set ×ˢ B_set)
  let C_FF : Set (UltrafilterCap K × UltrafilterCap K) :=
    C ∩ ((UltrafilterCap.natPt '' F₁) ×ˢ (UltrafilterCap.natPt '' F₂))
  let C_FB (n : ℕ) : Set (UltrafilterCap K × UltrafilterCap K) :=
    C ∩ ({UltrafilterCap.natPt n} ×ˢ B_set)
  let C_BF (n : ℕ) : Set (UltrafilterCap K × UltrafilterCap K) :=
    C ∩ (B_set ×ˢ {UltrafilterCap.natPt n})
  have hdecomp : C = C_BB ∪ C_FF ∪ (⋃ n ∈ F₁, C_FB n) ∪ (⋃ n ∈ F₂, C_BF n) := by
    ext ⟨x, y⟩
    constructor
    · intro hxy
      cases x with
      | inl n =>
        have hn : n ∈ F₁ := ⟨(UltrafilterCap.natPt n, y), hxy, rfl⟩
        cases y with
        | inl m =>
          have hm : m ∈ F₂ := ⟨(UltrafilterCap.natPt n, UltrafilterCap.natPt m), hxy, rfl⟩
          exact Or.inl (Or.inl (Or.inr ⟨hxy, ⟨n, hn, rfl⟩, ⟨m, hm, rfl⟩⟩))
        | inr d =>
          exact Or.inl (Or.inr (mem_biUnion hn ⟨hxy, rfl, ⟨d, rfl⟩⟩))
      | inr d₁ =>
        cases y with
        | inl m =>
          have hm : m ∈ F₂ := ⟨(UltrafilterCap.basePt d₁, UltrafilterCap.natPt m), hxy, rfl⟩
          exact Or.inr (mem_biUnion hm ⟨hxy, ⟨d₁, rfl⟩, rfl⟩)
        | inr d₂ =>
          exact Or.inl (Or.inl (Or.inl ⟨hxy, ⟨d₁, rfl⟩, ⟨d₂, rfl⟩⟩))
    · rintro (((h | h) | h) | h)
      · exact h.1
      · exact h.1
      · obtain ⟨_, _, h'⟩ := mem_iUnion₂.mp h; exact h'.1
      · obtain ⟨_, _, h'⟩ := mem_iUnion₂.mp h; exact h'.1
  rw [hdecomp]
  have hcl_BB : IsClosed C_BB := by
    have hK : IsCompact C_BB := hC.inter_right (hBcl.prod hBcl)
    let f : D × D → UltrafilterCap K × UltrafilterCap K :=
      Prod.map UltrafilterCap.basePt UltrafilterCap.basePt
    have hf : IsClosedEmbedding f :=
      UltrafilterCap.isClosedEmbedding_basePt.prodMap UltrafilterCap.isClosedEmbedding_basePt
    have himg : f '' (f ⁻¹' C_BB) = C_BB := image_preimage_eq_iff.mpr fun p hp ↦ by
      obtain ⟨⟨d₁, hd₁⟩, ⟨d₂, hd₂⟩⟩ := hp.2
      exact ⟨(d₁, d₂), Prod.ext hd₁ hd₂⟩
    have hcomp : IsCompact (f ⁻¹' C_BB) :=
      hf.isEmbedding.isCompact_iff.mpr (by rw [himg]; exact hK)
    rw [← himg]
    exact hf.isClosedMap _ hcomp.isClosed
  have hcl_FF : IsClosed C_FF :=
    (((hF₁.image _).prod (hF₂.image _)).subset inter_subset_right).isClosed
  have hcl_FB : ∀ n, IsClosed (C_FB n) := fun n ↦ by
    have hK : IsCompact (C_FB n) := hC.inter_right (isClosed_singleton.prod hBcl)
    let f : D → UltrafilterCap K × UltrafilterCap K := fun d ↦
      (UltrafilterCap.natPt n, UltrafilterCap.basePt d)
    have hf : IsClosedEmbedding f := by
      have hEmb : IsEmbedding f :=
        (Function.LeftInverse.isEmbedding
          (show Function.LeftInverse Prod.snd (Prod.mk (UltrafilterCap.natPt (K := K) n)) from
            fun _ ↦ rfl) continuous_snd (continuous_const.prodMk continuous_id)).comp
          UltrafilterCap.isClosedEmbedding_basePt.isEmbedding
      refine ⟨hEmb, ?_⟩
      have hrange : range f = {UltrafilterCap.natPt (K := K) n} ×ˢ B_set := by
        ext ⟨x, y⟩
        simp only [f, mem_range, mem_prod, mem_singleton_iff, B_set, Prod.mk.injEq]
        constructor
        · rintro ⟨d, rfl, rfl⟩; exact ⟨rfl, d, rfl⟩
        · rintro ⟨rfl, d, rfl⟩; exact ⟨d, rfl, rfl⟩
      rw [hrange]
      exact isClosed_singleton.prod hBcl
    have himg : f '' (f ⁻¹' C_FB n) = C_FB n := image_preimage_eq_iff.mpr fun p hp ↦ by
      obtain ⟨hx, ⟨d, hy⟩⟩ := hp.2
      exact ⟨d, Prod.ext hx.symm hy⟩
    have hcomp : IsCompact (f ⁻¹' C_FB n) :=
      hf.isEmbedding.isCompact_iff.mpr (by rw [himg]; exact hK)
    rw [← himg]
    exact hf.isClosedMap _ hcomp.isClosed
  have hcl_BF : ∀ n, IsClosed (C_BF n) := fun n ↦ by
    have hK : IsCompact (C_BF n) := hC.inter_right (hBcl.prod isClosed_singleton)
    let f : D → UltrafilterCap K × UltrafilterCap K := fun d ↦
      (UltrafilterCap.basePt d, UltrafilterCap.natPt n)
    have hf : IsClosedEmbedding f := by
      have hEmb : IsEmbedding f :=
        (Function.LeftInverse.isEmbedding
          (show Function.LeftInverse Prod.fst
            (fun y : UltrafilterCap K ↦ (y, UltrafilterCap.natPt (K := K) n)) from
            fun _ ↦ rfl) continuous_fst (continuous_id.prodMk continuous_const)).comp
          UltrafilterCap.isClosedEmbedding_basePt.isEmbedding
      refine ⟨hEmb, ?_⟩
      have hrange : range f = B_set ×ˢ {UltrafilterCap.natPt (K := K) n} := by
        ext ⟨x, y⟩
        simp only [f, mem_range, mem_prod, mem_singleton_iff, B_set, Prod.mk.injEq]
        constructor
        · rintro ⟨d, rfl, rfl⟩; exact ⟨⟨d, rfl⟩, rfl⟩
        · rintro ⟨⟨d, rfl⟩, rfl⟩; exact ⟨d, rfl, rfl⟩
      rw [hrange]
      exact hBcl.prod isClosed_singleton
    have himg : f '' (f ⁻¹' C_BF n) = C_BF n := image_preimage_eq_iff.mpr fun p hp ↦ by
      obtain ⟨⟨d, hx⟩, hy⟩ := hp.2
      exact ⟨d, Prod.ext hx hy.symm⟩
    have hcomp : IsCompact (f ⁻¹' C_BF n) :=
      hf.isEmbedding.isCompact_iff.mpr (by rw [himg]; exact hK)
    rw [← himg]
    exact hf.isClosedMap _ hcomp.isClosed
  exact ((hcl_BB.union hcl_FF).union (hF₁.isClosed_biUnion fun n _ ↦ hcl_FB n)).union
    (hF₂.isClosed_biUnion fun n _ ↦ hcl_BF n)

/-- `UltrafilterCap K` is never semiregular. -/
private theorem ultrafilterCap_not_semiregularSpace {D : Type*} [TopologicalSpace D] [T1Space D]
    {K : Set D} : ¬SemiregularSpace (UltrafilterCap K) := by
  intro hsr
  have hopen : IsOpen ({UltrafilterCap.natPt (K := K) 1}ᶜ : Set (UltrafilterCap K)) :=
    isClosed_singleton.isOpen_compl
  obtain ⟨U, hUreg, h0U, hUsub⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open
    (show UltrafilterCap.natPt (K := K) 0 ∈ ({UltrafilterCap.natPt (K := K) 1}ᶜ) from
      fun h ↦ Nat.zero_ne_one (Sum.inl.inj h)) hopen
  have hUo : IsOpen U := by rw [← hUreg]; exact isOpen_interior
  let N : Set (UltrafilterCap K) := range (UltrafilterCap.natPt (K := K))
  have hNo : IsOpen N := by
    apply UltrafilterCap.isOpen_of_large
    · have : UltrafilterCap.basePt (K := K) ⁻¹' N = ∅ := by
        ext d
        simp only [N, mem_preimage, mem_range, mem_empty_iff_false, iff_false, not_exists]
        intro n hEq; exact Sum.inl_ne_inr hEq
      rw [this]; exact isOpen_empty
    · have : UltrafilterCap.natPt (K := K) ⁻¹' N = univ := by
        ext n; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨n, rfl⟩⟩
      rw [this]; exact Filter.univ_mem
  have hNsub : N ⊆ closure U := by
    rintro _ ⟨n, rfl⟩
    rw [mem_closure_iff]
    intro V hVo hnV
    obtain ⟨m, hmV, hmU⟩ := Ultrafilter.nonempty_of_mem
      (inter_mem ((UltrafilterCap.isOpen_iff.mp hVo).2 _ hnV trivial)
        ((UltrafilterCap.isOpen_iff.mp hUo).2 _ h0U trivial))
    exact ⟨UltrafilterCap.natPt m, hmV, hmU⟩
  have h1_int : UltrafilterCap.natPt (K := K) 1 ∈ interior (closure U) :=
    interior_maximal hNsub hNo ⟨1, rfl⟩
  rw [show interior (closure U) = U from hUreg] at h1_int
  exact hUsub h1_int rfl

/-- `UltrafilterCap K` has a countable dispersion set whenever `D` is totally disconnected. -/
private theorem ultrafilterCap_hasCountableDispersionSet {D : Type*} [TopologicalSpace D]
    [TotallyDisconnectedSpace D] {K : Set D} : HasCountableDispersionSet (UltrafilterCap K) where
  exists_set := by
    refine ⟨range (UltrafilterCap.natPt (K := K)), countable_range _, ?_⟩
    intro s hs hsc
    have hsub : s ⊆ range (UltrafilterCap.basePt (K := K)) := by
      intro x hx
      cases x with
      | inl n => exact (hs hx ⟨n, rfl⟩).elim
      | inr d => exact ⟨d, rfl⟩
    let e := UltrafilterCap.isClosedEmbedding_basePt (K := K)
    have hpre : IsPreconnected (UltrafilterCap.basePt (K := K) ⁻¹' s) := by
      have himg : UltrafilterCap.basePt (K := K) '' (UltrafilterCap.basePt (K := K) ⁻¹' s) = s :=
        image_preimage_eq_iff.mpr hsub
      exact e.isEmbedding.isInducing.isPreconnected_image.mp (by rw [himg]; exact hsc)
    have hss := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre
    intro a ha b hb
    obtain ⟨da, rfl⟩ := hsub ha
    obtain ⟨db, rfl⟩ := hsub hb
    exact congrArg UltrafilterCap.basePt (hss ha hb)

/-- `UltrafilterCap K` is never weakly locally compact. -/
private theorem ultrafilterCap_not_weaklyLocallyCompactSpace {D : Type*} [TopologicalSpace D]
    {K : Set D} : ¬WeaklyLocallyCompactSpace (UltrafilterCap K) := by
  intro hwlc
  obtain ⟨C, hCcomp, hCnhds⟩ := hwlc.exists_compact_mem_nhds (UltrafilterCap.natPt (K := K) 0)
  obtain ⟨U, hUC, hUo, h0U⟩ := mem_nhds_iff.mp hCnhds
  have hlarge : UltrafilterCap.natPt (K := K) ⁻¹' C ∈ hyperfilter ℕ :=
    mem_of_superset ((UltrafilterCap.isOpen_iff.mp hUo).2 _ h0U trivial) (preimage_mono hUC)
  have hfin : (UltrafilterCap.natPt (K := K) ⁻¹' C).Finite :=
    ultrafilterCap_finite_nat_preimage_of_isCompact hCcomp
  have hcompl : (UltrafilterCap.natPt (K := K) ⁻¹' C)ᶜ ∈ hyperfilter ℕ :=
    hyperfilter_le_cofinite hfin.compl_mem_cofinite
  obtain ⟨n, hn1, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem hlarge hcompl)
  exact hn2 hn1

/-- `FanCap R` is never pseudocompact (using `unboundedFanFn`, which vanishes on `fanMarks`). -/
private theorem fanCap_not_pseudocompactSpace {R : Type*} [TopologicalSpace R] :
    ¬PseudocompactSpace (UltrafilterCap.FanCap R) := by
  intro hp
  let g : KnasterKuratowski.params ⊕ R → ℝ := Sum.elim unboundedFanFn (fun _ ↦ 0)
  have hg_cont : Continuous g :=
    continuous_sum_dom.mpr ⟨continuous_unboundedFanFn, continuous_const⟩
  have hg_zero : ∀ d ∈ UltrafilterCap.marks UltrafilterCap.fanMarks R, g d = 0 := by
    rintro (q | r) hq
    · apply unboundedFanFn_eq_zero_of_dist_ge
      have h1 : (1 : ℝ) / 4 ≤ q.val.2 := hq
      have h2 : |q.val.2 - irrHeight| ≤ dist q.val missingFanPt := by
        rw [← Real.dist_eq, Prod.dist_eq]; exact le_max_right _ _
      rw [abs_of_pos (by linarith [irrHeight_lt])] at h2
      linarith [irrHeight_lt]
    · rfl
  let f : C(UltrafilterCap.FanCap R, ℝ) :=
    ⟨UltrafilterCap.extendZero g, UltrafilterCap.continuous_zeroExtension hg_cont hg_zero⟩
  obtain ⟨M, hM⟩ := (hp.bddAbove_and_bddBelow_range f).1
  obtain ⟨q, hq⟩ := unboundedFanFn_unbounded M
  exact not_le_of_gt hq (hM ⟨UltrafilterCap.basePt (Sum.inl q), rfl⟩)

/-- `FanCap R` is never sequentially discrete (as `KnasterKuratowski.params` embeds). -/
private theorem fanCap_not_sequentiallyDiscreteSpace {R : Type*} [TopologicalSpace R] :
    ¬SequentiallyDiscreteSpace (UltrafilterCap.FanCap R) := by
  intro hsd
  let f : KnasterKuratowski.params → UltrafilterCap.FanCap R :=
    UltrafilterCap.basePt ∘ Sum.inl
  have hf_cont : Continuous f :=
    UltrafilterCap.isClosedEmbedding_basePt.continuous.comp continuous_inl
  have ht : Tendsto (f ∘ fanSeq) atTop (𝓝 (f KnasterDowkerBouquet.witnessParam)) :=
    (hf_cont.tendsto _).comp fanSeq_tendsto
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hsd.eventually_eq_of_tendsto _ _ ht)
  have hEq : f (fanSeq N) = f (fanSeq (N + 1)) :=
    (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  exact Nat.ne_of_lt (Nat.lt_succ_self N)
    (fanSeq_injective (Sum.inl.inj (Sum.inr.inj hEq)))

/-- `FanCap R` is of second category: `{q : params | q.val.2 < 1 / 4}` embeds openly as a nonempty
open subset of the Baire space `KnasterKuratowski.params`. -/
private theorem fanCap_secondCategory {R : Type*} [TopologicalSpace R] :
    ¬IsMeagre (univ : Set (UltrafilterCap.FanCap R)) := by
  let U : Set KnasterKuratowski.params := {q | q.val.2 < (1 : ℝ) / 4}
  have hUo : IsOpen U := isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const
  let f : U → UltrafilterCap.FanCap R := fun q ↦ UltrafilterCap.basePt (Sum.inl q.val)
  have hf_open : IsOpenEmbedding f := by
    have hEmb : IsEmbedding f :=
      (UltrafilterCap.isClosedEmbedding_basePt.isEmbedding.comp IsEmbedding.inl).comp
        IsEmbedding.subtypeVal
    refine ⟨hEmb, ?_⟩
    rw [UltrafilterCap.isOpen_iff]
    refine ⟨?_, ?_⟩
    · have heq : UltrafilterCap.basePt ⁻¹' range f = Sum.inl '' U := by
        ext x
        cases x with
        | inl q =>
          simp only [mem_preimage, mem_range, mem_image, f, Sum.inl.injEq]
          constructor
          · rintro ⟨⟨q', hq'⟩, hEq⟩
            exact ⟨q', hq', Sum.inl.inj (Sum.inr.inj hEq)⟩
          · rintro ⟨q', hq', rfl⟩
            exact ⟨⟨q', hq'⟩, rfl⟩
        | inr r =>
          simp only [mem_preimage, mem_range, mem_image, f]
          constructor
          · rintro ⟨_, hEq⟩; exact (Sum.inl_ne_inr (Sum.inr.inj hEq)).elim
          · rintro ⟨_, _, hEq⟩; exact (Sum.inl_ne_inr hEq).elim
      rw [heq]
      exact IsOpenEmbedding.inl.isOpenMap U hUo
    · rintro _ ⟨⟨q, hqU⟩, rfl⟩ ha
      have hge : (1 : ℝ) / 4 ≤ q.val.2 := ha
      exact absurd hqU (not_lt.mpr hge)
  let U' : Set PuncturedKnasterKuratowskiFan := KnasterKuratowski.paramsHomeomorph ⁻¹' U
  have hU'o : IsOpen U' := hUo.preimage KnasterKuratowski.paramsHomeomorph.continuous
  have : BaireSpace PuncturedKnasterKuratowskiFan := PuncturedKnasterKuratowskiFan.baireSpace
  have : BaireSpace U' := hU'o.baireSpace
  have : Nonempty U' := ⟨⟨KnasterKuratowski.paramsHomeomorph.symm KnasterKuratowski.baseParam, by
    change (KnasterKuratowski.paramsHomeomorph
      (KnasterKuratowski.paramsHomeomorph.symm KnasterKuratowski.baseParam)).val.2 < 1 / 4
    rw [Homeomorph.apply_symm_apply]
    change (0 : ℝ) < 1 / 4; norm_num⟩⟩
  let eU : U' ≃ₜ U :=
    { toFun := fun z ↦ ⟨KnasterKuratowski.paramsHomeomorph z.val, z.property⟩
      invFun := fun q ↦ ⟨KnasterKuratowski.paramsHomeomorph.symm q.val, by
        simp only [U', mem_preimage, Homeomorph.apply_symm_apply]; exact q.property⟩
      left_inv := fun z ↦ Subtype.ext (KnasterKuratowski.paramsHomeomorph.symm_apply_apply _)
      right_inv := fun q ↦ Subtype.ext (KnasterKuratowski.paramsHomeomorph.apply_symm_apply _)
      continuous_toFun := continuous_induced_rng.mpr
        (KnasterKuratowski.paramsHomeomorph.continuous.comp continuous_subtypeVal)
      continuous_invFun := continuous_induced_rng.mpr
        (KnasterKuratowski.paramsHomeomorph.symm.continuous.comp continuous_subtypeVal) }
  exact not_isMeagre_of_isOpenEmbedding (hf_open.comp eU.isOpenEmbedding)
    not_isMeagre_of_baireSpace

/-- `UltrafilterCap K` is separable whenever `D` is separable. -/
private theorem ultrafilterCap_separableSpace {D : Type*} [TopologicalSpace D] [SeparableSpace D]
    {K : Set D} : SeparableSpace (UltrafilterCap K) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense D
  refine ⟨⟨range (UltrafilterCap.natPt (K := K)) ∪ UltrafilterCap.basePt '' S,
    (countable_range _).union (hSc.image _), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  cases x with
  | inl n => exact ⟨UltrafilterCap.natPt n, hxU, Or.inl ⟨n, rfl⟩⟩
  | inr d =>
    have hpre_o : IsOpen (UltrafilterCap.basePt (K := K) ⁻¹' U) :=
      (UltrafilterCap.isOpen_iff.mp hUo).1
    obtain ⟨s, hsS, hsU⟩ := hSd.exists_mem_open hpre_o ⟨d, hxU⟩
    exact ⟨UltrafilterCap.basePt s, hsU, Or.inr ⟨s, hsS, rfl⟩⟩

end UltrafilterCapHelpers

namespace UltrafilterFanPointClosures

theorem cardinality_c : #UltrafilterCap.fanPoint = 𝔠 := by
  change #(ℕ ⊕ (KnasterKuratowski.params ⊕ PUnit.{1})) = 𝔠
  have hp : #KnasterKuratowski.params = 𝔠 := by
    rw [← Cardinal.mk_congr KnasterKuratowski.paramsHomeomorph.toEquiv]
    exact FanCardinality.punctured
  simp only [Cardinal.mk_sum, Cardinal.mk_nat, Cardinal.mk_punit, Cardinal.lift_id, hp]
  rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum
      (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum),
    Cardinal.add_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum]

theorem separableSpace : SeparableSpace UltrafilterCap.fanPoint := by
  have : SeparableSpace KnasterKuratowski.params :=
    KnasterKuratowski.paramsHomeomorph.surjective.denseRange.separableSpace
      KnasterKuratowski.paramsHomeomorph.continuous
  have : SeparableSpace (KnasterKuratowski.params ⊕ PUnit.{1}) := inferInstance
  exact ultrafilterCap_separableSpace

theorem countablyTightSpace : CountablyTightSpace UltrafilterCap.fanPoint := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hcases : (∃ n : ℕ, x = UltrafilterCap.natPt n) ∨
      (∃ d : KnasterKuratowski.params ⊕ PUnit.{1}, x = UltrafilterCap.basePt d) := by
    cases x with
    | inl n => exact Or.inl ⟨n, rfl⟩
    | inr d => exact Or.inr ⟨d, rfl⟩
  rcases hcases with ⟨n, rfl⟩ | ⟨d, rfl⟩
  · -- `range natPt` is open and countable, so `A ∩ range natPt` is already countable!
    refine ⟨A ∩ range UltrafilterCap.natPt, inter_subset_left,
      (countable_range _).mono inter_subset_right, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hnU
    have hNo : IsOpen (range (UltrafilterCap.natPt (K := UltrafilterCap.marks
        UltrafilterCap.fanMarks PUnit.{1}))) := by
      apply UltrafilterCap.isOpen_of_large
      · have : UltrafilterCap.basePt ⁻¹' range (UltrafilterCap.natPt (K := UltrafilterCap.marks
            UltrafilterCap.fanMarks PUnit.{1})) = ∅ := by
          ext d
          simp only [mem_preimage, mem_range, mem_empty_iff_false, iff_false, not_exists]
          intro m hEq; exact Sum.inl_ne_inr hEq
        rw [this]; exact isOpen_empty
      · have : UltrafilterCap.natPt (K := UltrafilterCap.marks
            UltrafilterCap.fanMarks PUnit.{1}) ⁻¹' range UltrafilterCap.natPt = univ := by
          ext m; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨m, rfl⟩⟩
        rw [this]; exact Filter.univ_mem
    obtain ⟨y, ⟨hyU, hyN⟩, hyA⟩ := mem_closure_iff.mp hx _ (hUo.inter hNo) ⟨hnU, ⟨n, rfl⟩⟩
    exact ⟨y, hyU, hyA, hyN⟩
  · -- Split `A = (A ∩ range natPt) ∪ (A ∩ range basePt)`.
    by_cases h1 : UltrafilterCap.basePt d ∈ closure (A ∩ range UltrafilterCap.natPt)
    · exact ⟨A ∩ range UltrafilterCap.natPt, inter_subset_left,
        (countable_range _).mono inter_subset_right, h1⟩
    · have h2 : UltrafilterCap.basePt d ∈ closure (A ∩ range UltrafilterCap.basePt) := by
        have hunion : A = (A ∩ range UltrafilterCap.natPt) ∪ (A ∩ range UltrafilterCap.basePt) := by
          ext y
          constructor
          · intro hy
            cases y with
            | inl m => exact Or.inl ⟨hy, ⟨m, rfl⟩⟩
            | inr d' => exact Or.inr ⟨hy, ⟨d', rfl⟩⟩
          · rintro (⟨hy, _⟩ | ⟨hy, _⟩) <;> exact hy
        rw [hunion, closure_union] at hx
        exact hx.resolve_left h1
      have hpre : d ∈ closure (UltrafilterCap.basePt ⁻¹' A) := by
        let e := UltrafilterCap.isClosedEmbedding_basePt
          (K := UltrafilterCap.marks UltrafilterCap.fanMarks PUnit.{1})
        rw [e.isEmbedding.isInducing.closure_eq_preimage_closure_image]
        have heq : UltrafilterCap.basePt '' (UltrafilterCap.basePt ⁻¹' A) =
            A ∩ range UltrafilterCap.basePt := by
          ext y
          constructor
          · rintro ⟨d', hd', rfl⟩; exact ⟨hd', ⟨d', rfl⟩⟩
          · rintro ⟨hy, ⟨d', rfl⟩⟩; exact ⟨d', hy, rfl⟩
        rwa [heq]
      -- `KnasterKuratowski.params ⊕ PUnit` is first countable!
      have : FirstCountableTopology (KnasterKuratowski.params ⊕ PUnit.{1}) := inferInstance
      obtain ⟨V, hVbasis⟩ := Filter.exists_antitone_basis (𝓝 d)
      have hpick : ∀ n : ℕ, ∃ y ∈ V n, y ∈ UltrafilterCap.basePt ⁻¹' A := fun n ↦
        mem_closure_iff_nhds.mp hpre (V n) (hVbasis.mem n)
      choose y hyV hyA using hpick
      refine ⟨UltrafilterCap.basePt '' range y, ?_, (countable_range _).image _, ?_⟩
      · rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩; exact hyA n
      · rw [mem_closure_iff]
        intro U hUo hdU
        have hpreU : UltrafilterCap.basePt ⁻¹' U ∈ 𝓝 d :=
          (UltrafilterCap.isOpen_iff.mp hUo).1.mem_nhds hdU
        obtain ⟨n, -, hn⟩ := hVbasis.toHasBasis.mem_iff.mp hpreU
        exact ⟨UltrafilterCap.basePt (y n), hn (hyV n), ⟨y n, ⟨n, rfl⟩, rfl⟩⟩

theorem not_sequentialSpace : ¬SequentialSpace UltrafilterCap.fanPoint := by
  intro hseq
  -- The complement `{natPt 0}ᶜ` is sequentially closed (every sequence in `natPt '' ℕ` converging
  -- to `natPt 0` is eventually constant!) yet NOT closed (since `natPt 0` is not isolated).
  let S : Set UltrafilterCap.fanPoint := {UltrafilterCap.natPt 0}ᶜ
  have hS_seqClosed : IsSeqClosed S := by
    intro u x hu hx
    by_contra hxS
    have hx0 : x = UltrafilterCap.natPt 0 := of_not_not hxS
    subst hx0
    have hNo : IsOpen (range (UltrafilterCap.natPt (K := UltrafilterCap.marks
        UltrafilterCap.fanMarks PUnit.{1}))) := by
      apply UltrafilterCap.isOpen_of_large
      · have : UltrafilterCap.basePt ⁻¹' range (UltrafilterCap.natPt (K := UltrafilterCap.marks
            UltrafilterCap.fanMarks PUnit.{1})) = ∅ := by
          ext d
          simp only [mem_preimage, mem_range, mem_empty_iff_false, iff_false, not_exists]
          intro m hEq; exact Sum.inl_ne_inr hEq
        rw [this]; exact isOpen_empty
      · have : UltrafilterCap.natPt (K := UltrafilterCap.marks
            UltrafilterCap.fanMarks PUnit.{1}) ⁻¹' range UltrafilterCap.natPt = univ := by
          ext m; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨m, rfl⟩⟩
        rw [this]; exact Filter.univ_mem
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hx.eventually (hNo.mem_nhds ⟨0, rfl⟩))
    -- The shifted sequence `k ↦ u (k + N)` lies in `range natPt` and converges to `natPt 0`.
    have hshift : Tendsto (fun k ↦ u (k + N)) atTop (𝓝 (UltrafilterCap.natPt 0)) :=
      hx.comp (tendsto_add_atTop_nat N)
    have hKcomp : IsCompact (insert (UltrafilterCap.natPt 0) (range fun k ↦ u (k + N))) :=
      hshift.isCompact_insert_range
    have hfin : (UltrafilterCap.natPt ⁻¹'
        insert (UltrafilterCap.natPt 0) (range fun k ↦ u (k + N))).Finite :=
      ultrafilterCap_finite_nat_preimage_of_isCompact hKcomp
    have hFfin : (range fun k ↦ u (k + N)).Finite := by
      have hsub : (range fun k ↦ u (k + N)) ⊆ UltrafilterCap.natPt ''
          (UltrafilterCap.natPt ⁻¹'
            insert (UltrafilterCap.natPt 0) (range fun k ↦ u (k + N))) := by
        rintro _ ⟨k, rfl⟩
        obtain ⟨m, hm⟩ := hN (k + N) (Nat.le_add_left N k)
        exact ⟨m, Or.inr ⟨k, hm.symm⟩, hm⟩
      exact (hfin.image _).subset hsub
    have hFcl : IsClosed (range fun k ↦ u (k + N)) := hFfin.isClosed
    have h0not : UltrafilterCap.natPt 0 ∉ range fun k ↦ u (k + N) := by
      rintro ⟨k, hk⟩
      exact hu (k + N) hk
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hshift.eventually (hFcl.isOpen_compl.mem_nhds h0not))
    exact hk k le_rfl ⟨k, rfl⟩
  have hScl : IsClosed S := hS_seqClosed.isClosed
  have h0open : IsOpen ({UltrafilterCap.natPt 0} : Set UltrafilterCap.fanPoint) :=
    isClosed_compl_iff.mp hScl
  have hlarge : UltrafilterCap.natPt ⁻¹' ({UltrafilterCap.natPt 0} :
      Set UltrafilterCap.fanPoint) ∈ hyperfilter ℕ :=
    (UltrafilterCap.isOpen_iff.mp h0open).2 _ rfl trivial
  have hsub : UltrafilterCap.natPt ⁻¹' ({UltrafilterCap.natPt 0} :
      Set UltrafilterCap.fanPoint) = {0} := by
    ext n
    simp only [mem_preimage, mem_singleton_iff]
    exact ⟨fun h ↦ Sum.inl.inj h, fun h ↦ by rw [h]⟩
  rw [hsub] at hlarge
  have hcompl : ({0}ᶜ : Set ℕ) ∈ hyperfilter ℕ :=
    hyperfilter_le_cofinite (finite_singleton 0).compl_mem_cofinite
  obtain ⟨n, hn1, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem hlarge hcompl)
  exact hn2 hn1

theorem kcSquare : KCSquare UltrafilterCap.fanPoint := ultrafilterCap_kcSquare

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace UltrafilterCap.fanPoint :=
  fanCap_not_sequentiallyDiscreteSpace

theorem not_semiregularSpace : ¬SemiregularSpace UltrafilterCap.fanPoint :=
  ultrafilterCap_not_semiregularSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterCap.fanPoint :=
  ultrafilterCap_hasCountableDispersionSet

theorem not_pseudocompactSpace : ¬PseudocompactSpace UltrafilterCap.fanPoint :=
  fanCap_not_pseudocompactSpace

theorem lindelofSpace : LindelofSpace UltrafilterCap.fanPoint := by
  have hB : IsLindelof (range (UltrafilterCap.basePt (K := UltrafilterCap.marks
      UltrafilterCap.fanMarks PUnit.{1}))) :=
    isLindelof_range UltrafilterCap.isClosedEmbedding_basePt.continuous
  have hN : IsLindelof (range (UltrafilterCap.natPt (K := UltrafilterCap.marks
      UltrafilterCap.fanMarks PUnit.{1}))) :=
    (countable_range _).isLindelof
  have huniv : (univ : Set UltrafilterCap.fanPoint) =
      range UltrafilterCap.natPt ∪ range UltrafilterCap.basePt := by
    ext x
    cases x with
    | inl n => exact ⟨fun _ ↦ Or.inl ⟨n, rfl⟩, fun _ ↦ trivial⟩
    | inr d => exact ⟨fun _ ↦ Or.inr ⟨d, rfl⟩, fun _ ↦ trivial⟩
  rw [← isLindelof_univ_iff, huniv]
  exact hN.union hB

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UltrafilterCap.fanPoint := by
  intro hsc
  let f : PuncturedKnasterKuratowskiFan → UltrafilterCap.fanPoint :=
    UltrafilterCap.basePt ∘ Sum.inl ∘ KnasterKuratowski.paramsHomeomorph
  have hf : IsClosedEmbedding f :=
    (UltrafilterCap.isClosedEmbedding_basePt.comp IsClosedEmbedding.inl).comp
      KnasterKuratowski.paramsHomeomorph.isClosedEmbedding
  exact PuncturedKnasterKuratowskiFan.not_sigmaCompactSpace hf.sigmaCompactSpace

theorem secondCategory : ¬IsMeagre (univ : Set UltrafilterCap.fanPoint) :=
  fanCap_secondCategory

end UltrafilterFanPointClosures

namespace UltrafilterFanPowerClosures

private theorem aleph0_power_continuum : (ℵ₀ : Cardinal.{0}) ^ 𝔠 = 2 ^ 𝔠 := by
  apply le_antisymm
  · calc (ℵ₀ : Cardinal.{0}) ^ 𝔠 ≤ (2 ^ ℵ₀) ^ 𝔠 :=
        Cardinal.power_le_power_right (Cardinal.cantor ℵ₀).le
      _ = 2 ^ (ℵ₀ * 𝔠) := (Cardinal.power_mul (a := 2) (b := ℵ₀) (c := 𝔠)).symm
      _ = 2 ^ 𝔠 := by
        rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
          Cardinal.aleph0_ne_zero]
  · have h2 : (2 : Cardinal.{0}) ≤ ℵ₀ := by
      have h1 : (1 : Cardinal.{0}) + 1 ≤ ℵ₀ + ℵ₀ :=
        add_le_add Cardinal.one_le_aleph0 Cardinal.one_le_aleph0
      simpa only [one_add_one_eq_two, Cardinal.add_eq_self le_rfl] using h1
    exact Cardinal.power_le_power_right h2

theorem cardinality_le_two_pow_c : #UltrafilterCap.fanPower ≤ 2 ^ 𝔠 := by
  change #(ℕ ⊕ (KnasterKuratowski.params ⊕ NaturalsContinuumPower)) ≤ 2 ^ 𝔠
  have hp : #KnasterKuratowski.params = 𝔠 := by
    rw [← Cardinal.mk_congr KnasterKuratowski.paramsHomeomorph.toEquiv]
    exact FanCardinality.punctured
  have hpow : #NaturalsContinuumPower = 2 ^ 𝔠 := by
    change #(Set.Icc (0 : ℝ) 1 → ℕ) = 2 ^ 𝔠
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_Icc_real zero_lt_one,
      Cardinal.lift_id, Cardinal.lift_id]
    exact aleph0_power_continuum
  simp only [Cardinal.mk_sum, Cardinal.mk_nat, Cardinal.lift_id, hp, hpow]
  have h1 : ℵ₀ ≤ 2 ^ 𝔠 := Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  have h2 : 𝔠 ≤ 2 ^ 𝔠 := (Cardinal.cantor 𝔠).le
  have hinf : ℵ₀ ≤ (2 : Cardinal) ^ 𝔠 := h1
  have h23 : 𝔠 + 2 ^ 𝔠 ≤ 2 ^ 𝔠 :=
    (add_le_add h2 le_rfl).trans_eq (Cardinal.add_eq_self hinf)
  exact (add_le_add h1 h23).trans_eq (Cardinal.add_eq_self hinf)

theorem not_cardinality_c : ¬(#UltrafilterCap.fanPower = 𝔠) := by
  intro h
  have hpow : #NaturalsContinuumPower = 2 ^ 𝔠 := by
    change #(Set.Icc (0 : ℝ) 1 → ℕ) = 2 ^ 𝔠
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_Icc_real zero_lt_one,
      Cardinal.lift_id, Cardinal.lift_id]
    exact aleph0_power_continuum
  have hle : (2 : Cardinal) ^ 𝔠 ≤ 𝔠 := by
    calc (2 : Cardinal) ^ 𝔠 = #NaturalsContinuumPower := hpow.symm
      _ ≤ #UltrafilterCap.fanPower := Cardinal.mk_le_of_injective
          (UltrafilterCap.isClosedEmbedding_basePt.injective.comp Sum.inr_injective)
      _ = 𝔠 := h
  exact not_le_of_gt (Cardinal.cantor 𝔠) hle

theorem separableSpace : SeparableSpace UltrafilterCap.fanPower := by
  have : SeparableSpace KnasterKuratowski.params :=
    KnasterKuratowski.paramsHomeomorph.surjective.denseRange.separableSpace
      KnasterKuratowski.paramsHomeomorph.continuous
  have : SeparableSpace NaturalsContinuumPower := NaturalsContinuumPower.separableSpace
  have : SeparableSpace (KnasterKuratowski.params ⊕ NaturalsContinuumPower) := inferInstance
  exact ultrafilterCap_separableSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace UltrafilterCap.fanPower := by
  intro hct
  let f : NaturalsContinuumPower → UltrafilterCap.fanPower :=
    UltrafilterCap.basePt ∘ Sum.inr
  have hf : IsClosedEmbedding f :=
    UltrafilterCap.isClosedEmbedding_basePt.comp IsClosedEmbedding.inr
  have hct_pow : CountablyTightSpace NaturalsContinuumPower := by
    refine ⟨fun A p hp ↦ ?_⟩
    have hp' : f p ∈ closure (f '' A) := by
      rw [hf.isEmbedding.isInducing.closure_eq_preimage_closure_image] at hp
      exact hp
    obtain ⟨B, hBA, hBc, hBp⟩ := hct.out (f '' A) (f p) hp'
    refine ⟨f ⁻¹' B, (preimage_mono hBA).trans (preimage_image_eq A hf.injective).le,
      hBc.preimage hf.injective, ?_⟩
    rw [hf.isEmbedding.isInducing.closure_eq_preimage_closure_image,
      image_preimage_eq_of_subset (hBA.trans (image_subset_range f A))]
    exact hBp
  -- `0 : I → ℕ` lies in the closure of `A = {g : I → ℕ | {t | g t = 0}.Finite}`, yet any countable
  -- subset `B ⊆ A` has countable union of zero-sets, missing some `t₀ ∈ I`!
  let A : Set NaturalsContinuumPower := {g | {t | g t = 0}.Finite}
  let zeroFn : NaturalsContinuumPower := fun _ ↦ 0
  have h0cl : zeroFn ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo h0U
    obtain ⟨I, V, hV, hIU⟩ := isOpen_pi_iff.mp hUo zeroFn h0U
    classical
    let g : NaturalsContinuumPower := fun t ↦ if t ∈ I then 0 else 1
    refine ⟨g, hIU fun t ht ↦ ?_, ?_⟩
    · dsimp only [g]
      rw [ite_eq_left (Finset.mem_coe.mp ht)]
      exact (hV t ht).2
    · have hsub : {t | g t = 0} ⊆ (I : Set unitInterval) := by
        intro t ht
        by_contra hnot
        simp only [ite_eq_left_iff, one_ne_zero, imp_false, Decidable.not_not,
            SetLike.setOfPred_mem_eq, hnot, g] at ht
      exact I.finite_toSet.subset hsub
  obtain ⟨B, hBA, hBc, h0B⟩ := hct_pow.out A zeroFn h0cl
  have hunion_count : (⋃ g ∈ B, {t | g t = 0}).Countable :=
    hBc.biUnion fun g hg ↦ (hBA hg).countable
  have hnot_univ : (⋃ g ∈ B, {t | g t = 0}) ≠ univ := fun hEq ↦ by
    have hI_count : Countable unitInterval := Set.countable_univ_iff.mp (hEq ▸ hunion_count)
    have hI_card : #unitInterval = 𝔠 := Cardinal.mk_Icc_real zero_lt_one
    exact not_le_of_gt Cardinal.aleph0_lt_continuum
      (hI_card ▸ Cardinal.mk_le_aleph0_iff.mpr hI_count)
  obtain ⟨t₀, ht₀⟩ := nonempty_compl.mpr hnot_univ
  have hopen : IsOpen ({g : NaturalsContinuumPower | g t₀ = 0}) :=
    (isOpen_discrete {0}).preimage (continuous_apply t₀)
  obtain ⟨g, hg0, hgB⟩ := mem_closure_iff.mp h0B _ hopen rfl
  exact ht₀ (mem_biUnion hgB hg0)

theorem kcSquare : KCSquare UltrafilterCap.fanPower := ultrafilterCap_kcSquare

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace UltrafilterCap.fanPower :=
  fanCap_not_sequentiallyDiscreteSpace

theorem not_semiregularSpace : ¬SemiregularSpace UltrafilterCap.fanPower :=
  ultrafilterCap_not_semiregularSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterCap.fanPower :=
  ultrafilterCap_hasCountableDispersionSet

theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace UltrafilterCap.fanPower :=
  ultrafilterCap_not_weaklyLocallyCompactSpace

theorem not_pseudocompactSpace : ¬PseudocompactSpace UltrafilterCap.fanPower :=
  fanCap_not_pseudocompactSpace

theorem not_lindelofSpace : ¬LindelofSpace UltrafilterCap.fanPower := by
  intro hl
  let f : NaturalsContinuumPower → UltrafilterCap.fanPower :=
    UltrafilterCap.basePt ∘ Sum.inr
  have hf : IsClosedEmbedding f :=
    UltrafilterCap.isClosedEmbedding_basePt.comp IsClosedEmbedding.inr
  have hL : IsLindelof (range f) := hf.isClosed_range.isLindelof
  have hLN : LindelofSpace NaturalsContinuumPower :=
    isLindelof_univ_iff.mp (hf.isEmbedding.isLindelof_iff.mpr (by simpa only [image_univ] using hL))
  exact SwingleMillerMainClosures.not_lindelofSpace_naturalsContinuumPower hLN

theorem secondCategory : ¬IsMeagre (univ : Set UltrafilterCap.fanPower) :=
  fanCap_secondCategory

end UltrafilterFanPowerClosures

end TopologyByExample.DispersionFedorchukMainClosures
