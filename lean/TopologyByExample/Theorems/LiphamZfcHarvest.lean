/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubledBridgePoint
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Theorems.BridgeTreeLiphamProfiles
import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
import Mathlib.Tactic.TypeStar

/-!
# Lipham-space profile harvest: four additional ZFC families

Completes the remaining 19-property Lipham coordinates in ZFC for four distinct ZFC families:

1. `DoubledBridgePoint` (`paracompact ∧ ¬t2 ∧ ¬lindelof ∧ ¬separable`):
   not first-countable, not separable, not Lindelöf, not Baire, has a countable dispersion set,
   and not homogeneous.
2. `UltrafilterCantorChain` (`paracompact ∧ ¬t2 ∧ ¬compact ∧ sigma-compact ∧ separable`):
   σ-compact (hence Lindelöf), separable, not first-countable, not Baire, has a countable
   dispersion set, not homogeneous, and not countable dense homogeneous.
3. `UltrafilterRudinDowker` (`locally-connected ∧ ¬t2 ∧ separable ∧ ¬lindelof ∧ ¬homogeneous`):
   separable, not first-countable, not Lindelöf, not Baire, has a countable dispersion set,
   not homogeneous, and not countable dense homogeneous.
4. `UltrafilterDoubledRudinRationals` (`¬t2 ∧ ¬paracompact ∧ ¬locally-connected ∧ ¬separable`):
   not first-countable, not separable, not Lindelöf, not Baire, has a countable dispersion set,
   and not homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### Helper: `hyperfilter ℕ` is not countably generated -/

private theorem exists_hyperfilter_avoiding_seq {α : Type*} (U : ℕ → Set α) (hUanti : Antitone U)
    (nat : ℕ → α)
    (hmem : ∀ k, {n : ℕ | nat n ∈ U k} ∈ (hyperfilter ℕ : Filter ℕ)) :
    ∃ T : Set ℕ, T ∈ (hyperfilter ℕ : Filter ℕ) ∧
      ∀ k, ∃ n, n ≠ 0 ∧ n ∉ T ∧ nat n ∈ U k := by
  have hinf (k : ℕ) : {n : ℕ | nat n ∈ U k}.Infinite := by
    intro hfin
    have hcompl : ({n : ℕ | nat n ∈ U k}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr (by simpa using hfin))
    obtain ⟨n, hn1, hn2⟩ := Filter.nonempty_of_mem (Filter.inter_mem (hmem k) hcompl)
    exact hn2 hn1
  have h0 : ({n : ℕ | nat n ∈ U 0} \ {0}).Nonempty :=
    ((hinf 0).sdiff (finite_singleton 0)).nonempty
  let seq : (k : ℕ) → {n : ℕ // nat n ∈ U k ∧ n ≠ 0} := fun k ↦
    Nat.recOn (motive := fun m ↦ {n : ℕ // nat n ∈ U m ∧ n ≠ 0}) k
      ⟨h0.choose, h0.choose_spec.1, h0.choose_spec.2⟩
      (fun m prev ↦
        let h := ((hinf (m + 1)).sdiff (finite_Iic prev.val)).nonempty
        ⟨h.choose, h.choose_spec.1, by
          have : ¬ h.choose ≤ prev.val := h.choose_spec.2
          omega⟩)
  have hgt : ∀ k, (seq k).val < (seq (k + 1)).val := fun k ↦ by
    have hnot := (((hinf (k + 1)).sdiff (finite_Iic (seq k).val)).nonempty).choose_spec.2
    simp only [mem_Iic, not_le] at hnot
    exact hnot
  let a : ℕ → ℕ := fun k ↦ (seq k).val
  have haMono : StrictMono a := strictMono_nat_of_lt_succ hgt
  let A₀ : Set ℕ := range (fun k ↦ a (2 * k))
  let A₁ : Set ℕ := range (fun k ↦ a (2 * k + 1))
  have hdisj : Disjoint A₀ A₁ := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have := haMono.injective hj
    omega
  rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) A₀ with hA₀ | hA₀c
  · refine ⟨A₁ᶜ, Filter.mem_of_superset hA₀ (disjoint_left.mp hdisj), fun k ↦
      ⟨a (2 * k + 1), (seq (2 * k + 1)).property.2, fun h ↦ h ⟨k, rfl⟩,
        hUanti (by omega : k ≤ 2 * k + 1) (seq (2 * k + 1)).property.1⟩⟩
  · refine ⟨A₀ᶜ, hA₀c, fun k ↦
      ⟨a (2 * k), (seq (2 * k)).property.2, fun h ↦ h ⟨k, rfl⟩,
        hUanti (by omega : k ≤ 2 * k) (seq (2 * k)).property.1⟩⟩

/-! ### Part 1: `DoubledBridgePoint` -/

namespace DoubledBridgePoint

private theorem isOpen_range_original : IsOpen (range original) := by
  have h1 : original ⁻¹' range original = univ := by ext x; simp only [preimage_range, mem_univ]
  have h2 : other ⁻¹' range original = ({.base ()}ᶜ : Set BridgeProfiles.Point) := by
    ext x
    by_cases hx : x = .base ()
    · subst hx
      simp only [mem_preimage, other, ↓reduceIte, mem_range, mem_compl_iff, mem_singleton_iff,
        not_true_eq_false, iff_false]
      rintro ⟨_, h⟩; cases h
    · simp only [mem_preimage, other, hx, ↓reduceIte, mem_range, original.injEq, exists_eq,
        mem_compl_iff, mem_singleton_iff, not_false_eq_true]
  let : T1Space BridgeProfiles.Point := BridgeProfiles.Point.t2Space.t1Space
  exact ⟨h1 ▸ isOpen_univ, h2 ▸ isClosed_singleton.isOpen_compl⟩

private theorem isOpenEmbedding_original : IsOpenEmbedding original := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ⟨fun _ h ↦ h.1⟩
    (fun _ _ h ↦ original.inj h) ?_
  intro U hUo
  have h1 : original ⁻¹' (original '' U) = U := preimage_image_eq U (fun _ _ h ↦ original.inj h)
  have h2 : other ⁻¹' (original '' U) = U \ {.base ()} := by
    ext x
    by_cases hx : x = .base ()
    · subst hx
      simp only [mem_preimage, other, ↓reduceIte, mem_image, Set.mem_sdiff, mem_singleton_iff,
        not_true_eq_false, and_false, iff_false]
      rintro ⟨_, _, h⟩; cases h
    · simp only [mem_preimage, other, hx, ↓reduceIte, mem_image, original.injEq, exists_eq_right,
        Set.mem_sdiff, mem_singleton_iff, not_false_eq_true, and_true]
  let : T1Space BridgeProfiles.Point := BridgeProfiles.Point.t2Space.t1Space
  exact ⟨by rwa [h1], by rw [h2]; exact hUo.sdiff isClosed_singleton⟩

/-- `DoubledBridgePoint` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology DoubledBridgePoint := fun _ ↦
  BridgeProfiles.Point.not_firstCountableTopology
    (isOpenEmbedding_original.isEmbedding.firstCountableTopology)

/-- `DoubledBridgePoint` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace DoubledBridgePoint := by
  rintro ⟨⟨D, hDcnt, hDdense⟩⟩
  apply BridgeProfiles.Point.not_separableSpace
  refine ⟨⟨fold '' D, hDcnt.image fold, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨y, hyD, hyU⟩ := hDdense.exists_mem_open (hUo.preimage continuous_fold) ⟨original x, hxU⟩
  exact ⟨fold y, hyU, y, hyD, rfl⟩

/-- `DoubledBridgePoint` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace DoubledBridgePoint := fun _ ↦ by
  have hsurj : Function.Surjective fold := fun x ↦ ⟨original x, rfl⟩
  have h : IsLindelof (univ : Set BridgeProfiles.Point) := by
    rw [← hsurj.range_eq, ← image_univ]
    exact isLindelof_univ.image continuous_fold
  exact BridgeProfiles.Point.not_lindelofSpace ⟨h⟩

/-- `DoubledBridgePoint` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace DoubledBridgePoint := fun _ ↦
  BridgeProfiles.Point.not_baireSpace isOpenEmbedding_original.baireSpace

/-- `DoubledBridgePoint` has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet DoubledBridgePoint := by
  obtain ⟨D, hDcnt, hDtd⟩ := BridgeProfiles.Point.hasCountableDispersionSet
  let D' : Set DoubledBridgePoint := insert extra (original '' D)
  refine ⟨D', (hDcnt.image original).insert extra, ?_⟩
  intro S hSD hSconn
  have hfold_sub : fold '' S ⊆ Dᶜ := by
    rintro _ ⟨x, hxS, rfl⟩ hxD
    cases x with
    | extra => exact hSD hxS (Or.inl rfl)
    | original y => exact hSD hxS (Or.inr ⟨y, hxD, rfl⟩)
  have hss : (fold '' S).Subsingleton :=
    hDtd _ hfold_sub (hSconn.image fold continuous_fold.continuousOn)
  intro x hx y hy
  have hfeq : fold x = fold y := hss ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  cases x with
  | extra => exact (hSD hx (Or.inl rfl)).elim
  | original a =>
    cases y with
    | extra => exact (hSD hy (Or.inl rfl)).elim
    | original b => exact congrArg original hfeq

/-- `DoubledBridgePoint` is not homogeneous (the two base points cannot be separated by disjoint
open sets, whereas `original (.apex 0)` is separated from every other point). -/
theorem not_homogeneousSpace : ¬HomogeneousSpace DoubledBridgePoint := by
  intro hhom
  let : T2Space BridgeProfiles.Point := BridgeProfiles.Point.t2Space
  obtain ⟨e, he⟩ := hhom.out extra (original (.apex 0))
  have hne : e (original (.base ())) ≠ original (.apex 0) := by
    rw [← he]; exact e.injective.ne (by intro h; cases h)
  have hfold_ne : fold (e (original (.base ()))) ≠ .apex 0 := by
    cases h : e (original (.base ())) with
    | extra => intro hf; cases hf
    | original y =>
      intro hf
      change y = .apex 0 at hf
      exact hne (by rw [h, hf])
  obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ := t2_separation hfold_ne
  let f := fold ∘ e
  have hf : Continuous f := continuous_fold.comp e.continuous
  have hU' : IsOpen (f ⁻¹' U) := hUo.preimage hf
  have hV' : IsOpen (f ⁻¹' V) := hVo.preimage hf
  have hxV : extra ∈ f ⁻¹' V := by simpa [f, he, fold] using h2
  have hyU : original (.base ()) ∈ f ⁻¹' U := h1
  -- Pull back to `BridgeProfiles.Point` via `other` and `original`: both contain `.base ()`!
  have hbase_in : (.base () : BridgeProfiles.Point) ∈
      (other ⁻¹' (f ⁻¹' V)) ∩ (original ⁻¹' (f ⁻¹' U)) := ⟨by simpa [other] using hxV, hyU⟩
  have hopen_inter : IsOpen ((other ⁻¹' (f ⁻¹' V)) ∩ (original ⁻¹' (f ⁻¹' U))) :=
    hV'.2.inter hU'.1
  -- `.base ()` is not isolated in `BridgeProfiles.Point` (since `BridgeProfiles.Point` is connected
  -- and nontrivial), so there exists `z ≠ .base ()` in the intersection!
  have hnot_iso : ¬IsOpen ({.base ()} : Set BridgeProfiles.Point) := by
    intro hiso
    let : PreconnectedSpace BridgeProfiles.Point :=
      BridgeProfiles.Point.biconnectedSpace.toPreconnectedSpace
    let : T1Space BridgeProfiles.Point := BridgeProfiles.Point.t2Space.t1Space
    have hcl : IsClopen ({.base ()} : Set BridgeProfiles.Point) := ⟨isClosed_singleton, hiso⟩
    have huniv := hcl.eq_univ (singleton_nonempty _)
    have hmem : (.apex 0 : BridgeProfiles.Point) ∈ ({.base ()} : Set BridgeProfiles.Point) :=
      huniv ▸ mem_univ _
    cases hmem
  have hex : ∃ z ∈ (other ⁻¹' (f ⁻¹' V)) ∩ (original ⁻¹' (f ⁻¹' U)), z ≠ .base () := by
    by_contra hall
    push Not at hall
    apply hnot_iso
    have heq : (other ⁻¹' (f ⁻¹' V)) ∩ (original ⁻¹' (f ⁻¹' U)) = {.base ()} := by
      ext z; exact ⟨fun hz ↦ hall z hz, fun hz ↦ hz ▸ hbase_in⟩
    exact heq ▸ hopen_inter
  obtain ⟨z, ⟨hzV, hzU⟩, hzne⟩ := hex
  have hoth : other z = original z := by simp only [other, hzne, ↓reduceIte]
  exact disjoint_left.mp hdisj hzU (hoth ▸ hzV)

