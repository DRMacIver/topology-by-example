/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch8ConnectedOstaszewski
import all TopologyByExample.Spaces.CompactHausdorffBatch8ConnectedOstaszewski
public import TopologyByExample.Spaces.DispersionTailOnePointNat
public import TopologyByExample.Spaces.HartModifiedProperties
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KnasterTychonoffPlankBouquet
public import TopologyByExample.Spaces.KnasterNyikosBouquet
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Spaces.NoetherianMAD
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.ProductStages

/-!
# Main-property closures for medium-cluster-10 base spaces

This file closes unknown main properties for the 24 base spaces in medium cluster 10.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal
open TopologyByExample.OrdinalCombinatorics

namespace TopologyByExample.MediumCluster10

/-! ## Shared helpers -/

/-- If `f : X → Y` is an open embedding and `X` is non-meagre, then `Y` is non-meagre. -/
theorem not_isMeagre_univ_of_isOpenEmbedding {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) (hX : ¬IsMeagre (univ : Set X)) :
    ¬IsMeagre (univ : Set Y) := by
  intro hMeagre
  rw [isMeagre_iff_countable_union_isNowhereDense] at hMeagre
  obtain ⟨S, hSnd, hScount, hScov⟩ := hMeagre
  refine hX (isMeagre_iff_countable_union_isNowhereDense.mpr
    ⟨(fun s ↦ f ⁻¹' s) '' S, ?_, hScount.image _, ?_⟩)
  · rintro _ ⟨s, hs, rfl⟩
    have hnd := hSnd s hs
    rw [IsNowhereDense] at hnd ⊢
    rw [eq_empty_iff_forall_notMem]
    intro z hz
    have hopen : IsOpen (f '' interior (closure (f ⁻¹' s))) :=
      hf.isOpenMap _ isOpen_interior
    have hsub : f '' interior (closure (f ⁻¹' s)) ⊆ closure s := by
      rintro _ ⟨w, hw, rfl⟩
      exact closure_mono (image_preimage_subset _ _)
        (image_closure_subset_closure_image hf.continuous (mem_image_of_mem _ (interior_subset hw)))
    have hmem : f z ∈ interior (closure s) :=
      interior_maximal hsub hopen (mem_image_of_mem _ hz)
    rw [hnd] at hmem
    exact hmem
  · intro z _
    obtain ⟨s, hs, hzs⟩ := mem_sUnion.mp (hScov (mem_univ (f z)))
    exact mem_sUnion.mpr ⟨f ⁻¹' s, ⟨s, hs, rfl⟩, hzs⟩

/-- Failure of countable tightness reflects along embeddings. -/
theorem not_countablyTightSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f) (hX : ¬CountablyTightSpace X) :
    ¬CountablyTightSpace Y := by
  intro hCT
  refine hX ⟨fun A x hx ↦ ?_⟩
  have hx' : f x ∈ closure (f '' A) :=
    image_closure_subset_closure_image hf.continuous (mem_image_of_mem f hx)
  obtain ⟨B, hBA, hBcount, hxB⟩ := hCT.out (f '' A) (f x) hx'
  refine ⟨f ⁻¹' B, ?_, hBcount.preimage hf.injective, ?_⟩
  · intro y hy
    obtain ⟨z, hzA, hzy⟩ := hBA hy
    exact hf.injective hzy ▸ hzA
  · rw [hf.isInducing.closure_eq_preimage_closure_image]
    have hsub : B ⊆ f '' (f ⁻¹' B) := by
      intro y hy
      obtain ⟨z, _, rfl⟩ := hBA hy
      exact ⟨z, hy, rfl⟩
    exact closure_mono hsub hxB

/-- A space with a non-eventually-constant convergent sequence is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace_of_tendsto {X : Type*} [TopologicalSpace X]
    (u : ℕ → X) (x : X) (hu : Tendsto u atTop (𝓝 x)) (hne : ∀ n, u n ≠ x) :
    ¬SequentiallyDiscreteSpace X := by
  intro h
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto u x hu).exists
  exact hne n hn

/-- A space with an uncountable family of pairwise disjoint nonempty open sets fails CCC. -/
theorem not_ccc_of_uncountable_disjoint_open {X ι : Type*} [TopologicalSpace X]
    (hι : ¬Countable ι) (U : ι → Set X) (hopen : ∀ i, IsOpen (U i))
    (hne : ∀ i, (U i).Nonempty) (hdisj : Pairwise (Disjoint on U)) :
    ¬(∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  have hU_inj : Injective U := by
    intro i j hij
    by_contra hne_ij
    obtain ⟨x, hx⟩ := hne i
    exact Set.disjoint_left.mp (hdisj hne_ij) hx (hij ▸ hx)
  have hcount : (range U).Countable := by
    apply hccc (range U)
    · rintro _ ⟨i, rfl⟩
      exact ⟨hopen i, hne i⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
      exact hdisj fun h ↦ hij (congrArg U h)
  have hcount_univ : (univ : Set ι).Countable := by
    simpa only [preimage_range] using hcount.preimage hU_inj
  exact hι (countable_univ_iff.mp hcount_univ)

/-! ## Section 1: Knaster–Kuratowski bouquets -/

section KnasterBouquets

open KnasterDowkerBouquet

/-- Every Knaster–Kuratowski bouquet over a nonempty space is not sequentially discrete,
because an open petal embeds the non-discrete metrizable space `KInner`. -/
theorem knasterBouquet_not_sequentiallyDiscreteSpace {D : Type*} [TopologicalSpace D]
    [Nonempty D] : ¬SequentiallyDiscreteSpace (KnasterDowkerBouquet D) := by
  intro h
  obtain ⟨d⟩ := ‹Nonempty D›
  have hsub : SequentiallyDiscreteSpace KInner := by
    refine ⟨fun u x hu ↦ ?_⟩
    have hu' : Tendsto (petal d ∘ u) atTop (𝓝 (petal d x)) :=
      ((isOpenEmbedding_petal (D := D) d).continuous.tendsto x).comp hu
    exact (h.eventually_eq_of_tendsto _ _ hu').mono fun n hn ↦ petal_injective d hn
  have hdisc : DiscreteTopology KInner := by
    rw [discreteTopology_iff_forall_isOpen]
    intro s
    rw [← isClosed_compl_iff]
    exact isSeqClosed_iff_isClosed.mp fun u x hu hlim ↦ by
      obtain ⟨n, hn⟩ := (hsub.eventually_eq_of_tendsto u x hlim).exists
      exact hn ▸ hu n
  exact not_discreteTopology_kInner hdisc

/-- Every Knaster–Kuratowski bouquet over a nonempty space is of second category,
because each open petal is a nonempty open subset of the Baire space `KnasterKuratowskiFan`. -/
theorem knasterBouquet_not_isMeagre_univ {D : Type*} [TopologicalSpace D] [Nonempty D] :
    ¬IsMeagre (univ : Set (KnasterDowkerBouquet D)) := by
  obtain ⟨d⟩ := ‹Nonempty D›
  have _ : BaireSpace K := KnasterKuratowskiFan.baireSpace
  have hOpenKInner : IsOpen ({z : K | z ≠ kApex ∧ z ≠ kBase}) :=
    (isClosed_singleton (x := kApex)).isOpen_compl.inter
      (isClosed_singleton (x := kBase)).isOpen_compl
  have _ : BaireSpace KInner := hOpenKInner.baireSpace
  have _ : Nonempty KInner := ⟨witnessInner⟩
  have hNonmeagreInner : ¬IsMeagre (univ : Set KInner) :=
    not_isMeagre_univ_of_baireSpace
  intro hMeagre
  have hEmb := isOpenEmbedding_petal (D := D) d
  rw [isMeagre_iff_countable_union_isNowhereDense] at hMeagre
  obtain ⟨S, hSnd, hScount, hScov⟩ := hMeagre
  refine hNonmeagreInner (isMeagre_iff_countable_union_isNowhereDense.mpr
    ⟨(fun s ↦ petal d ⁻¹' s) '' S, ?_, hScount.image _, ?_⟩)
  · rintro _ ⟨s, hs, rfl⟩
    have hnd := hSnd s hs
    rw [IsNowhereDense] at hnd ⊢
    rw [eq_empty_iff_forall_notMem]
    intro z hz
    have hopen : IsOpen (petal d '' interior (closure (petal d ⁻¹' s))) :=
      hEmb.isOpenMap _ isOpen_interior
    have hsub : petal d '' interior (closure (petal d ⁻¹' s)) ⊆ closure s := by
      rintro _ ⟨w, hw, rfl⟩
      have hw' : w ∈ closure (petal d ⁻¹' s) := interior_subset hw
      exact closure_mono (image_preimage_subset _ _)
        (image_closure_subset_closure_image hEmb.continuous (mem_image_of_mem _ hw'))
    have hmem : petal d z ∈ interior (closure s) :=
      interior_maximal hsub hopen (mem_image_of_mem _ hz)
    rw [hnd] at hmem
    exact hmem
  · intro z _
    obtain ⟨s, hs, hzs⟩ := mem_sUnion.mp (hScov (mem_univ (petal d z)))
    exact mem_sUnion.mpr ⟨petal d ⁻¹' s, ⟨s, hs, rfl⟩, hzs⟩

/-- A Knaster–Kuratowski bouquet over an uncountable space fails the countable chain condition. -/
theorem knasterBouquet_not_ccc {D : Type*} [TopologicalSpace D] (hD : ¬Countable D) :
    ¬(∀ S : Set (Set (KnasterDowkerBouquet D)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let f : D → Set (KnasterDowkerBouquet D) := fun d ↦ range (petal d)
  have hf_inj : Injective f := by
    intro d₁ d₂ h
    have hmem : petal d₁ witnessInner ∈ f d₂ := h ▸ mem_range_self witnessInner
    rcases hmem with ⟨z, hz⟩
    cases hz
    rfl
  have hcount : (range f).Countable := by
    apply hccc (range f)
    · rintro _ ⟨d, rfl⟩
      exact ⟨(isOpenEmbedding_petal d).isOpen_range, ⟨petal d witnessInner, mem_range_self _⟩⟩
    · rintro _ ⟨d₁, rfl⟩ _ ⟨d₂, rfl⟩ hne
      rw [Function.onFun, id_eq, Set.disjoint_left]
      rintro _ ⟨z₁, rfl⟩ ⟨z₂, hz⟩
      cases hz
      exact hne rfl
  have hcountD : (univ : Set D).Countable := by
    simpa only [preimage_range] using hcount.preimage hf_inj
  exact hD (countable_univ_iff.mp hcountD)

/-- A Knaster–Kuratowski bouquet over an uncountable space is not Lindelöf. -/
theorem knasterBouquet_not_lindelofSpace {D : Type*} [TopologicalSpace D] (hD : ¬Countable D) :
    ¬LindelofSpace (KnasterDowkerBouquet D) := by
  intro hL
  let F : Set (KnasterDowkerBouquet D) := range fun d : D ↦ petal d witnessInner
  have hF_closed : IsClosed F := by
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, ?_, ?_⟩
    · intro _
      refine ⟨dist witnessInner.val kApex, dist_kApex_pos witnessInner, fun d z hz hmem ↦ ?_⟩
      rcases hmem with ⟨d', hd'⟩
      cases hd'
      exact lt_irrefl _ hz
    · intro d _
      refine ⟨univ, isOpen_univ, mem_univ d, dist witnessInner.val kBase,
        dist_kBase_pos witnessInner, fun x _ hmem ↦ ?_, fun x _ z hz hmem ↦ ?_⟩
      · rcases hmem with ⟨d', hd'⟩
        cases hd'
      · rcases hmem with ⟨d', hd'⟩
        cases hd'
        exact lt_irrefl _ hz
    · intro d
      have heq : petal d ⁻¹' Fᶜ = ({witnessInner}ᶜ : Set KInner) := by
        ext z
        simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, F, mem_range]
        constructor
        · intro h hz
          exact h ⟨d, hz ▸ rfl⟩
        · rintro h ⟨d', hd'⟩
          cases hd'
          exact h rfl
      rw [heq]
      exact isClosed_singleton.isOpen_compl
  have hF_lindelof : IsLindelof F := hF_closed.isLindelof
  let U : D → Set (KnasterDowkerBouquet D) := fun d ↦ range (petal d)
  have hU_open : ∀ d, IsOpen (U d) := fun d ↦ (isOpenEmbedding_petal d).isOpen_range
  have hU_cov : F ⊆ ⋃ d, U d := by
    rintro _ ⟨d, rfl⟩
    exact mem_iUnion.mpr ⟨d, mem_range_self _⟩
  obtain ⟨t, ht_count, ht_cov⟩ := hF_lindelof.elim_countable_subcover U hU_open hU_cov
  have huniv : (univ : Set D) ⊆ t := by
    intro d _
    have hmem : petal d witnessInner ∈ ⋃ d' ∈ t, U d' := ht_cov (mem_range_self d)
    obtain ⟨d', hd', z, hz⟩ := mem_iUnion₂.mp hmem
    cases hz
    exact hd'
  exact hD (countable_univ_iff.mp (ht_count.mono huniv))

/-- Failure of countable tightness reflects from the base space `D` to `KnasterDowkerBouquet D`. -/
theorem knasterBouquet_not_countablyTightSpace {D : Type*} [TopologicalSpace D]
    (hD : ¬CountablyTightSpace D) : ¬CountablyTightSpace (KnasterDowkerBouquet D) := by
  intro hCT
  refine hD ⟨fun A x hx ↦ ?_⟩
  have hx' : base x ∈ closure (base '' A) :=
    image_closure_subset_closure_image isClosedEmbedding_base.continuous (mem_image_of_mem base hx)
  obtain ⟨B, hBA, hBcount, hxB⟩ := hCT.out (base '' A) (base x) hx'
  refine ⟨base ⁻¹' B, ?_, hBcount.preimage base_injective, ?_⟩
  · intro y hy
    obtain ⟨z, hzA, hzy⟩ := hBA hy
    exact base_injective hzy ▸ hzA
  · rw [isClosedEmbedding_base.isInducing.closure_eq_preimage_closure_image]
    have hsub : B ⊆ base '' (base ⁻¹' B) := by
      intro y hy
      obtain ⟨z, _, rfl⟩ := hBA hy
      exact ⟨z, hy, rfl⟩
    exact closure_mono hsub hxB

/-- First countability lifts from the base space `D` to `KnasterDowkerBouquet D`. -/
theorem knasterBouquet_firstCountableTopology {D : Type*} [TopologicalSpace D]
    [FirstCountableTopology D] : FirstCountableTopology (KnasterDowkerBouquet D) := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | apex =>
    have hbasis : (𝓝 (apex : KnasterDowkerBouquet D)).HasBasis (fun _ : ℕ ↦ True)
        (fun n ↦ apexBall (1 / (n + 1 : ℝ))) := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
      · obtain ⟨U, hUs, hUopen, hapex⟩ := mem_nhds_iff.mp hs
        obtain ⟨r, hr, hball⟩ := hUopen.1 hapex
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
        refine ⟨n, trivial, fun y hy ↦ hUs ?_⟩
        cases y with
        | apex => exact hapex
        | base _ => exact False.elim hy
        | petal d z => exact hball d z (lt_trans hy hn)
      · exact mem_of_superset ((isOpen_apexBall (by positivity : (0 : ℝ) < 1 / (n + 1))).mem_nhds
          trivial) hn
    exact hbasis.isCountablyGenerated
  | base d =>
    obtain ⟨B, hB⟩ := (𝓝 d).exists_antitone_basis
    have hbasis : (𝓝 (base d : KnasterDowkerBouquet D)).HasBasis (fun _ : ℕ ↦ True)
        (fun n ↦ baseNbhd (interior (B n)) (1 / (n + 1 : ℝ))) := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
      · obtain ⟨U, hUs, hUopen, hbase⟩ := mem_nhds_iff.mp hs
        obtain ⟨V, hVopen, hdV, ε, hε, hVbase, hVpetal⟩ := hUopen.2.1 d hbase
        obtain ⟨n₁, hn₁⟩ := hB.mem_iff.mp (hVopen.mem_nhds hdV)
        obtain ⟨n₂, hn₂⟩ := exists_nat_one_div_lt hε
        let n := max n₁ n₂
        refine ⟨n, trivial, fun y hy ↦ hUs ?_⟩
        have hsub : interior (B n) ⊆ V :=
          interior_subset.trans ((hB.antitone (le_max_left n₁ n₂)).trans hn₁)
        have hlt : (1 : ℝ) / (n + 1 : ℝ) < ε :=
          lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity)
            (by exact_mod_cast Nat.succ_le_succ (le_max_right n₁ n₂))) hn₂
        cases y with
        | apex => exact False.elim hy
        | base x => exact hVbase x (hsub hy)
        | petal x z => exact hVpetal x (hsub hy.1) z (lt_trans hy.2 hlt)
      · have hd : d ∈ interior (B n) := mem_interior_iff_mem_nhds.mpr (hB.mem n)
        exact mem_of_superset
          ((isOpen_baseNbhd isOpen_interior (by positivity : (0 : ℝ) < 1 / (n + 1))).mem_nhds hd)
          hn
    exact hbasis.isCountablyGenerated
  | petal d z =>
    have hEmb := isOpenEmbedding_petal (D := D) d
    rw [← hEmb.map_nhds_eq z]
    infer_instance

/-- Cardinality of `KInner` is at most continuum. -/
private theorem card_kInner_le_continuum : #KInner ≤ Cardinal.continuum := by
  have hle : #KInner ≤ #(ℝ × ℝ) :=
    Cardinal.mk_le_of_injective (f := fun z : KInner ↦ (z.val.val : ℝ × ℝ))
      (fun a b h ↦ Subtype.ext (Subtype.ext h))
  rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id,
    Cardinal.mul_eq_self Cardinal.aleph0_le_continuum] at hle
  exact hle

/-- Cardinality of `KnasterDowkerBouquet D` is continuum when `D` is nonempty of size ≤ `𝔠`. -/
theorem knasterBouquet_cardinal_eq_continuum {D : Type} [TopologicalSpace D] [Nonempty D]
    (hD : #D ≤ Cardinal.continuum) : #(KnasterDowkerBouquet D) = Cardinal.continuum := by
  apply le_antisymm
  · let e : KnasterDowkerBouquet D ↪ Unit ⊕ D ⊕ (D × KInner) :=
      ⟨fun x ↦ match x with
        | .apex => .inl ()
        | .base d => .inr (.inl d)
        | .petal d z => .inr (.inr (d, z)), by
        rintro (_ | _ | ⟨_, _⟩) (_ | _ | ⟨_, _⟩) h
        · rfl
        · cases h
        · cases h
        · cases h
        · cases h; rfl
        · cases h
        · cases h
        · cases h
        · cases h; rfl⟩
    calc #(KnasterDowkerBouquet D)
        ≤ #(Unit ⊕ D ⊕ (D × KInner)) := Cardinal.mk_le_of_injective e.injective
      _ = 1 + (#D + #D * #KInner) := by
          simp only [mk_sum, lift_eq_id, mk_fintype, Fintype.card_unique, Nat.cast_one, id_eq,
              mk_prod]
      _ ≤ 1 + (Cardinal.continuum + Cardinal.continuum * Cardinal.continuum) := by
          gcongr
          exact card_kInner_le_continuum
      _ = Cardinal.continuum := by
          rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum,
            Cardinal.add_eq_self Cardinal.aleph0_le_continuum,
            Cardinal.add_eq_right Cardinal.aleph0_le_continuum
              (le_trans Cardinal.one_le_aleph0 Cardinal.aleph0_le_continuum)]
  · obtain ⟨d⟩ := ‹Nonempty D›
    have hconn : IsPreconnected (univ : Set (KnasterDowkerBouquet D)) :=
      PreconnectedSpace.isPreconnected_univ
    have hr0 : (0 : ℝ) < d0 / 2 := half_pos d0_pos
    have hr1 : d0 / 2 < d0 := half_lt_self d0_pos
    have hcont : Continuous (apexBump (D := D) (d0 / 2)) := continuous_apexBump hr0 hr1
    have hsub : Icc (0 : ℝ) 1 ⊆ apexBump (D := D) (d0 / 2) '' univ := by
      have himg := hconn.image _ hcont.continuousOn
      refine himg.Icc_subset ⟨apex, mem_univ _, by simp only [apexBump]⟩
        ⟨base d, mem_univ _, by simp only [apexBump]⟩
    calc Cardinal.continuum
        = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real zero_lt_one).symm
      _ ≤ #(apexBump (D := D) (d0 / 2) '' univ) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #(univ : Set (KnasterDowkerBouquet D)) := Cardinal.mk_image_le
      _ = #(KnasterDowkerBouquet D) := Cardinal.mk_univ

/-! ### 1. `knaster-tychonoff-plank-bouquet` -/

theorem knasterTychonoffPlankBouquet_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace KnasterTychonoffPlankBouquet :=
  knasterBouquet_not_sequentiallyDiscreteSpace

theorem knasterTychonoffPlankBouquet_not_isMeagre_univ :
    ¬IsMeagre (univ : Set KnasterTychonoffPlankBouquet) :=
  knasterBouquet_not_isMeagre_univ

private theorem not_countable_tychonoffPlank :
    ¬Countable (OnePoint OmegaOne × OnePoint ℕ) := by
  intro h
  have h1 : Countable OmegaOne :=
    (show Injective (fun α : OmegaOne ↦ ((α : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ))) from
      fun _ _ he ↦ OnePoint.coe_injective (congrArg Prod.fst he)).countable
  have hle : #OmegaOne ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hle

theorem knasterTychonoffPlankBouquet_not_ccc :
    ¬(∀ S : Set (Set KnasterTychonoffPlankBouquet),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  knasterBouquet_not_ccc not_countable_tychonoffPlank

theorem knasterTychonoffPlankBouquet_not_lindelofSpace :
    ¬LindelofSpace KnasterTychonoffPlankBouquet :=
  knasterBouquet_not_lindelofSpace not_countable_tychonoffPlank

theorem knasterTychonoffPlankBouquet_not_countablyTightSpace :
    ¬CountablyTightSpace KnasterTychonoffPlankBouquet := by
  refine knasterBouquet_not_countablyTightSpace fun hCT ↦ ?_
  let A : Set (OnePoint OmegaOne × OnePoint ℕ) :=
    range fun α : OmegaOne ↦ ((α : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ))
  let p : OnePoint OmegaOne × OnePoint ℕ := (OnePoint.infty, ((0 : ℕ) : OnePoint ℕ))
  have hp : p ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU hpU
    obtain ⟨V, W, hV, _, hinfV, h0W, hVW⟩ := isOpen_prod_iff.mp hU _ _ hpU
    have hcomp : IsCompact (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V)ᶜ :=
      (OnePoint.isOpen_iff_of_mem' hinfV).mp hV |>.1
    have hbdd : BddAbove (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V)ᶜ := by
      have hcov : (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V)ᶜ ⊆
          ⋃ α : OmegaOne, Iio α := fun β _ ↦ mem_iUnion.mpr ⟨Order.succ β, Order.lt_succ β⟩
      obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun α : OmegaOne ↦ Iio α)
        (fun _ ↦ isOpen_Iio) hcov
      refine ⟨t.sup id, fun β hβ ↦ ?_⟩
      obtain ⟨α, hαt, hβα⟩ := mem_iUnion₂.mp (ht hβ)
      exact le_trans (le_of_lt hβα) (Finset.le_sup (f := id) hαt)
    obtain ⟨β, hβ⟩ := hbdd
    refine ⟨(((Order.succ β : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)),
      hVW ⟨?_, h0W⟩, mem_range_self _⟩
    by_contra hnot
    exact (Order.lt_succ β).not_ge (hβ hnot)
  obtain ⟨B, hBA, hBcount, hpB⟩ := hCT.out A p hp
  let emb : OmegaOne → OnePoint OmegaOne × OnePoint ℕ :=
    fun α ↦ ((α : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ))
  have hpre : (emb ⁻¹' B).Countable :=
    hBcount.preimage fun _ _ he ↦ OnePoint.coe_injective (congrArg Prod.fst he)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hpre
  let V : Set (OnePoint OmegaOne) := (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic β)ᶜ
  have hVopen : IsOpen V := by
    rw [OnePoint.isOpen_compl_image_coe]
    exact ⟨isClosed_Iic, OmegaOne.isCompact_Iic β⟩
  have hUV : IsOpen (V ×ˢ (univ : Set (OnePoint ℕ))) := hVopen.prod isOpen_univ
  have hpUV : p ∈ V ×ˢ (univ : Set (OnePoint ℕ)) := ⟨OnePoint.infty_notMem_image_coe, trivial⟩
  obtain ⟨q, hqUV, hqB⟩ := mem_closure_iff.mp hpB _ hUV hpUV
  obtain ⟨α, rfl⟩ := hBA hqB
  exact hqUV.1 ⟨α, hβ hqB, rfl⟩

theorem knasterTychonoffPlankBouquet_cardinal_eq_continuum :
    #KnasterTychonoffPlankBouquet = Cardinal.continuum := by
  refine knasterBouquet_cardinal_eq_continuum ?_
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
  have h1 : #(OnePoint OmegaOne) = Cardinal.aleph 1 := by
    change #(Option OmegaOne) = Cardinal.aleph 1
    rw [Cardinal.mk_option, OrdinalCardinalities.omegaOne,
      Cardinal.add_one_eq (Cardinal.aleph0_le_aleph 1)]
  have h2 : #(OnePoint ℕ) = Cardinal.aleph0 := by
    change #(Option ℕ) = Cardinal.aleph0
    rw [Cardinal.mk_option, Cardinal.mk_nat, Cardinal.add_one_eq le_rfl]
  rw [h1, h2, Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph 1) (Cardinal.aleph0_le_aleph 1)
    Cardinal.aleph0_ne_zero]
  exact Cardinal.aleph_one_le_continuum

/-! ### 6. `knaster-rudin-bouquet` -/

theorem knasterRudinBouquet_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace KnasterRudinBouquet :=
  knasterBouquet_not_sequentiallyDiscreteSpace

theorem knasterRudinBouquet_not_isMeagre_univ :
    ¬IsMeagre (univ : Set KnasterRudinBouquet) :=
  knasterBouquet_not_isMeagre_univ

theorem knasterRudinBouquet_not_ccc :
    ¬(∀ S : Set (Set KnasterRudinBouquet),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  knasterBouquet_not_ccc fun _h ↦
    Cardinal.aleph0_lt_continuum.not_ge
      (RudinDowker.continuum_le_cardinal.trans (Cardinal.mk_le_aleph0 (α := RudinDowker.Space)))

theorem knasterRudinBouquet_not_countablyTightSpace :
    ¬CountablyTightSpace KnasterRudinBouquet := by
  refine knasterBouquet_not_countablyTightSpace fun hCT ↦ ?_
  -- `RudinDowker.Space` is a P-space without isolated points (every countable set is closed).
  have hnotdisc : ¬DiscreteTopology RudinDowker.Space := fun _ ↦
    RudinDowker.not_countablyParacompactSpace inferInstance
  obtain ⟨U, hUnotopen⟩ : ∃ s : Set RudinDowker.Space, ¬IsOpen s := by
    by_contra h
    push Not at h
    exact hnotdisc (discreteTopology_iff_forall_isOpen.mpr h)
  have hnotclosed : ¬IsClosed Uᶜ := fun hc ↦ hUnotopen (isClosed_compl_iff.mp hc)
  have hne : (closure Uᶜ \ Uᶜ).Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hempty
    exact hnotclosed (closure_subset_iff_isClosed.mp hempty)
  obtain ⟨x, hxcl, hxnot⟩ := hne
  obtain ⟨B, hBU, hBcount, hxB⟩ := hCT.out Uᶜ x hxcl
  -- In a T1 P-space, every countable set is closed.
  have hBclosed : IsClosed B := by
    rw [← isOpen_compl_iff]
    have heq : Bᶜ = ⋂ y : B, ({(y : RudinDowker.Space)}ᶜ : Set RudinDowker.Space) := by
      ext z
      simp only [mem_compl_iff, mem_iInter, mem_singleton_iff, Subtype.forall]
      exact ⟨fun hz i hi hzi ↦ hz (hzi ▸ hi), fun h hz ↦ h z hz rfl⟩
    rw [heq]
    have _ : Countable B := hBcount.to_subtype
    exact PSpace.isOpen_iInter _ fun y ↦ isClosed_singleton.isOpen_compl
  exact hxnot (hBU (hBclosed.closure_eq ▸ hxB))

/-! ### 7. `knaster-nyikos-bouquet` -/

theorem knasterNyikosBouquet_not_sequentiallyDiscreteSpace (hdiam : Diamond) :
    ¬SequentiallyDiscreteSpace (KnasterNyikosBouquet hdiam) :=
  knasterBouquet_not_sequentiallyDiscreteSpace

theorem knasterNyikosBouquet_not_isMeagre_univ (hdiam : Diamond) :
    ¬IsMeagre (univ : Set (KnasterNyikosBouquet hdiam)) :=
  knasterBouquet_not_isMeagre_univ

theorem knasterNyikosBouquet_not_ccc (hdiam : Diamond) :
    ¬(∀ S : Set (Set (KnasterNyikosBouquet hdiam)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  knasterBouquet_not_ccc fun h ↦ by
    have hcard := NyikosDowker.cardinal_space_continuum hdiam
    have hle : #(NyikosDowker.Space hdiam) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
    rw [hcard] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle

theorem knasterNyikosBouquet_firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (KnasterNyikosBouquet hdiam) :=
  knasterBouquet_firstCountableTopology

theorem knasterNyikosBouquet_cardinal_eq_continuum (hdiam : Diamond) :
    #(KnasterNyikosBouquet hdiam) = Cardinal.continuum :=
  knasterBouquet_cardinal_eq_continuum (NyikosDowker.cardinal_space_continuum hdiam).le

end KnasterBouquets

/-! ## Section 2: Solomon scattered spaces (`solomon-scattered`, `double-solomon`) -/

section SolomonSpaces

open SolomonSystem.Space

private theorem countable_solomon_support (a : Solomon.system.Middle) :
    (Solomon.system.support a).Countable := by
  have hseq := Solomon.family_leftSequence a.2.property
  obtain ⟨u, _, _, _, hs⟩ := hseq
  have hsub : (fun x : SolomonInterval ↦ (x : ℝ)) '' Solomon.system.support a ⊆
      range u ∪ Solomon.reflect (a.1 : ℝ) '' range u := by
    rintro _ ⟨x, hx, rfl⟩
    change (x : ℝ) ∈ Solomon.realSupport (a.1 : ℝ) a.2.val at hx
    unfold Solomon.realSupport at hx
    rwa [hs]
  have hcount : (range u ∪ Solomon.reflect (a.1 : ℝ) '' range u).Countable :=
    (countable_range u).union ((countable_range u).image _)
  have hpre : ((fun x : SolomonInterval ↦ (x : ℝ)) ⁻¹'
      ((fun x : SolomonInterval ↦ (x : ℝ)) '' Solomon.system.support a)).Countable :=
    (hcount.mono hsub).preimage Subtype.val_injective
  rwa [preimage_image_eq _ Subtype.val_injective] at hpre

/-- `SolomonScattered` is first countable. -/
theorem solomonScattered_firstCountableTopology : FirstCountableTopology SolomonScattered := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | isolated y =>
    have hopen : IsOpen ({isolated y} : Set SolomonScattered) := ⟨by simp, by simp⟩
    have : 𝓝 (isolated y : SolomonScattered) = pure (isolated y) :=
      le_antisymm (le_pure_iff.mpr (hopen.mem_nhds rfl)) (pure_le_nhds _)
    rw [this]
    infer_instance
  | middle a =>
    let S := Solomon.system.support a
    have hS : S.Countable := countable_solomon_support a
    have _ : Countable S := hS.to_subtype
    let B : Finset S → Set SolomonScattered :=
      fun F ↦ insert (middle a) (isolated '' (S \ (Subtype.val '' (F : Set S))))
    have hbasis : (𝓝 (middle a : SolomonScattered)).HasBasis (fun _ : Finset S ↦ True) B := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨F, _, hFU⟩ ↦ ?_⟩⟩
      · obtain ⟨V, hVU, hVopen, haV⟩ := mem_nhds_iff.mp hU
        have hfin : (S \ isolated ⁻¹' V).Finite := hVopen.1 a haV
        have hfinS : ((Subtype.val : S → SolomonInterval) ⁻¹' (S \ isolated ⁻¹' V)).Finite :=
          hfin.preimage Subtype.val_injective.injOn
        refine ⟨hfinS.toFinset, trivial, fun y hy ↦ hVU ?_⟩
        rcases hy with rfl | ⟨z, ⟨hzS, hznot⟩, rfl⟩
        · exact haV
        · by_contra hzV
          exact hznot ⟨⟨z, hzS⟩, hfinS.mem_toFinset.mpr ⟨hzS, hzV⟩, rfl⟩
      · have hBopen : IsOpen (B F) := by
          refine ⟨fun b hb ↦ ?_, fun hap ↦ by simp [B] at hap⟩
          rcases hb with hba | ⟨_, _, hz⟩
          · cases hba
            refine (F.finite_toSet.image Subtype.val).subset fun z hz ↦ ?_
            by_contra hzF
            exact hz.2 (Or.inr ⟨z, ⟨hz.1, hzF⟩, rfl⟩)
          · cases hz
        exact mem_of_superset (hBopen.mem_nhds (mem_insert _ _)) hFU
    exact hbasis.isCountablyGenerated
  | apex =>
    let B : ℕ → Set SolomonScattered := fun n ↦ {x | 1 - 1 / (n + 1 : ℝ) < height x}
    have hbasis : (𝓝 (apex : SolomonScattered)).HasBasis (fun _ : ℕ ↦ True) B := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
      · obtain ⟨V, hVU, hVopen, hapV⟩ := mem_nhds_iff.mp hU
        obtain ⟨t, ht1, htV⟩ := hVopen.2 hapV
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr ht1)
        refine ⟨n, trivial, fun y hy ↦ hVU (htV y ?_)⟩
        have hy' : 1 - 1 / (n + 1 : ℝ) < height y := hy
        linarith
      · have hBopen : IsOpen (B n) := by
          refine ⟨fun a ha ↦ ?_, fun _ ↦ ⟨1 - 1 / (n + 1 : ℝ), by
            have : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
            linarith, fun x hx ↦ hx⟩⟩
          have hconv := Solomon.system.converges a (Ioi (1 - 1 / (n + 1 : ℝ))) isOpen_Ioi ha
          exact hconv.subset fun z hz ↦ ⟨hz.1, hz.2⟩
        have hap : (apex : SolomonScattered) ∈ B n := by
          change 1 - 1 / (n + 1 : ℝ) < 1
          have : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
          linarith
        exact mem_of_superset (hBopen.mem_nhds hap) hn
    exact hbasis.isCountablyGenerated

/-- `SolomonScattered` is not sequentially discrete. -/
theorem solomonScattered_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace SolomonScattered := by
  let u : ℕ → SolomonScattered :=
    fun n ↦ isolated ⟨1 - 1 / (n + 2 : ℝ), by
      constructor
      · have : (1 : ℝ) / (n + 2 : ℝ) ≤ 1 / 2 :=
          one_div_le_one_div_of_le (by norm_num) (by linarith)
        linarith
      · have : (0 : ℝ) < 1 / (n + 2 : ℝ) := by positivity
        linarith⟩
  refine not_sequentiallyDiscreteSpace_of_tendsto u apex ?_ (fun n h ↦ by cases h)
  rw [tendsto_nhds]
  intro U hU hap
  obtain ⟨t, ht1, htU⟩ := hU.2 hap
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (sub_pos.mpr ht1)
  refine Filter.eventually_atTop.mpr ⟨N, fun n hn ↦ htU (u n) ?_⟩
  change t < 1 - 1 / (n + 2 : ℝ)
  have hle : (1 : ℝ) / (n + 2 : ℝ) ≤ 1 / (N + 1 : ℝ) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast (show N + 1 ≤ n + 2 by omega))
  linarith

/-- `SolomonScattered` fails the countable chain condition. -/
theorem solomonScattered_not_ccc :
    ¬(∀ S : Set (Set SolomonScattered),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have hIoo_uncount : ¬Countable SolomonInterval := by
    intro h
    have hle : #SolomonInterval ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hcard : #SolomonInterval = Cardinal.continuum := Cardinal.mk_Ioo_real zero_lt_one
    rw [hcard] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  refine not_ccc_of_uncountable_disjoint_open hIoo_uncount
    (fun x : SolomonInterval ↦ ({isolated x} : Set SolomonScattered))
    (fun _ ↦ ⟨by simp, by simp⟩)
    (fun x ↦ singleton_nonempty _)
    (fun x y hxy ↦ disjoint_singleton.mpr fun h ↦ hxy (by cases h; rfl))

/-- `SolomonScattered` is not pseudocompact. -/
theorem solomonScattered_not_pseudocompactSpace : ¬PseudocompactSpace SolomonScattered := by
  classical
  let seq : ℕ → SolomonInterval := fun n ↦
    ⟨1 / (n + 2 : ℝ), by positivity, by
      have : (1 : ℝ) / (n + 2 : ℝ) ≤ 1 / 2 :=
        one_div_le_one_div_of_le (by norm_num) (by linarith)
      linarith⟩
  have hseq_inj : Injective seq := by
    intro m n h
    have hval := congrArg Subtype.val h
    simp only [seq] at hval
    have hden : (m + 2 : ℝ) = (n + 2 : ℝ) := by
      have hm : (m + 2 : ℝ) ≠ 0 := by positivity
      have hn : (n + 2 : ℝ) ≠ 0 := by positivity
      field_simp at hval
      linarith
    exact_mod_cast (by linarith : (m : ℝ) = n)
  let f : SolomonScattered → ℝ := fun x ↦
    match x with
    | isolated y => if h : ∃ n, seq n = y then (h.choose : ℝ) else 0
    | _ => 0
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    cases x with
    | isolated y =>
      have hopen : IsOpen ({isolated y} : Set SolomonScattered) := ⟨by simp, by simp⟩
      have hnhds : 𝓝 (isolated y : SolomonScattered) = pure (isolated y) :=
        le_antisymm (le_pure_iff.mpr (hopen.mem_nhds rfl)) (pure_le_nhds _)
      rw [ContinuousAt, hnhds, Filter.tendsto_pure_left]
      exact fun _ h ↦ mem_of_mem_nhds h
    | apex =>
      have hopen : IsOpen ({y : SolomonScattered | (1 / 2 : ℝ) < height y}) := by
        refine ⟨fun a ha ↦ ?_, fun _ ↦ ⟨1 / 2, by norm_num, fun _ hy ↦ hy⟩⟩
        exact (Solomon.system.converges a (Ioi (1 / 2)) isOpen_Ioi ha).subset fun _ hz ↦
          ⟨hz.1, hz.2⟩
      have hnhds : {y : SolomonScattered | (1 / 2 : ℝ) < height y} ∈ 𝓝 (apex : SolomonScattered) :=
        hopen.mem_nhds (by change (1 / 2 : ℝ) < 1; norm_num)
      refine (continuousAt_const (y := (0 : ℝ))).congr
        (Filter.eventuallyEq_iff_exists_mem.mpr ⟨_, hnhds, fun y hy ↦ ?_⟩)
      cases y with
      | isolated z =>
        simp only [f]
        split_ifs with h
        · obtain ⟨n, rfl⟩ := h
          have hle : (1 : ℝ) / (n + 2 : ℝ) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith)
          exact absurd hy (not_lt.mpr hle)
        · rfl
      | middle _ => rfl
      | apex => rfl
    | middle a =>
      have hpos : (0 : ℝ) < (Solomon.system.level a : ℝ) := (Solomon.system.level a).property.1
      have hconv := Solomon.system.converges a (Ioi ((Solomon.system.level a : ℝ) / 2)) isOpen_Ioi
        (half_lt_self hpos)
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hpos)
      have hfin_seq : (Solomon.system.support a ∩ range seq).Finite := by
        have hsub : Solomon.system.support a ∩ range seq ⊆
            (Solomon.system.support a \
              (fun z : SolomonInterval ↦ (z : ℝ)) ⁻¹' Ioi ((Solomon.system.level a : ℝ) / 2)) ∪
            (seq '' Iio N) := by
          rintro z ⟨hzS, n, rfl⟩
          by_cases hn : n < N
          · exact Or.inr ⟨n, hn, rfl⟩
          · left
            refine ⟨hzS, not_lt.mpr ?_⟩
            change (1 : ℝ) / (n + 2 : ℝ) ≤ (Solomon.system.level a : ℝ) / 2
            have hle : (1 : ℝ) / (n + 2 : ℝ) ≤ 1 / (N + 1 : ℝ) :=
              one_div_le_one_div_of_le (by positivity)
                (by exact_mod_cast (show N + 1 ≤ n + 2 by omega))
            exact hle.trans hN.le
        exact (hconv.union ((finite_Iio N).image seq)).subset hsub
      let U : Set SolomonScattered :=
        insert (middle a) (isolated '' (Solomon.system.support a \ range seq))
      have hUopen : IsOpen U := by
        refine ⟨fun b hb ↦ ?_, fun hap ↦ by simp [U] at hap⟩
        rcases hb with hba | ⟨_, _, hz⟩
        · cases hba
          refine hfin_seq.subset fun z hz ↦ ⟨hz.1, ?_⟩
          by_contra hnot
          exact hz.2 (Or.inr ⟨z, ⟨hz.1, hnot⟩, rfl⟩)
        · cases hz
      refine (continuousAt_const (y := (0 : ℝ))).congr
        (Filter.eventuallyEq_iff_exists_mem.mpr
          ⟨U, hUopen.mem_nhds (mem_insert _ _), fun y hy ↦ ?_⟩)
      rcases hy with rfl | ⟨z, ⟨_, hznot⟩, rfl⟩
      · rfl
      · simp only [f]
        split_ifs with h
        · exact (hznot h).elim
        · rfl
  intro hpseudo
  obtain ⟨M, hM⟩ := (hpseudo.bddAbove_and_bddBelow_range ⟨f, hf_cont⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hmem : (n : ℝ) ∈ range (⟨f, hf_cont⟩ : C(SolomonScattered, ℝ)) := by
    refine ⟨isolated (seq n), ?_⟩
    simp only [ContinuousMap.coe_mk, f]
    split_ifs with h
    · exact congrArg Nat.cast (hseq_inj h.choose_spec)
    · exact (h ⟨n, rfl⟩).elim
  linarith [hM hmem]

/-- `SolomonScattered` has cardinality continuum. -/
theorem solomonScattered_cardinal_eq_continuum : #SolomonScattered = Cardinal.continuum := by
  have hIoo_card : #SolomonInterval = Cardinal.continuum := Cardinal.mk_Ioo_real zero_lt_one
  apply le_antisymm
  · have hMiddle : #Solomon.system.Middle ≤ Cardinal.continuum := by
      have hfam (r : SolomonInterval) : #(Solomon.family r) ≤ Cardinal.continuum := by
        let g : Solomon.family r → (ℕ → ℝ) := fun s ↦
          (Solomon.family_leftSequence s.property).choose
        have hg_inj : Injective g := by
          intro s₁ s₂ heq
          apply Subtype.ext
          have h1 := (Solomon.family_leftSequence s₁.property).choose_spec.2.2.2
          have h2 := (Solomon.family_leftSequence s₂.property).choose_spec.2.2.2
          rw [← h1, ← h2]
          exact congrArg range heq
        calc #(Solomon.family r)
            ≤ #(ℕ → ℝ) := Cardinal.mk_le_of_injective hg_inj
          _ = Cardinal.continuum ^ Cardinal.aleph0 := by simp only [mk_pi, mk_real, prod_const,
              lift_eq_id, id_eq, mk_eq_aleph0, continuum_power_aleph0]
          _ = Cardinal.continuum := Cardinal.continuum_power_aleph0
      calc #Solomon.system.Middle
          = Cardinal.sum (fun r : SolomonInterval ↦ #(Solomon.family r)) := Cardinal.mk_sigma _
        _ ≤ Cardinal.sum (fun _ : SolomonInterval ↦ Cardinal.continuum) :=
            Cardinal.sum_le_sum _ _ hfam
        _ = #SolomonInterval * Cardinal.continuum := by simp only [sum_const, lift_eq_id, id_eq]
        _ = Cardinal.continuum * Cardinal.continuum := by rw [hIoo_card]
        _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    let e : SolomonScattered ↪ Unit ⊕ SolomonInterval ⊕ Solomon.system.Middle :=
      ⟨fun x ↦ match x with
        | .apex => .inl ()
        | .isolated y => .inr (.inl y)
        | .middle a => .inr (.inr a), by
        rintro (_ | _ | _) (_ | _ | _) h
        · cases h; rfl
        · cases h
        · cases h
        · cases h
        · cases h; rfl
        · cases h
        · cases h
        · cases h
        · rfl⟩
    calc #SolomonScattered
        ≤ #(Unit ⊕ SolomonInterval ⊕ Solomon.system.Middle) :=
            Cardinal.mk_le_of_injective e.injective
      _ = 1 + (#SolomonInterval + #Solomon.system.Middle) := by simp only [mk_sum, lift_eq_id,
          mk_fintype, Fintype.card_unique, Nat.cast_one, id_eq]
      _ ≤ 1 + (Cardinal.continuum + Cardinal.continuum) := by
          rw [hIoo_card]
          gcongr
      _ = Cardinal.continuum := by
          rw [Cardinal.add_eq_self Cardinal.aleph0_le_continuum,
            Cardinal.add_eq_right Cardinal.aleph0_le_continuum
              (le_trans Cardinal.one_le_aleph0 Cardinal.aleph0_le_continuum)]
  · calc Cardinal.continuum
        = #SolomonInterval := hIoo_card.symm
      _ ≤ #SolomonScattered :=
          Cardinal.mk_le_of_injective (f := isolated) (fun _ _ h ↦ by cases h; rfl)

/-- `ScatteredDoubleSolomon.Space` is first countable. -/
theorem doubleSolomon_firstCountableTopology :
    FirstCountableTopology ScatteredDoubleSolomon.Space := by
  have _ : FirstCountableTopology SolomonScattered := solomonScattered_firstCountableTopology
  exact IsInducing.firstCountableTopology
    (f := (Subtype.val : ScatteredDoubleSolomon.Space → SolomonScattered × ℝ)) ⟨rfl⟩

/-- `ScatteredDoubleSolomon.Space` is not sequentially discrete. -/
theorem doubleSolomon_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace ScatteredDoubleSolomon.Space := by
  intro h
  refine solomonScattered_not_sequentiallyDiscreteSpace ⟨fun u x hu ↦ ?_⟩
  have hEmb := DoubleGraph.isClosedEmbedding_lower ScatteredDoubleSolomon.displacement
  have hu' := (hEmb.continuous.tendsto x).comp hu
  exact (h.eventually_eq_of_tendsto _ _ hu').mono fun n hn ↦ hEmb.injective hn

/-- `ScatteredDoubleSolomon.Space` fails the countable chain condition. -/
theorem doubleSolomon_not_ccc :
    ¬(∀ S : Set (Set ScatteredDoubleSolomon.Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have hIoo_uncount : ¬Countable (Ioo (0 : ℝ) (1 / 2)) := by
    intro h
    have hle : #(Ioo (0 : ℝ) (1 / 2)) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Cardinal.mk_Ioo_real (by norm_num : (0 : ℝ) < 1 / 2)] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  let pt : Ioo (0 : ℝ) (1 / 2) → ScatteredDoubleSolomon.Space := fun x ↦
    DoubleGraph.lower ScatteredDoubleSolomon.displacement
      (isolated ⟨x.val, x.property.1, lt_trans x.property.2 (by norm_num)⟩)
  have hopen (x : Ioo (0 : ℝ) (1 / 2)) : IsOpen ({pt x} : Set ScatteredDoubleSolomon.Space) := by
    let iso : SolomonScattered :=
      isolated ⟨x.val, x.property.1, lt_trans x.property.2 (by norm_num)⟩
    have hiso : IsOpen ({iso} : Set SolomonScattered) := ⟨by simp, by simp⟩
    have heq : ({pt x} : Set ScatteredDoubleSolomon.Space) =
        Subtype.val ⁻¹' (({iso} : Set SolomonScattered) ×ˢ (univ : Set ℝ)) := by
      ext ⟨⟨y, r⟩, hy⟩
      simp only [mem_singleton_iff, mem_preimage, mem_prod, mem_univ, and_true, pt,
        DoubleGraph.lower]
      constructor
      · intro h
        exact congrArg (fun z : ScatteredDoubleSolomon.Space ↦ z.val.1) h
      · intro h
        apply Subtype.ext
        apply Prod.ext h
        rcases hy with hr | hr
        · exact hr
        · rw [hr, h]
          change max (x.val - 1 / 2 : ℝ) 0 = 0
          exact max_eq_right (by linarith [x.property.2])
    rw [heq]
    exact (hiso.prod isOpen_univ).preimage continuous_subtypeVal
  refine not_ccc_of_uncountable_disjoint_open hIoo_uncount
    (fun x ↦ {pt x}) hopen (fun _ ↦ singleton_nonempty _)
    (fun x y hxy ↦ disjoint_singleton.mpr fun h ↦ hxy ?_)
  have h1 := congrArg (fun z : ScatteredDoubleSolomon.Space ↦ z.val.1) h
  have h2 := congrArg (fun w : SolomonInterval ↦ w.val) (isolated.inj h1)
  exact Subtype.ext h2

/-- `ScatteredDoubleSolomon.Space` is not pseudocompact. -/
theorem doubleSolomon_not_pseudocompactSpace :
    ¬PseudocompactSpace ScatteredDoubleSolomon.Space := by
  intro hpseudo
  refine solomonScattered_not_pseudocompactSpace ⟨fun f ↦ ?_⟩
  let g : C(ScatteredDoubleSolomon.Space, ℝ) :=
    ⟨fun z ↦ f z.val.1, f.continuous.comp (continuous_fst.comp continuous_subtypeVal)⟩
  have hsub : range f ⊆ range g := by
    rintro _ ⟨x, rfl⟩
    exact ⟨DoubleGraph.lower ScatteredDoubleSolomon.displacement x, rfl⟩
  have hbdd := hpseudo.bddAbove_and_bddBelow_range g
  exact ⟨hbdd.1.mono hsub, hbdd.2.mono hsub⟩

/-- `ScatteredDoubleSolomon.Space` has cardinality continuum. -/
theorem doubleSolomon_cardinal_eq_continuum :
    #ScatteredDoubleSolomon.Space = Cardinal.continuum := by
  apply le_antisymm
  · calc #ScatteredDoubleSolomon.Space
        ≤ #(SolomonScattered × ℝ) := Cardinal.mk_le_of_injective Subtype.val_injective
      _ = #SolomonScattered * #ℝ := by simp only [mk_prod, lift_eq_id, id_eq]
      _ = Cardinal.continuum * Cardinal.continuum := by
          rw [solomonScattered_cardinal_eq_continuum, Cardinal.mk_real]
      _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · calc Cardinal.continuum
        = #SolomonScattered := solomonScattered_cardinal_eq_continuum.symm
      _ ≤ #ScatteredDoubleSolomon.Space :=
          Cardinal.mk_le_of_injective
            (DoubleGraph.isClosedEmbedding_lower ScatteredDoubleSolomon.displacement).injective

end SolomonSpaces

/-! ## Section 3: Hewitt condensed spaces -/

section HewittSpaces

/-- `RudinDowker.Space` is not countably tight (being a non-discrete T₁ P-space). -/
private theorem not_countablyTightSpace_rudinDowker : ¬CountablyTightSpace RudinDowker.Space := by
  intro hCT
  have hnotdisc : ¬DiscreteTopology RudinDowker.Space := fun _ ↦
    RudinDowker.not_countablyParacompactSpace inferInstance
  obtain ⟨U, hUnotopen⟩ : ∃ s : Set RudinDowker.Space, ¬IsOpen s := by
    by_contra h
    push Not at h
    exact hnotdisc (discreteTopology_iff_forall_isOpen.mpr h)
  have hnotclosed : ¬IsClosed Uᶜ := fun hc ↦ hUnotopen (isClosed_compl_iff.mp hc)
  have hne : (closure Uᶜ \ Uᶜ).Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hempty
    exact hnotclosed (closure_subset_iff_isClosed.mp hempty)
  obtain ⟨x, hxcl, hxnot⟩ := hne
  obtain ⟨B, hBU, hBcount, hxB⟩ := hCT.out Uᶜ x hxcl
  have hBclosed : IsClosed B := by
    rw [← isOpen_compl_iff]
    have heq : Bᶜ = ⋂ y : B, ({(y : RudinDowker.Space)}ᶜ : Set RudinDowker.Space) := by
      ext z
      simp only [mem_compl_iff, mem_iInter, mem_singleton_iff, Subtype.forall]
      exact ⟨fun hz i hi hzi ↦ hz (hzi ▸ hi), fun h hz ↦ h z hz rfl⟩
    rw [heq]
    have _ : Countable B := hBcount.to_subtype
    exact PSpace.isOpen_iInter _ fun y ↦ isClosed_singleton.isOpen_compl
  exact hxnot (hBU (hBclosed.closure_eq ▸ hxB))

/-- `HewittCondensedRudinArc` is not countably tight. -/
theorem hewittCondensedRudinArc_not_countablyTightSpace :
    ¬CountablyTightSpace HewittCondensedRudinArc :=
  not_countablyTightSpace_of_isEmbedding
    (HewittBaseCondensation.isClosedEmbedding_base (B := RudinArcSpace)).isEmbedding
    (not_countablyTightSpace_of_isEmbedding
      CompleteArcSpace.isClosedEmbedding_vertex.isEmbedding
      not_countablyTightSpace_rudinDowker)

/-- `HewittCondensedRudinArc` fails the countable chain condition. -/
theorem hewittCondensedRudinArc_not_ccc :
    ¬(∀ S : Set (Set HewittCondensedRudinArc),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  obtain ⟨W, hWopen, hWpre, π, hπcont, hπbase⟩ :=
    HewittBaseCondensation.exists_open_retraction_of_isOpen
      (attach := HewittBaseCondensation.pairs RudinArcSpace) (U := (univ : Set RudinArcSpace))
      isOpen_univ
  obtain ⟨x₀⟩ := (inferInstance : Nonempty RudinDowker.Space)
  let ι := {y : RudinDowker.Space // y ≠ x₀}
  have hι : ¬Countable ι := by
    intro h
    have hcountR : Countable RudinDowker.Space := by
      classical
      let f : RudinDowker.Space → Option ι := fun y ↦
        if hy : y = x₀ then none else some ⟨y, hy⟩
      have hf : Injective f := by
        intro a b hab
        by_cases ha : a = x₀ <;> by_cases hb : b = x₀
        · rw [ha, hb]
        · simp only [f, ha, hb, ↓reduceDIte, reduceCtorEq] at hab
        · simp only [f, ha, hb, ↓reduceDIte, reduceCtorEq] at hab
        · simp only [f, ha, hb, ↓reduceDIte, Option.some.injEq] at hab
          exact congrArg Subtype.val hab
      exact hf.countable
    exact Cardinal.aleph0_lt_continuum.not_ge
      (RudinDowker.continuum_le_cardinal.trans (Cardinal.mk_le_aleph0 (α := RudinDowker.Space)))
  let edgeOf (y : ι) : CompleteArcSpace.Edge RudinDowker.Space := ⟨(x₀, y.val), y.property.symm⟩
  let V (y : ι) : Set RudinArcSpace := range (CompleteArcSpace.edgePt (edgeOf y))
  let U (y : ι) : Set HewittCondensedRudinArc :=
    Subtype.val '' (π ⁻¹' (Subtype.val ⁻¹' V y))
  have hUopen (y : ι) : IsOpen (U y) :=
    hWopen.isOpenMap_subtypeVal _
      (((CompleteArcSpace.isOpenEmbedding_edgePt (edgeOf y)).isOpen_range.preimage
        continuous_subtypeVal).preimage hπcont)
  have hUne (y : ι) : (U y).Nonempty := by
    let p : RudinArcSpace :=
      CompleteArcSpace.edgePt (edgeOf y) ⟨1 / 2, by norm_num, by norm_num⟩
    have hpV : p ∈ V y := mem_range_self _
    have hpW : HewittBaseCondensation.base (HewittBaseCondensation.pairs RudinArcSpace) p ∈ W := by
      change p ∈ HewittBaseCondensation.base (HewittBaseCondensation.pairs RudinArcSpace) ⁻¹' W
      rw [hWpre]; trivial
    refine ⟨_, ⟨⟨_, hpW⟩, ?_, rfl⟩⟩
    change (π ⟨_, hpW⟩).val ∈ V y
    rw [hπbase ⟨p, trivial⟩]
    exact hpV
  have hUdisj : Pairwise (Disjoint on U) := by
    intro y₁ y₂ hne
    rw [Function.onFun, Set.disjoint_left]
    rintro _ ⟨w₁, hw₁, rfl⟩ ⟨w₂, hw₂, hw_eq⟩
    have hweq : w₁ = w₂ := Subtype.ext hw_eq.symm
    subst hweq
    obtain ⟨t₁, ht₁⟩ := hw₁
    obtain ⟨t₂, ht₂⟩ := hw₂
    have heq := ht₁.trans ht₂.symm
    have hedge : edgeOf y₁ = edgeOf y₂ := by
      unfold CompleteArcSpace.edgePt at heq
      exact (Prod.mk.inj (Sum.inr.inj heq)).1
    exact hne (Subtype.ext
      (congrArg (fun e : CompleteArcSpace.Edge RudinDowker.Space ↦ e.val.2) hedge))
  exact not_ccc_of_uncountable_disjoint_open hι U hUopen hUne hUdisj

/-- A connected T₁ locally connected space that fails CCC has no countable dispersion set. -/
theorem not_hasCountableDispersionSet_of_not_ccc {X : Type*} [TopologicalSpace X]
    [T1Space X] [PreconnectedSpace X] [LocallyConnectedSpace X]
    (hnotccc : ¬(∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :
    ¬HasCountableDispersionSet X := by
  intro ⟨D, hDcount, hDtd⟩
  have hS : ∃ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) ∧
      S.PairwiseDisjoint id ∧ ¬S.Countable := by
    by_contra h
    push Not at h
    exact hnotccc h
  obtain ⟨S, hSopen, hSdisj, hSuncount⟩ := hS
  let hit : Set (Set X) := {s ∈ S | (s ∩ D).Nonempty}
  have hhit_count : hit.Countable := by
    let f : hit → D := fun s ↦ ⟨s.property.2.choose, s.property.2.choose_spec.2⟩
    have hf : Injective f := by
      intro s₁ s₂ h
      apply Subtype.ext
      by_contra hne
      have h1 := s₁.property.2.choose_spec.1
      have h2 := s₂.property.2.choose_spec.1
      have heq : s₁.property.2.choose = s₂.property.2.choose := congrArg Subtype.val h
      exact Set.disjoint_left.mp (hSdisj s₁.property.1 s₂.property.1 hne) h1 (heq ▸ h2)
    have _ : Countable D := hDcount.to_subtype
    exact hf.countable
  obtain ⟨s₁, hs₁S, hs₁not⟩ : ∃ s ∈ S, s ∉ hit := by
    by_contra h
    push Not at h
    exact hSuncount (hhit_count.mono h)
  obtain ⟨s₂, hs₂S, hs₂ne⟩ : ∃ s ∈ S, s ≠ s₁ := by
    by_contra h
    push Not at h
    exact hSuncount ((finite_singleton s₁).countable.mono fun s hs ↦ h s hs)
  have hs₁_disj_D : Disjoint s₁ D := by
    rw [Set.disjoint_iff_inter_eq_empty]
    by_contra hne
    exact hs₁not ⟨hs₁S, Set.ne_empty_iff_nonempty.mp hne⟩
  obtain ⟨x, hxs₁⟩ := (hSopen s₁ hs₁S).2
  let V := connectedComponentIn s₁ x
  have hVsub : V ⊆ s₁ := connectedComponentIn_subset s₁ x
  have hVopen : IsOpen V := (hSopen s₁ hs₁S).1.connectedComponentIn
  have hVconn : IsPreconnected V := isPreconnected_connectedComponentIn
  have hxV : x ∈ V := mem_connectedComponentIn hxs₁
  have hVnt : ¬V.Subsingleton := by
    intro hsub
    have hVeq : V = {x} := Subset.antisymm (fun y hy ↦ hsub hy hxV) (singleton_subset_iff.mpr hxV)
    have hclopen : IsClopen V := ⟨hVeq ▸ isClosed_singleton, hVopen⟩
    rcases isClopen_iff.mp hclopen with hemp | huniv
    · exact (hemp ▸ hxV : x ∈ (∅ : Set X))
    · obtain ⟨y, hys₂⟩ := (hSopen s₂ hs₂S).2
      have hys₁ : y ∈ s₁ := hVsub (huniv.symm ▸ mem_univ y)
      exact Set.disjoint_left.mp (hSdisj hs₁S hs₂S hs₂ne.symm) hys₁ hys₂
  have hVsubD : V ⊆ Dᶜ := hVsub.trans hs₁_disj_D.subset_compl_right
  exact hVnt (hDtd V hVsubD hVconn)

/-- `HewittCondensedRudinArc` has no countable dispersion set. -/
theorem hewittCondensedRudinArc_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet HewittCondensedRudinArc :=
  not_hasCountableDispersionSet_of_not_ccc hewittCondensedRudinArc_not_ccc

/-- Every Hewitt base condensation is meagre (hence not of second category). -/
theorem hewittCondensedRudinArc_not_secondCategory :
    ¬¬IsMeagre (univ : Set HewittCondensedRudinArc) := by
  open HewittBaseCondensation in
  refine not_not.mpr ?_
  let attach := pairs RudinArcSpace
  have hcov : (univ : Set HewittCondensedRudinArc) ⊆
      range (base attach) ∪ ⋃ n : ℤ, range (bandMap attach n) := by
    rw [range_base_union_iUnion_band]
  let S : Set (Set HewittCondensedRudinArc) :=
    insert (range (base attach)) (range fun n : ℤ ↦ range (bandMap attach n))
  have hScount : S.Countable := (countable_range _).insert _
  have hpos_points : ∀ (U : Set BernsteinNiemytzkiCorkscrew.Space),
      IsOpen U → DoubleJones.Space.pos ∈ U → ∀ m : ℤ, ∃ k > m, ∃ y,
        DoubleJones.Space.point k y ∈ U := by
    intro U hU hpos m
    have hpre : IsOpen (BernsteinNiemytzkiCorkscrew.gluing.quotient ⁻¹' U) :=
      hU.preimage BernsteinNiemytzkiCorkscrew.gluing.isQuotientMap.continuous
    obtain ⟨M, hM⟩ := hpre.2.2 hpos
    let n : ℤ := max M (2 * max m 0 + 4)
    have hmem : BernsteinNiemytzkiCorkscrew.gluing.quotient
        (DoubleJones.Raw.layer n (Niemytzki.axisPt 0)) ∈ U := hM n (le_max_left _ _) _
    refine ⟨BernsteinNiemytzkiCorkscrew.gluing.slot n (Niemytzki.axisPt 0), ?_,
      Niemytzki.axisPt 0, hmem⟩
    have hn : 2 * max m 0 + 4 ≤ n := le_max_right _ _
    have hm : m ≤ max m 0 := le_max_left m 0
    have h0 : 0 ≤ max m 0 := le_max_right m 0
    unfold DoubleJones.Data.slot
    split_ifs <;> omega
  have hSnd : ∀ s ∈ S, IsNowhereDense s := by
    rintro s (rfl | ⟨n, rfl⟩)
    · rw [IsNowhereDense, isClosedEmbedding_base.isClosed_range.closure_eq,
        eq_empty_iff_forall_notMem]
      rintro x hx
      obtain ⟨b, hb⟩ := interior_subset hx
      let i := attach.symm (.base b, .base b)
      have hcopy_pos : copy attach i .pos = x := by
        change Condensed.mk (attach i).1 = x
        simp only [i, Equiv.apply_symm_apply]
        exact hb
      have hpre_open : IsOpen (copy attach i ⁻¹' interior (range (base attach))) :=
        isOpen_interior.preimage (continuous_copy i)
      obtain ⟨k, _, y, hky⟩ := hpos_points _ hpre_open (by rwa [mem_preimage, hcopy_pos]) 0
      obtain ⟨b', hb'⟩ := interior_subset hky
      cases hb'
    · rw [IsNowhereDense, (closedEmbedding_bandMap n).isClosed_range.closure_eq,
        eq_empty_iff_forall_notMem]
      rintro x hx
      let i := attach.symm (x.toRaw, x.toRaw)
      have hcopy_pos : copy attach i .pos = x := by
        change Condensed.mk (attach i).1 = x
        simp only [i, Equiv.apply_symm_apply]
      have hpre_open : IsOpen (copy attach i ⁻¹' interior (range (bandMap attach n))) :=
        isOpen_interior.preimage (continuous_copy i)
      obtain ⟨k, hk, y, hky⟩ := hpos_points _ hpre_open (by rwa [mem_preimage, hcopy_pos])
        (max n ((n + 1) / 2) + 2)
      obtain ⟨⟨j, z⟩, hz⟩ := interior_subset hky
      change Condensed.mk (.cork j (BernsteinNiemytzkiCorkscrew.gluing.slot n z) z) =
        Condensed.mk (.cork i k y) at hz
      have hslot := (RawPoint.cork.inj (Condensed.mk.inj hz)).2.1
      have hle : BernsteinNiemytzkiCorkscrew.gluing.slot n z ≤ max n ((n + 1) / 2) := by
        unfold DoubleJones.Data.slot
        split_ifs <;> omega
      omega
  refine isMeagre_iff_countable_union_isNowhereDense.mpr ⟨S, hSnd, hScount, ?_⟩
  intro x _
  rcases hcov (mem_univ x) with hx | hx
  · exact mem_sUnion.mpr ⟨range (base attach), mem_insert _ _, hx⟩
  · obtain ⟨n, hxn⟩ := mem_iUnion.mp hx
    exact mem_sUnion.mpr ⟨range (bandMap attach n), mem_insert_of_mem _ (mem_range_self n), hxn⟩

/-! ### 21. `hewitt-condensed-corkscrew` -/

/-- `HewittCondensedCorkscrew.Space` is not countably tight. -/
theorem hewittCondensedCorkscrew_not_countablyTightSpace :
    ¬CountablyTightSpace HewittCondensedCorkscrew.Space := by
  refine not_countablyTightSpace_of_isEmbedding
    (HewittCondensedCorkscrew.closedEmbedding_chart ⊥ 0).isEmbedding fun hCT ↦ ?_
  let emb : OmegaOne → DeletedTychonoffPlank := fun α ↦
    DeletedTychonoffPlank.mkCoe α ((0 : ℕ) : OnePoint ℕ)
  let p : DeletedTychonoffPlank := DeletedTychonoffPlank.mkNat OnePoint.infty 0
  have hp : p ∈ closure (range emb) := by
    rw [mem_closure_iff]
    intro U hU hpU
    obtain ⟨W, hWopen, rfl⟩ := isOpen_induced_iff.mp hU
    obtain ⟨V₁, V₂, hV₁, _, hinfV₁, h0V₂, hV₁₂⟩ := isOpen_prod_iff.mp hWopen _ _ hpU
    have hcomp : IsCompact (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V₁)ᶜ :=
      (OnePoint.isOpen_iff_of_mem' hinfV₁).mp hV₁ |>.1
    have hcov : (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' V₁)ᶜ ⊆
        ⋃ α : OmegaOne, Iio α := fun β _ ↦ mem_iUnion.mpr ⟨Order.succ β, Order.lt_succ β⟩
    obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun α : OmegaOne ↦ Iio α)
      (fun _ ↦ isOpen_Iio) hcov
    let β := t.sup id
    refine ⟨emb (Order.succ β), hV₁₂ ⟨?_, h0V₂⟩, mem_range_self _⟩
    by_contra hnot
    obtain ⟨α, hαt, hβα⟩ := mem_iUnion₂.mp (ht hnot)
    exact (Order.lt_succ β).not_ge (le_trans (le_of_lt hβα) (Finset.le_sup (f := id) hαt))
  obtain ⟨B, hBsub, hBcount, hpB⟩ := hCT.out (range emb) p hp
  have hpre : (emb ⁻¹' B).Countable := hBcount.preimage fun a b h ↦ by
    have := congrArg (fun z : DeletedTychonoffPlank ↦ z.val.1) h
    exact OnePoint.coe_injective this
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hpre
  let V : Set (OnePoint OmegaOne) := (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic β)ᶜ
  have hVopen : IsOpen V := by
    rw [OnePoint.isOpen_compl_image_coe]
    exact ⟨isClosed_Iic, OmegaOne.isCompact_Iic β⟩
  let U : Set DeletedTychonoffPlank := Subtype.val ⁻¹' (V ×ˢ (univ : Set (OnePoint ℕ)))
  have hUopen : IsOpen U := (hVopen.prod isOpen_univ).preimage continuous_subtypeVal
  have hpU : p ∈ U := ⟨OnePoint.infty_notMem_image_coe, trivial⟩
  obtain ⟨q, hqU, hqB⟩ := mem_closure_iff.mp hpB U hUopen hpU
  obtain ⟨α, rfl⟩ := hBsub hqB
  exact hqU.1 ⟨α, hβ hqB, rfl⟩

/-- `HewittCondensedCorkscrew.Space` is not sequentially discrete. -/
theorem hewittCondensedCorkscrew_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace HewittCondensedCorkscrew.Space := by
  let embFn := HewittCondensedCorkscrew.copy ⊥ ∘ TychonoffCorkscrew.gluing.chart 0
  have emb : IsClosedEmbedding embFn := HewittCondensedCorkscrew.closedEmbedding_chart ⊥ 0
  let u : ℕ → DeletedTychonoffPlank := fun n ↦
    DeletedTychonoffPlank.mkCoe ⊥ (n : OnePoint ℕ)
  let p : DeletedTychonoffPlank := DeletedTychonoffPlank.mkCoe ⊥ OnePoint.infty
  have hu : Tendsto u atTop (𝓝 p) := by
    rw [tendsto_subtype_rng, nhds_prod_eq, tendsto_prod_iff']
    refine ⟨tendsto_const_nhds, ?_⟩
    rw [tendsto_nhds]
    intro U hU hinf
    have hcomp : IsCompact (((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ :=
      (OnePoint.isOpen_iff_of_mem' hinf).mp hU |>.1
    have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ.Finite := hcomp.finite_of_discrete
    obtain ⟨N, hN⟩ := hfin.bddAbove
    exact Filter.eventually_atTop.mpr ⟨N + 1, fun n hn ↦ by
      by_contra hnot
      exact absurd (hN hnot) (by omega)⟩
  refine not_sequentiallyDiscreteSpace_of_tendsto (embFn ∘ u) (embFn p)
    ((emb.continuous.tendsto p).comp hu) (fun n h ↦ ?_)
  have h2 := congrArg (fun z : DeletedTychonoffPlank ↦ z.val.2) (emb.injective h)
  exact OnePoint.coe_ne_infty n h2

/-- `HewittCondensedCorkscrew.Space` has no countable dispersion set. -/
theorem hewittCondensedCorkscrew_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet HewittCondensedCorkscrew.Space := by
  open HewittCondensedCorkscrew in
  intro ⟨D, hDcount, hDtd⟩
  have hopen_uncount : ∀ (U : Set (Dᶜ : Set Space)), IsOpen U → U.Nonempty → ¬U.Countable := by
    intro U hU ⟨x, hxU⟩ hUcount
    obtain ⟨W, hWopen, rfl⟩ := isOpen_induced_iff.mp hU
    have hpt (y : Space) : ∃ k z, Space.mk (pairs.symm (x.val, y)) k z ∈ W := by
      let i := pairs.symm (x.val, y)
      have hpre : IsOpen (copy i ⁻¹' W) := hWopen.preimage (continuous_copy i)
      have hpos : DoubleJones.Space.pos ∈ copy i ⁻¹' W := by
        change copy i .pos ∈ W
        simpa [i, copy] using hxU
      have hraw : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹' (copy i ⁻¹' W)) :=
        hpre.preimage TychonoffCorkscrew.gluing.isQuotientMap.continuous
      obtain ⟨M, hM⟩ := hraw.2.2 hpos
      exact ⟨TychonoffCorkscrew.gluing.slot M (DeletedTychonoffPlank.mkCoe ⊥ (0 : ℕ)),
        DeletedTychonoffPlank.mkCoe ⊥ (0 : ℕ), hM M le_rfl _⟩
    choose k z hkz using hpt
    let g : Space → Space := fun y ↦ Space.mk (pairs.symm (x.val, y)) (k y) (z y)
    have hg_inj : Injective g := by
      intro y₁ y₂ h
      have hi : pairs.symm (x.val, y₁) = pairs.symm (x.val, y₂) := congrArg Space.index h
      exact (Prod.mk.inj (pairs.symm.injective hi)).2
    have hsub : range g ⊆ (Subtype.val '' (Subtype.val ⁻¹' W : Set (Dᶜ : Set Space))) ∪ D := by
      rintro _ ⟨y, rfl⟩
      by_cases hyD : g y ∈ D
      · exact Or.inr hyD
      · exact Or.inl ⟨⟨g y, hyD⟩, hkz y, rfl⟩
    have hcount_rhs : ((Subtype.val '' (Subtype.val ⁻¹' W : Set (Dᶜ : Set Space))) ∪ D).Countable :=
      (hUcount.image _).union hDcount
    have hcount_Space : Countable Space :=
      countable_univ_iff.mp (by
        simpa only [preimage_range] using (hcount_rhs.mono hsub).preimage hg_inj)
    have hle : #Space ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [HewittCondensedCorkscrew.cardinality] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  have hDcompl_uncount : ¬(Dᶜ : Set Space).Countable := by
    intro h
    have huniv : (univ : Set Space).Countable := by
      rw [← union_compl_self D]
      exact hDcount.union h
    have _ : Countable Space := countable_univ_iff.mp huniv
    have hle : #Space ≤ ℵ₀ := Cardinal.mk_le_aleph0 (α := Space)
    rw [HewittCondensedCorkscrew.cardinality] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  have hnt : Nontrivial (Dᶜ : Set Space) := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    exact hDcompl_uncount (Set.to_countable _)
  have hconn : IsPreconnected (univ : Set (Dᶜ : Set Space)) := by
    intro U V hU hV hcov hneU hneV
    by_contra hdisj
    rw [Set.not_nonempty_iff_eq_empty] at hdisj
    have hUV : Disjoint U V := Set.disjoint_iff_inter_eq_empty.mpr (by simpa using hdisj)
    have hV_uncount : ¬V.Countable := hopen_uncount V hV (by simpa using hneV)
    have hbad_count : (Space.index '' D).Countable := hDcount.image Space.index
    obtain ⟨u, huU⟩ := (by simpa only [subset_univ, inf_of_le_right] using hneU)
    let f : V → OmegaOne := fun v ↦ pairs.symm (u.val, v.val.val)
    have hf_inj : Injective f := fun v₁ v₂ h ↦
      Subtype.ext (Subtype.ext (Prod.mk.inj (pairs.symm.injective h)).2)
    have hV_sub_uncount : ¬Countable V := fun _ ↦ hV_uncount (Set.to_countable V)
    obtain ⟨v, hv⟩ : ∃ v : V, f v ∉ Space.index '' D := by
      by_contra h
      push Not at h
      exact hV_sub_uncount (countable_univ_iff.mp
        ((hbad_count.preimage hf_inj).mono (fun _ _ ↦ h _)))
    let i := f v
    have hcopy_sub : ∀ t, copy i t ∈ (Dᶜ : Set Space) := by
      intro t
      cases t with
      | pos =>
        have : copy i .pos = u.val := by simp only [copy, Equiv.apply_symm_apply, i, f]
        rw [this]; exact u.property
      | neg =>
        have : copy i .neg = v.val.val := by simp only [copy, Equiv.apply_symm_apply, i, f]
        rw [this]; exact v.val.property
      | point k y =>
        intro hmem
        exact hv ⟨⟨i, k, y⟩, hmem, rfl⟩
    let c : TychonoffCorkscrew.Space → (Dᶜ : Set Space) := fun t ↦ ⟨copy i t, hcopy_sub t⟩
    have hc_cont : Continuous c := (continuous_copy i).subtype_mk _
    classical
    let g : (Dᶜ : Set Space) → ℝ := fun z ↦ if z ∈ V then 1 else 0
    have hg_cont : Continuous g := by
      rw [continuous_def]
      intro s _
      by_cases h0 : (0 : ℝ) ∈ s <;> by_cases h1 : (1 : ℝ) ∈ s
      · have : g ⁻¹' s = (Set.univ : Set (Dᶜ : Set Space)) := eq_univ_of_forall fun z ↦ by
          change (if z ∈ V then (1 : ℝ) else 0) ∈ s
          split_ifs <;> assumption
        rw [this]; exact isOpen_univ
      · have : g ⁻¹' s = U := by
          ext z
          change (if z ∈ V then (1 : ℝ) else 0) ∈ s ↔ z ∈ U
          split_ifs with hz
          · exact ⟨fun h ↦ (h1 h).elim, fun h ↦ (Set.disjoint_left.mp hUV h hz).elim⟩
          · exact ⟨fun _ ↦ (hcov (mem_univ z)).resolve_right hz, fun _ ↦ h0⟩
        rw [this]; exact hU
      · have : g ⁻¹' s = V := by
          ext z
          change (if z ∈ V then (1 : ℝ) else 0) ∈ s ↔ z ∈ V
          split_ifs with hz
          · exact ⟨fun _ ↦ hz, fun _ ↦ h1⟩
          · exact ⟨fun h ↦ (h0 h).elim, fun h ↦ (hz h).elim⟩
        rw [this]; exact hV
      · have : g ⁻¹' s = ∅ := eq_empty_of_forall_notMem fun z ↦ by
          change (if z ∈ V then (1 : ℝ) else 0) ∉ s
          split_ifs <;> assumption
        rw [this]; exact isOpen_empty
    have heq := TychonoffCorkscrew.ideal_values_eq (hg_cont.comp hc_cont)
    have hpos : g (c .pos) = 0 := by
      have hcu : c .pos = u := Subtype.ext (by simp only [copy, Equiv.apply_symm_apply, i, f, c])
      rw [hcu]
      change (if u ∈ V then (1 : ℝ) else 0) = 0
      exact ite_eq_right_iff.mpr fun h ↦ (Set.disjoint_left.mp hUV huU h).elim
    have hneg : g (c .neg) = 1 := by
      have hcv : c .neg = v.val := Subtype.ext (by simp [c, i, f, copy])
      rw [hcv]
      change (if v.val ∈ V then (1 : ℝ) else 0) = 1
      exact ite_eq_left_iff.mpr fun h ↦ (h v.property).elim
    change g (c .neg) = g (c .pos) at heq
    rw [hpos, hneg] at heq
    exact one_ne_zero heq
  have hconnD : IsPreconnected (Dᶜ : Set Space) := by
    have h1 := hconn.image Subtype.val continuous_subtypeVal.continuousOn
    have h2 : Subtype.val '' (Set.univ : Set (Dᶜ : Set Space)) = Dᶜ := by
      ext x; simp only [image_univ, Subtype.range_coe_subtype, mem_compl_iff, mem_ofPred_eq]
    rwa [h2] at h1
  have hsub := hDtd Dᶜ Subset.rfl hconnD
  obtain ⟨a, b, hab⟩ := hnt
  exact hab (Subtype.ext (hsub a.property b.property))

end HewittSpaces

/-! ## Section 4: Compact Hausdorff and Polish spaces -/

section CompactHausdorffAndPolish

/-! ### 15. `tychonoff-cube-omega-one` -/

/-- `TychonoffCubeOmegaOne.Space` (`OmegaOne → unitInterval`) is path preconnected. -/
theorem tychonoffCubeOmegaOne_pathPreconnectedSpace :
    PathPreconnectedSpace TychonoffCubeOmegaOne.Space := by
  refine ⟨fun x y ↦ ?_⟩
  let γ : unitInterval → TychonoffCubeOmegaOne.Space := fun t α ↦
    ⟨(1 - (t : ℝ)) * (x α : ℝ) + (t : ℝ) * (y α : ℝ), by
      constructor
      · have h1 : 0 ≤ (1 - (t : ℝ)) * (x α : ℝ) :=
          mul_nonneg (sub_nonneg.mpr t.property.2) (x α).property.1
        have h2 : 0 ≤ (t : ℝ) * (y α : ℝ) := mul_nonneg t.property.1 (y α).property.1
        linarith
      · have h1 : (1 - (t : ℝ)) * (x α : ℝ) ≤ (1 - (t : ℝ)) * 1 :=
          mul_le_mul_of_nonneg_left (x α).property.2 (sub_nonneg.mpr t.property.2)
        have h2 : (t : ℝ) * (y α : ℝ) ≤ (t : ℝ) * 1 :=
          mul_le_mul_of_nonneg_left (y α).property.2 t.property.1
        linarith⟩
  have hcont : Continuous γ := continuous_pi fun α ↦
    Continuous.subtype_mk
      (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
        (continuous_subtypeVal.mul continuous_const)) _
  exact ⟨⟨⟨γ, hcont⟩, by ext α; simp [γ], by ext α; simp [γ]⟩⟩

/-- `TychonoffCubeOmegaOne.Space` is locally path connected. -/
theorem tychonoffCubeOmegaOne_locallyPathConnectedSpace :
    LocallyPathConnectedSpace TychonoffCubeOmegaOne.Space := by
  refine ⟨fun x ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨W, ⟨hW, _⟩, hWU⟩ ↦ mem_of_superset hW hWU⟩⟩⟩
  obtain ⟨V, hVU, hVopen, hxV⟩ := mem_nhds_iff.mp hU
  rw [isOpen_pi_iff] at hVopen
  obtain ⟨I, u, hu, hIsub⟩ := hVopen x hxV
  have hball (α : I) : ∃ r : ℝ, 0 < r ∧
      {t : unitInterval | |(t : ℝ) - (x α.val : ℝ)| < r} ⊆ u α.val := by
    have hmem : u α.val ∈ 𝓝 (x α.val) := (hu α.val α.property).1.mem_nhds (hu α.val α.property).2
    rw [Metric.mem_nhds_iff] at hmem
    obtain ⟨r, hr, hsub⟩ := hmem
    exact ⟨r, hr, fun t ht ↦ hsub (by simpa [Subtype.dist_eq, Real.dist_eq] using ht)⟩
  choose r hr_pos hr_sub using hball
  let W : Set TychonoffCubeOmegaOne.Space :=
    Set.pi (I : Set OmegaOne) fun α ↦
      if hα : α ∈ I then {t : unitInterval | |(t : ℝ) - (x α : ℝ)| < r ⟨α, hα⟩} else univ
  have hWopen : IsOpen W := isOpen_set_pi I.finite_toSet fun α hα ↦ by
    have hα' : α ∈ I := Finset.mem_coe.mp hα
    simp only [hα', ↓reduceDIte]
    exact isOpen_lt ((continuous_subtypeVal.sub continuous_const).abs) continuous_const
  have hxW : x ∈ W := fun α hα ↦ by
    have hα' : α ∈ I := Finset.mem_coe.mp hα
    simp only [hα', ↓reduceDIte, mem_ofPred_eq, sub_self, abs_zero]
    exact hr_pos ⟨α, hα'⟩
  have hWU : W ⊆ U := fun y hy ↦ hVU (hIsub fun α hα ↦ by
    have hα' : α ∈ I := Finset.mem_coe.mp hα
    have hyα : y α ∈ (if hα : α ∈ I then {t : unitInterval | |(t : ℝ) - (x α : ℝ)| < r ⟨α, hα⟩}
        else univ) := hy α hα
    simp only [hα', ↓reduceDIte] at hyα
    exact hr_sub ⟨α, hα'⟩ hyα)
  have hWpc : IsPathConnected W := by
    refine ⟨x, hxW, fun y hy ↦ ?_⟩
    let γ : unitInterval → TychonoffCubeOmegaOne.Space := fun t α ↦
      ⟨(1 - (t : ℝ)) * (x α : ℝ) + (t : ℝ) * (y α : ℝ), by
        constructor
        · exact add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) (x α).property.1)
            (mul_nonneg t.property.1 (y α).property.1)
        · have h1 := mul_le_mul_of_nonneg_left (x α).property.2 (sub_nonneg.mpr t.property.2)
          have h2 := mul_le_mul_of_nonneg_left (y α).property.2 t.property.1
          linarith⟩
    have hcont : Continuous γ := continuous_pi fun α ↦
      Continuous.subtype_mk
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)) _
    refine ⟨⟨⟨γ, hcont⟩, by ext α; simp [γ], by ext α; simp [γ]⟩, fun t α hα ↦ ?_⟩
    have hα' : α ∈ I := Finset.mem_coe.mp hα
    simp only [Path.coe_mk_mk, hα', ↓reduceDIte, mem_ofPred_eq]
    have hyα := hy α hα
    simp only [hα', ↓reduceDIte, mem_ofPred_eq] at hyα
    have heq : ((γ t α : unitInterval) : ℝ) - (x α : ℝ) = (t : ℝ) * ((y α : ℝ) - (x α : ℝ)) := by
      change (1 - (t : ℝ)) * (x α : ℝ) + (t : ℝ) * (y α : ℝ) - (x α : ℝ) = _
      ring
    rw [heq, abs_mul, abs_of_nonneg t.property.1]
    calc (t : ℝ) * |(y α : ℝ) - (x α : ℝ)|
        ≤ 1 * |(y α : ℝ) - (x α : ℝ)| :=
          mul_le_mul_of_nonneg_right t.property.2 (abs_nonneg _)
      _ = |(y α : ℝ) - (x α : ℝ)| := one_mul _
      _ < r ⟨α, hα'⟩ := hyα
  exact ⟨W, ⟨hWopen.mem_nhds hxW, hWpc⟩, hWU⟩

/-- `TychonoffCubeOmegaOne.Space` has no countable dispersion set. -/
theorem tychonoffCubeOmegaOne_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TychonoffCubeOmegaOne.Space := by
  classical
  intro ⟨D, hDcount, hDtd⟩
  let α₀ : OmegaOne := ⊥
  let α₁ : OmegaOne := Order.succ ⊥
  have hα_ne : α₀ ≠ α₁ := ne_of_lt (Order.lt_succ ⊥)
  have hI_uncount : ¬Countable unitInterval := by
    intro h
    have hle : #unitInterval ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hcard : #unitInterval = Cardinal.continuum := Cardinal.mk_Icc_real zero_lt_one
    rw [hcard] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hbad_count : ((fun f : TychonoffCubeOmegaOne.Space ↦ f α₀) '' D).Countable :=
    hDcount.image _
  obtain ⟨x₀, hx₀⟩ : ∃ x₀ : unitInterval,
      x₀ ∉ (fun f : TychonoffCubeOmegaOne.Space ↦ f α₀) '' D := by
    by_contra h
    push Not at h
    exact hI_uncount (countable_univ_iff.mp (hbad_count.mono fun t _ ↦ h t))
  let g : unitInterval → TychonoffCubeOmegaOne.Space := fun t α ↦
    if α = α₀ then x₀ else if α = α₁ then t else 0
  have hg_cont : Continuous g := continuous_pi fun α ↦ by
    by_cases h0 : α = α₀
    · have : (fun t ↦ g t α) = fun _ ↦ x₀ := by funext t; simp only [h0, ↓reduceIte, g]
      rw [this]; exact continuous_const
    · by_cases h1 : α = α₁
      · have : (fun t ↦ g t α) = id := by funext t; simp only [h1, hα_ne.symm, ↓reduceIte, id_eq, g]
        rw [this]; exact continuous_id
      · have : (fun t ↦ g t α) = fun _ ↦ 0 := by funext t; simp only [h0, ↓reduceIte, h1, g]
        rw [this]; exact continuous_const
  have hg_sub : range g ⊆ Dᶜ := by
    rintro _ ⟨t, rfl⟩ hmem
    exact hx₀ ⟨g t, hmem, by simp only [↓reduceIte, g]⟩
  have hconn : IsPreconnected (range g) := by
    simpa only [image_univ] using isPreconnected_univ.image g hg_cont.continuousOn
  have hsub := hDtd (range g) hg_sub hconn
  have heq := hsub (mem_range_self (0 : unitInterval)) (mem_range_self (1 : unitInterval))
  have hval := congrFun heq α₁
  simp only [g, hα_ne.symm, ↓reduceIte] at hval
  exact zero_ne_one (congrArg Subtype.val hval)

/-! ### 16. `rigid-nowhere-locally-compact-polish` -/

/-- `RigidNowhereLocallyCompactPolish.Space` is not totally path disconnected. -/
theorem rigidNowhereLocallyCompactPolish_not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace Spaces.RigidNowhereLocallyCompactPolish.Space := by
  open Spaces.RigidNowhereLocallyCompactPolish in
  intro htpd
  have hB_uncount : ¬Countable B := by
    intro h
    have hle : #B ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hcard : #B = Cardinal.continuum := by
      change #(ℕ → ℕ) = Cardinal.continuum
      rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.mk_nat, Cardinal.lift_id,
        Cardinal.aleph0_power_aleph0]
    rw [hcard] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  obtain ⟨q, hq⟩ : ∃ q : B, q ∉ range baseSeq := by
    by_contra h
    push Not at h
    exact hB_uncount (countable_univ_iff.mp ((countable_range baseSeq).mono fun b _ ↦ h b))
  have hnt : Nontrivial RigidDendrite := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    exact RigidDendrite.not_totallyDisconnectedSpace inferInstance
  obtain ⟨z₁, z₂, hzne⟩ := hnt
  let _ : PathConnectedSpace RigidDendrite := RigidDendrite.pathConnectedSpace
  obtain ⟨γ⟩ := PathConnectedSpace.joined z₁ z₂
  let emb : RigidDendrite → Space := fun z ↦
    ⟨(q, z), fun ⟨n, hn⟩ ↦ hq ⟨n, congrArg Prod.fst hn⟩⟩
  have hemb_cont : Continuous emb := (continuous_const.prodMk continuous_id).subtype_mk _
  have hjoined : Joined (emb z₁) (emb z₂) := ⟨γ.map hemb_cont⟩
  have heq := htpd.eq_of_joined _ _ hjoined
  exact hzne (congrArg (fun p : Space ↦ p.val.2) heq)

/-- `RigidNowhereLocallyCompactPolish.Space` has no countable dispersion set. -/
theorem rigidNowhereLocallyCompactPolish_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet Spaces.RigidNowhereLocallyCompactPolish.Space := by
  open Spaces.RigidNowhereLocallyCompactPolish in
  intro ⟨D, hDcount, hDtd⟩
  have hB_uncount : ¬Countable B := by
    intro h
    have hle : #B ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hcard : #B = Cardinal.continuum := by
      change #(ℕ → ℕ) = Cardinal.continuum
      rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.mk_nat, Cardinal.lift_id,
        Cardinal.aleph0_power_aleph0]
    rw [hcard] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hbad : (range baseSeq ∪ (fun p : Space ↦ p.val.1) '' D).Countable :=
    (countable_range baseSeq).union (hDcount.image _)
  obtain ⟨q, hq⟩ : ∃ q : B, q ∉ range baseSeq ∪ (fun p : Space ↦ p.val.1) '' D := by
    by_contra h
    push Not at h
    exact hB_uncount (countable_univ_iff.mp (hbad.mono fun b _ ↦ h b))
  let emb : RigidDendrite → Space := fun z ↦
    ⟨(q, z), fun ⟨n, hn⟩ ↦ hq (Or.inl ⟨n, congrArg Prod.fst hn⟩)⟩
  have hemb_cont : Continuous emb := (continuous_const.prodMk continuous_id).subtype_mk _
  have hsub_D : range emb ⊆ Dᶜ := by
    rintro _ ⟨z, rfl⟩ hmem
    exact hq (Or.inr ⟨emb z, hmem, rfl⟩)
  have _ : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have hconn : IsPreconnected (range emb) := by
    simpa only [image_univ] using isPreconnected_univ.image emb hemb_cont.continuousOn
  have hsub := hDtd (range emb) hsub_D hconn
  have hnt : Nontrivial RigidDendrite := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    exact RigidDendrite.not_totallyDisconnectedSpace inferInstance
  obtain ⟨z₁, z₂, hzne⟩ := hnt
  exact hzne (congrArg (fun p : Space ↦ p.val.2)
    (hsub (mem_range_self z₁) (mem_range_self z₂)))

/-- `RigidNowhereLocallyCompactPolish.Space` is not locally connected. -/
theorem rigidNowhereLocallyCompactPolish_not_locallyConnectedSpace :
    ¬LocallyConnectedSpace Spaces.RigidNowhereLocallyCompactPolish.Space := by
  open Spaces.RigidNowhereLocallyCompactPolish in
  intro hlc
  obtain ⟨x⟩ := nonemptySpace
  let V := connectedComponentIn (univ : Set Space) x
  have hVopen : IsOpen V := isOpen_univ.connectedComponentIn
  have hVconn : IsPreconnected V := isPreconnected_connectedComponentIn
  have hxV : x ∈ V := mem_connectedComponentIn (mem_univ x)
  have hproj_cont : Continuous (fun p : Space ↦ p.val.1) :=
    continuous_fst.comp continuous_subtypeVal
  have himg_conn : IsPreconnected ((fun p : Space ↦ p.val.1) '' V) :=
    hVconn.image _ hproj_cont.continuousOn
  have himg_sub : ((fun p : Space ↦ p.val.1) '' V).Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) himg_conn
  obtain ⟨W, hWopen, hWV⟩ := isOpen_induced_iff.mp hVopen
  have hxW : x.val ∈ W := by
    change x ∈ Subtype.val ⁻¹' W
    rwa [hWV]
  obtain ⟨U₁, U₂, hU₁, _, hx₁, hx₂, hU₁₂⟩ := isOpen_prod_iff.mp hWopen x.val.1 x.val.2 hxW
  -- `U₁` is a nonempty open subset of `B = ℕ → ℕ`, so it is uncountable.
  -- In particular, it contains a point `q ≠ x.val.1` outside `range baseSeq`.
  have hU₁_uncount : ¬U₁.Countable := by
    rw [isOpen_pi_iff] at hU₁
    obtain ⟨I, u, hu, hIsub⟩ := hU₁ x.val.1 hx₁
    let N := I.sup id + 1
    let emb : (ℕ → ℕ) → B := fun f k ↦ if k < N then x.val.1 k else f (k - N)
    have hemb_inj : Injective emb := by
      intro f g h
      funext k
      have hk := congrFun h (k + N)
      have hnot : ¬(k + N < N) := by omega
      simpa [emb, hnot] using hk
    have hemb_mem : ∀ f, emb f ∈ U₁ := fun f ↦ hIsub fun k hk ↦ by
      have hlt : k < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)
      simpa only [hlt, ↓reduceIte, emb] using (hu k hk).2
    intro hcount
    have hB_count : Countable B :=
      countable_univ_iff.mp ((hcount.preimage hemb_inj).mono fun f _ ↦ hemb_mem f)
    have hle : #B ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hcard : #B = Cardinal.continuum := by
      change #(ℕ → ℕ) = Cardinal.continuum
      rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.mk_nat, Cardinal.lift_id,
        Cardinal.aleph0_power_aleph0]
    rw [hcard] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  obtain ⟨q, hqU₁, hqnot⟩ : ∃ q ∈ U₁, q ∉ insert x.val.1 (range baseSeq) := by
    by_contra h
    push Not at h
    exact hU₁_uncount (((countable_range baseSeq).insert x.val.1).mono h)
  have hqne : q ≠ x.val.1 := fun heq ↦ hqnot (Or.inl heq)
  let y : Space := ⟨(q, x.val.2), fun ⟨n, hn⟩ ↦ hqnot (Or.inr ⟨n, congrArg Prod.fst hn⟩)⟩
  have hyV : y ∈ V := by
    rw [← hWV]
    exact hU₁₂ ⟨hqU₁, hx₂⟩
  exact hqne (himg_sub ⟨y, hyV, rfl⟩ ⟨x, hxV, rfl⟩)

/-! ### 17. `connected-ostaszewski-compactum` -/

/-- `ConnectedOstaszewski.Space h` is not path preconnected because `L = X \ {∞}` is
sequentially closed. -/
theorem connectedOstaszewski_not_pathPreconnectedSpace (h : Diamond) :
    ¬PathPreconnectedSpace (ConnectedOstaszewski.Space h) := by
  open ConnectedOstaszewski in
  intro hpc
  let _ : OrderBot OrdinalCombinatorics.OmegaOne :=
    WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne
  let D := chosenData h
  obtain ⟨x, _, hxVal⟩ :=
    exists_XSet_at_level D (⊥ : OrdinalCombinatorics.OmegaOne) (1 : unitInterval)
  have hx_ne : (x : ConnectedOstaszewski.Space h) ≠ infPt h := by
    intro heq
    have h0 : x.val (⊥ : OrdinalCombinatorics.OmegaOne) = (0 : unitInterval) :=
      congrFun (congrArg (Subtype.val : ConnectedOstaszewski.Space h → _) heq)
        (⊥ : OrdinalCombinatorics.OmegaOne)
    have hval : (1 : ℝ) = 0 := congrArg Subtype.val (hxVal.symm.trans h0)
    norm_num at hval
  obtain ⟨γ⟩ := hpc.joined (x : ConnectedOstaszewski.Space h) (infPt h)
  let γf : unitInterval → ConnectedOstaszewski.Space h := γ.toContinuousMap
  let A : Set unitInterval := γf ⁻¹' {infPt h}
  have hAclosed : IsClosed A := isClosed_singleton.preimage γ.continuous
  have h1A : (1 : unitInterval) ∈ A := γ.target
  have h0notA : (0 : unitInterval) ∉ A := by
    change γf 0 ≠ infPt h
    rw [show γf 0 = x from γ.source]
    exact hx_ne
  let t₀ : unitInterval := sInf A
  have ht₀A : t₀ ∈ A := hAclosed.csInf_mem ⟨1, h1A⟩ (OrderBot.bddBelow A)
  have ht₀_pos : (0 : ℝ) < (t₀ : ℝ) := by
    by_contra hle
    have h0 : t₀ = 0 := Subtype.ext (le_antisymm (not_lt.mp hle) t₀.property.1)
    exact h0notA (h0 ▸ ht₀A)
  let u : ℕ → unitInterval := fun n ↦
    ⟨(t₀ : ℝ) * (1 - 1 / (n + 2 : ℝ)), by
      constructor
      · exact mul_nonneg t₀.property.1 (by
          have : (1 : ℝ) / (n + 2 : ℝ) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith)
          linarith)
      · have hle1 : (1 : ℝ) - 1 / (n + 2 : ℝ) ≤ 1 := by
          have : (0 : ℝ) < 1 / (n + 2 : ℝ) := by positivity
          linarith
        calc (t₀ : ℝ) * (1 - 1 / (n + 2 : ℝ))
            ≤ (t₀ : ℝ) * 1 := mul_le_mul_of_nonneg_left hle1 t₀.property.1
          _ ≤ 1 := by linarith [t₀.property.2]⟩
  have hu_lt (n : ℕ) : u n < t₀ := by
    change (t₀ : ℝ) * (1 - 1 / (n + 2 : ℝ)) < (t₀ : ℝ)
    have hpos : (0 : ℝ) < 1 / (n + 2 : ℝ) := by positivity
    nlinarith
  have hu_tendsto : Tendsto u atTop (𝓝 t₀) := by
    rw [tendsto_subtype_rng]
    have h1 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / (n + 2 : ℝ)) atTop (𝓝 0) := by
      have h0 := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      refine h0.congr fun n ↦ ?_
      simp only [Function.comp_def, Nat.cast_add, Nat.cast_one]
      ring
    have h2 : Tendsto (fun n : ℕ ↦ (t₀ : ℝ) * (1 - 1 / (n + 2 : ℝ))) atTop
        (𝓝 ((t₀ : ℝ) * (1 - 0))) :=
      tendsto_const_nhds.mul (tendsto_const_nhds.sub h1)
    simpa only [sub_zero, mul_one] using h2
  have hγu_tendsto : Tendsto (fun n ↦ γf (u n)) atTop (𝓝 (infPt h)) := by
    rw [← (mem_singleton_iff.mp ht₀A)]
    exact (γ.continuous.tendsto t₀).comp hu_tendsto
  have hγu_in_L (n : ℕ) : (γf (u n) : XSet D) ∈ LSet D := by
    intro heq
    exact (hu_lt n).not_ge (csInf_le (OrderBot.bddBelow A) heq)
  have _ : SeqCompactSpace (LSet D) := seqCompactSpace_LSet D
  let v : ℕ → LSet D := fun n ↦ ⟨γf (u n), hγu_in_L n⟩
  obtain ⟨z, -, φ, hφ, hz⟩ := SeqCompactSpace.isSeqCompact_univ (x := v) (fun _ ↦ mem_univ _)
  have h1 : Tendsto (fun n ↦ γf (u (φ n))) atTop (𝓝 z.val) :=
    (continuous_subtypeVal.tendsto z).comp hz
  have h2 : Tendsto (fun n ↦ γf (u (φ n))) atTop (𝓝 (infPtOf D)) :=
    hγu_tendsto.comp hφ.tendsto_atTop
  have heq : infPtOf D = z.val :=
    tendsto_nhds_unique (X := ConnectedOstaszewski.Space h) h2 h1
  exact z.property heq.symm

/-- At any stage `α`, lifting `[1/2, 1]` into `ConnectedOstaszewski.Space h` gives a continuous
nontrivial path lying in `{x | Agree α x infty ∧ x α ≥ 1/2}`. -/
private theorem connectedOstaszewski_stage_path (h : Diamond)
    (α : OrdinalCombinatorics.OmegaOne) :
    ∃ (f : unitInterval → ConnectedOstaszewski.Space h), Continuous f ∧
      (∀ t, ProductStages.Agree α (f t).val ConnectedOstaszewski.infty) ∧
      (∀ t, (f t).val α = ⟨1 / 2 + (t : ℝ) / 2,
        by constructor <;> linarith [t.property.1, t.property.2]⟩) := by
  open ConnectedOstaszewski in
  let D := chosenData h
  let valOf (t : unitInterval) : unitInterval :=
    ⟨1 / 2 + (t : ℝ) / 2, by constructor <;> linarith [t.property.1, t.property.2]⟩
  choose lift hAg hVal using fun t : unitInterval ↦ exists_XSet_at_level D α (valOf t)
  have hcont_coord : ∀ β : OrdinalCombinatorics.OmegaOne,
      Continuous (fun t : unitInterval ↦ (lift t).val β) := by
    intro β
    refine wellFounded_lt.induction
      (C := fun β ↦ Continuous (fun t : unitInterval ↦ (lift t).val β)) β fun β ih ↦ ?_
    rcases lt_trichotomy β α with hlt | rfl | hgt
    · have heq : (fun t : unitInterval ↦ (lift t).val β) = fun _ ↦ infty β := by
        funext t; exact hAg t β hlt
      rw [heq]; exact continuous_const
    · have heq : (fun t : unitInterval ↦ (lift t).val β) = valOf := by
        funext t; exact hVal t
      rw [heq]
      exact Continuous.subtype_mk
        (continuous_const.add (continuous_subtypeVal.div_const 2)) _
    · let trunc : unitInterval → (OrdinalCombinatorics.OmegaOne → unitInterval) := fun t γ ↦
        if γ < β then (lift t).val γ else 0
      have htrunc_cont : Continuous trunc := continuous_pi fun γ ↦ by
        by_cases hγ : γ < β
        · simp only [trunc, hγ, ↓reduceIte]; exact ih γ hγ
        · simp only [trunc, hγ, ↓reduceIte]; exact continuous_const
      have hnotAg (t : unitInterval) : ¬ ProductStages.Agree β (lift t).val infty := by
        intro hag
        have h0 := hag α hgt
        rw [hVal t] at h0
        have h1 : (1 / 2 + (t : ℝ) / 2 : ℝ) = 0 := congrArg Subtype.val h0
        linarith [t.property.1]
      have hnotAg_trunc (t : unitInterval) : ¬ ProductStages.Agree β (trunc t) infty := by
        intro hag
        apply hnotAg t
        intro γ hγ
        have h1 := hag γ hγ
        simpa [trunc, hγ] using h1
      have heq : (fun t : unitInterval ↦ (lift t).val β) =
          fun t ↦ splitMap D β (trunc t) := by
        funext t
        have hmem := (lift t).property β
        have hsp : (lift t).val β = splitMap D β (lift t).val :=
          hmem.resolve_left (hnotAg t)
        rw [hsp]
        exact splitMap_sat D β fun γ hγ ↦ by simp only [hγ, ↓reduceIte, trunc]
      rw [heq]
      rw [continuous_iff_continuousAt]
      intro t
      exact (splitMap_cont D β (hnotAg_trunc t)).comp htrunc_cont.continuousAt
  refine ⟨lift, Continuous.subtype_mk (continuous_pi hcont_coord) _, hAg, hVal⟩

/-- `ConnectedOstaszewski.Space h` is not totally path disconnected. -/
theorem connectedOstaszewski_not_totallyPathDisconnectedSpace (h : Diamond) :
    ¬TotallyPathDisconnectedSpace (ConnectedOstaszewski.Space h) := by
  intro htpd
  let _ : OrderBot OrdinalCombinatorics.OmegaOne :=
    WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne
  obtain ⟨f, hf_cont, _, hf_val⟩ :=
    connectedOstaszewski_stage_path h (⊥ : OrdinalCombinatorics.OmegaOne)
  have hjoined : Joined (f 0) (f 1) := ⟨⟨⟨f, hf_cont⟩, rfl, rfl⟩⟩
  have heq := htpd.eq_of_joined _ _ hjoined
  have h0 := congrFun (congrArg Subtype.val heq) (⊥ : OrdinalCombinatorics.OmegaOne)
  rw [hf_val 0, hf_val 1] at h0
  have h1 := congrArg Subtype.val h0
  norm_num at h1

/-- `ConnectedOstaszewski.Space h` has no countable dispersion set. -/
theorem connectedOstaszewski_not_hasCountableDispersionSet (h : Diamond) :
    ¬HasCountableDispersionSet (ConnectedOstaszewski.Space h) := by
  intro ⟨D, hDcount, hDtd⟩
  choose f hf_cont hf_ag hf_val using
    fun α : OrdinalCombinatorics.OmegaOne ↦ connectedOstaszewski_stage_path h α
  have hdisj : Pairwise (Disjoint on fun α : OrdinalCombinatorics.OmegaOne ↦ range (f α)) := by
    intro α β hne
    rw [Function.onFun, Set.disjoint_left]
    rintro _ ⟨t₁, rfl⟩ ⟨t₂, heq⟩
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h0 : (f β t₂).val α = (0 : unitInterval) := hf_ag β t₂ α hlt
      rw [heq, hf_val α t₁] at h0
      have h1 : (1 / 2 + (t₁ : ℝ) / 2 : ℝ) = 0 := congrArg Subtype.val h0
      linarith [t₁.property.1]
    · have h0 : (f α t₁).val β = (0 : unitInterval) := hf_ag α t₁ β hgt
      rw [← heq, hf_val β t₂] at h0
      have h1 : (1 / 2 + (t₂ : ℝ) / 2 : ℝ) = 0 := congrArg Subtype.val h0
      linarith [t₂.property.1]
  have hhit_count :
      ({α : OrdinalCombinatorics.OmegaOne | (range (f α) ∩ D).Nonempty}).Countable := by
    let hit := {α : OrdinalCombinatorics.OmegaOne | (range (f α) ∩ D).Nonempty}
    let g : hit → D := fun α ↦ ⟨α.property.choose, α.property.choose_spec.2⟩
    have hg : Injective g := by
      intro α₁ α₂ heq
      apply Subtype.ext
      by_contra hne
      have hval_eq : α₁.property.choose = α₂.property.choose := congrArg Subtype.val heq
      exact Set.disjoint_left.mp (hdisj hne) α₁.property.choose_spec.1
        (hval_eq ▸ α₂.property.choose_spec.1)
    have _ : Countable D := hDcount.to_subtype
    exact hg.countable
  have hOm_uncount : ¬Countable OrdinalCombinatorics.OmegaOne := by
    intro hC
    obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable
      (Set.to_countable (Set.univ : Set OrdinalCombinatorics.OmegaOne))
    exact lt_irrefl b (hb (mem_univ b))
  obtain ⟨α, hα⟩ : ∃ α : OrdinalCombinatorics.OmegaOne, ¬(range (f α) ∩ D).Nonempty := by
    by_contra hall
    push Not at hall
    exact hOm_uncount (countable_univ_iff.mp (hhit_count.mono fun α _ ↦ hall α))
  have hsub_D : range (f α) ⊆ Dᶜ := fun x hx hxD ↦ hα ⟨x, hx, hxD⟩
  have hconn : IsPreconnected (range (f α)) := by
    simpa only [image_univ] using isPreconnected_univ.image (f α) (hf_cont α).continuousOn
  have hsub := hDtd (range (f α)) hsub_D hconn
  have heq := hsub (mem_range_self 0) (mem_range_self 1)
  have h0 := congrFun (congrArg Subtype.val heq) α
  rw [hf_val α 0, hf_val α 1] at h0
  have h1 := congrArg Subtype.val h0
  norm_num at h1

/-! ### 18. `connected-eberlein-comb` -/

/-- `ConnectedEberleinComb.Space` is path preconnected. -/
theorem connectedEberleinComb_pathPreconnectedSpace :
    PathPreconnectedSpace ConnectedEberleinComb.Space := by
  open ConnectedEberleinComb in
  -- Every point `(b, h)` connects vertically to `(b, 0)`, and `(b₁, 0)` to `(b₂, 0)`.
  have hvert (x : Space) : Joined x ⟨x.base, 0⟩ := by
    let γ : unitInterval → Space := fun t ↦
      ⟨x.base, ⟨(1 - (t : ℝ)) * (x.height : ℝ),
        mul_nonneg (sub_nonneg.mpr t.property.2) x.height.property.1, by
        have h1 := mul_le_mul_of_nonneg_left x.height.property.2 (sub_nonneg.mpr t.property.2)
        linarith [t.property.1]⟩⟩
    have hcont : Continuous γ := by
      rw [isEmbedding_emb.continuous_iff]
      refine continuous_pi fun o ↦ ?_
      cases o with
      | none =>
        have : (fun t ↦ (emb ∘ γ) t none) = fun _ ↦ (x.base : ℝ) := by funext t; rfl
        rw [this]; exact continuous_const
      | some u =>
        by_cases hu : u = x.base
        · have : (fun t : unitInterval ↦ (emb ∘ γ) t (some u)) =
              fun t : unitInterval ↦ (1 - (t : ℝ)) * (x.height : ℝ) := by
            funext t; simp only [hu, comp_apply, emb, ↓reduceIte, γ]
          rw [this]; exact (continuous_const.sub continuous_subtypeVal).mul continuous_const
        · have : (fun t ↦ (emb ∘ γ) t (some u)) = fun _ ↦ (0 : ℝ) := by
            funext t; simp only [comp_apply, emb, hu, ↓reduceIte, γ]
          rw [this]; exact continuous_const
    exact ⟨⟨⟨γ, hcont⟩, by cases x; simp [γ], by simp [γ]⟩⟩
  have hhoriz (b₁ b₂ : unitInterval) : Joined (⟨b₁, 0⟩ : Space) ⟨b₂, 0⟩ := by
    let γ : unitInterval → Space := fun t ↦
      ⟨⟨(1 - (t : ℝ)) * (b₁ : ℝ) + (t : ℝ) * (b₂ : ℝ),
        add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) b₁.property.1)
          (mul_nonneg t.property.1 b₂.property.1), by
        have h1 := mul_le_mul_of_nonneg_left b₁.property.2 (sub_nonneg.mpr t.property.2)
        have h2 := mul_le_mul_of_nonneg_left b₂.property.2 t.property.1
        linarith⟩, 0⟩
    have hcont : Continuous γ := by
      rw [isEmbedding_emb.continuous_iff]
      refine continuous_pi fun o ↦ ?_
      cases o with
      | none =>
        exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)
      | some u =>
        have heq : (fun t ↦ (emb ∘ γ) t (some u)) = fun _ ↦ (0 : ℝ) := by
          funext t; simp only [comp_apply, emb, Icc.coe_zero, ite_self, γ]
        rw [heq]; exact continuous_const
    exact ⟨⟨⟨γ, hcont⟩, by simp [γ], by simp [γ]⟩⟩
  exact ⟨fun x y ↦ (hvert x).trans ((hhoriz x.base y.base).trans (hvert y).symm)⟩

/-- Helper: path-connectedness of a basic box around a base point of `ConnectedEberleinComb`. -/
private theorem connectedEberleinComb_isPathConnected_baseBox
    (x : ConnectedEberleinComb.Space) (hx0 : (x.height : ℝ) = 0)
    (I : Finset (Option unitInterval)) (ε₀ : ℝ) (hε₀_pos : 0 < ε₀) :
    IsPathConnected {y : ConnectedEberleinComb.Space |
      |(y.base : ℝ) - (x.base : ℝ)| < ε₀ ∧
      ∀ o ∈ I, |ConnectedEberleinComb.emb y o - ConnectedEberleinComb.emb x o| < ε₀} := by
  open ConnectedEberleinComb in
  let B : Set Space :=
    {y | |(y.base : ℝ) - (x.base : ℝ)| < ε₀ ∧ ∀ o ∈ I, |emb y o - emb x o| < ε₀}
  have hx0' : x.height = 0 := Subtype.ext hx0
  have hxB : x ∈ B := ⟨by simpa using hε₀_pos, fun o _ ↦ by simpa using hε₀_pos⟩
  refine ⟨x, hxB, fun y hy ↦ ?_⟩
  have h1 : JoinedIn B x ⟨y.base, 0⟩ := by
    let γ : unitInterval → Space := fun t ↦
      ⟨⟨(1 - (t : ℝ)) * (x.base : ℝ) + (t : ℝ) * (y.base : ℝ),
        add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) x.base.property.1)
          (mul_nonneg t.property.1 y.base.property.1), by
        have ha := mul_le_mul_of_nonneg_left x.base.property.2 (sub_nonneg.mpr t.property.2)
        have hb := mul_le_mul_of_nonneg_left y.base.property.2 t.property.1
        linarith⟩, 0⟩
    have hcont : Continuous γ := by
      rw [isEmbedding_emb.continuous_iff]
      refine continuous_pi fun o ↦ ?_
      cases o with
      | none =>
        exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)
      | some u =>
        have heq : (fun t ↦ (emb ∘ γ) t (some u)) = fun _ ↦ (0 : ℝ) := by
          funext t; simp only [comp_apply, emb, Icc.coe_zero, ite_self, γ]
        rw [heq]; exact continuous_const
    refine ⟨⟨⟨γ, hcont⟩, by cases x; cases hx0'; simp [γ], by simp [γ]⟩, fun t ↦ ?_⟩
    simp only [Path.coe_mk_mk]
    have hbase_lt : |((γ t).base : ℝ) - (x.base : ℝ)| < ε₀ := by
      have heq : ((γ t).base : ℝ) - (x.base : ℝ) =
          (t : ℝ) * ((y.base : ℝ) - (x.base : ℝ)) := by
        change (1 - (t : ℝ)) * (x.base : ℝ) + (t : ℝ) * (y.base : ℝ) - (x.base : ℝ) = _
        ring
      rw [heq, abs_mul, abs_of_nonneg t.property.1]
      calc (t : ℝ) * |(y.base : ℝ) - (x.base : ℝ)|
          ≤ 1 * |(y.base : ℝ) - (x.base : ℝ)| :=
            mul_le_mul_of_nonneg_right t.property.2 (abs_nonneg _)
        _ = |(y.base : ℝ) - (x.base : ℝ)| := one_mul _
        _ < ε₀ := hy.1
    refine ⟨hbase_lt, fun o _ ↦ ?_⟩
    cases o with
    | none => exact hbase_lt
    | some u =>
      have ha : emb (γ t) (some u) = 0 := by simp only [emb, Icc.coe_zero, ite_self, γ]
      have hb : emb x (some u) = 0 := by simp only [emb, hx0, ite_self]
      rw [ha, hb, sub_self, abs_zero]
      exact hε₀_pos
  have h2 : JoinedIn B ⟨y.base, 0⟩ y := by
    let γ : unitInterval → Space := fun t ↦
      ⟨y.base, ⟨(t : ℝ) * (y.height : ℝ),
        mul_nonneg t.property.1 y.height.property.1,
        (mul_le_mul_of_nonneg_right t.property.2 y.height.property.1).trans
          (by simpa only [one_mul] using y.height.property.2)⟩⟩
    have hcont : Continuous γ := by
      rw [isEmbedding_emb.continuous_iff]
      refine continuous_pi fun o ↦ ?_
      cases o with
      | none =>
        have : (fun t ↦ (emb ∘ γ) t none) = fun _ ↦ (y.base : ℝ) := by funext t; rfl
        rw [this]; exact continuous_const
      | some u =>
        by_cases hu : u = y.base
        · have : (fun t : unitInterval ↦ (emb ∘ γ) t (some u)) =
              fun t : unitInterval ↦ (t : ℝ) * (y.height : ℝ) := by
            funext t; simp only [hu, comp_apply, emb, ↓reduceIte, γ]
          rw [this]; exact continuous_subtypeVal.mul continuous_const
        · have : (fun t ↦ (emb ∘ γ) t (some u)) = fun _ ↦ (0 : ℝ) := by
            funext t; simp only [comp_apply, emb, hu, ↓reduceIte, γ]
          rw [this]; exact continuous_const
    refine ⟨⟨⟨γ, hcont⟩, by simp [γ], by cases y; simp [γ]⟩, fun t ↦ ?_⟩
    simp only [Path.coe_mk_mk]
    refine ⟨hy.1, fun o ho ↦ ?_⟩
    cases o with
    | none => exact hy.1
    | some u =>
      have hxo : emb x (some u) = 0 := by simp only [emb, hx0, ite_self]
      rw [hxo, sub_zero]
      by_cases hu : u = y.base
      · simp only [emb, γ, hu, ↓reduceIte, abs_mul, abs_of_nonneg t.property.1,
          abs_of_nonneg y.height.property.1]
        have hyu : (y.height : ℝ) < ε₀ := by
          have h := hy.2 (some u) ho
          simpa only [gt_iff_lt, emb, hu, ↓reduceIte, hx0, ite_self, sub_zero,
              abs_of_nonneg y.height.property.1] using h
        calc (t : ℝ) * (y.height : ℝ)
            ≤ 1 * (y.height : ℝ) := mul_le_mul_of_nonneg_right t.property.2 y.height.property.1
          _ = (y.height : ℝ) := one_mul _
          _ < ε₀ := hyu
      · simp only [emb, γ, hu, ↓reduceIte, abs_zero]
        exact hε₀_pos
  exact h1.trans h2

/-- `ConnectedEberleinComb.Space` is locally path connected. -/
theorem connectedEberleinComb_locallyPathConnectedSpace :
    LocallyPathConnectedSpace ConnectedEberleinComb.Space := by
  open ConnectedEberleinComb in
  refine ⟨fun x ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨W, ⟨hW, _⟩, hWU⟩ ↦ mem_of_superset hW hWU⟩⟩⟩
  obtain ⟨V, hVU, hVopen, hxV⟩ := mem_nhds_iff.mp hU
  obtain ⟨W, hWopen, rfl⟩ := isOpen_induced_iff.mp hVopen
  rw [isOpen_pi_iff] at hWopen
  obtain ⟨I, u, hu, hIsub⟩ := hWopen (emb x) hxV
  have hball (o : I) : ∃ r : ℝ, 0 < r ∧ Metric.ball (emb x o.val) r ⊆ u o.val :=
    Metric.isOpen_iff.mp (hu o.val o.property).1 (emb x o.val) (hu o.val o.property).2
  choose r hr_pos hr_sub using hball
  let R : Finset ℝ := insert 1 (I.attach.image fun o ↦ r o)
  have hRne : R.Nonempty := ⟨1, Finset.mem_insert_self _ _⟩
  let ε₀ : ℝ := R.min' hRne
  have hε₀_pos : 0 < ε₀ := by
    rw [Finset.lt_min'_iff]
    intro a ha
    rcases Finset.mem_insert.mp ha with rfl | ha'
    · exact zero_lt_one
    · obtain ⟨o, _, rfl⟩ := Finset.mem_image.mp ha'
      exact hr_pos o
  have hε₀_le (o : I) : ε₀ ≤ r o :=
    Finset.min'_le R (r o)
      (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_attach _ o)))
  by_cases hh : (0 : ℝ) < (x.height : ℝ)
  · let ε := min ε₀ (x.height : ℝ)
    have hε_pos : 0 < ε := lt_min hε₀_pos hh
    let B : Set Space := {y | |emb y (some x.base) - (x.height : ℝ)| < ε}
    have hBopen : IsOpen B :=
      isOpen_lt (((continuous_apply (some x.base)).comp continuous_emb).sub continuous_const).abs
        continuous_const
    have hxB : x ∈ B := by
      simp only [B, mem_ofPred_eq, emb, ↓reduceIte, sub_self, abs_zero]
      exact hε_pos
    have hB_base : ∀ y ∈ B, y.base = x.base := by
      intro y hy
      by_contra hne
      have h0 : emb y (some x.base) = 0 := by simp only [emb, Ne.symm hne, ↓reduceIte]
      simp only [B, mem_ofPred_eq, h0, zero_sub, abs_neg, abs_of_pos hh] at hy
      exact (min_le_right ε₀ (x.height : ℝ)).not_gt hy
    have hBU : B ⊆ U := fun y hy ↦ hVU (hIsub fun o ho ↦ hr_sub ⟨o, ho⟩ (by
      rw [Metric.mem_ball, Real.dist_eq]
      have hbase := hB_base y hy
      cases o with
      | none =>
        simp only [emb, hbase, sub_self, abs_zero]
        exact hr_pos ⟨none, ho⟩
      | some u =>
        by_cases hu : u = x.base
        · subst hu
          have hy' : |(y.height : ℝ) - (x.height : ℝ)| < ε := by
            simpa only [emb, mem_ofPred_eq, hbase, ↓reduceIte, B] using hy
          have hlt : |(y.height : ℝ) - (x.height : ℝ)| < r ⟨some x.base, ho⟩ :=
            lt_of_lt_of_le hy' ((min_le_left _ _).trans (hε₀_le ⟨some x.base, ho⟩))
          simpa only [emb, hbase, ↓reduceIte, gt_iff_lt] using hlt
        · simp only [emb, hu, hbase, ↓reduceIte, sub_self, abs_zero]
          exact hr_pos ⟨some u, ho⟩))
    have hBpc : IsPathConnected B := by
      refine ⟨x, hxB, fun y hy ↦ ?_⟩
      have hbase := hB_base y hy
      let γ : unitInterval → Space := fun t ↦
        ⟨x.base, ⟨(1 - (t : ℝ)) * (x.height : ℝ) + (t : ℝ) * (y.height : ℝ),
          add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) x.height.property.1)
            (mul_nonneg t.property.1 y.height.property.1), by
          have h1 := mul_le_mul_of_nonneg_left x.height.property.2 (sub_nonneg.mpr t.property.2)
          have h2 := mul_le_mul_of_nonneg_left y.height.property.2 t.property.1
          linarith⟩⟩
      have hcont : Continuous γ := by
        rw [isEmbedding_emb.continuous_iff]
        refine continuous_pi fun o ↦ ?_
        cases o with
        | none =>
          have : (fun t ↦ (emb ∘ γ) t none) = fun _ ↦ (x.base : ℝ) := by funext t; rfl
          rw [this]; exact continuous_const
        | some u =>
          by_cases hu : u = x.base
          · have : (fun t : unitInterval ↦ (emb ∘ γ) t (some u)) =
                fun t : unitInterval ↦
                  (1 - (t : ℝ)) * (x.height : ℝ) + (t : ℝ) * (y.height : ℝ) := by
              funext t; simp only [hu, comp_apply, emb, ↓reduceIte, γ]
            rw [this]
            exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
              (continuous_subtypeVal.mul continuous_const)
          · have : (fun t ↦ (emb ∘ γ) t (some u)) = fun _ ↦ (0 : ℝ) := by
              funext t; simp only [comp_apply, emb, hu, ↓reduceIte, γ]
            rw [this]; exact continuous_const
      refine ⟨⟨⟨γ, hcont⟩, by cases x; simp [γ], by cases y; cases hbase; simp [γ]⟩, fun t ↦ ?_⟩
      simp only [Path.coe_mk_mk, B, mem_ofPred_eq, emb, γ, ↓reduceIte]
      have heq : (1 - (t : ℝ)) * (x.height : ℝ) + (t : ℝ) * (y.height : ℝ) - (x.height : ℝ) =
          (t : ℝ) * ((y.height : ℝ) - (x.height : ℝ)) := by ring
      rw [heq, abs_mul, abs_of_nonneg t.property.1]
      have hy' : |(y.height : ℝ) - (x.height : ℝ)| < ε := by
        simpa [B, emb, hbase] using hy
      calc (t : ℝ) * |(y.height : ℝ) - (x.height : ℝ)|
          ≤ 1 * |(y.height : ℝ) - (x.height : ℝ)| :=
            mul_le_mul_of_nonneg_right t.property.2 (abs_nonneg _)
        _ = |(y.height : ℝ) - (x.height : ℝ)| := one_mul _
        _ < ε := hy'
    exact ⟨B, ⟨hBopen.mem_nhds hxB, hBpc⟩, hBU⟩
  · have hx0 : (x.height : ℝ) = 0 := le_antisymm (not_lt.mp hh) x.height.property.1
    let B : Set Space :=
      {y | |(y.base : ℝ) - (x.base : ℝ)| < ε₀ ∧ ∀ o ∈ I, |emb y o - emb x o| < ε₀}
    have hBopen : IsOpen B := by
      have h1 : IsOpen {y : Space | |(y.base : ℝ) - (x.base : ℝ)| < ε₀} :=
        isOpen_lt ((continuous_subtypeVal.comp continuous_base).sub continuous_const).abs
          continuous_const
      have h2 : IsOpen (⋂ o ∈ (I : Set (Option unitInterval)),
          {y : Space | |emb y o - emb x o| < ε₀}) :=
        I.finite_toSet.isOpen_biInter fun o _ ↦
          isOpen_lt (((continuous_apply o).comp continuous_emb).sub continuous_const).abs
            continuous_const
      have heq : B = {y : Space | |(y.base : ℝ) - (x.base : ℝ)| < ε₀} ∩
          (⋂ o ∈ (I : Set (Option unitInterval)), {y : Space | |emb y o - emb x o| < ε₀}) := by
        ext y; simp only [mem_ofPred_eq, SetLike.mem_coe, mem_inter_iff, mem_iInter, B]
      rw [heq]
      exact h1.inter h2
    have hxB : x ∈ B := ⟨by simpa using hε₀_pos, fun o _ ↦ by simpa using hε₀_pos⟩
    have hBU : B ⊆ U := fun y hy ↦ hVU (hIsub fun o ho ↦ hr_sub ⟨o, ho⟩ (by
      rw [Metric.mem_ball, Real.dist_eq]
      exact lt_of_lt_of_le (hy.2 o ho) (hε₀_le ⟨o, ho⟩)))
    exact ⟨B, ⟨hBopen.mem_nhds hxB,
      connectedEberleinComb_isPathConnected_baseBox x hx0 I ε₀ hε₀_pos⟩, hBU⟩

/-- `ConnectedEberleinComb.Space` has no countable dispersion set. -/
theorem connectedEberleinComb_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet ConnectedEberleinComb.Space := by
  open ConnectedEberleinComb in
  intro ⟨D, hDcount, hDtd⟩
  have hI_uncount : ¬Countable unitInterval := by
    intro h
    have hle : #unitInterval ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hcard : #unitInterval = Cardinal.continuum := Cardinal.mk_Icc_real zero_lt_one
    rw [hcard] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  obtain ⟨b, hb⟩ : ∃ b : unitInterval, b ∉ Space.base '' D := by
    by_contra h
    push Not at h
    exact hI_uncount (countable_univ_iff.mp ((hDcount.image Space.base).mono fun b _ ↦ h b))
  let hair : unitInterval → Space := fun t ↦ ⟨b, t⟩
  have hhair_cont : Continuous hair := by
    rw [isEmbedding_emb.continuous_iff]
    refine continuous_pi fun o ↦ ?_
    cases o with
    | none =>
      have : (fun t ↦ (emb ∘ hair) t none) = fun _ ↦ (b : ℝ) := by funext t; rfl
      rw [this]; exact continuous_const
    | some u =>
      by_cases hu : u = b
      · have : (fun t : unitInterval ↦ (emb ∘ hair) t (some u)) =
            fun t : unitInterval ↦ (t : ℝ) := by
          funext t; simp only [hu, comp_apply, emb, ↓reduceIte, hair]
        rw [this]; exact continuous_subtypeVal
      · have : (fun t ↦ (emb ∘ hair) t (some u)) = fun _ ↦ (0 : ℝ) := by
          funext t; simp only [comp_apply, emb, hu, ↓reduceIte, hair]
        rw [this]; exact continuous_const
  have hsub_D : range hair ⊆ Dᶜ := by
    rintro _ ⟨t, rfl⟩ hmem
    exact hb ⟨⟨b, t⟩, hmem, rfl⟩
  have hconn : IsPreconnected (range hair) := by
    simpa only [image_univ] using isPreconnected_univ.image hair hhair_cont.continuousOn
  have hsub := hDtd (range hair) hsub_D hconn
  have heq := hsub (mem_range_self 0) (mem_range_self 1)
  exact zero_ne_one (congrArg (fun z : Space ↦ (z.height : ℝ)) heq)

end CompactHausdorffAndPolish

/-! ## Section 5: Concrete spaces part I -/

section ConcreteSpacesPart1

/-! ### 2. `ultrafilter-cofinite` -/

section UltrafilterCofiniteClosures

open UltrafilterCofinite

/-- `UltrafilterCofinite` does not have unique sequential limits:
`core n` converges to every `core m`. -/
theorem ultrafilterCofinite_not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace UltrafilterCofinite := by
  intro hUS
  have hconv (m : ℕ) : Tendsto core atTop (𝓝 (core m)) := by
    rw [tendsto_nhds]
    intro U hU hm
    have hcof : core ⁻¹' U ∈ (cofinite : Filter ℕ) := (hU m hm).1
    rw [Nat.cofinite_eq_atTop] at hcof
    exact hcof
  have heq := hUS.eq_of_tendsto (hconv 0) (hconv 1)
  cases heq

/-- `UltrafilterCofinite` is not sequentially discrete. -/
theorem ultrafilterCofinite_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace UltrafilterCofinite := by
  refine not_sequentiallyDiscreteSpace_of_tendsto (fun n ↦ core (n + 1)) (core 0) ?_
    (fun n h ↦ by cases h)
  rw [tendsto_nhds]
  intro U hU h0
  have hcof : core ⁻¹' U ∈ (cofinite : Filter ℕ) := (hU 0 h0).1
  rw [Nat.cofinite_eq_atTop] at hcof
  exact tendsto_add_atTop_nat 1 hcof

/-- `UltrafilterCofinite` is not sequential:
`range isolated` is sequentially closed but not closed. -/
theorem ultrafilterCofinite_not_sequentialSpace : ¬SequentialSpace UltrafilterCofinite := by
  intro _
  have hseq : IsSeqClosed (range isolated) := by
    intro u x hu hlim
    cases x with
    | isolated n => exact mem_range_self n
    | core m =>
      exfalso
      choose a ha using hu
      have hinf : (range a).Infinite := by
        intro hfin
        let U : Set UltrafilterCofinite := (isolated '' range a)ᶜ
        have hUopen : IsOpen U := fun k _ ↦ by
          refine ⟨by simp [U, preimage], ?_⟩
          have hpre : isolated ⁻¹' U = (range a)ᶜ := by
            ext n; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_image, mem_range,
                isolated.injEq, exists_eq_right, not_exists, U]
          rw [hpre]
          exact hyperfilter_le_cofinite hfin.compl_mem_cofinite
        have hxm : core m ∈ U := by simp only [mem_compl_iff, mem_image, mem_range, reduceCtorEq,
            and_false, exists_const, not_false_eq_true, U]
        obtain ⟨n, hn⟩ := (hlim.eventually (hUopen.mem_nhds hxm)).exists
        exact hn ⟨a n, mem_range_self n, ha n⟩
      -- Split the infinite set `range a` into two infinite disjoint subsets via an enumeration.
      have _ : Infinite (range a) := hinf.to_subtype
      let e : ℕ ↪ range a := Infinite.natEmbedding (range a)
      let B₁ : Set ℕ := range fun k ↦ (e (2 * k)).val
      let B₂ : Set ℕ := range fun k ↦ (e (2 * k + 1)).val
      have hdisj : Disjoint B₁ B₂ := by
        rw [Set.disjoint_left]
        rintro _ ⟨k₁, rfl⟩ ⟨k₂, heq⟩
        have h := e.injective (Subtype.ext heq)
        omega
      have hnot_both : B₁ ∉ hyperfilter ℕ ∨ B₂ ∉ hyperfilter ℕ := by
        by_contra h
        push Not at h
        have hemp := Filter.inter_mem h.1 h.2
        rw [hdisj.inter_eq] at hemp
        exact Filter.empty_notMem _ hemp
      have hfail : ∀ B : Set ℕ, B ∉ hyperfilter ℕ → (∀ N, ∃ n ≥ N, a n ∈ B) → False := by
        intro B hB hfreq
        let U : Set UltrafilterCofinite := (isolated '' B)ᶜ
        have hUopen : IsOpen U := fun k _ ↦ by
          refine ⟨by simp [U, preimage], ?_⟩
          have hpre : isolated ⁻¹' U = Bᶜ := by ext n; simp only [preimage_compl, mem_compl_iff,
              mem_preimage, mem_image, isolated.injEq, exists_eq_right, U]
          rw [hpre]
          exact Ultrafilter.compl_mem_iff_notMem.mpr hB
        obtain ⟨N, hN⟩ :=
          Filter.eventually_atTop.mp (hlim.eventually (hUopen.mem_nhds (by simp [U])))
        obtain ⟨n, hnN, hanB⟩ := hfreq N
        exact hN n hnN ⟨a n, hanB, ha n⟩
      have hfreq_of_inf (B : Set ℕ) (hBsub : B ⊆ range a) (hBinf : B.Infinite) :
          ∀ N, ∃ n ≥ N, a n ∈ B := by
        intro N
        have hfin : (a '' Iio N).Finite := (finite_Iio N).image a
        obtain ⟨y, hyB, hynot⟩ := hBinf.exists_notMem_finite hfin
        obtain ⟨n, rfl⟩ := hBsub hyB
        refine ⟨n, ?_, hyB⟩
        by_contra hlt
        exact hynot ⟨n, not_le.mp hlt, rfl⟩
      rcases hnot_both with hB1 | hB2
      · refine hfail B₁ hB1 (hfreq_of_inf B₁ (by rintro _ ⟨k, rfl⟩; exact (e (2 * k)).property) ?_)
        have hinj : Injective (fun k ↦ (e (2 * k)).val) := fun k₁ k₂ h ↦ by
          have := e.injective (Subtype.ext h); omega
        exact Set.infinite_range_of_injective hinj
      · refine hfail B₂ hB2
          (hfreq_of_inf B₂ (by rintro _ ⟨k, rfl⟩; exact (e (2 * k + 1)).property) ?_)
        have hinj : Injective (fun k ↦ (e (2 * k + 1)).val) := fun k₁ k₂ h ↦ by
          have := e.injective (Subtype.ext h); omega
        exact Set.infinite_range_of_injective hinj
  have hclosed : IsClosed (range isolated) := hseq.isClosed
  have hopen : IsOpen (range isolated)ᶜ := hclosed.isOpen_compl
  have h0 : core 0 ∈ (range isolated)ᶜ := by simp only [mem_compl_iff, mem_range, reduceCtorEq,
      exists_const, not_false_eq_true]
  have hmem : isolated ⁻¹' (range isolated)ᶜ ∈ hyperfilter ℕ := (hopen 0 h0).2
  have hemp : isolated ⁻¹' (range isolated)ᶜ = ∅ := by ext n; simp only [preimage_compl,
      preimage_range, compl_univ, mem_empty_iff_false]
  rw [hemp] at hmem
  exact Filter.empty_notMem _ hmem

/-- `UltrafilterCofinite` is not totally disconnected: `range core` is connected. -/
theorem ultrafilterCofinite_not_totallyDisconnectedSpace :
    ¬TotallyDisconnectedSpace UltrafilterCofinite := by
  intro htd
  have hconn : IsPreconnected (range core) := by
    intro U V hU hV hcov ⟨_, ⟨m₁, rfl⟩, hm₁⟩ ⟨_, ⟨m₂, rfl⟩, hm₂⟩
    have hc1 : core ⁻¹' U ∈ (cofinite : Filter ℕ) := (hU m₁ hm₁).1
    have hc2 : core ⁻¹' V ∈ (cofinite : Filter ℕ) := (hV m₂ hm₂).1
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hc1 hc2)
    exact ⟨core n, mem_range_self n, hn.1, hn.2⟩
  have hsub := htd.isTotallyDisconnected_univ (range core) (subset_univ _) hconn
  have heq := hsub (mem_range_self 0) (mem_range_self 1)
  cases heq

/-- `UltrafilterCofinite` is not locally connected: every open neighbourhood of `core 0`
contains an isolated (clopen) point. -/
theorem ultrafilterCofinite_not_locallyConnectedSpace :
    ¬LocallyConnectedSpace UltrafilterCofinite := by
  intro _
  let V := connectedComponentIn (univ : Set UltrafilterCofinite) (core 0)
  have hVopen : IsOpen V := isOpen_univ.connectedComponentIn
  have hVconn : IsPreconnected V := isPreconnected_connectedComponentIn
  have h0V : core 0 ∈ V := mem_connectedComponentIn (mem_univ _)
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (hVopen 0 h0V).2
  have hiso_open : IsOpen ({isolated n} : Set UltrafilterCofinite) := fun _ h ↦ by simp only [
      mem_singleton_iff, reduceCtorEq] at h
  have hiso_clopen : IsClopen ({isolated n} : Set UltrafilterCofinite) :=
    ⟨isClosed_singleton, hiso_open⟩
  have hinter := hVconn {isolated n} {isolated n}ᶜ hiso_open hiso_clopen.isClosed.isOpen_compl
    (fun x _ ↦ by
      by_cases hx : x = isolated n
      · exact Or.inl hx
      · exact Or.inr hx)
    ⟨isolated n, hn, rfl⟩ ⟨core 0, h0V, by simp⟩
  obtain ⟨x, _, hx1, hx2⟩ := hinter
  exact hx2 hx1

/-- `UltrafilterCofinite` is extremally disconnected. -/
theorem ultrafilterCofinite_extremallyDisconnected :
    ExtremallyDisconnected UltrafilterCofinite := by
  refine ⟨fun U hU ↦ ?_⟩
  by_cases hmem : isolated ⁻¹' U ∈ hyperfilter ℕ
  · have hcl : closure U = U ∪ range core := by
      apply Subset.antisymm
      · intro x hx
        cases x with
        | core m => exact Or.inr (mem_range_self m)
        | isolated n =>
          have hiso : IsOpen ({isolated n} : Set UltrafilterCofinite) := fun _ h ↦ by simp only [
              mem_singleton_iff, reduceCtorEq] at h
          obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.mp hx {isolated n} hiso rfl
          exact Or.inl ((mem_singleton_iff.mp hy1) ▸ hy2)
      · refine union_subset subset_closure ?_
        rintro _ ⟨m, rfl⟩
        rw [mem_closure_iff]
        intro W hW hmW
        obtain ⟨n, hnW, hnU⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem (hW m hmW).2 hmem)
        exact ⟨isolated n, hnW, hnU⟩
    rw [hcl]
    intro m _
    refine ⟨?_, ?_⟩
    · have : core ⁻¹' (U ∪ range core) = (Set.univ : Set ℕ) :=
        eq_univ_of_forall fun n ↦ Or.inr (mem_range_self n)
      rw [this]; exact Filter.univ_mem
    · exact Filter.mem_of_superset hmem (preimage_mono subset_union_left)
  · have hUsub : U ⊆ range isolated := by
      intro x hx
      cases x with
      | isolated n => exact mem_range_self n
      | core m => exact (hmem (hU m hx).2).elim
    have hcl : closure U = U := by
      apply IsClosed.closure_eq
      rw [← isOpen_compl_iff]
      intro m _
      refine ⟨?_, ?_⟩
      · have : core ⁻¹' Uᶜ = (Set.univ : Set ℕ) := eq_univ_of_forall fun n hn ↦ by
          obtain ⟨k, hk⟩ := hUsub hn; cases hk
        rw [this]; exact Filter.univ_mem
      · rw [preimage_compl]
        exact Ultrafilter.compl_mem_iff_notMem.mpr hmem
    rw [hcl]
    exact hU

/-- `UltrafilterCofinite` is not semiregular: every regular open neighbourhood of `core 0`
contains `core 1`. -/
theorem ultrafilterCofinite_not_semiregularSpace : ¬SemiregularSpace UltrafilterCofinite := by
  intro hsr
  have hopen : IsOpen ({core 1}ᶜ : Set UltrafilterCofinite) := isClosed_singleton.isOpen_compl
  obtain ⟨W, hWreg, h0W, hWsub⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open (by simp : core 0 ∈ ({core 1}ᶜ : Set _)) hopen
  have hWopen : IsOpen W := hsr.isTopologicalBasis.isOpen hWreg
  have hmem : isolated ⁻¹' W ∈ hyperfilter ℕ := (hWopen 0 h0W).2
  have hcl : core 1 ∈ closure W := by
    rw [mem_closure_iff]
    intro V hV h1V
    obtain ⟨n, hnV, hnW⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem (hV 1 h1V).2 hmem)
    exact ⟨isolated n, hnV, hnW⟩
  have hcl_open : IsOpen (closure W) :=
    ultrafilterCofinite_extremallyDisconnected.open_closure W hWopen
  have h1W : core 1 ∈ W := by
    change interior (closure W) = W at hWreg
    rw [← hWreg, hcl_open.interior_eq]
    exact hcl
  exact hWsub h1W rfl

/-- `UltrafilterCofinite` is not pseudocompact. -/
theorem ultrafilterCofinite_not_pseudocompactSpace : ¬PseudocompactSpace UltrafilterCofinite := by
  classical
  let E : Set ℕ := {n | Even n}
  let O : Set ℕ := {n | Odd n}
  have hdisj : Disjoint E O := Set.disjoint_left.mpr fun n he ho ↦ (Nat.not_even_iff_odd.mpr ho) he
  have hnot_both : E ∉ hyperfilter ℕ ∨ O ∉ hyperfilter ℕ := by
    by_contra h
    push Not at h
    have hemp := Filter.inter_mem h.1 h.2
    rw [hdisj.inter_eq] at hemp
    exact Filter.empty_notMem _ hemp
  obtain ⟨A, hAnot, hAinf⟩ : ∃ A : Set ℕ, A ∉ hyperfilter ℕ ∧ A.Infinite := by
    rcases hnot_both with hE | hO
    · exact ⟨E, hE, (Set.infinite_range_of_injective (f := fun k : ℕ ↦ 2 * k)
        (fun a b h ↦ by dsimp only at h; omega)).mono (by rintro _ ⟨k, rfl⟩; exact ⟨k, by ring⟩)⟩
    · exact ⟨O, hO, (Set.infinite_range_of_injective (f := fun k : ℕ ↦ 2 * k + 1)
        (fun a b h ↦ by dsimp only at h; omega)).mono (by rintro _ ⟨k, rfl⟩; exact ⟨k, rfl⟩)⟩
  have _ : Infinite A := hAinf.to_subtype
  let e : ℕ ↪ A := Infinite.natEmbedding A
  let f : UltrafilterCofinite → ℝ := fun x ↦
    match x with
    | isolated n => if h : ∃ k, (e k).val = n then (h.choose : ℝ) else 0
    | core _ => 0
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    cases x with
    | isolated n =>
      have hiso : IsOpen ({isolated n} : Set UltrafilterCofinite) := fun _ h ↦ by simp only [
          mem_singleton_iff, reduceCtorEq] at h
      have hnhds : 𝓝 (isolated n : UltrafilterCofinite) = pure (isolated n) :=
        le_antisymm (le_pure_iff.mpr (hiso.mem_nhds rfl)) (pure_le_nhds _)
      rw [ContinuousAt, hnhds, Filter.tendsto_pure_left]
      exact fun _ h ↦ mem_of_mem_nhds h
    | core m =>
      let U : Set UltrafilterCofinite := (isolated '' A)ᶜ
      have hUopen : IsOpen U := fun k _ ↦ by
        refine ⟨by simp [U, preimage], ?_⟩
        have hpre : isolated ⁻¹' U = Aᶜ := by ext n; simp only [preimage_compl, mem_compl_iff,
            mem_preimage, mem_image, isolated.injEq, exists_eq_right, U]
        rw [hpre]
        exact Ultrafilter.compl_mem_iff_notMem.mpr hAnot
      refine (continuousAt_const (y := (0 : ℝ))).congr
        (Filter.eventuallyEq_iff_exists_mem.mpr ⟨U, hUopen.mem_nhds (by simp [U]), fun y hy ↦ ?_⟩)
      cases y with
      | core _ => rfl
      | isolated n =>
        simp only [f]
        split_ifs with h
        · obtain ⟨k, rfl⟩ := h
          exact (hy ⟨(e k).val, (e k).property, rfl⟩).elim
        · rfl
  intro hpseudo
  obtain ⟨M, hM⟩ := (hpseudo.bddAbove_and_bddBelow_range ⟨f, hf_cont⟩).1
  obtain ⟨k, hk⟩ := exists_nat_gt M
  have hmem : (k : ℝ) ∈ range (⟨f, hf_cont⟩ : C(UltrafilterCofinite, ℝ)) := by
    refine ⟨isolated (e k).val, ?_⟩
    simp only [ContinuousMap.coe_mk, f]
    split_ifs with h
    · exact congrArg Nat.cast (e.injective (Subtype.ext h.choose_spec))
    · exact (h ⟨k, rfl⟩).elim
  linarith [hM hmem]

/-- `UltrafilterCofinite` is paracompact. -/
theorem ultrafilterCofinite_paracompactSpace : ParacompactSpace UltrafilterCofinite := by
  classical
  refine ⟨fun ι s hs hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ (core 0))
  have hcof : (core ⁻¹' s i₀)ᶜ.Finite := (hs i₀ 0 hi₀).1
  have hcov_core : ∀ n : ℕ, ∃ i : ι, core n ∈ s i := fun n ↦
    mem_iUnion.mp (hcov.symm ▸ mem_univ (core n))
  choose icore hicore using hcov_core
  let F : Finset ι := insert i₀ (hcof.toFinset.image icore)
  let R : Set ℕ := {n | ∀ i ∈ F, isolated n ∉ s i}
  let ι' := F ⊕ R
  let t : ι' → Set UltrafilterCofinite := fun j ↦ match j with
    | .inl i => s i.val
    | .inr n => {isolated n.val}
  refine ⟨ι', t, ?_, ?_, ?_, ?_⟩
  · rintro (i | n)
    · exact hs i.val
    · exact fun _ h ↦ (by cases h)
  · apply eq_univ_of_forall
    intro x
    cases x with
    | core m =>
      by_cases hm : core m ∈ s i₀
      · exact mem_iUnion.mpr ⟨.inl ⟨i₀, Finset.mem_insert_self _ _⟩, hm⟩
      · have hmF : icore m ∈ F :=
          Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (hcof.mem_toFinset.mpr hm))
        exact mem_iUnion.mpr ⟨.inl ⟨icore m, hmF⟩, hicore m⟩
    | isolated n =>
      by_cases hn : ∃ i ∈ F, isolated n ∈ s i
      · obtain ⟨i, hiF, hni⟩ := hn
        exact mem_iUnion.mpr ⟨.inl ⟨i, hiF⟩, hni⟩
      · push Not at hn
        exact mem_iUnion.mpr ⟨.inr ⟨n, hn⟩, rfl⟩
  · intro x
    cases x with
    | isolated n =>
      have hiso : IsOpen ({isolated n} : Set UltrafilterCofinite) := fun _ h ↦ by simp only [
          mem_singleton_iff, reduceCtorEq] at h
      refine ⟨{isolated n}, hiso.mem_nhds rfl, ?_⟩
      have hsub : {j : ι' | (t j ∩ {isolated n}).Nonempty} ⊆
          (Sum.inl '' (Set.univ : Set F)) ∪
          {j : ι' | ∃ h : n ∈ R, j = .inr ⟨n, h⟩} := by
        rintro (i | ⟨k, hk⟩) ⟨y, hy1, hy2⟩
        · exact Or.inl ⟨i, mem_univ _, rfl⟩
        · have heq : k = n := isolated.inj (hy1.symm.trans hy2)
          subst heq
          exact Or.inr ⟨hk, rfl⟩
      have hfin1 : (Sum.inl '' (Set.univ : Set F) : Set ι').Finite := finite_univ.image _
      have hfin2 : ({j : ι' | ∃ h : n ∈ R, j = .inr ⟨n, h⟩} : Set ι').Finite := by
        by_cases hn : n ∈ R
        · exact (finite_singleton (.inr ⟨n, hn⟩)).subset (by rintro _ ⟨_, rfl⟩; rfl)
        · exact finite_empty.subset (by rintro _ ⟨h, _⟩; exact (hn h).elim)
      exact (hfin1.union hfin2).subset hsub
    | core m =>
      have hR_not : R ∉ hyperfilter ℕ := by
        intro hR
        have hU0 : isolated ⁻¹' s i₀ ∈ hyperfilter ℕ := (hs i₀ 0 hi₀).2
        obtain ⟨n, hnR, hn0⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hR hU0)
        exact hnR i₀ (Finset.mem_insert_self _ _) hn0
      let W : Set UltrafilterCofinite := (isolated '' R)ᶜ
      have hWopen : IsOpen W := fun k _ ↦ by
        refine ⟨by simp [W, preimage], ?_⟩
        have hpre : isolated ⁻¹' W = Rᶜ := by ext n; simp only [preimage_compl, mem_compl_iff,
            mem_preimage, mem_image, isolated.injEq, exists_eq_right, W]
        rw [hpre]
        exact Ultrafilter.compl_mem_iff_notMem.mpr hR_not
      refine ⟨W, hWopen.mem_nhds (by simp [W]), ?_⟩
      have hsub : {j : ι' | (t j ∩ W).Nonempty} ⊆ Sum.inl '' (Set.univ : Set F) := by
        rintro (i | ⟨k, hk⟩) ⟨y, hy1, hy2⟩
        · exact ⟨i, mem_univ _, rfl⟩
        · exact (hy2 ⟨k, hk, hy1.symm⟩).elim
      exact (finite_univ.image _).subset hsub
  · rintro (i | ⟨n, _⟩)
    · exact ⟨i.val, Subset.rfl⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ (isolated n))
      exact ⟨i, singleton_subset_iff.mpr hi⟩

end UltrafilterCofiniteClosures

/-! ### 11. `hart-modified-cocountable` -/

section HartModifiedClosures

open HartModifiedCocountable

/-- `HartModifiedCocountable` is not sequentially discrete: `right n → right ∞`. -/
theorem hartModifiedCocountable_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace HartModifiedCocountable := by
  let u : ℕ → OnePoint ℕ := fun n ↦ (n : OnePoint ℕ)
  have hu : Tendsto u atTop (𝓝 (OnePoint.infty : OnePoint ℕ)) := by
    rw [tendsto_nhds]
    intro U hU hinf
    have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ.Finite :=
      ((OnePoint.isOpen_iff_of_mem' hinf).mp hU).1.finite_of_discrete
    obtain ⟨N, hN⟩ := hfin.bddAbove
    exact Filter.eventually_atTop.mpr ⟨N + 1, fun n hn ↦ by
      by_contra hnot; exact absurd (hN hnot) (by omega)⟩
  refine not_sequentiallyDiscreteSpace_of_tendsto (right ∘ u) (right OnePoint.infty)
    ((continuous_right.tendsto _).comp hu) (fun n h ↦ ?_)
  exact OnePoint.coe_ne_infty n (Sum.inr.inj h)

/-- Every compact subset of `HartModifiedCocountable` is closed (`KCSpace`). -/
theorem hartModifiedCocountable_kcSpace : KCSpace HartModifiedCocountable := by
  have _ : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  refine ⟨fun K hK ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  intro _
  refine ⟨by simpa only [compl_compl] using countable_of_isCompact hK, ?_⟩
  rw [preimage_compl, isOpen_compl_iff]
  have hclosed_right : IsClosed (range right) := by
    rw [← isOpen_compl_iff, isOpen_iff]
    intro _
    exact ⟨by simpa only [compl_compl] using countable_range right, by
      have : right ⁻¹' (range right)ᶜ = ∅ := by ext a; simp
      rw [this]; exact isOpen_empty⟩
  have hKright : IsCompact (K ∩ range right) := hK.inter_right hclosed_right
  have hright_emb : IsEmbedding right := by
    refine .mk ⟨?_⟩ Sum.inr_injective
    ext s
    constructor
    · intro hs
      refine ⟨range left ∪ right '' s, ?_, ?_⟩
      · rw [isOpen_iff]
        intro _
        refine ⟨?_, ?_⟩
        · exact (countable_range right).mono fun x hx ↦ by
            rcases x with r | a
            · exact (hx (Or.inl (mem_range_self r))).elim
            · exact mem_range_self a
        · have : right ⁻¹' (range left ∪ right '' s) = s := by
            ext a
            simp only [right, left]
            exact ⟨fun h ↦ h.elim (fun ⟨_, hr⟩ ↦ by cases hr) (fun ⟨b, hb, hba⟩ ↦
              (Sum.inr.inj hba) ▸ hb), fun ha ↦ Or.inr ⟨a, ha, rfl⟩⟩
          rwa [this]
      · ext a
        simp only [right, left]
        exact ⟨fun h ↦ h.elim (fun ⟨_, hr⟩ ↦ by cases hr) (fun ⟨b, hb, hba⟩ ↦
          (Sum.inr.inj hba) ▸ hb), fun ha ↦ Or.inr ⟨a, ha, rfl⟩⟩
    · rintro ⟨U, hU, rfl⟩
      by_cases hne : U.Nonempty
      · exact (hU hne).2
      · rw [Set.not_nonempty_iff_eq_empty.mp hne]; exact isOpen_empty
  have hpre_comp : IsCompact (right ⁻¹' K) := by
    rw [hright_emb.isCompact_iff]
    have heq : right '' (right ⁻¹' K) = K ∩ range right := by
      rw [image_preimage_eq_inter_range]
    rwa [heq]
  exact hpre_comp.isClosed

/-- `HartModifiedCocountable` has a KC square. -/
theorem hartModifiedCocountable_kcSquare : KCSquare HartModifiedCocountable := by
  have _ : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have hKC := hartModifiedCocountable_kcSpace
  refine ⟨⟨fun K hK ↦ ?_⟩⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨x, y⟩ hxy
  have hK1 : (Prod.fst '' K).Countable := countable_of_isCompact (hK.image continuous_fst)
  have hK2 : (Prod.snd '' K).Countable := countable_of_isCompact (hK.image continuous_snd)
  have hopen_of_left (r : ℝ) (C : Set HartModifiedCocountable) (hC : C.Countable) :
      IsOpen ((range right ∪ (C \ {left r}))ᶜ) := by
    rw [isOpen_iff]
    intro _
    refine ⟨by simpa using (countable_range right).union (hC.mono sdiff_subset), ?_⟩
    have : right ⁻¹' (range right ∪ (C \ {left r}))ᶜ = ∅ := by ext a; simp only [compl_sup,
        preimage_inter, preimage_compl, preimage_range, compl_univ, preimage_sdiff, empty_subset,
        inf_of_le_left, mem_empty_iff_false]
    rw [this]; exact isOpen_empty
  have hslice1 (a : HartModifiedCocountable) : IsClosed {b | (a, b) ∈ K} := by
    have hcomp : IsCompact (K ∩ ({a} ×ˢ (Set.univ : Set HartModifiedCocountable))) :=
      hK.inter_right (isClosed_singleton.prod isClosed_univ)
    have himg : Prod.snd '' (K ∩ ({a} ×ˢ (Set.univ : Set HartModifiedCocountable))) =
        {b | (a, b) ∈ K} := by
      ext b; simp only [mem_image, mem_inter_iff, mem_prod, mem_singleton_iff, mem_univ, and_true,
          Prod.exists, exists_eq_right, mem_ofPred_eq]
    rw [← himg]
    exact hKC.isClosed_of_isCompact _ (hcomp.image continuous_snd)
  have hslice2 (b : HartModifiedCocountable) : IsClosed {a | (a, b) ∈ K} := by
    have hcomp : IsCompact (K ∩ ((Set.univ : Set HartModifiedCocountable) ×ˢ {b})) :=
      hK.inter_right (isClosed_univ.prod isClosed_singleton)
    have himg : Prod.fst '' (K ∩ ((Set.univ : Set HartModifiedCocountable) ×ˢ {b})) =
        {a | (a, b) ∈ K} := by
      ext a; simp only [mem_image, mem_inter_iff, mem_prod, mem_univ, mem_singleton_iff, true_and,
          Prod.exists, exists_and_right, ↓existsAndEq, and_true, exists_eq_right, mem_ofPred_eq]
    rw [← himg]
    exact hKC.isClosed_of_isCompact _ (hcomp.image continuous_fst)
  rcases x with r | a
  · let U : Set HartModifiedCocountable := (range right ∪ (Prod.fst '' K \ {left r}))ᶜ
    let V : Set HartModifiedCocountable := {b | (left r, b) ∈ K}ᶜ
    have hUopen : IsOpen U := hopen_of_left r (Prod.fst '' K) hK1
    have hVopen : IsOpen V := (hslice1 (left r)).isOpen_compl
    have hxU : left r ∈ U := by
      rintro (⟨_, h⟩ | ⟨_, h⟩)
      · cases h
      · exact h rfl
    have hyV : y ∈ V := hxy
    refine mem_of_superset ((hUopen.prod hVopen).mem_nhds ⟨hxU, hyV⟩) ?_
    rintro ⟨a, b⟩ ⟨haU, hbV⟩ habK
    have ha_eq : a = left r := by
      by_contra hne
      exact haU (Or.inr ⟨⟨(a, b), habK, rfl⟩, hne⟩)
    subst ha_eq
    exact hbV habK
  · rcases y with r | b
    · let U : Set HartModifiedCocountable := {c | (c, left r) ∈ K}ᶜ
      let V : Set HartModifiedCocountable := (range right ∪ (Prod.snd '' K \ {left r}))ᶜ
      have hUopen : IsOpen U := (hslice2 (left r)).isOpen_compl
      have hVopen : IsOpen V := hopen_of_left r (Prod.snd '' K) hK2
      have hxU : right a ∈ U := hxy
      have hyV : left r ∈ V := by
        rintro (⟨_, h⟩ | ⟨_, h⟩)
        · cases h
        · exact h rfl
      refine mem_of_superset ((hUopen.prod hVopen).mem_nhds ⟨hxU, hyV⟩) ?_
      rintro ⟨c, b⟩ ⟨hcU, hbV⟩ hcbK
      have hb_eq : b = left r := by
        by_contra hne
        exact hbV (Or.inr ⟨⟨(c, b), hcbK, rfl⟩, hne⟩)
      subst hb_eq
      exact hcU hcbK
    · let emb : OnePoint ℕ × OnePoint ℕ → HartModifiedCocountable × HartModifiedCocountable :=
        fun p ↦ (right p.1, right p.2)
      have hclosed_rr : IsClosed (range right ×ˢ range right) := by
        have hcr : IsClosed (range right) := by
          rw [← isOpen_compl_iff, isOpen_iff]
          intro _
          exact ⟨by simpa only [compl_compl] using countable_range right, by
            have : right ⁻¹' (range right)ᶜ = ∅ := by ext z; simp
            rw [this]; exact isOpen_empty⟩
        exact hcr.prod hcr
      have hKrr_comp : IsCompact (K ∩ (range right ×ˢ range right)) := hK.inter_right hclosed_rr
      have hemb_isEmb : IsEmbedding emb := by
        have hright_emb : IsEmbedding right := by
          refine .mk ⟨?_⟩ Sum.inr_injective
          ext s
          constructor
          · intro hs
            refine ⟨range left ∪ right '' s, ?_, ?_⟩
            · rw [isOpen_iff]; intro _
              refine ⟨(countable_range right).mono fun z hz ↦ by
                  rcases z with r | c
                  · exact (hz (Or.inl (mem_range_self r))).elim
                  · exact mem_range_self c, ?_⟩
              have : right ⁻¹' (range left ∪ right '' s) = s := by
                ext c
                simp only [right, left]
                exact ⟨fun h ↦ h.elim (fun ⟨_, hr⟩ ↦ by cases hr) (fun ⟨d, hd, hdc⟩ ↦
                  (Sum.inr.inj hdc) ▸ hd), fun hc ↦ Or.inr ⟨c, hc, rfl⟩⟩
              rwa [this]
            · ext c
              simp only [right, left]
              exact ⟨fun h ↦ h.elim (fun ⟨_, hr⟩ ↦ by cases hr) (fun ⟨d, hd, hdc⟩ ↦
                (Sum.inr.inj hdc) ▸ hd), fun hc ↦ Or.inr ⟨c, hc, rfl⟩⟩
          · rintro ⟨U, hU, rfl⟩
            by_cases hne : U.Nonempty
            · exact (hU hne).2
            · rw [Set.not_nonempty_iff_eq_empty.mp hne]; exact isOpen_empty
        exact hright_emb.prodMap hright_emb
      have hpre_comp : IsCompact (emb ⁻¹' K) := by
        rw [hemb_isEmb.isCompact_iff]
        have heq : emb '' (emb ⁻¹' K) = K ∩ (range right ×ˢ range right) := by
          ext ⟨p, q⟩
          constructor
          · rintro ⟨⟨u, v⟩, huv, he⟩
            obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
            exact ⟨huv, mem_range_self u, mem_range_self v⟩
          · rintro ⟨hpq, ⟨u, rfl⟩, ⟨v, rfl⟩⟩
            exact ⟨(u, v), hpq, rfl⟩
        rwa [heq]
      have hpre_closed : IsClosed (emb ⁻¹' K) := hpre_comp.isClosed
      obtain ⟨U₀, V₀, hU₀, hV₀, haU₀, hbV₀, hUV₀⟩ :=
        isOpen_prod_iff.mp hpre_closed.isOpen_compl a b hxy
      let U : Set HartModifiedCocountable := (range left \ (Prod.fst '' K)) ∪ right '' U₀
      let V : Set HartModifiedCocountable := (range left \ (Prod.snd '' K)) ∪ right '' V₀
      have hUopen : IsOpen U := by
        rw [isOpen_iff]; intro _
        refine ⟨?_, ?_⟩
        · exact (hK1.union (countable_range right)).mono fun z hz ↦ by
            rcases z with r | c
            · left; by_contra hnot; exact hz (Or.inl ⟨mem_range_self r, hnot⟩)
            · exact Or.inr (mem_range_self c)
        · have : right ⁻¹' U = U₀ := by
            ext c
            simp only [U, right, left]
            exact ⟨fun h ↦ h.elim (fun ⟨⟨_, hr⟩, _⟩ ↦ by cases hr) (fun ⟨d, hd, hdc⟩ ↦
              (Sum.inr.inj hdc) ▸ hd), fun hc ↦ Or.inr ⟨c, hc, rfl⟩⟩
          rwa [this]
      have hVopen : IsOpen V := by
        rw [isOpen_iff]; intro _
        refine ⟨?_, ?_⟩
        · exact (hK2.union (countable_range right)).mono fun z hz ↦ by
            rcases z with r | c
            · left; by_contra hnot; exact hz (Or.inl ⟨mem_range_self r, hnot⟩)
            · exact Or.inr (mem_range_self c)
        · have : right ⁻¹' V = V₀ := by
            ext c
            simp only [V, right, left]
            exact ⟨fun h ↦ h.elim (fun ⟨⟨_, hr⟩, _⟩ ↦ by cases hr) (fun ⟨d, hd, hdc⟩ ↦
              (Sum.inr.inj hdc) ▸ hd), fun hc ↦ Or.inr ⟨c, hc, rfl⟩⟩
          rwa [this]
      refine mem_of_superset
        ((hUopen.prod hVopen).mem_nhds ⟨Or.inr ⟨a, haU₀, rfl⟩, Or.inr ⟨b, hbV₀, rfl⟩⟩) ?_
      rintro ⟨p, q⟩ ⟨hpU, hqV⟩ hpqK
      rcases hpU with ⟨_, hpnot⟩ | ⟨u, huU₀, rfl⟩
      · exact hpnot ⟨(p, q), hpqK, rfl⟩
      rcases hqV with ⟨_, hqnot⟩ | ⟨v, hvV₀, rfl⟩
      · exact hqnot ⟨(right u, q), hpqK, rfl⟩
      exact (hUV₀ (show (u, v) ∈ U₀ ×ˢ V₀ from ⟨huU₀, hvV₀⟩)) hpqK

/-- `HartModifiedCocountable` is not countably tight. -/
theorem hartModifiedCocountable_not_countablyTightSpace :
    ¬CountablyTightSpace HartModifiedCocountable := by
  intro hCT
  have hcl : right OnePoint.infty ∈ closure (range left) := by
    rw [mem_closure_iff]
    intro U hU hinfU
    have hcount : (left ⁻¹' Uᶜ).Countable := (hU ⟨_, hinfU⟩).1.preimage Sum.inl_injective
    have hR_uncount : ¬Countable ℝ := by
      intro h
      have hle : #ℝ ≤ ℵ₀ := Cardinal.mk_le_aleph0
      rw [Cardinal.mk_real] at hle
      exact Cardinal.aleph0_lt_continuum.not_ge hle
    obtain ⟨r, hr⟩ : ∃ r : ℝ, left r ∈ U := by
      by_contra h
      push Not at h
      exact hR_uncount (countable_univ_iff.mp (hcount.mono fun r _ ↦ h r))
    exact ⟨left r, hr, mem_range_self r⟩
  obtain ⟨B, hBsub, hBcount, hinfB⟩ := hCT.out (range left) (right OnePoint.infty) hcl
  have hBc_open : IsOpen Bᶜ := by
    rw [isOpen_iff]; intro _
    refine ⟨by simpa only [compl_compl] using hBcount, ?_⟩
    have : right ⁻¹' Bᶜ = (Set.univ : Set (OnePoint ℕ)) := eq_univ_of_forall fun a ha ↦ by
      obtain ⟨r, hr⟩ := hBsub ha; cases hr
    rw [this]; exact isOpen_univ
  have hinfBc : right OnePoint.infty ∈ Bᶜ := fun h ↦ by
    obtain ⟨r, hr⟩ := hBsub h; cases hr
  obtain ⟨y, hyBc, hyB⟩ := mem_closure_iff.mp hinfB Bᶜ hBc_open hinfBc
  exact hyBc hyB

/-- `HartModifiedCocountable` has no countable dispersion set. -/
theorem hartModifiedCocountable_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet HartModifiedCocountable := by
  intro ⟨D, hDcount, hDtd⟩
  have hR_uncount : ¬Countable ℝ := by
    intro h
    have hle : #ℝ ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Cardinal.mk_real] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hconn : IsPreconnected (Dᶜ : Set HartModifiedCocountable) := by
    intro U V hU hV hcov ⟨x, hxD, hxU⟩ ⟨y, hyD, hyV⟩
    have hbad : (D ∪ Uᶜ ∪ Vᶜ).Countable :=
      (hDcount.union (hU ⟨x, hxU⟩).1).union (hV ⟨y, hyV⟩).1
    obtain ⟨r, hr⟩ : ∃ r : ℝ, left r ∉ D ∪ Uᶜ ∪ Vᶜ := by
      by_contra h
      push Not at h
      exact hR_uncount (countable_univ_iff.mp
        ((hbad.preimage Sum.inl_injective).mono fun r _ ↦ h r))
    exact ⟨left r, fun h ↦ hr (Or.inl (Or.inl h)),
      by_contra fun h ↦ hr (Or.inl (Or.inr h)), by_contra fun h ↦ hr (Or.inr h)⟩
  have hsub := hDtd Dᶜ Subset.rfl hconn
  have hD_uncount : ¬(Dᶜ : Set HartModifiedCocountable).Countable := by
    intro h
    have huniv : (univ : Set HartModifiedCocountable).Countable := by
      rw [← union_compl_self D]; exact hDcount.union h
    have _ : Countable HartModifiedCocountable := countable_univ_iff.mp huniv
    exact hR_uncount (Function.Injective.countable (f := left) Sum.inl_injective)
  exact hD_uncount hsub.countable

end HartModifiedClosures

/-! ### 20. `reals-cocountable-point` -/

section RealsCocountablePointClosures

open RealsCocountablePoint

/-- `RealsCocountablePoint` has unique sequential limits. -/
theorem realsCocountablePoint_uniqueSequentialLimitsSpace :
    UniqueSequentialLimitsSpace RealsCocountablePoint := by
  refine ⟨fun {u x y} hx hy ↦ ?_⟩
  rcases eq_infty_or_exists x with rfl | ⟨a, rfl⟩
  · rcases eq_infty_or_exists y with rfl | ⟨b, rfl⟩
    · rfl
    · exfalso
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
        (hy.eventually (isOpen_range_ofReal.mem_nhds (mem_range_self b)))
      have hreal (n : ℕ) : ∃ r : ℝ, ofReal r = u (n + N) := hN (n + N) (by omega)
      choose r hr using hreal
      have htend : Tendsto (ofReal ∘ r) atTop (𝓝 infty) := by
        have h1 := hx.comp (tendsto_add_atTop_nat N)
        exact h1.congr fun n ↦ (hr n).symm
      exact not_tendsto_ofReal_infty r htend
  · rcases eq_infty_or_exists y with rfl | ⟨b, rfl⟩
    · exfalso
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
        (hx.eventually (isOpen_range_ofReal.mem_nhds (mem_range_self a)))
      have hreal (n : ℕ) : ∃ r : ℝ, ofReal r = u (n + N) := hN (n + N) (by omega)
      choose r hr using hreal
      have htend : Tendsto (ofReal ∘ r) atTop (𝓝 infty) := by
        have h1 := hy.comp (tendsto_add_atTop_nat N)
        exact h1.congr fun n ↦ (hr n).symm
      exact not_tendsto_ofReal_infty r htend
    · obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
        (hx.eventually (isOpen_range_ofReal.mem_nhds (mem_range_self a)))
      have hreal (n : ℕ) : ∃ r : ℝ, ofReal r = u (n + N) := hN (n + N) (by omega)
      choose r hr using hreal
      have ha : Tendsto r atTop (𝓝 a) := by
        rw [isOpenEmbedding_ofReal.isInducing.tendsto_nhds_iff]
        exact (hx.comp (tendsto_add_atTop_nat N)).congr fun n ↦ (hr n).symm
      have hb : Tendsto r atTop (𝓝 b) := by
        rw [isOpenEmbedding_ofReal.isInducing.tendsto_nhds_iff]
        exact (hy.comp (tendsto_add_atTop_nat N)).congr fun n ↦ (hr n).symm
      exact congrArg ofReal (tendsto_nhds_unique ha hb)

/-- `RealsCocountablePoint` is not a KC space: `ofReal '' [0, 1]` is compact but not closed. -/
theorem realsCocountablePoint_not_kcSpace : ¬KCSpace RealsCocountablePoint := by
  intro hKC
  have hcomp : IsCompact (ofReal '' Icc (0 : ℝ) 1) := isCompact_Icc.image continuous_ofReal
  have hclosed : IsClosed (ofReal '' Icc (0 : ℝ) 1) := hKC.isClosed_of_isCompact _ hcomp
  have hopen : IsOpen (ofReal '' Icc (0 : ℝ) 1)ᶜ := hclosed.isOpen_compl
  have hinf : infty ∈ (ofReal '' Icc (0 : ℝ) 1)ᶜ := infty_notMem_image _
  have hcount : (ofReal ⁻¹' (ofReal '' Icc (0 : ℝ) 1)ᶜ)ᶜ.Countable := hopen.2 hinf
  rw [preimage_compl, preimage_image_ofReal, compl_compl] at hcount
  have hle : #(Icc (0 : ℝ) 1) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hcount.to_subtype
  rw [Cardinal.mk_Icc_real zero_lt_one] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

/-- Every compact subset of `RealsCocountablePoint` has compact real preimage. -/
private theorem realsCocountablePoint_isCompact_preimage_ofReal
    {K : Set RealsCocountablePoint} (hK : IsCompact K) : IsCompact (ofReal ⁻¹' K) := by
  rw [isCompact_iff_isSeqCompact]
  intro u hu
  by_contra hno
  push Not at hno
  -- No subsequence of `u` converges to a point of `ofReal ⁻¹' K`.
  -- Extract a strictly monotone subsequence `v = u ∘ φ` whose `arctan` converges in `[-π/2, π/2]`.
  obtain ⟨L, -, φ, hφ, hL⟩ :=
    (isCompact_Icc (a := -(Real.pi / 2)) (b := Real.pi / 2)).tendsto_subseq
      (x := Real.arctan ∘ u) fun n ↦ Ioo_subset_Icc_self (Real.arctan_mem_Ioo (u n))
  let v : ℕ → ℝ := u ∘ φ
  -- `v` cannot repeat any value infinitely often (else that subsequence converges).
  have hfin_pre (r : ℝ) : {n : ℕ | v n = r}.Finite := by
    by_contra hinf
    let ψ : ℕ → ℕ := Nat.nth (fun n ↦ v n = r)
    have hψ_mono : StrictMono ψ := Nat.nth_strictMono hinf
    have hψ_eq (k : ℕ) : v (ψ k) = r := Nat.nth_mem_of_infinite hinf k
    exact hno r (hψ_eq 0 ▸ hu (φ (ψ 0))) (φ ∘ ψ) (hφ.comp hψ_mono)
      (by
        have heq : u ∘ (φ ∘ ψ) = fun _ ↦ r := by funext k; exact hψ_eq k
        rw [heq]; exact tendsto_const_nhds)
  -- `range v` is closed in `ofReal ⁻¹' K` and discrete; and `closure (range v)` is countable.
  have hcl_sub : closure (range v) ⊆ range v ∪ (if |L| < Real.pi / 2 then {Real.tan L} else ∅) := by
    intro a ha
    by_cases ha_mem : a ∈ range v
    · exact Or.inl ha_mem
    · right
      have harctan : Real.arctan a = L := by
        obtain ⟨w, hw_mem, hw_lim⟩ := mem_closure_iff_seq_limit.mp ha
        choose k hk using hw_mem
        have hk_top : Tendsto k atTop atTop := by
          rw [tendsto_atTop_atTop]
          intro N
          have hfin : (v '' Iio N).Finite := (finite_Iio N).image v
          have ha_not : a ∉ v '' Iio N := fun ⟨m, _, hm⟩ ↦ ha_mem ⟨m, hm⟩
          obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp
            (hw_lim.eventually (hfin.isClosed.isOpen_compl.mem_nhds ha_not))
          refine ⟨M, fun n hn ↦ ?_⟩
          by_contra hlt
          exact hM n hn ⟨k n, not_le.mp hlt, hk n⟩
        have h1 : Tendsto (Real.arctan ∘ w) atTop (𝓝 (Real.arctan a)) :=
          (Real.continuous_arctan.tendsto a).comp hw_lim
        have h2 : Tendsto (Real.arctan ∘ w) atTop (𝓝 L) := by
          have := hL.comp hk_top
          exact this.congr fun n ↦ congrArg Real.arctan (hk n)
        exact tendsto_nhds_unique h1 h2
      have hLlt : |L| < Real.pi / 2 := by
        rw [← harctan, abs_lt]
        exact Real.arctan_mem_Ioo a
      rw [ite_eq_left_iff.mpr fun h ↦ (h hLlt).elim]
      rw [← harctan, Real.tan_arctan]
      rfl
  have hcl_count : (closure (range v)).Countable :=
    ((countable_range v).union (by split_ifs <;> simp)).mono hcl_sub
  have hno_limit_in_K : ∀ a ∈ closure (range v) \ range v, a ∉ ofReal ⁻¹' K := by
    intro a ⟨hacl, hanot⟩ haK
    have ha_eq : a = Real.tan L ∧ |L| < Real.pi / 2 := by
      rcases hcl_sub hacl with h | h
      · exact (hanot h).elim
      · split_ifs at h with hlt
        · exact ⟨h, hlt⟩
        · exact h.elim
    have hv_lim : Tendsto v atTop (𝓝 a) := by
      rw [ha_eq.1]
      have hcos : Real.cos L ≠ 0 :=
        (Real.cos_pos_of_mem_Ioo (abs_lt.mp ha_eq.2)).ne'
      have htan : ContinuousAt Real.tan L := by
        have : Real.tan = fun z ↦ Real.sin z / Real.cos z := by
          funext z; exact Real.tan_eq_sin_div_cos z
        rw [this]
        exact Real.continuous_sin.continuousAt.div Real.continuous_cos.continuousAt hcos
      have h := htan.tendsto.comp hL
      exact h.congr fun n ↦ Real.tan_arctan (v n)
    exact hno a haK φ hφ hv_lim
  -- `ofReal '' range v` is an infinite closed discrete subset of `K`, contradicting compactness.
  have hopen_compl : IsOpen (ofReal '' closure (range v))ᶜ :=
    (isClosed_image_of_countable isClosed_closure hcl_count).isOpen_compl
  -- Cover `K` by `(ofReal '' closure (range v))ᶜ` and one small open ball around each `v n`.
  have hisol (r : ℝ) (hr : r ∈ range v) : ∃ U : Set ℝ, IsOpen U ∧ r ∈ U ∧ U ∩ range v = {r} := by
    -- If `r` were a limit point of `range v \ {r}`, then `arctan r = L`, so `v → r`.
    by_contra hall
    push Not at hall
    have hcl_sdiff : r ∈ closure (range v \ {r}) := by
      rw [mem_closure_iff]
      intro U hU hrU
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty] at hempty
      apply hall U hU hrU
      apply Subset.antisymm
      · rintro x ⟨hxU, hxv⟩
        by_contra hne
        have : x ∈ U ∩ (range v \ {r}) := ⟨hxU, hxv, hne⟩
        rw [hempty] at this; exact this
      · exact singleton_subset_iff.mpr ⟨hrU, hr⟩
    obtain ⟨w, hw_mem, hw_lim⟩ := mem_closure_iff_seq_limit.mp hcl_sdiff
    choose k hk using fun n ↦ (hw_mem n).1
    have hk_top : Tendsto k atTop atTop := by
      rw [tendsto_atTop_atTop]
      intro N
      have hfin : ((range v \ {r}) ∩ (v '' Iio N)).Finite :=
        ((finite_Iio N).image v).subset inter_subset_right
      have hr_not : r ∉ (range v \ {r}) ∩ (v '' Iio N) := fun h ↦ h.1.2 rfl
      obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp
        (hw_lim.eventually (hfin.isClosed.isOpen_compl.mem_nhds hr_not))
      refine ⟨M, fun n hn ↦ ?_⟩
      by_contra hlt
      exact hM n hn ⟨hw_mem n, k n, not_le.mp hlt, hk n⟩
    have harctan : Real.arctan r = L :=
      tendsto_nhds_unique ((Real.continuous_arctan.tendsto r).comp hw_lim)
        ((hL.comp hk_top).congr fun n ↦ congrArg Real.arctan (hk n))
    have hv_lim : Tendsto v atTop (𝓝 r) := by
      have hcos : Real.cos L ≠ 0 :=
        (Real.cos_pos_of_mem_Ioo (harctan ▸ Real.arctan_mem_Ioo r)).ne'
      have htan : ContinuousAt Real.tan L := by
        have : Real.tan = fun z ↦ Real.sin z / Real.cos z := by
          funext z; exact Real.tan_eq_sin_div_cos z
        rw [this]
        exact Real.continuous_sin.continuousAt.div Real.continuous_cos.continuousAt hcos
      have h := htan.tendsto.comp hL
      rw [← harctan, Real.tan_arctan] at h
      exact h.congr fun n ↦ Real.tan_arctan (v n)
    obtain ⟨m, rfl⟩ := hr
    exact hno (v m) (hu (φ m)) φ hφ hv_lim
  choose B hBopen hBmem hBinter using fun x : range v ↦ hisol x.val x.property
  let cov : Option (range v) → Set RealsCocountablePoint
    | none => (ofReal '' closure (range v))ᶜ
    | some x => ofReal '' B x
  have hcov_open : ∀ i, IsOpen (cov i) := by
    rintro (_ | x)
    · exact hopen_compl
    · exact isOpenEmbedding_ofReal.isOpenMap _ (hBopen x)
  have hcov_sub : K ⊆ ⋃ i, cov i := by
    intro p hpK
    by_cases hmem : p ∈ ofReal '' closure (range v)
    · obtain ⟨a, hacl, rfl⟩ := hmem
      have hav : a ∈ range v := by
        by_contra hanot
        exact hno_limit_in_K a ⟨hacl, hanot⟩ hpK
      exact mem_iUnion.mpr ⟨some ⟨a, hav⟩, mem_image_of_mem ofReal (hBmem ⟨a, hav⟩)⟩
    · exact mem_iUnion.mpr ⟨none, hmem⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover cov hcov_open hcov_sub
  have hrange_fin : (range v).Finite := by
    have hsub : range v ⊆ (fun i : Option (range v) ↦ match i with | none => 0 | some x => x.val) ''
        (t : Set (Option (range v))) := by
      rintro a ha
      obtain ⟨m, rfl⟩ := ha
      have hmK : ofReal (v m) ∈ K := hu (φ m)
      obtain ⟨i, hi, hmi⟩ := mem_iUnion₂.mp (ht hmK)
      cases i with
      | none => exact (hmi ⟨v m, subset_closure (mem_range_self m), rfl⟩).elim
      | some x =>
        obtain ⟨b, hbB, hbeq⟩ := hmi
        have hba : b = v m := ofReal_injective hbeq
        have hmem_inter : v m ∈ B x ∩ range v := ⟨hba ▸ hbB, mem_range_self m⟩
        rw [hBinter x] at hmem_inter
        exact ⟨some x, hi, hmem_inter.symm⟩
    exact (t.finite_toSet.image _).subset hsub
  have huniv_fin : (univ : Set ℕ).Finite := by
    have : (univ : Set ℕ) = ⋃ r ∈ range v, {n : ℕ | v n = r} := by
      ext n; simp only [mem_univ, mem_range, iUnion_exists, iUnion_iUnion_eq', mem_iUnion,
          mem_ofPred_eq, exists_apply_eq_apply']
    rw [this]
    exact hrange_fin.biUnion fun r _ ↦ hfin_pre r
  exact Set.infinite_univ huniv_fin

/-- `RealsCocountablePoint` is coherent. -/
theorem realsCocountablePoint_coherentSpace : CoherentSpace RealsCocountablePoint where
  isCompact_inter K L hK _ hL _ := by
    classical
    have hK' := realsCocountablePoint_isCompact_preimage_ofReal hK
    have hL' := realsCocountablePoint_isCompact_preimage_ofReal hL
    have hKL' : IsCompact (ofReal ⁻¹' K ∩ ofReal ⁻¹' L) := hK'.inter hL'
    have himg : IsCompact (ofReal '' (ofReal ⁻¹' K ∩ ofReal ⁻¹' L)) :=
      hKL'.image continuous_ofReal
    have hsub : K ∩ L = (if infty ∈ K ∩ L then {infty} else ∅) ∪
        ofReal '' (ofReal ⁻¹' K ∩ ofReal ⁻¹' L) := by
      ext p
      rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
      · by_cases h : infty ∈ K ∩ L
        · simp only [h, ↓reduceIte, singleton_union, mem_insert_iff, mem_image, mem_inter_iff,
            mem_preimage, true_or]
        · simp only [h, ↓reduceIte, empty_subset, sup_of_le_right, mem_image, mem_inter_iff,
            mem_preimage, ofReal_ne_infty, and_false, exists_const]
      · by_cases h : infty ∈ K ∩ L
        · simp only [mem_inter_iff, h, ↓reduceIte, singleton_union, mem_insert_iff,
            ofReal_ne_infty, mem_image, mem_preimage, ofReal_injective.eq_iff, exists_eq_right,
            false_or]
        · simp only [mem_inter_iff, h, ↓reduceIte, empty_subset, sup_of_le_right, mem_image,
            mem_preimage, ofReal_injective.eq_iff, exists_eq_right]
    rw [hsub]
    have hfin_comp :
        IsCompact (if infty ∈ K ∩ L then ({infty} : Set RealsCocountablePoint) else ∅) := by
      split_ifs
      · exact isCompact_singleton
      · exact isCompact_empty
    exact hfin_comp.union himg

/-- `RealsCocountablePoint` has countable tightness. -/
theorem realsCocountablePoint_countablyTightSpace : CountablyTightSpace RealsCocountablePoint := by
  refine ⟨fun A x hx ↦ ?_⟩
  rcases eq_infty_or_exists x with rfl | ⟨r, rfl⟩
  · by_cases hinfA : infty ∈ A
    · exact ⟨{infty}, singleton_subset_iff.mpr hinfA, countable_singleton _, subset_closure rfl⟩
    · let S : Set ℝ := ofReal ⁻¹' A
      obtain ⟨C, hCcount, hCdense⟩ := TopologicalSpace.exists_countable_dense S
      let B : Set RealsCocountablePoint := ofReal '' (Subtype.val '' C)
      have hBA : B ⊆ A := by
        rintro _ ⟨_, ⟨y, _, rfl⟩, rfl⟩
        exact y.property
      have hBcount : B.Countable := (hCcount.image _).image _
      refine ⟨B, hBA, hBcount, ?_⟩
      rw [mem_closure_iff]
      intro U hU hinfU
      have hUopen : IsOpen (ofReal ⁻¹' U) := hU.1
      have hUcount : (ofReal ⁻¹' U)ᶜ.Countable := hU.2 hinfU
      -- Since `infty ∈ closure A`, `U` meets `A` in some `ofReal s` with `s ∈ S`.
      obtain ⟨p, hpU, hpA⟩ := mem_closure_iff.mp hx U hU hinfU
      rcases eq_infty_or_exists p with rfl | ⟨s, rfl⟩
      · exact (hinfA hpA).elim
      · have hsS : s ∈ S := hpA
        have hsU : s ∈ ofReal ⁻¹' U := hpU
        have hopen_sub : IsOpen ((Subtype.val : S → ℝ) ⁻¹' (ofReal ⁻¹' U)) :=
          hUopen.preimage continuous_subtypeVal
        obtain ⟨⟨c, hcS⟩, hcU, hcC⟩ :=
          hCdense.inter_open_nonempty _ hopen_sub ⟨⟨s, hsS⟩, hsU⟩
        exact ⟨ofReal c, hcU, ⟨c, ⟨⟨c, hcS⟩, hcC, rfl⟩, rfl⟩⟩
  · have hr : r ∈ closure (ofReal ⁻¹' A) := by
      rw [mem_closure_iff]
      intro V hV hrV
      obtain ⟨p, ⟨y, hyV, rfl⟩, hpA⟩ :=
        mem_closure_iff.mp hx (ofReal '' V) (isOpenEmbedding_ofReal.isOpenMap V hV)
          (mem_image_of_mem ofReal hrV)
      exact ⟨y, hyV, hpA⟩
    obtain ⟨u, huS, hulim⟩ := mem_closure_iff_seq_limit.mp hr
    refine ⟨ofReal '' range u, ?_, (countable_range u).image _, ?_⟩
    · rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩; exact huS n
    · exact mem_closure_of_tendsto ((continuous_ofReal.tendsto r).comp hulim)
        (Filter.Eventually.of_forall fun n ↦ mem_image_of_mem ofReal (mem_range_self n))

/-- `RealsCocountablePoint` has a countable dispersion set: `{∞} ∪ ofReal '' ℚ`. -/
theorem realsCocountablePoint_hasCountableDispersionSet :
    HasCountableDispersionSet RealsCocountablePoint := by
  let D : Set RealsCocountablePoint := insert infty (ofReal '' range ((↑) : ℚ → ℝ))
  have hDcount : D.Countable := ((countable_range _).image _).insert _
  refine ⟨⟨D, hDcount, ?_⟩⟩
  intro C hCD hCconn
  have hsub_real : C ⊆ range ofReal := fun p hp ↦ by
    rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
    · exact (hCD hp (mem_insert _ _)).elim
    · exact mem_range_self x
  let C' : Set ℝ := ofReal ⁻¹' C
  have hC'conn : IsPreconnected C' := by
    have h1 := isOpenEmbedding_ofReal.isInducing.isPreconnected_image (s := C')
    have heq : ofReal '' C' = C := by
      rw [image_preimage_eq_inter_range, inter_eq_left.mpr hsub_real]
    rw [heq] at h1
    exact h1.mp hCconn
  have hC'sub : C'.Subsingleton := by
    intro a ha b hb
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hlt
      have hqmem : (q : ℝ) ∈ C' := hC'conn.Icc_subset ha hb ⟨haq.le, hqb.le⟩
      exact hCD hqmem (Or.inr ⟨q, mem_range_self q, rfl⟩)
    · obtain ⟨q, hbq, hqa⟩ := exists_rat_btwn hgt
      have hqmem : (q : ℝ) ∈ C' := hC'conn.Icc_subset hb ha ⟨hbq.le, hqa.le⟩
      exact hCD hqmem (Or.inr ⟨q, mem_range_self q, rfl⟩)
  intro p hp q hq
  obtain ⟨a, rfl⟩ := hsub_real hp
  obtain ⟨b, rfl⟩ := hsub_real hq
  exact congrArg ofReal (hC'sub hp hq)

end RealsCocountablePointClosures

/-! ### 14. `dispersion-tail-one-point-nat` -/

section DispersionTailOnePointNatClosures

open DispersionTail (iso apex)

/-- `{apex}ᶜ` is open in `DispersionTailOnePointNat`. -/
private theorem dispersionTailOnePointNat_isOpen_compl_apex :
    IsOpen ({apex}ᶜ : Set DispersionTailOnePointNat) :=
  ⟨fun _ _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ h ↦ (by cases h),
    0, fun _ _ _ _ h ↦ (by cases h)⟩,
   fun h ↦ (h rfl).elim⟩

/-- `DispersionTailOnePointNat` is second countable. -/
theorem dispersionTailOnePointNat_secondCountableTopology :
    SecondCountableTopology DispersionTailOnePointNat := by
  have _ : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have hbasis_onePoint : ∃ B₀ : Set (Set (OnePoint ℕ)), B₀.Countable ∧ IsTopologicalBasis B₀ := by
    let B₀ : Set (Set (OnePoint ℕ)) :=
      (range fun n : ℕ ↦ ({(n : OnePoint ℕ)} : Set (OnePoint ℕ))) ∪
      (range fun m : ℕ ↦ ((((↑) : ℕ → OnePoint ℕ) '' Iio m)ᶜ : Set (OnePoint ℕ)))
    refine ⟨B₀, (countable_range _).union (countable_range _), ?_⟩
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro s (⟨n, rfl⟩ | ⟨m, rfl⟩)
      · simpa only [image_singleton] using
          OnePoint.isOpenEmbedding_coe.isOpenMap ({n} : Set ℕ) (isOpen_discrete _)
      · exact OnePoint.isOpen_compl_image_coe.mpr ⟨isClosed_discrete _, (finite_Iio m).isCompact⟩
    · intro x U hxU hUopen
      cases x with
      | coe n =>
        exact ⟨{(n : OnePoint ℕ)}, Or.inl ⟨n, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩
      | infty =>
        have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ.Finite :=
          ((OnePoint.isOpen_iff_of_mem' hxU).mp hUopen).1.finite_of_discrete
        obtain ⟨m, hm⟩ := hfin.bddAbove
        refine ⟨(((↑) : ℕ → OnePoint ℕ) '' Iio (m + 1))ᶜ, Or.inr ⟨m + 1, rfl⟩,
          OnePoint.infty_notMem_image_coe, fun y hy ↦ ?_⟩
        cases y with
        | infty => exact hxU
        | coe n =>
          by_contra hnot
          exact hy ⟨n, Nat.lt_succ_of_le (hm hnot), rfl⟩
  obtain ⟨B₀, hB₀count, hB₀⟩ := hbasis_onePoint
  let B : Set (Set DispersionTailOnePointNat) :=
    (range fun p : OnePoint ℕ × ℕ ↦ ({iso p.1 p.2} : Set DispersionTailOnePointNat)) ∪
    (range fun p : B₀ × ℕ ↦
      {x : DispersionTailOnePointNat | match x with
        | DispersionTail.lim r => r ∈ p.1.val
        | iso r k => r ∈ p.1.val ∧ p.2 ≤ k
        | apex => False}) ∪
    { {x : DispersionTailOnePointNat | match x with | DispersionTail.lim _ => False | _ => True} }
  have _ : Countable B₀ := hB₀count.to_subtype
  have hBcount : B.Countable :=
    ((countable_range _).union (countable_range _)).union (countable_singleton _)
  have hBbasis : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro s ((⟨⟨r, n⟩, rfl⟩ | ⟨⟨⟨V, hV⟩, m⟩, rfl⟩) | rfl)
      · exact ⟨fun _ h ↦ (by cases h), fun h ↦ (by cases h)⟩
      · refine ⟨fun r hr ↦ ⟨V, hB₀.isOpen hV, hr, fun r' hr' ↦ hr', m,
          fun r' hr' k hk ↦ ⟨hr', hk⟩⟩, fun h ↦ False.elim h⟩
      · exact ⟨fun _ h ↦ False.elim h, fun _ _ _ ↦ trivial⟩
    · intro x U hxU hUopen
      cases x with
      | iso r n =>
        exact ⟨{iso r n}, Or.inl (Or.inl ⟨(r, n), rfl⟩), rfl, singleton_subset_iff.mpr hxU⟩
      | lim r =>
        obtain ⟨V, hVopen, hrV, hVlim, m, hViso⟩ := hUopen.1 r hxU
        obtain ⟨W, hWB, hrW, hWV⟩ := hB₀.exists_subset_of_mem_open hrV hVopen
        refine ⟨{x | match x with
            | DispersionTail.lim r' => r' ∈ W | iso r' k => r' ∈ W ∧ m ≤ k | apex => False},
          Or.inl (Or.inr ⟨(⟨W, hWB⟩, m), rfl⟩), hrW, fun y hy ↦ ?_⟩
        cases y with
        | lim r' => exact hVlim r' (hWV hy)
        | iso r' k => exact hViso r' (hWV hy.1) k hy.2
        | apex => exact False.elim hy
      | apex =>
        refine ⟨{x | match x with | DispersionTail.lim _ => False | _ => True}, Or.inr rfl,
          trivial, fun y hy ↦ ?_⟩
        cases y with
        | apex => exact hxU
        | iso r n => exact hUopen.2 hxU r n
        | lim _ => exact False.elim hy
  exact ⟨⟨B, hBcount, hBbasis.eq_generateFrom⟩⟩

/-- `DispersionTailOnePointNat` is not semiregular. -/
theorem dispersionTailOnePointNat_not_semiregularSpace :
    ¬SemiregularSpace DispersionTailOnePointNat := by
  intro hsr
  let U : Set DispersionTailOnePointNat :=
    {x | match x with | DispersionTail.lim _ => False | _ => True}
  have hUopen : IsOpen U := ⟨fun _ h ↦ False.elim h, fun _ _ _ ↦ trivial⟩
  obtain ⟨W, hWreg, hapW, hWU⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open (show apex ∈ U from trivial) hUopen
  have hWopen : IsOpen W := hsr.isTopologicalBasis.isOpen hWreg
  have hcl_univ : closure W = (Set.univ : Set DispersionTailOnePointNat) :=
    eq_univ_of_forall fun y ↦ by
    rw [mem_closure_iff]
    intro V hV hyV
    cases y with
    | apex => exact ⟨apex, hyV, hapW⟩
    | iso r n => exact ⟨iso r n, hyV, hWopen.2 hapW r n⟩
    | lim r =>
      obtain ⟨_, _, hr, _, m, hiso⟩ := hV.1 r hyV
      exact ⟨iso r m, hiso r hr m le_rfl, hWopen.2 hapW r m⟩
  have hWuniv : W = (Set.univ : Set DispersionTailOnePointNat) := by
    change interior (closure W) = W at hWreg
    rw [← hWreg, hcl_univ, interior_univ]
  have hlim : DispersionTail.lim OnePoint.infty ∈ U := hWU (hWuniv.symm ▸ mem_univ _)
  exact hlim

/-- `DispersionTailOnePointNat` is not locally compact: `lim ∞` has no compact neighbourhood
contained in the open set `{apex}ᶜ`. -/
theorem dispersionTailOnePointNat_not_locallyCompactSpace :
    ¬LocallyCompactSpace DispersionTailOnePointNat := by
  intro hlc
  obtain ⟨K, hKnhd, hKsub, hKcomp⟩ :=
    hlc.local_compact_nhds (DispersionTail.lim OnePoint.infty) {apex}ᶜ
      (dispersionTailOnePointNat_isOpen_compl_apex.mem_nhds (by simp))
  obtain ⟨U, hUK, hUopen, hinfU⟩ := mem_nhds_iff.mp hKnhd
  obtain ⟨V, hVopen, hinfV, _, m, hViso⟩ := hUopen.1 OnePoint.infty hinfU
  have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' V)ᶜ.Finite :=
    ((OnePoint.isOpen_iff_of_mem' hinfV).mp hVopen).1.finite_of_discrete
  obtain ⟨N, hN⟩ := hfin.bddAbove
  let F : Set DispersionTailOnePointNat := range fun k : ℕ ↦ iso ((k + N + 1 : ℕ) : OnePoint ℕ) m
  have hFsub : F ⊆ K := by
    rintro _ ⟨k, rfl⟩
    apply hUK
    refine hViso _ ?_ m le_rfl
    by_contra hnot
    exact absurd (hN hnot) (by omega)
  -- `F` is closed in `{apex}ᶜ`, hence closed in `K`, and discrete, yet infinite.
  let cov : Option ℕ → Set DispersionTailOnePointNat
    | none => {x | match x with
        | iso r j => j ≠ m ∨ r = OnePoint.infty ∨ ∃ n ≤ N, r = (n : OnePoint ℕ)
        | DispersionTail.lim _ => True
        | apex => False}
    | some k => {iso ((k + N + 1 : ℕ) : OnePoint ℕ) m}
  have hcov_open : ∀ i, IsOpen (cov i) := by
    rintro (_ | k)
    · refine ⟨fun r _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ ↦ trivial, m + 1,
        fun _ _ j hj ↦ Or.inl (by omega)⟩, fun h ↦ False.elim h⟩
    · exact ⟨fun _ h ↦ (by cases h), fun h ↦ (by cases h)⟩
  have hcov_sub : K ⊆ ⋃ i, cov i := by
    intro x hxK
    cases x with
    | apex => exact (hKsub hxK rfl).elim
    | lim r => exact mem_iUnion.mpr ⟨none, trivial⟩
    | iso r j =>
      by_cases hjm : j = m
      · subst hjm
        cases r with
        | infty => exact mem_iUnion.mpr ⟨none, Or.inr (Or.inl rfl)⟩
        | coe n =>
          by_cases hn : n ≤ N
          · exact mem_iUnion.mpr ⟨none, Or.inr (Or.inr ⟨n, hn, rfl⟩)⟩
          · refine mem_iUnion.mpr ⟨some (n - N - 1), ?_⟩
            change iso (n : OnePoint ℕ) j = iso ((n - N - 1 + N + 1 : ℕ) : OnePoint ℕ) j
            congr 2; omega
      · exact mem_iUnion.mpr ⟨none, Or.inl hjm⟩
  obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover cov hcov_open hcov_sub
  let tNat : Finset ℕ := t.biUnion fun i ↦ match i with | none => ∅ | some k => {k}
  obtain ⟨k, hk⟩ := tNat.exists_notMem
  have hmem := ht (hFsub (mem_range_self k))
  obtain ⟨i, hit, hki⟩ := mem_iUnion₂.mp hmem
  cases i with
  | none =>
    rcases hki with hne | hinf | ⟨n, hnN, heq⟩
    · exact hne rfl
    · exact OnePoint.coe_ne_infty _ hinf
    · have := OnePoint.coe_injective heq
      omega
  | some k' =>
    have h1 := iso.inj hki |>.1
    have h2 : k + N + 1 = k' + N + 1 := OnePoint.coe_injective h1
    have hkk : k = k' := by omega
    subst hkk
    exact hk (Finset.mem_biUnion.mpr ⟨some k, hit, Finset.mem_singleton_self k⟩)

/-- `DispersionTailOnePointNat` is not coherent. -/
theorem dispersionTailOnePointNat_not_coherentSpace :
    ¬CoherentSpace DispersionTailOnePointNat := by
  intro hcoh
  let K₁ : Set DispersionTailOnePointNat :=
    {x | match x with | DispersionTail.lim _ => False | _ => True}
  let K₂ : Set DispersionTailOnePointNat :=
    insert (DispersionTail.lim OnePoint.infty) (range fun n : ℕ ↦ iso (n : OnePoint ℕ) n)
  have hK₁comp : IsCompact K₁ := by
    refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (show apex ∈ K₁ from trivial))
    refine ⟨{i}, fun x hx ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
    cases x with
    | apex => exact hi
    | iso r n => exact (hU i).2 hi r n
    | lim _ => exact False.elim hx
  have hK₁sat : IsSaturated K₁ := by
    rw [isSaturated_iff_forall_specLE]
    intro x hx y hxy
    have hK₁open : IsOpen K₁ := ⟨fun _ h ↦ False.elim h, fun _ _ _ ↦ trivial⟩
    exact specLE_iff_forall_isOpen.mp hxy K₁ hK₁open hx
  have hK₂comp : IsCompact K₂ := by
    refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
    classical
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
    obtain ⟨V, hVopen, hinfV, _, m, hViso⟩ := (hU i₀).1 OnePoint.infty hi₀
    have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' V)ᶜ.Finite :=
      ((OnePoint.isOpen_iff_of_mem' hinfV).mp hVopen).1.finite_of_discrete
    obtain ⟨N, hN⟩ := hfin.bddAbove
    let M := max m (N + 1)
    have hcov_small (k : Fin M) : ∃ i, iso ((k.val : ℕ) : OnePoint ℕ) k.val ∈ U i :=
      mem_iUnion.mp (hcov (Or.inr (mem_range_self k.val)))
    choose ismall hismall using hcov_small
    refine ⟨insert i₀ (Finset.univ.image ismall), fun x hx ↦ ?_⟩
    rcases hx with rfl | ⟨n, rfl⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hn : n < M
      · exact mem_iUnion₂.mpr ⟨ismall ⟨n, hn⟩,
          Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
          hismall ⟨n, hn⟩⟩
      · refine mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _,
          hViso _ ?_ n (le_trans (le_max_left _ _) (not_lt.mp hn))⟩
        by_contra hnot
        have hle := hN hnot
        have : N + 1 ≤ n := le_trans (le_max_right _ _) (not_lt.mp hn)
        omega
  have hK₂sat : IsSaturated K₂ := by
    rw [isSaturated_iff_forall_specLE]
    intro x hx y hxy
    have hspec := specLE_iff_forall_isOpen.mp hxy
    cases x with
    | apex => rcases hx with h | ⟨_, h⟩ <;> cases h
    | iso r n =>
      have hiso : IsOpen ({iso r n} : Set DispersionTailOnePointNat) := ⟨by simp, by simp⟩
      exact (mem_singleton_iff.mp (hspec _ hiso rfl)) ▸ hx
    | lim r =>
      cases y with
      | apex => exact (hspec _ dispersionTailOnePointNat_isOpen_compl_apex (by simp) rfl).elim
      | iso r' k =>
        let W : Set DispersionTailOnePointNat :=
          {z | match z with | DispersionTail.lim _ => True | iso _ j => k + 1 ≤ j | apex => False}
        have hWopen : IsOpen W :=
          ⟨fun _ _ ↦ ⟨univ, isOpen_univ, trivial, fun _ _ ↦ trivial, k + 1, fun _ _ _ hj ↦ hj⟩,
           fun h ↦ False.elim h⟩
        have : k + 1 ≤ k := hspec W hWopen trivial
        omega
      | lim r' =>
        by_cases hrr : r' = r
        · exact hrr ▸ hx
        · let W : Set DispersionTailOnePointNat :=
            {z | match z with
              | DispersionTail.lim a => a ≠ r'
              | iso a _ => a ≠ r'
              | apex => False}
          have hWopen : IsOpen W :=
            ⟨fun a ha ↦ ⟨{r'}ᶜ, isClosed_singleton.isOpen_compl, ha, fun _ hb ↦ hb,
              0, fun _ hb _ _ ↦ hb⟩, fun h ↦ False.elim h⟩
          exact (hspec W hWopen (Ne.symm hrr) rfl).elim
  have hinter_comp : IsCompact (K₁ ∩ K₂) := hcoh.isCompact_inter K₁ K₂ hK₁comp hK₁sat hK₂comp hK₂sat
  have heq : K₁ ∩ K₂ = range fun n : ℕ ↦ iso (n : OnePoint ℕ) n := by
    ext x
    cases x with
    | apex => simp only [mem_inter_iff, mem_ofPred_eq, mem_insert_iff, reduceCtorEq, mem_range,
        exists_const, or_self, and_false, K₁, K₂]
    | lim r => simp only [mem_inter_iff, mem_ofPred_eq, mem_insert_iff, DispersionTail.lim.injEq,
        mem_range, reduceCtorEq, exists_const, or_false, false_and, K₁, K₂]
    | iso r n => simp only [mem_inter_iff, mem_ofPred_eq, mem_insert_iff, reduceCtorEq, mem_range,
        iso.injEq, exists_eq_right, false_or, true_and, K₁, K₂]
  rw [heq] at hinter_comp
  obtain ⟨t, ht⟩ := hinter_comp.elim_finite_subcover
    (fun n : ℕ ↦ ({iso (n : OnePoint ℕ) n} : Set DispersionTailOnePointNat))
    (fun _ ↦ ⟨by simp, by simp⟩)
    (by rintro _ ⟨n, rfl⟩; exact mem_iUnion.mpr ⟨n, rfl⟩)
  obtain ⟨m, hm⟩ := t.exists_notMem
  have hmem := ht (mem_range_self m)
  obtain ⟨n, hnt, heqn⟩ := mem_iUnion₂.mp hmem
  cases heqn
  exact hm hnt

end DispersionTailOnePointNatClosures

/-! ### 23. `cofinite-right-ray-omega-one-plus-one` -/

section CofiniteRightRayClosures

open CofiniteRightRayOmegaOnePlusOne

/-- `CofiniteRightRayOmegaOnePlusOne` is coherent (every subset is compact). -/
theorem cofiniteRightRayOmegaOnePlusOne_coherentSpace :
    CoherentSpace CofiniteRightRayOmegaOnePlusOne where
  isCompact_inter K L _ _ _ _ := isCompact_any (K ∩ L)

/-- `CofiniteRightRayOmegaOnePlusOne` is locally compact (every subset is compact). -/
theorem cofiniteRightRayOmegaOnePlusOne_locallyCompactSpace :
    LocallyCompactSpace CofiniteRightRayOmegaOnePlusOne :=
  ⟨fun _ U hU ↦ ⟨U, hU, Subset.rfl, isCompact_any U⟩⟩

/-- `CofiniteRightRayOmegaOnePlusOne` is not a KC space: `range point` is compact but not closed. -/
theorem cofiniteRightRayOmegaOnePlusOne_not_kcSpace :
    ¬KCSpace CofiniteRightRayOmegaOnePlusOne := by
  intro hKC
  have hclosed : IsClosed (range point) := hKC.isClosed_of_isCompact _ (isCompact_any _)
  have hopen : IsOpen (range point)ᶜ := hclosed.isOpen_compl
  have hne : ((range point)ᶜ : Set CofiniteRightRayOmegaOnePlusOne).Nonempty :=
    ⟨⊤, fun ⟨a, ha⟩ ↦ WithTop.coe_ne_top ha⟩
  obtain ⟨b, hb⟩ := contains_tail hopen hne
  exact hb b le_rfl (mem_range_self b)

/-- `CofiniteRightRayOmegaOnePlusOne` does not have unique sequential limits. -/
theorem cofiniteRightRayOmegaOnePlusOne_not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace CofiniteRightRayOmegaOnePlusOne := by
  intro hUS
  let a₀ : OmegaOne := ⊥
  let a₁ : OmegaOne := Order.succ ⊥
  let seq : ℕ → OmegaOne := fun n ↦ Nat.rec (Order.succ a₁) (fun _ x ↦ Order.succ x) n
  have hseq_mono : StrictMono seq := strictMono_nat_of_lt_succ fun n ↦ Order.lt_succ (seq n)
  have hseq_ge (n : ℕ) : a₁ ≤ seq n := by
    induction n with
    | zero => exact (Order.lt_succ a₁).le
    | succ k ih => exact ih.trans (Order.lt_succ (seq k)).le
  have hconv (x : CofiniteRightRayOmegaOnePlusOne) (hx : x ≤ point a₁) :
      Tendsto (point ∘ seq) atTop (𝓝 x) := by
    rw [tendsto_nhds]
    intro U hU hxU
    obtain ⟨_, ⟨a, F, hF, rfl⟩, ⟨hax, _⟩, hsub⟩ :=
      isTopologicalBasis.exists_subset_of_mem_open hxU hU
    have hfin : ((point ∘ seq) ⁻¹' F).Finite :=
      hF.preimage (WithTop.coe_injective.comp hseq_mono.injective).injOn
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine Filter.eventually_atTop.mpr ⟨N + 1, fun n hn ↦ hsub ⟨?_, ?_⟩⟩
    · exact hax.trans (hx.trans (WithTop.coe_le_coe.mpr (hseq_ge n)))
    · intro hmem
      exact absurd (hN hmem) (by omega)
  have heq := hUS.eq_of_tendsto
    (hconv (point a₀) (WithTop.coe_le_coe.mpr (Order.lt_succ ⊥).le))
    (hconv (point a₁) le_rfl)
  exact (Order.lt_succ (⊥ : OmegaOne)).ne (WithTop.coe_injective heq)

/-- `CofiniteRightRayOmegaOnePlusOne` is not countably tight. -/
theorem cofiniteRightRayOmegaOnePlusOne_not_countablyTightSpace :
    ¬CountablyTightSpace CofiniteRightRayOmegaOnePlusOne := by
  intro hCT
  have hcl : (⊤ : CofiniteRightRayOmegaOnePlusOne) ∈ closure (range point) := by
    rw [mem_closure_iff]
    intro U hU htop
    obtain ⟨b, hb⟩ := contains_tail hU ⟨⊤, htop⟩
    exact ⟨point b, hb b le_rfl, mem_range_self b⟩
  obtain ⟨B, hBsub, hBcount, htopB⟩ := hCT.out (range point) ⊤ hcl
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hBcount.preimage WithTop.coe_injective)
  let U : Set CofiniteRightRayOmegaOnePlusOne := Ici (point (Order.succ β)) \ ∅
  have hUopen : IsOpen U := isTopologicalBasis.isOpen ⟨Order.succ β, ∅, finite_empty, rfl⟩
  have htopU : (⊤ : CofiniteRightRayOmegaOnePlusOne) ∈ U :=
    ⟨show point (Order.succ β) ≤ ⊤ from le_top, notMem_empty _⟩
  obtain ⟨y, hyU, hyB⟩ := mem_closure_iff.mp htopB U hUopen htopU
  obtain ⟨α, rfl⟩ := hBsub hyB
  exact (Order.lt_succ β).not_ge ((WithTop.coe_le_coe.mp hyU.1).trans (hβ hyB))

/-- `CofiniteRightRayOmegaOnePlusOne` has no countable dispersion set. -/
theorem cofiniteRightRayOmegaOnePlusOne_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet CofiniteRightRayOmegaOnePlusOne := by
  intro ⟨D, hDcount, hDtd⟩
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hDcount.preimage WithTop.coe_injective)
  have hconn : IsPreconnected (Dᶜ : Set CofiniteRightRayOmegaOnePlusOne) := by
    intro U V hU hV hcov ⟨x, _, hxU⟩ ⟨y, _, hyV⟩
    obtain ⟨a, ha⟩ := contains_tail hU ⟨x, hxU⟩
    obtain ⟨b, hb⟩ := contains_tail hV ⟨y, hyV⟩
    let c := max (max a b) (Order.succ β)
    refine ⟨point c, ?_, ha c ((le_max_left a b).trans (le_max_left _ _)),
      hb c ((le_max_right a b).trans (le_max_left _ _))⟩
    intro hcD
    exact (Order.lt_succ β).not_ge ((le_max_right (max a b) _).trans (hβ hcD))
  have hsub := hDtd Dᶜ Subset.rfl hconn
  let c₁ := Order.succ β
  let c₂ := Order.succ c₁
  have hc₁ : point c₁ ∈ Dᶜ := fun h ↦ (Order.lt_succ β).not_ge (hβ h)
  have hc₂ : point c₂ ∈ Dᶜ := fun h ↦
    ((Order.lt_succ β).trans (Order.lt_succ c₁)).not_ge (hβ h)
  exact (Order.lt_succ c₁).ne (WithTop.coe_injective (hsub hc₁ hc₂))

end CofiniteRightRayClosures

end ConcreteSpacesPart1

/-! ## Section 6: Remaining concrete spaces (Part II) -/

section ConcreteSpacesPart2

/-! ### 16. `column-limit-grid` -/

section ColumnLimitGridClosures

open ColumnLimitGrid

/-- Every open neighbourhood of `corner` contains all but finitely many `grid` points, so its
closure contains every `col n`. -/
private theorem col_mem_closure_of_corner_mem {U : Set ColumnLimitGrid}
    (hU : IsOpen U) (hcorner : corner ∈ U) (n : ℕ) : col n ∈ closure U := by
  rw [mem_closure_iff]
  intro V hV hcolV
  have h1 : ∀ᶠ k in cofinite, grid (n, k) ∈ U :=
    ((show Injective (fun k : ℕ ↦ (n, k)) from
      fun _ _ h ↦ (Prod.mk.inj h).2).tendsto_cofinite).eventually (hU.1 hcorner)
  have h2 : ∀ᶠ k in cofinite, grid (n, k) ∈ V := hV.2 n hcolV
  obtain ⟨k, hk⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1 h2)
  exact ⟨grid (n, k), hk.2, hk.1⟩

/-- `ColumnLimitGrid` is not locally relatively compact: every open neighbourhood of `corner` has
closure containing the infinite closed discrete set `range col`. -/
theorem columnLimitGrid_not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace ColumnLimitGrid := by
  intro ⟨h⟩
  obtain ⟨U, hU, hcorner, hKcomp⟩ := h corner
  let cov : Option ℕ → Set ColumnLimitGrid
    | none => (range col)ᶜ
    | some n => insert (col n) (range fun k : ℕ ↦ grid (n, k))
  have hcov_open : ∀ i, IsOpen (cov i) := by
    rintro (_ | n)
    · refine ⟨fun _ ↦ Eventually.of_forall fun p h ↦ (by rcases h with ⟨_, h⟩; cases h),
        fun m hm ↦ (hm (mem_range_self m)).elim⟩
    · refine ⟨fun h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h), fun m hm ↦ ?_⟩
      rcases hm with hm | ⟨_, hm⟩
      · cases hm
        exact Eventually.of_forall fun k ↦ Or.inr (mem_range_self k)
      · cases hm
  have hcov_sub : closure U ⊆ ⋃ i, cov i := by
    intro x _
    cases x with
    | corner => exact mem_iUnion.mpr ⟨none, fun ⟨_, h⟩ ↦ by cases h⟩
    | grid p => exact mem_iUnion.mpr ⟨none, fun ⟨_, h⟩ ↦ by cases h⟩
    | col n => exact mem_iUnion.mpr ⟨some n, Or.inl rfl⟩
  obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover cov hcov_open hcov_sub
  let tNat : Finset ℕ := t.biUnion fun i ↦ match i with | none => ∅ | some n => {n}
  obtain ⟨n, hn⟩ := tNat.exists_notMem
  have hcol_cl : col n ∈ closure U := col_mem_closure_of_corner_mem hU hcorner n
  obtain ⟨i, hit, hni⟩ := mem_iUnion₂.mp (ht hcol_cl)
  cases i with
  | none => exact hni (mem_range_self n)
  | some m =>
    rcases hni with hnm | ⟨_, h⟩
    · cases hnm
      exact hn (Finset.mem_biUnion.mpr ⟨some n, hit, Finset.mem_singleton_self n⟩)
    · cases h

/-- `ColumnLimitGrid` is not semiregular: every open neighbourhood `W` of `corner` has
`col n ∈ interior (closure W)`. -/
theorem columnLimitGrid_not_semiregularSpace : ¬SemiregularSpace ColumnLimitGrid := by
  intro hsr
  let U : Set ColumnLimitGrid := (range col)ᶜ
  have hUopen : IsOpen U :=
    ⟨fun _ ↦ Eventually.of_forall fun p h ↦ (by rcases h with ⟨_, h⟩; cases h),
      fun m hm ↦ (hm (mem_range_self m)).elim⟩
  have hcornerU : corner ∈ U := fun ⟨_, h⟩ ↦ by cases h
  obtain ⟨W, hWreg, hcornerW, hWU⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open hcornerU hUopen
  have hWopen : IsOpen W := hsr.isTopologicalBasis.isOpen hWreg
  have hcol0_cl : col 0 ∈ closure W := col_mem_closure_of_corner_mem hWopen hcornerW 0
  have hcol0_int : col 0 ∈ interior (closure W) := by
    let V : Set ColumnLimitGrid := insert (col 0) (W ∩ range fun k ↦ grid (0, k))
    have hVopen : IsOpen V := by
      refine ⟨fun h ↦ (by rcases h with h | ⟨_, _, h⟩ <;> cases h), fun m hm ↦ ?_⟩
      rcases hm with hm | ⟨_, _, hm⟩
      · cases hm
        have h1 : ∀ᶠ k in cofinite, grid (0, k) ∈ W :=
          ((show Injective (fun k : ℕ ↦ (0, k)) from
            fun _ _ h ↦ (Prod.mk.inj h).2).tendsto_cofinite).eventually (hWopen.1 hcornerW)
        exact h1.mono fun k hk ↦ Or.inr ⟨hk, mem_range_self k⟩
      · cases hm
    have hVsub : V ⊆ closure W := by
      rintro x (rfl | ⟨hxW, _⟩)
      · exact hcol0_cl
      · exact subset_closure hxW
    exact interior_maximal hVsub hVopen (Or.inl rfl)
  change interior (closure W) = W at hWreg
  rw [hWreg] at hcol0_int
  exact hWU hcol0_int (mem_range_self 0)

/-- `ColumnLimitGrid` is not extremally disconnected: the open set of even-indexed grid points has
a closure containing `corner` and every `col n`, which is not open? No: `even` columns! -/
theorem columnLimitGrid_not_extremallyDisconnected :
    ¬ExtremallyDisconnected ColumnLimitGrid := by
  intro hed
  let U : Set ColumnLimitGrid := {x | ∃ n k, x = grid (2 * n, k)}
  have hUopen : IsOpen U :=
    ⟨fun ⟨_, _, h⟩ ↦ (by cases h), fun _ ⟨_, _, h⟩ ↦ (by cases h)⟩
  have hcl_open : IsOpen (closure U) := hed.open_closure U hUopen
  have hcorner_cl : corner ∈ closure U := by
    rw [mem_closure_iff]
    intro V hV hcornerV
    have h1 : ∀ᶠ p in cofinite, grid p ∈ V := hV.1 hcornerV
    have h2 : ∀ᶠ k in cofinite, grid (0, k) ∈ V :=
      ((show Injective (fun k : ℕ ↦ (0, k)) from
        fun _ _ h ↦ (Prod.mk.inj h).2).tendsto_cofinite).eventually h1
    obtain ⟨k, hk⟩ := Filter.nonempty_of_mem h2
    exact ⟨grid (0, k), hk, 0, k, rfl⟩
  have hcof : ∀ᶠ p in cofinite, grid p ∈ closure U := hcl_open.1 hcorner_cl
  have hodd : ∀ᶠ k in cofinite, grid (1, k) ∈ closure U :=
    ((show Injective (fun k : ℕ ↦ (1, k)) from
      fun _ _ h ↦ (Prod.mk.inj h).2).tendsto_cofinite).eventually hcof
  obtain ⟨k, hk⟩ := Filter.nonempty_of_mem hodd
  have hiso : IsOpen ({grid (1, k)} : Set ColumnLimitGrid) := ⟨by simp, by simp⟩
  obtain ⟨y, hy1, n, m, hyeq⟩ := mem_closure_iff.mp hk {grid (1, k)} hiso rfl
  rw [mem_singleton_iff] at hy1
  have hpair := grid.inj (hy1.symm.trans hyeq)
  have h12 : 1 = 2 * n := (Prod.mk.inj hpair).1
  omega

/-- `ColumnLimitGrid` is pseudocompact. -/
theorem columnLimitGrid_pseudocompactSpace : PseudocompactSpace ColumnLimitGrid := by
  refine ⟨fun f ↦ ?_⟩
  let c : ℝ := f corner
  have hnhd : f ⁻¹' Ioo (c - 1) (c + 1) ∈ 𝓝 corner :=
    f.continuous.continuousAt (isOpen_Ioo.mem_nhds ⟨by linarith, by linarith⟩)
  obtain ⟨U, hUsub, hUopen, hcornerU⟩ := mem_nhds_iff.mp hnhd
  have hfin : {p : ℕ × ℕ | grid p ∉ U}.Finite := Filter.mem_cofinite.mp (hUopen.1 hcornerU)
  have hcol_bound (n : ℕ) : f (col n) ∈ Icc (c - 1) (c + 1) := by
    have hcl : col n ∈ closure U := col_mem_closure_of_corner_mem hUopen hcornerU n
    have hmem : f (col n) ∈ closure (f '' U) := mem_closure_image f.continuous.continuousAt hcl
    have hsub : f '' U ⊆ Icc (c - 1) (c + 1) := by
      rintro _ ⟨x, hxU, rfl⟩
      exact Ioo_subset_Icc_self (hUsub hxU)
    exact isClosed_Icc.closure_subset_iff.mpr hsub hmem
  have hrest_fin : (f '' (grid '' {p : ℕ × ℕ | grid p ∉ U})).Finite := (hfin.image grid).image f
  have hbdd_above : BddAbove (Icc (c - 1) (c + 1) ∪ f '' (grid '' {p | grid p ∉ U})) :=
    bddAbove_Icc.union hrest_fin.bddAbove
  have hbdd_below : BddBelow (Icc (c - 1) (c + 1) ∪ f '' (grid '' {p | grid p ∉ U})) :=
    bddBelow_Icc.union hrest_fin.bddBelow
  have hrange_sub : range f ⊆ Icc (c - 1) (c + 1) ∪ f '' (grid '' {p | grid p ∉ U}) := by
    rintro _ ⟨x, rfl⟩
    cases x with
    | corner => exact Or.inl ⟨by linarith, by linarith⟩
    | col n => exact Or.inl (hcol_bound n)
    | grid p =>
      by_cases hp : grid p ∈ U
      · exact Or.inl (Ioo_subset_Icc_self (hUsub hp))
      · exact Or.inr ⟨grid p, ⟨p, hp, rfl⟩, rfl⟩
  exact ⟨hbdd_above.mono hrange_sub, hbdd_below.mono hrange_sub⟩

/-- `ColumnLimitGrid` is not countably paracompact: the countable open cover `{range colᶜ}`
together with `{insert (col n) (range (grid (n, ·)))}` has no locally finite open refinement. -/
theorem columnLimitGrid_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace ColumnLimitGrid := by
  intro hcp
  let cov : Option ℕ → Set ColumnLimitGrid
    | none => (range col)ᶜ
    | some n => insert (col n) (range fun k : ℕ ↦ grid (n, k))
  have hcov_open : ∀ i, IsOpen (cov i) := by
    rintro (_ | n)
    · refine ⟨fun _ ↦ Eventually.of_forall fun p h ↦ (by rcases h with ⟨_, h⟩; cases h),
        fun m hm ↦ (hm (mem_range_self m)).elim⟩
    · refine ⟨fun h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h), fun m hm ↦ ?_⟩
      rcases hm with hm | ⟨_, hm⟩
      · cases hm
        exact Eventually.of_forall fun k ↦ Or.inr (mem_range_self k)
      · cases hm
  have hcov_univ : ⋃₀ range cov = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | corner => exact ⟨cov none, mem_range_self none, fun ⟨_, h⟩ ↦ by cases h⟩
    | grid p => exact ⟨cov none, mem_range_self none, fun ⟨_, h⟩ ↦ by cases h⟩
    | col n => exact ⟨cov (some n), mem_range_self (some n), Or.inl rfl⟩
  obtain ⟨V, hVopen, hVuniv, hVlf, hVref⟩ := hcp.locallyFinite_refinement (range cov)
    (countable_range cov) (by rintro _ ⟨i, rfl⟩; exact hcov_open i) hcov_univ
  obtain ⟨W, hWnhd, hWfin⟩ := hVlf corner
  obtain ⟨W₀, hW₀W, hW₀open, hcornerW₀⟩ := mem_nhds_iff.mp hWnhd
  have hpick (n : ℕ) : ∃ v : V, col n ∈ (v : Set ColumnLimitGrid) := by
    have : col n ∈ ⋃₀ V := hVuniv ▸ mem_univ _
    obtain ⟨v, hvV, hcolv⟩ := this
    exact ⟨⟨v, hvV⟩, hcolv⟩
  choose v hv using hpick
  have hv_inj : Injective v := by
    intro n m hnm
    have hcoln : col n ∈ (v m : Set ColumnLimitGrid) := hnm ▸ hv n
    obtain ⟨_, ⟨i, rfl⟩, hsub⟩ := hVref (v m).val (v m).property
    cases i with
    | none => exact (hsub hcoln (mem_range_self n)).elim
    | some k =>
      have hn : n = k := by
        rcases hsub hcoln with h | ⟨_, h⟩
        · exact col.inj h
        · cases h
      have hm : m = k := by
        rcases hsub (hv m) with h | ⟨_, h⟩
        · exact col.inj h
        · cases h
      exact hn.trans hm.symm
  have hv_meets (n : ℕ) : ((v n : Set ColumnLimitGrid) ∩ W).Nonempty := by
    have h1 : ∀ᶠ k in cofinite, grid (n, k) ∈ (v n : Set ColumnLimitGrid) :=
      (hVopen (v n).val (v n).property).2 n (hv n)
    have h2 : ∀ᶠ k in cofinite, grid (n, k) ∈ W₀ :=
      ((show Injective (fun k : ℕ ↦ (n, k)) from
        fun _ _ h ↦ (Prod.mk.inj h).2).tendsto_cofinite).eventually (hW₀open.1 hcornerW₀)
    obtain ⟨k, hk⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1 h2)
    exact ⟨grid (n, k), hk.1, hW₀W hk.2⟩
  exact Set.infinite_univ (hWfin.preimage hv_inj.injOn |>.subset fun n _ ↦ hv_meets n)

end ColumnLimitGridClosures

/-! ### 17. `gap-grid` -/

section GapGridClosures

open TopologyByExample.Spaces

/-- In `GapGrid.X`, every principal upset `Ici x` is compact. -/
private theorem gapGrid_isCompact_Ici (x : GapGrid.X) : IsCompact (Ici x) := by
  refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (le_refl x))
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hU i)) hy hi

/-- `GapGrid.X` is not anticompact: `Ici ⟨0, 0⟩` is infinite and compact. -/
theorem gapGrid_not_anticompactSpace : ¬AnticompactSpace GapGrid.X := by
  intro ⟨h⟩
  have hfin : (Ici (⟨0, 0⟩ : GapGrid.X)).Finite := h _ (gapGrid_isCompact_Ici ⟨0, 0⟩)
  have hinj : Injective (fun n : ℕ ↦ (⟨(n : ℤ), 0⟩ : GapGrid.X)) :=
    fun a b hab ↦ Int.ofNat.inj (congrArg GapGrid.X.i hab)
  have hsub : range (fun n : ℕ ↦ (⟨(n : ℤ), 0⟩ : GapGrid.X)) ⊆ Ici ⟨0, 0⟩ := by
    rintro _ ⟨n, rfl⟩
    exact ⟨Int.natCast_nonneg n, Or.inl rfl⟩
  exact Set.infinite_range_of_injective hinj (hfin.subset hsub)

/-- `GapGrid.X` is limit-point compact: every nonempty subset has a point strictly below one of its
elements, which is an accumulation point. -/
theorem gapGrid_limitPointCompact : ∀ s : Set GapGrid.X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨y, hy⟩ := hs.nonempty
  let x : GapGrid.X := ⟨y.i - 1, y.j⟩
  have hxy : x ≤ y := ⟨by dsimp only [x]; omega, Or.inl rfl⟩
  have hne : y ≠ x := fun h ↦ by have := congrArg GapGrid.X.i h; dsimp only [x] at this; omega
  refine ⟨x, ?_⟩
  rw [accPt_iff_nhds]
  intro U hU
  obtain ⟨V, hVU, hVopen, hxV⟩ := mem_nhds_iff.mp hU
  have hyV : y ∈ V := (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hVopen) hxy hxV
  exact ⟨y, ⟨hVU hyV, hy⟩, hne⟩

/-- `GapGrid.X` is coherent: the intersection of two principal upsets is a finite union of
principal upsets. -/
theorem gapGrid_coherentSpace : CoherentSpace GapGrid.X where
  isCompact_inter K L hK hKsat hL hLsat := by
    classical
    have hK_eq : ∃ F : Finset GapGrid.X, K = ⋃ a ∈ F, Ici a := by
      have hcov : K ⊆ ⋃ x : K, Ici x.val :=
        fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, show x ≤ x from le_rfl⟩
      have hopen (x : K) : IsOpen (Ici x.val) :=
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x.val)
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : K ↦ Ici x.val) hopen hcov
      refine ⟨t.image Subtype.val, Subset.antisymm ?_ ?_⟩
      · intro x hx
        obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.mp (ht hx)
        exact mem_iUnion₂.mpr ⟨y.val, Finset.mem_image_of_mem _ hyt, hxy⟩
      · intro x hx
        obtain ⟨a, ha, hax⟩ := mem_iUnion₂.mp hx
        obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp ha
        exact (isSaturated_iff_forall_specLE.mp hKsat) y.val y.property x
          (specLE_iff_forall_isOpen.mpr fun U hU hyU ↦
            (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) (mem_Ici.mp hax) hyU)
    have hL_eq : ∃ G : Finset GapGrid.X, L = ⋃ b ∈ G, Ici b := by
      have hcov : L ⊆ ⋃ x : L, Ici x.val :=
        fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, show x ≤ x from le_rfl⟩
      have hopen (x : L) : IsOpen (Ici x.val) :=
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x.val)
      obtain ⟨t, ht⟩ := hL.elim_finite_subcover (fun x : L ↦ Ici x.val) hopen hcov
      refine ⟨t.image Subtype.val, Subset.antisymm ?_ ?_⟩
      · intro x hx
        obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.mp (ht hx)
        exact mem_iUnion₂.mpr ⟨y.val, Finset.mem_image_of_mem _ hyt, hxy⟩
      · intro x hx
        obtain ⟨b, hb, hbx⟩ := mem_iUnion₂.mp hx
        obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hb
        exact (isSaturated_iff_forall_specLE.mp hLsat) y.val y.property x
          (specLE_iff_forall_isOpen.mpr fun U hU hyU ↦
            (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) (mem_Ici.mp hbx) hyU)
    obtain ⟨F, rfl⟩ := hK_eq
    obtain ⟨G, rfl⟩ := hL_eq
    have hinter_pair (a b : GapGrid.X) : IsCompact (Ici a ∩ Ici b) := by
      classical
      let i₀ : ℤ := max a.i b.i
      let m₀ : ℤ := max a.j b.j + 2
      let cands : Finset GapGrid.X := {⟨i₀, a.j⟩, ⟨i₀, b.j⟩, ⟨i₀, m₀⟩, ⟨i₀, m₀ + 1⟩}
      let mins : Set GapGrid.X := {c : GapGrid.X | c ∈ (cands : Set GapGrid.X) ∧ c ∈ Ici a ∩ Ici b}
      have heq : Ici a ∩ Ici b = ⋃ c ∈ mins, Ici c := by
        refine Subset.antisymm ?_ ?_
        · rintro x ⟨hax, hbx⟩
          have hxi : i₀ ≤ x.i := max_le hax.1 hbx.1
          by_cases h1 : x.j = a.j
          · refine mem_iUnion₂.mpr ⟨⟨i₀, a.j⟩, ⟨by simp [cands], ⟨le_max_left _ _, Or.inl rfl⟩,
              ⟨le_max_right _ _, h1 ▸ hbx.2⟩⟩, hxi, Or.inl h1.symm⟩
          · by_cases h2 : x.j = b.j
            · refine mem_iUnion₂.mpr ⟨⟨i₀, b.j⟩, ⟨by simp [cands], ⟨le_max_left _ _, h2 ▸ hax.2⟩,
                ⟨le_max_right _ _, Or.inl rfl⟩⟩, hxi, Or.inl h2.symm⟩
            · have ha2 : a.j + 2 ≤ x.j := hax.2.resolve_left (Ne.symm h1)
              have hb2 : b.j + 2 ≤ x.j := hbx.2.resolve_left (Ne.symm h2)
              have hm0 : m₀ ≤ x.j := by dsimp only [m₀]; omega
              by_cases h3 : x.j = m₀ + 1
              · refine mem_iUnion₂.mpr ⟨⟨i₀, m₀ + 1⟩, ⟨by simp [cands],
                  ⟨le_max_left _ _, Or.inr (by dsimp only [m₀]; omega)⟩,
                  ⟨le_max_right _ _, Or.inr (by dsimp only [m₀]; omega)⟩⟩,
                  hxi, Or.inl h3.symm⟩
              · refine mem_iUnion₂.mpr ⟨⟨i₀, m₀⟩, ⟨by simp [cands],
                  ⟨le_max_left _ _, Or.inr (by dsimp only [m₀]; omega)⟩,
                  ⟨le_max_right _ _, Or.inr (by dsimp only [m₀]; omega)⟩⟩,
                  hxi, ?_⟩
                by_cases h4 : m₀ = x.j
                · exact Or.inl h4
                · exact Or.inr (by dsimp only [m₀]; omega)
        · exact iUnion₂_subset fun c ⟨_, hca, hcb⟩ x hcx ↦
            ⟨mem_Ici.mpr ((mem_Ici.mp hca).trans (mem_Ici.mp hcx)),
              mem_Ici.mpr ((mem_Ici.mp hcb).trans (mem_Ici.mp hcx))⟩
      rw [heq]
      have hmins_fin : mins.Finite := cands.finite_toSet.subset fun _ h ↦ h.1
      exact hmins_fin.isCompact_biUnion fun c _ ↦ gapGrid_isCompact_Ici c
    have hdist : (⋃ a ∈ F, Ici a) ∩ (⋃ b ∈ G, Ici b) = ⋃ a ∈ F, ⋃ b ∈ G, (Ici a ∩ Ici b) := by
      ext x; simp only [mem_inter_iff, mem_iUnion]; tauto
    rw [hdist]
    exact F.finite_toSet.isCompact_biUnion fun a _ ↦
      G.finite_toSet.isCompact_biUnion fun b _ ↦ hinter_pair a b

/-- `GapGrid.X` is ultraconnected: any two points have a common lower bound, which lies in the
intersection of their closures. -/
theorem gapGrid_ultraconnectedSpace : UltraconnectedSpace GapGrid.X where
  closure_inter_closure_nonempty x y := by
    let z : GapGrid.X := ⟨min x.i y.i, min x.j y.j - 2⟩
    have hzx : z ≤ x := ⟨min_le_left _ _, Or.inr (by dsimp only [z]; omega)⟩
    have hzy : z ≤ y := ⟨min_le_right _ _, Or.inr (by dsimp only [z]; omega)⟩
    refine ⟨z, ?_, ?_⟩
    · rw [mem_closure_iff]
      intro U hU hzU
      exact ⟨x, (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) hzx hzU, rfl⟩
    · rw [mem_closure_iff]
      intro U hU hzU
      exact ⟨y, (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) hzy hzU, rfl⟩

/-- `GapGrid.X` is not completely normal: `{⟨0, 0⟩}` and `{⟨0, 1⟩}` are separated sets that cannot
be separated by disjoint open sets. -/
theorem gapGrid_not_completelyNormalSpace : ¬CompletelyNormalSpace GapGrid.X := by
  intro hcn
  let a : GapGrid.X := ⟨0, 0⟩
  let b : GapGrid.X := ⟨0, 1⟩
  have ha_cl : b ∉ closure ({a} : Set GapGrid.X) := by
    intro hb
    obtain ⟨x, hxU, hxa⟩ := mem_closure_iff.mp hb (Ici b)
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici b)) (mem_Ici.mpr le_rfl)
    rw [mem_singleton_iff] at hxa
    subst hxa
    have : (1 : ℤ) = 0 ∨ (1 : ℤ) + 2 ≤ 0 := hxU.2
    omega
  have hb_cl : a ∉ closure ({b} : Set GapGrid.X) := by
    intro ha
    obtain ⟨x, hxU, hxb⟩ := mem_closure_iff.mp ha (Ici a)
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)) (mem_Ici.mpr le_rfl)
    rw [mem_singleton_iff] at hxb
    subst hxb
    have : (0 : ℤ) = 1 ∨ (0 : ℤ) + 2 ≤ 1 := hxU.2
    omega
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := separatedNhds_iff_disjoint.2
    (hcn.completely_normal (Set.disjoint_singleton_right.mpr ha_cl)
      (Set.disjoint_singleton_left.mpr hb_cl))
  have ha3 : a ≤ (⟨0, 3⟩ : GapGrid.X) := ⟨le_rfl, Or.inr (by decide)⟩
  have hb3 : b ≤ (⟨0, 3⟩ : GapGrid.X) := ⟨le_rfl, Or.inr (by decide)⟩
  have hUmem : (⟨0, 3⟩ : GapGrid.X) ∈ U :=
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) ha3 (haU rfl)
  have hVmem : (⟨0, 3⟩ : GapGrid.X) ∈ V :=
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV) hb3 (hbV rfl)
  exact Set.disjoint_left.mp hUV hUmem hVmem

/-- `GapGrid.X` is not biconnected: `{x | 0 ≤ x.i}` and `{x | x.i < 0}` form a partition into two
nontrivial connected subsets. -/
theorem gapGrid_not_biconnectedSpace : ¬BiconnectedSpace GapGrid.X := by
  intro hbi
  let A : Set GapGrid.X := {x | 0 ≤ x.i}
  let B : Set GapGrid.X := {x | x.i < 0}
  have hAconn : IsPreconnected A := by
    intro U V hU hV _ ⟨x, hxA, hxU⟩ ⟨y, hyA, hyV⟩
    let z : GapGrid.X := ⟨max x.i y.i, max x.j y.j + 2⟩
    have hxz : x ≤ z := ⟨le_max_left _ _, Or.inr (by dsimp only [z]; omega)⟩
    have hyz : y ≤ z := ⟨le_max_right _ _, Or.inr (by dsimp only [z]; omega)⟩
    exact ⟨z, show (0 : ℤ) ≤ max x.i y.i from le_trans hxA (le_max_left _ _),
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) hxz hxU,
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV) hyz hyV⟩
  have hBconn : IsPreconnected B := by
    intro U V hU hV _ ⟨x, hxB, hxU⟩ ⟨y, hyB, hyV⟩
    let z : GapGrid.X := ⟨max x.i y.i, max x.j y.j + 2⟩
    have hxz : x ≤ z := ⟨le_max_left _ _, Or.inr (by dsimp only [z]; omega)⟩
    have hyz : y ≤ z := ⟨le_max_right _ _, Or.inr (by dsimp only [z]; omega)⟩
    exact ⟨z, show max x.i y.i < 0 from max_lt hxB hyB,
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) hxz hxU,
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV) hyz hyV⟩
  have hdisj : Disjoint A B := Set.disjoint_left.mpr fun x h1 h2 ↦
    not_lt_of_ge (show (0 : ℤ) ≤ x.i from h1) (show x.i < 0 from h2)
  have hunion : A ∪ B = Set.univ := eq_univ_of_forall fun x ↦ le_or_gt 0 x.i
  rcases hbi.partition_subsingleton A B hAconn hBconn hdisj hunion with hAsub | hBsub
  · have h := hAsub (show (⟨0, 0⟩ : GapGrid.X) ∈ A by decide)
      (show (⟨1, 0⟩ : GapGrid.X) ∈ A by decide)
    have : (0 : ℤ) = 1 := congrArg GapGrid.X.i h
    omega
  · have h := hBsub (show (⟨-1, 0⟩ : GapGrid.X) ∈ B by decide)
      (show (⟨-2, 0⟩ : GapGrid.X) ∈ B by decide)
    have : (-1 : ℤ) = -2 := congrArg GapGrid.X.i h
    omega

/-- `GapGrid.X` is not countably metacompact: the countable open cover `{ {x | -n ≤ x.i} | n }` has
no point-finite open refinement. -/
theorem gapGrid_not_countablyMetacompactSpace : ¬CountablyMetacompactSpace GapGrid.X := by
  intro hcm
  let U : ℕ → Set GapGrid.X := fun n ↦ {x | -(n : ℤ) ≤ x.i}
  have hUopen (n : ℕ) : IsOpen (U n) :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun x y hxy hx ↦ by
      have hxi : x.i ≤ y.i := hxy.1
      exact le_trans (show -(n : ℤ) ≤ x.i from hx) hxi
  have hUuniv : ⋃₀ range U = Set.univ := eq_univ_of_forall fun x ↦
    ⟨U x.i.natAbs, mem_range_self _, by dsimp only [mem_ofPred_eq, U]; omega⟩
  obtain ⟨V, hVopen, hVuniv, hVpf, hVref⟩ := hcm.pointFinite_refinement (range U)
    (countable_range U) (by rintro _ ⟨n, rfl⟩; exact hUopen n) hUuniv
  have hpick (k : ℕ) : ∃ v : V, (⟨-(k : ℤ), 0⟩ : GapGrid.X) ∈ (v : Set GapGrid.X) := by
    have : (⟨-(k : ℤ), 0⟩ : GapGrid.X) ∈ ⋃₀ V := hVuniv ▸ mem_univ _
    obtain ⟨v, hvV, hkv⟩ := this
    exact ⟨⟨v, hvV⟩, hkv⟩
  choose v hv using hpick
  have hmem0 (k : ℕ) : (⟨0, 0⟩ : GapGrid.X) ∈ (v k : Set GapGrid.X) := by
    have hle : (⟨-(k : ℤ), 0⟩ : GapGrid.X) ≤ ⟨0, 0⟩ :=
      ⟨by change -(k : ℤ) ≤ 0; omega, Or.inl rfl⟩
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hVopen (v k).val (v k).property))
      hle (hv k)
  have hinf : (range v).Infinite := by
    intro hfin
    have hbound (w : V) : ∃ n : ℕ, (w : Set GapGrid.X) ⊆ U n := by
      obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hVref w.val w.property
      exact ⟨n, hsub⟩
    choose bound hbound using hbound
    obtain ⟨N, hN⟩ := (hfin.image bound).bddAbove
    have hle : -(bound (v (N + 1)) : ℤ) ≤ -((N + 1 : ℕ) : ℤ) :=
      hbound (v (N + 1)) (hv (N + 1))
    have hleN : bound (v (N + 1)) ≤ N := hN ⟨v (N + 1), mem_range_self _, rfl⟩
    omega
  exact hinf ((hVpf ⟨0, 0⟩).subset fun w ⟨k, hk⟩ ↦ hk ▸ hmem0 k)

end GapGridClosures

/-! ### 18. `noetherian-mad` -/

section NoetherianMADClosures

open NoetherianMAD

private theorem noetherianMAD_finite_inter {i j : ↥infiniteMADFamily ⊕ NoetherianMAD.Space}
    (hne : i ≠ j) : (piece i ∩ piece j).Finite := by
  cases i with
  | inr x => exact (finite_singleton x).subset inter_subset_left
  | inl A =>
    cases j with
    | inr y => exact (finite_singleton y).subset inter_subset_right
    | inl B =>
      have hab : A.val ≠ B.val := fun h ↦ hne (congrArg Sum.inl (Subtype.ext h))
      have hinj : Injective nat := Option.some_injective ℕ
      rw [piece, piece, ← image_inter hinj]
      exact (maximal_infiniteMADFamily.finite_inter A.property B.property hab).image _

private theorem noetherianMAD_infinite_piece (A : ↥infiniteMADFamily) :
    (piece (.inl A)).Infinite :=
  (maximal_infiniteMADFamily.infinite_members _ A.property).image (Option.some_injective ℕ).injOn

/-- `NoetherianMAD.Space` is hyperconnected. -/
theorem noetherianMAD_preirreducibleSpace : PreirreducibleSpace NoetherianMAD.Space := by
  refine ⟨fun U V hU hV ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ ?_⟩
  obtain ⟨F, hFfin, _, hFsub⟩ := hU x hxU
  obtain ⟨G, hGfin, _, hGsub⟩ := hV y hyV
  let H : Set (↥infiniteMADFamily ⊕ NoetherianMAD.Space) := F ∪ G
  have hHfin : H.Finite := hFfin.union hGfin
  have hmad_inf : infiniteMADFamily.Infinite := infinite_infiniteMADFamily
  have hHsub_fin : (Sum.inl ⁻¹' H).Finite := hHfin.preimage Sum.inl_injective.injOn
  have hmad_inf' : (Set.univ : Set ↥infiniteMADFamily).Infinite := by
    have _ : Infinite ↥infiniteMADFamily := hmad_inf.to_subtype
    exact Set.infinite_univ
  obtain ⟨A, -, hAnot⟩ := hmad_inf'.exists_notMem_finite hHsub_fin
  have hcompl_fin : (piece (.inl A) ∩ ⋃ i ∈ H, piece i).Finite := by
    rw [inter_iUnion₂]
    refine hHfin.biUnion fun i hi ↦ noetherianMAD_finite_inter ?_
    intro heq
    subst heq
    exact hAnot hi
  obtain ⟨z, hzA, hznot⟩ := (noetherianMAD_infinite_piece A).exists_notMem_finite hcompl_fin
  refine ⟨z, trivial, ?_, ?_⟩
  · by_contra hnotU
    exact hznot ⟨hzA, mem_iUnion₂.mpr (by
      obtain ⟨i, hiF, hzi⟩ := mem_iUnion₂.mp (hFsub hnotU)
      exact ⟨i, Or.inl hiF, hzi⟩)⟩
  · by_contra hnotV
    exact hznot ⟨hzA, mem_iUnion₂.mpr (by
      obtain ⟨i, hiG, hzi⟩ := mem_iUnion₂.mp (hGsub hnotV)
      exact ⟨i, Or.inr hiG, hzi⟩)⟩

/-- `NoetherianMAD.Space` is not semiregular: it is hyperconnected, T₁, and nontrivial. -/
theorem noetherianMAD_not_semiregularSpace : ¬SemiregularSpace NoetherianMAD.Space := by
  have _ : PreirreducibleSpace NoetherianMAD.Space := noetherianMAD_preirreducibleSpace
  intro hsr
  have hopen : IsOpen ({point}ᶜ : Set NoetherianMAD.Space) := isClosed_singleton.isOpen_compl
  have hmem : nat 0 ∈ ({point}ᶜ : Set NoetherianMAD.Space) := Option.some_ne_none 0
  obtain ⟨W, hWreg, h0W, hWsub⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open hmem hopen
  have hWopen : IsOpen W := hsr.isTopologicalBasis.isOpen hWreg
  have hcl : closure W = Set.univ :=
    eq_univ_of_forall fun y ↦ mem_closure_iff.mpr fun V hV hyV ↦
      nonempty_preirreducible_inter hV hWopen ⟨y, hyV⟩ ⟨nat 0, h0W⟩
  change interior (closure W) = W at hWreg
  rw [hcl, interior_univ] at hWreg
  exact hWsub (hWreg ▸ mem_univ point) rfl

/-- `NoetherianMAD.Space` does not have unique sequential limits: an injective enumeration of any
MAD block converges to every point of that block. -/
theorem noetherianMAD_not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace NoetherianMAD.Space := by
  intro hUS
  obtain ⟨A, hA⟩ := infinite_infiniteMADFamily.nonempty
  let B : ↥infiniteMADFamily := ⟨A, hA⟩
  have hAinf : A.Infinite := maximal_infiniteMADFamily.infinite_members _ hA
  have _ : Infinite A := hAinf.to_subtype
  let e : ℕ ↪ A := Infinite.natEmbedding A
  let u : ℕ → NoetherianMAD.Space := fun n ↦ nat (e n).val
  have hconv (k : ℕ) : Tendsto u atTop (𝓝 (nat (e k).val)) := by
    rw [tendsto_nhds]
    intro U hU hkU
    obtain ⟨F, hFfin, hFnot, hFsub⟩ := hU (nat (e k).val) hkU
    have hBnot : Sum.inl B ∉ F := fun hBF ↦ hFnot (.inl B) hBF ⟨(e k).val, (e k).property, rfl⟩
    have hfin_bad : (piece (.inl B) ∩ ⋃ i ∈ F, piece i).Finite := by
      rw [inter_iUnion₂]
      exact hFfin.biUnion fun i hi ↦ noetherianMAD_finite_inter (fun heq ↦ hBnot (heq ▸ hi))
    have hinj : Injective u := fun a b hab ↦ e.injective (Subtype.ext (Option.some_injective _ hab))
    have hfin_n : {n : ℕ | u n ∉ U}.Finite := by
      refine (hfin_bad.preimage hinj.injOn).subset fun n hn ↦ ?_
      exact ⟨⟨(e n).val, (e n).property, rfl⟩, hFsub hn⟩
    rw [← Nat.cofinite_eq_atTop]
    exact Filter.mem_cofinite.mpr hfin_n
  have heq := hUS.eq_of_tendsto (hconv 0) (hconv 1)
  have h01 : (0 : ℕ) = 1 := e.injective (Subtype.ext (Option.some_injective _ heq))
  omega

/-- `NoetherianMAD.Space` is not second category: it is countable, T₁, and has no isolated
points. -/
theorem noetherianMAD_not_secondCategory :
    ¬¬IsMeagre (Set.univ : Set NoetherianMAD.Space) := by
  have _ : PreirreducibleSpace NoetherianMAD.Space := noetherianMAD_preirreducibleSpace
  intro hnot
  obtain ⟨x, hx⟩ :=
    (hasIsolatedPoint_of_countable_of_not_isMeagre_univ hnot).exists_isOpen_singleton
  have hne : ({x}ᶜ : Set NoetherianMAD.Space).Nonempty := by
    by_cases hxp : x = point
    · exact ⟨nat 0, hxp ▸ Option.some_ne_none 0⟩
    · exact ⟨point, Ne.symm hxp⟩
  obtain ⟨y, hy1, hy2⟩ := nonempty_preirreducible_inter hx isClosed_singleton.isOpen_compl
    ⟨x, rfl⟩ hne
  exact hy2 hy1

/-- `NoetherianMAD.Space` is not biconnected: any MAD block and its complement partition the space
into two nontrivial connected sets. -/
theorem noetherianMAD_not_biconnectedSpace : ¬BiconnectedSpace NoetherianMAD.Space := by
  intro hbi
  obtain ⟨A, hA⟩ := infinite_infiniteMADFamily.nonempty
  let B : ↥infiniteMADFamily := ⟨A, hA⟩
  let S₁ : Set NoetherianMAD.Space := piece (.inl B)
  let S₂ : Set NoetherianMAD.Space := S₁ᶜ
  have hS₁conn : IsPreconnected S₁ := by
    intro U V hU hV _ ⟨x, hxS₁, hxU⟩ ⟨y, hyS₁, hyV⟩
    obtain ⟨F, hFfin, hFnot, hFsub⟩ := hU x hxU
    obtain ⟨G, hGfin, hGnot, hGsub⟩ := hV y hyV
    have hBnot : Sum.inl B ∉ F ∪ G := by
      rintro (h | h)
      · exact hFnot (.inl B) h hxS₁
      · exact hGnot (.inl B) h hyS₁
    have hbad : (S₁ ∩ ⋃ i ∈ F ∪ G, piece i).Finite := by
      rw [inter_iUnion₂]
      exact (hFfin.union hGfin).biUnion fun i hi ↦
        noetherianMAD_finite_inter (fun heq ↦ hBnot (heq ▸ hi))
    obtain ⟨z, hzS₁, hznot⟩ := (noetherianMAD_infinite_piece B).exists_notMem_finite hbad
    refine ⟨z, hzS₁, ?_, ?_⟩
    · by_contra hnotU
      obtain ⟨i, hiF, hzi⟩ := mem_iUnion₂.mp (hFsub hnotU)
      exact hznot ⟨hzS₁, mem_iUnion₂.mpr ⟨i, Or.inl hiF, hzi⟩⟩
    · by_contra hnotV
      obtain ⟨i, hiG, hzi⟩ := mem_iUnion₂.mp (hGsub hnotV)
      exact hznot ⟨hzS₁, mem_iUnion₂.mpr ⟨i, Or.inr hiG, hzi⟩⟩
  have hS₂conn : IsPreconnected S₂ := by
    intro U V hU hV _ ⟨x, _, hxU⟩ ⟨y, _, hyV⟩
    obtain ⟨F, hFfin, _, hFsub⟩ := hU x hxU
    obtain ⟨G, hGfin, _, hGsub⟩ := hV y hyV
    let H : Set (↥infiniteMADFamily ⊕ NoetherianMAD.Space) := insert (.inl B) (F ∪ G)
    have hHfin : H.Finite := (hFfin.union hGfin).insert _
    have _ : Infinite ↥infiniteMADFamily := infinite_infiniteMADFamily.to_subtype
    obtain ⟨C, -, hCnot⟩ := Set.infinite_univ.exists_notMem_finite
      (hHfin.preimage Sum.inl_injective.injOn)
    have hbad : (piece (.inl C) ∩ ⋃ i ∈ H, piece i).Finite := by
      rw [inter_iUnion₂]
      exact hHfin.biUnion fun i hi ↦ noetherianMAD_finite_inter (fun heq ↦
        hCnot (by change Sum.inl C ∈ H; rwa [heq]))
    obtain ⟨z, hzC, hznot⟩ := (noetherianMAD_infinite_piece C).exists_notMem_finite hbad
    refine ⟨z, fun hzS₁ ↦ hznot ⟨hzC, mem_iUnion₂.mpr ⟨.inl B, mem_insert _ _, hzS₁⟩⟩, ?_, ?_⟩
    · by_contra hnotU
      obtain ⟨i, hiF, hzi⟩ := mem_iUnion₂.mp (hFsub hnotU)
      exact hznot ⟨hzC, mem_iUnion₂.mpr ⟨i, mem_insert_of_mem _ (Or.inl hiF), hzi⟩⟩
    · by_contra hnotV
      obtain ⟨i, hiG, hzi⟩ := mem_iUnion₂.mp (hGsub hnotV)
      exact hznot ⟨hzC, mem_iUnion₂.mpr ⟨i, mem_insert_of_mem _ (Or.inr hiG), hzi⟩⟩
  rcases hbi.partition_subsingleton S₁ S₂ hS₁conn hS₂conn disjoint_compl_right
      (union_compl_self S₁) with h1 | h2
  · exact (noetherianMAD_infinite_piece B) h1.finite
  · have _ : Infinite ↥infiniteMADFamily := infinite_infiniteMADFamily.to_subtype
    obtain ⟨C, -, hCne⟩ := Set.infinite_univ.exists_notMem_finite (finite_singleton B)
    have hbad : (piece (.inl C) ∩ S₁).Finite :=
      noetherianMAD_finite_inter (fun h ↦ hCne (Sum.inl.inj h))
    obtain ⟨z, hzC, hznot⟩ := (noetherianMAD_infinite_piece C).exists_notMem_finite hbad
    have hzS₂ : z ∈ S₂ := fun hzS₁ ↦ hznot ⟨hzC, hzS₁⟩
    have hpt : point ∈ S₂ := fun ⟨_, _, h⟩ ↦ Option.some_ne_none _ h
    obtain ⟨n, _, rfl⟩ := hzC
    exact Option.some_ne_none n (h2 hzS₂ hpt)

end NoetherianMADClosures

/-! ### 19. `many-chains-top-scott` -/

section ManyChainsTopClosures

open TopologyByExample.OpenProblems.Solutions.TbeOp5131
open TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop

private theorem manyChainsTop_pt_or_top (x : ManyChainsTop) :
    x = top ∨ ∃ m k, x = pt m k := by
  change Option (ℕ × ℕ) at x
  rcases x with _ | ⟨m, k⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨m, k, rfl⟩

private theorem manyChainsTop_isClosed_singleton_pt0 (m : ℕ) :
    IsClosed ({pt m 0} : Set ManyChainsTop) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun x hx y hxy hy ↦ ?_, fun _ n ↦ ⟨1, fun h ↦ by
    have := Option.some.inj h; simp only [Prod.mk.injEq, one_ne_zero, and_false] at this⟩⟩
  subst hy
  rcases manyChainsTop_pt_or_top x with rfl | ⟨m', k', rfl⟩
  · exact False.elim hxy
  · obtain ⟨rfl, hk⟩ := hxy
    have hk0 : k' = 0 := Nat.eq_zero_of_le_zero hk
    subst hk0
    exact hx rfl

/-- `ManyChainsTop` is not normal: `{pt 0 0}` and `{pt 1 0}` are disjoint closed sets, yet the
space is hyperconnected. -/
theorem manyChainsTop_not_normalSpace : ¬NormalSpace ManyChainsTop := by
  have _ : PreirreducibleSpace ManyChainsTop := ManyChainsTop.hyperconnected
  intro _
  obtain ⟨U, V, hU, hV, h0U, h1V, hUV⟩ := normal_separation
    (manyChainsTop_isClosed_singleton_pt0 0) (manyChainsTop_isClosed_singleton_pt0 1)
    (Set.disjoint_singleton.mpr fun h ↦ by have := Option.some.inj h; simp at this)
  obtain ⟨x, hxU, hxV⟩ := nonempty_preirreducible_inter hU hV ⟨pt 0 0, h0U rfl⟩ ⟨pt 1 0, h1V rfl⟩
  exact Set.disjoint_left.mp hUV hxU hxV

/-- `ManyChainsTop` is not limit-point compact: `{pt m 0 | m}` is an infinite closed discrete
subset. -/
theorem manyChainsTop_not_limitPointCompact :
    ¬∀ s : Set ManyChainsTop, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  let s : Set ManyChainsTop := range fun m : ℕ ↦ pt m 0
  have hinj : Injective (fun m : ℕ ↦ pt m 0) :=
    fun a b hab ↦ (Prod.mk.inj (Option.some.inj hab)).1
  obtain ⟨x, hx⟩ := h s (Set.infinite_range_of_injective hinj)
  let base : Set ManyChainsTop := {z | z = top ∨ ∃ m k, z = pt m k ∧ 1 ≤ k}
  have hbase_open : IsOpen base := by
    refine ⟨fun z hz y hzy ↦ ?_, fun _ m ↦ ⟨1, Or.inr ⟨m, 1, rfl, le_rfl⟩⟩⟩
    rcases manyChainsTop_pt_or_top y with rfl | ⟨m₂, k₂, rfl⟩
    · exact Or.inl rfl
    · rcases hz with rfl | ⟨m₁, k₁, rfl, hk₁⟩
      · exact False.elim hzy
      · exact Or.inr ⟨m₂, k₂, rfl, hk₁.trans hzy.2⟩
  rcases manyChainsTop_pt_or_top x with rfl | ⟨m, k, rfl⟩
  · obtain ⟨y, ⟨hyB, m', rfl⟩, _⟩ :=
      (accPt_iff_nhds.mp hx) base (hbase_open.mem_nhds (Or.inl rfl))
    rcases hyB with h | ⟨m'', k'', heq, hk⟩
    · exact Option.some_ne_none _ h
    · have := (Prod.mk.inj (Option.some.inj heq)).2
      omega
  · by_cases hk : k = 0
    · subst hk
      let U : Set ManyChainsTop := insert (pt m 0) base
      have hUopen : IsOpen U := by
        refine ⟨fun z hz y hzy ↦ ?_, fun _ n ↦ ⟨1, Or.inr (Or.inr ⟨n, 1, rfl, le_rfl⟩)⟩⟩
        rcases hz with rfl | hzB
        · rcases manyChainsTop_pt_or_top y with rfl | ⟨m₂, k₂, rfl⟩
          · exact Or.inr (Or.inl rfl)
          · obtain ⟨rfl, _⟩ := hzy
            by_cases hk₂ : k₂ = 0
            · subst hk₂; exact Or.inl rfl
            · exact Or.inr (Or.inr ⟨m, k₂, rfl, Nat.pos_of_ne_zero hk₂⟩)
        · exact Or.inr (hbase_open.1 z hzB y hzy)
      obtain ⟨y, ⟨hyU, m', rfl⟩, hne⟩ :=
        (accPt_iff_nhds.mp hx) U (hUopen.mem_nhds (Or.inl rfl))
      rcases hyU with h | h | ⟨m'', k'', heq, hk⟩
      · exact hne h
      · exact Option.some_ne_none _ h
      · have := (Prod.mk.inj (Option.some.inj heq)).2
        omega
    · obtain ⟨y, ⟨hyB, m', rfl⟩, _⟩ :=
        (accPt_iff_nhds.mp hx) base
          (hbase_open.mem_nhds (Or.inr ⟨m, k, rfl, Nat.pos_of_ne_zero hk⟩))
      rcases hyB with h | ⟨m'', k'', heq, hk'⟩
      · exact Option.some_ne_none _ h
      · have := (Prod.mk.inj (Option.some.inj heq)).2
        omega

/-- `ManyChainsTop` is not scattered: `{top} ∪ range (pt 0)` is a nonempty preperfect subset. -/
theorem manyChainsTop_not_scatteredSpace : ¬ScatteredSpace ManyChainsTop := by
  intro ⟨h⟩
  let S : Set ManyChainsTop := insert top (range (pt 0))
  have hprep : Preperfect S := by
    intro x hx
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨V, hVU, hVopen, hxV⟩ := mem_nhds_iff.mp hU
    rcases hx with rfl | ⟨k, rfl⟩
    · obtain ⟨k, hk⟩ := hVopen.2 hxV 0
      exact ⟨pt 0 k, ⟨hVU hk, Or.inr (mem_range_self k)⟩, Option.some_ne_none _⟩
    · exact ⟨top, ⟨hVU (hVopen.1 _ hxV top trivial), Or.inl rfl⟩,
        fun h ↦ Option.some_ne_none _ h.symm⟩
  have hemp := h S hprep
  have hmem : top ∈ (∅ : Set ManyChainsTop) := hemp ▸ mem_insert top _
  exact hmem

/-- `ManyChainsTop` is not weakly locally compact: no compact neighbourhood of `top` exists. -/
theorem manyChainsTop_not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace ManyChainsTop := by
  intro h
  obtain ⟨K, hKcomp, hKnhd⟩ := h.exists_compact_mem_nhds top
  obtain ⟨U, hUK, hUopen, htopU⟩ := mem_nhds_iff.mp hKnhd
  choose k hk using hUopen.2 htopU
  let cov : ℕ → Set ManyChainsTop := fun n ↦
    {z | z = top ∨ ∃ m j, z = pt m j ∧ (m < n ∨ k m < j)}
  have hcov_open (n : ℕ) : IsOpen (cov n) := by
    refine ⟨fun z hz y hzy ↦ ?_, fun _ m ↦ ⟨k m + 1, Or.inr ⟨m, k m + 1, rfl, Or.inr (by omega)⟩⟩⟩
    rcases manyChainsTop_pt_or_top y with rfl | ⟨m₂, j₂, rfl⟩
    · exact Or.inl rfl
    · rcases hz with rfl | ⟨m₁, j₁, rfl, h1⟩
      · exact False.elim hzy
      · obtain ⟨rfl, hj⟩ := hzy
        exact Or.inr ⟨m₁, j₂, rfl, h1.imp id fun hlt ↦ lt_of_lt_of_le hlt hj⟩
  have hcov_sub : K ⊆ ⋃ n, cov n := fun z _ ↦ by
    rcases manyChainsTop_pt_or_top z with rfl | ⟨m, j, rfl⟩
    · exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
    · exact mem_iUnion.mpr ⟨m + 1, Or.inr ⟨m, j, rfl, Or.inl (Nat.lt_succ_self m)⟩⟩
  obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover cov hcov_open hcov_sub
  let N : ℕ := t.sup id
  have hmem := ht (hUK (hk N))
  obtain ⟨n, hnt, hn⟩ := mem_iUnion₂.mp hmem
  rcases hn with h | ⟨m, j, heq, hlt⟩
  · exact Option.some_ne_none _ h
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj heq)
    have hnN : n ≤ N := Finset.le_sup (f := id) hnt
    omega

/-- `ManyChainsTop` is Fréchet–Urysohn. -/
theorem manyChainsTop_frechetUrysohnSpace : FrechetUrysohnSpace ManyChainsTop := by
  refine ⟨fun s x hx ↦ ?_⟩
  by_cases habove : ∃ y ∈ s, mle x y
  · obtain ⟨y, hys, hxy⟩ := habove
    refine ⟨fun _ ↦ y, fun _ ↦ hys, tendsto_nhds.mpr fun U hU hxU ↦
      Eventually.of_forall fun _ ↦ hU.1 x hxU y hxy⟩
  · push Not at habove
    have hinf_chain : ∃ m : ℕ, {k : ℕ | pt m k ∈ s}.Infinite := by
      by_contra hall
      push Not at hall
      have hbdd (m : ℕ) : ∃ B : ℕ, ∀ k, pt m k ∈ s → k ≤ B :=
        (hall m).bddAbove
      choose B hB using hbdd
      let U : Set ManyChainsTop :=
        {z | z = top ∨ mle x z ∨ ∃ m k, z = pt m k ∧ B m < k}
      have hUopen : IsOpen U := by
        refine ⟨fun z hz y hzy ↦ ?_, fun _ m ↦
          ⟨B m + 1, Or.inr (Or.inr ⟨m, B m + 1, rfl, Nat.lt_succ_self _⟩)⟩⟩
        rcases manyChainsTop_pt_or_top y with rfl | ⟨m₂, k₂, rfl⟩
        · exact Or.inl rfl
        · rcases hz with rfl | hxz | ⟨m₁, k₁, rfl, hk₁⟩
          · exact False.elim hzy
          · right; left
            rcases manyChainsTop_pt_or_top x with rfl | ⟨mx, kx, rfl⟩
            · rcases manyChainsTop_pt_or_top z with rfl | ⟨_, _, rfl⟩
              · exact False.elim hzy
              · exact False.elim hxz
            · rcases manyChainsTop_pt_or_top z with rfl | ⟨mz, kz, rfl⟩
              · exact False.elim hzy
              · exact ⟨hxz.1.trans hzy.1, hxz.2.trans hzy.2⟩
          · obtain ⟨rfl, hk⟩ := hzy
            exact Or.inr (Or.inr ⟨m₁, k₂, rfl, lt_of_lt_of_le hk₁ hk⟩)
      have hxU : x ∈ U := by
        rcases manyChainsTop_pt_or_top x with rfl | ⟨m, k, rfl⟩
        · exact Or.inl rfl
        · exact Or.inr (Or.inl ⟨rfl, le_rfl⟩)
      obtain ⟨y, hyU, hys⟩ := mem_closure_iff.mp hx U hUopen hxU
      rcases hyU with rfl | hxy | ⟨m, k, rfl, hk⟩
      · exact habove top hys trivial
      · exact habove y hys hxy
      · exact (not_le_of_gt hk) (hB m k hys)
    obtain ⟨m, hm⟩ := hinf_chain
    let k : ℕ → ℕ := Nat.nth (fun j ↦ pt m j ∈ s)
    refine ⟨fun n ↦ pt m (k n), fun n ↦ Nat.nth_mem_of_infinite hm n, ?_⟩
    rw [tendsto_nhds]
    intro U hU hxU
    have htopU : top ∈ U := hU.1 x hxU top trivial
    obtain ⟨K, hKU⟩ := hU.2 htopU m
    refine eventually_atTop.mpr ⟨K, fun n hn ↦ hU.1 _ hKU _ ⟨rfl, ?_⟩⟩
    exact hn.trans ((Nat.nth_strictMono hm).id_le n)

/-- `ManyChainsTop` is locally path-connected: every nonempty open set contains `top`, and every
point of it connects to `top` by a two-value path. -/
theorem manyChainsTop_locallyPathConnectedSpace : LocallyPathConnectedSpace ManyChainsTop := by
  refine ⟨fun x ↦ ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨V, ⟨hVnhd, _⟩, hVU⟩ ↦
      mem_of_superset hVnhd hVU⟩⟩⟩
  obtain ⟨V, hVU, hVopen, hxV⟩ := mem_nhds_iff.mp hU
  refine ⟨V, ⟨hVopen.mem_nhds hxV, ?_⟩, hVU⟩
  have htopV : top ∈ V := hVopen.1 x hxV top trivial
  refine ⟨top, htopV, fun y hyV ↦ ?_⟩
  let γ : unitInterval → ManyChainsTop := fun t ↦ if t = 1 then y else top
  have hγ_cont : Continuous γ := by
    rw [continuous_def]
    intro W hW
    by_cases hyW : y ∈ W
    · have htopW : top ∈ W := hW.1 y hyW top trivial
      have : γ ⁻¹' W = Set.univ := eq_univ_of_forall fun t ↦ by
        change γ t ∈ W; dsimp [γ]; split_ifs <;> assumption
      rw [this]; exact isOpen_univ
    · by_cases htopW : top ∈ W
      · have : γ ⁻¹' W = ({(1 : unitInterval)}ᶜ : Set unitInterval) := by
          ext t; change γ t ∈ W ↔ _; dsimp [γ]; split_ifs with ht <;> simp [ht, hyW, htopW]
        rw [this]; exact isClosed_singleton.isOpen_compl
      · have : γ ⁻¹' W = ∅ := eq_empty_of_forall_notMem fun t ↦ by
          change γ t ∉ W; dsimp [γ]; split_ifs <;> assumption
        rw [this]; exact isOpen_empty
  exact ⟨⟨⟨γ, hγ_cont⟩, by simp [γ], by simp [γ]⟩, fun t ↦ by
    dsimp [γ]; split_ifs <;> assumption⟩

/-- `ManyChainsTop` is not biconnected: `range (pt 0)` and its complement form a partition into
two nontrivial connected sets. -/
theorem manyChainsTop_not_biconnectedSpace : ¬BiconnectedSpace ManyChainsTop := by
  intro hbi
  let A : Set ManyChainsTop := range (pt 0)
  let B : Set ManyChainsTop := Aᶜ
  have hAconn : IsPreconnected A := by
    intro U V hU hV _ ⟨_, ⟨k₁, rfl⟩, hk₁⟩ ⟨_, ⟨k₂, rfl⟩, hk₂⟩
    exact ⟨pt 0 (max k₁ k₂), mem_range_self _,
      hU.1 _ hk₁ _ ⟨rfl, le_max_left _ _⟩, hV.1 _ hk₂ _ ⟨rfl, le_max_right _ _⟩⟩
  have hBconn : IsPreconnected B := by
    intro U V hU hV _ ⟨x, _, hxU⟩ ⟨y, _, hyV⟩
    exact ⟨top, fun ⟨_, h⟩ ↦ Option.some_ne_none _ h,
      hU.1 x hxU top trivial, hV.1 y hyV top trivial⟩
  rcases hbi.partition_subsingleton A B hAconn hBconn disjoint_compl_right
      (union_compl_self A) with hAsub | hBsub
  · have h := hAsub (mem_range_self 0) (mem_range_self 1)
    have := (Prod.mk.inj (Option.some.inj h)).2
    omega
  · have h := hBsub (show top ∈ B from fun ⟨_, h⟩ ↦ Option.some_ne_none _ h)
      (show pt 1 0 ∈ B from fun ⟨_, h⟩ ↦ by have := (Prod.mk.inj (Option.some.inj h)).1; omega)
    exact Option.some_ne_none _ h.symm

end ManyChainsTopClosures

/-! ### 20. `khalimsky-omega-one` -/

section KhalimskyOmegaOneClosures

open KhalimskyOmegaOne

/-- `KhalimskyOmegaOne` has cardinality at most `2 ^ 𝔠` (in fact `ℵ₁`). -/
theorem khalimskyOmegaOne_card_le_two_pow_continuum :
    Cardinal.mk KhalimskyOmegaOne ≤ 2 ^ Cardinal.continuum := by
  have h1 : Cardinal.mk KhalimskyOmegaOne ≤ Cardinal.mk (WithTop OmegaOne) := by
    refine Cardinal.mk_le_of_injective (f := KhalimskyOmegaOne.toVal) ?_
    rintro ⟨a⟩ ⟨b⟩ h
    cases h
    rfl
  have h2 : Cardinal.mk (WithTop OmegaOne) = Cardinal.aleph 1 := by
    change Cardinal.mk (Option OmegaOne) = Cardinal.aleph 1
    rw [Cardinal.mk_option, OrdinalCardinalities.omegaOne,
      Cardinal.add_one_eq (Cardinal.aleph0_le_aleph 1)]
  calc
    Cardinal.mk KhalimskyOmegaOne ≤ Cardinal.aleph 1 := h2 ▸ h1
    _ ≤ Cardinal.continuum := Cardinal.aleph_one_le_continuum
    _ ≤ 2 ^ Cardinal.continuum := (Cardinal.cantor Cardinal.continuum).le

/-- `KhalimskyOmegaOne` does not satisfy the countable chain condition: the odd singletons
`{ofOrd (Order.succ α)}` for even `α` form an uncountable pairwise disjoint family of nonempty
open sets. -/
theorem khalimskyOmegaOne_not_ccc :
    ¬(∀ S : Set (Set KhalimskyOmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let oddSet : Set OmegaOne := {α | isOdd α}
  have hodd_uncount : ¬oddSet.Countable := by
    intro hcount
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hcount
    have hgt : β < oddAbove (Order.succ β) :=
      lt_of_lt_of_le (Order.lt_succ β) (le_oddAbove _)
    exact hgt.not_ge (hβ (isOdd_oddAbove (Order.succ β)))
  let g : OmegaOne → Set KhalimskyOmegaOne := fun α ↦ ({ofOrd α} : Set KhalimskyOmegaOne)
  let S : Set (Set KhalimskyOmegaOne) := g '' oddSet
  have hSopen : ∀ s ∈ S, IsOpen s ∧ s.Nonempty := by
    rintro _ ⟨α, hα, rfl⟩
    exact ⟨isOpen_singleton_of_isOdd hα, ⟨ofOrd α, rfl⟩⟩
  have hSdisj : S.PairwiseDisjoint id := by
    rintro _ ⟨α, _, rfl⟩ _ ⟨β, _, rfl⟩ hne
    exact Set.disjoint_singleton.mpr fun h ↦ hne (congrArg singleton h)
  have hScount := hccc S hSopen hSdisj
  have hinj : Injective g := fun _ _ h ↦ ofOrd_injective (singleton_injective h)
  exact hodd_uncount ((hScount.preimage hinj).mono fun α hα ↦ mem_image_of_mem g hα)

/-- `KhalimskyOmegaOne` does not have countable tightness: `top ∈ closure (range ofOrd)`, yet no
countable subset of `range ofOrd` has `top` in its closure. -/
theorem khalimskyOmegaOne_not_countablyTightSpace :
    ¬CountablyTightSpace KhalimskyOmegaOne := by
  intro ⟨hct⟩
  have htop_cl : top ∈ closure (range ofOrd) := by
    rw [mem_closure_iff]
    intro U hU htopU
    obtain ⟨α, hα⟩ := (isOpen_iff.mp hU).1 htopU
    exact ⟨ofOrd (Order.succ α), hα (Order.succ α) (Order.lt_succ α), mem_range_self _⟩
  obtain ⟨B, hBsub, hBcount, htopB⟩ := hct (range ofOrd) top htop_cl
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hBcount.preimage ofOrd_injective)
  let γ : OmegaOne := oddAbove (Order.succ β)
  let U : Set KhalimskyOmegaOne := insert top {x | ∃ α, x = ofOrd α ∧ γ ≤ α}
  have hUopen : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨fun _ ↦ ⟨γ, fun α hγα ↦ Or.inr ⟨α, rfl, hγα.le⟩⟩, fun α hαU hαeven ↦ ?_⟩
    rcases hαU with h | ⟨α', heq, hγα⟩
    · exact (ofOrd_ne_top α h).elim
    · obtain rfl := ofOrd_injective heq
      have hne_γ : α ≠ γ := fun h ↦ hαeven (h ▸ isOdd_oddAbove (Order.succ β))
      have hγ_lt : γ < α := lt_of_le_of_ne hγα hne_γ.symm
      refine ⟨Or.inr ⟨Order.succ α, rfl, hγα.trans (Order.le_succ α)⟩,
        fun δ hδ ↦ Or.inr ⟨δ, rfl, ?_⟩,
        fun _ ↦ ⟨γ, hγ_lt, fun θ hγθ _ ↦ Or.inr ⟨θ, rfl, hγθ.le⟩⟩⟩
      exact Order.le_of_lt_succ (hδ ▸ hγ_lt)
  obtain ⟨y, hyU, hyB⟩ := mem_closure_iff.mp htopB U hUopen (Or.inl rfl)
  obtain ⟨α, rfl⟩ := hBsub hyB
  rcases hyU with h | ⟨α', heq, hγα⟩
  · exact ofOrd_ne_top α h
  · obtain rfl := ofOrd_injective heq
    have hαβ : α ≤ β := hβ hyB
    have hβγ : β < γ := lt_of_lt_of_le (Order.lt_succ β) (le_oddAbove _)
    exact hβγ.not_ge (hγα.trans hαβ)

/-- `KhalimskyOmegaOne` has no countable dispersion set. -/
theorem khalimskyOmegaOne_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet KhalimskyOmegaOne := by
  intro ⟨D, hDcount, hDtd⟩
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hDcount.preimage ofOrd_injective)
  let γ : OmegaOne := evenAbove (Order.succ β)
  let γ₁ : OmegaOne := Order.succ γ
  have hγ_even : ¬isOdd γ := not_isOdd_evenAbove (Order.succ β)
  have hγ_notD : ofOrd γ ∉ D := fun h ↦
    (lt_of_lt_of_le (Order.lt_succ β) (le_evenAbove _)).not_ge (hβ h)
  have hγ₁_notD : ofOrd γ₁ ∉ D := fun h ↦
    ((lt_of_lt_of_le (Order.lt_succ β) (le_evenAbove _)).trans (Order.lt_succ γ)).not_ge (hβ h)
  have hpair_conn : IsPreconnected ({ofOrd γ, ofOrd γ₁} : Set KhalimskyOmegaOne) := by
    intro U V hU hV _ ⟨x, hxP, hxU⟩ ⟨y, hyP, hyV⟩
    rcases hxP with rfl | rfl
    · have hγ₁U : ofOrd γ₁ ∈ U := ((isOpen_iff.mp hU).2 γ hxU hγ_even).1
      rcases hyP with rfl | rfl
      · exact ⟨ofOrd γ, Or.inl rfl, hxU, hyV⟩
      · exact ⟨ofOrd γ₁, Or.inr rfl, hγ₁U, hyV⟩
    · rcases hyP with rfl | rfl
      · have hγ₁V : ofOrd γ₁ ∈ V := ((isOpen_iff.mp hV).2 γ hyV hγ_even).1
        exact ⟨ofOrd γ₁, Or.inr rfl, hxU, hγ₁V⟩
      · exact ⟨ofOrd γ₁, Or.inr rfl, hxU, hyV⟩
  have hsub := hDtd {ofOrd γ, ofOrd γ₁}
    (by
      rintro x (rfl | rfl)
      · exact hγ_notD
      · exact hγ₁_notD) hpair_conn
  exact (Order.lt_succ γ).ne (ofOrd_injective (hsub (Or.inl rfl) (Or.inr rfl)))

/-- `KhalimskyOmegaOne` is not semiregular: `{ofOrd (Order.succ ⊥)}` is open, yet its closure
contains `ofOrd ⊥`, which lies in `interior (closure {ofOrd (Order.succ ⊥)})`. -/
theorem khalimskyOmegaOne_not_semiregularSpace : ¬SemiregularSpace KhalimskyOmegaOne := by
  intro hsr
  let α₁ : OmegaOne := Order.succ (⊥ : OmegaOne)
  have hodd₁ : isOdd α₁ := (isOdd_succ_iff ⊥).mpr not_isOdd_bot
  have hopen₁ : IsOpen ({ofOrd α₁} : Set KhalimskyOmegaOne) := isOpen_singleton_of_isOdd hodd₁
  obtain ⟨W, hWreg, h1W, hWsub⟩ :=
    hsr.isTopologicalBasis.exists_subset_of_mem_open (mem_singleton (ofOrd α₁)) hopen₁
  have hWeq : W = {ofOrd α₁} := Subset.antisymm hWsub (singleton_subset_iff.mpr h1W)
  have hbot_cl : ofOrd ⊥ ∈ closure W := by
    rw [mem_closure_iff]
    intro V hV hbotV
    exact ⟨ofOrd α₁, ((isOpen_iff.mp hV).2 ⊥ hbotV not_isOdd_bot).1, h1W⟩
  let V : Set KhalimskyOmegaOne := {ofOrd ⊥, ofOrd α₁}
  have hVopen : IsOpen V := by
    rw [isOpen_iff]
    refine ⟨fun h ↦ (by rcases h with h | h <;> exact (ofOrd_ne_top _ h.symm).elim),
      fun α hαV hαeven ↦ ?_⟩
    rcases hαV with h | h
    · obtain rfl := ofOrd_injective h
      exact ⟨Or.inr rfl, fun β hβ ↦ (Order.succ_ne_bot β hβ.symm).elim,
        fun hlim ↦ (hlim.ne_bot rfl).elim⟩
    · obtain rfl := ofOrd_injective h
      exact (hαeven hodd₁).elim
  have hVsub : V ⊆ closure W := by
    rintro x (rfl | rfl)
    · exact hbot_cl
    · exact subset_closure h1W
  have hbot_int : ofOrd ⊥ ∈ interior (closure W) := interior_maximal hVsub hVopen (Or.inl rfl)
  change interior (closure W) = W at hWreg
  rw [hWreg, hWeq, mem_singleton_iff] at hbot_int
  exact (Order.lt_succ (⊥ : OmegaOne)).ne (ofOrd_injective hbot_int)

end KhalimskyOmegaOneClosures

/-! ### 21. `countable-box-product-reals` -/

section BoxRealPowerClosures

open BoxRealPower

/-- `BoxRealPower.Space` does not have countable tightness: `0 ∈ closure positiveSequences`, yet
no countable subset of `positiveSequences` has `0` in its closure. -/
theorem boxRealPower_not_countablyTightSpace : ¬CountablyTightSpace BoxRealPower.Space := by
  intro ⟨hct⟩
  let z0 : BoxRealPower.Space := ⟨fun _ ↦ 0⟩
  have hz0_cl : z0 ∈ closure positiveSequences := by
    rw [mem_closure_iff]
    intro W hW hz0W
    obtain ⟨b, hz0b, hbW⟩ := exists_block_mem hW hz0W
    refine ⟨⟨fun n ↦ b.upper n / 2⟩, hbW (b.open_subset_closed ?_), fun n ↦ ?_⟩
    · intro n
      have hl : b.lower n < 0 := (hz0b n).1
      have hu : 0 < b.upper n := (hz0b n).2
      exact ⟨by linarith, by linarith⟩
    · have hu : 0 < b.upper n := (hz0b n).2
      exact half_pos hu
  obtain ⟨B, hBsub, hBcount, hz0B⟩ := hct positiveSequences z0 hz0_cl
  rcases B.eq_empty_or_nonempty with rfl | hBne
  · rw [closure_empty] at hz0B; exact hz0B
  · obtain ⟨b, rfl⟩ := hBcount.exists_eq_range hBne
    let U : ℕ → Set ℝ := fun n ↦ Ioo (-(b n).coord n) ((b n).coord n)
    have hUopen : IsOpen (box U) := isOpen_box fun _ ↦ isOpen_Ioo
    have hz0U : z0 ∈ box U := fun n ↦ by
      have hpos : 0 < (b n).coord n := hBsub (mem_range_self n) n
      exact ⟨by linarith, hpos⟩
    obtain ⟨_, hyU, n, rfl⟩ := mem_closure_iff.mp hz0B (box U) hUopen hz0U
    exact (hyU n).2.ne rfl

end BoxRealPowerClosures

/-! ### 22. `coded-cylinder-space` -/

section CodedCylinderSpaceClosures

open CodedCylinderSpace

/-- Every open neighbourhood of `root` in `CodedCylinderSpace.Point` is dense. -/
private theorem codedCylinderSpace_root_meets {U V : Set CodedCylinderSpace.Point}
    (hu : IsOpen U) (hr : root ∈ U) (hv : IsOpen V) (hne : V.Nonempty) :
    (U ∩ V).Nonempty := by
  obtain ⟨x, hx⟩ := hne
  let p : Paths := fun i ↦ if h : i < x.depth then x.bits ⟨i, h⟩ else false
  have hpx : p ∈ supp x := ⟨fun i ↦ by simp [p], Or.inr (Or.inl (by
    have h : x.depth ≤ pos x := Nat.left_le_pair _ _
    simp only [not_lt.mpr h, ↓reduceDIte, p]))⟩
  have hpr : p ∈ supp root := ⟨fun i ↦ Fin.elim0 i, Or.inl rfl⟩
  obtain ⟨m, hm⟩ := deep_in_nhds hpr (hu.mem_nhds hr)
  obtain ⟨n, hn⟩ := deep_in_nhds hpx (hv.mem_nhds hx)
  let q : ℚ := min (height root) (height x) - 1
  obtain ⟨k, hk⟩ := (exists_surjective_nat (ℚ × ℚ × ℕ)).choose_spec (q, q, 0)
  let d : ℕ := Nat.pair k (max m n + 1)
  have hd_gt : max m n < d := Nat.lt_of_succ_le (Nat.right_le_pair _ _)
  have hlabel : label d = (q, q, 0) := by simpa [label, labels, d] using hk
  let y : CodedCylinderSpace.Point := word p d
  -- Since `d > m, n`, we only need `pos y ≥ x.depth`, which holds if `d ≥ x.depth`.
  -- Let's use `max (max m n) x.depth + 1`!
  let d' : ℕ := Nat.pair k (max (max m n) x.depth + 1)
  have hd'_gt : max (max m n) x.depth < d' := Nat.lt_of_succ_le (Nat.right_le_pair _ _)
  have hlabel' : label d' = (q, q, 0) := by simpa [label, labels, d'] using hk
  have hpos_ge : x.depth ≤ pos (word p d') :=
    (le_trans (le_max_right _ _) hd'_gt.le).trans (Nat.left_le_pair d' _)
  have hpy : p ∈ supp (word p d') :=
    ⟨fun _ ↦ rfl, Or.inr (Or.inl (by simp only [not_lt.mpr hpos_ge, ↓reduceDIte, p]))⟩
  have hht : height (word p d') = q := by simp only [height, word, hlabel']
  refine ⟨word p d',
    hm _ (lt_of_le_of_lt ((le_max_left m n).trans (le_max_left _ _)) hd'_gt) hpy
      (hht ▸ (sub_lt_self _ zero_lt_one).le.trans (min_le_left _ _)),
    hn _ (lt_of_le_of_lt ((le_max_right m n).trans (le_max_left _ _)) hd'_gt) hpy
      (hht ▸ (sub_lt_self _ zero_lt_one).le.trans (min_le_right _ _))⟩

/-- `CodedCylinderSpace.Point` is not semiregular: every open neighbourhood of `root` is dense. -/
theorem codedCylinderSpace_not_semiregularSpace : ¬SemiregularSpace CodedCylinderSpace.Point := by
  intro hsr
  let y : CodedCylinderSpace.Point := word (fun _ ↦ false) 1
  have hne : root ≠ y := fun h ↦ Nat.zero_ne_one (congrArg CodedCylinderSpace.Point.depth h)
  have hopen : IsOpen ({y}ᶜ : Set CodedCylinderSpace.Point) := isClosed_singleton.isOpen_compl
  obtain ⟨W, hWreg, hrW, hWsub⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open hne hopen
  have hWopen : IsOpen W := hsr.isTopologicalBasis.isOpen hWreg
  have hcl : closure W = Set.univ :=
    eq_univ_of_forall fun z ↦ mem_closure_iff.mpr fun V hV hzV ↦ by
      obtain ⟨w, hwW, hwV⟩ := codedCylinderSpace_root_meets hWopen hrW hV ⟨z, hzV⟩
      exact ⟨w, hwV, hwW⟩
  change interior (closure W) = W at hWreg
  rw [hcl, interior_univ] at hWreg
  exact hWsub (hWreg ▸ mem_univ y) rfl

/-- `CodedCylinderSpace.Point` is not biconnected: the non-root words supported at the constant
`false` path and its complement form a partition into two nontrivial connected sets. -/
theorem codedCylinderSpace_not_biconnectedSpace : ¬BiconnectedSpace CodedCylinderSpace.Point := by
  intro hbi
  let p0 : Paths := fun _ ↦ false
  let p1 : Paths := fun _ ↦ true
  let A : Set CodedCylinderSpace.Point := {x | x ≠ root ∧ p0 ∈ supp x}
  let B : Set CodedCylinderSpace.Point := Aᶜ
  have hp0_supp (d : ℕ) : p0 ∈ supp (word p0 d) := ⟨fun _ ↦ rfl, Or.inr (Or.inl rfl)⟩
  have hAconn : IsPreconnected A := by
    intro U V hU hV _ ⟨x, hxA, hxU⟩ ⟨y, hyA, hyV⟩
    obtain ⟨m, hm⟩ := deep_in_nhds hxA.2 (hU.mem_nhds hxU)
    obtain ⟨n, hn⟩ := deep_in_nhds hyA.2 (hV.mem_nhds hyV)
    let q : ℚ := min (height x) (height y) - 1
    obtain ⟨k, hk⟩ := (exists_surjective_nat (ℚ × ℚ × ℕ)).choose_spec (q, q, 0)
    let d : ℕ := Nat.pair k (max m n + 1)
    have hd_gt : max m n < d := Nat.lt_of_succ_le (Nat.right_le_pair _ _)
    have hlabel : label d = (q, q, 0) := by simpa [label, labels, d] using hk
    have hht : height (word p0 d) = q := by simp [height, word, hlabel]
    refine ⟨word p0 d, ⟨fun h ↦ by
      have := congrArg CodedCylinderSpace.Point.depth h
      simp only [word, root] at this; omega, hp0_supp d⟩,
      hm _ (lt_of_le_of_lt (le_max_left m n) hd_gt) (hp0_supp d)
        (hht ▸ (sub_lt_self _ zero_lt_one).le.trans (min_le_left _ _)),
      hn _ (lt_of_le_of_lt (le_max_right m n) hd_gt) (hp0_supp d)
        (hht ▸ (sub_lt_self _ zero_lt_one).le.trans (min_le_right _ _))⟩
  have hBconn : IsPreconnected B := by
    intro U V hU hV hcov ⟨x, hxB, hxU⟩ ⟨y, hyB, hyV⟩
    have hmeet_root (W₁ W₂ : Set CodedCylinderSpace.Point) (hW₁ : IsOpen W₁) (hW₂ : IsOpen W₂)
        (hrW₁ : root ∈ W₁) (z : CodedCylinderSpace.Point) (hzB : z ∈ B) (hzW₂ : z ∈ W₂) :
        (B ∩ (W₁ ∩ W₂)).Nonempty := by
      by_cases hzr : z = root
      · exact ⟨root, fun h ↦ h.1 rfl, hrW₁, hzr ▸ hzW₂⟩
      · have hp0not : p0 ∉ supp z := fun h ↦ hzB ⟨hzr, h⟩
        let p : Paths := fun i ↦ if h : i < z.depth then z.bits ⟨i, h⟩ else false
        have hpz : p ∈ supp z := ⟨fun i ↦ by simp [p], Or.inr (Or.inl (by
          have h : z.depth ≤ pos z := Nat.left_le_pair _ _
          simp only [not_lt.mpr h, ↓reduceDIte, p]))⟩
        have hpne : p ≠ p0 := fun h ↦ hp0not (h ▸ hpz)
        have hdiff : ∃ i < z.depth, p i ≠ p0 i := by
          by_contra hall
          push Not at hall
          apply hpne; funext i
          by_cases hi : i < z.depth
          · exact hall i hi
          · simp only [hi, ↓reduceDIte, p, p0]
        obtain ⟨i₀, hi₀, hpi₀⟩ := hdiff
        obtain ⟨m, hm⟩ := deep_in_nhds (show p ∈ supp root from ⟨fun i ↦ Fin.elim0 i, Or.inl rfl⟩)
          (hW₁.mem_nhds hrW₁)
        obtain ⟨n, hn⟩ := deep_in_nhds hpz (hW₂.mem_nhds hzW₂)
        let q : ℚ := min (height root) (height z) - 1
        obtain ⟨k, hk⟩ := (exists_surjective_nat (ℚ × ℚ × ℕ)).choose_spec (q, q, 0)
        let d : ℕ := Nat.pair k (max (max m n) z.depth + 1)
        have hd_gt : max (max m n) z.depth < d := Nat.lt_of_succ_le (Nat.right_le_pair _ _)
        have hlabel : label d = (q, q, 0) := by simpa [label, labels, d] using hk
        have hpos_ge : z.depth ≤ pos (word p d) :=
          (le_trans (le_max_right _ _) hd_gt.le).trans (Nat.left_le_pair d _)
        have hpw : p ∈ supp (word p d) :=
          ⟨fun _ ↦ rfl, Or.inr (Or.inl (by simp only [not_lt.mpr hpos_ge, ↓reduceDIte, p]))⟩
        have hht : height (word p d) = q := by simp only [height, word, hlabel]
        refine ⟨word p d, fun hA ↦ ?_,
          hm _ (lt_of_le_of_lt ((le_max_left m n).trans (le_max_left _ _)) hd_gt) hpw
            (hht ▸ (sub_lt_self _ zero_lt_one).le.trans (min_le_left _ _)),
          hn _ (lt_of_le_of_lt ((le_max_right m n).trans (le_max_left _ _)) hd_gt) hpw
            (hht ▸ (sub_lt_self _ zero_lt_one).le.trans (min_le_right _ _))⟩
        have hi₀d : i₀ < d := hi₀.trans (lt_of_le_of_lt (le_max_right _ _) hd_gt)
        exact hpi₀ (hA.2.1 ⟨i₀, hi₀d⟩).symm
    rcases hcov (show root ∈ B from fun h ↦ h.1 rfl) with hrU | hrV
    · exact hmeet_root U V hU hV hrU y hyB hyV
    · obtain ⟨w, hwB, hwV, hwU⟩ := hmeet_root V U hV hU hrV x hxB hxU
      exact ⟨w, hwB, hwU, hwV⟩
  rcases hbi.partition_subsingleton A B hAconn hBconn disjoint_compl_right
      (union_compl_self A) with hAsub | hBsub
  · have h := hAsub
      (show word p0 1 ∈ A from
        ⟨fun h ↦ Nat.one_ne_zero (congrArg CodedCylinderSpace.Point.depth h), hp0_supp 1⟩)
      (show word p0 2 ∈ A from ⟨fun h ↦ by
        have := congrArg CodedCylinderSpace.Point.depth h; simp [word, root] at this, hp0_supp 2⟩)
    have := congrArg CodedCylinderSpace.Point.depth h
    simp only [word, Fin.val_eq_zero, OfNat.one_ne_ofNat] at this
  · have h := hBsub
      (show root ∈ B from fun h ↦ h.1 rfl)
      (show word p1 1 ∈ B from fun h ↦ Bool.false_ne_true (h.2.1 ⟨0, Nat.zero_lt_one⟩))
    exact Nat.zero_ne_one (congrArg CodedCylinderSpace.Point.depth h)

/-- `CodedCylinderSpace.Point` is not countably paracompact: every open neighbourhood of `root`
meets every nonempty open set, so any locally finite open cover has only finitely many nonempty
sets, contradicting non-compactness. -/
theorem codedCylinderSpace_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace CodedCylinderSpace.Point := by
  intro hcp
  let U : ℕ → Set CodedCylinderSpace.Point := fun n ↦ basic ⊤ (n : ℚ) ∅
  have hUopen (n : ℕ) : IsOpen (U n) := open_basic ⊤ (n : ℚ) ∅
  have hUuniv : ⋃₀ range U = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨n, hn⟩ := exists_nat_gt (height x)
    exact ⟨U n, mem_range_self n, subset_univ _, hn, by simp⟩
  obtain ⟨V, hVopen, hVuniv, hVlf, hVref⟩ := hcp.locallyFinite_refinement (range U)
    (countable_range U) (by rintro _ ⟨n, rfl⟩; exact hUopen n) hUuniv
  obtain ⟨W, hWnhd, hWfin⟩ := hVlf root
  obtain ⟨W₀, hW₀W, hW₀open, hrW₀⟩ := mem_nhds_iff.mp hWnhd
  have hne_fin : {v : V | (v : Set CodedCylinderSpace.Point).Nonempty}.Finite := by
    refine hWfin.subset fun v hv ↦ ?_
    obtain ⟨x, hxW₀, hxv⟩ :=
      codedCylinderSpace_root_meets hW₀open hrW₀ (hVopen v.val v.property) hv
    exact ⟨x, hxv, hW₀W hxW₀⟩
  have hbound (v : V) : ∃ n : ℕ, (v : Set CodedCylinderSpace.Point) ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hVref v.val v.property
    exact ⟨n, hsub⟩
  choose bound hbound using hbound
  obtain ⟨N, hN⟩ := (hne_fin.image bound).bddAbove
  obtain ⟨k, hk⟩ := (exists_surjective_nat (ℚ × ℚ × ℕ)).choose_spec ((N : ℚ), (N : ℚ), 0)
  let d : ℕ := Nat.pair k 0
  let x : CodedCylinderSpace.Point := word (fun _ ↦ false) d
  have hht : height x = (N : ℚ) := by simp only [height, label, labels, word, Nat.unpair_pair, hk,
      x, d]
  have hxV : x ∈ ⋃₀ V := hVuniv ▸ mem_univ x
  obtain ⟨v, hvV, hxv⟩ := hxV
  have hle : bound ⟨v, hvV⟩ ≤ N := hN ⟨⟨v, hvV⟩, ⟨x, hxv⟩, rfl⟩
  have hlt : height x < (bound ⟨v, hvV⟩ : ℚ) := (hbound ⟨v, hvV⟩ hxv).2.1
  rw [hht] at hlt
  exact (Nat.cast_le.mpr hle).not_gt hlt

end CodedCylinderSpaceClosures

/-! ### 23. `bell-ladder-bounded-space` -/

section BellLadderClosures

open BellLadder

/-- `BellLadder.BoundedSpace` has cardinality `𝔠`. -/
theorem bellLadder_card_eq_continuum : Cardinal.mk BoundedSpace = Cardinal.continuum := by
  have hupper : Cardinal.mk BoundedSpace ≤ Cardinal.continuum := by
    have hlevel (y : BoundedSpace) : ∃ a : Level, ¬active y.val a := by
      obtain ⟨a, ha⟩ := y.property.2
      exact ⟨a, fun ⟨s, hs⟩ ↦ ha a le_rfl s hs⟩
    let minLev (y : BoundedSpace) : Level := wellFounded_lt.min {a | ¬active y.val a} (hlevel y)
    let f : BoundedSpace → (D → Bool) × Level := fun y ↦ (projection y.val, minLev y)
    have hfinj : Injective f := by
      intro y z hyz
      have hproj : projection y.val = projection z.val := (Prod.mk.inj hyz).1
      have hmin : minLev y = minLev z := (Prod.mk.inj hyz).2
      apply Subtype.ext
      funext i
      cases i with
      | inl d => exact congrFun hproj d
      | inr p =>
        obtain ⟨b, s⟩ := p
        by_cases hlt : b < minLev y
        · have hy_act : active y.val b := by
            by_contra hnot
            exact wellFounded_lt.not_lt_min {a | ¬active y.val a} hnot hlt
          have hz_act : active z.val b := by
            by_contra hnot
            have hlt' : b < minLev z := hmin ▸ hlt
            exact wellFounded_lt.not_lt_min {a | ¬active z.val a} hnot hlt'
          apply Bool.eq_iff_iff.mpr
          change positive y.val b s ↔ positive z.val b s
          exact ⟨fun hp ↦ positive_of_lower_pattern z.property.1 le_rfl hz_act.choose_spec
              (hproj ▸ agreesPattern_of_positive y.property.1 hp),
            fun hp ↦ positive_of_lower_pattern y.property.1 le_rfl hy_act.choose_spec
              (hproj.symm ▸ agreesPattern_of_positive z.property.1 hp)⟩
        · have hge : minLev y ≤ b := not_lt.mp hlt
          have hge' : minLev z ≤ b := hmin ▸ hge
          have hy_not : ¬active y.val b := fun hact ↦
            wellFounded_lt.min_mem {a | ¬active y.val a} (hlevel y)
              (active_of_le y.property.1 hge hact)
          have hz_not : ¬active z.val b := fun hact ↦
            wellFounded_lt.min_mem {a | ¬active z.val a} (hlevel z)
              (active_of_le z.property.1 hge' hact)
          rw [Bool.eq_false_iff.mpr (fun hp ↦ hy_not ⟨s, hp⟩),
            Bool.eq_false_iff.mpr (fun hp ↦ hz_not ⟨s, hp⟩)]
    have hcard_D : Cardinal.mk (D → Bool) = Cardinal.continuum := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_prod, Cardinal.mk_denumerable,
        Cardinal.lift_aleph0, Cardinal.aleph0_mul_aleph0]
      simp only [Cardinal.lift_id, Cardinal.two_power_aleph0]
    have hcard_L : Cardinal.mk Level = Cardinal.aleph 1 := by
      have h1 : Cardinal.lift.{1, 0} (Cardinal.mk Level) =
          Cardinal.lift.{0, 1} (Cardinal.mk (Iio (Ordinal.omega 1 : Ordinal.{0}))) :=
        Cardinal.lift_mk_eq'.mpr ⟨Ordinal.ToType.mk.symm.toEquiv⟩
      rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at h1
      exact Cardinal.lift_inj.mp h1
    calc
      Cardinal.mk BoundedSpace ≤ Cardinal.mk ((D → Bool) × Level) :=
        Cardinal.mk_le_of_injective hfinj
      _ = Cardinal.mk (D → Bool) * Cardinal.mk Level := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ = Cardinal.continuum * Cardinal.aleph 1 := by rw [hcard_D, hcard_L]
      _ ≤ Cardinal.continuum * Cardinal.continuum :=
        mul_le_mul_of_nonneg_left Cardinal.aleph_one_le_continuum bot_le
      _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  have hlower : Cardinal.continuum ≤ Cardinal.mk BoundedSpace := by
    have hsurj : Surjective (fun y : BoundedSpace ↦ projection y.val) := by
      have hKcomp : IsCompact K := isClosed_closure.isCompact
      have himg_cl : IsClosed (projection '' K) :=
        (hKcomp.image continuous_projection).isClosed
      have hdense : Dense (projection '' K) := by
        rw [dense_iff_inter_open]
        intro U hU ⟨g, hgU⟩
        obtain ⟨F, hF⟩ := exists_cylinder_subset (hU.mem_nhds hgU)
        let s : Finset D := F.filter fun d ↦ g d = false
        refine ⟨projection (BellLadder.graph s), hF fun d hd ↦ ?_,
          ⟨BellLadder.graph s, subset_closure (mem_range_self s), rfl⟩⟩
        change decide (d ∉ s) = g d
        cases hgd : g d
        · simp only [Finset.mem_filter, hd, hgd, and_self, not_true_eq_false, decide_false, s]
        · simp only [Finset.mem_filter, hgd, Bool.true_eq_false, and_false, not_false_eq_true,
            decide_true, s]
      have himg_univ : projection '' K = Set.univ := by
        rw [← himg_cl.closure_eq, hdense.closure_eq]
      intro g
      have hg : g ∈ projection '' K := himg_univ ▸ mem_univ g
      obtain ⟨y, hyK, rfl⟩ := hg
      exact ⟨⟨cut y zeroLevel, cut_mem_boundedSet hyK zeroLevel⟩, rfl⟩
    have hcard_D : Cardinal.mk (D → Bool) = Cardinal.continuum := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_prod, Cardinal.mk_denumerable,
        Cardinal.lift_aleph0, Cardinal.aleph0_mul_aleph0]
      simp only [Cardinal.lift_id, Cardinal.two_power_aleph0]
    exact hcard_D ▸ Cardinal.mk_le_of_surjective hsurj
  exact le_antisymm hupper hlower

private theorem bellLadder_ladder_pos (a : Level) (n : ℕ) : 0 < ladder a n := by
  rw [ladder, WellFounded.fix_eq]
  unfold ladderStep
  exact Nat.succ_pos _

/-- `BellLadder.BoundedSpace` is not weakly locally compact: `cut (graph ∅) zeroLevel` has no
compact neighbourhood. -/
theorem bellLadder_not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace BoundedSpace := by
  intro h
  let y0 : BoundedSpace :=
    ⟨cut (BellLadder.graph ∅) zeroLevel,
      cut_mem_boundedSet (subset_closure (mem_range_self ∅)) zeroLevel⟩
  obtain ⟨C, hCcomp, hCnhd⟩ := h.exists_compact_mem_nhds y0
  change C ∈ @nhds boundedSet _ y0 at hCnhd
  rw [nhds_subtype] at hCnhd
  obtain ⟨W, hWnhd, hWC⟩ := Filter.mem_comap.mp hCnhd
  obtain ⟨F, hF⟩ := exists_cylinder_subset hWnhd
  let C_cube : Set Cube := Subtype.val '' C
  have hC_closed : IsClosed C_cube := (hCcomp.image continuous_subtypeVal).isClosed
  have hsub_C : cylinder y0.val F ∩ K ⊆ C_cube := by
    have h1 : cylinder y0.val F ∩ boundedSet ⊆ C_cube := by
      rintro z ⟨hzF, hzB⟩
      exact ⟨⟨z, hzB⟩, hWC (hF hzF), rfl⟩
    have h2 : cylinder y0.val F ∩ K ⊆ closure (cylinder y0.val F ∩ boundedSet) := by
      rintro z ⟨hzF, hzK⟩
      rw [← closure_boundedSet] at hzK
      rw [mem_closure_iff] at hzK ⊢
      intro U hU hzU
      obtain ⟨w, ⟨hwU, hwF⟩, hwB⟩ := hzK (U ∩ cylinder y0.val F) (hU.inter (isOpen_cylinder _ _))
        ⟨hzU, hzF⟩
      exact ⟨w, hwU, hwF, hwB⟩
    exact h2.trans (hC_closed.closure_subset_iff.mpr h1)
  let N : ℕ := F.sup (fun i ↦ match i with
    | .inl d => d.1
    | .inr (_, t) => t.sup Prod.fst) + 1
  let s : Finset D := {(N, 0)}
  have hs_cyl : BellLadder.graph s ∈ cylinder y0.val F := by
    intro i hi
    cases i with
    | inl d =>
      have hlt : d.1 < N := Nat.lt_succ_of_le (Finset.le_sup (f := fun j : Index ↦ match j with
        | .inl p => p.1 | .inr (_, t) => t.sup Prod.fst) hi)
      have hne : d ≠ (N, 0) := fun h ↦ hlt.ne (congrArg Prod.fst h)
      simp only [BellLadder.graph, Finset.mem_singleton, hne, not_false_eq_true, decide_true, cut,
          Finset.notMem_empty, s, y0]
    | inr p =>
      obtain ⟨b, t⟩ := p
      have hnot_zero : ¬b < zeroLevel := by
        intro hlt
        have h0 : ordinalVal b < ordinalVal zeroLevel := Ordinal.ToType.mk.symm.lt_iff_lt.mpr hlt
        have hz : ordinalVal zeroLevel = 0 := by unfold zeroLevel ordinalVal; simp only [
            OrderIso.symm_apply_apply]
        rw [hz] at h0
        exact not_lt_bot h0
      have hy0b : y0.val (.inr (b, t)) = false := by
        simp only [cut, hnot_zero, ↓reduceIte, y0]
      rw [hy0b]
      apply Bool.eq_false_iff.mpr
      intro hpos
      have hag := (graph_positive s b t).mp hpos
      have hmem_dom : (N, 0) ∈ domainAt b := bellLadder_ladder_pos b N
      have hnot_t : (N, 0) ∉ t := fun ht ↦ by
        have h1 : N ≤ t.sup Prod.fst := Finset.le_sup (f := Prod.fst) ht
        have h2 : t.sup Prod.fst < N := Nat.lt_succ_of_le (Finset.le_sup (f := fun j : Index ↦
          match j with | .inl p => p.1 | .inr (_, u) => u.sup Prod.fst) hi)
        omega
      have heq := hag (N, 0) hmem_dom
      simp only [Finset.mem_singleton, not_true_eq_false, decide_false, hnot_t, not_false_eq_true,
          decide_true, Bool.false_eq_true, s] at heq
  have hs_in_C : BellLadder.graph s ∈ C_cube := hsub_C ⟨hs_cyl, subset_closure (mem_range_self s)⟩
  obtain ⟨z, _, hz⟩ := hs_in_C
  obtain ⟨a, ha⟩ := z.property.2
  rw [hz] at ha
  classical
  let s_a : Finset D := s.filter (· ∈ domainAt a)
  exact ha a le_rfl s_a ((graph_positive s a s_a).mpr fun d hd ↦ by
    simp only [decide_not, Finset.mem_filter, hd, and_true, s_a])

/-- `BellLadder.BoundedSpace` is not perfectly normal: the closed set of limit cuts over
`graph ∅` is not a `G_δ` set. -/
theorem bellLadder_not_perfectlyNormalSpace : ¬PerfectlyNormalSpace BoundedSpace := by
  intro hpn
  have hgK : BellLadder.graph ∅ ∈ K := subset_closure (mem_range_self ∅)
  let c : Level → BoundedSpace := fun a ↦ ⟨cut (BellLadder.graph ∅) a, cut_mem_boundedSet hgK a⟩
  let Lim : Set BoundedSpace := {x | ∃ a : Level, Order.IsSuccLimit (ordinalVal a) ∧ x = c a}
  have hg_out : BellLadder.graph ∅ ∉ boundedSet := by
    rintro ⟨_, a, ha⟩
    exact ha a le_rfl ∅ ((graph_positive ∅ a ∅).mpr fun _ _ ↦ rfl)
  have hzero_val : ordinalVal zeroLevel = 0 := by unfold zeroLevel ordinalVal; simp only [
      OrderIso.symm_apply_apply]
  have hLim_closed : IsClosed Lim := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    by_cases hproj : projection x.val = projection (BellLadder.graph ∅)
    · obtain ⟨a, ha⟩ := eq_cut_of_same_projection hgK hg_out x.property hproj
      have hx_eq : x = c a := Subtype.ext ha
      subst hx_eq
      have hnotlim : ¬Order.IsSuccLimit (ordinalVal a) := fun hlim ↦ hx ⟨a, hlim, rfl⟩
      by_cases ha0 : ordinalVal a = 0
      · have hopen : IsOpen {z : BoundedSpace | z.val (.inr (zeroLevel, ∅)) = false} := by
          change IsOpen ((fun z : BoundedSpace ↦ z.val (.inr (zeroLevel, ∅))) ⁻¹' {false})
          exact (isOpen_discrete _).preimage
            ((continuous_apply (Sum.inr (zeroLevel, ∅) : Index)).comp continuous_subtypeVal)
        have hmem : c a ∈ {z : BoundedSpace | z.val (.inr (zeroLevel, ∅)) = false} := by
          have hnotlt : ¬zeroLevel < a := by
            intro hlt
            have h1 : ordinalVal zeroLevel < ordinalVal a :=
              Ordinal.ToType.mk.symm.lt_iff_lt.mpr hlt
            rw [hzero_val, ha0] at h1
            exact lt_irrefl 0 h1
          change cut (BellLadder.graph ∅) a (.inr (zeroLevel, ∅)) = false
          simp only [cut, hnotlt, ↓reduceIte]
        refine mem_of_superset (hopen.mem_nhds hmem) ?_
        rintro _ hzf ⟨b, hblim, rfl⟩
        have hpos : zeroLevel < b := by
          apply Ordinal.ToType.mk.symm.lt_iff_lt.mp
          change ordinalVal zeroLevel < ordinalVal b
          rw [hzero_val]
          exact bot_lt_iff_ne_bot.mpr hblim.ne_bot
        have htrue : (c b).val (.inr (zeroLevel, ∅)) = true := by
          simp only [c, cut, ite_eq_left hpos]
          exact (graph_positive ∅ zeroLevel ∅).mpr fun _ _ ↦ rfl
        exact Bool.false_ne_true (hzf.symm.trans htrue)
      · have hsucc_ex : ∃ β : Ordinal.{0}, ordinalVal a = Order.succ β := by
          by_contra hnosucc
          push Not at hnosucc
          apply hnotlim
          rw [Order.isSuccLimit_iff]
          refine ⟨by rwa [isMin_iff_eq_bot], fun β hβ ↦ hnosucc β ?_⟩
          refine le_antisymm ?_ (Order.succ_le_of_lt hβ.lt)
          by_contra hlt
          exact hβ.2 (Order.lt_succ β) (not_le.mp hlt)
        obtain ⟨β, hβ⟩ := hsucc_ex
        have hβlt : β < Ordinal.omega 1 :=
          (Order.lt_succ β).trans_le (hβ.symm.le.trans a.toOrd.property.le)
        let b : Level := Ordinal.ToType.mk ⟨β, hβlt⟩
        have hba : b < a := by
          apply Ordinal.ToType.mk.symm.lt_iff_lt.mp
          change ordinalVal b < ordinalVal a
          have hbval : ordinalVal b = β := by unfold b ordinalVal; simp only [
              OrderIso.symm_apply_apply]
          rw [hbval, hβ]; exact Order.lt_succ β
        let U : Set BoundedSpace :=
          {z | z.val (.inr (b, ∅)) = true ∧ z.val (.inr (a, ∅)) = false}
        have hUopen : IsOpen U := by
          have h1 : IsOpen {z : BoundedSpace | z.val (.inr (b, ∅)) = true} := by
            change IsOpen ((fun z : BoundedSpace ↦ z.val (.inr (b, ∅))) ⁻¹' {true})
            exact (isOpen_discrete _).preimage
              ((continuous_apply (Sum.inr (b, ∅) : Index)).comp continuous_subtypeVal)
          have h2 : IsOpen {z : BoundedSpace | z.val (.inr (a, ∅)) = false} := by
            change IsOpen ((fun z : BoundedSpace ↦ z.val (.inr (a, ∅))) ⁻¹' {false})
            exact (isOpen_discrete _).preimage
              ((continuous_apply (Sum.inr (a, ∅) : Index)).comp continuous_subtypeVal)
          exact h1.inter h2
        have hmem : c a ∈ U := by
          refine ⟨?_, by simp only [cut, lt_self_iff_false, ↓reduceIte, c]⟩
          simp only [c, cut, ite_eq_left hba]
          exact (graph_positive ∅ b ∅).mpr fun _ _ ↦ rfl
        refine mem_of_superset (hUopen.mem_nhds hmem) ?_
        rintro _ ⟨hbt, haf⟩ ⟨d, hdlim, rfl⟩
        have hbd : b < d := by
          by_contra hnot
          simp only [cut, hnot, ↓reduceIte, Bool.false_eq_true, c] at hbt
        have hda : d ≤ a := by
          by_contra hnot
          have had : a < d := not_le.mp hnot
          have htr : (c d).val (.inr (a, ∅)) = true := by
            simp only [c, cut, ite_eq_left had]
            exact (graph_positive ∅ a ∅).mpr fun _ _ ↦ rfl
          exact Bool.false_ne_true (haf.symm.trans htr)
        have hbval : ordinalVal b = β := by unfold b ordinalVal; simp only [
            OrderIso.symm_apply_apply]
        have hord_lt : β < ordinalVal d :=
          hbval ▸ Ordinal.ToType.mk.symm.lt_iff_lt.mpr hbd
        have hord_le : ordinalVal d ≤ Order.succ β :=
          hβ ▸ Ordinal.ToType.mk.symm.le_iff_le.mpr hda
        have hord_eq : ordinalVal d = Order.succ β :=
          le_antisymm hord_le (Order.succ_le_of_lt hord_lt)
        exact Order.not_isSuccLimit_succ β (hord_eq ▸ hdlim)
    · let U : Set BoundedSpace := {z | projection z.val ≠ projection (BellLadder.graph ∅)}
      have hUopen : IsOpen U :=
        isClosed_singleton.isOpen_compl.preimage (continuous_projection.comp continuous_subtypeVal)
      refine mem_of_superset (hUopen.mem_nhds hproj) ?_
      rintro _ hne ⟨a, _, rfl⟩
      exact hne rfl
  have hgd : IsGδ Lim := hLim_closed.isGδ
  rw [isGδ_iff_eq_iInter_nat] at hgd
  obtain ⟨U, hUopen, hUeq⟩ := hgd
  have hbdd (n : ℕ) : ∃ β : Level, ∀ a : Level, β < a → c a ∈ U n := by
    by_contra hall
    push Not at hall
    choose f hf_gt hf_not using hall
    let seq : ℕ → Level := fun k ↦ Nat.rec zeroLevel (fun _ b ↦ f b) k
    have hstrict : StrictMono seq := strictMono_nat_of_lt_succ fun k ↦ hf_gt (seq k)
    have hmono : Monotone seq := hstrict.monotone
    let limLev : Level := supLevel seq
    have hlim_val : ordinalVal limLev = ⨆ k, ordinalVal (seq k) := by
      unfold limLev supLevel ordinalVal; simp only [OrderIso.symm_apply_apply]
    have hlim_ord : Order.IsSuccLimit (ordinalVal limLev) := by
      rw [Order.isSuccLimit_iff]
      refine ⟨?_, fun α hα ↦ ?_⟩
      · rw [isMin_iff_eq_bot]
        intro h0
        have h1 : ordinalVal (seq 0) < ordinalVal (seq 1) :=
          Ordinal.ToType.mk.symm.lt_iff_lt.mpr (hstrict Nat.zero_lt_one)
        have h2 : ordinalVal (seq 1) ≤ ordinalVal limLev :=
          Ordinal.ToType.mk.symm.le_iff_le.mpr (le_supLevel seq 1)
        rw [h0] at h2
        exact not_lt_bot (lt_of_lt_of_le (lt_of_le_of_lt (bot_le) h1) h2)
      · have hlt : α < ordinalVal limLev := hα.lt
        obtain ⟨k, hk⟩ : ∃ k, α < ordinalVal (seq k) := by
          by_contra! hall'
          have hle : ordinalVal limLev ≤ α := hlim_val ▸ ciSup_le hall'
          exact hlt.not_ge hle
        have hlt2 : ordinalVal (seq k) < ordinalVal limLev :=
          lt_of_lt_of_le (Ordinal.ToType.mk.symm.lt_iff_lt.mpr (hstrict (Nat.lt_succ_self k)))
            (Ordinal.ToType.mk.symm.le_iff_le.mpr (le_supLevel seq (k + 1)))
        exact hα.2 hk hlt2
    have hmem_Un : c limLev ∈ U n := by
      have : c limLev ∈ Lim := ⟨limLev, hlim_ord, rfl⟩
      rw [hUeq] at this
      exact mem_iInter.mp this n
    have htend : Tendsto (fun k ↦ c (seq k)) atTop (𝓝 (c limLev)) :=
      tendsto_subtype_rng.mpr (tendsto_cut (BellLadder.graph ∅) hmono)
    obtain ⟨k, hk⟩ := (htend.eventually ((hUopen n).mem_nhds hmem_Un)).exists_forall_of_atTop
    exact hf_not (seq k) (hk (k + 1) (Nat.le_succ k))
  choose β hβ using hbdd
  let γ : Level := nextLevel (supLevel β)
  have hγ_in : c γ ∈ Lim := by
    rw [hUeq]
    refine mem_iInter.mpr fun n ↦ hβ n γ (lt_of_le_of_lt (le_supLevel β n) (lt_nextLevel _))
  obtain ⟨a, halim, hca⟩ := hγ_in
  have hγa : γ = a := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : (c γ).val (.inr (γ, ∅)) = false := by simp only [cut, lt_self_iff_false,
        ↓reduceIte, c]
      have h2 : (c a).val (.inr (γ, ∅)) = true := by
        simp only [c, cut, ite_eq_left hlt]
        exact (graph_positive ∅ γ ∅).mpr fun _ _ ↦ rfl
      exact Bool.false_ne_true
        (h1.symm.trans ((congrArg (fun z : BoundedSpace ↦ z.val (.inr (γ, ∅))) hca).trans h2))
    · have h1 : (c a).val (.inr (a, ∅)) = false := by simp only [cut, lt_self_iff_false,
        ↓reduceIte, c]
      have h2 : (c γ).val (.inr (a, ∅)) = true := by
        simp only [c, cut, ite_eq_left hgt]
        exact (graph_positive ∅ a ∅).mpr fun _ _ ↦ rfl
      exact Bool.false_ne_true
        (h1.symm.trans ((congrArg (fun z : BoundedSpace ↦ z.val (.inr (a, ∅))) hca.symm).trans h2))
  subst hγa
  have hγ_ord : ordinalVal γ = Order.succ (ordinalVal (supLevel β)) := by
    unfold γ nextLevel ordinalVal; simp only [Order.succ_eq_add_one, OrderIso.symm_apply_apply]
  exact Order.not_isSuccLimit_succ (ordinalVal (supLevel β)) (hγ_ord ▸ halim)

end BellLadderClosures

end ConcreteSpacesPart2

end TopologyByExample.MediumCluster10