end DoubledBridgePoint

/-! ### Part 2: `UltrafilterCantorChain` -/

namespace UltrafilterCantorChain

/-- `UltrafilterCantorChain` is σ-compact (covered by `{infty} ∪ range nat` and the layers). -/
theorem sigmaCompactSpace : SigmaCompactSpace UltrafilterCantorChain := by
  let K : ℕ → Set UltrafilterCantorChain
    | 0 => insert infty (range nat)
    | m + 1 => range (layer m)
  refine ⟨⟨K, fun n ↦ ?_, ?_⟩⟩
  · cases n with
    | zero =>
      rw [isCompact_iff_finite_subcover]
      intro ι U hUo hcov
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert infty _))
      have hcof : ({k : ℕ | nat k ∉ U i₀}).Finite := (hUo i₀).2.1 hi₀
      have hfin : (nat '' {k : ℕ | nat k ∉ U i₀}).Finite := hcof.image nat
      have hsub : nat '' {k : ℕ | nat k ∉ U i₀} ⊆ ⋃ i, U i := by
        rintro _ ⟨k, _, rfl⟩; exact hcov (Or.inr ⟨k, rfl⟩)
      obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo hsub
      classical
      refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
      rcases hx with rfl | ⟨k, rfl⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      · by_cases hk : nat k ∈ U i₀
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hk⟩
        · obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.mp (ht ⟨k, hk, rfl⟩)
          exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hmem⟩
    | succ m =>
      exact isCompact_range (continuous_layer m)
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    cases x with
    | infty => exact ⟨0, Or.inl rfl⟩
    | nat k => exact ⟨0, Or.inr ⟨k, rfl⟩⟩
    | layer m c => exact ⟨m + 1, c, rfl⟩

/-- `UltrafilterCantorChain` is separable. -/
theorem separableSpace : SeparableSpace UltrafilterCantorChain := by
  obtain ⟨Q, hQcnt, hQdense⟩ := TopologicalSpace.exists_countable_dense (ℕ → Bool)
  let D : Set UltrafilterCantorChain := range nat ∪ ⋃ m : ℕ, layer m '' Q
  refine ⟨⟨D, (countable_range nat).union (countable_iUnion fun m ↦ hQcnt.image (layer m)), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  cases x with
  | nat k => exact ⟨nat k, hxU, Or.inl ⟨k, rfl⟩⟩
  | infty =>
    have hcof : ({k : ℕ | nat k ∉ U}).Finite := hUo.2.1 hxU
    obtain ⟨k, hk⟩ := hcof.infinite_compl.nonempty
    exact ⟨nat k, by simpa using hk, Or.inl ⟨k, rfl⟩⟩
  | layer m c =>
    obtain ⟨q, hqQ, hqU⟩ := hQdense.exists_mem_open (hUo.2.2.1 m) ⟨c, hxU⟩
    exact ⟨layer m q, hqU, Or.inr (mem_iUnion.mpr ⟨m, q, hqQ, rfl⟩)⟩

/-- `UltrafilterCantorChain` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology UltrafilterCantorChain := by
  intro hfc
  obtain ⟨U, hUbasis⟩ := exists_antitone_basis (𝓝 (nat 0))
  have hmem (k : ℕ) : {n : ℕ | nat n ∈ U k} ∈ (hyperfilter ℕ : Filter ℕ) := by
    obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.mp (hUbasis.mem k)
    exact Filter.mem_of_superset (hVo.1 ⟨0, h0V⟩) fun n hn ↦ hVU hn
  obtain ⟨T, hTmem, hTmiss⟩ :=
    exists_hyperfilter_avoiding_seq U hUbasis.antitone nat hmem
  let W : Set UltrafilterCantorChain := nat '' (T ∪ {0})
  have hWo : IsOpen W := by
    rw [isOpen_iff]
    refine ⟨fun _ ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ ?_,
      (fun _ ⟨_, _, h⟩ ↦ by cases h), (fun _ _ ⟨_, _, h⟩ ↦ by cases h)⟩
    · have : {k : ℕ | nat k ∈ W} = T ∪ {0} := by ext k; simp only [union_singleton,
        image_insert_eq, mem_insert_iff, nat.injEq, mem_image, exists_eq_right, mem_ofPred_eq, W]
      rw [this]; exact Filter.mem_of_superset hTmem subset_union_left
    · have : {c : ℕ → Bool | layer m c ∈ W} = ∅ := by ext c; simp only [union_singleton,
        image_insert_eq, mem_insert_iff, reduceCtorEq, mem_image, and_false, exists_const, or_self,
        ofPred_false, mem_empty_iff_false, W]
      rw [this]; exact isOpen_empty
  obtain ⟨k, hksub⟩ := hUbasis.mem_iff.mp (hWo.mem_nhds ⟨0, Or.inr rfl, rfl⟩)
  obtain ⟨n, hn0, hnT, hnU⟩ := hTmiss k
  rcases hksub hnU with ⟨m, hmT | hm0, hmeq⟩
  · exact hnT (nat.inj hmeq ▸ hmT)
  · exact hn0 (nat.inj hmeq ▸ hm0)

/-- `UltrafilterCantorChain` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace UltrafilterCantorChain := by
  intro hb
  have hopen (m : ℕ) : IsOpen ({nat m}ᶜ : Set UltrafilterCantorChain) :=
    isClosed_singleton.isOpen_compl
  have hdense (m : ℕ) : Dense ({nat m}ᶜ : Set UltrafilterCantorChain) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_cases hx : x = nat m
    · subst hx
      have hUmem := hUo.1 ⟨m, hxU⟩
      have hne : ({m}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
      obtain ⟨k, hkU, hkm⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
      exact ⟨nat k, hkU, fun h ↦ hkm (nat.inj h)⟩
    · exact ⟨x, hxU, hx⟩
  have hbd := hb.baire_property (fun m : ℕ ↦ ({nat m}ᶜ : Set UltrafilterCantorChain)) hopen hdense
  obtain ⟨x, hxinter, hxnat⟩ := hbd.exists_mem_open isOpen_natRange ⟨nat 0, 0, rfl⟩
  obtain ⟨m, rfl⟩ := hxnat
  exact (mem_iInter.mp hxinter m) rfl

private theorem isOpen_layer0_punctured (c₀ : ℕ → Bool) :
    IsOpen (range (layer 0) ∪ range nat ∪ layer 1 '' ({c₀}ᶜ : Set (ℕ → Bool))) := by
  let U' : Set UltrafilterCantorChain :=
    range (layer 0) ∪ range nat ∪ layer 1 '' ({c₀}ᶜ : Set (ℕ → Bool))
  rw [isOpen_iff]
  refine ⟨fun _ ↦ ?_, fun hinf ↦ ?_, fun m' ↦ ?_, fun c' _ ↦ ?_, fun _ _ hc' ↦ ?_⟩
  · have : {j : ℕ | nat j ∈ U'} = univ := by ext j; simp only [mem_union, mem_range, reduceCtorEq,
      exists_const, nat.injEq, exists_eq, or_true, mem_image, mem_compl_iff, mem_singleton_iff,
      and_false, or_false, ofPred_true, mem_univ, U']
    rw [this]; exact Filter.univ_mem
  · rcases hinf with (⟨_, h⟩ | ⟨_, h⟩) | ⟨_, _, h⟩ <;> cases h
  · cases m' with
    | zero =>
      have : {c' : ℕ → Bool | layer 0 c' ∈ U'} = univ := by ext c'; simp only [mem_union,
          mem_range, layer.injEq, true_and, exists_eq, reduceCtorEq, exists_const, or_false,
          mem_image, mem_compl_iff, mem_singleton_iff, one_ne_zero, false_and, and_false,
          ofPred_true, mem_univ, U']
      rw [this]; exact isOpen_univ
    | succ m'' =>
      cases m'' with
      | zero =>
        have : {c' : ℕ → Bool | layer 1 c' ∈ U'} = {c₀}ᶜ := by
          ext c'
          simp only [mem_ofPred_eq, U', mem_union, mem_range, mem_image, mem_compl_iff,
            mem_singleton_iff]
          constructor
          · rintro ((⟨_, h⟩ | ⟨_, h⟩) | ⟨c'', hc'', h⟩)
            · cases h
            · cases h
            · exact (layer.inj h).2 ▸ hc''
          · intro hne; exact Or.inr ⟨c', hne, rfl⟩
        rw [this]; exact isClosed_singleton.isOpen_compl
      | succ m''' =>
        have : {c' : ℕ → Bool | layer (m''' + 2) c' ∈ U'} = ∅ := by
          ext c'; simp only [mem_ofPred_eq, U', mem_union, mem_range, mem_image,
            mem_empty_iff_false, iff_false]
          rintro ((⟨_, h⟩ | ⟨_, h⟩) | ⟨_, _, h⟩) <;> cases h
        rw [this]; exact isOpen_empty
  · refine ⟨?_, ?_⟩
    · have : {j : ℕ | nat j ∈ U'} = univ := by ext j; simp only [mem_union, mem_range,
        reduceCtorEq, exists_const, nat.injEq, exists_eq, or_true, mem_image, mem_compl_iff,
        mem_singleton_iff, and_false, or_false, ofPred_true, mem_univ, U']
      rw [this]; exact Filter.univ_mem
    · rcases eq_or_ne c' c₀ with rfl | hcc
      · exact ⟨univ, isOpen_univ, trivial, fun c'' _ hne ↦ Or.inr ⟨c'', hne, rfl⟩⟩
      · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc,
          fun c'' hc'' _ ↦ Or.inr ⟨c'', hc'', rfl⟩⟩
  · rcases hc' with (⟨_, h⟩ | ⟨_, h⟩) | ⟨_, _, h⟩ <;> cases h

private theorem isOpen_evenLayer_punctured (k' : ℕ) (c₀ : ℕ → Bool) :
    IsOpen (range (layer (2 * k' + 2)) ∪
      layer (2 * k' + 1) '' ({c₀}ᶜ : Set (ℕ → Bool)) ∪
      layer (2 * k' + 3) '' ({c₀}ᶜ : Set (ℕ → Bool))) := by
  let U' : Set UltrafilterCantorChain :=
    range (layer (2 * k' + 2)) ∪
    layer (2 * k' + 1) '' ({c₀}ᶜ : Set (ℕ → Bool)) ∪
    layer (2 * k' + 3) '' ({c₀}ᶜ : Set (ℕ → Bool))
  rw [isOpen_iff]
  refine ⟨(fun ⟨_, h⟩ ↦ by rcases h with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩ <;> cases h),
    (fun h ↦ by rcases h with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩ <;> cases h),
    fun m' ↦ ?_,
    (fun _ h ↦ by
      rcases h with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩
      · cases h
      · cases h
      · cases h),
    fun n' c' hc' ↦ ?_⟩
  · by_cases hm2 : m' = 2 * k' + 2
    · subst hm2
      have : {c' : ℕ → Bool | layer (2 * k' + 2) c' ∈ U'} = univ := by ext c'; simp only [
          mem_union, mem_range, layer.injEq, Nat.add_left_cancel_iff, true_and, exists_eq,
          mem_image, mem_compl_iff, mem_singleton_iff, OfNat.one_ne_ofNat, false_and, and_false,
          exists_const, or_false, Nat.succ_ne_self, ofPred_true, mem_univ, U']
      rw [this]; exact isOpen_univ
    · by_cases hm1 : m' = 2 * k' + 1
      · subst hm1
        have : {c' : ℕ → Bool | layer (2 * k' + 1) c' ∈ U'} = {c₀}ᶜ := by
          ext c'
          simp only [mem_ofPred_eq, U', mem_union, mem_range, mem_image, mem_compl_iff,
            mem_singleton_iff]
          constructor
          · rintro ((⟨_, h⟩ | ⟨c'', hc'', h⟩) | ⟨_, _, h⟩)
            · have := (layer.inj h).1; omega
            · exact (layer.inj h).2 ▸ hc''
            · have := (layer.inj h).1; omega
          · intro hne; exact Or.inl (Or.inr ⟨c', hne, rfl⟩)
        rw [this]; exact isClosed_singleton.isOpen_compl
      · by_cases hm3 : m' = 2 * k' + 3
        · subst hm3
          have : {c' : ℕ → Bool | layer (2 * k' + 3) c' ∈ U'} = {c₀}ᶜ := by
            ext c'
            simp only [mem_ofPred_eq, U', mem_union, mem_range, mem_image, mem_compl_iff,
              mem_singleton_iff]
            constructor
            · rintro ((⟨_, h⟩ | ⟨_, _, h⟩) | ⟨c'', hc'', h⟩)
              · have := (layer.inj h).1; omega
              · have := (layer.inj h).1; omega
              · exact (layer.inj h).2 ▸ hc''
            · intro hne; exact Or.inr ⟨c', hne, rfl⟩
          rw [this]; exact isClosed_singleton.isOpen_compl
        · have : {c' : ℕ → Bool | layer m' c' ∈ U'} = ∅ := by
            ext c'; simp only [mem_ofPred_eq, U', mem_union, mem_range, mem_image,
              mem_empty_iff_false, iff_false]
            rintro ((⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩)
            · exact hm2 (layer.inj h).1.symm
            · exact hm1 (layer.inj h).1.symm
            · exact hm3 (layer.inj h).1.symm
          rw [this]; exact isOpen_empty
  · have hn' : n' = k' := by
      rcases hc' with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
      · have := (layer.inj h).1; omega
    subst hn'
    rcases eq_or_ne c' c₀ with rfl | hcc
    · exact ⟨univ, isOpen_univ, trivial, fun c'' _ hne ↦
        ⟨Or.inl (Or.inr ⟨c'', hne, rfl⟩), Or.inr ⟨c'', hne, rfl⟩⟩⟩
    · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, fun c'' hc'' _ ↦
        ⟨Or.inl (Or.inr ⟨c'', hc'', rfl⟩), Or.inr ⟨c'', hc'', rfl⟩⟩⟩

/-- `UltrafilterCantorChain` has a countable dispersion set (`insert infty (range nat)`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterCantorChain := by
  classical
  let D : Set UltrafilterCantorChain := insert infty (range nat)
  refine ⟨D, (countable_range nat).insert infty, ?_⟩
  intro S hSD hSconn
  let proj : (Dᶜ : Set UltrafilterCantorChain) → (ℕ → Bool) := fun x ↦
    match hx : x.val with
    | .layer _ c => c
    | .infty => absurd (Or.inl hx) x.property
    | .nat n => absurd (Or.inr ⟨n, hx.symm⟩) x.property
  have hproj : Continuous proj := by
    rw [continuous_def]
    intro W hWo
    let U : Set UltrafilterCantorChain := range nat ∪ ⋃ m : ℕ, layer m '' W
    have hUo : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨fun _ ↦ ?_, fun hinf ↦ ?_, fun m ↦ ?_, fun c hc ↦ ?_, fun n c hc ↦ ?_⟩
      · have : {k : ℕ | nat k ∈ U} = univ := by ext k; simp only [mem_union, mem_range, nat.injEq,
          exists_eq, mem_iUnion, mem_image, reduceCtorEq, and_false, exists_const, or_false,
          ofPred_true, mem_univ, U]
        rw [this]; exact Filter.univ_mem
      · rcases hinf with ⟨_, h⟩ | h
        · cases h
        · obtain ⟨_, ⟨m, rfl⟩, _, _, h⟩ := h; cases h
      · have : {c : ℕ → Bool | layer m c ∈ U} = W := by
          ext c
          simp only [mem_ofPred_eq, U, mem_union, mem_range, mem_iUnion, mem_image]
          constructor
          · rintro (⟨_, h⟩ | ⟨m', c', hc', h⟩)
            · cases h
            · exact (layer.inj h).2 ▸ hc'
          · intro hc; exact Or.inr ⟨m, c, hc, rfl⟩
        rwa [this]
      · have hcW : c ∈ W := by
          rcases hc with ⟨_, h⟩ | h
          · cases h
          · obtain ⟨_, ⟨_, rfl⟩, c', hc', h⟩ := h; exact (layer.inj h).2 ▸ hc'
        refine ⟨?_, W, hWo, hcW, fun c' hc' _ ↦ Or.inr (mem_iUnion.mpr ⟨1, c', hc', rfl⟩)⟩
        have : {k : ℕ | nat k ∈ U} = univ := by ext k; simp only [mem_union, mem_range, nat.injEq,
            exists_eq, mem_iUnion, mem_image, reduceCtorEq, and_false, exists_const, or_false,
            ofPred_true, mem_univ, U]
        rw [this]; exact Filter.univ_mem
      · have hcW : c ∈ W := by
          rcases hc with ⟨_, h⟩ | h
          · cases h
          · obtain ⟨_, ⟨_, rfl⟩, c', hc', h⟩ := h; exact (layer.inj h).2 ▸ hc'
        exact ⟨W, hWo, hcW, fun c' hc' _ ↦
          ⟨Or.inr (mem_iUnion.mpr ⟨2 * n + 1, c', hc', rfl⟩),
           Or.inr (mem_iUnion.mpr ⟨2 * n + 3, c', hc', rfl⟩)⟩⟩
    have hpre : proj ⁻¹' W = Subtype.val ⁻¹' U := by
      ext ⟨x, hx⟩
      cases x with
      | infty => exact (hx (Or.inl rfl)).elim
      | nat n => exact (hx (Or.inr ⟨n, rfl⟩)).elim
      | layer m c =>
        simp only [mem_preimage, proj, U, mem_union, mem_range, mem_iUnion, mem_image]
        constructor
        · intro hc; exact Or.inr ⟨m, c, hc, rfl⟩
        · rintro (⟨_, h⟩ | ⟨_, c', hc', h⟩)
          · cases h
          · exact (layer.inj h).2 ▸ hc'
    rw [hpre]; exact hUo.preimage continuous_subtypeVal
  have hSsub : IsPreconnected (Subtype.val ⁻¹' S : Set (Dᶜ : Set UltrafilterCantorChain)) := by
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image,
      Subtype.image_preimage_coe, inter_eq_right.mpr hSD]
    exact hSconn
  intro x hx y hy
  have hpeq : ∀ z (hz : z ∈ S), proj ⟨z, hSD hz⟩ = proj ⟨x, hSD hx⟩ := fun z hz ↦
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hSsub.image proj hproj.continuousOn) ⟨⟨z, hSD hz⟩, hz, rfl⟩ ⟨⟨x, hSD hx⟩, hx, rfl⟩
  let c₀ : ℕ → Bool := proj ⟨x, hSD hx⟩
  -- Every point of `S` has the form `layer m c₀`; moreover each `layer m c₀` is isolated in `S`!
  have hiso (z : UltrafilterCantorChain) (hz : z ∈ S) :
      ∃ U : Set UltrafilterCantorChain, IsOpen U ∧ U ∩ S = {z} := by
    cases hzv : z with
    | infty => exact (hSD hz (Or.inl hzv)).elim
    | nat n => exact (hSD hz (Or.inr ⟨n, hzv.symm⟩)).elim
    | layer m c =>
      subst hzv
      have hceq : c = c₀ := by
        have hp := hpeq (layer m c) hz
        have h1 : proj ⟨layer m c, hSD hz⟩ = c := rfl
        exact h1.symm.trans hp
      subst hceq
      rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · cases k with
        | zero =>
          refine ⟨range (layer 0) ∪ range nat ∪ layer 1 '' ({c₀}ᶜ : Set (ℕ → Bool)),
            isOpen_layer0_punctured c₀, ?_⟩
          ext w
          simp only [mem_inter_iff, mem_singleton_iff]
          constructor
          · rintro ⟨hwU', hwS⟩
            have hpw := hpeq w hwS
            rcases hwU' with (⟨c', rfl⟩ | ⟨_, rfl⟩) | ⟨c', hc', rfl⟩
            · have hc'0 : c' = c₀ := by
                have h1 : proj ⟨layer 0 c', hSD hwS⟩ = c' := rfl
                exact h1.symm.trans hpw
              exact congrArg (layer 0) hc'0
            · exact (hSD hwS (Or.inr ⟨_, rfl⟩)).elim
            · have hc'0 : c' = c₀ := by
                have h1 : proj ⟨layer 1 c', hSD hwS⟩ = c' := rfl
                exact h1.symm.trans hpw
              exact (hc' hc'0).elim
          · rintro rfl; exact ⟨Or.inl (Or.inl ⟨c₀, rfl⟩), hz⟩
        | succ k' =>
          have h2k : k' + 1 + (k' + 1) = 2 * k' + 2 := by omega
          have hz' : layer (2 * k' + 2) c₀ ∈ S := h2k ▸ hz
          refine ⟨range (layer (2 * k' + 2)) ∪
              layer (2 * k' + 1) '' ({c₀}ᶜ : Set (ℕ → Bool)) ∪
              layer (2 * k' + 3) '' ({c₀}ᶜ : Set (ℕ → Bool)),
            isOpen_evenLayer_punctured k' c₀, ?_⟩
          ext w
          simp only [mem_inter_iff, mem_singleton_iff]
          constructor
          · rintro ⟨hwU', hwS⟩
            have hpw := hpeq w hwS
            rcases hwU' with (⟨c', rfl⟩ | ⟨c', hc', rfl⟩) | ⟨c', hc', rfl⟩
            · have hc'0 : c' = c₀ := by
                have h1 : proj ⟨layer (2 * k' + 2) c', hSD hwS⟩ = c' := rfl
                exact h1.symm.trans hpw
              rw [h2k]; exact congrArg (layer (2 * k' + 2)) hc'0
            · have hc'0 : c' = c₀ := by
                have h1 : proj ⟨layer (2 * k' + 1) c', hSD hwS⟩ = c' := rfl
                exact h1.symm.trans hpw
              exact (hc' hc'0).elim
            · have hc'0 : c' = c₀ := by
                have h1 : proj ⟨layer (2 * k' + 3) c', hSD hwS⟩ = c' := rfl
                exact h1.symm.trans hpw
              exact (hc' hc'0).elim
          · rintro rfl; rw [h2k]; exact ⟨Or.inl (Or.inl ⟨c₀, rfl⟩), hz'⟩
      · refine ⟨oddLayer k, isOpen_oddLayer k, ?_⟩
        ext w
        simp only [oddLayer, mem_inter_iff, mem_range, mem_singleton_iff]
        constructor
        · rintro ⟨⟨c', rfl⟩, hwS⟩
          have hpw := hpeq (layer (2 * k + 1) c') hwS
          have hc'0 : c' = c₀ := by
            have h1 : proj ⟨layer (2 * k + 1) c', hSD hwS⟩ = c' := rfl
            exact h1.symm.trans hpw
          exact congrArg (layer (2 * k + 1)) hc'0
        · rintro rfl; exact ⟨⟨c₀, rfl⟩, hz⟩
  obtain ⟨U, hUo, hUS⟩ := hiso x hx
  have hxU : x ∈ U := (hUS.symm ▸ mem_singleton x).1
  have hcov : S ⊆ U ∪ {x}ᶜ := fun z _ ↦ by
    by_cases hzx : z = x
    · exact Or.inl (hzx ▸ hxU)
    · exact Or.inr hzx
  by_contra hxy
  obtain ⟨z, hzS, hzU, hzx⟩ :=
    hSconn U ({x}ᶜ) hUo isClosed_singleton.isOpen_compl hcov
      ⟨x, hx, hxU⟩ ⟨y, hy, Ne.symm hxy⟩
  have hzmem : z ∈ ({x} : Set UltrafilterCantorChain) := hUS ▸ ⟨hzU, hzS⟩
  exact hzx hzmem

private theorem isOpenEmbedding_layer_one : IsOpenEmbedding (layer 1) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_layer 1)
    (fun _ _ h ↦ (layer.inj h).2) ?_
  intro W hWo
  rw [isOpen_iff]
  refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ ?_,
    (fun _ ⟨_, _, h⟩ ↦ by have := (layer.inj h).1; omega),
    (fun _ _ ⟨_, _, h⟩ ↦ by have := (layer.inj h).1; omega)⟩
  by_cases hm : m = 1
  · subst hm
    have : {c : ℕ → Bool | layer 1 c ∈ layer 1 '' W} = W := by
      ext c; simp only [mem_image, layer.injEq, true_and, exists_eq_right, ofPred_mem_eq]
    rwa [this]
  · have : {c : ℕ → Bool | layer m c ∈ layer 1 '' W} = ∅ := by
      ext c; simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨_, _, h⟩; exact hm (layer.inj h).1.symm
    rw [this]; exact isOpen_empty

private theorem not_t2_of_nat_pair {U : Set UltrafilterCantorChain} (hUo : IsOpen U)
    {n m : ℕ} (hnU : nat n ∈ U) (hmU : nat m ∈ U) (hnm : n ≠ m) : ¬T2Space U := by
  intro hT2
  obtain ⟨V₁, V₂, hV₁o, hV₂o, hnV₁, hmV₂, hdisj⟩ :=
    @t2_separation _ _ hT2 ⟨nat n, hnU⟩ ⟨nat m, hmU⟩
      (fun h ↦ hnm (nat.inj (congrArg Subtype.val h)))
  obtain ⟨W₁, hW₁o, rfl⟩ := isOpen_induced_iff.mp hV₁o
  obtain ⟨W₂, hW₂o, rfl⟩ := isOpen_induced_iff.mp hV₂o
  have h1 := (hUo.inter hW₁o).1 ⟨n, hnU, hnV₁⟩
  have h2 := (hUo.inter hW₂o).1 ⟨m, hmU, hmV₂⟩
  obtain ⟨k, ⟨hkU, hkW₁⟩, ⟨_, hkW₂⟩⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1 h2)
  exact disjoint_left.mp hdisj (show (⟨nat k, hkU⟩ : U) ∈ Subtype.val ⁻¹' W₁ from hkW₁) hkW₂

private theorem hasT2Nbhd_nat_false (n : ℕ) :
    ¬∃ U : Set UltrafilterCantorChain, IsOpen U ∧ nat n ∈ U ∧ T2Space U := by
  rintro ⟨U, hUo, hnU, hT2⟩
  have hUmem := hUo.1 ⟨n, hnU⟩
  have hne : ({n}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
    hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
  obtain ⟨m, hmU, hmn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
  exact not_t2_of_nat_pair hUo hnU hmU (Ne.symm hmn) hT2

private theorem hasT2Nbhd_layer0_false (c : ℕ → Bool) :
    ¬∃ U : Set UltrafilterCantorChain, IsOpen U ∧ layer 0 c ∈ U ∧ T2Space U := by
  rintro ⟨U, hUo, hcU, hT2⟩
  have hu := (hUo.2.2.2.1 c hcU).1
  obtain ⟨n, hnU⟩ := Filter.nonempty_of_mem hu
  have hne : ({n}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
    hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
  obtain ⟨m, hmU, hmn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hu hne)
  exact not_t2_of_nat_pair hUo hnU hmU (Ne.symm hmn) hT2

private theorem hasT2Nbhd_layer1 (c : ℕ → Bool) :
    ∃ U : Set UltrafilterCantorChain, IsOpen U ∧ layer 1 c ∈ U ∧ T2Space U := by
  refine ⟨range (layer 1), isOpenEmbedding_layer_one.isOpen_range, ⟨c, rfl⟩, ?_⟩
  exact T2Space.of_injective_continuous
    isOpenEmbedding_layer_one.isEmbedding.toHomeomorph.symm.injective
    isOpenEmbedding_layer_one.isEmbedding.toHomeomorph.symm.continuous

/-- `UltrafilterCantorChain` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterCantorChain := by
  intro hhom
  obtain ⟨e, he⟩ := hhom.out (layer 1 (fun _ ↦ false)) (nat 0)
  obtain ⟨U, hUo, hmem, hT2⟩ := hasT2Nbhd_layer1 (fun _ ↦ false)
  apply hasT2Nbhd_nat_false 0
  refine ⟨e '' U, e.isOpenMap U hUo, he ▸ ⟨_, hmem, rfl⟩, ?_⟩
  let : T2Space U := hT2
  let f : (e '' U : Set _) → U := fun y ↦ ⟨e.symm y.val, by
    obtain ⟨x, hxU, hxe⟩ := y.property; simpa [← hxe] using hxU⟩
  exact T2Space.of_injective_continuous (f := f)
    (fun a b hab ↦ Subtype.ext (e.symm.injective (congrArg Subtype.val hab)))
    ((e.symm.continuous.comp continuous_subtypeVal).subtype_mk _)

private theorem isOpenEmbedding_oddLayer (k : ℕ) : IsOpenEmbedding (layer (2 * k + 1)) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_layer (2 * k + 1))
    (fun _ _ h ↦ (layer.inj h).2) ?_
  intro W hWo
  rw [isOpen_iff]
  refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ ?_,
    (fun _ ⟨_, _, h⟩ ↦ by have := (layer.inj h).1; omega),
    (fun _ _ ⟨_, _, h⟩ ↦ by have := (layer.inj h).1; omega)⟩
  by_cases hm : m = 2 * k + 1
  · subst hm
    have : {c : ℕ → Bool | layer (2 * k + 1) c ∈ layer (2 * k + 1) '' W} = W := by
      ext c; simp
    rwa [this]
  · have : {c : ℕ → Bool | layer m c ∈ layer (2 * k + 1) '' W} = ∅ := by
      ext c; simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨_, _, h⟩; exact hm (layer.inj h).1.symm
    rw [this]; exact isOpen_empty

private theorem hasT2Nbhd_oddLayer (k : ℕ) (c : ℕ → Bool) :
    ∃ U : Set UltrafilterCantorChain, IsOpen U ∧ layer (2 * k + 1) c ∈ U ∧ T2Space U := by
  refine ⟨range (layer (2 * k + 1)), (isOpenEmbedding_oddLayer k).isOpen_range, ⟨c, rfl⟩, ?_⟩
  exact T2Space.of_injective_continuous
    (isOpenEmbedding_oddLayer k).isEmbedding.toHomeomorph.symm.injective
    (isOpenEmbedding_oddLayer k).isEmbedding.toHomeomorph.symm.continuous

/-- `UltrafilterCantorChain` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace UltrafilterCantorChain := by
  intro hcdh
  obtain ⟨Q, hQcnt, hQdense⟩ := TopologicalSpace.exists_countable_dense (ℕ → Bool)
  let D₁ : Set UltrafilterCantorChain := range nat ∪ ⋃ k : ℕ, layer (2 * k + 1) '' Q
  let D₂ : Set UltrafilterCantorChain := insert (layer 0 (fun _ ↦ false)) D₁
  have hD₁cnt : D₁.Countable :=
    (countable_range nat).union (countable_iUnion fun k ↦ hQcnt.image (layer (2 * k + 1)))
  have hD₂cnt : D₂.Countable := hD₁cnt.insert _
  have hD₁dense : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    cases x with
    | nat k => exact ⟨nat k, hxU, Or.inl ⟨k, rfl⟩⟩
    | infty =>
      have hcof : ({k : ℕ | nat k ∉ U}).Finite := hUo.2.1 hxU
      obtain ⟨k, hk⟩ := hcof.infinite_compl.nonempty
      exact ⟨nat k, by simpa using hk, Or.inl ⟨k, rfl⟩⟩
    | layer m c =>
      rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · cases k with
        | zero =>
          obtain ⟨j, hj⟩ := Filter.nonempty_of_mem (hUo.2.2.2.1 c hxU).1
          exact ⟨nat j, hj, Or.inl ⟨j, rfl⟩⟩
        | succ k' =>
          have h2k : k' + 1 + (k' + 1) = 2 * k' + 2 := by omega
          have hxU' : layer (2 * k' + 2) c ∈ U := by simpa only [h2k] using hxU
          obtain ⟨W, hWo, hcW, hW⟩ := hUo.2.2.2.2 k' c hxU'
          obtain ⟨I, V, hVo, hsub⟩ := isOpen_pi_iff.mp hWo c hcW
          let N : ℕ := I.sup id + 1
          have hN : N ∉ I := fun h ↦ by
            have hle : N ≤ I.sup id := Finset.le_sup (f := id) h
            simp only [N] at hle; omega
          let c' : ℕ → Bool := Function.update c N (!c N)
          have hc'W : c' ∈ W := hsub fun i hi ↦ by
            have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
            simpa only [ne_eq, hiN, not_false_eq_true, Function.update_of_ne, c'] using (hVo i hi).2
          have hne : c' ≠ c := fun h ↦ by have := congrFun h N; simp only [Function.update_self,
              Bool.not_eq_eq_eq_not, Bool.eq_not_self, c'] at this
          obtain ⟨q, hqQ, hqW, hqne⟩ :=
            hQdense.exists_mem_open (hWo.sdiff isClosed_singleton) ⟨c', hc'W, hne⟩
          exact ⟨layer (2 * k' + 1) q, (hW q hqW hqne).1,
            Or.inr (mem_iUnion.mpr ⟨k', q, hqQ, rfl⟩)⟩
      · obtain ⟨q, hqQ, hqU⟩ := hQdense.exists_mem_open (hUo.2.2.1 (2 * k + 1)) ⟨c, hxU⟩
        exact ⟨layer (2 * k + 1) q, hqU, Or.inr (mem_iUnion.mpr ⟨k, q, hqQ, rfl⟩)⟩
  have hD₂dense : Dense D₂ := hD₁dense.mono (subset_insert _ _)
  obtain ⟨e, he⟩ := hcdh.out D₁ D₂ hD₁cnt hD₁dense hD₂cnt hD₂dense
  let O : Set UltrafilterCantorChain := {x | ∃ U, IsOpen U ∧ x ∈ U ∧ T2Space U}
  have heO : e '' O = O := by
    ext y
    constructor
    · rintro ⟨x, ⟨U, hUo, hxU, hT2⟩, rfl⟩
      refine ⟨e '' U, e.isOpenMap U hUo, ⟨x, hxU, rfl⟩, ?_⟩
      let : T2Space U := hT2
      let f : (e '' U : Set _) → U := fun z ↦ ⟨e.symm z.val, by
        obtain ⟨a, haU, hae⟩ := z.property; simpa [← hae] using haU⟩
      exact T2Space.of_injective_continuous (f := f)
        (fun a b hab ↦ Subtype.ext (e.symm.injective (congrArg Subtype.val hab)))
        ((e.symm.continuous.comp continuous_subtypeVal).subtype_mk _)
    · intro ⟨U, hUo, hyU, hT2⟩
      refine ⟨e.symm y, ⟨e.symm '' U, e.symm.isOpenMap U hUo, ⟨y, hyU, rfl⟩, ?_⟩,
        e.apply_symm_apply y⟩
      let : T2Space U := hT2
      let f : (e.symm '' U : Set _) → U := fun z ↦ ⟨e z.val, by
        obtain ⟨a, haU, hae⟩ := z.property; simpa [← hae] using haU⟩
      exact T2Space.of_injective_continuous (f := f)
        (fun a b hab ↦ Subtype.ext (e.injective (congrArg Subtype.val hab)))
        ((e.continuous.comp continuous_subtypeVal).subtype_mk _)
  -- Every point of `D₁` lies in `O ∪ interior Oᶜ`.
  have hD₁sub : D₁ ⊆ O ∪ interior Oᶜ := by
    rintro x (⟨k, rfl⟩ | hodd)
    · right
      refine mem_interior.mpr ⟨range nat, ?_, isOpen_natRange, ⟨k, rfl⟩⟩
      rintro _ ⟨j, rfl⟩ hO
      exact hasT2Nbhd_nat_false j hO
    · left
      obtain ⟨_, ⟨k, rfl⟩, q, _, rfl⟩ := hodd
      exact hasT2Nbhd_oddLayer k q
  -- Yet `layer 0 (fun _ ↦ false) ∈ D₂ = e '' D₁` lies in neither `O` nor `interior Oᶜ`.
  have he_int : e '' interior Oᶜ = interior Oᶜ := by
    rw [Homeomorph.image_interior, image_compl_eq e.bijective, heO]
  have hmem : layer 0 (fun _ ↦ false) ∈ O ∪ interior Oᶜ := by
    have h1 : layer 0 (fun _ ↦ false) ∈ e '' D₁ := he.symm ▸ mem_insert _ _
    obtain ⟨x, hxD₁, hxe⟩ := h1
    rcases hD₁sub hxD₁ with hxO | hxInt
    · left; rw [← hxe, ← heO]; exact ⟨x, hxO, rfl⟩
    · right; rw [← hxe, ← he_int]; exact ⟨x, hxInt, rfl⟩
  rcases hmem with hO | hInt
  · exact hasT2Nbhd_layer0_false (fun _ ↦ false) hO
  · obtain ⟨U, hUO, hUo, h0U⟩ := mem_interior.mp hInt
    obtain ⟨_, W, hWo, hcW, hW⟩ := hUo.2.2.2.1 (fun _ ↦ false) h0U
    obtain ⟨I, V, hVo, hsub⟩ := isOpen_pi_iff.mp hWo (fun _ ↦ false) hcW
    let N : ℕ := I.sup id + 1
    have hN : N ∉ I := fun h ↦ by
      have hle : N ≤ I.sup id := Finset.le_sup (f := id) h
      simp only [N] at hle; omega
    let c' : ℕ → Bool := Function.update (fun _ ↦ false) N true
    have hc'W : c' ∈ W := hsub fun i hi ↦ by
      have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
      simpa only [ne_eq, hiN, not_false_eq_true, Function.update_of_ne, c'] using (hVo i hi).2
    have hne : c' ≠ (fun _ ↦ false) := fun h ↦ by have := congrFun h N; simp only [
        Function.update_self, Bool.true_eq_false, c'] at this
    exact hUO (hW c' hc'W hne) (hasT2Nbhd_oddLayer 0 c')

end UltrafilterCantorChain

/-! ### Part 3: `UltrafilterRudinDowker` -/

namespace UltrafilterRudinDowker

/-- `UltrafilterRudinDowker` is separable (`range inr` is countable and dense). -/
theorem separableSpace : SeparableSpace UltrafilterRudinDowker := by
  refine ⟨⟨range UltrafilterClosedExtension.inr, countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U (rfl | ⟨_, hUF⟩) hUne
  · exact (not_nonempty_empty hUne).elim
  · obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hUF
    exact ⟨.inr n, hn, n, rfl⟩

/-- `UltrafilterRudinDowker` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology UltrafilterRudinDowker := by
  intro hfc
  obtain ⟨U, hUbasis⟩ :=
    exists_antitone_basis (𝓝 (UltrafilterClosedExtension.inr 0 : UltrafilterRudinDowker))
  have hmem (k : ℕ) :
      {n : ℕ | UltrafilterClosedExtension.inr n ∈ U k} ∈ (hyperfilter ℕ : Filter ℕ) := by
    obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.mp (hUbasis.mem k)
    rcases hVo with rfl | ⟨_, hVF⟩
    · exact h0V.elim
    · exact Filter.mem_of_superset hVF fun n hn ↦ hVU hn
  obtain ⟨T, hTmem, hTmiss⟩ :=
    exists_hyperfilter_avoiding_seq U hUbasis.antitone UltrafilterClosedExtension.inr hmem
  let W : Set UltrafilterRudinDowker := UltrafilterClosedExtension.inr '' (T ∪ {0})
  have hWo : IsOpen W := by
    right
    refine ⟨?_, ?_⟩
    · have : UltrafilterClosedExtension.inl ⁻¹' W = ∅ := by
        ext r; simp only [mem_preimage, W, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨_, _, h⟩; cases h
      rw [this]; exact isOpen_empty
    · have : UltrafilterClosedExtension.inr ⁻¹' W = T ∪ {0} :=
        preimage_image_eq _ UltrafilterClosedExtension.inr_injective
      rw [this]; exact Filter.mem_of_superset hTmem subset_union_left
  obtain ⟨k, hksub⟩ := hUbasis.mem_iff.mp (hWo.mem_nhds ⟨0, Or.inr rfl, rfl⟩)
  obtain ⟨n, hn0, hnT, hnU⟩ := hTmiss k
  rcases hksub hnU with ⟨m, hmT | hm0, hmeq⟩
  · exact hnT (UltrafilterClosedExtension.inr_injective hmeq ▸ hmT)
  · exact hn0 (UltrafilterClosedExtension.inr_injective hmeq ▸ hm0)

private theorem rudin_not_lindelofSpace : ¬LindelofSpace RudinDowker.Space := by
  intro _
  let : ParacompactSpace RudinDowker.Space := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact RudinDowker.not_countablyParacompactSpace inferInstance

private theorem rudin_not_countable : ¬Countable RudinDowker.Space := fun _ ↦
  rudin_not_lindelofSpace inferInstance

/-- `UltrafilterRudinDowker` is not Lindelöf (`RudinDowker.Space` embeds as a closed subspace). -/
theorem not_lindelofSpace : ¬LindelofSpace UltrafilterRudinDowker := by
  intro hlind
  have hcl : IsClosedEmbedding (UltrafilterClosedExtension.inl :
      RudinDowker.Space → UltrafilterRudinDowker) :=
    UltrafilterClosedExtension.isClosedEmbedding_inl
  have hL : IsLindelof (range (UltrafilterClosedExtension.inl :
      RudinDowker.Space → UltrafilterRudinDowker)) :=
    hcl.isClosed_range.isLindelof
  have hU : IsLindelof (univ : Set RudinDowker.Space) :=
    hcl.isInducing.isLindelof_iff.mpr (image_univ.symm ▸ hL)
  exact rudin_not_lindelofSpace ⟨hU⟩

/-- `UltrafilterRudinDowker` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace UltrafilterRudinDowker := by
  intro hb
  let : T1Space UltrafilterRudinDowker := t1Space
  have hopen_inr :
      IsOpen (range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker)) := by
    right
    refine ⟨?_, ?_⟩
    · have : UltrafilterClosedExtension.inl ⁻¹'
          range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker) = ∅ := by
        ext r; simp only [mem_preimage, mem_range, reduceCtorEq, exists_const, mem_empty_iff_false]
      rw [this]; exact isOpen_empty
    · have : UltrafilterClosedExtension.inr ⁻¹'
          range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker) = univ := by
        ext n; simp only [preimage_range, mem_univ]
      rw [this]; exact Filter.univ_mem
  have hopen (m : ℕ) :
      IsOpen ({UltrafilterClosedExtension.inr m}ᶜ : Set UltrafilterRudinDowker) :=
    isClosed_singleton.isOpen_compl
  have hdense (m : ℕ) :
      Dense ({UltrafilterClosedExtension.inr m}ᶜ : Set UltrafilterRudinDowker) := by
    rw [dense_iff_inter_open]
    rintro U (rfl | ⟨_, hUF⟩) hUne
    · exact (not_nonempty_empty hUne).elim
    · have hne : ({m}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
      obtain ⟨k, hkU, hkm⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUF hne)
      exact ⟨.inr k, hkU, fun h ↦ hkm (UltrafilterClosedExtension.inr_injective h)⟩
  have hbd := hb.baire_property
    (fun m : ℕ ↦ ({UltrafilterClosedExtension.inr m}ᶜ : Set UltrafilterRudinDowker)) hopen hdense
  obtain ⟨x, hxinter, hxnat⟩ := hbd.exists_mem_open hopen_inr ⟨.inr 0, 0, rfl⟩
  obtain ⟨m, rfl⟩ := hxnat
  exact (mem_iInter.mp hxinter m) rfl

/-- `UltrafilterRudinDowker` has a countable dispersion set (`range inr`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterRudinDowker := by
  refine ⟨range UltrafilterClosedExtension.inr, countable_range _, ?_⟩
  intro S hSD hSconn
  have hSsub : S ⊆ range UltrafilterClosedExtension.inl := fun x hxS ↦ by
    cases x with
    | inl r => exact ⟨r, rfl⟩
    | inr n => exact (hSD hxS ⟨n, rfl⟩).elim
  have hpre : IsPreconnected (UltrafilterClosedExtension.inl ⁻¹' S) := by
    rw [← (UltrafilterClosedExtension.isClosedEmbedding_inl
        (R := RudinDowker.Space) (F := hyperfilter ℕ)).isInducing.isPreconnected_image,
      image_preimage_eq_of_subset hSsub]
    exact hSconn
  intro x hx y hy
  obtain ⟨rx, rfl⟩ := hSsub hx
  obtain ⟨ry, rfl⟩ := hSsub hy
  exact congrArg UltrafilterClosedExtension.inl
    (TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hx hy)

private theorem exists_nonisolated_rudin :
    ∃ r : RudinDowker.Space, ¬IsOpen ({r} : Set RudinDowker.Space) := by
  by_contra hall
  push Not at hall
  have hdisc : DiscreteTopology RudinDowker.Space :=
    discreteTopology_iff_isOpen_singleton.mpr hall
  let : ParacompactSpace RudinDowker.Space := paracompactSpace_of_pseudoMetrizableSpace
  exact RudinDowker.not_countablyParacompactSpace inferInstance

private theorem isClosed_of_countable_rudin {C : Set RudinDowker.Space} (hC : C.Countable) :
    IsClosed C := by
  rw [← isOpen_compl_iff]
  have : Countable C := hC.to_subtype
  have heq : Cᶜ = ⋂ x : C, ({x.val}ᶜ : Set RudinDowker.Space) := by
    ext y
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff, Subtype.forall]
    exact ⟨fun hy i hi h ↦ hy (h ▸ hi), fun h hy ↦ h y hy rfl⟩
  rw [heq]
  exact PSpace.isOpen_iInter _ fun _ ↦ isClosed_singleton.isOpen_compl

private theorem not_countable_open_nbhd_of_nonisolated {r : RudinDowker.Space}
    (hr : ¬IsOpen ({r} : Set RudinDowker.Space)) :
    ¬∃ U : Set UltrafilterRudinDowker, IsOpen U ∧
      UltrafilterClosedExtension.inl r ∈ U ∧ U.Countable := by
  rintro ⟨U, hUo, hrU, hUcnt⟩
  rcases hUo with rfl | ⟨hVR, _⟩
  · exact hrU.elim
  · have hVcnt : (UltrafilterClosedExtension.inl ⁻¹' U : Set RudinDowker.Space).Countable :=
      hUcnt.preimage UltrafilterClosedExtension.inl_injective
    have hdiff_closed : IsClosed ((UltrafilterClosedExtension.inl ⁻¹' U) \ {r}) :=
      isClosed_of_countable_rudin (hVcnt.mono sdiff_subset)
    have hsing : ({r} : Set RudinDowker.Space) =
        (UltrafilterClosedExtension.inl ⁻¹' U) \
          ((UltrafilterClosedExtension.inl ⁻¹' U) \ {r}) := by
      ext x; simp only [Set.mem_sdiff, mem_singleton_iff]
      constructor
      · rintro rfl; exact ⟨hrU, fun h ↦ h.2 rfl⟩
      · rintro ⟨hx, h⟩; by_contra hne; exact h ⟨hx, hne⟩
    exact hr (hsing ▸ hVR.sdiff hdiff_closed)

private theorem isOpen_range_inr :
    IsOpen (range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker)) := by
  right
  refine ⟨?_, ?_⟩
  · have : UltrafilterClosedExtension.inl ⁻¹'
        range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker) = ∅ := by
      ext r; simp only [mem_preimage, mem_range, reduceCtorEq, exists_const, mem_empty_iff_false]
    rw [this]; exact isOpen_empty
  · have : UltrafilterClosedExtension.inr ⁻¹'
        range (UltrafilterClosedExtension.inr : ℕ → UltrafilterRudinDowker) = univ := by
      ext n; simp only [preimage_range, mem_univ]
    rw [this]; exact Filter.univ_mem

/-- `UltrafilterRudinDowker` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterRudinDowker := by
  intro hhom
  obtain ⟨r₀, hr₀⟩ := exists_nonisolated_rudin
  obtain ⟨e, he⟩ := hhom.out (.inr 0) (.inl r₀)
  apply not_countable_open_nbhd_of_nonisolated hr₀
  exact ⟨e '' range UltrafilterClosedExtension.inr,
    e.isOpenMap _ isOpen_range_inr, he ▸ ⟨.inr 0, ⟨0, rfl⟩, rfl⟩,
    (countable_range _).image e⟩

/-- `UltrafilterRudinDowker` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace UltrafilterRudinDowker := by
  intro hcdh
  obtain ⟨r₀, hr₀⟩ := exists_nonisolated_rudin
  let D₁ : Set UltrafilterRudinDowker := range UltrafilterClosedExtension.inr
  let D₂ : Set UltrafilterRudinDowker := insert (.inl r₀) D₁
  have hD₁cnt : D₁.Countable := countable_range _
  have hD₂cnt : D₂.Countable := hD₁cnt.insert _
  have hD₁dense : Dense D₁ := by
    rw [dense_iff_inter_open]
    rintro U (rfl | ⟨_, hUF⟩) hUne
    · exact (not_nonempty_empty hUne).elim
    · obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hUF
      exact ⟨.inr n, hn, n, rfl⟩
  have hD₂dense : Dense D₂ := hD₁dense.mono (subset_insert _ _)
  obtain ⟨e, he⟩ := hcdh.out D₁ D₂ hD₁cnt hD₁dense hD₂cnt hD₂dense
  have hmem : UltrafilterClosedExtension.inl r₀ ∈ e '' D₁ := he.symm ▸ mem_insert _ _
  obtain ⟨x, hxD₁, hxe⟩ := hmem
  apply not_countable_open_nbhd_of_nonisolated hr₀
  exact ⟨e '' D₁, e.isOpenMap _ isOpen_range_inr, hxe ▸ ⟨x, hxD₁, rfl⟩, hD₁cnt.image e⟩

end UltrafilterRudinDowker

/-! ### Part 4: `UltrafilterDoubledRudinRationals` -/

namespace T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals

open UltrafilterDoubleSpace

/-- `UltrafilterDoubledRudinRationals` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology UltrafilterDoubledRudinRationals := by
  intro hfc
  obtain ⟨U, hUbasis⟩ :=
    exists_antitone_basis (𝓝 (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubledRudinRationals))
  have hmem (k : ℕ) :
      {n : ℕ | UltrafilterDoubleSpace.nat n ∈ U k} ∈ (hyperfilter ℕ : Filter ℕ) := by
    obtain ⟨V, hVU, hVo, h0V⟩ := mem_nhds_iff.mp (hUbasis.mem k)
    exact Filter.mem_of_superset (nat_preimage_mem_of_isOpen hVo h0V) fun n hn ↦ hVU hn
  obtain ⟨T, hTmem, hTmiss⟩ :=
    exists_hyperfilter_avoiding_seq U hUbasis.antitone UltrafilterDoubleSpace.nat hmem
  let W : Set UltrafilterDoubledRudinRationals := UltrafilterDoubleSpace.nat '' (T ∪ {0})
  have hWo : IsOpen W := by
    rw [UltrafilterDoubleSpace.isOpen_iff]
    refine ⟨Or.inl ?_, ?_, fun _ ⟨_, _, h⟩ ↦ by cases h⟩
    · have : UltrafilterDoubleSpace.nat ⁻¹' W = T ∪ {0} :=
        preimage_image_eq _ (fun _ _ h ↦ by cases h; rfl)
      rw [this]; exact Filter.mem_of_superset hTmem subset_union_left
    · have : UltrafilterDoubleSpace.base ⁻¹' W = ∅ := by
        ext p; simp only [mem_preimage, W, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨_, _, h⟩; cases h
      rw [this]; exact isOpen_empty
  obtain ⟨k, hksub⟩ := hUbasis.mem_iff.mp (hWo.mem_nhds ⟨0, Or.inr rfl, rfl⟩)
  obtain ⟨n, hn0, hnT, hnU⟩ := hTmiss k
  rcases hksub hnU with ⟨m, hmT | hm0, hmeq⟩
  · have hnm : m = n := by cases hmeq; rfl
    exact hnT (hnm ▸ hmT)
  · have hnm : m = n := by cases hmeq; rfl
    exact hn0 (hnm ▸ hm0)

/-- `UltrafilterDoubledRudinRationals` is not separable (`RudinDowker.Space × ℚ` embeds as an
open subspace, and every countable subset of the `T₁` P-space `RudinDowker.Space` is closed). -/
theorem not_separableSpace : ¬SeparableSpace UltrafilterDoubledRudinRationals := by
  intro ⟨⟨D, hDcnt, hDdense⟩⟩
  let C : Set RudinDowker.Space :=
    Prod.fst '' (UltrafilterDoubleSpace.base ⁻¹' D)
  have hCcnt : C.Countable :=
    (hDcnt.preimage (fun _ _ h ↦ by cases h; rfl)).image Prod.fst
  have hCclosed : IsClosed C := UltrafilterRudinDowker.isClosed_of_countable_rudin hCcnt
  have hCdense : Dense C := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨r, hrU⟩
    have hV : IsOpen (UltrafilterDoubleSpace.base '' (U ×ˢ (univ : Set ℚ))) :=
      UltrafilterDoubleSpace.isOpenEmbedding_base.isOpenMap _ (hUo.prod isOpen_univ)
    obtain ⟨d, hdD, ⟨⟨r', q'⟩, ⟨hr'U, _⟩, rfl⟩⟩ :=
      hDdense.exists_mem_open hV ⟨.base (r, 0), ⟨(r, 0), ⟨hrU, trivial⟩, rfl⟩⟩
    exact ⟨r', hr'U, (r', q'), hdD, rfl⟩
  have hCuniv : C = univ := by
    rw [← hCclosed.closure_eq, hCdense.closure_eq]
  have : Countable RudinDowker.Space := countable_univ_iff.mp (hCuniv ▸ hCcnt)
  exact UltrafilterRudinDowker.rudin_not_countable this

/-- `UltrafilterDoubledRudinRationals` is not Lindelöf (`range (dup (·, 0))` is an uncountable
closed discrete subset). -/
theorem not_lindelofSpace : ¬LindelofSpace UltrafilterDoubledRudinRationals := by
  intro hlind
  let c (r : RudinDowker.Space) : UltrafilterDoubledRudinRationals :=
    UltrafilterDoubleSpace.dup (r, 0)
  let A : Set UltrafilterDoubledRudinRationals := range c
  have hAclosed : IsClosed A := by
    rw [← isOpen_compl_iff, UltrafilterDoubleSpace.isOpen_iff]
    refine ⟨Or.inl ?_, ?_, fun u _ ↦ ?_⟩
    · have : UltrafilterDoubleSpace.nat ⁻¹' Aᶜ = univ := by
        ext n; simp only [mem_preimage, mem_compl_iff, A, mem_range, mem_univ, iff_true]
        rintro ⟨r, hr⟩; cases hr
      rw [this]; exact Filter.univ_mem
    · have : UltrafilterDoubleSpace.base ⁻¹' Aᶜ = univ := by
        ext p; simp only [mem_preimage, mem_compl_iff, A, mem_range, mem_univ, iff_true]
        rintro ⟨r, hr⟩; cases hr
      rw [this]; exact isOpen_univ
    · refine ⟨?_, univ, isOpen_univ, trivial, fun v _ ↦ by
        rintro ⟨r, hr⟩; cases hr⟩
      have : UltrafilterDoubleSpace.nat ⁻¹' Aᶜ = univ := by
        ext n; simp only [mem_preimage, mem_compl_iff, A, mem_range, mem_univ, iff_true]
        rintro ⟨r, hr⟩; cases hr
      rw [this]; exact Filter.univ_mem
  let U (r : RudinDowker.Space) : Set UltrafilterDoubledRudinRationals :=
    {c r} ∪ range UltrafilterDoubleSpace.nat ∪ range UltrafilterDoubleSpace.base
  have hUo (r : RudinDowker.Space) : IsOpen (U r) := by
    rw [UltrafilterDoubleSpace.isOpen_iff]
    refine ⟨Or.inl ?_, ?_, fun u _ ↦ ?_⟩
    · have : UltrafilterDoubleSpace.nat ⁻¹' U r = univ := by ext n; simp only [singleton_union,
        preimage_union, mem_union, mem_preimage, mem_insert_iff, reduceCtorEq, mem_range,
        nat.injEq, exists_eq, or_true, exists_const, or_false, mem_univ, U]
      rw [this]; exact Filter.univ_mem
    · have : UltrafilterDoubleSpace.base ⁻¹' U r = univ := by ext p; simp only [singleton_union,
        preimage_union, preimage_range, subset_univ, sup_of_le_right, mem_univ, U]
      rw [this]; exact isOpen_univ
    · refine ⟨?_, univ, isOpen_univ, trivial, fun v _ ↦ Or.inr ⟨v, rfl⟩⟩
      have : UltrafilterDoubleSpace.nat ⁻¹' U r = univ := by ext n; simp only [singleton_union,
          preimage_union, mem_union, mem_preimage, mem_insert_iff, reduceCtorEq, mem_range,
          nat.injEq, exists_eq, or_true, exists_const, or_false, mem_univ, U]
      rw [this]; exact Filter.univ_mem
  have hcov : A ⊆ ⋃ r, U r := by
    rintro _ ⟨r, rfl⟩; exact mem_iUnion.mpr ⟨r, Or.inl (Or.inl rfl)⟩
  obtain ⟨t, htcnt, htcov⟩ := hAclosed.isLindelof.elim_countable_subcover U hUo hcov
  have hsurj : ∀ r : RudinDowker.Space, r ∈ t := by
    intro r
    obtain ⟨r', hr't, hmem⟩ := mem_iUnion₂.mp (htcov ⟨r, rfl⟩)
    rcases hmem with (heq | ⟨_, h⟩) | ⟨_, h⟩
    · have hrr' : r = r' := by
        have hpair : (r, (0 : ℚ)) = (r', (0 : ℚ)) := by cases heq; rfl
        exact congrArg Prod.fst hpair
      exact hrr' ▸ hr't
    · cases h
    · cases h
  have : Countable t := htcnt.to_subtype
  have hcnt : Countable RudinDowker.Space :=
    Function.Injective.countable (f := fun r ↦ (⟨r, hsurj r⟩ : t))
      fun _ _ h ↦ congrArg Subtype.val h
  exact UltrafilterRudinDowker.rudin_not_countable hcnt

/-- `UltrafilterDoubledRudinRationals` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace UltrafilterDoubledRudinRationals := by
  intro hb
  let : T1Space UltrafilterDoubledRudinRationals := t1Space
  have hopen_nat : IsOpen (range (UltrafilterDoubleSpace.nat :
      ℕ → UltrafilterDoubledRudinRationals)) := by
    rw [UltrafilterDoubleSpace.isOpen_iff]
    refine ⟨Or.inl ?_, ?_, fun _ ⟨_, h⟩ ↦ by cases h⟩
    · have : UltrafilterDoubleSpace.nat ⁻¹'
          range (UltrafilterDoubleSpace.nat : ℕ → UltrafilterDoubledRudinRationals) = univ := by
        ext n; simp only [preimage_range, mem_univ]
      rw [this]; exact Filter.univ_mem
    · have : UltrafilterDoubleSpace.base ⁻¹'
          range (UltrafilterDoubleSpace.nat : ℕ → UltrafilterDoubledRudinRationals) = ∅ := by
        ext p; simp only [mem_preimage, mem_range, reduceCtorEq, exists_const, mem_empty_iff_false]
      rw [this]; exact isOpen_empty
  have hopen (m : ℕ) : IsOpen ({UltrafilterDoubleSpace.nat m}ᶜ :
      Set UltrafilterDoubledRudinRationals) := isClosed_singleton.isOpen_compl
  have hdense (m : ℕ) : Dense ({UltrafilterDoubleSpace.nat m}ᶜ :
      Set UltrafilterDoubledRudinRationals) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_cases hx : x = UltrafilterDoubleSpace.nat m
    · subst hx
      have hUmem := nat_preimage_mem_of_isOpen hUo hxU
      have hne : ({m}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
      obtain ⟨k, hkU, hkm⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
      exact ⟨.nat k, hkU, fun h ↦ hkm (by cases h; rfl)⟩
    · exact ⟨x, hxU, hx⟩
  have hbd := hb.baire_property
    (fun m : ℕ ↦ ({UltrafilterDoubleSpace.nat m}ᶜ : Set UltrafilterDoubledRudinRationals))
    hopen hdense
  obtain ⟨x, hxinter, hxnat⟩ := hbd.exists_mem_open hopen_nat ⟨.nat 0, 0, rfl⟩
  obtain ⟨m, rfl⟩ := hxnat
  exact (mem_iInter.mp hxinter m) rfl

/-- `UltrafilterDoubledRudinRationals` has a countable dispersion set (`range nat`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterDoubledRudinRationals :=
  ⟨range UltrafilterDoubleSpace.nat, countable_range _,
    UltrafilterDoubleSpace.isTotallyDisconnected_compl_range_nat⟩

/-- `UltrafilterDoubledRudinRationals` is not homogeneous (`base` points have Hausdorff open
neighbourhoods, whereas `nat 0` does not). -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterDoubledRudinRationals := by
  intro hhom
  obtain ⟨e, he⟩ := hhom.out (.base (RudinDowker.constantOmegaOne, 0)) (.nat 0)
  let U : Set UltrafilterDoubledRudinRationals := range UltrafilterDoubleSpace.base
  have hUo : IsOpen U := UltrafilterDoubleSpace.isOpenEmbedding_base.isOpen_range
  have hT2U : T2Space U :=
    T2Space.of_injective_continuous
      UltrafilterDoubleSpace.isOpenEmbedding_base.isEmbedding.toHomeomorph.symm.injective
      UltrafilterDoubleSpace.isOpenEmbedding_base.isEmbedding.toHomeomorph.symm.continuous
  have hV : IsOpen (e '' U) := e.isOpenMap U hUo
  have h0V : UltrafilterDoubleSpace.nat 0 ∈ e '' U :=
    he ▸ ⟨_, ⟨(RudinDowker.constantOmegaOne, 0), rfl⟩, rfl⟩
  have hT2V : T2Space (e '' U : Set UltrafilterDoubledRudinRationals) := by
    let : T2Space U := hT2U
    let f : (e '' U : Set _) → U := fun y ↦ ⟨e.symm y.val, by
      obtain ⟨x, hxU, hxe⟩ := y.property; simpa [← hxe] using hxU⟩
    exact T2Space.of_injective_continuous (f := f)
      (fun a b hab ↦ Subtype.ext (e.symm.injective (congrArg Subtype.val hab)))
      ((e.symm.continuous.comp continuous_subtypeVal).subtype_mk _)
  have hUmem := nat_preimage_mem_of_isOpen hV h0V
  have hne : ({0}ᶜ : Set ℕ) ∈ (hyperfilter ℕ : Filter ℕ) :=
    hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
  obtain ⟨m, hmV, hm0⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUmem hne)
  obtain ⟨V₁, V₂, hV₁o, hV₂o, h0V₁, hmV₂, hdisj⟩ :=
    @t2_separation _ _ hT2V ⟨.nat 0, h0V⟩ ⟨.nat m, hmV⟩
      (fun h ↦ hm0 (by
        have h' : (0 : ℕ) = m := by have := congrArg Subtype.val h; cases this; rfl
        exact h'.symm))
  obtain ⟨W₁, hW₁o, rfl⟩ := isOpen_induced_iff.mp hV₁o
  obtain ⟨W₂, hW₂o, rfl⟩ := isOpen_induced_iff.mp hV₂o
  have h1 := nat_preimage_mem_of_isOpen (hV.inter hW₁o) ⟨h0V, h0V₁⟩
  have h2 := nat_preimage_mem_of_isOpen (hV.inter hW₂o) ⟨hmV, hmV₂⟩
  obtain ⟨k, ⟨hkV, hkW₁⟩, ⟨_, hkW₂⟩⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1 h2)
  exact disjoint_left.mp hdisj
    (show (⟨.nat k, hkV⟩ : (e '' U : Set _)) ∈ Subtype.val ⁻¹' W₁ from hkW₁) hkW₂

end T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals

end TopologyByExample
