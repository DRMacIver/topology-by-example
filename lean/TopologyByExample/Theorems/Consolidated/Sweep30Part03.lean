/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Sweep30Part03`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Sweep30F1Toolkit.lean
section _Consolidated_001

/-!
# General transfer lemmas for Polish-space open rows (SWEEP30 worker F1)

Transfer, obstruction, and union lemmas for sums, products, sigma types, closed-point wedges,
uniform cones, and linear orderability, used across the Polish-space open-row witnesses of worker
F1. Several basic sum/product transfer lemmas duplicate helper lemmas from pull request #358
(same contributor). All arguments are short and standard; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Sweep30F1Toolkit

open TopologyByExample TopologyByExample.PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Basic logical implications -/

/-- A space that is not preconnected does not have the fixed-point property. -/
theorem not_fpp_of_not_preconnected (h : ¬PreconnectedSpace X) : ¬FixedPointProperty X := by
  intro hf
  refine h ⟨fun U V hUo hVo hcov ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ ?_⟩
  by_contra hdisj
  have hUV : Disjoint U V := Set.disjoint_iff_inter_eq_empty.2
    (eq_empty_iff_forall_notMem.2 fun z hz ↦ hdisj ⟨z, mem_univ z, hz⟩)
  classical
  let f : X → X := fun z ↦ if z ∈ U then y else x
  have hfcont : Continuous f := by
    refine continuous_def.2 fun s _ ↦ ?_
    have heq : f ⁻¹' s = (if y ∈ s then U else ∅) ∪ (if x ∈ s then V else ∅) := by
      ext z
      have hzcov : z ∈ U ∨ z ∈ V := hcov (mem_univ z)
      by_cases hzU : z ∈ U
      · have hzV : z ∉ V := fun hv ↦ hUV.le_bot ⟨hzU, hv⟩
        simp only [mem_preimage, hzU, ↓reduceIte, mem_union, mem_ite_empty_right, and_true, hzV,
            and_false, or_false, f]
      · have hzV : z ∈ V := hzcov.resolve_left hzU
        simp only [mem_preimage, hzU, ↓reduceIte, mem_union, mem_ite_empty_right, and_false, hzV,
            and_true, false_or, f]
    rw [heq]
    refine IsOpen.union ?_ ?_ <;> split_ifs <;> simp [hUo, hVo]
  obtain ⟨z, hz⟩ := hf.out f hfcont
  by_cases hzU : z ∈ U
  · have hzy : y = z := by simpa [f, hzU] using hz
    exact hUV.le_bot ⟨hzU, hzy ▸ hyV⟩
  · have hzx : x = z := by simpa [f, hzU] using hz
    exact hzU (hzx ▸ hxU)

/-- A space that is not preconnected is not contractible. -/
theorem not_contractible_of_not_preconnected (h : ¬PreconnectedSpace X) : ¬ContractibleSpace X :=
  fun _ ↦ h (have := contractible_pathPreconnected (X := X); inferInstance)

/-- A space that is not homogeneous is not bihomogeneous. -/
theorem not_bihomogeneous_of_not_homogeneous (h : ¬HomogeneousSpace X) : ¬BihomogeneousSpace X :=
  fun _ ↦ h bihomogeneous_homogeneous

/-- A nonempty nowhere locally compact space is not locally compact. -/
theorem not_locallyCompact_of_nowhereLocallyCompact [Nonempty X] [NowhereLocallyCompactSpace X] :
    ¬LocallyCompactSpace X := fun _ ↦
  (locallyCompact_nowhereLocallyCompact_isEmpty (X := X)).false (Classical.arbitrary X)

/-- A space that is not totally path-disconnected is not totally disconnected. -/
theorem not_totallyDisconnected_of_not_totallyPathDisconnected
    (h : ¬TotallyPathDisconnectedSpace X) : ¬TotallyDisconnectedSpace X := fun _ ↦
  h inferInstance

/-- A discrete space with two distinct points is not preconnected.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem discrete_not_preconnected {D : Type*} [TopologicalSpace D] [DiscreteTopology D]
    {a b : D} (hab : a ≠ b) : ¬PreconnectedSpace D := fun _ ↦
  hab (continuous_id.isConst_of_preconnectedSpace a b)

/-! ### Sums and products -/

/-- A sum of locally connected spaces is locally connected.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem sum_locallyConnected [LocallyConnectedSpace X] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X ⊕ Y) := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  rintro (x | y) U hU
  · obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      inferInstance x (Sum.inl ⁻¹' U) (continuous_inl.continuousAt.preimage_mem_nhds hU)
    exact ⟨Sum.inl '' V, by simpa using hVU, isOpenMap_inl _ hVo, ⟨x, hxV, rfl⟩,
      hVc.image _ continuous_inl.continuousOn⟩
  · obtain ⟨V, hVU, hVo, hyV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      inferInstance y (Sum.inr ⁻¹' U) (continuous_inr.continuousAt.preimage_mem_nhds hU)
    exact ⟨Sum.inr '' V, by simpa using hVU, isOpenMap_inr _ hVo, ⟨y, hyV, rfl⟩,
      hVc.image _ continuous_inr.continuousOn⟩

/-- A sum with a left summand that is not locally connected is not locally connected.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem sum_not_locallyConnected_left (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (X ⊕ Y) := fun _ ↦
  h (IsOpenEmbedding.inl : IsOpenEmbedding (Sum.inl : X → X ⊕ Y)).locallyConnectedSpace

/-- A sum with a right summand that is not locally connected is not locally connected.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem sum_not_locallyConnected_right (h : ¬LocallyConnectedSpace Y) :
    ¬LocallyConnectedSpace (X ⊕ Y) := fun _ ↦
  h (IsOpenEmbedding.inr : IsOpenEmbedding (Sum.inr : Y → X ⊕ Y)).locallyConnectedSpace

/-- Local connectedness passes from `X × Y` to `X` when `Y` is nonempty.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem prod_locallyConnected_left [Nonempty Y] [LocallyConnectedSpace (X × Y)] :
    LocallyConnectedSpace X :=
  (isOpenMap_fst.isQuotientMap continuous_fst (Prod.fst_surjective (α := X) (β := Y))).isCoinducing
    |>.locallyConnectedSpace

/-- A product with a left factor that is not locally connected is not locally connected.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem prod_not_locallyConnected_left [Nonempty Y] (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (X × Y) := fun _ ↦ h (prod_locallyConnected_left (Y := Y))

/-- A sum of totally path-disconnected spaces is totally path-disconnected.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem sum_totallyPathDisconnected [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (X ⊕ Y) := by
  refine ⟨fun a b ⟨γ⟩ ↦ ?_⟩
  have hconst : ∀ t, (γ t).isLeft = (γ 0).isLeft := fun t ↦
    (continuous_isLeft.comp γ.continuous).isConst_of_preconnectedSpace.eq t 0
  have hb := hconst 1
  simp only [Path.source, Path.target] at hb
  rcases a with x | y <;> rcases b with x' | y'
  · let φ : X ⊕ Y → X := Sum.elim id fun _ ↦ x
    have hφ : Continuous φ := continuous_id.sumElim continuous_const
    rw [TotallyPathDisconnectedSpace.eq_of_joined x x' ⟨(γ.map hφ).cast rfl rfl⟩]
  · simp only [Sum.isLeft_inr, Sum.isLeft_inl, Bool.false_eq_true] at hb
  · simp only [Sum.isLeft_inl, Sum.isLeft_inr, Bool.true_eq_false] at hb
  · let φ : X ⊕ Y → Y := Sum.elim (fun _ ↦ y) id
    have hφ : Continuous φ := continuous_const.sumElim continuous_id
    rw [TotallyPathDisconnectedSpace.eq_of_joined y y' ⟨(γ.map hφ).cast rfl rfl⟩]

/-- A product of totally path-disconnected spaces is totally path-disconnected.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem prod_totallyPathDisconnected [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (X × Y) := by
  refine ⟨fun a b ⟨γ⟩ ↦ Prod.ext ?_ ?_⟩
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨γ.map continuous_fst⟩
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨γ.map continuous_snd⟩

/-- A product with a left factor that is not totally path-disconnected (and a nonempty right
factor) is not totally path-disconnected. -/
theorem prod_not_totallyPathDisconnected_left [Nonempty Y]
    (h : ¬TotallyPathDisconnectedSpace X) : ¬TotallyPathDisconnectedSpace (X × Y) := fun ht ↦ by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  refine h ⟨fun a b ⟨γ⟩ ↦ ?_⟩
  have hjoined : Joined (a, y₀) (b, y₀) :=
    ⟨γ.map (continuous_id.prodMk continuous_const)⟩
  exact congrArg Prod.fst (ht.eq_of_joined _ _ hjoined)

/-- A product with a right factor that is not totally path-disconnected (and a nonempty left
factor) is not totally path-disconnected. -/
theorem prod_not_totallyPathDisconnected_right [Nonempty X]
    (h : ¬TotallyPathDisconnectedSpace Y) : ¬TotallyPathDisconnectedSpace (X × Y) := fun ht ↦ by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  refine h ⟨fun a b ⟨γ⟩ ↦ ?_⟩
  have hjoined : Joined (x₀, a) (x₀, b) :=
    ⟨γ.map (continuous_const.prodMk continuous_id)⟩
  exact congrArg Prod.snd (ht.eq_of_joined _ _ hjoined)

/-- A sum with a left summand that is not totally separated is not totally separated. -/
theorem sum_not_totallySeparated_left (h : ¬TotallySeparatedSpace X) :
    ¬TotallySeparatedSpace (X ⊕ Y) := fun hts ↦ by
  refine h ⟨fun x₁ _ x₂ _ hne ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, hx₁U, hx₂V, hcov, hdisj⟩ :=
    hts.isTotallySeparated_univ (mem_univ (Sum.inl x₁)) (mem_univ (Sum.inl x₂))
      (fun heq ↦ hne (Sum.inl_injective heq))
  refine ⟨Sum.inl ⁻¹' U, Sum.inl ⁻¹' V, hUo.preimage continuous_inl, hVo.preimage continuous_inl,
    hx₁U, hx₂V, fun x _ ↦ hcov (mem_univ (Sum.inl x)), hdisj.preimage Sum.inl⟩

/-- A sum of locally compact spaces is locally compact.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem sum_locallyCompact [LocallyCompactSpace X] [LocallyCompactSpace Y] :
    LocallyCompactSpace (X ⊕ Y) := by
  refine ⟨?_⟩
  rintro (x | y) n hn
  · obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds x (Sum.inl ⁻¹' n)
      (continuous_inl.continuousAt.preimage_mem_nhds hn)
    exact ⟨Sum.inl '' s, isOpenMap_inl.image_mem_nhds hs, by simpa using hsn,
      hsc.image continuous_inl⟩
  · obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds y (Sum.inr ⁻¹' n)
      (continuous_inr.continuousAt.preimage_mem_nhds hn)
    exact ⟨Sum.inr '' s, isOpenMap_inr.image_mem_nhds hs, by simpa using hsn,
      hsc.image continuous_inr⟩

/-- A sum of σ-compact spaces is σ-compact. -/
theorem sum_sigmaCompact [SigmaCompactSpace X] [SigmaCompactSpace Y] :
    SigmaCompactSpace (X ⊕ Y) := by
  refine ⟨⟨fun n ↦ (Sum.inl '' compactCovering X n) ∪ (Sum.inr '' compactCovering Y n),
    fun n ↦ ((isCompact_compactCovering X n).image continuous_inl).union
      ((isCompact_compactCovering Y n).image continuous_inr), ?_⟩⟩
  ext z
  simp only [mem_iUnion, mem_union, mem_image, mem_univ, iff_true]
  rcases z with x | y
  · have hx : x ∈ ⋃ n, compactCovering X n := (iUnion_compactCovering X) ▸ trivial
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact ⟨n, Or.inl ⟨x, hn, rfl⟩⟩
  · have hy : y ∈ ⋃ n, compactCovering Y n := (iUnion_compactCovering Y) ▸ trivial
    obtain ⟨n, hn⟩ := mem_iUnion.1 hy
    exact ⟨n, Or.inr ⟨y, hn, rfl⟩⟩

/-- A sum of two spaces with no isolated points has no isolated points. -/
theorem sum_not_hasIsolatedPoint (hX : ¬HasIsolatedPoint X) (hY : ¬HasIsolatedPoint Y) :
    ¬HasIsolatedPoint (X ⊕ Y) := fun h ↦
  (sum_hasIsolatedPoint_iff.1 h).elim hX hY

/-- A sum of two countable dense homogeneous spaces is countable dense homogeneous. -/
theorem sum_cdh_of_cdh [CountableDenseHomogeneousSpace X] [CountableDenseHomogeneousSpace Y] :
    CountableDenseHomogeneousSpace (X ⊕ Y) := by
  refine ⟨fun D₁ D₂ h1c h1d h2c h2d ↦ ?_⟩
  have h1X : Dense (Sum.inl ⁻¹' D₁ : Set X) := h1d.preimage isOpenMap_inl
  have h2X : Dense (Sum.inl ⁻¹' D₂ : Set X) := h2d.preimage isOpenMap_inl
  have h1Y : Dense (Sum.inr ⁻¹' D₁ : Set Y) := h1d.preimage isOpenMap_inr
  have h2Y : Dense (Sum.inr ⁻¹' D₂ : Set Y) := h2d.preimage isOpenMap_inr
  obtain ⟨hX, hhX⟩ := CountableDenseHomogeneousSpace.out _ _
    (h1c.preimage Sum.inl_injective) h1X (h2c.preimage Sum.inl_injective) h2X
  obtain ⟨hY, hhY⟩ := CountableDenseHomogeneousSpace.out _ _
    (h1c.preimage Sum.inr_injective) h1Y (h2c.preimage Sum.inr_injective) h2Y
  refine ⟨hX.sumCongr hY, ?_⟩
  ext z
  simp only [mem_image]
  rcases z with x | y
  · constructor
    · rintro ⟨a | b, ha, h⟩
      · have hx : hX a = x := Sum.inl_injective h
        have : hX a ∈ Sum.inl ⁻¹' D₂ := hhX ▸ ⟨a, ha, rfl⟩
        simpa only [hx, mem_preimage] using this
      · cases h
    · intro hx
      have : x ∈ hX '' (Sum.inl ⁻¹' D₁) := hhX.symm ▸ hx
      obtain ⟨a, ha, rfl⟩ := this
      exact ⟨Sum.inl a, ha, rfl⟩
  · constructor
    · rintro ⟨a | b, hb, h⟩
      · cases h
      · have hy : hY b = y := Sum.inr_injective h
        have : hY b ∈ Sum.inr ⁻¹' D₂ := hhY ▸ ⟨b, hb, rfl⟩
        simpa only [hy, mem_preimage] using this
    · intro hy
      have : y ∈ hY '' (Sum.inr ⁻¹' D₁) := hhY.symm ▸ hy
      obtain ⟨b, hb, rfl⟩ := this
      exact ⟨Sum.inr b, hb, rfl⟩

/-- A product with a right factor that is not preconnected (and a nonempty left factor) is not
preconnected. (Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem prod_not_preconnected_right [Nonempty X] (h : ¬PreconnectedSpace Y) :
    ¬PreconnectedSpace (X × Y) := fun _ ↦
  h ⟨by simpa using (isPreconnected_univ (α := X × Y)).image _ continuous_snd.continuousOn⟩

/-- A sigma type of countable dense homogeneous spaces is countable dense homogeneous. -/
theorem sigma_cdh {ι : Type*} {F : ι → Type*} [∀ i, TopologicalSpace (F i)]
    [∀ i, CountableDenseHomogeneousSpace (F i)] :
    CountableDenseHomogeneousSpace (Σ i, F i) := by
  classical
  refine ⟨fun D₁ D₂ h1c h1d h2c h2d ↦ ?_⟩
  have hchoose : ∀ i, ∃ h : F i ≃ₜ F i, h '' (Sigma.mk i ⁻¹' D₁) = Sigma.mk i ⁻¹' D₂ := fun i ↦
    CountableDenseHomogeneousSpace.out _ _
      (h1c.preimage sigma_mk_injective) (h1d.preimage isOpenMap_sigmaMk)
      (h2c.preimage sigma_mk_injective) (h2d.preimage isOpenMap_sigmaMk)
  choose h hh using hchoose
  let H : (Σ i, F i) ≃ₜ (Σ i, F i) :=
    { toFun := fun p ↦ ⟨p.1, h p.1 p.2⟩
      invFun := fun p ↦ ⟨p.1, (h p.1).symm p.2⟩
      left_inv := fun p ↦ by simp only [Homeomorph.symm_apply_apply, Sigma.eta]
      right_inv := fun p ↦ by simp only [Homeomorph.apply_symm_apply, Sigma.eta]
      continuous_toFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (h i).continuous
      continuous_invFun :=
        continuous_sigma fun i ↦ continuous_sigmaMk.comp (h i).symm.continuous }
  refine ⟨H, ?_⟩
  ext ⟨i, y⟩
  simp only [mem_image]
  constructor
  · rintro ⟨⟨j, x⟩, hx, heq⟩
    have hij : j = i := congrArg Sigma.fst heq
    subst hij
    have hxy : h j x = y := eq_of_heq (Sigma.mk.inj heq).2
    have : h j x ∈ Sigma.mk j ⁻¹' D₂ := hh j ▸ ⟨x, hx, rfl⟩
    simpa only [hxy, mem_preimage] using this
  · intro hy
    have : y ∈ h i '' (Sigma.mk i ⁻¹' D₁) := (hh i).symm ▸ hy
    obtain ⟨x, hx, rfl⟩ := this
    exact ⟨⟨i, x⟩, hx, rfl⟩

/-! ### Countable unions for dimension -/

/-- A countable union of countable-dimensional subspaces is countable-dimensional. -/
theorem countableDimensional_of_countable_union {S : ℕ → Set X} (hcov : (⋃ n, S n) = univ)
    (hcd : ∀ n, CountableDimensionalSpace (S n)) : CountableDimensionalSpace X := by
  classical
  choose A hAcov hAzd using fun n ↦ (hcd n).out
  let B : ℕ → Set X := fun k ↦ Subtype.val '' A (Nat.unpair k).1 (Nat.unpair k).2
  refine ⟨B, ?_, fun k ↦ ?_⟩
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true, B]
    have hx : x ∈ ⋃ n, S n := hcov ▸ trivial
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    have hxm : (⟨x, hn⟩ : S n) ∈ ⋃ m, A n m := (hAcov n) ▸ trivial
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxm
    refine ⟨Nat.pair n m, ?_⟩
    rw [Nat.unpair_pair]
    exact ⟨⟨x, hn⟩, hm, rfl⟩
  · set n := (Nat.unpair k).1
    set m := (Nat.unpair k).2
    have _ : ZeroDimensionalSpace (A n m) := hAzd n m
    have hmem : ∀ y : B k, y.val ∈ S n := fun y ↦ by
      obtain ⟨z, _, hzy⟩ := y.property
      exact hzy ▸ z.property
    have hmemA : ∀ y : B k, (⟨y.val, hmem y⟩ : S n) ∈ A n m := fun y ↦ by
      obtain ⟨z, hzA, hzy⟩ := y.property
      have : (⟨y.val, hmem y⟩ : S n) = z := Subtype.ext hzy.symm
      exact this.symm ▸ hzA
    let e : A n m ≃ₜ B k :=
      { toFun := fun z ↦ ⟨z.val.val, z.val, z.property, rfl⟩
        invFun := fun y ↦ ⟨⟨y.val, hmem y⟩, hmemA y⟩
        left_inv := fun _ ↦ Subtype.ext (Subtype.ext rfl)
        right_inv := fun _ ↦ Subtype.ext rfl
        continuous_toFun :=
          (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun :=
          ((continuous_subtypeVal.subtype_mk hmem).subtype_mk hmemA) }
    exact (Homeomorph.zeroDimensionalSpace_iff e).1 inferInstance

/-- In a completely normal space, a countable union of closed weakly infinite-dimensional
subspaces is weakly infinite-dimensional. -/
theorem weaklyInfiniteDimensional_of_countable_isClosed_union [CompletelyNormalSpace X]
    {F : ℕ → Set X} (hFc : ∀ k, IsClosed (F k)) (hcov : (⋃ k, F k) = univ)
    (hwid : ∀ k, WeaklyInfiniteDimensionalSpace (F k)) : WeaklyInfiniteDimensionalSpace X := by
  classical
  refine ⟨fun A B hAB ↦ ?_⟩
  have hpart : ∀ k, ∃ L' : ℕ → Set (F k),
      (∀ m, IsPartitionBetween (L' m) (Subtype.val ⁻¹' A (Nat.pair k m))
        (Subtype.val ⁻¹' B (Nat.pair k m))) ∧ (⋂ m, L' m) = ∅ := fun k ↦
    (hwid k).out (fun m ↦ Subtype.val ⁻¹' A (Nat.pair k m))
      (fun m ↦ Subtype.val ⁻¹' B (Nat.pair k m))
      (fun m ↦ ⟨(hAB _).1.preimage continuous_subtypeVal,
        (hAB _).2.1.preimage continuous_subtypeVal, (hAB _).2.2.preimage Subtype.val⟩)
  choose L' hL'p hL'e using hpart
  have hext : ∀ n, ∃ L : Set X, IsPartitionBetween L (A n) (B n) ∧
      L ∩ F (Nat.unpair n).1 ⊆ Subtype.val '' L' (Nat.unpair n).1 (Nat.unpair n).2 := by
    intro n
    set k := (Nat.unpair n).1
    set m := (Nat.unpair n).2
    have hpair : Nat.pair k m = n := Nat.pair_unpair n
    obtain ⟨hL'c, U', V', hU'o, hV'o, hU'V', hAU', hBV', hUV'⟩ := hL'p k m
    rw [hpair] at hAU' hBV'
    let s₁ : Set X := A n ∪ (Subtype.val '' U')
    let s₂ : Set X := B n ∪ (Subtype.val '' V')
    have hclU' : closure (Subtype.val '' U') ∩ (Subtype.val '' V') = ∅ := by
      refine eq_empty_iff_forall_notMem.2 fun x ⟨hxcl, y, hyV, hyx⟩ ↦ ?_
      subst hyx
      obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hV'o
      have hyW : y.val ∈ W := by
        have : y ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hyV
        exact this
      obtain ⟨z, hzW, w, hwU, hzw⟩ := mem_closure_iff.1 hxcl W hWo hyW
      subst hzw
      have hwV : w ∈ V' := hWpre ▸ hzW
      exact hU'V'.le_bot ⟨hwU, hwV⟩
    have hclV' : (Subtype.val '' U') ∩ closure (Subtype.val '' V') = ∅ := by
      refine eq_empty_iff_forall_notMem.2 fun x ⟨⟨y, hyU, hyx⟩, hxcl⟩ ↦ ?_
      subst hyx
      obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hU'o
      have hyW : y.val ∈ W := by
        have : y ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hyU
        exact this
      obtain ⟨z, hzW, w, hwV, hzw⟩ := mem_closure_iff.1 hxcl W hWo hyW
      subst hzw
      have hwU : w ∈ U' := hWpre ▸ hzW
      exact hU'V'.le_bot ⟨hwU, hwV⟩
    have hclU'_F : closure (Subtype.val '' U') ⊆ F k :=
      closure_minimal (fun _ ⟨y, _, hy⟩ ↦ hy ▸ y.property) (hFc k)
    have hclV'_F : closure (Subtype.val '' V') ⊆ F k :=
      closure_minimal (fun _ ⟨y, _, hy⟩ ↦ hy ▸ y.property) (hFc k)
    have hsep1 : Disjoint (closure s₁) s₂ := by
      rw [closure_union, (hAB n).1.closure_eq]
      refine Set.disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
      rcases hx₁ with hxA | hxclU <;> rcases hx₂ with hxB | ⟨y, hyV, rfl⟩
      · exact (hAB n).2.2.le_bot ⟨hxA, hxB⟩
      · exact hU'V'.le_bot ⟨hAU' hxA, hyV⟩
      · have hxF : x ∈ F k := hclU'_F hxclU
        have hxV : (⟨x, hxF⟩ : F k) ∈ V' := hBV' hxB
        have : x ∈ closure (Subtype.val '' U') ∩ (Subtype.val '' V') :=
          ⟨hxclU, ⟨x, hxF⟩, hxV, rfl⟩
        rw [hclU'] at this
        exact this
      · have : y.val ∈ closure (Subtype.val '' U') ∩ (Subtype.val '' V') :=
          ⟨hxclU, y, hyV, rfl⟩
        rw [hclU'] at this
        exact this
    have hsep2 : Disjoint s₁ (closure s₂) := by
      rw [closure_union, (hAB n).2.1.closure_eq]
      refine Set.disjoint_left.2 fun x hx₁ hx₂ ↦ ?_
      rcases hx₁ with hxA | ⟨y, hyU, rfl⟩ <;> rcases hx₂ with hxB | hxclV
      · exact (hAB n).2.2.le_bot ⟨hxA, hxB⟩
      · have hxF : x ∈ F k := hclV'_F hxclV
        have hxU : (⟨x, hxF⟩ : F k) ∈ U' := hAU' hxA
        have : x ∈ (Subtype.val '' U') ∩ closure (Subtype.val '' V') :=
          ⟨⟨⟨x, hxF⟩, hxU, rfl⟩, hxclV⟩
        rw [hclV'] at this
        exact this
      · exact hU'V'.le_bot ⟨hyU, hBV' hxB⟩
      · have : y.val ∈ (Subtype.val '' U') ∩ closure (Subtype.val '' V') :=
          ⟨⟨y, hyU, rfl⟩, hxclV⟩
        rw [hclV'] at this
        exact this
    have hdisjN : Disjoint (𝓝ˢ s₁) (𝓝ˢ s₂) :=
      CompletelyNormalSpace.completely_normal hsep1 hsep2
    obtain ⟨U₀, hU₀, V₀, hV₀, hUV₀⟩ := Filter.disjoint_iff.1 hdisjN
    obtain ⟨U, hUo, hs₁U, hUU₀⟩ := mem_nhdsSet_iff_exists.1 hU₀
    obtain ⟨V, hVo, hs₂V, hVV₀⟩ := mem_nhdsSet_iff_exists.1 hV₀
    have hUV : Disjoint U V := hUV₀.mono hUU₀ hVV₀
    refine ⟨(U ∪ V)ᶜ, ⟨(hUo.union hVo).isClosed_compl, U, V, hUo, hVo, hUV,
      subset_union_left.trans hs₁U, subset_union_left.trans hs₂V, (compl_compl (U ∪ V)).symm⟩, ?_⟩
    rintro x ⟨hxL, hxF⟩
    have hxnotUV : x ∉ U ∪ V := hxL
    have hy : (⟨x, hxF⟩ : F k) ∈ L' k m := by
      by_contra hnot
      have hmem : (⟨x, hxF⟩ : F k) ∈ U' ∪ V' := by rw [hUV']; exact hnot
      rcases hmem with hU | hV
      · exact hxnotUV (Or.inl (hs₁U (Or.inr ⟨⟨x, hxF⟩, hU, rfl⟩)))
      · exact hxnotUV (Or.inr (hs₂V (Or.inr ⟨⟨x, hxF⟩, hV, rfl⟩)))
    exact ⟨⟨x, hxF⟩, hy, rfl⟩
  choose L hLp hLsub using hext
  refine ⟨L, hLp, eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_⟩
  have hxcov : x ∈ ⋃ k, F k := hcov ▸ trivial
  obtain ⟨k, hk⟩ := mem_iUnion.1 hxcov
  have hmem : (⟨x, hk⟩ : F k) ∈ ⋂ m, L' k m := mem_iInter.2 fun m ↦ by
    have hxn : x ∈ L (Nat.pair k m) := mem_iInter.1 hx (Nat.pair k m)
    have hsub := hLsub (Nat.pair k m)
    rw [Nat.unpair_pair] at hsub
    obtain ⟨y, hy, hyx⟩ := hsub ⟨hxn, hk⟩
    have hyeq : y = ⟨x, hk⟩ := Subtype.ext hyx
    exact hyeq ▸ hy
  rw [hL'e k] at hmem
  exact hmem

/-! ### Closed-point wedges -/

/-- A closed-point wedge of separable spaces is separable. -/
theorem wedge_separable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [SeparableSpace X] [SeparableSpace Y] :
    SeparableSpace (ClosedPointWedge X Y) := by
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
  have hsep : IsSeparable (univ : Set (WedgeAt X Y x₀ y₀)) := by
    rw [← WedgeAt.range_inl_union_range_inr]
    exact (isSeparable_range WedgeAt.continuous_inl).union
      (isSeparable_range WedgeAt.continuous_inr)
  have _ : SeparableSpace (WedgeAt X Y x₀ y₀) := isSeparable_univ_iff.1 hsep
  refine isSeparable_univ_iff.1 ?_
  rw [← e.symm.surjective.range_eq]
  exact isSeparable_range e.symm.continuous

/-- A closed-point wedge with a non-compact left summand is not compact. -/
theorem wedge_not_compact_left [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (h : ¬CompactSpace X) : ¬CompactSpace (ClosedPointWedge X Y) := fun _ ↦ by
  let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
  have _ : CompactSpace (WedgeAt X Y _ _) := e.compactSpace
  have hcl : IsClosedEmbedding (WedgeAt.inl (X := X) (Y := Y)
      (x₀ := ClosedPointWedge.canonicalBasepoint hX)
      (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    WedgeAt.isClosedEmbedding_inl (ClosedPointWedge.isClosed_canonicalBasepoint hY)
  exact h hcl.compactSpace

/-- A closed-point wedge with a non-σ-compact left summand is not σ-compact. -/
theorem wedge_not_sigmaCompact_left [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (h : ¬SigmaCompactSpace X) : ¬SigmaCompactSpace (ClosedPointWedge X Y) := fun _ ↦ by
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
  have hcl : IsClosedEmbedding (e.symm ∘ WedgeAt.inl (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)) :=
    e.symm.isClosedEmbedding.comp
      (WedgeAt.isClosedEmbedding_inl (ClosedPointWedge.isClosed_canonicalBasepoint hY))
  refine h ⟨⟨fun n ↦ (e.symm ∘ WedgeAt.inl) ⁻¹' compactCovering (ClosedPointWedge X Y) n,
    fun n ↦ hcl.isCompact_preimage (isCompact_compactCovering _ n), ?_⟩⟩
  rw [← preimage_iUnion, iUnion_compactCovering, preimage_univ]

/-- If `X` and `Y` are T₁ nontrivial preconnected spaces and `X` has a non-cut point distinct from
its canonical basepoint, then `ClosedPointWedge X Y` is not homogeneous (the wedge point is a cut
point whereas the image of the non-cut point is not). -/
theorem wedge_not_homogeneous_of_nonCutPoint_left [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [T1Space X] [T1Space Y] [PreconnectedSpace Y]
    [Nontrivial X] [Nontrivial Y]
    (hq : ∃ q : X, q ≠ ClosedPointWedge.canonicalBasepoint hX ∧
      IsPreconnected ({q}ᶜ : Set X)) :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  let W := WedgeAt X Y x₀ y₀
  intro _
  have _ : HomogeneousSpace W :=
    Homeomorph.homogeneousSpace_of_homeomorph (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))
  obtain ⟨q, hqx₀, hqconn⟩ := hq
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (WedgeAt.glue (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀))
    (WedgeAt.inl q)
  have hglue_not : ¬IsPreconnected ({WedgeAt.glue}ᶜ : Set W) := by
    intro hc
    let U : Set W := WedgeAt.inl '' ({x₀}ᶜ : Set X)
    let V : Set W := WedgeAt.inr '' ({y₀}ᶜ : Set Y)
    have hUo : IsOpen U := WedgeAt.isOpen_image_inl_of_notMem isOpen_compl_singleton (by simp)
    have hVo : IsOpen V := WedgeAt.isOpen_image_inr_of_notMem isOpen_compl_singleton (by simp)
    have hcov : ({WedgeAt.glue}ᶜ : Set W) ⊆ U ∪ V := by
      intro z hz
      cases z with
      | glue => exact (hz rfl).elim
      | left x => exact Or.inl ⟨x.val, x.property, WedgeAt.inl_of_ne x.property⟩
      | right y => exact Or.inr ⟨y.val, y.property, WedgeAt.inr_of_ne y.property⟩
    obtain ⟨a, ha⟩ := exists_ne x₀
    obtain ⟨b, hb⟩ := exists_ne y₀
    have hneU : (({WedgeAt.glue}ᶜ : Set W) ∩ U).Nonempty :=
      ⟨WedgeAt.inl a, by rw [WedgeAt.inl_of_ne ha]; simp, a, ha, rfl⟩
    have hneV : (({WedgeAt.glue}ᶜ : Set W) ∩ V).Nonempty :=
      ⟨WedgeAt.inr b, by rw [WedgeAt.inr_of_ne hb]; simp, b, hb, rfl⟩
    obtain ⟨z, _, ⟨x, hx, hxz⟩, ⟨y, hy, hyz⟩⟩ := hc U V hUo hVo hcov hneU hneV
    have hxy := WedgeAt.inl_eq_inr_iff.1 (hxz.trans hyz.symm)
    exact hx hxy.1
  have hinl_base : WedgeAt.inl (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀) x₀ = WedgeAt.glue := by
    simp only [WedgeAt.inl, ↓reduceDIte]
  have hinr_base : WedgeAt.inr (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀) y₀ = WedgeAt.glue := by
    simp only [WedgeAt.inr, ↓reduceDIte]
  have hq_conn : IsPreconnected ({WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) q}ᶜ : Set W) := by
    have heq : ({WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) q}ᶜ : Set W) =
        (WedgeAt.inl '' ({q}ᶜ : Set X)) ∪ range (WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := y₀)) := by
      ext z
      simp only [mem_compl_iff, mem_singleton_iff, mem_union, mem_image, mem_range]
      constructor
      · intro hz
        cases z with
        | glue => exact Or.inr ⟨y₀, hinr_base⟩
        | left x =>
          refine Or.inl ⟨x.val, fun hxq ↦ hz ?_, WedgeAt.inl_of_ne x.property⟩
          have h1 : WedgeAt.inl (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀) x.val = WedgeAt.left x :=
            WedgeAt.inl_of_ne x.property
          rw [← h1, hxq]
        | right y => exact Or.inr ⟨y.val, WedgeAt.inr_of_ne y.property⟩
      · rintro (⟨x, hxq, rfl⟩ | ⟨y, rfl⟩) heq
        · exact hxq (WedgeAt.inl_injective heq)
        · exact hqx₀ (WedgeAt.inl_eq_inr_iff.1 heq.symm).1
    rw [heq]
    have h1 : IsPreconnected (WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) '' ({q}ᶜ : Set X)) :=
      hqconn.image _ WedgeAt.continuous_inl.continuousOn
    have h2 : IsPreconnected (range (WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := y₀))) :=
      isPreconnected_range WedgeAt.continuous_inr
    exact h1.union WedgeAt.glue ⟨x₀, hqx₀.symm, hinl_base⟩ ⟨y₀, hinr_base⟩ h2
  have himg : h '' ({WedgeAt.glue}ᶜ : Set W) = {WedgeAt.inl q}ᶜ := by
    rw [h.image_compl, image_singleton, hh]
  have hpre : IsPreconnected (h.symm '' (h '' ({WedgeAt.glue}ᶜ : Set W))) := by
    rw [himg]
    exact hq_conn.image h.symm h.symm.continuous.continuousOn
  have hcancel : h.symm '' (h '' ({WedgeAt.glue}ᶜ : Set W)) = {WedgeAt.glue}ᶜ := by
    ext z; simp only [mem_image, mem_compl_iff, mem_singleton_iff, ne_eq, exists_exists_and_eq_and,
        Homeomorph.symm_apply_apply, exists_eq_right]
  rw [hcancel] at hpre
  exact hglue_not hpre

/-! ### Linear orderability obstruction for `ℝ ⊕ Y` -/

/-- In an `OrderTopology`, every open set containing `m` contains an open interval/ray (or `univ`)
containing `m`. -/
private theorem exists_order_nbhd {α : Type*} [LinearOrder α] [t : TopologicalSpace α]
    [OrderTopology α] {U : Set α} {m : α} (hUo : IsOpen U) (hmU : m ∈ U) :
    U = univ ∨ (∃ a, a < m ∧ Ioi a ⊆ U) ∨ (∃ b, m < b ∧ Iio b ⊆ U) ∨
      (∃ a b, a < m ∧ m < b ∧ Ioo a b ⊆ U) := by
  have hgen : IsOpen[generateFrom {s : Set α | ∃ a, s = Ioi a ∨ s = Iio a}] U := by
    have hteq : t = generateFrom {s : Set α | ∃ a, s = Ioi a ∨ s = Iio a} :=
      OrderTopology.topology_eq_generate_intervals (α := α)
    rw [← hteq]
    exact hUo
  clear hUo
  induction hgen with
  | basic s hs =>
    rcases hs with ⟨a, rfl | rfl⟩
    · exact Or.inr (Or.inl ⟨a, hmU, Subset.rfl⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨a, hmU, Subset.rfl⟩))
  | univ => exact Or.inl rfl
  | inter s t _ _ ihs iht =>
    rcases ihs hmU.1 with rfl | ⟨a₁, ha₁, h₁⟩ | ⟨b₁, hb₁, h₁⟩ | ⟨a₁, b₁, ha₁, hb₁, h₁⟩
    · rcases iht hmU.2 with rfl | ⟨a₂, ha₂, h₂⟩ | ⟨b₂, hb₂, h₂⟩ | ⟨a₂, b₂, ha₂, hb₂, h₂⟩
      · exact Or.inl (univ_inter univ)
      · exact Or.inr (Or.inl ⟨a₂, ha₂, fun z hz ↦ ⟨trivial, h₂ hz⟩⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨b₂, hb₂, fun z hz ↦ ⟨trivial, h₂ hz⟩⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨a₂, b₂, ha₂, hb₂, fun z hz ↦ ⟨trivial, h₂ hz⟩⟩))
    · rcases iht hmU.2 with rfl | ⟨a₂, ha₂, h₂⟩ | ⟨b₂, hb₂, h₂⟩ | ⟨a₂, b₂, ha₂, hb₂, h₂⟩
      · exact Or.inr (Or.inl ⟨a₁, ha₁, fun z hz ↦ ⟨h₁ hz, trivial⟩⟩)
      · exact Or.inr (Or.inl ⟨max a₁ a₂, max_lt ha₁ ha₂, fun z hz ↦
          ⟨h₁ ((le_max_left _ _).trans_lt hz), h₂ ((le_max_right _ _).trans_lt hz)⟩⟩)
      · exact Or.inr (Or.inr (Or.inr ⟨a₁, b₂, ha₁, hb₂, fun z hz ↦ ⟨h₁ hz.1, h₂ hz.2⟩⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨max a₁ a₂, b₂, max_lt ha₁ ha₂, hb₂, fun z hz ↦
          ⟨h₁ ((le_max_left _ _).trans_lt hz.1), h₂ ⟨(le_max_right _ _).trans_lt hz.1, hz.2⟩⟩⟩))
    · rcases iht hmU.2 with rfl | ⟨a₂, ha₂, h₂⟩ | ⟨b₂, hb₂, h₂⟩ | ⟨a₂, b₂, ha₂, hb₂, h₂⟩
      · exact Or.inr (Or.inr (Or.inl ⟨b₁, hb₁, fun z hz ↦ ⟨h₁ hz, trivial⟩⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨a₂, b₁, ha₂, hb₁, fun z hz ↦ ⟨h₁ hz.2, h₂ hz.1⟩⟩))
      · exact Or.inr (Or.inr (Or.inl ⟨min b₁ b₂, lt_min hb₁ hb₂, fun z hz ↦
          ⟨h₁ (hz.trans_le (min_le_left _ _)), h₂ (hz.trans_le (min_le_right _ _))⟩⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨a₂, min b₁ b₂, ha₂, lt_min hb₁ hb₂, fun z hz ↦
          ⟨h₁ (hz.2.trans_le (min_le_left _ _)), h₂ ⟨hz.1, hz.2.trans_le (min_le_right _ _)⟩⟩⟩))
    · rcases iht hmU.2 with rfl | ⟨a₂, ha₂, h₂⟩ | ⟨b₂, hb₂, h₂⟩ | ⟨a₂, b₂, ha₂, hb₂, h₂⟩
      · exact Or.inr (Or.inr (Or.inr ⟨a₁, b₁, ha₁, hb₁, fun z hz ↦ ⟨h₁ hz, trivial⟩⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨max a₁ a₂, b₁, max_lt ha₁ ha₂, hb₁, fun z hz ↦
          ⟨h₁ ⟨(le_max_left _ _).trans_lt hz.1, hz.2⟩, h₂ ((le_max_right _ _).trans_lt hz.1)⟩⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨a₁, min b₁ b₂, ha₁, lt_min hb₁ hb₂, fun z hz ↦
          ⟨h₁ ⟨hz.1, hz.2.trans_le (min_le_left _ _)⟩, h₂ (hz.2.trans_le (min_le_right _ _))⟩⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨max a₁ a₂, min b₁ b₂, max_lt ha₁ ha₂, lt_min hb₁ hb₂,
          fun z hz ↦ ⟨h₁ ⟨(le_max_left _ _).trans_lt hz.1, hz.2.trans_le (min_le_left _ _)⟩,
            h₂ ⟨(le_max_right _ _).trans_lt hz.1, hz.2.trans_le (min_le_right _ _)⟩⟩⟩))
  | sUnion S _ ih =>
    obtain ⟨s, hsS, hms⟩ := mem_sUnion.1 hmU
    rcases ih s hsS hms with rfl | ⟨a, ha, h⟩ | ⟨b, hb, h⟩ | ⟨a, b, ha, hb, h⟩
    · exact Or.inl (eq_univ_of_forall fun z ↦ mem_sUnion.2 ⟨univ, hsS, trivial⟩)
    · exact Or.inr (Or.inl ⟨a, ha, h.trans (subset_sUnion_of_mem hsS)⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨b, hb, h.trans (subset_sUnion_of_mem hsS)⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨a, b, ha, hb, h.trans (subset_sUnion_of_mem hsS)⟩))

/-- The sum `ℝ ⊕ Y` of the real line with any nonempty compact space `Y` is not linearly
orderable. -/
theorem not_linearlyOrderable_real_sum_compact [CompactSpace Y] [Nonempty Y] :
    ¬∃ o : LinearOrder (ℝ ⊕ Y), @OrderTopology (ℝ ⊕ Y) _ o.toPreorder := by
  rintro ⟨o, ho⟩
  let _ : LinearOrder (ℝ ⊕ Y) := o
  have _ : OrderTopology (ℝ ⊕ Y) := ho
  let L : Set (ℝ ⊕ Y) := range Sum.inl
  have hLconn : IsPreconnected L := isPreconnected_range continuous_inl
  have hLord : L.OrdConnected := hLconn.ordConnected
  have hLcl : IsClosed L := IsClosedEmbedding.inl.isClosed_range
  have hLnoMax : ∀ x : ℝ, ∃ x' : ℝ, Sum.inl (β := Y) x < Sum.inl x' := by
    intro x
    by_contra hmax
    push Not at hmax
    have hAord : (Sum.inl (β := Y) '' Iio x).OrdConnected :=
      (isPreconnected_Iio.image _ continuous_inl.continuousOn).ordConnected
    have hBord : (Sum.inl (β := Y) '' Ioi x).OrdConnected :=
      (isPreconnected_Ioi.image _ continuous_inl.continuousOn).ordConnected
    have ha0 : Sum.inl (β := Y) (x - 1) ∈ Sum.inl '' Iio x :=
      ⟨x - 1, show x - 1 < x by linarith, rfl⟩
    have hb0 : Sum.inl (β := Y) (x + 1) ∈ Sum.inl '' Ioi x :=
      ⟨x + 1, show x < x + 1 by linarith, rfl⟩
    have hne : Sum.inl (β := Y) (x - 1) ≠ Sum.inl (x + 1) := fun h ↦ by
      have := Sum.inl_injective h; linarith
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hltB : Sum.inl (β := Y) (x + 1) < Sum.inl x :=
        lt_of_le_of_ne (hmax (x + 1)) fun h ↦ by have := Sum.inl_injective h; linarith
      have hdisj : Disjoint (Ioi (Sum.inl (β := Y) (x + 1))) (Sum.inl '' Iio x) := by
        refine Set.disjoint_left.2 fun z hz1 ⟨u, hu, huz⟩ ↦ ?_
        subst huz
        have hmem : Sum.inl (β := Y) (x + 1) ∈ Sum.inl '' Iio x :=
          hAord.out ha0 ⟨u, hu, rfl⟩ ⟨hlt.le, le_of_lt hz1⟩
        obtain ⟨v, hv, hvx⟩ := hmem
        have hv' : v < x := hv
        have := Sum.inl_injective hvx
        linarith
      have hxcl : Sum.inl (β := Y) x ∈ closure (Sum.inl '' Iio x) :=
        image_closure_subset_closure_image continuous_inl
          ⟨x, by rw [closure_Iio]; exact le_rfl, rfl⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 hxcl (Ioi (Sum.inl (x + 1))) isOpen_Ioi hltB
      exact hdisj.le_bot ⟨hz1, hz2⟩
    · have hltA : Sum.inl (β := Y) (x - 1) < Sum.inl x :=
        lt_of_le_of_ne (hmax (x - 1)) fun h ↦ by have := Sum.inl_injective h; linarith
      have hdisj : Disjoint (Ioi (Sum.inl (β := Y) (x - 1))) (Sum.inl '' Ioi x) := by
        refine Set.disjoint_left.2 fun z hz1 ⟨u, hu, huz⟩ ↦ ?_
        subst huz
        have hmem : Sum.inl (β := Y) (x - 1) ∈ Sum.inl '' Ioi x :=
          hBord.out hb0 ⟨u, hu, rfl⟩ ⟨hgt.le, le_of_lt hz1⟩
        obtain ⟨v, hv, hvx⟩ := hmem
        have hv' : x < v := hv
        have := Sum.inl_injective hvx
        linarith
      have hxcl : Sum.inl (β := Y) x ∈ closure (Sum.inl '' Ioi x) :=
        image_closure_subset_closure_image continuous_inl
          ⟨x, by rw [closure_Ioi]; exact le_rfl, rfl⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 hxcl (Ioi (Sum.inl (x - 1))) isOpen_Ioi hltA
      exact hdisj.le_bot ⟨hz1, hz2⟩
  have hLnoMin : ∀ x : ℝ, ∃ x' : ℝ, Sum.inl (β := Y) x' < Sum.inl x := by
    intro x
    by_contra hmin
    push Not at hmin
    have hAord : (Sum.inl (β := Y) '' Iio x).OrdConnected :=
      (isPreconnected_Iio.image _ continuous_inl.continuousOn).ordConnected
    have hBord : (Sum.inl (β := Y) '' Ioi x).OrdConnected :=
      (isPreconnected_Ioi.image _ continuous_inl.continuousOn).ordConnected
    have ha0 : Sum.inl (β := Y) (x - 1) ∈ Sum.inl '' Iio x :=
      ⟨x - 1, show x - 1 < x by linarith, rfl⟩
    have hb0 : Sum.inl (β := Y) (x + 1) ∈ Sum.inl '' Ioi x :=
      ⟨x + 1, show x < x + 1 by linarith, rfl⟩
    have hne : Sum.inl (β := Y) (x - 1) ≠ Sum.inl (x + 1) := fun h ↦ by
      have := Sum.inl_injective h; linarith
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hgtA : Sum.inl (β := Y) x < Sum.inl (x - 1) :=
        lt_of_le_of_ne (hmin (x - 1)) fun h ↦ by have := Sum.inl_injective h; linarith
      have hdisj : Disjoint (Iio (Sum.inl (β := Y) (x - 1))) (Sum.inl '' Ioi x) := by
        refine Set.disjoint_left.2 fun z hz1 ⟨u, hu, huz⟩ ↦ ?_
        subst huz
        have hmem : Sum.inl (β := Y) (x - 1) ∈ Sum.inl '' Ioi x :=
          hBord.out ⟨u, hu, rfl⟩ hb0 ⟨le_of_lt hz1, hlt.le⟩
        obtain ⟨v, hv, hvx⟩ := hmem
        have hv' : x < v := hv
        have := Sum.inl_injective hvx
        linarith
      have hxcl : Sum.inl (β := Y) x ∈ closure (Sum.inl '' Ioi x) :=
        image_closure_subset_closure_image continuous_inl
          ⟨x, by rw [closure_Ioi]; exact le_rfl, rfl⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 hxcl (Iio (Sum.inl (x - 1))) isOpen_Iio hgtA
      exact hdisj.le_bot ⟨hz1, hz2⟩
    · have hgtB : Sum.inl (β := Y) x < Sum.inl (x + 1) :=
        lt_of_le_of_ne (hmin (x + 1)) fun h ↦ by have := Sum.inl_injective h; linarith
      have hdisj : Disjoint (Iio (Sum.inl (β := Y) (x + 1))) (Sum.inl '' Iio x) := by
        refine Set.disjoint_left.2 fun z hz1 ⟨u, hu, huz⟩ ↦ ?_
        subst huz
        have hmem : Sum.inl (β := Y) (x + 1) ∈ Sum.inl '' Iio x :=
          hAord.out ⟨u, hu, rfl⟩ ha0 ⟨le_of_lt hz1, hgt.le⟩
        obtain ⟨v, hv, hvx⟩ := hmem
        have hv' : v < x := hv
        have := Sum.inl_injective hvx
        linarith
      have hxcl : Sum.inl (β := Y) x ∈ closure (Sum.inl '' Iio x) :=
        image_closure_subset_closure_image continuous_inl
          ⟨x, by rw [closure_Iio]; exact le_rfl, rfl⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 hxcl (Iio (Sum.inl (x + 1))) isOpen_Iio hgtB
      exact hdisj.le_bot ⟨hz1, hz2⟩
  let Yabove : Set (ℝ ⊕ Y) := range Sum.inr ∩ ⋂ x : ℝ, Ici (Sum.inl x)
  let Ybelow : Set (ℝ ⊕ Y) := range Sum.inr ∩ ⋂ x : ℝ, Iic (Sum.inl x)
  have hYcmp : IsCompact (range (Sum.inr : Y → ℝ ⊕ Y)) := isCompact_range continuous_inr
  have hYsplit : ∀ y : Y, Sum.inr y ∈ Yabove ∨ Sum.inr y ∈ Ybelow := by
    intro y
    rcases lt_or_gt_of_ne (Sum.inl_ne_inr (a := (0 : ℝ)) (b := y)) with hlt | hgt
    · left
      refine ⟨⟨y, rfl⟩, mem_iInter.2 fun x ↦ ?_⟩
      by_contra hnot
      have hgt' : Sum.inr y < Sum.inl x := not_le.1 hnot
      have hmem : Sum.inr y ∈ L := hLord.out ⟨0, rfl⟩ ⟨x, rfl⟩ ⟨hlt.le, hgt'.le⟩
      obtain ⟨r, hr⟩ := hmem
      exact Sum.inl_ne_inr hr
    · right
      refine ⟨⟨y, rfl⟩, mem_iInter.2 fun x ↦ ?_⟩
      by_contra hnot
      have hlt' : Sum.inl x < Sum.inr y := not_le.1 hnot
      have hmem : Sum.inr y ∈ L := hLord.out ⟨x, rfl⟩ ⟨0, rfl⟩ ⟨hlt'.le, hgt.le⟩
      obtain ⟨r, hr⟩ := hmem
      exact Sum.inl_ne_inr hr
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  rcases hYsplit y₀ with hyA | hyB
  · have hAcmp : IsCompact Yabove :=
      hYcmp.inter_right (isClosed_iInter fun _ ↦ isClosed_Ici)
    obtain ⟨m, hmA, hmLeast⟩ := hAcmp.exists_isLeast ⟨Sum.inr y₀, hyA⟩
    have hm_notL : m ∉ L := by
      rintro ⟨r, rfl⟩
      obtain ⟨y, hy⟩ := hmA.1
      exact Sum.inl_ne_inr hy.symm
    have hLlt : ∀ x : ℝ, Sum.inl (β := Y) x < m := fun x ↦
      lt_of_le_of_ne (mem_iInter.1 hmA.2 x) fun h ↦ hm_notL ⟨x, h⟩
    have ha_ex : ∀ a, a < m → ∃ x : ℝ, a < Sum.inl (β := Y) x := fun a ham ↦ by
      cases a with
      | inl r => exact hLnoMax r
      | inr y =>
        rcases hYsplit y with hya | hyb
        · exact (not_le_of_gt ham (hmLeast hya)).elim
        · exact ⟨0, lt_of_le_of_ne (mem_iInter.1 hyb.2 0) Sum.inr_ne_inl⟩
    rcases exists_order_nbhd hLcl.isOpen_compl hm_notL with hU | ⟨a, ham, hU⟩ | ⟨b, hmb, hU⟩ |
        ⟨a, b, ham, hmb, hU⟩
    · have : Sum.inl (β := Y) 0 ∈ Lᶜ := hU ▸ mem_univ _
      exact this ⟨0, rfl⟩
    · obtain ⟨x, hx⟩ := ha_ex a ham
      exact hU hx ⟨x, rfl⟩
    · exact hU ((hLlt 0).trans hmb) ⟨0, rfl⟩
    · obtain ⟨x, hx⟩ := ha_ex a ham
      exact hU ⟨hx, (hLlt x).trans hmb⟩ ⟨x, rfl⟩
  · have hBcmp : IsCompact Ybelow :=
      hYcmp.inter_right (isClosed_iInter fun _ ↦ isClosed_Iic)
    obtain ⟨m, hmB, hmGreatest⟩ := hBcmp.exists_isGreatest ⟨Sum.inr y₀, hyB⟩
    have hm_notL : m ∉ L := by
      rintro ⟨r, rfl⟩
      obtain ⟨y, hy⟩ := hmB.1
      exact Sum.inl_ne_inr hy.symm
    have hLgt : ∀ x : ℝ, m < Sum.inl (β := Y) x := fun x ↦
      lt_of_le_of_ne (mem_iInter.1 hmB.2 x) fun h ↦ hm_notL ⟨x, h.symm⟩
    have hb_ex : ∀ b, m < b → ∃ x : ℝ, Sum.inl (β := Y) x < b := fun b hmb ↦ by
      cases b with
      | inl r => exact hLnoMin r
      | inr y =>
        rcases hYsplit y with hya | hyb
        · exact ⟨0, lt_of_le_of_ne (mem_iInter.1 hya.2 0) Sum.inl_ne_inr⟩
        · exact (not_le_of_gt hmb (hmGreatest hyb)).elim
    rcases exists_order_nbhd hLcl.isOpen_compl hm_notL with hU | ⟨a, ham, hU⟩ | ⟨b, hmb, hU⟩ |
        ⟨a, b, ham, hmb, hU⟩
    · have : Sum.inl (β := Y) 0 ∈ Lᶜ := hU ▸ mem_univ _
      exact this ⟨0, rfl⟩
    · exact hU (ham.trans (hLgt 0)) ⟨0, rfl⟩
    · obtain ⟨x, hx⟩ := hb_ex b hmb
      exact hU hx ⟨x, rfl⟩
    · obtain ⟨x, hx⟩ := hb_ex b hmb
      exact hU ⟨ham.trans (hLgt x), hx⟩ ⟨x, rfl⟩

/-! ### Uniform cones -/

/-- The uniform cone over a countable-dimensional space is countable-dimensional. -/
theorem uniformCone_countableDimensional [CountableDimensionalSpace X] :
    CountableDimensionalSpace (UniformCone X) := by
  let S : ℕ → Set (UniformCone X) := fun n ↦
    if n = 0 then {UniformCone.apex} else range UniformCone.of
  refine countableDimensional_of_countable_union (S := S) ?_ fun n ↦ ?_
  · ext z
    simp only [mem_iUnion, mem_univ, iff_true, S]
    cases z with
    | none => exact ⟨0, by simp only [↓reduceIte]; rfl⟩
    | some p => exact ⟨1, by simp only [one_ne_zero, ↓reduceIte]; exact ⟨p, rfl⟩⟩
  · by_cases hn : n = 0
    · subst hn
      have hS0 : S 0 = {UniformCone.apex} := rfl
      rw [hS0]
      have _ : Subsingleton ({UniformCone.apex} : Set (UniformCone X)) :=
        (Set.subsingleton_coe _).2 subsingleton_singleton
      exact countableDimensional_of_subsingleton
    · have hSn : S n = range UniformCone.of := ite_eq_right hn
      rw [hSn]
      have _ : EmbeddableInRealLine ℝ := ⟨id, Topology.IsEmbedding.id⟩
      have _ : DimAtMostOneSpace ℝ := embeddableInRealLine_dimAtMostOne
      have _ : CountableDimensionalSpace ConeHeight :=
        have _ : CountableDimensionalSpace ℝ :=
          dimAtMostOne_secondCountable_regular_countableDimensional
        countableDimensionalSpace_of_isEmbedding
          (f := Subtype.val) Topology.IsEmbedding.subtypeVal
      have _ : CountableDimensionalSpace (X × ConeHeight) := prod_countableDimensional
      exact Homeomorph.countableDimensionalSpace_of_homeomorph
        UniformCone.isOpenEmbedding_of.isEmbedding.toHomeomorph

/-! ### Retracts, products, sigma types, dense injective sequences, and normed-space CDH -/

/-- A retract of a contractible space is contractible. -/
theorem not_contractible_of_retract {i : Y → X} {r : X → Y}
    (hi : Continuous i) (hr : Continuous r) (hri : ∀ y, r (i y) = y)
    (hY : ¬ContractibleSpace Y) : ¬ContractibleSpace X := fun _ ↦ by
  apply hY
  rw [contractible_iff_id_nullhomotopic]
  let i' : C(Y, X) := ⟨i, hi⟩
  let r' : C(X, Y) := ⟨r, hr⟩
  have hX : (ContinuousMap.id X).Nullhomotopic := id_nullhomotopic X
  have hcomp : (r'.comp ((ContinuousMap.id X).comp i')).Nullhomotopic :=
    (hX.comp_left i').comp_right r'
  have heq : r'.comp ((ContinuousMap.id X).comp i') = ContinuousMap.id Y := by
    ext y; exact hri y
  rwa [heq] at hcomp

/-- In the product of two nontrivial preconnected spaces, every point-complement is preconnected. -/
theorem prod_compl_singleton_preconnected [PreconnectedSpace X] [PreconnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] (p : X × Y) : IsPreconnected ({p}ᶜ : Set (X × Y)) := by
  obtain ⟨a, ha⟩ := exists_ne p.1
  obtain ⟨b, hb⟩ := exists_ne p.2
  let col (x : X) : Set (X × Y) := {x} ×ˢ univ
  let row (y : Y) : Set (X × Y) := univ ×ˢ {y}
  have hcol (x : X) : IsPreconnected (col x) := isPreconnected_singleton.prod isPreconnected_univ
  have hrow (y : Y) : IsPreconnected (row y) := isPreconnected_univ.prod isPreconnected_singleton
  refine isPreconnected_of_forall (a, b) fun ⟨x, y⟩ hxy ↦ ?_
  by_cases hx : x = p.1
  · have hy : y ≠ p.2 := fun h ↦ hxy (Prod.ext hx h)
    refine ⟨col a ∪ row y, union_subset
      (fun z hz he ↦ ha ((mem_singleton_iff.1 hz.1).symm.trans (congrArg Prod.fst he)))
      (fun z hz he ↦ hy ((mem_singleton_iff.1 hz.2).symm.trans (congrArg Prod.snd he))),
      Or.inl ⟨rfl, trivial⟩, Or.inr ⟨trivial, rfl⟩,
      (hcol a).union (a, y) ⟨rfl, trivial⟩ ⟨trivial, rfl⟩ (hrow y)⟩
  · refine ⟨row b ∪ col x, union_subset
      (fun z hz he ↦ hb ((mem_singleton_iff.1 hz.2).symm.trans (congrArg Prod.snd he)))
      (fun z hz he ↦ hx ((mem_singleton_iff.1 hz.1).symm.trans (congrArg Prod.fst he))),
      Or.inl ⟨trivial, rfl⟩, Or.inr ⟨rfl, trivial⟩,
      (hrow b).union (x, b) ⟨trivial, rfl⟩ ⟨rfl, trivial⟩ (hcol x)⟩

/-- Every nonempty second-countable `T₁` space without isolated points admits an injective sequence
with dense range. -/
theorem exists_injective_dense_seq [SecondCountableTopology X] [T1Space X] [Nonempty X]
    (hnoIso : ¬HasIsolatedPoint X) : ∃ d : ℕ → X, Injective d ∧ Dense (range d) := by
  classical
  obtain ⟨B, hBc, -, hBbas⟩ := exists_countable_basis X
  let Bne : Set (Set X) := {U ∈ B | U.Nonempty}
  have hBne_c : Bne.Countable := hBc.mono fun _ h ↦ h.1
  have hBne_ne : Bne.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨U, hUB, hxU, _⟩ := hBbas.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨U, hUB, x, hxU⟩
  obtain ⟨U, hUrange⟩ := hBne_c.exists_eq_range hBne_ne
  have hUmem : ∀ n, U n ∈ Bne := fun n ↦ hUrange ▸ ⟨n, rfl⟩
  have hUopen : ∀ n, IsOpen (U n) := fun n ↦ hBbas.isOpen (hUmem n).1
  have hUinf : ∀ n, (U n).Infinite := fun n hfin ↦ by
    obtain ⟨x, hxU⟩ := (hUmem n).2
    have hcl : IsClosed (U n \ {x}) := (hfin.subset sdiff_subset).isClosed
    have hx_open : IsOpen ({x} : Set X) := by
      have heq : ({x} : Set X) = U n ∩ (U n \ {x})ᶜ := by
        ext z
        simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, Set.mem_sdiff]
        constructor
        · rintro rfl; exact ⟨hxU, fun h ↦ h.2 rfl⟩
        · rintro ⟨hzU, h⟩; by_contra hne; exact h ⟨hzU, hne⟩
      rw [heq]
      exact (hUopen n).inter hcl.isOpen_compl
    exact hnoIso ⟨⟨x, hx_open⟩⟩
  have hstep : ∀ (n : ℕ) (S : Finset X), ∃ x ∈ U n, x ∉ S := fun n S ↦
    ((hUinf n).sdiff S.finite_toSet).nonempty
  let d : ℕ → X := Nat.lt_wfRel.wf.fix fun n rec ↦
    (hstep n ((Finset.range n).attach.image
      fun k ↦ rec k.val (Finset.mem_range.1 k.property))).choose
  have hd_spec : ∀ n : ℕ, d n ∈ U n ∧ ∀ k < n, d n ≠ d k := fun n ↦ by
    have heq : d n = (hstep n ((Finset.range n).attach.image fun k ↦ d k.val)).choose := by
      simpa [d] using WellFounded.fix_eq Nat.lt_wfRel.wf
        (fun m rec ↦ (hstep m ((Finset.range m).attach.image fun k ↦
          rec k.val (Finset.mem_range.1 k.property))).choose) n
    have hspec := (hstep n ((Finset.range n).attach.image fun k ↦ d k.val)).choose_spec
    rw [← heq] at hspec
    refine ⟨hspec.1, fun k hk heq' ↦ hspec.2 ?_⟩
    rw [Finset.mem_image]
    exact ⟨⟨k, Finset.mem_range.2 hk⟩, Finset.mem_attach _ _, heq'.symm⟩
  refine ⟨d, fun i j hij ↦ ?_, ?_⟩
  · by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact (hd_spec j).2 i hlt hij.symm
    · exact (hd_spec i).2 j hgt hij
  · rw [dense_iff_inter_open]
    intro V hVo ⟨x, hxV⟩
    obtain ⟨W, hWB, hxW, hWV⟩ := hBbas.exists_subset_of_mem_open hxV hVo
    have hWmem : W ∈ range U := hUrange ▸ ⟨hWB, x, hxW⟩
    obtain ⟨n, rfl⟩ := hWmem
    exact ⟨d n, hWV (hd_spec n).1, n, rfl⟩

/-- A countable disjoint union of totally path-disconnected spaces is totally path-disconnected. -/
theorem sigma_totallyPathDisconnected {F : ℕ → Type*} [∀ n, TopologicalSpace (F n)]
    [∀ n, TotallyPathDisconnectedSpace (F n)] : TotallyPathDisconnectedSpace (Σ n : ℕ, F n) := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  have hfst_cont : Continuous (Sigma.fst : (Σ n : ℕ, F n) → ℕ) :=
    continuous_def.2 fun s _ ↦ isOpen_sigma_iff.2 fun i ↦ by
      by_cases hi : i ∈ s
      · have : (Sigma.mk i ⁻¹' (Sigma.fst ⁻¹' s) : Set (F i)) = univ := by ext _; simp only [
          mem_preimage, hi, mem_univ]
        rw [this]; exact isOpen_univ
      · have : (Sigma.mk i ⁻¹' (Sigma.fst ⁻¹' s) : Set (F i)) = ∅ := by ext _; simp only [
          mem_preimage, hi, mem_empty_iff_false]
        rw [this]; exact isOpen_empty
  have hcomp : IsPreconnected (range (Sigma.fst ∘ p)) :=
    isPreconnected_range (hfst_cont.comp p.continuous)
  have hfst : x.1 = y.1 := by
    have hx : x.1 ∈ range (Sigma.fst ∘ p) := ⟨0, by simp only [comp_apply, Path.source]⟩
    have hy : y.1 ∈ range (Sigma.fst ∘ p) := ⟨1, by simp only [comp_apply, Path.target]⟩
    exact TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hcomp hx hy
  rcases x with ⟨n, a⟩
  rcases y with ⟨m, b⟩
  dsimp only at hfst
  subst hfst
  have hp_fst : ∀ t : unitInterval, (p t).1 = n := fun t ↦ by
    have ht : (p t).1 ∈ range (Sigma.fst ∘ p) := ⟨t, rfl⟩
    have h0 : n ∈ range (Sigma.fst ∘ p) := ⟨0, by simp only [comp_apply, Path.source]⟩
    exact TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hcomp ht h0
  let q : unitInterval → F n := fun t ↦ (hp_fst t).symm ▸ (p t).2
  have hq_eq : ∀ t, Sigma.mk n (q t) = p t := fun t ↦ by
    apply Sigma.ext
    · exact (hp_fst t).symm
    · dsimp only [q]; rw [eqRec_heq_iff]
  have hq_cont : Continuous q := by
    refine (Topology.IsOpenEmbedding.sigmaMk (σ := F) (i := n)).isInducing.continuous_iff.2 ?_
    simpa only [comp_def, hq_eq] using p.continuous
  have hq0 : q 0 = a := by
    have h := hq_eq 0
    rw [p.source] at h
    exact eq_of_heq (Sigma.mk.inj h).2
  have hq1 : q 1 = b := by
    have h := hq_eq 1
    rw [p.target] at h
    exact eq_of_heq (Sigma.mk.inj h).2
  have hab : a = b :=
    TotallyPathDisconnectedSpace.eq_of_joined a b ⟨⟨⟨q, hq_cont⟩, hq0, hq1⟩⟩
  subst hab
  rfl

/-- Any finite power of a countable-dimensional space is countable-dimensional. -/
theorem fin_countableDimensional [CountableDimensionalSpace X] (n : ℕ) :
    CountableDimensionalSpace (Fin n → X) := by
  induction n with
  | zero => exact countableDimensional_of_subsingleton
  | succ k ih =>
    have _ : CountableDimensionalSpace (Fin k → X) := ih
    have _ : CountableDimensionalSpace (X × (Fin k → X)) := prod_countableDimensional
    let e : (X × (Fin k → X)) ≃ₜ (Fin (k + 1) → X) :=
      { toFun := fun p ↦ Fin.cons p.1 p.2
        invFun := fun f ↦ (f 0, fun i ↦ f i.succ)
        left_inv := fun ⟨a, f⟩ ↦ by ext <;> simp
        right_inv := fun f ↦ by
          funext i
          refine Fin.cases ?_ (fun j ↦ ?_) i <;> simp
        continuous_toFun := continuous_pi fun i ↦ by
          refine Fin.cases ?_ (fun j ↦ ?_) i
          · exact continuous_fst
          · exact (continuous_apply j).comp continuous_snd
        continuous_invFun :=
          (continuous_apply 0).prodMk (continuous_pi fun j ↦ continuous_apply j.succ) }
    exact Homeomorph.countableDimensionalSpace_of_homeomorph e

/-! ### Complete normed-space bump homeomorphisms and two-color CDH -/

section NormedCDH

open scoped NNReal

/-- Radial tent bump function on a normed space. -/
private noncomputable def radialBump {E : Type*} [NormedAddCommGroup E] (x₀ : E) (r : ℝ)
    (z : E) : ℝ :=
  max 0 (1 - ‖z - x₀‖ / r)

private lemma continuous_radialBump {E : Type*} [NormedAddCommGroup E] (x₀ : E) (r : ℝ) :
    Continuous (radialBump x₀ r) :=
  continuous_const.max
    (continuous_const.sub ((continuous_id.sub continuous_const).norm.div_const r))

private lemma radialBump_self {E : Type*} [NormedAddCommGroup E] (x₀ : E) (r : ℝ) :
    radialBump x₀ r x₀ = 1 := by
  simp only [radialBump, sub_self, norm_zero, zero_div, sub_zero, zero_le_one, sup_of_le_right]

private lemma radialBump_eq_zero_of_notMem_ball {E : Type*} [NormedAddCommGroup E]
    (x₀ : E) {r : ℝ} (hr : 0 < r) {z : E} (hz : z ∉ Metric.ball x₀ r) :
    radialBump x₀ r z = 0 := by
  rw [Metric.mem_ball, dist_eq_norm, not_lt] at hz
  have h1 : 1 ≤ ‖z - x₀‖ / r := (one_le_div hr).2 hz
  exact max_eq_left (by linarith)

private lemma abs_radialBump_sub_le {E : Type*} [NormedAddCommGroup E]
    (x₀ : E) {r : ℝ} (hr : 0 < r) (z w : E) :
    |radialBump x₀ r z - radialBump x₀ r w| ≤ ‖z - w‖ / r := by
  have h1 : |radialBump x₀ r z - radialBump x₀ r w| ≤
      |(1 - ‖z - x₀‖ / r) - (1 - ‖w - x₀‖ / r)| := by
    rw [radialBump, radialBump, max_comm 0, max_comm 0]
    exact abs_max_sub_max_le_abs _ _ _
  have h2 : (1 - ‖z - x₀‖ / r) - (1 - ‖w - x₀‖ / r) = (‖w - x₀‖ - ‖z - x₀‖) / r := by ring
  rw [h2, abs_div, abs_of_pos hr] at h1
  have h3 : |‖w - x₀‖ - ‖z - x₀‖| ≤ ‖z - w‖ := by
    have h4 := abs_norm_sub_norm_le (w - x₀) (z - x₀)
    have heq : (w - x₀) - (z - x₀) = w - z := by abel
    rw [heq, norm_sub_rev w z] at h4
    exact h4
  exact h1.trans (div_le_div_of_nonneg_right h3 hr.le)

/-- Banach-perturbation bump homeomorphism on any complete real normed space, moving `x₀` to
`x₀ + v` and fixing the complement of `Metric.ball x₀ r` whenever `‖v‖ ≤ r / 2`. -/
private noncomputable def normedBumpHomeomorph {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (x₀ : E) (r : ℝ) (hr : 0 < r) (v : E) (hv : ‖v‖ ≤ r / 2) : E ≃ₜ E := by
  let f : E → E := fun z ↦ z + radialBump x₀ r z • v
  have hlip_pert : ∀ z w : E, ‖radialBump x₀ r z • v - radialBump x₀ r w • v‖ ≤
      (1 / 2 : ℝ) * ‖z - w‖ := by
    intro z w
    rw [← sub_smul, norm_smul, Real.norm_eq_abs]
    have h1 := abs_radialBump_sub_le x₀ hr z w
    calc |radialBump x₀ r z - radialBump x₀ r w| * ‖v‖
        ≤ (‖z - w‖ / r) * (r / 2) :=
          mul_le_mul h1 hv (norm_nonneg v) (div_nonneg (norm_nonneg _) hr.le)
      _ = (1 / 2 : ℝ) * ‖z - w‖ := by field_simp [hr.ne']
  let T : E → E → E := fun y z ↦ y - radialBump x₀ r z • v
  have hT_contr : ∀ y : E, ContractingWith (1 / 2 : ℝ≥0) (T y) := by
    intro y
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun z w ↦ ?_⟩
    rw [dist_eq_norm, dist_eq_norm]
    have heq : T y z - T y w = -(radialBump x₀ r z • v - radialBump x₀ r w • v) := by
      dsimp only [T]; abel
    rw [heq, norm_neg]
    exact hlip_pert z w
  have _ : Nonempty E := ⟨x₀⟩
  let g : E → E := fun y ↦ (hT_contr y).fixedPoint (T y)
  have hright : ∀ y : E, f (g y) = y := fun y ↦ by
    have hfix : y - radialBump x₀ r (g y) • v = g y := (hT_contr y).fixedPoint_isFixedPt
    change g y + radialBump x₀ r (g y) • v = y
    exact (eq_add_of_sub_eq hfix).symm
  have hleft : ∀ z : E, g (f z) = z := fun z ↦ by
    have hfix : IsFixedPt (T (f z)) z := by
      change f z - radialBump x₀ r z • v = z
      dsimp only [f]; abel
    exact ((hT_contr (f z)).fixedPoint_unique hfix).symm
  have hf_cont : Continuous f :=
    continuous_id.add ((continuous_radialBump x₀ r).smul continuous_const)
  have hg_cont : Continuous g := by
    refine LipschitzWith.continuous (K := 2) (LipschitzWith.of_dist_le_mul fun y₁ y₂ ↦ ?_)
    rw [dist_eq_norm, dist_eq_norm]
    have h1 : g y₁ = y₁ - radialBump x₀ r (g y₁) • v := ((hT_contr y₁).fixedPoint_isFixedPt).symm
    have h2 : g y₂ = y₂ - radialBump x₀ r (g y₂) • v := ((hT_contr y₂).fixedPoint_isFixedPt).symm
    have heq : g y₁ - g y₂ =
        (y₁ - y₂) - (radialBump x₀ r (g y₁) • v - radialBump x₀ r (g y₂) • v) := by
      conv_lhs => rw [h1, h2]
      abel
    have hle : ‖g y₁ - g y₂‖ ≤ ‖y₁ - y₂‖ + (1 / 2 : ℝ) * ‖g y₁ - g y₂‖ :=
      calc ‖g y₁ - g y₂‖
          = ‖(y₁ - y₂) - (radialBump x₀ r (g y₁) • v - radialBump x₀ r (g y₂) • v)‖ :=
            congrArg norm heq
        _ ≤ ‖y₁ - y₂‖ + ‖radialBump x₀ r (g y₁) • v - radialBump x₀ r (g y₂) • v‖ :=
            norm_sub_le _ _
        _ ≤ ‖y₁ - y₂‖ + (1 / 2 : ℝ) * ‖g y₁ - g y₂‖ :=
            add_le_add le_rfl (hlip_pert (g y₁) (g y₂))
    norm_num
    linarith
  exact
    { toFun := f
      invFun := g
      left_inv := hleft
      right_inv := hright
      continuous_toFun := hf_cont
      continuous_invFun := hg_cont }

/-- Every complete real normed space satisfies the local bump homeomorphism property. -/
theorem local_bump_of_complete_normedSpace {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (x₀ : E) (U : Set E) (hUo : IsOpen U) (hx₀U : x₀ ∈ U) :
    ∃ V : Set E, IsOpen V ∧ x₀ ∈ V ∧ V ⊆ U ∧
      ∀ y ∈ V, ∃ h : E ≃ₜ E, h x₀ = y ∧ ∀ z ∉ U, h z = z := by
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hUo x₀ hx₀U
  refine ⟨Metric.ball x₀ (r / 2), Metric.isOpen_ball, Metric.mem_ball_self (half_pos hr),
    (Metric.ball_subset_ball (by linarith)).trans hball, fun y hy ↦ ?_⟩
  have hv : ‖y - x₀‖ ≤ r / 2 := (dist_eq_norm y x₀ ▸ Metric.mem_ball.1 hy).le
  refine ⟨normedBumpHomeomorph x₀ r hr (y - x₀) hv, ?_, fun z hz ↦ ?_⟩
  · change x₀ + radialBump x₀ r x₀ • (y - x₀) = y
    rw [radialBump_self, one_smul]; abel
  · change z + radialBump x₀ r z • (y - x₀) = z
    rw [radialBump_eq_zero_of_notMem_ball x₀ hr (fun hzball ↦ hz (hball hzball)), zero_smul,
      add_zero]

/-- Every complete real normed space is countable dense homogeneous. -/
theorem cdh_of_complete_normedSpace (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] : CountableDenseHomogeneousSpace E :=
  cdh_of_local_bump_homeomorphs (local_bump_of_complete_normedSpace (E := E))

private lemma homeomorph_support_props {Z : Type*} [TopologicalSpace Z] {U : Set Z}
    (h : Z ≃ₜ Z) (hsupp : ∀ z ∉ U, h z = z) :
    (∀ z ∉ U, h.symm z = z) ∧ (∀ z ∈ U, h z ∈ U) ∧ (∀ z ∈ U, h.symm z ∈ U) := by
  have hsymm : ∀ z ∉ U, h.symm z = z := fun z hz ↦ h.injective (by simpa using (hsupp z hz).symm)
  refine ⟨hsymm, fun z hz ↦ by_contra fun hhz ↦ ?_, fun z hz ↦ by_contra fun hhz ↦ ?_⟩
  · exact hhz ((h.injective (hsupp (h z) hhz)).symm ▸ hz)
  · exact hhz ((h.symm.injective (hsymm (h.symm z) hhz)).symm ▸ hz)

private lemma twoColor_step_extend {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (H : E ≃ₜ E) (A : Finset E) {D : Set E} (hDd : Dense D)
    {a : E} (haA : a ∉ A) {ε : ℝ} (hε : 0 < ε) :
    ∃ (H' : E ≃ₜ E) (b : E), b ∈ D ∧ H' a = b ∧ (∀ x ∈ A, H' x = H x) ∧
      (∀ x : E, dist (H' x) (H x) < ε) ∧ (∀ y : E, dist (H'.symm y) (H.symm y) < ε) := by
  classical
  let x₀ : E := H a
  let B : Finset E := A.image H
  have hx₀B : x₀ ∉ (B : Set E) := fun hmem ↦ by
    rw [Finset.mem_coe, Finset.mem_image] at hmem
    obtain ⟨a', ha'A, ha'eq⟩ := hmem
    exact haA (H.injective ha'eq ▸ ha'A)
  let U : Set E :=
    Metric.ball x₀ (ε / 2) ∩ (H.symm ⁻¹' Metric.ball a (ε / 2)) ∩ (B : Set E)ᶜ
  have hUo : IsOpen U :=
    (Metric.isOpen_ball.inter (Metric.isOpen_ball.preimage H.symm.continuous)).inter
      B.finite_toSet.isClosed.isOpen_compl
  have hx₀U : x₀ ∈ U :=
    ⟨⟨Metric.mem_ball_self (half_pos hε), by
        simpa [x₀, Metric.mem_ball] using half_pos hε⟩, hx₀B⟩
  obtain ⟨V, hVo, hx₀V, _, hVbump⟩ := local_bump_of_complete_normedSpace x₀ U hUo hx₀U
  obtain ⟨b, hbV, hbD⟩ := hDd.inter_open_nonempty V hVo ⟨x₀, hx₀V⟩
  obtain ⟨h, hhx₀, hsupp⟩ := hVbump b hbV
  obtain ⟨hsupp_symm, hmaps, hmaps_symm⟩ := homeomorph_support_props h hsupp
  refine ⟨H.trans h, b, hbD, by simp only [Homeomorph.trans_apply, hhx₀, x₀], ?_, ?_, ?_⟩
  · intro x hxA
    have hxB : H x ∈ (B : Set E) := Finset.mem_coe.2 (Finset.mem_image_of_mem H hxA)
    simp only [Homeomorph.trans_apply, hsupp (H x) (fun hU ↦ hU.2 hxB)]
  · intro x
    simp only [Homeomorph.trans_apply]
    by_cases hxU : H x ∈ U
    · calc dist (h (H x)) (H x) ≤ dist (h (H x)) x₀ + dist x₀ (H x) := dist_triangle _ _ _
        _ = dist (h (H x)) x₀ + dist (H x) x₀ := by rw [dist_comm x₀]
        _ < ε / 2 + ε / 2 := add_lt_add (hmaps (H x) hxU).1.1 hxU.1.1
        _ = ε := add_halves ε
    · rw [hsupp (H x) hxU, dist_self]; exact hε
  · intro y
    simp only [Homeomorph.symm_trans_apply]
    by_cases hyU : y ∈ U
    · calc dist (H.symm (h.symm y)) (H.symm y)
          ≤ dist (H.symm (h.symm y)) a + dist a (H.symm y) := dist_triangle _ _ _
        _ = dist (H.symm (h.symm y)) a + dist (H.symm y) a := by rw [dist_comm a]
        _ < ε / 2 + ε / 2 := add_lt_add (hmaps_symm y hyU).1.2 hyU.1.2
        _ = ε := add_halves ε
    · rw [hsupp_symm y hyU, dist_self]; exact hε

private lemma exists_uniform_limit_half_pow {E : Type*} [MetricSpace E] [CompleteSpace E]
    {f : ℕ → E → E} (hcont : ∀ n, Continuous (f n))
    (hstep : ∀ n x, dist (f (n + 1) x) (f n x) ≤ (1 / 2 : ℝ) ^ n) :
    ∃ g : E → E, Continuous g ∧
      (∀ x, Filter.Tendsto (fun n ↦ f n x) Filter.atTop (𝓝 (g x))) ∧
      (∀ m x, dist (f m x) (g x) ≤ 2 * (1 / 2 : ℝ) ^ m) := by
  have hdist_le : ∀ m d x, dist (f m x) (f (m + d) x) ≤
      2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ d) := by
    intro m d
    induction d with
    | zero => intro x; simp only [add_zero, dist_self, one_div, inv_pow, pow_zero, sub_self,
        mul_zero, Std.le_refl]
    | succ d ih =>
      intro x
      have h2 : dist (f (m + d) x) (f (m + d + 1) x) ≤ (1 / 2 : ℝ) ^ (m + d) := by
        rw [dist_comm]; exact hstep (m + d) x
      calc dist (f m x) (f (m + (d + 1)) x)
          ≤ dist (f m x) (f (m + d) x) + dist (f (m + d) x) (f (m + d + 1) x) :=
            dist_triangle _ _ _
        _ ≤ 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ d) + (1 / 2 : ℝ) ^ (m + d) :=
            add_le_add (ih x) h2
        _ = 2 * (1 / 2 : ℝ) ^ m * (1 - (1 / 2 : ℝ) ^ (d + 1)) := by rw [pow_add, pow_succ]; ring
  have hbound : ∀ m n x, m ≤ n → dist (f m x) (f n x) ≤ 2 * (1 / 2 : ℝ) ^ m := by
    intro m n x hmn
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hmn
    have h := hdist_le m d x
    have hpos : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ d := by positivity
    have hmpos : (0 : ℝ) ≤ 2 * (1 / 2 : ℝ) ^ m := by positivity
    nlinarith
  have htend0 : Filter.Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) Filter.atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
      (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
  have hcauchy : ∀ x : E, CauchySeq (fun n ↦ f n x) := fun x ↦ by
    rw [Metric.cauchySeq_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    have hNlt : 2 * (1 / 2 : ℝ) ^ N < ε / 2 := by
      have := hN N le_rfl
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this; exact this
    calc dist (f m x) (f n x) ≤ dist (f m x) (f N x) + dist (f N x) (f n x) := dist_triangle _ _ _
      _ = dist (f N x) (f m x) + dist (f N x) (f n x) := by rw [dist_comm (f m x)]
      _ < ε / 2 + ε / 2 := by linarith [hbound N m x hm, hbound N n x hn]
      _ = ε := add_halves ε
  choose g hg using fun x ↦ cauchySeq_tendsto_of_complete (hcauchy x)
  have hlim_bound : ∀ m x, dist (f m x) (g x) ≤ 2 * (1 / 2 : ℝ) ^ m := fun m x ↦
    le_of_tendsto (tendsto_const_nhds.dist (hg x))
      (Filter.eventually_atTop.2 ⟨m, fun n hn ↦ hbound m n x hn⟩)
  have hg_cont : Continuous g := by
    rw [Metric.continuous_iff]
    intro x ε hε
    obtain ⟨m, hm⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 3) (by linarith)
    have hmlt : 2 * (1 / 2 : ℝ) ^ m < ε / 3 := by
      have := hm m le_rfl
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this; exact this
    obtain ⟨δ, hδpos, hδ⟩ := (Metric.continuous_iff.1 (hcont m)) x (ε / 3) (by linarith)
    refine ⟨δ, hδpos, fun y hy ↦ ?_⟩
    have h1 : dist (g y) (f m y) ≤ 2 * (1 / 2 : ℝ) ^ m := by rw [dist_comm]; exact hlim_bound m y
    have h2 : dist (f m y) (f m x) < ε / 3 := hδ y hy
    have h3 : dist (f m x) (g x) ≤ 2 * (1 / 2 : ℝ) ^ m := hlim_bound m x
    calc dist (g y) (g x) ≤ dist (g y) (f m y) + dist (f m y) (g x) := dist_triangle _ _ _
      _ ≤ dist (g y) (f m y) + (dist (f m y) (f m x) + dist (f m x) (g x)) :=
          add_le_add le_rfl (dist_triangle _ _ _)
      _ < ε := by linarith
  exact ⟨g, hg_cont, hg, hlim_bound⟩

private structure TwoColorState (E : Type*) [TopologicalSpace E] (D₁ D₂ Q : Set E) where
  H : E ≃ₜ E
  A₁ : Finset E
  B₁ : Finset E
  A₂ : Finset E
  B₂ : Finset E
  hA₁ : ∀ x ∈ A₁, x ∈ D₁
  hB₁ : ∀ y ∈ B₁, y ∈ D₂
  hA₂ : ∀ x ∈ A₂, x ∈ Q
  hB₂ : ∀ y ∈ B₂, y ∈ Q
  hmap₁ : ∀ x, x ∈ A₁ ↔ H x ∈ B₁
  hmap₂ : ∀ x, x ∈ A₂ ↔ H x ∈ B₂

private def TwoColorState.symm {E : Type*} [TopologicalSpace E] {D₁ D₂ Q : Set E}
    (s : TwoColorState E D₁ D₂ Q) : TwoColorState E D₂ D₁ Q where
  H := s.H.symm
  A₁ := s.B₁
  B₁ := s.A₁
  A₂ := s.B₂
  B₂ := s.A₂
  hA₁ := s.hB₁
  hB₁ := s.hA₁
  hA₂ := s.hB₂
  hB₂ := s.hA₂
  hmap₁ y := by
    have h := s.hmap₁ (s.H.symm y)
    rw [s.H.apply_symm_apply] at h
    exact h.symm
  hmap₂ y := by
    have h := s.hmap₂ (s.H.symm y)
    rw [s.H.apply_symm_apply] at h
    exact h.symm

private lemma twoColor_step_color1_fwd {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [DecidableEq E] {D₁ D₂ Q₁ : Set E} (hD₂d : Dense D₂)
    (hdisj₁ : Disjoint D₁ Q₁)
    (H : E ≃ₜ E) (A₁ B₁ A₂ B₂ : Finset E)
    (hA₁ : ∀ x ∈ A₁, x ∈ D₁) (hB₁ : ∀ y ∈ B₁, y ∈ D₂)
    (hA₂ : ∀ x ∈ A₂, x ∈ Q₁)
    (hmap₁ : ∀ x, x ∈ A₁ ↔ H x ∈ B₁) (hmap₂ : ∀ x, x ∈ A₂ ↔ H x ∈ B₂)
    {a : E} (ha : a ∈ D₁) (k : ℕ) :
    ∃ (H' : E ≃ₜ E) (A₁' B₁' : Finset E),
      a ∈ A₁' ∧ (∀ x ∈ A₁', x ∈ D₁) ∧ (∀ y ∈ B₁', y ∈ D₂) ∧
      (∀ x, x ∈ A₁' ↔ H' x ∈ B₁') ∧ (∀ x, x ∈ A₂ ↔ H' x ∈ B₂) ∧
      (∀ x ∈ A₁ ∪ A₂, x ∈ A₁' ∪ A₂ ∧ H' x = H x) ∧
      (∀ y ∈ B₁ ∪ B₂, y ∈ B₁' ∪ B₂ ∧ H'.symm y = H.symm y) ∧
      (∀ x, dist (H' x) (H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (H'.symm y) (H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  classical
  by_cases hmem : a ∈ A₁
  · exact ⟨H, A₁, B₁, hmem, hA₁, hB₁, hmap₁, hmap₂,
      fun x hx ↦ ⟨hx, rfl⟩, fun y hy ↦ ⟨hy, rfl⟩,
      fun _ ↦ by simp, fun _ ↦ by simp⟩
  · have ha_not : a ∉ A₁ ∪ A₂ := fun h ↦ by
      rcases Finset.mem_union.1 h with h1 | h2
      · exact hmem h1
      · exact Set.disjoint_left.1 hdisj₁ ha (hA₂ a h2)
    obtain ⟨H', b, hbD₂, hHa, hfix, hd1, hd2⟩ :=
      twoColor_step_extend H (A₁ ∪ A₂) hD₂d ha_not
        (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ k)
    have hfixB : ∀ y ∈ B₁ ∪ B₂, H'.symm y = H.symm y := fun y hy ↦ by
      have hx : H.symm y ∈ A₁ ∪ A₂ := by
        rcases Finset.mem_union.1 hy with h1 | h2
        · exact Finset.mem_union_left _ ((hmap₁ _).2 (by simpa using h1))
        · exact Finset.mem_union_right _ ((hmap₂ _).2 (by simpa using h2))
      exact H'.injective (by rw [H'.apply_symm_apply, hfix _ hx, H.apply_symm_apply])
    refine ⟨H', insert a A₁, insert b B₁, Finset.mem_insert_self a A₁, ?_, ?_, ?_, ?_,
      ?_, ?_, fun x ↦ (hd1 x).le, fun y ↦ (hd2 y).le⟩
    · intro x hx; rcases Finset.mem_insert.1 hx with rfl | hx'; exacts [ha, hA₁ x hx']
    · intro y hy; rcases Finset.mem_insert.1 hy with rfl | hy'; exacts [hbD₂, hB₁ y hy']
    · intro x
      simp only [Finset.mem_insert]
      constructor
      · rintro (rfl | hx)
        · exact Or.inl hHa
        · rw [hfix x (Finset.mem_union_left _ hx)]; exact Or.inr ((hmap₁ x).1 hx)
      · rintro (hxb | hx)
        · exact Or.inl (H'.injective (hxb.trans hHa.symm))
        · have hy := hfixB (H' x) (Finset.mem_union_left _ hx)
          rw [H'.symm_apply_apply] at hy
          exact Or.inr ((hmap₁ x).2 (by rw [hy, H.apply_symm_apply]; exact hx))
    · intro x
      constructor
      · intro hx; rw [hfix x (Finset.mem_union_right _ hx)]; exact (hmap₂ x).1 hx
      · intro hx
        have hy := hfixB (H' x) (Finset.mem_union_right _ hx)
        rw [H'.symm_apply_apply] at hy
        exact (hmap₂ x).2 (by rw [hy, H.apply_symm_apply]; exact hx)
    · intro x hx
      refine ⟨?_, hfix x hx⟩
      rcases Finset.mem_union.1 hx with h1 | h2
      · exact Finset.mem_union_left _ (Finset.mem_insert_of_mem h1)
      · exact Finset.mem_union_right _ h2
    · intro y hy
      refine ⟨?_, hfixB y hy⟩
      rcases Finset.mem_union.1 hy with h1 | h2
      · exact Finset.mem_union_left _ (Finset.mem_insert_of_mem h1)
      · exact Finset.mem_union_right _ h2

private lemma twoColor_step_D1 {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [DecidableEq E] {D₁ D₂ Q : Set E} (hD₂d : Dense D₂) (hdisj₁ : Disjoint D₁ Q)
    (s : TwoColorState E D₁ D₂ Q) {a : E} (ha : a ∈ D₁) (k : ℕ) :
    ∃ s' : TwoColorState E D₁ D₂ Q, a ∈ s'.A₁ ∧
      (∀ x ∈ s.A₁ ∪ s.A₂, x ∈ s'.A₁ ∪ s'.A₂ ∧ s'.H x = s.H x) ∧
      (∀ y ∈ s.B₁ ∪ s.B₂, y ∈ s'.B₁ ∪ s'.B₂ ∧ s'.H.symm y = s.H.symm y) ∧
      (∀ x, dist (s'.H x) (s.H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (s'.H.symm y) (s.H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  obtain ⟨H', A₁', B₁', ha', hA₁', hB₁', hm₁, hm₂, hfixA, hfixB, hd1, hd2⟩ :=
    twoColor_step_color1_fwd hD₂d hdisj₁ s.H s.A₁ s.B₁ s.A₂ s.B₂
      s.hA₁ s.hB₁ s.hA₂ s.hmap₁ s.hmap₂ ha k
  exact ⟨⟨H', A₁', B₁', s.A₂, s.B₂, hA₁', hB₁', s.hA₂, s.hB₂, hm₁, hm₂⟩,
    ha', hfixA, hfixB, hd1, hd2⟩

private lemma twoColor_step_D2 {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [DecidableEq E] {D₁ D₂ Q : Set E} (hD₁d : Dense D₁) (hdisj₂ : Disjoint D₂ Q)
    (s : TwoColorState E D₁ D₂ Q) {b : E} (hb : b ∈ D₂) (k : ℕ) :
    ∃ s' : TwoColorState E D₁ D₂ Q, b ∈ s'.B₁ ∧
      (∀ x ∈ s.A₁ ∪ s.A₂, x ∈ s'.A₁ ∪ s'.A₂ ∧ s'.H x = s.H x) ∧
      (∀ y ∈ s.B₁ ∪ s.B₂, y ∈ s'.B₁ ∪ s'.B₂ ∧ s'.H.symm y = s.H.symm y) ∧
      (∀ x, dist (s'.H x) (s.H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (s'.H.symm y) (s.H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  obtain ⟨t', hb', hfixB, hfixA, hd2, hd1⟩ := twoColor_step_D1 hD₁d hdisj₂ s.symm hb k
  exact ⟨t'.symm, hb', hfixA, hfixB, hd1, hd2⟩

private lemma twoColor_step_Q1 {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [DecidableEq E] {D₁ D₂ Q : Set E} (hQd : Dense Q) (hdisj₁ : Disjoint D₁ Q)
    (s : TwoColorState E D₁ D₂ Q) {q : E} (hq : q ∈ Q) (k : ℕ) :
    ∃ s' : TwoColorState E D₁ D₂ Q, q ∈ s'.A₂ ∧
      (∀ x ∈ s.A₁ ∪ s.A₂, x ∈ s'.A₁ ∪ s'.A₂ ∧ s'.H x = s.H x) ∧
      (∀ y ∈ s.B₁ ∪ s.B₂, y ∈ s'.B₁ ∪ s'.B₂ ∧ s'.H.symm y = s.H.symm y) ∧
      (∀ x, dist (s'.H x) (s.H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (s'.H.symm y) (s.H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  obtain ⟨H', A₂', B₂', hq', hA₂', hB₂', hm₂, hm₁, hfixA, hfixB, hd1, hd2⟩ :=
    twoColor_step_color1_fwd hQd hdisj₁.symm s.H s.A₂ s.B₂ s.A₁ s.B₁
      s.hA₂ s.hB₂ s.hA₁ s.hmap₂ s.hmap₁ hq k
  refine ⟨⟨H', s.A₁, s.B₁, A₂', B₂', s.hA₁, s.hB₁, hA₂', hB₂', hm₁, hm₂⟩, hq', ?_, ?_, hd1, hd2⟩
  · intro x hx
    have h := hfixA x (by simpa only [Finset.union_comm, Finset.mem_union] using hx)
    exact ⟨by simpa only [Finset.union_comm, Finset.mem_union] using h.1, h.2⟩
  · intro y hy
    have h := hfixB y (by simpa only [Finset.union_comm, Finset.mem_union] using hy)
    exact ⟨by simpa only [Finset.union_comm, Finset.mem_union] using h.1, h.2⟩

private lemma twoColor_step_Q2 {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [DecidableEq E] {D₁ D₂ Q : Set E} (hQd : Dense Q) (hdisj₂ : Disjoint D₂ Q)
    (s : TwoColorState E D₁ D₂ Q) {q : E} (hq : q ∈ Q) (k : ℕ) :
    ∃ s' : TwoColorState E D₁ D₂ Q, q ∈ s'.B₂ ∧
      (∀ x ∈ s.A₁ ∪ s.A₂, x ∈ s'.A₁ ∪ s'.A₂ ∧ s'.H x = s.H x) ∧
      (∀ y ∈ s.B₁ ∪ s.B₂, y ∈ s'.B₁ ∪ s'.B₂ ∧ s'.H.symm y = s.H.symm y) ∧
      (∀ x, dist (s'.H x) (s.H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist (s'.H.symm y) (s.H.symm y) ≤ (1 / 2 : ℝ) ^ k) := by
  obtain ⟨t', hq', hfixB, hfixA, hd2, hd1⟩ := twoColor_step_Q1 hQd hdisj₂ s.symm hq k
  exact ⟨t'.symm, hq', hfixA, hfixB, hd1, hd2⟩

/-- Two-color back-and-forth theorem on a complete real normed space: given a countable dense
set `Q` and two countable dense sets `D₁, D₂` disjoint from `Q`, there is an autohomeomorphism
of `E` sending `D₁` onto `D₂` and `Q` onto `Q`. -/
theorem twoColor_cdh_of_complete_normedSpace {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {D₁ D₂ Q : Set E}
    (hD₁c : D₁.Countable) (hD₁d : Dense D₁) (hD₂c : D₂.Countable) (hD₂d : Dense D₂)
    (hQc : Q.Countable) (hQd : Dense Q) (hdisj₁ : Disjoint D₁ Q) (hdisj₂ : Disjoint D₂ Q) :
    ∃ H : E ≃ₜ E, H '' D₁ = D₂ ∧ H '' Q = Q := by
  classical
  obtain ⟨e₁, he₁⟩ := hD₁c.exists_eq_range hD₁d.nonempty
  obtain ⟨e₂, he₂⟩ := hD₂c.exists_eq_range hD₂d.nonempty
  obtain ⟨eQ, heQ⟩ := hQc.exists_eq_range hQd.nonempty
  have he₁_mem : ∀ n, e₁ n ∈ D₁ := fun n ↦ he₁ ▸ ⟨n, rfl⟩
  have he₂_mem : ∀ n, e₂ n ∈ D₂ := fun n ↦ he₂ ▸ ⟨n, rfl⟩
  have heQ_mem : ∀ n, eQ n ∈ Q := fun n ↦ heQ ▸ ⟨n, rfl⟩
  let nextState : ℕ → TwoColorState E D₁ D₂ Q → TwoColorState E D₁ D₂ Q := fun k s ↦
    if k % 4 = 0 then (twoColor_step_D1 hD₂d hdisj₁ s (he₁_mem (k / 4)) k).choose
    else if k % 4 = 1 then (twoColor_step_D2 hD₁d hdisj₂ s (he₂_mem (k / 4)) k).choose
    else if k % 4 = 2 then (twoColor_step_Q1 hQd hdisj₁ s (heQ_mem (k / 4)) k).choose
    else (twoColor_step_Q2 hQd hdisj₂ s (heQ_mem (k / 4)) k).choose
  let seq : ℕ → TwoColorState E D₁ D₂ Q :=
    Nat.rec ⟨Homeomorph.refl E, ∅, ∅, ∅, ∅, by simp, by simp, by simp, by simp, by simp, by simp⟩
      nextState
  have hseq_props : ∀ k : ℕ,
      (∀ x ∈ (seq k).A₁ ∪ (seq k).A₂,
        x ∈ (seq (k + 1)).A₁ ∪ (seq (k + 1)).A₂ ∧ (seq (k + 1)).H x = (seq k).H x) ∧
      (∀ y ∈ (seq k).B₁ ∪ (seq k).B₂,
        y ∈ (seq (k + 1)).B₁ ∪ (seq (k + 1)).B₂ ∧ (seq (k + 1)).H.symm y = (seq k).H.symm y) ∧
      (∀ x, dist ((seq (k + 1)).H x) ((seq k).H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist ((seq (k + 1)).H.symm y) ((seq k).H.symm y) ≤ (1 / 2 : ℝ) ^ k) := fun k ↦ by
    change (∀ x ∈ (seq k).A₁ ∪ (seq k).A₂,
        x ∈ (nextState k (seq k)).A₁ ∪ (nextState k (seq k)).A₂ ∧
          (nextState k (seq k)).H x = (seq k).H x) ∧
      (∀ y ∈ (seq k).B₁ ∪ (seq k).B₂,
        y ∈ (nextState k (seq k)).B₁ ∪ (nextState k (seq k)).B₂ ∧
          (nextState k (seq k)).H.symm y = (seq k).H.symm y) ∧
      (∀ x, dist ((nextState k (seq k)).H x) ((seq k).H x) ≤ (1 / 2 : ℝ) ^ k) ∧
      (∀ y, dist ((nextState k (seq k)).H.symm y) ((seq k).H.symm y) ≤ (1 / 2 : ℝ) ^ k)
    by_cases h0 : k % 4 = 0
    · simpa [nextState, h0] using
        (twoColor_step_D1 hD₂d hdisj₁ (seq k) (he₁_mem (k / 4)) k).choose_spec.2
    · by_cases h1 : k % 4 = 1
      · simpa [nextState, h0, h1] using
          (twoColor_step_D2 hD₁d hdisj₂ (seq k) (he₂_mem (k / 4)) k).choose_spec.2
      · by_cases h2 : k % 4 = 2
        · simpa [nextState, h0, h1, h2] using
            (twoColor_step_Q1 hQd hdisj₁ (seq k) (heQ_mem (k / 4)) k).choose_spec.2
        · simpa [nextState, h0, h1, h2] using
            (twoColor_step_Q2 hQd hdisj₂ (seq k) (heQ_mem (k / 4)) k).choose_spec.2
  have hmem_D1 : ∀ n, e₁ n ∈ (seq (4 * n + 1)).A₁ := fun n ↦ by
    have h0 : (4 * n) % 4 = 0 := by omega
    have hd : (4 * n) / 4 = n := by omega
    change e₁ n ∈ (nextState (4 * n) (seq (4 * n))).A₁
    simpa [nextState, h0, hd] using
      (twoColor_step_D1 hD₂d hdisj₁ (seq (4 * n)) (he₁_mem ((4 * n) / 4)) (4 * n)).choose_spec.1
  have hmem_D2 : ∀ n, e₂ n ∈ (seq (4 * n + 2)).B₁ := fun n ↦ by
    have h1 : (4 * n + 1) % 4 = 1 := by omega
    have hd : (4 * n + 1) / 4 = n := by omega
    change e₂ n ∈ (nextState (4 * n + 1) (seq (4 * n + 1))).B₁
    simpa [nextState, h1, hd] using
      (twoColor_step_D2 hD₁d hdisj₂ (seq (4 * n + 1)) (he₂_mem ((4 * n + 1) / 4))
        (4 * n + 1)).choose_spec.1
  have hmem_Q1 : ∀ n, eQ n ∈ (seq (4 * n + 3)).A₂ := fun n ↦ by
    have h2 : (4 * n + 2) % 4 = 2 := by omega
    have hd : (4 * n + 2) / 4 = n := by omega
    change eQ n ∈ (nextState (4 * n + 2) (seq (4 * n + 2))).A₂
    simpa [nextState, h2, hd] using
      (twoColor_step_Q1 hQd hdisj₁ (seq (4 * n + 2)) (heQ_mem ((4 * n + 2) / 4))
        (4 * n + 2)).choose_spec.1
  have hmem_Q2 : ∀ n, eQ n ∈ (seq (4 * n + 4)).B₂ := fun n ↦ by
    have h3 : (4 * n + 3) % 4 = 3 := by omega
    have hd : (4 * n + 3) / 4 = n := by omega
    change eQ n ∈ (nextState (4 * n + 3) (seq (4 * n + 3))).B₂
    simpa [nextState, h3, hd] using
      (twoColor_step_Q2 hQd hdisj₂ (seq (4 * n + 3)) (heQ_mem ((4 * n + 3) / 4))
        (4 * n + 3)).choose_spec.1
  obtain ⟨Hlim, hHlim_cont, hHlim_tend, hHlim_unif⟩ :=
    exists_uniform_limit_half_pow (f := fun k ↦ (seq k).H) (fun k ↦ (seq k).H.continuous)
      (fun k x ↦ (hseq_props k).2.2.1 x)
  obtain ⟨Glim, hGlim_cont, hGlim_tend, hGlim_unif⟩ :=
    exists_uniform_limit_half_pow (f := fun k ↦ (seq k).H.symm)
      (fun k ↦ (seq k).H.symm.continuous) (fun k y ↦ (hseq_props k).2.2.2 y)
  have htend0 : Filter.Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m) Filter.atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num)
      (by norm_num : (1 / 2 : ℝ) < 1)).const_mul 2
  have hleft : ∀ x : E, Glim (Hlim x) = x := fun x ↦ eq_of_forall_dist_le fun ε hε ↦ by
    obtain ⟨N₁, hN₁⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    obtain ⟨N₂, hN₂⟩ := (Metric.tendsto_atTop.1
      (hGlim_cont.continuousAt.tendsto.comp (hHlim_tend x))) (ε / 2) (half_pos hε)
    let N := max N₁ N₂
    have h1 : dist (Glim (Hlim x)) (Glim ((seq N).H x)) < ε / 2 := by
      rw [dist_comm]; exact hN₂ N (le_max_right _ _)
    have h2 : dist (Glim ((seq N).H x)) x ≤ 2 * (1 / 2 : ℝ) ^ N := by
      have := hGlim_unif N ((seq N).H x)
      rw [Homeomorph.symm_apply_apply, dist_comm] at this; exact this
    have h3 : 2 * (1 / 2 : ℝ) ^ N < ε / 2 := by
      have := hN₁ N (le_max_left _ _)
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this; exact this
    exact (dist_triangle _ _ _).trans (by linarith)
  have hright : ∀ y : E, Hlim (Glim y) = y := fun y ↦ eq_of_forall_dist_le fun ε hε ↦ by
    obtain ⟨N₁, hN₁⟩ := (Metric.tendsto_atTop.1 htend0) (ε / 2) (half_pos hε)
    obtain ⟨N₂, hN₂⟩ := (Metric.tendsto_atTop.1
      (hHlim_cont.continuousAt.tendsto.comp (hGlim_tend y))) (ε / 2) (half_pos hε)
    let N := max N₁ N₂
    have h1 : dist (Hlim (Glim y)) (Hlim ((seq N).H.symm y)) < ε / 2 := by
      rw [dist_comm]; exact hN₂ N (le_max_right _ _)
    have h2 : dist (Hlim ((seq N).H.symm y)) y ≤ 2 * (1 / 2 : ℝ) ^ N := by
      have := hHlim_unif N ((seq N).H.symm y)
      rw [Homeomorph.apply_symm_apply, dist_comm] at this; exact this
    have h3 : 2 * (1 / 2 : ℝ) ^ N < ε / 2 := by
      have := hN₁ N (le_max_left _ _)
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)] at this; exact this
    exact (dist_triangle _ _ _).trans (by linarith)
  let hFinal : E ≃ₜ E :=
    { toFun := Hlim, invFun := Glim, left_inv := hleft, right_inv := hright,
      continuous_toFun := hHlim_cont, continuous_invFun := hGlim_cont }
  have hstabA : ∀ k x, x ∈ (seq k).A₁ ∪ (seq k).A₂ →
      ∀ d, (seq (k + d)).H x = (seq k).H x ∧ x ∈ (seq (k + d)).A₁ ∪ (seq (k + d)).A₂ := by
    intro k x hx d
    induction d with
    | zero => exact ⟨rfl, hx⟩
    | succ d ih =>
      have hst := (hseq_props (k + d)).1 x ih.2
      exact ⟨hst.2.trans ih.1, hst.1⟩
  have hstabB : ∀ k y, y ∈ (seq k).B₁ ∪ (seq k).B₂ →
      ∀ d, (seq (k + d)).H.symm y = (seq k).H.symm y ∧
        y ∈ (seq (k + d)).B₁ ∪ (seq (k + d)).B₂ := by
    intro k y hy d
    induction d with
    | zero => exact ⟨rfl, hy⟩
    | succ d ih =>
      have hst := (hseq_props (k + d)).2.1 y ih.2
      exact ⟨hst.2.trans ih.1, hst.1⟩
  have hlimA : ∀ k x, x ∈ (seq k).A₁ ∪ (seq k).A₂ → Hlim x = (seq k).H x := fun k x hx ↦
    tendsto_nhds_unique (hHlim_tend x) (tendsto_const_nhds.congr'
      (Filter.eventually_atTop.2 ⟨k, fun m hm ↦ by
        obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hm
        exact ((hstabA k x hx d).1).symm⟩))
  have hlimB : ∀ k y, y ∈ (seq k).B₁ ∪ (seq k).B₂ → Glim y = (seq k).H.symm y := fun k y hy ↦
    tendsto_nhds_unique (hGlim_tend y) (tendsto_const_nhds.congr'
      (Filter.eventually_atTop.2 ⟨k, fun m hm ↦ by
        obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hm
        exact ((hstabB k y hy d).1).symm⟩))
  refine ⟨hFinal, ?_, ?_⟩
  · ext y
    constructor
    · rintro ⟨x, hxD₁, rfl⟩
      rw [he₁] at hxD₁; obtain ⟨n, rfl⟩ := hxD₁
      have hmem := hmem_D1 n
      change Hlim (e₁ n) ∈ D₂
      rw [hlimA (4 * n + 1) (e₁ n) (Finset.mem_union_left _ hmem)]
      exact (seq (4 * n + 1)).hB₁ _ (((seq (4 * n + 1)).hmap₁ _).1 hmem)
    · intro hyD₂
      rw [he₂] at hyD₂; obtain ⟨n, rfl⟩ := hyD₂
      have hmem := hmem_D2 n
      refine ⟨Glim (e₂ n), ?_, hright (e₂ n)⟩
      rw [hlimB (4 * n + 2) (e₂ n) (Finset.mem_union_left _ hmem)]
      exact (seq (4 * n + 2)).hA₁ _ (((seq (4 * n + 2)).hmap₁ _).2 (by simpa using hmem))
  · ext y
    constructor
    · rintro ⟨x, hxQ, rfl⟩
      rw [heQ] at hxQ; obtain ⟨n, rfl⟩ := hxQ
      have hmem := hmem_Q1 n
      change Hlim (eQ n) ∈ Q
      rw [hlimA (4 * n + 3) (eQ n) (Finset.mem_union_right _ hmem)]
      exact (seq (4 * n + 3)).hB₂ _ (((seq (4 * n + 3)).hmap₂ _).1 hmem)
    · intro hyQ
      rw [heQ] at hyQ; obtain ⟨n, rfl⟩ := hyQ
      have hmem := hmem_Q2 n
      refine ⟨Glim (eQ n), ?_, hright (eQ n)⟩
      rw [hlimB (4 * n + 4) (eQ n) (Finset.mem_union_right _ hmem)]
      exact (seq (4 * n + 4)).hA₂ _ (((seq (4 * n + 4)).hmap₂ _).2 (by simpa using hmem))

end NormedCDH

end TopologyByExample.OpenProblems.Solutions.Sweep30F1Toolkit

end
end _Consolidated_001

-- Source: Sweep30F2Toolkit.lean
section _Consolidated_002

/-!
# Transfer lemmas for sums, products, wedges, and rigid attachments in SWEEP30 F2

Short general transfer lemmas for topological sums, products, closed-point wedges, and rigid
attachments, used across the Polish-space open-row witnesses of worker F2. Several of the basic
sum and product lemmas duplicate lemmas from pull request #358 (same contributor). All
arguments are short and standard; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

open TopologyByExample TopologyByExample.PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### General dimension, retraction, and closed-embedding transfers -/

/-- A second-countable completely normal space that is not weakly infinite-dimensional is not
countable-dimensional. Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_countableDimensional_of_not_weaklyInfiniteDimensional [SecondCountableTopology X]
    [CompletelyNormalSpace X] (h : ¬WeaklyInfiniteDimensionalSpace X) :
    ¬CountableDimensionalSpace X := fun _ ↦
  h countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- A second-countable regular T₁ space that is not countable-dimensional is not
finite-dimensional. -/
theorem not_finiteDimensional_of_not_countableDimensional [SecondCountableTopology X]
    [RegularSpace X] [T1Space X] (h : ¬CountableDimensionalSpace X) :
    ¬FiniteDimensionalSpace X := fun _ ↦
  h finiteDimensional_secondCountable_regular_t1_countableDimensional

/-- A space that is not finite-dimensional does not have covering dimension at most one. -/
theorem not_dimAtMostOne_of_not_finiteDimensional (h : ¬FiniteDimensionalSpace X) :
    ¬DimAtMostOneSpace X := fun ⟨h1⟩ ↦ h ⟨1, h1⟩

/-- If `X` is a retract of `Y` and `X` is not contractible, then `Y` is not contractible. -/
theorem not_contractible_of_retract {i : X → Y} {r : Y → X} (hi : Continuous i) (hr : Continuous r)
    (hri : LeftInverse r i) (hX : ¬ContractibleSpace X) : ¬ContractibleSpace Y := by
  intro _
  obtain ⟨y₀, ⟨H⟩⟩ := id_nullhomotopic Y
  apply hX
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨r y₀, ⟨{
    toFun := fun p ↦ r (H (p.1, i p.2))
    continuous_toFun := hr.comp (H.continuous.comp (continuous_fst.prodMk (hi.comp continuous_snd)))
    map_zero_left := fun x ↦ by simp only [ContinuousMap.Homotopy.apply_zero,
        ContinuousMap.id_apply, hri x]
    map_one_left := fun x ↦ by simp }⟩⟩

/-- A closed subspace of a `σ`-compact space is `σ`-compact. -/
theorem sigmaCompact_of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f)
    [SigmaCompactSpace Y] : SigmaCompactSpace X := by
  obtain ⟨K, hKc, hKcov⟩ := SigmaCompactSpace.exists_compact_covering (X := Y)
  refine ⟨⟨fun n ↦ f ⁻¹' K n, fun n ↦ hf.isCompact_preimage (hKc n), ?_⟩⟩
  rw [← preimage_iUnion, hKcov, preimage_univ]

/-- A closed subspace of a locally compact space is locally compact. -/
theorem locallyCompact_of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f)
    [LocallyCompactSpace Y] : LocallyCompactSpace X :=
  hf.locallyCompactSpace

/-- Countable dimensionality pulls back along any topological embedding. -/
theorem countableDimensional_of_isEmbedding {f : X → Y} (hf : IsEmbedding f)
    [CountableDimensionalSpace Y] : CountableDimensionalSpace X := by
  obtain ⟨A, hAcov, hAzd⟩ := CountableDimensionalSpace.out (X := Y)
  refine ⟨fun n ↦ f ⁻¹' A n, ?_, fun n ↦ ?_⟩
  · rw [← preimage_iUnion, hAcov, preimage_univ]
  · have _ : ZeroDimensionalSpace (A n) := hAzd n
    let fn : (f ⁻¹' A n) → A n := fun x ↦ ⟨f x.val, x.property⟩
    have hfn : IsInducing fn := by
      rw [← IsInducing.subtypeVal.of_comp_iff]
      exact (hf.comp IsEmbedding.subtypeVal).isInducing
    exact zeroDimensionalSpace_of_isInducing hfn

/-- A countable union of countable-dimensional subspaces is countable-dimensional. -/
theorem countableDimensional_of_iUnion {A : ℕ → Set X} (hcov : (⋃ n, A n) = univ)
    (hcd : ∀ n, CountableDimensionalSpace (A n)) : CountableDimensionalSpace X := by
  classical
  have hex : ∀ n, ∃ B : ℕ → Set (A n), (⋃ k, B k) = univ ∧ ∀ k, ZeroDimensionalSpace (B k) :=
    fun n ↦ (hcd n).out
  choose B hBcov hBzd using hex
  let piece : ℕ → Set X := fun m ↦
    let p := Nat.unpair m
    Subtype.val '' B p.1 p.2
  refine ⟨piece, ?_, fun m ↦ ?_⟩
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true, piece]
    have hx : x ∈ ⋃ n, A n := hcov ▸ mem_univ x
    obtain ⟨n, hxn⟩ := mem_iUnion.1 hx
    have hx' : (⟨x, hxn⟩ : A n) ∈ ⋃ k, B n k := hBcov n ▸ mem_univ _
    obtain ⟨k, hxk⟩ := mem_iUnion.1 hx'
    refine ⟨Nat.pair n k, ?_⟩
    rw [Nat.unpair_pair]
    exact ⟨⟨x, hxn⟩, hxk, rfl⟩
  · set p := Nat.unpair m
    have _ : ZeroDimensionalSpace (B p.1 p.2) := hBzd p.1 p.2
    let invF : piece m → B p.1 p.2 := fun z ↦
      have hz : ∃ a ∈ B p.1 p.2, a.val = z.val := z.property
      ⟨hz.choose, hz.choose_spec.1⟩
    have hval : ∀ z : piece m, (invF z).val.val = z.val := fun z ↦
      (z.property : ∃ a ∈ B p.1 p.2, a.val = z.val).choose_spec.2
    have hind : IsInducing invF := by
      rw [← (IsInducing.subtypeVal.comp IsInducing.subtypeVal).of_comp_iff]
      have hcomp : (((Subtype.val : A p.1 → X) ∘ (Subtype.val : B p.1 p.2 → A p.1)) ∘ invF) =
          (Subtype.val : piece m → X) := funext hval
      rw [hcomp]
      exact IsInducing.subtypeVal
    exact zeroDimensionalSpace_of_isInducing hind

/-- Covering dimension at most `n` is inherited by closed subspaces. -/
theorem coveringDimLe_of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f) {n : ℕ}
    (hY : CoveringDimLe Y n) : CoveringDimLe X n := by
  intro m U hUo hUcov
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · have _ : IsEmpty X := ⟨fun x ↦ by
      have : x ∈ ⋃ i : Fin 0, U i := hUcov ▸ mem_univ x
      simp only [iUnion_of_empty, mem_empty_iff_false] at this⟩
    exact coveringDimLe_of_isEmpty n 0 U hUo hUcov
  have hex : ∀ i : Fin m, ∃ W : Set Y, IsOpen W ∧ f ⁻¹' W = U i :=
    fun i ↦ hf.isInducing.isOpen_iff.1 (hUo i)
  choose W hWo hWpre using hex
  let W' : Fin m → Set Y := fun i ↦ W i ∪ (range f)ᶜ
  have hW'o : ∀ i, IsOpen (W' i) := fun i ↦ (hWo i).union hf.isClosed_range.isOpen_compl
  have hW'cov : (⋃ i, W' i) = univ := by
    ext y
    simp only [mem_iUnion, mem_univ, iff_true, W']
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      have hx : x ∈ ⋃ i, U i := hUcov ▸ mem_univ x
      obtain ⟨i, hi⟩ := mem_iUnion.1 hx
      have hxW : x ∈ f ⁻¹' W i := by rw [hWpre i]; exact hi
      exact ⟨i, Or.inl hxW⟩
    · exact ⟨⟨0, hm⟩, Or.inr hy⟩
  obtain ⟨V, hVo, hVW, hVcov, hord⟩ := hY m W' hW'o hW'cov
  refine ⟨fun i ↦ f ⁻¹' V i, fun i ↦ (hVo i).preimage hf.continuous, ?_, ?_, ?_⟩
  · intro i x hx
    have hmem : f x ∈ W' i := hVW i hx
    rcases hmem with hW | hnc
    · rw [← hWpre i]; exact hW
    · exact (hnc ⟨x, rfl⟩).elim
  · rw [← preimage_iUnion, hVcov, preimage_univ]
  · intro x
    exact hord (f x)

/-- Finite dimensionality is inherited by closed subspaces. -/
theorem finiteDimensional_of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f)
    [FiniteDimensionalSpace Y] : FiniteDimensionalSpace X := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := Y)
  exact ⟨n, coveringDimLe_of_isClosedEmbedding hf hn⟩

/-- An infinite separable T₁ space admits an injective sequence with dense range. -/
theorem exists_dense_injection [SeparableSpace X] [T1Space X] [Infinite X] :
    ∃ d : ℕ → X, Injective d ∧ Dense (range d) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense X
  have _ : Countable S := hSc.to_subtype
  have _ : Infinite S := hSd.infinite.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ S) := nonempty_equiv_of_countable
  exact ⟨Subtype.val ∘ e, Subtype.val_injective.comp e.injective,
    by simpa [range_comp, e.surjective.range_eq] using hSd⟩

/-! ### Sum transfer lemmas -/

/-- A sum of locally connected spaces is locally connected. Duplicates a lemma pending in pull
request #358 (same contributor). -/
theorem locallyConnected_sum [LocallyConnectedSpace X] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X ⊕ Y) := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  rintro (x | y) U hU
  · obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      inferInstance x (Sum.inl ⁻¹' U) (continuous_inl.continuousAt.preimage_mem_nhds hU)
    exact ⟨Sum.inl '' V, by simpa using hVU, isOpenMap_inl _ hVo, ⟨x, hxV, rfl⟩,
      hVc.image _ continuous_inl.continuousOn⟩
  · obtain ⟨V, hVU, hVo, hyV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      inferInstance y (Sum.inr ⁻¹' U) (continuous_inr.continuousAt.preimage_mem_nhds hU)
    exact ⟨Sum.inr '' V, by simpa using hVU, isOpenMap_inr _ hVo, ⟨y, hyV, rfl⟩,
      hVc.image _ continuous_inr.continuousOn⟩

/-- A sum with a left summand that is not locally connected is not locally connected. Duplicates a
lemma from pull request #358 (same contributor). -/
theorem not_locallyConnected_sum_left (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (X ⊕ Y) := fun _ ↦
  h (IsOpenEmbedding.inl : IsOpenEmbedding (Sum.inl : X → X ⊕ Y)).locallyConnectedSpace

/-- A sum with a right summand that is not locally connected is not locally connected. Duplicates a
lemma from pull request #358 (same contributor). -/
theorem not_locallyConnected_sum_right (h : ¬LocallyConnectedSpace Y) :
    ¬LocallyConnectedSpace (X ⊕ Y) := fun _ ↦
  h (IsOpenEmbedding.inr : IsOpenEmbedding (Sum.inr : Y → X ⊕ Y)).locallyConnectedSpace

/-- A sum of totally path-disconnected spaces is totally path-disconnected. Duplicates a lemma
from pull request #358 (same contributor). -/
theorem totallyPathDisconnected_sum [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (X ⊕ Y) := by
  refine ⟨fun a b ⟨γ⟩ ↦ ?_⟩
  have hconst : ∀ t, (γ t).isLeft = (γ 0).isLeft := fun t ↦
    (continuous_isLeft.comp γ.continuous).isConst_of_preconnectedSpace.eq t 0
  have hb := hconst 1
  simp only [Path.source, Path.target] at hb
  rcases a with x | y <;> rcases b with x' | y'
  · let φ : X ⊕ Y → X := Sum.elim id fun _ ↦ x
    have hφ : Continuous φ := continuous_id.sumElim continuous_const
    rw [TotallyPathDisconnectedSpace.eq_of_joined x x' ⟨(γ.map hφ).cast rfl rfl⟩]
  · simp only [Sum.isLeft_inr, Sum.isLeft_inl, Bool.false_eq_true] at hb
  · simp only [Sum.isLeft_inl, Sum.isLeft_inr, Bool.true_eq_false] at hb
  · let φ : X ⊕ Y → Y := Sum.elim (fun _ ↦ y) id
    have hφ : Continuous φ := continuous_const.sumElim continuous_id
    rw [TotallyPathDisconnectedSpace.eq_of_joined y y' ⟨(γ.map hφ).cast rfl rfl⟩]

/-- A sum with a left summand that is not totally path-disconnected is not totally
path-disconnected. -/
theorem not_totallyPathDisconnected_sum_left (h : ¬TotallyPathDisconnectedSpace X) :
    ¬TotallyPathDisconnectedSpace (X ⊕ Y) := fun hsum ↦
  h ⟨fun _ _ ⟨γ⟩ ↦ Sum.inl_injective (hsum.eq_of_joined _ _ ⟨γ.map continuous_inl⟩)⟩

/-- A sum with a right summand that is not totally path-disconnected is not totally
path-disconnected. -/
theorem not_totallyPathDisconnected_sum_right (h : ¬TotallyPathDisconnectedSpace Y) :
    ¬TotallyPathDisconnectedSpace (X ⊕ Y) := fun hsum ↦
  h ⟨fun _ _ ⟨γ⟩ ↦ Sum.inr_injective (hsum.eq_of_joined _ _ ⟨γ.map continuous_inr⟩)⟩

/-- A sum with a left summand that is not totally disconnected is not totally disconnected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_totallyDisconnected_sum_left (h : ¬TotallyDisconnectedSpace X) :
    ¬TotallyDisconnectedSpace (X ⊕ Y) := fun _ ↦
  h ⟨(IsEmbedding.inl : IsEmbedding (Sum.inl : X → X ⊕ Y)).isTotallyDisconnected
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

/-- A sum with a right summand that is not totally disconnected is not totally disconnected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_totallyDisconnected_sum_right (h : ¬TotallyDisconnectedSpace Y) :
    ¬TotallyDisconnectedSpace (X ⊕ Y) := fun _ ↦
  h ⟨(IsEmbedding.inr : IsEmbedding (Sum.inr : Y → X ⊕ Y)).isTotallyDisconnected
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

/-- A sum of totally separated spaces is totally separated. -/
theorem totallySeparated_sum [TotallySeparatedSpace X] [TotallySeparatedSpace Y] :
    TotallySeparatedSpace (X ⊕ Y) := by
  refine ⟨fun a _ b _ hab ↦ ?_⟩
  rcases a with x | y <;> rcases b with x' | y'
  · obtain ⟨U, V, hUo, hVo, hxU, hx'V, hcov, hdisj⟩ :=
      TotallySeparatedSpace.isTotallySeparated_univ (x := x) trivial (y := x') trivial
        (fun h ↦ hab (congrArg Sum.inl h))
    refine ⟨Sum.inl '' U, Sum.inl '' V ∪ range Sum.inr, isOpenMap_inl _ hUo,
      (isOpenMap_inl _ hVo).union isOpen_range_inr, ⟨x, hxU, rfl⟩, Or.inl ⟨x', hx'V, rfl⟩, ?_, ?_⟩
    · rintro (u | v) _
      · rcases hcov (mem_univ u) with huU | huV
        · exact Or.inl ⟨u, huU, rfl⟩
        · exact Or.inr (Or.inl ⟨u, huV, rfl⟩)
      · exact Or.inr (Or.inr ⟨v, rfl⟩)
    · rw [disjoint_left]
      rintro _ ⟨u, huU, rfl⟩ (⟨v, hvV, huv⟩ | ⟨v, hv⟩)
      · exact Set.disjoint_left.1 hdisj huU (Sum.inl_injective huv ▸ hvV)
      · exact Sum.inl_ne_inr hv.symm
  · exact ⟨range Sum.inl, range Sum.inr, isOpen_range_inl, isOpen_range_inr, ⟨x, rfl⟩, ⟨y', rfl⟩,
      fun z _ ↦ by cases z <;> simp, disjoint_left.2 fun _ ⟨_, h1⟩ ⟨_, h2⟩ ↦
        Sum.inl_ne_inr (h1.trans h2.symm)⟩
  · exact ⟨range Sum.inr, range Sum.inl, isOpen_range_inr, isOpen_range_inl, ⟨y, rfl⟩, ⟨x', rfl⟩,
      fun z _ ↦ by cases z <;> simp, disjoint_left.2 fun _ ⟨_, h1⟩ ⟨_, h2⟩ ↦
        Sum.inl_ne_inr (h2.trans h1.symm)⟩
  · obtain ⟨U, V, hUo, hVo, hyU, hy'V, hcov, hdisj⟩ :=
      TotallySeparatedSpace.isTotallySeparated_univ (x := y) trivial (y := y') trivial
        (fun h ↦ hab (congrArg Sum.inr h))
    refine ⟨Sum.inr '' U, Sum.inr '' V ∪ range Sum.inl, isOpenMap_inr _ hUo,
      (isOpenMap_inr _ hVo).union isOpen_range_inl, ⟨y, hyU, rfl⟩, Or.inl ⟨y', hy'V, rfl⟩, ?_, ?_⟩
    · rintro (u | v) _
      · exact Or.inr (Or.inr ⟨u, rfl⟩)
      · rcases hcov (mem_univ v) with hvU | hvV
        · exact Or.inl ⟨v, hvU, rfl⟩
        · exact Or.inr (Or.inl ⟨v, hvV, rfl⟩)
    · rw [disjoint_left]
      rintro _ ⟨u, huU, rfl⟩ (⟨v, hvV, huv⟩ | ⟨v, hv⟩)
      · exact Set.disjoint_left.1 hdisj huU (Sum.inr_injective huv ▸ hvV)
      · exact Sum.inl_ne_inr hv

/-- A sum with a left summand that is not totally separated is not totally separated. -/
theorem not_totallySeparated_sum_left (h : ¬TotallySeparatedSpace X) :
    ¬TotallySeparatedSpace (X ⊕ Y) := fun _ ↦ by
  apply h
  refine ⟨fun x _ x' _ hxx' ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, hxU, hx'V, hcov, hdisj⟩ :=
    TotallySeparatedSpace.isTotallySeparated_univ (x := (Sum.inl x : X ⊕ Y)) trivial
      (y := (Sum.inl x' : X ⊕ Y)) trivial (fun he ↦ hxx' (Sum.inl_injective he))
  exact ⟨Sum.inl ⁻¹' U, Sum.inl ⁻¹' V, hUo.preimage continuous_inl, hVo.preimage continuous_inl,
    hxU, hx'V, fun z _ ↦ hcov (mem_univ (Sum.inl z)), hdisj.preimage Sum.inl⟩

/-- A sum with a right summand that is not zero-dimensional is not zero-dimensional. -/
theorem not_zeroDimensional_sum_right (h : ¬ZeroDimensionalSpace Y) :
    ¬ZeroDimensionalSpace (X ⊕ Y) := fun _ ↦
  h (zeroDimensionalSpace_of_isInducing
    (IsEmbedding.inr : IsEmbedding (Sum.inr : Y → X ⊕ Y)).isInducing)

/-- A sum of locally compact spaces is locally compact. Duplicates a lemma pending in pull request
#358 (same contributor). -/
theorem locallyCompact_sum [LocallyCompactSpace X] [LocallyCompactSpace Y] :
    LocallyCompactSpace (X ⊕ Y) := by
  refine ⟨?_⟩
  rintro (x | y) n hn
  · obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds x (Sum.inl ⁻¹' n)
      (continuous_inl.continuousAt.preimage_mem_nhds hn)
    exact ⟨Sum.inl '' s, isOpenMap_inl.image_mem_nhds hs, by simpa using hsn,
      hsc.image continuous_inl⟩
  · obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds y (Sum.inr ⁻¹' n)
      (continuous_inr.continuousAt.preimage_mem_nhds hn)
    exact ⟨Sum.inr '' s, isOpenMap_inr.image_mem_nhds hs, by simpa using hsn,
      hsc.image continuous_inr⟩

/-- A sum of `σ`-compact spaces is `σ`-compact. -/
theorem sigmaCompact_sum [SigmaCompactSpace X] [SigmaCompactSpace Y] :
    SigmaCompactSpace (X ⊕ Y) := by
  obtain ⟨K, hKc, hKcov⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  obtain ⟨L, hLc, hLcov⟩ := SigmaCompactSpace.exists_compact_covering (X := Y)
  refine ⟨⟨fun n ↦ Sum.inl '' K n ∪ Sum.inr '' L n,
    fun n ↦ ((hKc n).image continuous_inl).union ((hLc n).image continuous_inr), ?_⟩⟩
  ext (x | y)
  · simp only [mem_iUnion, mem_union, mem_image, mem_univ, iff_true]
    have hx : x ∈ ⋃ n, K n := hKcov ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact ⟨n, Or.inl ⟨x, hn, rfl⟩⟩
  · simp only [mem_iUnion, mem_union, mem_image, mem_univ, iff_true]
    have hy : y ∈ ⋃ n, L n := hLcov ▸ mem_univ y
    obtain ⟨n, hn⟩ := mem_iUnion.1 hy
    exact ⟨n, Or.inr ⟨y, hn, rfl⟩⟩

/-- A sum with a left summand that is not compact is not compact. Duplicates a lemma pending in
pull request #358 (same contributor). -/
theorem not_compact_sum_left (h : ¬CompactSpace X) : ¬CompactSpace (X ⊕ Y) := fun _ ↦
  h (IsClosedEmbedding.inl : IsClosedEmbedding (Sum.inl : X → X ⊕ Y)).compactSpace

/-- A sum with a right summand that is not compact is not compact. Duplicates a lemma pending in
pull request #358 (same contributor). -/
theorem not_compact_sum_right (h : ¬CompactSpace Y) : ¬CompactSpace (X ⊕ Y) := fun _ ↦
  h (IsClosedEmbedding.inr : IsClosedEmbedding (Sum.inr : Y → X ⊕ Y)).compactSpace

/-- A disjoint sum of two nonempty spaces does not have the fixed-point property. -/
theorem not_fixedPointProperty_sum [Nonempty X] [Nonempty Y] :
    ¬FixedPointProperty (X ⊕ Y) := by
  intro h
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  let f : X ⊕ Y → X ⊕ Y := Sum.elim (fun _ ↦ Sum.inr y₀) (fun _ ↦ Sum.inl x₀)
  have hf : Continuous f := continuous_const.sumElim continuous_const
  obtain ⟨z, hz⟩ := h.out f hf
  cases z <;> simp [f] at hz

/-- If `X` is nonempty and zero-dimensional while `Y` is regular and not zero-dimensional, then
`X ⊕ Y` is not homogeneous. -/
theorem not_homogeneous_sum_zeroDim_notZeroDim [Nonempty X] [ZeroDimensionalSpace X]
    [RegularSpace Y] (hY : ¬ZeroDimensionalSpace Y) : ¬HomogeneousSpace (X ⊕ Y) := by
  intro _
  apply hY
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s (hs : IsClopen s) ↦ hs.isOpen)
    fun y W hyW hWo ↦ ?_
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (Sum.inl x₀ : X ⊕ Y) (Sum.inr y)
  let U : Set Y := Sum.inr ⁻¹' (h '' range Sum.inl)
  have hUo : IsOpen U := (h.isOpenMap _ isOpen_range_inl).preimage continuous_inr
  have hyU : y ∈ U := by
    change Sum.inr y ∈ h '' range Sum.inl
    exact ⟨Sum.inl x₀, ⟨x₀, rfl⟩, hh⟩
  obtain ⟨F, hFn, _, hFsub⟩ := exists_mem_nhds_isClosed_subset ((hWo.inter hUo).mem_nhds ⟨hyW, hyU⟩)
  have hV_open : IsOpen (h.symm '' (Sum.inr '' (interior F))) :=
    h.symm.isOpenMap _ (isOpenMap_inr _ isOpen_interior)
  have hpre_open : IsOpen (Sum.inl ⁻¹' (h.symm '' (Sum.inr '' interior F))) :=
    hV_open.preimage continuous_inl
  have hx₀_mem : x₀ ∈ Sum.inl ⁻¹' (h.symm '' (Sum.inr '' interior F)) := by
    refine ⟨Sum.inr y, ⟨y, mem_interior_iff_mem_nhds.2 hFn, rfl⟩, ?_⟩
    rw [← hh, h.symm_apply_apply]
  obtain ⟨C, hCcl, hx₀C, hCsub⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance).exists_subset_of_mem_open
      hx₀_mem hpre_open
  let D : Set Y := Sum.inr ⁻¹' (h '' (Sum.inl '' C))
  have hyD : y ∈ D := by
    change Sum.inr y ∈ h '' (Sum.inl '' C)
    exact ⟨Sum.inl x₀, ⟨x₀, hx₀C, rfl⟩, hh⟩
  have hDsubF : D ⊆ F := by
    rintro z ⟨_, ⟨x, hxC, rfl⟩, hz⟩
    obtain ⟨w, ⟨u, hu, rfl⟩, hwu⟩ := hCsub hxC
    have hzx : (Sum.inr u : X ⊕ Y) = Sum.inr z := by
      rw [← hz]
      exact h.symm_apply_eq.1 hwu
    exact interior_subset (Sum.inr_injective hzx ▸ hu)
  have hDopen : IsOpen D :=
    (h.isOpenMap _ (isOpenMap_inl _ hCcl.isOpen)).preimage continuous_inr
  have hDclosed : IsClosed D :=
    (h.isClosedMap _ (IsClosedEmbedding.inl.isClosedMap _ hCcl.isClosed)).preimage continuous_inr
  exact ⟨D, ⟨hDclosed, hDopen⟩, hyD, hDsubF.trans (hFsub.trans inter_subset_left)⟩

/-- Any preconnected subset of `X ⊕ Y` lies inside one of the two summands. -/
private theorem preconnected_sum_subset {s : Set (X ⊕ Y)} (hs : IsPreconnected s) :
    s ⊆ range Sum.inl ∨ s ⊆ range Sum.inr := by
  by_contra h
  push Not at h
  obtain ⟨h1, h2⟩ := h
  obtain ⟨a, ha, ha_not⟩ := not_subset.1 h1
  obtain ⟨b, hb, hb_not⟩ := not_subset.1 h2
  have ha_inr : a ∈ range Sum.inr := by
    cases a with
    | inl x => exact (ha_not ⟨x, rfl⟩).elim
    | inr y => exact ⟨y, rfl⟩
  have hb_inl : b ∈ range Sum.inl := by
    cases b with
    | inl x => exact ⟨x, rfl⟩
    | inr y => exact (hb_not ⟨y, rfl⟩).elim
  obtain ⟨z, _, ⟨x, hx⟩, ⟨y, hy⟩⟩ := hs (range Sum.inl) (range Sum.inr)
    isOpen_range_inl isOpen_range_inr (fun z _ ↦ by cases z <;> simp)
    ⟨b, hb, hb_inl⟩ ⟨a, ha, ha_inr⟩
  exact Sum.inl_ne_inr (hx.trans hy.symm)

/-- If `X` and `Y` are nonempty connected rigid spaces that are not homeomorphic, then `X ⊕ Y` is
rigid. -/
theorem rigid_sum_of_connected_not_homeomorph [Nonempty X]
    [PreconnectedSpace X] [PreconnectedSpace Y] [RigidSpace X] [RigidSpace Y]
    (hneq : ¬Nonempty (X ≃ₜ Y)) : RigidSpace (X ⊕ Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hL : h '' range Sum.inl ⊆ range Sum.inl := by
    rcases preconnected_sum_subset
      ((isPreconnected_range continuous_inl).image h h.continuous.continuousOn) with hsub | hsub
    · exact hsub
    · exfalso
      have hR : h.symm '' range Sum.inr ⊆ range Sum.inl := by
        rcases preconnected_sum_subset
          ((isPreconnected_range continuous_inr).image h.symm
            h.symm.continuous.continuousOn) with h1 | h2
        · exact h1
        · obtain ⟨y, hy⟩ := hsub ⟨Sum.inl x₀, ⟨x₀, rfl⟩, rfl⟩
          have : Sum.inl x₀ ∈ h.symm '' range Sum.inr :=
            ⟨Sum.inr y, ⟨y, rfl⟩, by rw [hy, h.symm_apply_apply]⟩
          obtain ⟨y', hy'⟩ := h2 this
          exact (Sum.inl_ne_inr hy'.symm).elim
      let toF : X → Y := fun x ↦ (hsub ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose
      let invF : Y → X := fun y ↦ (hR ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose
      have htoF : ∀ x, Sum.inr (toF x) = h (Sum.inl x) :=
        fun x ↦ (hsub ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose_spec
      have hinvF : ∀ y, Sum.inl (invF y) = h.symm (Sum.inr y) :=
        fun y ↦ (hR ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose_spec
      refine hneq ⟨{
        toFun := toF
        invFun := invF
        left_inv := fun x ↦ Sum.inl_injective (by rw [hinvF, htoF, h.symm_apply_apply])
        right_inv := fun y ↦ Sum.inr_injective (by rw [htoF, hinvF, h.apply_symm_apply])
        continuous_toFun := IsEmbedding.inr.continuous_iff.2 (by
          have : (Sum.inr ∘ toF) = (h ∘ Sum.inl) := funext htoF
          rw [this]; exact h.continuous.comp continuous_inl)
        continuous_invFun := IsEmbedding.inl.continuous_iff.2 (by
          have : (Sum.inl ∘ invF) = (h.symm ∘ Sum.inr) := funext hinvF
          rw [this]; exact h.symm.continuous.comp continuous_inr) }⟩
  have hL_symm : h.symm '' range Sum.inl ⊆ range Sum.inl := by
    rcases preconnected_sum_subset
      ((isPreconnected_range continuous_inl).image h.symm
        h.symm.continuous.continuousOn) with h1 | h2
    · exact h1
    · obtain ⟨x', hx'⟩ := hL ⟨Sum.inl x₀, ⟨x₀, rfl⟩, rfl⟩
      have : Sum.inl x₀ ∈ h.symm '' range Sum.inl :=
        ⟨Sum.inl x', ⟨x', rfl⟩, by rw [hx', h.symm_apply_apply]⟩
      obtain ⟨y', hy'⟩ := h2 this
      exact (Sum.inl_ne_inr hy'.symm).elim
  have hR : h '' range Sum.inr ⊆ range Sum.inr := by
    rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
    cases hz : h (Sum.inr y) with
    | inr y' => exact ⟨y', rfl⟩
    | inl x' =>
      obtain ⟨x'', hx''⟩ := hL_symm ⟨Sum.inl x', ⟨x', rfl⟩, rfl⟩
      have : h.symm (Sum.inl x') = Sum.inr y := by rw [← hz, h.symm_apply_apply]
      exact (Sum.inl_ne_inr (hx''.trans this)).elim
  have hR_symm : h.symm '' range Sum.inr ⊆ range Sum.inr := by
    rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
    cases hz : h.symm (Sum.inr y) with
    | inr y' => exact ⟨y', rfl⟩
    | inl x' =>
      obtain ⟨x'', hx''⟩ := hL ⟨Sum.inl x', ⟨x', rfl⟩, rfl⟩
      have : h (Sum.inl x') = Sum.inr y := by rw [← hz, h.apply_symm_apply]
      exact (Sum.inl_ne_inr (hx''.trans this)).elim
  let toX : X → X := fun x ↦ (hL ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose
  let invX : X → X := fun x ↦ (hL_symm ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose
  have htoX : ∀ x, Sum.inl (toX x) = h (Sum.inl x) :=
    fun x ↦ (hL ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose_spec
  have hinvX : ∀ x, Sum.inl (invX x) = h.symm (Sum.inl x) :=
    fun x ↦ (hL_symm ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose_spec
  let fX : X ≃ₜ X :=
    { toFun := toX
      invFun := invX
      left_inv := fun x ↦ Sum.inl_injective (by rw [hinvX, htoX, h.symm_apply_apply])
      right_inv := fun x ↦ Sum.inl_injective (by rw [htoX, hinvX, h.apply_symm_apply])
      continuous_toFun := IsEmbedding.inl.continuous_iff.2 (by
        have : (Sum.inl ∘ toX) = (h ∘ Sum.inl) := funext htoX
        rw [this]; exact h.continuous.comp continuous_inl)
      continuous_invFun := IsEmbedding.inl.continuous_iff.2 (by
        have : (Sum.inl ∘ invX) = (h.symm ∘ Sum.inl) := funext hinvX
        rw [this]; exact h.symm.continuous.comp continuous_inl) }
  let toY : Y → Y := fun y ↦ (hR ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose
  let invY : Y → Y := fun y ↦ (hR_symm ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose
  have htoY : ∀ y, Sum.inr (toY y) = h (Sum.inr y) :=
    fun y ↦ (hR ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose_spec
  have hinvY : ∀ y, Sum.inr (invY y) = h.symm (Sum.inr y) :=
    fun y ↦ (hR_symm ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose_spec
  let fY : Y ≃ₜ Y :=
    { toFun := toY
      invFun := invY
      left_inv := fun y ↦ Sum.inr_injective (by rw [hinvY, htoY, h.symm_apply_apply])
      right_inv := fun y ↦ Sum.inr_injective (by rw [htoY, hinvY, h.apply_symm_apply])
      continuous_toFun := IsEmbedding.inr.continuous_iff.2 (by
        have : (Sum.inr ∘ toY) = (h ∘ Sum.inr) := funext htoY
        rw [this]; exact h.continuous.comp continuous_inr)
      continuous_invFun := IsEmbedding.inr.continuous_iff.2 (by
        have : (Sum.inr ∘ invY) = (h.symm ∘ Sum.inr) := funext hinvY
        rw [this]; exact h.symm.continuous.comp continuous_inr) }
  have hfX : fX = Homeomorph.refl X := RigidSpace.out fX
  have hfY : fY = Homeomorph.refl Y := RigidSpace.out fY
  ext z
  cases z with
  | inl x =>
    have hx : toX x = x := congrArg (fun g : X ≃ₜ X ↦ g x) hfX
    exact (htoX x).symm.trans (congrArg Sum.inl hx)
  | inr y =>
    have hy : toY y = y := congrArg (fun g : Y ≃ₜ Y ↦ g y) hfY
    exact (htoY y).symm.trans (congrArg Sum.inr hy)

/-! ### Product transfer lemmas -/

/-- A factor of a locally connected product with a nonempty other factor is locally connected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem locallyConnected_of_prod_left [Nonempty Y] [LocallyConnectedSpace (X × Y)] :
    LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
    inferInstance (x, y) (U ×ˢ univ) (prod_mem_nhds hU Filter.univ_mem)
  refine ⟨Prod.fst '' V, ?_, isOpenMap_fst _ hVo, ⟨_, hxV, rfl⟩,
    hVc.image _ continuous_fst.continuousOn⟩
  rintro _ ⟨p, hp, rfl⟩
  exact (hVU hp).1

/-- A product with a left factor that is not locally connected is not locally connected. Duplicates
a lemma from pull request #358 (same contributor). -/
theorem not_locallyConnected_prod_left [Nonempty Y] (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (X × Y) := fun _ ↦ h (locallyConnected_of_prod_left (Y := Y))

/-- A product with a right factor that is not locally connected is not locally connected. Duplicates
a lemma from pull request #358 (same contributor). -/
theorem not_locallyConnected_prod_right [Nonempty X] (h : ¬LocallyConnectedSpace Y) :
    ¬LocallyConnectedSpace (X × Y) := fun _ ↦ by
  have _ : LocallyConnectedSpace (Y × X) :=
    (Homeomorph.prodComm X Y).symm.isOpenEmbedding.locallyConnectedSpace
  exact h (locallyConnected_of_prod_left (Y := X))

/-- A product of totally path-disconnected spaces is totally path-disconnected. Duplicates a lemma
from pull request #358 (same contributor). -/
theorem totallyPathDisconnected_prod [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (X × Y) := by
  refine ⟨fun a b ⟨γ⟩ ↦ Prod.ext ?_ ?_⟩
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨γ.map continuous_fst⟩
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨γ.map continuous_snd⟩

/-- A product with a noncompact left factor and nonempty right factor is not compact. -/
theorem not_compact_prod_left [Nonempty Y] (h : ¬CompactSpace X) : ¬CompactSpace (X × Y) :=
  fun _ ↦ h ⟨by simpa using (isCompact_univ (X := X × Y)).image continuous_fst⟩

/-- A product with a nonempty left factor and noncompact right factor is not compact. Duplicates a
lemma from pull request #358 (same contributor). -/
theorem not_compact_prod_right [Nonempty X] (h : ¬CompactSpace Y) : ¬CompactSpace (X × Y) :=
  fun _ ↦ h ⟨by simpa using (isCompact_univ (X := X × Y)).image continuous_snd⟩

/-- A product with a non-preconnected left factor and nonempty right factor is not preconnected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_preconnected_prod_left [Nonempty Y] (h : ¬PreconnectedSpace X) :
    ¬PreconnectedSpace (X × Y) := fun _ ↦
  h ⟨by simpa using (isPreconnected_univ (α := X × Y)).image _ continuous_fst.continuousOn⟩

/-- A product with a nonempty left factor and non-preconnected right factor is not preconnected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_preconnected_prod_right [Nonempty X] (h : ¬PreconnectedSpace Y) :
    ¬PreconnectedSpace (X × Y) := fun _ ↦
  h ⟨by simpa using (isPreconnected_univ (α := X × Y)).image _ continuous_snd.continuousOn⟩

/-- A product of a nontrivial space and a nontrivial preconnected space is not biconnected. -/
theorem not_biconnected_prod [PreconnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] : ¬BiconnectedSpace (X × Y) := by
  intro _
  obtain ⟨x₁, x₂, hx⟩ := exists_pair_ne X
  obtain ⟨y₁, y₂, hy⟩ := exists_pair_ne Y
  have h1 : IsPreconnected (({x₁} : Set X) ×ˢ (univ : Set Y)) :=
    isPreconnected_singleton.prod isPreconnected_univ
  have h2 : IsPreconnected (({x₂} : Set X) ×ˢ (univ : Set Y)) :=
    isPreconnected_singleton.prod isPreconnected_univ
  have hdisj : Disjoint (({x₁} : Set X) ×ˢ (univ : Set Y)) (({x₂} : Set X) ×ˢ (univ : Set Y)) := by
    rw [disjoint_left]
    rintro p hp1 hp2
    exact hx (hp1.1.symm.trans hp2.1)
  rcases BiconnectedSpace.subsingleton_or_subsingleton h1 h2 hdisj with hs | hs
  · have hEq : (x₁, y₁) = (x₁, y₂) :=
      hs (show (x₁, y₁) ∈ ({x₁} : Set X) ×ˢ univ from ⟨rfl, trivial⟩)
        (show (x₁, y₂) ∈ ({x₁} : Set X) ×ˢ univ from ⟨rfl, trivial⟩)
    exact hy (congrArg Prod.snd hEq)
  · have hEq : (x₂, y₁) = (x₂, y₂) :=
      hs (show (x₂, y₁) ∈ ({x₂} : Set X) ×ˢ univ from ⟨rfl, trivial⟩)
        (show (x₂, y₂) ∈ ({x₂} : Set X) ×ˢ univ from ⟨rfl, trivial⟩)
    exact hy (congrArg Prod.snd hEq)

/-- A product with a nonempty left factor and non-punctiform right factor is not punctiform. -/
theorem not_punctiform_prod_right [Nonempty X] (hY : ¬PunctiformSpace Y) :
    ¬PunctiformSpace (X × Y) := by
  intro _
  obtain ⟨x₀⟩ := ‹Nonempty X›
  apply hY
  refine ⟨fun K hKc hKconn y₁ hy₁ y₂ hy₂ ↦ ?_⟩
  have hsub := PunctiformSpace.out ((fun y : Y ↦ (x₀, y)) '' K)
    (hKc.image (continuous_const.prodMk continuous_id))
    (hKconn.image _ (continuous_const.prodMk continuous_id).continuousOn)
  exact congrArg Prod.snd (hsub ⟨y₁, hy₁, rfl⟩ ⟨y₂, hy₂, rfl⟩)

/-- A discrete space with two distinct points is not preconnected. Duplicates a lemma pending in
pull request #358 (same contributor). -/
theorem not_preconnected_of_discrete {D : Type*} [TopologicalSpace D] [DiscreteTopology D]
    {a b : D} (hab : a ≠ b) : ¬PreconnectedSpace D := fun _ ↦
  hab (continuous_id.isConst_of_preconnectedSpace a b)

/-! ### Closed-point wedge transfer lemmas -/

/-- The quotient map `X ⊕ Y → WedgeAt X Y x₀ y₀` is continuous and surjective. -/
private theorem wedgeAt_continuous_surjective {x₀ : X} {y₀ : Y} :
    ∃ q : X ⊕ Y → WedgeAt X Y x₀ y₀, Continuous q ∧ Surjective q := by
  refine ⟨Sum.elim WedgeAt.inl WedgeAt.inr,
    WedgeAt.continuous_inl.sumElim WedgeAt.continuous_inr, fun z ↦ ?_⟩
  cases z with
  | glue => exact ⟨Sum.inl x₀, WedgeAt.inl_base⟩
  | left x => exact ⟨Sum.inl x.val, WedgeAt.inl_of_ne x.property⟩
  | right y => exact ⟨Sum.inr y.val, WedgeAt.inr_of_ne y.property⟩

/-- A closed-point wedge of separable spaces is separable. -/
theorem wedge_separableSpace [HasClosedPoint X] [HasClosedPoint Y]
    [SeparableSpace X] [SeparableSpace Y] : SeparableSpace (ClosedPointWedge X Y) := by
  obtain ⟨q, hqc, hqs⟩ := wedgeAt_continuous_surjective
    (x₀ := ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint X))
    (y₀ := ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint Y))
  have _ : SeparableSpace (WedgeAt X Y
      (ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint X))
      (ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint Y))) :=
    hqs.denseRange.separableSpace hqc
  exact (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.surjective.denseRange.separableSpace
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.continuous

/-- A closed-point wedge of compact spaces is compact. -/
theorem wedge_compactSpace [HasClosedPoint X] [HasClosedPoint Y]
    [CompactSpace X] [CompactSpace Y] : CompactSpace (ClosedPointWedge X Y) := by
  obtain ⟨q, hqc, hqs⟩ := wedgeAt_continuous_surjective
    (x₀ := ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint X))
    (y₀ := ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint Y))
  have _ : CompactSpace (WedgeAt X Y
      (ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint X))
      (ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint Y))) :=
    ⟨by rw [← hqs.range_eq]; exact isCompact_range hqc⟩
  exact (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.compactSpace

/-- If the right summand is not `σ`-compact, the closed-point wedge is not `σ`-compact. -/
theorem wedge_not_sigmaCompact_right [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (hnot : ¬SigmaCompactSpace Y) : ¬SigmaCompactSpace (ClosedPointWedge X Y) := fun _ ↦ by
  have he : IsClosedEmbedding (WedgeAt.inr (X := X) (Y := Y)
      (x₀ := ClosedPointWedge.canonicalBasepoint hX)
      (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    WedgeAt.isClosedEmbedding_inr (ClosedPointWedge.isClosed_canonicalBasepoint hX)
  have he' : IsClosedEmbedding
      ((ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm ∘
        WedgeAt.inr (X := X) (Y := Y)
          (x₀ := ClosedPointWedge.canonicalBasepoint hX)
          (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.isClosedEmbedding.comp he
  exact hnot (sigmaCompact_of_isClosedEmbedding he')

/-- If the right summand is not locally compact, the closed-point wedge is not locally compact. -/
theorem wedge_not_locallyCompact_right [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (hnot : ¬LocallyCompactSpace Y) : ¬LocallyCompactSpace (ClosedPointWedge X Y) := fun _ ↦ by
  have he : IsClosedEmbedding (WedgeAt.inr (X := X) (Y := Y)
      (x₀ := ClosedPointWedge.canonicalBasepoint hX)
      (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    WedgeAt.isClosedEmbedding_inr (ClosedPointWedge.isClosed_canonicalBasepoint hX)
  have he' : IsClosedEmbedding
      ((ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm ∘
        WedgeAt.inr (X := X) (Y := Y)
          (x₀ := ClosedPointWedge.canonicalBasepoint hX)
          (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.isClosedEmbedding.comp he
  exact hnot (locallyCompact_of_isClosedEmbedding he')

/-- Removing `glue` disconnects `WedgeAt X Y x₀ y₀` when both summands are nontrivial and have
closed basepoints, whereas removing a non-basepoint `x ∈ X` with preconnected complement in `X`
leaves `WedgeAt X Y x₀ y₀` preconnected (when `Y` is preconnected); hence the wedge is not
homogeneous. -/
theorem wedge_not_homogeneous_of_nonCutPoint_left [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [Nontrivial X] [Nontrivial Y] [PreconnectedSpace Y]
    (hnc : ∃ x : X, x ≠ ClosedPointWedge.canonicalBasepoint hX ∧ IsPreconnected ({x}ᶜ : Set X)) :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  intro _
  set x₀ := ClosedPointWedge.canonicalBasepoint hX
  set y₀ := ClosedPointWedge.canonicalBasepoint hY
  have _ : HomogeneousSpace (WedgeAt X Y x₀ y₀) :=
    Homeomorph.homogeneousSpace_of_homeomorph (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))
  obtain ⟨x, hxne, hxconn⟩ := hnc
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) x)
    (WedgeAt.glue : WedgeAt X Y x₀ y₀)
  have hcomp_conn : IsPreconnected (({WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) x}ᶜ) :
      Set (WedgeAt X Y x₀ y₀)) := by
    have hL : IsPreconnected (WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) '' ({x}ᶜ : Set X)) :=
      hxconn.image _ WedgeAt.continuous_inl.continuousOn
    have hR : IsPreconnected (range (WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := y₀))) :=
      isPreconnected_range WedgeAt.continuous_inr
    have hunion : IsPreconnected
        (WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) '' ({x}ᶜ : Set X) ∪
          range (WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := y₀))) :=
      hL.union WedgeAt.glue ⟨x₀, hxne.symm, WedgeAt.inl_base⟩ ⟨y₀, WedgeAt.inr_base⟩ hR
    have heq : WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) '' ({x}ᶜ : Set X) ∪
        range (WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := y₀)) =
        {WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) x}ᶜ := by
      ext z
      cases z with
      | glue =>
        simp only [mem_union, mem_image, mem_compl_iff, mem_singleton_iff, mem_range]
        refine ⟨fun _ hEq ↦ hxne (WedgeAt.inl_injective (hEq.symm.trans WedgeAt.inl_base.symm)),
          fun _ ↦ Or.inr ⟨y₀, WedgeAt.inr_base⟩⟩
      | left a =>
        simp only [mem_union, mem_image, mem_compl_iff, mem_singleton_iff, mem_range]
        constructor
        · rintro (⟨u, hux, hu⟩ | ⟨v, hv⟩)
          · intro hEq
            have : u = x := WedgeAt.inl_injective (hu.trans hEq)
            exact hux this
          · by_cases hv0 : v = y₀
            · rw [hv0, WedgeAt.inr_base] at hv; cases hv
            · rw [WedgeAt.inr_of_ne hv0] at hv; cases hv
        · intro hne
          refine Or.inl ⟨a.val, fun hEq ↦ hne ?_, WedgeAt.inl_of_ne a.property⟩
          rw [← hEq, WedgeAt.inl_of_ne a.property]
      | right b =>
        simp only [mem_union, mem_image, mem_compl_iff, mem_singleton_iff, mem_range]
        refine ⟨fun _ hEq ↦ ?_, fun _ ↦ Or.inr ⟨b.val, WedgeAt.inr_of_ne b.property⟩⟩
        rw [WedgeAt.inl_of_ne hxne] at hEq
        cases hEq
    rwa [heq] at hunion
  have hglue_conn : IsPreconnected (({WedgeAt.glue}ᶜ) : Set (WedgeAt X Y x₀ y₀)) := by
    have himg : h '' ({WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) x}ᶜ) = {WedgeAt.glue}ᶜ := by
      ext z
      simp only [mem_image, mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro ⟨w, hwx, rfl⟩ hzg
        exact hwx (h.injective (hzg.trans hh.symm))
      · intro hzg
        exact ⟨h.symm z, fun hEq ↦ hzg (by rw [← h.apply_symm_apply z, hEq, hh]),
          h.apply_symm_apply z⟩
    rw [← himg]
    exact hcomp_conn.image h h.continuous.continuousOn
  obtain ⟨x₁, hx₁⟩ := exists_ne x₀
  obtain ⟨y₁, hy₁⟩ := exists_ne y₀
  let U : Set (WedgeAt X Y x₀ y₀) := WedgeAt.inl '' ({x₀}ᶜ : Set X)
  let V : Set (WedgeAt X Y x₀ y₀) := WedgeAt.inr '' ({y₀}ᶜ : Set Y)
  have hUo : IsOpen U :=
    WedgeAt.isOpen_image_inl_of_notMem
      (ClosedPointWedge.isClosed_canonicalBasepoint hX).isOpen_compl (by simp)
  have hVo : IsOpen V :=
    WedgeAt.isOpen_image_inr_of_notMem
      (ClosedPointWedge.isClosed_canonicalBasepoint hY).isOpen_compl (by simp)
  have hcov : ({WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) ⊆ U ∪ V := by
    intro z hz
    cases z with
    | glue => exact (hz rfl).elim
    | left a => exact Or.inl ⟨a.val, a.property, WedgeAt.inl_of_ne a.property⟩
    | right b => exact Or.inr ⟨b.val, b.property, WedgeAt.inr_of_ne b.property⟩
  have hneU : (({WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) ∩ U).Nonempty :=
    ⟨WedgeAt.inl x₁, fun hEq ↦ hx₁ (WedgeAt.inl_injective (hEq.trans WedgeAt.inl_base.symm)),
      ⟨x₁, hx₁, rfl⟩⟩
  have hneV : (({WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) ∩ V).Nonempty :=
    ⟨WedgeAt.inr y₁, fun hEq ↦ hy₁ (WedgeAt.inr_injective (hEq.trans WedgeAt.inr_base.symm)),
      ⟨y₁, hy₁, rfl⟩⟩
  obtain ⟨z, _, ⟨u, hu, hzu⟩, ⟨v, hv, hzv⟩⟩ := hglue_conn U V hUo hVo hcov hneU hneV
  exact hu (WedgeAt.inl_eq_inr_iff.1 (hzu.trans hzv.symm)).1

/-- Swapped-summand version of `wedge_not_homogeneous_of_nonCutPoint_left`. -/
theorem wedge_not_homogeneous_of_nonCutPoint_right [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [Nontrivial X] [Nontrivial Y] [PreconnectedSpace X]
    (hnc : ∃ y : Y, y ≠ ClosedPointWedge.canonicalBasepoint hY ∧ IsPreconnected ({y}ᶜ : Set Y)) :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  intro _
  set x₀ := ClosedPointWedge.canonicalBasepoint hX
  set y₀ := ClosedPointWedge.canonicalBasepoint hY
  have e : ClosedPointWedge X Y ≃ₜ ClosedPointWedge Y X :=
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).trans
      ((WedgeAt.swapHomeomorph (x₀ := x₀) (y₀ := y₀)).trans
        (ClosedPointWedge.equivWedgeAt (X := Y) (Y := X)).symm)
  have _ : HomogeneousSpace (ClosedPointWedge Y X) := Homeomorph.homogeneousSpace_of_homeomorph e
  exact wedge_not_homogeneous_of_nonCutPoint_left (X := Y) (Y := X) hnc inferInstance

/-! ### `RigidAttachment` transfer lemmas -/

/-- If `K` is not contractible, then `RigidAttachment K d` is not contractible. -/
theorem rigidAttachment_not_contractible {K : Type} [TopologicalSpace K] {d : ℕ → K}
    (hK : ¬ContractibleSpace K) : ¬ContractibleSpace (RigidAttachment K d) :=
  not_contractible_of_retract (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).continuous
    RigidAttachment.baseRetract.continuous RigidAttachment.baseRetract_baseIncl hK

/-- If `K` is not finite-dimensional, then `RigidAttachment K d` is not finite-dimensional. -/
theorem rigidAttachment_not_finiteDimensional {K : Type} [TopologicalSpace K] {d : ℕ → K}
    (hK : ¬FiniteDimensionalSpace K) : ¬FiniteDimensionalSpace (RigidAttachment K d) := fun _ ↦
  hK (finiteDimensional_of_isClosedEmbedding (RigidAttachment.isClosedEmbedding_baseIncl (d := d)))

/-- If `K` is not totally path-disconnected, then `RigidAttachment K d` is not totally
path-disconnected. -/
theorem rigidAttachment_not_totallyPathDisconnected {K : Type} [TopologicalSpace K] {d : ℕ → K}
    (hK : ¬TotallyPathDisconnectedSpace K) :
    ¬TotallyPathDisconnectedSpace (RigidAttachment K d) := fun hR ↦
  hK ⟨fun _ _ ⟨γ⟩ ↦
    (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).injective
      (hR.eq_of_joined _ _
        ⟨γ.map (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).continuous⟩)⟩

/-- `RigidAttachment K d` is countable-dimensional whenever `K` is countable-dimensional. -/
theorem rigidAttachment_countableDimensional {K : Type} [TopologicalSpace K]
    [CountableDimensionalSpace K] {d : ℕ → K} :
    CountableDimensionalSpace (RigidAttachment K d) := by
  let A : ℕ → Set (RigidAttachment K d)
    | 0 => range (RigidAttachment.baseIncl (d := d))
    | n + 1 => {x : RigidAttachment K d |
        x.val.1 = d n ∧ x.val.2 0 = 0 ∧
          0 < (x.val.2 (RigidAttachmentsConstruction.stemEdge n) : ℝ) ∧
          RigidDendriteConstruction.IsDendritePoint
            (RigidAttachmentsConstruction.unshift n x.val.2)}
  refine countableDimensional_of_iUnion (A := A) ?_ ?_
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    rcases x.property with h0 | ⟨n, h1, hsub⟩
    · exact ⟨0, x.val.1, Subtype.ext (Prod.ext rfl h0.symm)⟩
    · rcases hsub with h0 | ⟨hz0, hpos, hdend⟩
      · exact ⟨0, x.val.1, Subtype.ext (Prod.ext rfl h0.symm)⟩
      · exact ⟨n + 1, h1, hz0, hpos, hdend⟩
  · intro m
    cases m with
    | zero =>
      have e : K ≃ₜ A 0 := (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).toHomeomorph
      exact (Homeomorph.countableDimensionalSpace_iff e).1 inferInstance
    | succ n =>
      have _ : DimAtMostOneSpace RigidDendrite := RigidDendrite.dimAtMostOneSpace
      have _ : SecondCountableTopology RigidDendrite := RigidDendrite.secondCountableTopology
      have _ : CountableDimensionalSpace RigidDendrite :=
        dimAtMostOne_secondCountable_regular_t1_countableDimensional
      let φ : A (n + 1) → RigidDendrite := fun x ↦
        ⟨RigidAttachmentsConstruction.unshift n x.val.val.2, x.property.2.2.2⟩
      have hφ_cont : Continuous φ := by
        refine Continuous.subtype_mk (continuous_pi fun e ↦ ?_) _
        by_cases he : e = 0
        · subst he
          simp only [RigidAttachmentsConstruction.unshift, Function.update_self]
          exact continuous_const
        · simp only [RigidAttachmentsConstruction.unshift, Function.update_of_ne he]
          exact (continuous_apply e).comp (continuous_snd.comp
            (continuous_subtypeVal.comp continuous_subtypeVal))
      have hφ_inj : Injective φ := by
        intro x y hxy
        apply Subtype.ext; apply Subtype.ext
        refine Prod.ext (x.property.1.trans y.property.1.symm) ?_
        funext e
        by_cases he : e = 0
        · subst he; exact x.property.2.1.trans y.property.2.1.symm
        · have := congrFun (congrArg Subtype.val hxy) e
          simpa [φ, RigidAttachmentsConstruction.unshift, Function.update_of_ne he] using this
      let ψ : RigidDendrite → K × (ℕ → I) := fun y ↦ (d n, Function.update y.val 0 0)
      have hψ_cont : Continuous ψ := continuous_const.prodMk (continuous_pi fun e ↦ by
        by_cases he : e = 0
        · subst he
          simp only [Function.update_self]
          exact continuous_const
        · simp only [Function.update_of_ne he]
          exact (continuous_apply e).comp continuous_subtypeVal)
      have hψφ : ∀ x : A (n + 1), ψ (φ x) = x.val.val := fun x ↦ by
        refine Prod.ext x.property.1.symm ?_
        funext e
        by_cases he : e = 0
        · subst he; simpa only [update_self, ψ, φ] using x.property.2.1.symm
        · simp only [RigidAttachmentsConstruction.unshift, Function.update_of_ne he, φ, ψ]
      have hφ_ind : IsInducing φ := by
        refine IsInducing.of_comp hφ_cont hψ_cont ?_
        have hcomp : ψ ∘ φ = (Subtype.val : RigidAttachment K d → K × (ℕ → I)) ∘
            (Subtype.val : A (n + 1) → RigidAttachment K d) := funext hψφ
        rw [hcomp]
        have h1 : IsInducing (Subtype.val : RigidAttachment K d → K × (ℕ → I)) := ⟨rfl⟩
        have h2 : IsInducing (Subtype.val : A (n + 1) → RigidAttachment K d) :=
          IsInducing.subtypeVal
        exact h1.comp h2
      exact countableDimensional_of_isEmbedding ⟨hφ_ind, hφ_inj⟩

end TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

end
end _Consolidated_002

-- Source: Sweep30GDoubleStick.lean
section _Consolidated_003

/-!
# Double-stick spheres `Sⁿ ∨ [0, 1] ∨ [0, 1]` at antipodal points

This module attaches two arcs `[0, 1]` to the Euclidean sphere `EuclSphere n` at the antipodal
points `e₀ = (+1, 0, …, 0)` and `-e₀ = (-1, 0, …, 0)`, via iterated `CWStick`:
`DoubleStick X a b := CWStick (CWStick X a) (WedgeAt.inl b)`.

It establishes:
* `cwStick_not_homogeneous_of_preconnected`: for any preconnected space `Y` and `y₀ : Y`,
  `CWStick Y y₀` is not homogeneous (removing the stick midpoint disconnects it while removing the
  stick tip does not).
* `doubleStick_not_hfpp`: any fixed-point-free involution of `X` swapping `a` and `b` extends to
  a fixed-point-free autohomeomorphism of `DoubleStick X a b` swapping the two sticks.
* `euclSphereDoubleStick_cwComplexSpace`: `DoubleStick (EuclSphere n) (±e₀)` is a CW-complex,
  using the standard hemisphere CW structure on `EuclSphere n` with two `k`-cells for each
  `0 ≤ k ≤ n` and `0`-cells `±e₀`.

Instantiating at `n = 3` resolves TBE-OP-4983 and TBE-OP-4987, and instantiating at `n = 1`
resolves TBE-OP-4993. Standard geometric arguments; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open TopologyByExample.CWComplexes TopologyByExample.CWManifolds
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick

open TopologyByExample

universe u

/-! ### Part 1: Non-homogeneity of any `CWStick Y y₀` -/

/-- Removing the midpoint `cwStickMid` from `CWStick Y y₀` leaves a disconnected set. -/
theorem cwStick_compl_mid_not_isPreconnected {Y : Type u} [TopologicalSpace Y] (y₀ : Y) :
    ¬IsPreconnected ({cwStickMid (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) := by
  intro hpc
  let U : Set (CWStick Y y₀) :=
    {z | ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0) z : I) : ℝ) < 1 / 2}
  let V : Set (CWStick Y y₀) :=
    {z | (1 / 2 : ℝ) < ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0) z : I) : ℝ)}
  have hUo : IsOpen U :=
    isOpen_Iio.preimage (continuous_subtypeVal.comp WedgeAt.continuous_retractRight)
  have hVo : IsOpen V :=
    isOpen_Ioi.preimage (continuous_subtypeVal.comp WedgeAt.continuous_retractRight)
  have hcov : ({cwStickMid (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) ⊆ U ∪ V := by
    intro z hz
    cases z with
    | glue =>
      left
      change ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0) WedgeAt.glue : I) : ℝ) <
        1 / 2
      rw [← WedgeAt.inr_base (X := Y) (x₀ := y₀) (y₀ := (0 : I)), WedgeAt.retractRight_inr]
      norm_num
    | left y =>
      left
      change ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)
        (WedgeAt.left y) : I) : ℝ) < 1 / 2
      rw [← WedgeAt.inl_of_ne y.property, WedgeAt.retractRight_inl]
      norm_num
    | right s =>
      have hsne : (s.val : ℝ) ≠ 1 / 2 := fun h ↦ hz <| by
        change WedgeAt.right s = WedgeAt.inr ⟨1 / 2, by norm_num, by norm_num⟩
        rw [← WedgeAt.inr_of_ne s.property]
        congr 1
        exact Subtype.ext h
      have hr : WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0) (WedgeAt.right s) =
          s.val := by
        rw [← WedgeAt.inr_of_ne s.property, WedgeAt.retractRight_inr]
      rcases lt_or_gt_of_ne hsne with hlt | hgt
      · left; change ((WedgeAt.retractRight _ : I) : ℝ) < 1 / 2; rw [hr]; exact hlt
      · right; change (1 / 2 : ℝ) < ((WedgeAt.retractRight _ : I) : ℝ); rw [hr]; exact hgt
  have hU_ne : (({cwStickMid (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) ∩ U).Nonempty := by
    refine ⟨WedgeAt.glue, fun h ↦ ?_, ?_⟩
    · have := WedgeAt.inr_injective (WedgeAt.inr_base.trans h)
      have := congrArg Subtype.val this
      norm_num at this
    · change ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)
        WedgeAt.glue : I) : ℝ) < 1 / 2
      rw [← WedgeAt.inr_base (X := Y) (x₀ := y₀) (y₀ := (0 : I)), WedgeAt.retractRight_inr]
      norm_num
  have hV_ne : (({cwStickMid (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) ∩ V).Nonempty := by
    refine ⟨cwStickTip, fun h ↦ ?_, ?_⟩
    · have := WedgeAt.inr_injective h
      have := congrArg Subtype.val this
      norm_num at this
    · change (1 / 2 : ℝ) < ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)
        (WedgeAt.inr 1) : I) : ℝ)
      rw [WedgeAt.retractRight_inr]
      norm_num
  obtain ⟨z, -, hzU, hzV⟩ := hpc U V hUo hVo hcov hU_ne hV_ne
  have h1 : ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0) z : I) : ℝ) < 1 / 2 :=
    hzU
  have h2 : (1 / 2 : ℝ) < ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)
      z : I) : ℝ) := hzV
  exact lt_asymm h1 h2

/-- Removing the tip `cwStickTip` from `CWStick Y y₀` leaves a preconnected set whenever `Y` is
preconnected. -/
theorem cwStick_compl_tip_isPreconnected {Y : Type u} [TopologicalSpace Y] [PreconnectedSpace Y]
    (y₀ : Y) :
    IsPreconnected ({cwStickTip (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) := by
  have hEq : ({cwStickTip (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) =
      range (WedgeAt.inl (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)) ∪
        WedgeAt.inr '' (Ico (0 : I) 1) := by
    ext z
    simp only [mem_compl_iff, mem_singleton_iff, mem_union, mem_range, mem_image, mem_Ico]
    constructor
    · intro hz
      cases z with
      | glue => exact Or.inl ⟨y₀, WedgeAt.inl_base⟩
      | left y => exact Or.inl ⟨y.val, WedgeAt.inl_of_ne y.property⟩
      | right s =>
        refine Or.inr ⟨s.val, ⟨s.val.property.1, ?_⟩, WedgeAt.inr_of_ne s.property⟩
        refine lt_of_le_of_ne s.val.property.2 fun h1 ↦ hz ?_
        rw [← WedgeAt.inr_of_ne s.property]
        exact congrArg WedgeAt.inr h1
    · rintro (⟨y, rfl⟩ | ⟨t, ht, rfl⟩)
      · intro h
        have := (WedgeAt.inl_eq_inr_iff.1 h).2
        exact zero_ne_one this.symm
      · intro h
        have := WedgeAt.inr_injective h
        exact ne_of_lt ht.2 this
  rw [hEq]
  have hL : IsPreconnected (range (WedgeAt.inl (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0))) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ WedgeAt.continuous_inl.continuousOn
  have hR : IsPreconnected ((WedgeAt.inr (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)) ''
      (Ico (0 : I) 1)) :=
    isPreconnected_Ico.image _ WedgeAt.continuous_inr.continuousOn
  exact hL.union WedgeAt.glue ⟨y₀, WedgeAt.inl_base⟩
    ⟨0, ⟨le_rfl, zero_lt_one⟩, WedgeAt.inr_base⟩ hR

/-- `CWStick Y y₀` is never homogeneous when `Y` is preconnected. -/
theorem cwStick_not_homogeneous_of_preconnected {Y : Type u} [TopologicalSpace Y]
    [PreconnectedSpace Y] (y₀ : Y) : ¬HomogeneousSpace (CWStick Y y₀) := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (cwStickTip (X := Y) (x₀ := y₀)) (cwStickMid (X := Y) (x₀ := y₀))
  have himg : h '' ({cwStickTip (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) =
      ({cwStickMid (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) := by
    ext z
    constructor
    · rintro ⟨w, hw, rfl⟩ hEq
      exact hw (h.injective (hEq.trans hh.symm))
    · intro hz
      refine ⟨h.symm z, fun hEq ↦ hz ?_, h.apply_symm_apply z⟩
      have := congrArg h hEq
      rwa [h.apply_symm_apply, hh] at this
  have hpc := (cwStick_compl_tip_isPreconnected y₀).image h h.continuous.continuousOn
  rw [himg] at hpc
  exact cwStick_compl_mid_not_isPreconnected y₀ hpc

/-! ### Part 2: Double-stick attachment and antipodal swap -/

/-- `X` with two sticks `[0, 1]` attached at points `a` and `b`. -/
abbrev DoubleStick (X : Type u) (a b : X) : Type u :=
  CWStick (CWStick X a) (WedgeAt.inl b)

section DoubleStickSwap

variable {X : Type u} [TopologicalSpace X] {a b : X}

private def doubleStickSwapInner (φ : X ≃ₜ X) : CWStick X a → DoubleStick X a b :=
  WedgeAt.paste (fun x ↦ WedgeAt.inl (WedgeAt.inl (φ x))) WedgeAt.inr

private def doubleStickSwapFun (φ : X ≃ₜ X) : DoubleStick X a b → DoubleStick X a b :=
  WedgeAt.paste (doubleStickSwapInner (a := a) (b := b) φ) (fun t ↦ WedgeAt.inl (WedgeAt.inr t))

private lemma doubleStickSwapInner_continuous (φ : X ≃ₜ X) (hab : φ a = b) :
    Continuous (doubleStickSwapInner (a := a) (b := b) φ) := by
  refine WedgeAt.continuous_paste (WedgeAt.continuous_inl.comp (WedgeAt.continuous_inl.comp
    φ.continuous)) WedgeAt.continuous_inr ?_
  rw [hab, WedgeAt.inl_base, WedgeAt.inr_base]

private lemma doubleStickSwapFun_continuous (φ : X ≃ₜ X)
    (hab : φ a = b) (hba : φ b = a) :
    Continuous (doubleStickSwapFun (a := a) (b := b) φ) := by
  refine WedgeAt.continuous_paste (doubleStickSwapInner_continuous φ hab)
    (WedgeAt.continuous_inl.comp WedgeAt.continuous_inr) ?_
  simp only [doubleStickSwapInner, WedgeAt.paste_inl, hba, WedgeAt.inl_base, WedgeAt.inr_base]

private lemma doubleStickSwapFun_inl_inl (φ : X ≃ₜ X) (x : X) :
    doubleStickSwapFun (a := a) (b := b) φ (WedgeAt.inl (WedgeAt.inl x)) =
      WedgeAt.inl (WedgeAt.inl (φ x)) := by
  simp only [doubleStickSwapFun, doubleStickSwapInner, WedgeAt.paste_inl]

private lemma doubleStickSwapFun_inl_inr (φ : X ≃ₜ X) (hab : φ a = b) (t : I) :
    doubleStickSwapFun (a := a) (b := b) φ (WedgeAt.inl (WedgeAt.inr t)) = WedgeAt.inr t := by
  simp only [doubleStickSwapFun, WedgeAt.paste_inl, doubleStickSwapInner]
  exact WedgeAt.paste_inr _ _ (by rw [hab, WedgeAt.inl_base, WedgeAt.inr_base]) t

private lemma doubleStickSwapFun_inr (φ : X ≃ₜ X) (hba : φ b = a) (t : I) :
    doubleStickSwapFun (a := a) (b := b) φ (WedgeAt.inr t) = WedgeAt.inl (WedgeAt.inr t) := by
  refine WedgeAt.paste_inr _ _ ?_ t
  simp only [doubleStickSwapInner, WedgeAt.paste_inl, hba, WedgeAt.inl_base, WedgeAt.inr_base]

private lemma doubleStickSwapFun_involutive (φ : X ≃ₜ X) (hinv : ∀ x, φ (φ x) = x)
    (hab : φ a = b) (hba : φ b = a) (z : DoubleStick X a b) :
    doubleStickSwapFun (a := a) (b := b) φ (doubleStickSwapFun (a := a) (b := b) φ z) = z := by
  cases z with
  | glue =>
    rw [← WedgeAt.inr_base (X := CWStick X a) (x₀ := WedgeAt.inl b) (y₀ := (0 : I)),
      doubleStickSwapFun_inr φ hba, doubleStickSwapFun_inl_inr φ hab]
  | left w =>
    rw [← WedgeAt.inl_of_ne w.property]
    cases hw : w.val with
    | glue =>
      rw [← WedgeAt.inl_base (X := X) (x₀ := a) (y₀ := (0 : I)),
        doubleStickSwapFun_inl_inl, doubleStickSwapFun_inl_inl, hinv]
    | left x =>
      rw [← WedgeAt.inl_of_ne x.property,
        doubleStickSwapFun_inl_inl, doubleStickSwapFun_inl_inl, hinv]
    | right t =>
      rw [← WedgeAt.inr_of_ne t.property,
        doubleStickSwapFun_inl_inr φ hab, doubleStickSwapFun_inr φ hba]
  | right t =>
    rw [← WedgeAt.inr_of_ne t.property,
      doubleStickSwapFun_inr φ hba, doubleStickSwapFun_inl_inr φ hab]

private lemma doubleStickSwapFun_no_fixed (φ : X ≃ₜ X) (hne : ∀ x, φ x ≠ x)
    (hab : φ a = b) (hba : φ b = a) (z : DoubleStick X a b) :
    doubleStickSwapFun (a := a) (b := b) φ z ≠ z := by
  cases z with
  | glue =>
    rw [← WedgeAt.inl_base (X := CWStick X a) (x₀ := WedgeAt.inl b) (y₀ := (0 : I)),
      doubleStickSwapFun_inl_inl]
    intro h
    exact hne b (WedgeAt.inl_injective (WedgeAt.inl_injective h))
  | left w =>
    rw [← WedgeAt.inl_of_ne w.property]
    cases hw : w.val with
    | glue =>
      rw [← WedgeAt.inl_base (X := X) (x₀ := a) (y₀ := (0 : I)), doubleStickSwapFun_inl_inl]
      intro h
      exact hne a (WedgeAt.inl_injective (WedgeAt.inl_injective h))
    | left x =>
      rw [← WedgeAt.inl_of_ne x.property, doubleStickSwapFun_inl_inl]
      intro h
      exact hne x.val (WedgeAt.inl_injective (WedgeAt.inl_injective h))
    | right t =>
      rw [← WedgeAt.inr_of_ne t.property, doubleStickSwapFun_inl_inr φ hab]
      intro h
      exact t.property (WedgeAt.inl_eq_inr_iff.1 h.symm).2
  | right t =>
    rw [← WedgeAt.inr_of_ne t.property, doubleStickSwapFun_inr φ hba]
    intro h
    exact t.property (WedgeAt.inl_eq_inr_iff.1 h).2

/-- Any fixed-point-free involution of `X` swapping `a` and `b` yields a fixed-point-free
autohomeomorphism of `DoubleStick X a b`, refuting `HomeomorphismFixedPointProperty`. -/
theorem doubleStick_not_hfpp (φ : X ≃ₜ X) (hinv : ∀ x, φ (φ x) = x)
    (hne : ∀ x, φ x ≠ x) (hab : φ a = b) (hba : φ b = a) :
    ¬HomeomorphismFixedPointProperty (DoubleStick X a b) := by
  intro hfp
  let f : DoubleStick X a b ≃ₜ DoubleStick X a b :=
    { toFun := doubleStickSwapFun φ
      invFun := doubleStickSwapFun φ
      left_inv := doubleStickSwapFun_involutive φ hinv hab hba
      right_inv := doubleStickSwapFun_involutive φ hinv hab hba
      continuous_toFun := doubleStickSwapFun_continuous φ hab hba
      continuous_invFun := doubleStickSwapFun_continuous φ hab hba }
  obtain ⟨z, hz⟩ := hfp.out f
  exact doubleStickSwapFun_no_fixed φ hne hab hba z hz

end DoubleStickSwap

/-! ### Part 3: Explicit `CWComplex` on `CWStick X (cwX.map 0 i₀ 0)` lifting `0`-cells -/

section CWStickExplicit

variable {X : Type u} [TopologicalSpace X]

private def stickUnitCell1 (v : Fin 1 → ℝ) : I :=
  ⟨max 0 (min 1 ((v 0 + 1) / 2)), le_max_left _ _,
    max_le zero_le_one (min_le_left _ _)⟩

private lemma stickUnitCell1_apply {v : Fin 1 → ℝ} (hv : v ∈ Metric.closedBall (0 : Fin 1 → ℝ) 1) :
    (stickUnitCell1 v : ℝ) = (v 0 + 1) / 2 := by
  have h1 : |v 0| ≤ 1 := by
    simpa only [Fin.isValue,
        Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans (mem_closedBall_zero_iff.mp hv)
  rcases abs_le.mp h1 with ⟨hl, hr⟩
  change max 0 (min 1 ((v 0 + 1) / 2)) = (v 0 + 1) / 2
  rw [min_eq_right (by linarith), max_eq_right (by linarith)]

private def liftCell (cwX : Topology.CWComplex (Set.univ : Set X)) (x₀ : X)
    (n : ℕ) (i : cwX.cell n) : PartialEquiv (Fin n → ℝ) (CWStick X x₀) where
  toFun v := WedgeAt.inl (cwX.map n i v)
  invFun z := (cwX.map n i).symm (WedgeAt.retractLeft z)
  source := Metric.ball 0 1
  target := WedgeAt.inl '' (cwX.map n i).target
  map_source' v hv := ⟨cwX.map n i v, (cwX.map n i).map_source (by rwa [cwX.source_eq]), rfl⟩
  map_target' z hz := by
    obtain ⟨x, hx, rfl⟩ := hz
    rw [WedgeAt.retractLeft_inl]
    have := (cwX.map n i).map_target hx
    rwa [cwX.source_eq] at this
  left_inv' v hv := by
    rw [WedgeAt.retractLeft_inl]
    exact (cwX.map n i).left_inv (by rwa [cwX.source_eq])
  right_inv' z hz := by
    obtain ⟨x, hx, rfl⟩ := hz
    rw [WedgeAt.retractLeft_inl, (cwX.map n i).right_inv hx]

private def tipCellMap (X : Type u) (x₀ : X) : PartialEquiv (Fin 0 → ℝ) (CWStick X x₀) where
  toFun _ := WedgeAt.inr 1
  invFun _ := Fin.elim0
  source := Metric.ball 0 1
  target := {WedgeAt.inr 1}
  map_source' _ _ := rfl
  map_target' _ _ := by
    rw [Metric.mem_ball, dist_zero_right]
    have : ‖(Fin.elim0 : Fin 0 → ℝ)‖ = 0 := by simp only [Pi.norm_def, Finset.univ_eq_empty,
        Finset.sup_eq_bot_of_isEmpty, bot_eq_zero', NNReal.coe_zero]
    linarith
  left_inv' v _ := by ext i; exact i.elim0
  right_inv' _ hx := hx.symm

private def arcCellMap (X : Type u) (x₀ : X) : PartialEquiv (Fin 1 → ℝ) (CWStick X x₀) where
  toFun v := WedgeAt.inr (stickUnitCell1 v)
  invFun z _ :=
    2 * ((WedgeAt.retractRight (X := X) (Y := I) (x₀ := x₀) (y₀ := 0) z : I) : ℝ) - 1
  source := Metric.ball 0 1
  target := WedgeAt.inr '' {t : I | 0 < (t : ℝ) ∧ (t : ℝ) < 1}
  map_source' v hv := by
    have h1 : |v 0| < 1 := by
      simpa only [Fin.isValue,
          Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_lt (mem_ball_zero_iff.mp hv)
    rcases abs_lt.mp h1 with ⟨hl, hr⟩
    refine ⟨stickUnitCell1 v, ?_, rfl⟩
    change 0 < (stickUnitCell1 v : ℝ) ∧ (stickUnitCell1 v : ℝ) < 1
    rw [stickUnitCell1_apply (Metric.ball_subset_closedBall hv)]
    exact ⟨by linarith, by linarith⟩
  map_target' z hz := by
    obtain ⟨t, ht, rfl⟩ := hz
    rw [WedgeAt.retractRight_inr, mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one]
    intro k; fin_cases k
    rw [Real.norm_eq_abs, abs_lt]
    exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
  left_inv' v hv := by
    ext k; fin_cases k
    rw [WedgeAt.retractRight_inr]
    change 2 * (stickUnitCell1 v : ℝ) - 1 = v 0
    rw [stickUnitCell1_apply (Metric.ball_subset_closedBall hv)]; ring
  right_inv' z hz := by
    obtain ⟨t, ht, rfl⟩ := hz
    rw [WedgeAt.retractRight_inr]
    congr 1; apply Subtype.ext
    have hv : (fun _ : Fin 1 ↦ 2 * (t : ℝ) - 1) ∈ Metric.closedBall (0 : Fin 1 → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
      intro k; fin_cases k
      rw [Real.norm_eq_abs, abs_le]
      exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
    rw [stickUnitCell1_apply hv]; ring

private lemma arcCellMap_image_closedBall (X : Type u) (x₀ : X) :
    arcCellMap X x₀ '' Metric.closedBall 0 1 =
      range (WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := (0 : I))) := by
  ext z
  simp only [mem_image, mem_range]
  constructor
  · rintro ⟨v, _, rfl⟩; exact ⟨stickUnitCell1 v, rfl⟩
  · rintro ⟨t, rfl⟩
    let v : Fin 1 → ℝ := fun _ ↦ 2 * (t : ℝ) - 1
    have hv : v ∈ Metric.closedBall (0 : Fin 1 → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
      intro k; fin_cases k
      rw [Real.norm_eq_abs, abs_le]
      exact ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
    refine ⟨v, hv, ?_⟩
    change WedgeAt.inr (stickUnitCell1 v) = WedgeAt.inr t
    congr 1; apply Subtype.ext
    rw [stickUnitCell1_apply hv]; dsimp only [Fin.isValue, v]; ring

private def stickCell (cwX : Topology.CWComplex (Set.univ : Set X)) : ℕ → Type u
  | 0 => cwX.cell 0 ⊕ PUnit
  | 1 => cwX.cell 1 ⊕ PUnit
  | n + 2 => cwX.cell (n + 2)

private def stickMapCell (cwX : Topology.CWComplex (Set.univ : Set X)) (x₀ : X) :
    (n : ℕ) → stickCell cwX n → PartialEquiv (Fin n → ℝ) (CWStick X x₀)
  | 0, Sum.inl i => liftCell cwX x₀ 0 i
  | 0, Sum.inr _ => tipCellMap X x₀
  | 1, Sum.inl i => liftCell cwX x₀ 1 i
  | 1, Sum.inr _ => arcCellMap X x₀
  | n + 2, i => liftCell cwX x₀ (n + 2) i

private lemma liftCell_disj_tip (cwX : Topology.CWComplex (Set.univ : Set X)) (x₀ : X)
    (n : ℕ) (i : cwX.cell n) :
    Disjoint (liftCell cwX x₀ n i '' Metric.ball 0 1)
      (tipCellMap X x₀ '' Metric.ball 0 1) := by
  rw [disjoint_left]
  rintro z ⟨v₁, _, rfl⟩ ⟨v₂, _, hEq⟩
  exact zero_ne_one (WedgeAt.inl_eq_inr_iff.mp hEq.symm).2.symm

private lemma liftCell_disj_arc (cwX : Topology.CWComplex (Set.univ : Set X)) (x₀ : X)
    (n : ℕ) (i : cwX.cell n) :
    Disjoint (liftCell cwX x₀ n i '' Metric.ball 0 1)
      (arcCellMap X x₀ '' Metric.ball 0 1) := by
  rw [disjoint_left]
  rintro z ⟨v₁, _, rfl⟩ ⟨v₂, hv₂, hEq⟩
  have h0 : stickUnitCell1 v₂ = 0 := (WedgeAt.inl_eq_inr_iff.mp hEq.symm).2
  obtain ⟨t, ht, htEq⟩ := (arcCellMap X x₀).map_source hv₂
  have h0t : t = 0 := WedgeAt.inr_injective (htEq.trans (congrArg WedgeAt.inr h0))
  have hpos : (0 : ℝ) < (t : ℝ) := ht.1
  rw [h0t] at hpos; norm_num at hpos

private lemma tipCell_disj_arc (X : Type u) (x₀ : X) :
    Disjoint (tipCellMap X x₀ '' Metric.ball 0 1)
      (arcCellMap X x₀ '' Metric.ball 0 1) := by
  rw [disjoint_left]
  rintro z ⟨v₁, _, rfl⟩ ⟨v₂, hv₂, hEq⟩
  obtain ⟨t, ht, htEq⟩ := (arcCellMap X x₀).map_source hv₂
  have h1t : t = 1 := WedgeAt.inr_injective (htEq.trans hEq)
  have hlt : (t : ℝ) < 1 := ht.2
  rw [h1t] at hlt; norm_num at hlt

private lemma liftCell_disj_lift (cwX : Topology.CWComplex (Set.univ : Set X)) (x₀ : X)
    (n₁ : ℕ) (i₁ : cwX.cell n₁) (n₂ : ℕ) (i₂ : cwX.cell n₂)
    (hne : (⟨n₁, i₁⟩ : Σ n, cwX.cell n) ≠ ⟨n₂, i₂⟩) :
    Disjoint (liftCell cwX x₀ n₁ i₁ '' Metric.ball 0 1)
      (liftCell cwX x₀ n₂ i₂ '' Metric.ball 0 1) := by
  rw [disjoint_left]
  rintro z ⟨v₁, hv₁, rfl⟩ ⟨v₂, hv₂, hEq⟩
  have hx := WedgeAt.inl_injective hEq
  exact Set.disjoint_left.mp (cwX.pairwiseDisjoint' (Set.mem_univ _) (Set.mem_univ _) hne)
    ⟨v₁, hv₁, rfl⟩ ⟨v₂, hv₂, hx⟩

@[instance_reducible]
private def cwStickCWComplex (cwX : Topology.CWComplex (Set.univ : Set X))
    (i₀ : cwX.cell 0) :
    Topology.CWComplex (Set.univ : Set (CWStick X (cwX.map 0 i₀ 0))) := by
  classical
  let x₀ : X := cwX.map 0 i₀ 0
  let hinjX : ∀ (n : ℕ) (i : cwX.cell n), stickCell cwX n := fun n i ↦ match n with
    | 0 => Sum.inl i
    | 1 => Sum.inl i
    | _ + 2 => i
  have hmap_injX : ∀ (n : ℕ) (i : cwX.cell n),
      stickMapCell cwX x₀ n (hinjX n i) = liftCell cwX x₀ n i := fun n i ↦ by
    match n with | 0 => rfl | 1 => rfl | _ + 2 => rfl
  have hcont_lift : ∀ (n : ℕ) (i : cwX.cell n),
      ContinuousOn (liftCell cwX x₀ n i) (Metric.closedBall 0 1) :=
    fun n i ↦ WedgeAt.continuous_inl.comp_continuousOn (cwX.continuousOn n i)
  have hcont_lift_symm : ∀ (n : ℕ) (i : cwX.cell n),
      ContinuousOn (liftCell cwX x₀ n i).symm (liftCell cwX x₀ n i).target :=
    fun n i ↦ (cwX.continuousOn_symm n i).comp WedgeAt.continuous_retractLeft.continuousOn
      fun z hz ↦ by obtain ⟨x, hx, rfl⟩ := hz; rwa [WedgeAt.retractLeft_inl]
  have hcont_arc : ContinuousOn (arcCellMap X x₀) (Metric.closedBall 0 1) :=
    (WedgeAt.continuous_inr.comp ((continuous_const.max (continuous_const.min
      (((continuous_apply 0).add continuous_const).div_const 2))).subtype_mk _)).continuousOn
  have hcont_arc_symm : ContinuousOn (arcCellMap X x₀).symm (arcCellMap X x₀).target :=
    (continuous_pi fun _ ↦
      (continuous_const.mul (continuous_subtypeVal.comp WedgeAt.continuous_retractRight)).sub
        continuous_const).continuousOn
  have hmaps_lift : ∀ (n : ℕ) (i : cwX.cell n),
      ∃ K : Π m, Finset (stickCell cwX m),
        MapsTo (liftCell cwX x₀ n i) (Metric.sphere 0 1)
          (⋃ (m < n) (j ∈ K m), stickMapCell cwX x₀ m j '' Metric.closedBall 0 1) := by
    intro n i
    obtain ⟨J, hJ⟩ := cwX.mapsTo' n i
    refine ⟨fun m ↦ (J m).image (hinjX m), fun v hv ↦ ?_⟩
    have hmem := hJ hv
    simp only [mem_iUnion, exists_prop] at hmem ⊢
    obtain ⟨m, hmn, j, hj, w, hw, hwm⟩ := hmem
    refine ⟨m, hmn, hinjX m j, Finset.mem_image_of_mem _ hj, ?_⟩
    rw [hmap_injX]
    exact ⟨w, hw, congrArg WedgeAt.inl hwm⟩
  exact Topology.CWComplex.mk
    (cell := stickCell cwX)
    (map := stickMapCell cwX x₀)
    (source_eq := fun n c ↦ by
      match n, c with
      | 0, Sum.inl _ => rfl | 0, Sum.inr _ => rfl
      | 1, Sum.inl _ => rfl | 1, Sum.inr _ => rfl | _ + 2, _ => rfl)
    (continuousOn := fun n c ↦ by
      match n, c with
      | 0, Sum.inl i => exact hcont_lift 0 i
      | 0, Sum.inr _ => exact continuousOn_const
      | 1, Sum.inl i => exact hcont_lift 1 i
      | 1, Sum.inr _ => exact hcont_arc
      | n + 2, i => exact hcont_lift (n + 2) i)
    (continuousOn_symm := fun n c ↦ by
      match n, c with
      | 0, Sum.inl i => exact hcont_lift_symm 0 i
      | 0, Sum.inr _ => exact continuousOn_const
      | 1, Sum.inl i => exact hcont_lift_symm 1 i
      | 1, Sum.inr _ => exact hcont_arc_symm
      | n + 2, i => exact hcont_lift_symm (n + 2) i)
    (pairwiseDisjoint' := by
      rintro ⟨n₁, c₁⟩ _ ⟨n₂, c₂⟩ _ hne
      match n₁, c₁, n₂, c₂ with
      | 0, Sum.inl i₁, 0, Sum.inl i₂ =>
        exact liftCell_disj_lift cwX x₀ 0 i₁ 0 i₂ (fun h ↦ hne (by
          have := eq_of_heq (Sigma.mk.inj_iff.mp h).2; subst this; rfl))
      | 0, Sum.inl i₁, 0, Sum.inr _ => exact liftCell_disj_tip cwX x₀ 0 i₁
      | 0, Sum.inr _, 0, Sum.inl i₂ => exact (liftCell_disj_tip cwX x₀ 0 i₂).symm
      | 0, Sum.inr PUnit.unit, 0, Sum.inr PUnit.unit => exact (hne rfl).elim
      | 0, Sum.inl i₁, 1, Sum.inl i₂ => exact liftCell_disj_lift cwX x₀ 0 i₁ 1 i₂ (by simp)
      | 0, Sum.inl i₁, 1, Sum.inr _ => exact liftCell_disj_arc cwX x₀ 0 i₁
      | 0, Sum.inr _, 1, Sum.inl i₂ => exact (liftCell_disj_tip cwX x₀ 1 i₂).symm
      | 0, Sum.inr _, 1, Sum.inr _ => exact tipCell_disj_arc X x₀
      | 0, Sum.inl i₁, m + 2, i₂ => exact liftCell_disj_lift cwX x₀ 0 i₁ (m + 2) i₂ (by rintro ⟨⟩)
      | 0, Sum.inr _, m + 2, i₂ => exact (liftCell_disj_tip cwX x₀ (m + 2) i₂).symm
      | 1, Sum.inl i₁, 0, Sum.inl i₂ => exact liftCell_disj_lift cwX x₀ 1 i₁ 0 i₂ (by simp)
      | 1, Sum.inl i₁, 0, Sum.inr _ => exact liftCell_disj_tip cwX x₀ 1 i₁
      | 1, Sum.inr _, 0, Sum.inl i₂ => exact (liftCell_disj_arc cwX x₀ 0 i₂).symm
      | 1, Sum.inr _, 0, Sum.inr _ => exact (tipCell_disj_arc X x₀).symm
      | 1, Sum.inl i₁, 1, Sum.inl i₂ =>
        exact liftCell_disj_lift cwX x₀ 1 i₁ 1 i₂ (fun h ↦ hne (by
          have := eq_of_heq (Sigma.mk.inj_iff.mp h).2; subst this; rfl))
      | 1, Sum.inl i₁, 1, Sum.inr _ => exact liftCell_disj_arc cwX x₀ 1 i₁
      | 1, Sum.inr _, 1, Sum.inl i₂ => exact (liftCell_disj_arc cwX x₀ 1 i₂).symm
      | 1, Sum.inr PUnit.unit, 1, Sum.inr PUnit.unit => exact (hne rfl).elim
      | 1, Sum.inl i₁, m + 2, i₂ => exact liftCell_disj_lift cwX x₀ 1 i₁ (m + 2) i₂ (by rintro ⟨⟩)
      | 1, Sum.inr _, m + 2, i₂ => exact (liftCell_disj_arc cwX x₀ (m + 2) i₂).symm
      | k + 2, i₁, 0, Sum.inl i₂ => exact liftCell_disj_lift cwX x₀ (k + 2) i₁ 0 i₂ (by rintro ⟨⟩)
      | k + 2, i₁, 0, Sum.inr _ => exact liftCell_disj_tip cwX x₀ (k + 2) i₁
      | k + 2, i₁, 1, Sum.inl i₂ => exact liftCell_disj_lift cwX x₀ (k + 2) i₁ 1 i₂ (by rintro ⟨⟩)
      | k + 2, i₁, 1, Sum.inr _ => exact liftCell_disj_arc cwX x₀ (k + 2) i₁
      | k + 2, i₁, m + 2, i₂ =>
        exact liftCell_disj_lift cwX x₀ (k + 2) i₁ (m + 2) i₂ (fun h ↦ hne (by
          obtain ⟨hkm, hi⟩ := Sigma.mk.inj_iff.mp h
          have hk : k = m := Nat.add_right_cancel hkm
          subst hk; cases hi; rfl)))
    (mapsTo' := fun n c ↦ by
      match n, c with
      | 0, Sum.inl i => exact hmaps_lift 0 i
      | 0, Sum.inr _ =>
        refine ⟨fun _ ↦ ∅, fun v hv ↦ ?_⟩
        rw [Metric.mem_sphere, dist_zero_right] at hv
        have : ‖v‖ = 0 := by simp only [Pi.norm_def, Finset.univ_eq_empty,
            Finset.sup_eq_bot_of_isEmpty, bot_eq_zero', NNReal.coe_zero]
        linarith
      | 1, Sum.inl i => exact hmaps_lift 1 i
      | 1, Sum.inr _ =>
        let J : (m : ℕ) → Finset (stickCell cwX m)
          | 0 => {Sum.inl i₀, Sum.inr PUnit.unit}
          | _ + 1 => ∅
        refine ⟨J, fun v hv ↦ ?_⟩
        have hv1 := mem_sphere_zero_iff_norm.mp hv
        have h1 : |v 0| = 1 := le_antisymm
          (by simpa only [Fin.isValue, Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_eq hv1)
          (by
            rw [← hv1]
            exact (pi_norm_le_iff_of_nonneg (abs_nonneg _)).mpr fun k ↦ by
              fin_cases k; simp only [Fin.zero_eta, Fin.isValue, Real.norm_eq_abs, Std.le_refl])
        have hmem : v ∈ Metric.closedBall (0 : Fin 1 → ℝ) 1 := Metric.sphere_subset_closedBall hv
        refine Set.mem_iUnion₂.mpr ⟨0, Nat.zero_lt_one, ?_⟩
        rcases (abs_eq zero_le_one).mp h1 with hpos | hneg
        · refine Set.mem_iUnion₂.mpr
            ⟨Sum.inr PUnit.unit, Finset.mem_insert_of_mem (Finset.mem_singleton_self _),
              ⟨0, Metric.mem_closedBall_self zero_le_one, ?_⟩⟩
          change WedgeAt.inr 1 = WedgeAt.inr (stickUnitCell1 v)
          congr 1; apply Subtype.ext
          change (1 : ℝ) = (stickUnitCell1 v : ℝ)
          rw [stickUnitCell1_apply hmem, hpos]; norm_num
        · refine Set.mem_iUnion₂.mpr
            ⟨Sum.inl i₀, Finset.mem_insert_self _ _,
              ⟨0, Metric.mem_closedBall_self zero_le_one, ?_⟩⟩
          change WedgeAt.inl x₀ = WedgeAt.inr (stickUnitCell1 v)
          rw [WedgeAt.inl_base, ← WedgeAt.inr_base (X := X) (x₀ := x₀) (y₀ := (0 : I))]
          congr 1; apply Subtype.ext
          change (0 : ℝ) = (stickUnitCell1 v : ℝ)
          rw [stickUnitCell1_apply hmem, hneg]; norm_num
      | n + 2, i => exact hmaps_lift (n + 2) i)
    (closed' := fun A _ hA ↦ by
      rw [WedgeAt.isClosed_iff]
      constructor
      · refine cwX.closed' (WedgeAt.inl ⁻¹' A) (Set.subset_univ _) fun n i ↦ ?_
        have hEq : (WedgeAt.inl ⁻¹' A) ∩ cwX.map n i '' Metric.closedBall 0 1 =
            WedgeAt.inl ⁻¹' (A ∩ stickMapCell cwX x₀ n (hinjX n i) '' Metric.closedBall 0 1) := by
          ext x; rw [hmap_injX]
          simp only [mem_inter_iff, mem_preimage, mem_image, liftCell]
          exact ⟨fun ⟨hxA, v, hv, hxv⟩ ↦ ⟨hxA, v, hv, hxv ▸ rfl⟩,
            fun ⟨hxA, v, hv, hEq⟩ ↦ ⟨hxA, v, hv, WedgeAt.inl_injective hEq⟩⟩
        rw [hEq]
        exact (hA n (hinjX n i)).preimage WedgeAt.continuous_inl
      · have hEq : WedgeAt.inr ⁻¹' A =
            WedgeAt.inr ⁻¹'
              (A ∩ stickMapCell cwX x₀ 1 (Sum.inr PUnit.unit) '' Metric.closedBall 0 1) := by
          change WedgeAt.inr ⁻¹' A =
            WedgeAt.inr ⁻¹' (A ∩ arcCellMap X x₀ '' Metric.closedBall 0 1)
          rw [arcCellMap_image_closedBall]
          ext t; simp only [mem_preimage, preimage_inter, preimage_range, subset_univ,
              inf_of_le_left]
        rw [hEq]
        exact (hA 1 (Sum.inr PUnit.unit)).preimage WedgeAt.continuous_inr)
    (union' := by
      ext z
      simp only [mem_iUnion, mem_univ, iff_true]
      cases z with
      | glue =>
        refine ⟨1, Sum.inr PUnit.unit, ?_⟩
        change WedgeAt.glue ∈ arcCellMap X x₀ '' Metric.closedBall 0 1
        rw [arcCellMap_image_closedBall]; exact ⟨0, WedgeAt.inr_base⟩
      | left x =>
        have hx : x.val ∈ ⋃ (n : ℕ) (i : cwX.cell n), cwX.map n i '' Metric.closedBall 0 1 := by
          rw [cwX.union']; trivial
        simp only [mem_iUnion] at hx
        obtain ⟨n, i, v, hv, hxv⟩ := hx
        refine ⟨n, hinjX n i, ?_⟩
        rw [hmap_injX]
        exact ⟨v, hv, by
          change WedgeAt.inl (cwX.map n i v) = WedgeAt.left x
          rw [hxv, WedgeAt.inl_of_ne x.property]⟩
      | right t =>
        refine ⟨1, Sum.inr PUnit.unit, ?_⟩
        change WedgeAt.right t ∈ arcCellMap X x₀ '' Metric.closedBall 0 1
        rw [arcCellMap_image_closedBall]; exact ⟨t.val, WedgeAt.inr_of_ne t.property⟩)

/-- Attaching sticks at two `0`-cells of a CW-complex yields a CW-complex. -/
theorem doubleStick_cwComplexSpace [T2Space X] (cwX : Topology.CWComplex (Set.univ : Set X))
    (i₀ i₁ : cwX.cell 0) :
    CWComplexSpace (DoubleStick X (cwX.map 0 i₀ 0) (cwX.map 0 i₁ 0)) := by
  have : T2Space (CWStick X (cwX.map 0 i₀ 0)) := cwStick_t2Space
  have : T2Space (DoubleStick X (cwX.map 0 i₀ 0) (cwX.map 0 i₁ 0)) := cwStick_t2Space
  let cw1 := cwStickCWComplex cwX i₀
  exact ⟨inferInstance, ⟨cwStickCWComplex cw1 (Sum.inl i₁)⟩⟩

end CWStickExplicit

/-! ### Part 4: Hemisphere CW structure on `EuclSphere n` with antipodal `0`-cells `±e₀` -/

section HemisphereCW

private def hemiSign (b : Bool) : ℝ := if b then 1 else -1

private lemma hemiSign_sq (b : Bool) : hemiSign b ^ 2 = 1 := by
  cases b <;> norm_num [hemiSign]

private lemma hemiSign_mul_self (b : Bool) : hemiSign b * hemiSign b = 1 := by
  cases b <;> norm_num [hemiSign]

/-- The positive `0`-th coordinate pole `(+1, 0, …, 0)` on `EuclSphere n`. -/
def euclSpherePolePos (n : ℕ) : EuclSphere n :=
  ⟨WithLp.toLp 2 (fun j : Fin (n + 1) ↦ if j.val = 0 then (1 : ℝ) else 0), by
    rw [euclSphere_mem_iff]
    rw [Finset.sum_eq_single (0 : Fin (n + 1))]
    · simp only [Fin.coe_ofNat_eq_mod, Nat.zero_mod, ↓reduceIte, one_pow]
    · intro j _ hj; simp only [Fin.val_eq_zero_iff, hj, ↓reduceIte, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, zero_pow]
    · intro h; exact (h (Finset.mem_univ _)).elim⟩

/-- The negative `0`-th coordinate pole `(-1, 0, …, 0)` on `EuclSphere n`. -/
def euclSpherePoleNeg (n : ℕ) : EuclSphere n :=
  ⟨WithLp.toLp 2 (fun j : Fin (n + 1) ↦ if j.val = 0 then (-1 : ℝ) else 0), by
    rw [euclSphere_mem_iff]
    rw [Finset.sum_eq_single (0 : Fin (n + 1))]
    · simp only [Fin.coe_ofNat_eq_mod, Nat.zero_mod, ↓reduceIte, even_two, Even.neg_pow, one_pow]
    · intro j _ hj; simp only [Fin.val_eq_zero_iff, hj, ↓reduceIte, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, zero_pow]
    · intro h; exact (h (Finset.mem_univ _)).elim⟩

/-- Antipodal involution `x ↦ -x` on `EuclSphere n`. -/
def euclSphereAntipodal (n : ℕ) : EuclSphere n ≃ₜ EuclSphere n where
  toFun x := ⟨-x.val, by simp only [mem_sphere_iff_norm, sub_zero, norm_neg, norm_eq_of_mem_sphere]⟩
  invFun x := ⟨-x.val, by simp⟩
  left_inv x := Subtype.ext (neg_neg x.val)
  right_inv x := Subtype.ext (neg_neg x.val)
  continuous_toFun := continuous_subtypeVal.neg.subtype_mk _
  continuous_invFun := continuous_subtypeVal.neg.subtype_mk _

/-- `euclSphereAntipodal n` is an involution. -/
lemma euclSphereAntipodal_involutive (n : ℕ) (x : EuclSphere n) :
    euclSphereAntipodal n (euclSphereAntipodal n x) = x :=
  Subtype.ext (neg_neg x.val)

/-- `euclSphereAntipodal n` has no fixed points. -/
lemma euclSphereAntipodal_no_fixed (n : ℕ) (x : EuclSphere n) :
    euclSphereAntipodal n x ≠ x := by
  intro h
  have hv : -x.val = x.val := congrArg Subtype.val h
  have h0 : x.val = 0 := by
    have : x.val + x.val = 0 := by
      calc x.val + x.val = -x.val + x.val := by rw [hv]
        _ = 0 := neg_add_cancel _
    have h2 : (2 : ℝ) • x.val = 0 := by rwa [two_smul]
    exact (smul_eq_zero.1 h2).resolve_left (by norm_num)
  have h1 : ‖x.val‖ = 1 := mem_sphere_zero_iff_norm.1 x.property
  rw [h0, norm_zero] at h1
  norm_num at h1

/-- `euclSphereAntipodal n` sends `euclSpherePolePos n` to `euclSpherePoleNeg n`. -/
lemma euclSphereAntipodal_pos (n : ℕ) :
    euclSphereAntipodal n (euclSpherePolePos n) = euclSpherePoleNeg n := by
  apply Subtype.ext; ext j
  change -(if j.val = 0 then (1 : ℝ) else 0) = if j.val = 0 then (-1 : ℝ) else 0
  split_ifs <;> norm_num

/-- `euclSphereAntipodal n` sends `euclSpherePoleNeg n` to `euclSpherePolePos n`. -/
lemma euclSphereAntipodal_neg (n : ℕ) :
    euclSphereAntipodal n (euclSpherePoleNeg n) = euclSpherePolePos n := by
  apply Subtype.ext; ext j
  change -(if j.val = 0 then (-1 : ℝ) else 0) = if j.val = 0 then (1 : ℝ) else 0
  split_ifs <;> norm_num

private lemma eucl_norm_sq_eq_sum {k : ℕ} (w : EuclideanSpace ℝ (Fin k)) :
    ‖w‖ ^ 2 = ∑ i : Fin k, (w i) ^ 2 := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun _ _ ↦ sq_nonneg _)]
  simp only [Real.norm_eq_abs, sq_abs]

private def hemiClamp {k : ℕ} (v : Fin k → ℝ) : EuclideanSpace ℝ (Fin k) :=
  let w := boxToBallHomeomorph k v
  if ‖w‖ ≤ 1 then w else ‖w‖⁻¹ • w

private lemma hemiClamp_eq_of_mem {k : ℕ} {v : Fin k → ℝ} (hv : v ∈ Metric.closedBall 0 1) :
    hemiClamp v = boxToBallHomeomorph k v := by
  have hle : ‖boxToBallHomeomorph k v‖ ≤ 1 := by
    rw [boxToBallHomeomorph_norm]
    exact mem_closedBall_zero_iff.mp hv
  exact ite_eq_left hle

private lemma hemiClamp_norm_le_one {k : ℕ} (v : Fin k → ℝ) : ‖hemiClamp v‖ ≤ 1 := by
  dsimp only [hemiClamp]
  split_ifs with h
  · exact h
  · have hpos : 0 < ‖boxToBallHomeomorph k v‖ := lt_trans zero_lt_one (not_le.1 h)
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.2 hpos), inv_mul_cancel₀ hpos.ne']

private def hemiVec (n k : ℕ) (b : Bool) (v : Fin k → ℝ) :
    EuclideanSpace ℝ (Fin (n + 1)) :=
  let u := hemiClamp v
  WithLp.toLp 2 fun j : Fin (n + 1) ↦
    if hj : j.val < k then u ⟨j.val, hj⟩
    else if j.val = k then hemiSign b * Real.sqrt (1 - ‖u‖ ^ 2)
    else 0

private lemma hemiVec_mem_sphere (n k : ℕ) (hk : k ≤ n) (b : Bool) (v : Fin k → ℝ) :
    hemiVec n k b v ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1 := by
  rw [euclSphere_mem_iff]
  set u := hemiClamp v
  have hu1 : ‖u‖ ^ 2 ≤ 1 := by nlinarith [hemiClamp_norm_le_one v, norm_nonneg u]
  let kFin : Fin (n + 1) := ⟨k, Nat.lt_succ_of_le hk⟩
  have hsum_split :
      ∑ j : Fin (n + 1), (hemiVec n k b v j) ^ 2 =
        (∑ i : Fin k, (u i) ^ 2) + (hemiSign b * Real.sqrt (1 - ‖u‖ ^ 2)) ^ 2 := by
    have hsplit : ∑ j : Fin (n + 1), (hemiVec n k b v j) ^ 2 =
        (∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ j.val < k),
          (hemiVec n k b v j) ^ 2) +
        (∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ ¬j.val < k),
          (hemiVec n k b v j) ^ 2) := (Finset.sum_filter_add_sum_filter_not _ _ _).symm
    rw [hsplit]
    congr 1
    · refine Finset.sum_bij (fun (j : Fin (n + 1)) (hj : j ∈ Finset.univ.filter _) ↦
          (⟨j.val, (Finset.mem_filter.1 hj).2⟩ : Fin k))
        (fun _ _ ↦ Finset.mem_univ _)
        (fun j₁ _ j₂ _ h ↦ Fin.ext (Fin.mk.inj h))
        (fun i _ ↦ ⟨⟨i.val, by omega⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, i.isLt⟩, rfl⟩)
        (fun j hj ↦ by
          have hlt : j.val < k := (Finset.mem_filter.1 hj).2
          simp only [hemiVec, hlt, ↓reduceDIte, u])
    · rw [Finset.sum_eq_single kFin]
      · simp only [hemiVec, lt_self_iff_false, ↓reduceDIte, ↓reduceIte, kFin, u]
      · intro j hj hne
        have hnot : ¬j.val < k := (Finset.mem_filter.1 hj).2
        have hneq : j.val ≠ k := fun h ↦ hne (Fin.ext h)
        simp only [hemiVec, hnot, ↓reduceDIte, hneq, ↓reduceIte, ne_eq, OfNat.ofNat_ne_zero,
            not_false_eq_true, zero_pow]
      · intro h
        exact (h (Finset.mem_filter.2 ⟨Finset.mem_univ _, lt_irrefl k⟩)).elim
  rw [hsum_split, ← eucl_norm_sq_eq_sum u, mul_pow, hemiSign_sq, one_mul,
    Real.sq_sqrt (sub_nonneg.2 hu1)]
  ring

private def hemiCellMap (n k : ℕ) (hk : k ≤ n) (b : Bool) (v : Fin k → ℝ) : EuclSphere n :=
  ⟨hemiVec n k b v, hemiVec_mem_sphere n k hk b v⟩

private def hemiCellInv (n k : ℕ) (hk : k ≤ n) (x : EuclSphere n) : Fin k → ℝ :=
  (boxToBallHomeomorph k).symm
    (WithLp.toLp 2 (fun i : Fin k ↦ x.val ⟨i.val, by omega⟩))

private def hemiTarget (n k : ℕ) (hk : k ≤ n) (b : Bool) : Set (EuclSphere n) :=
  {x | (∀ j : Fin (n + 1), k < j.val → x.val j = 0) ∧
    0 < hemiSign b * x.val ⟨k, Nat.lt_succ_of_le hk⟩}

private lemma hemi_sum_le_eq (n k : ℕ) (hk : k ≤ n) (x : EuclSphere n)
    (hzero : ∀ j : Fin (n + 1), k < j.val → x.val j = 0) :
    (∑ i : Fin k, (x.val ⟨i.val, by omega⟩) ^ 2) + (x.val ⟨k, Nat.lt_succ_of_le hk⟩) ^ 2 = 1 := by
  have h1 := euclSphere_norm_sq x
  let kFin : Fin (n + 1) := ⟨k, Nat.lt_succ_of_le hk⟩
  have hsplit : ∑ j : Fin (n + 1), (x.val j) ^ 2 =
      (∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ j.val < k), (x.val j) ^ 2) +
      (∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ ¬j.val < k), (x.val j) ^ 2) :=
    (Finset.sum_filter_add_sum_filter_not _ _ _).symm
  rw [hsplit] at h1
  have hL : ∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ j.val < k), (x.val j) ^ 2 =
      ∑ i : Fin k, (x.val ⟨i.val, by omega⟩) ^ 2 := by
    refine Finset.sum_bij (fun (j : Fin (n + 1)) (hj : j ∈ Finset.univ.filter _) ↦
        (⟨j.val, (Finset.mem_filter.1 hj).2⟩ : Fin k))
      (fun _ _ ↦ Finset.mem_univ _)
      (fun j₁ _ j₂ _ h ↦ Fin.ext (Fin.mk.inj h))
      (fun i _ ↦ ⟨⟨i.val, by omega⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, i.isLt⟩, rfl⟩)
      (fun j _ ↦ rfl)
  have hR : ∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ ¬j.val < k), (x.val j) ^ 2 =
      (x.val kFin) ^ 2 := by
    rw [Finset.sum_eq_single kFin]
    · intro j hj hne
      have hnot : ¬j.val < k := (Finset.mem_filter.1 hj).2
      have hgt : k < j.val := lt_of_le_of_ne (not_lt.1 hnot) (fun h ↦ hne (Fin.ext h.symm))
      rw [hzero j hgt]; norm_num
    · intro h; exact (h (Finset.mem_filter.2 ⟨Finset.mem_univ _, lt_irrefl k⟩)).elim
  rw [hL, hR] at h1
  exact h1

private def hemiPartialEquiv (n k : ℕ) (hk : k ≤ n) (b : Bool) :
    PartialEquiv (Fin k → ℝ) (EuclSphere n) where
  toFun := hemiCellMap n k hk b
  invFun := hemiCellInv n k hk
  source := Metric.ball 0 1
  target := hemiTarget n k hk b
  map_source' v hv := by
    have hu : hemiClamp v = boxToBallHomeomorph k v :=
      hemiClamp_eq_of_mem (Metric.ball_subset_closedBall hv)
    have hlt : ‖boxToBallHomeomorph k v‖ < 1 := by
      rw [boxToBallHomeomorph_norm]; exact mem_ball_zero_iff.mp hv
    refine ⟨fun j hj ↦ ?_, ?_⟩
    · have h1 : ¬j.val < k := not_lt.2 (le_of_lt hj)
      have h2 : j.val ≠ k := ne_of_gt hj
      simp only [hemiCellMap, hemiVec, h1, ↓reduceDIte, h2, ↓reduceIte]
    · change 0 < hemiSign b * hemiVec n k b v ⟨k, Nat.lt_succ_of_le hk⟩
      have hnot : ¬k < k := lt_irrefl k
      simp only [hemiVec, hnot, ↓reduceDIte, ↓reduceIte, hu]
      rw [← mul_assoc, hemiSign_mul_self, one_mul]
      exact Real.sqrt_pos.2 (by nlinarith [norm_nonneg (boxToBallHomeomorph k v)])
  map_target' x hx := by
    rw [mem_ball_zero_iff, hemiCellInv, boxToBallHomeomorph_symm_norm]
    have hsq := hemi_sum_le_eq n k hk x hx.1
    have hpos : 0 < (x.val ⟨k, Nat.lt_succ_of_le hk⟩) ^ 2 := by
      have hne : x.val ⟨k, Nat.lt_succ_of_le hk⟩ ≠ 0 := by
        intro h0; have := hx.2; rw [h0, mul_zero] at this; exact lt_irrefl 0 this
      exact sq_pos_of_ne_zero hne
    have hnorm : ‖WithLp.toLp 2 (fun i : Fin k ↦ x.val ⟨i.val, by omega⟩)‖ ^ 2 < 1 := by
      rw [eucl_norm_sq_eq_sum]
      exact lt_of_lt_of_eq (lt_add_of_pos_right _ hpos) hsq
    nlinarith [norm_nonneg (WithLp.toLp 2 (fun i : Fin k ↦ x.val ⟨i.val, by omega⟩))]
  left_inv' v hv := by
    have hu : hemiClamp v = boxToBallHomeomorph k v :=
      hemiClamp_eq_of_mem (Metric.ball_subset_closedBall hv)
    dsimp only [hemiCellInv, hemiCellMap]
    have hEq : WithLp.toLp 2 (fun i : Fin k ↦ hemiVec n k b v ⟨i.val, by omega⟩) =
        boxToBallHomeomorph k v := by
      ext i
      simp only [hemiVec, hu, boxToBallHomeomorph_norm, i.isLt, ↓reduceDIte, Fin.eta]
    rw [hEq, Homeomorph.symm_apply_apply]
  right_inv' x hx := by
    apply Subtype.ext; ext j
    let w : EuclideanSpace ℝ (Fin k) :=
      WithLp.toLp 2 (fun i : Fin k ↦ x.val ⟨i.val, by omega⟩)
    have hsq := hemi_sum_le_eq n k hk x hx.1
    have hw_sq : ‖w‖ ^ 2 = ∑ i : Fin k, (x.val ⟨i.val, by omega⟩) ^ 2 := eucl_norm_sq_eq_sum w
    have hw_le : ‖w‖ ≤ 1 := by
      have : ‖w‖ ^ 2 ≤ 1 := by nlinarith [sq_nonneg (x.val ⟨k, Nat.lt_succ_of_le hk⟩)]
      nlinarith [norm_nonneg w]
    have hcl : hemiClamp (hemiCellInv n k hk x) = w := by
      dsimp only [hemiClamp, hemiCellInv]
      rw [Homeomorph.apply_symm_apply, ite_eq_left hw_le]
    change hemiVec n k b (hemiCellInv n k hk x) j = x.val j
    dsimp only [hemiVec]
    rw [hcl]
    split_ifs with hlt heq
    · rfl
    · have hjEq : j = ⟨k, Nat.lt_succ_of_le hk⟩ := Fin.ext heq
      subst hjEq
      have h1 : 1 - ‖w‖ ^ 2 = (x.val ⟨k, Nat.lt_succ_of_le hk⟩) ^ 2 := by linarith
      rw [h1, Real.sqrt_sq_eq_abs]
      cases b
      · have hneg : x.val ⟨k, Nat.lt_succ_of_le hk⟩ < 0 := by
          have := hx.2; simp only [hemiSign, Bool.false_eq_true, ↓reduceIte] at this; linarith
        simp only [hemiSign, Bool.false_eq_true, ↓reduceIte, abs_of_neg hneg, mul_neg, neg_mul,
            one_mul, neg_neg]
      · have hpos : 0 < x.val ⟨k, Nat.lt_succ_of_le hk⟩ := by
          have := hx.2; simp only [hemiSign, ↓reduceIte] at this; linarith
        simp only [hemiSign, ↓reduceIte, abs_of_pos hpos, one_mul]
    · exact (hx.1 j (by omega)).symm

private lemma hemiPartialEquiv_continuousOn (n k : ℕ) (hk : k ≤ n) (b : Bool) :
    ContinuousOn (hemiPartialEquiv n k hk b) (Metric.closedBall 0 1) := by
  have hval : ContinuousOn (fun v : Fin k → ℝ ↦ (hemiCellMap n k hk b v).val)
      (Metric.closedBall 0 1) := by
    let g : (Fin k → ℝ) → EuclideanSpace ℝ (Fin (n + 1)) := fun v ↦
      WithLp.toLp 2 fun j : Fin (n + 1) ↦
        if hj : j.val < k then boxToBallHomeomorph k v ⟨j.val, hj⟩
        else if j.val = k then hemiSign b * Real.sqrt (1 - ‖boxToBallHomeomorph k v‖ ^ 2)
        else 0
    have hg : Continuous g := by
      refine (PiLp.continuous_toLp 2 (fun _ : Fin (n + 1) ↦ ℝ)).comp (continuous_pi fun j ↦ ?_)
      split_ifs with hlt heq
      · exact (PiLp.continuous_apply 2 (fun _ : Fin k ↦ ℝ) ⟨j.val, hlt⟩).comp
          (boxToBallHomeomorph k).continuous
      · exact continuous_const.mul (Real.continuous_sqrt.comp
          (continuous_const.sub (((boxToBallHomeomorph k).continuous.norm).pow 2)))
      · exact continuous_const
    refine hg.continuousOn.congr fun v hv ↦ ?_
    ext j
    simp only [hemiCellMap, hemiVec, hemiClamp_eq_of_mem hv, boxToBallHomeomorph_norm, g]
  exact continuousOn_iff_continuous_domRestrict.2
    ((continuousOn_iff_continuous_domRestrict.1 hval).subtype_mk _)

private lemma hemiPartialEquiv_continuousOn_symm (n k : ℕ) (hk : k ≤ n) (b : Bool) :
    ContinuousOn (hemiPartialEquiv n k hk b).symm (hemiPartialEquiv n k hk b).target := by
  have hc : Continuous (hemiCellInv n k hk) :=
    (boxToBallHomeomorph k).symm.continuous.comp
      ((PiLp.continuous_toLp 2 (fun _ : Fin k ↦ ℝ)).comp (continuous_pi fun i ↦
        (PiLp.continuous_apply 2 (fun _ : Fin (n + 1) ↦ ℝ) ⟨i.val, by omega⟩).comp
          continuous_subtypeVal))
  exact hc.continuousOn

private abbrev hemiCell (n k : ℕ) : Type :=
  PLift (k ≤ n) × Bool

private def hemiMapCell (n : ℕ) (k : ℕ) (c : hemiCell n k) :
    PartialEquiv (Fin k → ℝ) (EuclSphere n) :=
  hemiPartialEquiv n k c.1.down c.2

private lemma hemi_exists_cell_mem (n : ℕ) (x : EuclSphere n) :
    ∃ (k : ℕ) (hk : k ≤ n) (b : Bool), x ∈ hemiTarget n k hk b := by
  let S : Finset (Fin (n + 1)) := Finset.univ.filter fun j ↦ x.val j ≠ 0
  have hSne : S.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    have h0 : ∀ j : Fin (n + 1), x.val j = 0 := fun j ↦ by
      by_contra hj
      have : j ∈ S := Finset.mem_filter.2 ⟨Finset.mem_univ _, hj⟩
      rw [h] at this; exact Finset.notMem_empty _ this
    have h1 := euclSphere_norm_sq x
    simp only [h0, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, Finset.sum_const_zero,
        zero_ne_one] at h1
  let m : Fin (n + 1) := S.max' hSne
  have hm_ne : x.val m ≠ 0 := (Finset.mem_filter.1 (Finset.max'_mem S hSne)).2
  have hm_le : m.val ≤ n := Nat.lt_succ_iff.1 m.isLt
  have hzero : ∀ j : Fin (n + 1), m.val < j.val → x.val j = 0 := fun j hj ↦ by
    by_contra hne
    have hle : j ≤ m := Finset.le_max' S j (Finset.mem_filter.2 ⟨Finset.mem_univ _, hne⟩)
    exact not_le_of_gt hj hle
  rcases lt_or_gt_of_ne hm_ne with hneg | hpos
  · refine ⟨m.val, hm_le, false, hzero, ?_⟩
    simp only [hemiSign, Bool.false_eq_true, ↓reduceIte]; linarith
  · refine ⟨m.val, hm_le, true, hzero, ?_⟩
    simp only [hemiSign, ↓reduceIte]; linarith

@[instance_reducible]
private def euclSphereHemisphereCW (n : ℕ) :
    Topology.CWComplex (Set.univ : Set (EuclSphere n)) := by
  classical
  have hmem_open : ∀ (k : ℕ) (c : hemiCell n k),
      hemiMapCell n k c '' Metric.ball 0 1 = hemiTarget n k c.1.down c.2 := fun k c ↦
    (hemiPartialEquiv n k c.1.down c.2).image_source_eq_target
  have hunion : (⋃ (k : ℕ) (c : hemiCell n k),
      hemiMapCell n k c '' Metric.closedBall 0 1) = Set.univ := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨k, hk, b, hxt⟩ := hemi_exists_cell_mem n x
    have hxt' : x ∈ hemiMapCell n k (PLift.up hk, b) '' Metric.ball 0 1 := by
      rwa [hmem_open]
    obtain ⟨v, hv, rfl⟩ := hxt'
    exact ⟨k, (PLift.up hk, b), v, Metric.ball_subset_closedBall hv, rfl⟩
  exact Topology.CWComplex.mk
    (cell := hemiCell n)
    (map := hemiMapCell n)
    (source_eq := fun _ _ ↦ rfl)
    (continuousOn := fun k c ↦ hemiPartialEquiv_continuousOn n k c.1.down c.2)
    (continuousOn_symm := fun k c ↦ hemiPartialEquiv_continuousOn_symm n k c.1.down c.2)
    (pairwiseDisjoint' := by
      rintro ⟨k₁, c₁⟩ _ ⟨k₂, c₂⟩ _ hne
      change Disjoint (hemiMapCell n k₁ c₁ '' Metric.ball 0 1)
        (hemiMapCell n k₂ c₂ '' Metric.ball 0 1)
      rw [hmem_open, hmem_open, disjoint_left]
      intro x hx₁ hx₂
      have hkEq : k₁ = k₂ := by
        by_contra hkn
        rcases lt_or_gt_of_ne hkn with hlt | hgt
        · have hz := hx₁.1 ⟨k₂, Nat.lt_succ_of_le c₂.1.down⟩ hlt
          have := hx₂.2; rw [hz, mul_zero] at this; exact lt_irrefl 0 this
        · have hz := hx₂.1 ⟨k₁, Nat.lt_succ_of_le c₁.1.down⟩ hgt
          have := hx₁.2; rw [hz, mul_zero] at this; exact lt_irrefl 0 this
      subst hkEq
      rcases c₁ with ⟨⟨hk₁⟩, b₁⟩
      rcases c₂ with ⟨⟨hk₂⟩, b₂⟩
      have hbEq : b₁ = b₂ := by
        have h1 := hx₁.2; have h2 := hx₂.2
        cases b₁ <;> cases b₂ <;> simp only [hemiSign, Bool.false_eq_true, ↓reduceIte] at h1 h2
        · rfl
        · linarith
        · linarith
        · rfl
      subst hbEq
      exact hne rfl)
    (mapsTo' := fun k c ↦ by
      let J : (m : ℕ) → Finset (hemiCell n m) := fun m ↦
        if hm : m ≤ n then {(PLift.up hm, true), (PLift.up hm, false)} else ∅
      refine ⟨J, fun v hv ↦ ?_⟩
      set x := hemiCellMap n k c.1.down c.2 v
      have hv1 : ‖boxToBallHomeomorph k v‖ = 1 := by
        rw [boxToBallHomeomorph_norm]; exact mem_sphere_zero_iff_norm.mp hv
      have hu : hemiClamp v = boxToBallHomeomorph k v :=
        hemiClamp_eq_of_mem (Metric.sphere_subset_closedBall hv)
      have hxk_zero : ∀ j : Fin (n + 1), k ≤ j.val → x.val j = 0 := fun j hj ↦ by
        change hemiVec n k c.2 v j = 0
        dsimp only [hemiVec]
        have hnot : ¬j.val < k := not_lt.2 hj
        rw [dite_eq_right hnot]
        split_ifs with heq
        · rw [hu, hv1]; simp only [one_pow, sub_self, Real.sqrt_zero, mul_zero]
        · rfl
      obtain ⟨m, hm, bm, hxm⟩ := hemi_exists_cell_mem n x
      have hmk : m < k := by
        by_contra hge
        have hz := hxk_zero ⟨m, Nat.lt_succ_of_le hm⟩ (not_lt.1 hge)
        have := hxm.2; rw [hz, mul_zero] at this; exact lt_irrefl 0 this
      have hxm' : x ∈ hemiMapCell n m (PLift.up hm, bm) '' Metric.ball 0 1 := by
        rwa [hmem_open]
      obtain ⟨w, hw, hwx⟩ := hxm'
      refine mem_iUnion₂.2 ⟨m, hmk, mem_iUnion₂.2 ⟨(PLift.up hm, bm), ?_, ?_⟩⟩
      · simp only [J, hm, ↓reduceDIte, Finset.mem_insert, Finset.mem_singleton]
        cases bm <;> simp
      · exact ⟨w, Metric.ball_subset_closedBall hw, hwx⟩)
    (closed' := fun A _ hA ↦ by
      let idx : Finset (Fin (n + 1) × Bool) := Finset.univ
      have hEq : A = ⋃ p ∈ idx,
          A ∩ hemiMapCell n p.1.val (PLift.up (Nat.lt_succ_iff.1 p.1.isLt), p.2) ''
            Metric.closedBall 0 1 := by
        ext x
        simp only [mem_iUnion, mem_inter_iff, exists_prop]
        constructor
        · intro hxA
          have hxU : x ∈ ⋃ (k : ℕ) (c : hemiCell n k),
              hemiMapCell n k c '' Metric.closedBall 0 1 := by rw [hunion]; trivial
          obtain ⟨k, hxc⟩ := mem_iUnion.1 hxU
          obtain ⟨⟨⟨hk⟩, b⟩, hxc⟩ := mem_iUnion.1 hxc
          exact ⟨(⟨k, Nat.lt_succ_of_le hk⟩, b), Finset.mem_univ _, hxA, hxc⟩
        · rintro ⟨_, _, hxA, _⟩; exact hxA
      rw [hEq]
      exact isClosed_biUnion_finset fun p _ ↦
        hA p.1.val (PLift.up (Nat.lt_succ_iff.1 p.1.isLt), p.2))
    (union' := hunion)

private lemma euclSphereHemisphereCW_zero_true (n : ℕ) :
    (euclSphereHemisphereCW n).map 0 (PLift.up (Nat.zero_le n), true) 0 =
      euclSpherePolePos n := by
  apply Subtype.ext; ext j
  change hemiVec n 0 true 0 j = if j.val = 0 then 1 else 0
  have h0 : ‖hemiClamp (0 : Fin 0 → ℝ)‖ = 0 := by
    rw [hemiClamp_eq_of_mem (Metric.mem_closedBall_self zero_le_one), boxToBallHomeomorph_norm]
    simp only [Matrix.zero_empty, Pi.norm_def, Finset.univ_eq_empty, Finset.sup_eq_bot_of_isEmpty,
        bot_eq_zero', NNReal.coe_zero]
  dsimp only [hemiVec, hemiSign]
  rw [h0]
  simp only [not_lt_zero, ↓reduceDIte, Fin.val_eq_zero_iff, ↓reduceIte, ne_eq, OfNat.ofNat_ne_zero,
      not_false_eq_true, zero_pow, sub_zero, Real.sqrt_one, mul_one]

private lemma euclSphereHemisphereCW_zero_false (n : ℕ) :
    (euclSphereHemisphereCW n).map 0 (PLift.up (Nat.zero_le n), false) 0 =
      euclSpherePoleNeg n := by
  apply Subtype.ext; ext j
  change hemiVec n 0 false 0 j = if j.val = 0 then -1 else 0
  have h0 : ‖hemiClamp (0 : Fin 0 → ℝ)‖ = 0 := by
    rw [hemiClamp_eq_of_mem (Metric.mem_closedBall_self zero_le_one), boxToBallHomeomorph_norm]
    simp only [Matrix.zero_empty, Pi.norm_def, Finset.univ_eq_empty, Finset.sup_eq_bot_of_isEmpty,
        bot_eq_zero', NNReal.coe_zero]
  dsimp only [hemiVec, hemiSign]
  rw [h0]
  simp only [not_lt_zero, ↓reduceDIte, Fin.val_eq_zero_iff, Bool.false_eq_true, ↓reduceIte, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_zero, Real.sqrt_one, mul_one]

/-- `DoubleStick (EuclSphere n) (euclSpherePolePos n) (euclSpherePoleNeg n)` is a CW-complex. -/
theorem euclSphereDoubleStick_cwComplexSpace (n : ℕ) :
    CWComplexSpace
      (DoubleStick (EuclSphere n) (euclSpherePolePos n) (euclSpherePoleNeg n)) := by
  have h := doubleStick_cwComplexSpace (euclSphereHemisphereCW n)
    (PLift.up (Nat.zero_le n), true) (PLift.up (Nat.zero_le n), false)
  rwa [euclSphereHemisphereCW_zero_true, euclSphereHemisphereCW_zero_false] at h

end HemisphereCW

/-! ### Part 5: Concrete double-stick witnesses for `S³` and `S¹` -/

/-- `EuclSphere 3` with sticks attached at the antipodal poles `±e₀`. -/
abbrev Sphere3DoubleStick : Type :=
  DoubleStick (EuclSphere 3) (euclSpherePolePos 3) (euclSpherePoleNeg 3)

/-- `EuclSphere 1` with sticks attached at the antipodal poles `±e₀`. -/
abbrev Sphere1DoubleStick : Type :=
  DoubleStick (EuclSphere 1) (euclSpherePolePos 1) (euclSpherePoleNeg 1)

private instance : CompactSpace (EuclSphere 3) :=
  isCompact_iff_compactSpace.1 (isCompact_sphere _ _)

private instance : CompactSpace (EuclSphere 1) :=
  isCompact_iff_compactSpace.1 (isCompact_sphere _ _)

private instance : PathConnectedSpace (EuclSphere 3) := euclSphere_pathConnected 2

private instance : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0

private instance : T2Space (CWStick (EuclSphere 3) (euclSpherePolePos 3)) := cwStick_t2Space

private instance : T2Space (CWStick (EuclSphere 1) (euclSpherePolePos 1)) := cwStick_t2Space

private instance : CompactSpace (CWStick (EuclSphere 3) (euclSpherePolePos 3)) :=
  cwStick_compactSpace

private instance : CompactSpace (CWStick (EuclSphere 1) (euclSpherePolePos 1)) :=
  cwStick_compactSpace

private instance : PathConnectedSpace (CWStick (EuclSphere 3) (euclSpherePolePos 3)) :=
  cwStick_pathConnectedSpace

private instance : PathConnectedSpace (CWStick (EuclSphere 1) (euclSpherePolePos 1)) :=
  cwStick_pathConnectedSpace

/-- `Sphere3DoubleStick` is compact. -/
theorem sphere3DoubleStick_compactSpace : CompactSpace Sphere3DoubleStick := cwStick_compactSpace

/-- `Sphere3DoubleStick` is preconnected. -/
theorem sphere3DoubleStick_preconnectedSpace : PreconnectedSpace Sphere3DoubleStick :=
  cwStick_connectedSpace.toPreconnectedSpace

/-- `Sphere3DoubleStick` is a CW-complex. -/
theorem sphere3DoubleStick_cwComplexSpace : CWComplexSpace Sphere3DoubleStick :=
  euclSphereDoubleStick_cwComplexSpace 3

/-- `Sphere3DoubleStick` is not aspherical (homotopy equivalent to `S³`). -/
theorem sphere3DoubleStick_not_aspherical : ¬AsphericalSpace Sphere3DoubleStick := by
  rw [cwStick_aspherical_iff, cwStick_aspherical_iff]
  intro h
  exact threeSphere_not_aspherical
    (asphericalSpace_of_homeomorph threeSphereHomeomorphEuclSphere3.symm)

/-- `Sphere3DoubleStick` has finite (trivial) fundamental group. -/
theorem sphere3DoubleStick_finiteFundamentalGroup :
    FiniteFundamentalGroupSpace Sphere3DoubleStick := by
  rw [cwStick_finiteFundamentalGroup_iff, cwStick_finiteFundamentalGroup_iff]
  have : FiniteFundamentalGroupSpace ThreeSphere := threeSphere_finiteFundamentalGroup
  exact finiteFundamentalGroupSpace_of_homeomorph threeSphereHomeomorphEuclSphere3

/-- `Sphere3DoubleStick` does not have the homeomorphism fixed-point property. -/
theorem sphere3DoubleStick_not_hfpp : ¬HomeomorphismFixedPointProperty Sphere3DoubleStick :=
  doubleStick_not_hfpp (euclSphereAntipodal 3) (euclSphereAntipodal_involutive 3)
    (euclSphereAntipodal_no_fixed 3) (euclSphereAntipodal_pos 3) (euclSphereAntipodal_neg 3)

/-- `Sphere3DoubleStick` is not homogeneous. -/
theorem sphere3DoubleStick_not_homogeneous : ¬HomogeneousSpace Sphere3DoubleStick :=
  cwStick_not_homogeneous_of_preconnected _

/-- `Sphere1DoubleStick` is compact. -/
theorem sphere1DoubleStick_compactSpace : CompactSpace Sphere1DoubleStick := cwStick_compactSpace

/-- `Sphere1DoubleStick` is preconnected. -/
theorem sphere1DoubleStick_preconnectedSpace : PreconnectedSpace Sphere1DoubleStick :=
  cwStick_connectedSpace.toPreconnectedSpace

/-- `Sphere1DoubleStick` is a CW-complex. -/
theorem sphere1DoubleStick_cwComplexSpace : CWComplexSpace Sphere1DoubleStick :=
  euclSphereDoubleStick_cwComplexSpace 1

/-- `Sphere1DoubleStick` has covering dimension at most `1`. -/
theorem sphere1DoubleStick_dimAtMostOne : DimAtMostOneSpace Sphere1DoubleStick := by
  have hS1 : CoveringDimLe (EuclSphere 1) 1 :=
    Homeomorph.coveringDimLe_of_homeomorph circleHomeomorphEuclSphereOne circle_coveringDimLe_one
  have h1 : CoveringDimLe (CWStick (EuclSphere 1) (euclSpherePolePos 1)) 1 :=
    (PolishSpaces.wedgeAt_coveringDimLe_iff isClosed_singleton isClosed_singleton 1).2
      ⟨hS1, unitInterval_coveringDimLe_one⟩
  exact ⟨(PolishSpaces.wedgeAt_coveringDimLe_iff isClosed_singleton isClosed_singleton 1).2
    ⟨h1, unitInterval_coveringDimLe_one⟩⟩

/-- `Sphere1DoubleStick` does not have the homeomorphism fixed-point property. -/
theorem sphere1DoubleStick_not_hfpp : ¬HomeomorphismFixedPointProperty Sphere1DoubleStick :=
  doubleStick_not_hfpp (euclSphereAntipodal 1) (euclSphereAntipodal_involutive 1)
    (euclSphereAntipodal_no_fixed 1) (euclSphereAntipodal_pos 1) (euclSphereAntipodal_neg 1)

/-- `Sphere1DoubleStick` is not homogeneous. -/
theorem sphere1DoubleStick_not_homogeneous : ¬HomogeneousSpace Sphere1DoubleStick :=
  cwStick_not_homogeneous_of_preconnected _

end TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick

end
end _Consolidated_003

-- Source: Sweep30HDoubleArrow.lean
section _Consolidated_004

/-!
# The double arrow is strongly 2-homogeneous

We show that any ordered pair of distinct points of the double arrow space
`TopologyByExample.DoubleArrow` can be carried to any other by a self-homeomorphism.

The argument uses three kinds of self-maps. For `0 ≤ a < b ≤ 1`, the affine map
`x ↦ a + (b - a) x`, applied to the first coordinate, is an order isomorphism of the double arrow
onto its clopen interval `[(a, 1), (b, 0)]`; order isomorphisms between order topologies are
homeomorphisms. The map `(x, i) ↦ (1 - x, 1 - i)` reverses the order and is a homeomorphism
exchanging the least and greatest points. Finally, cutting at a jump `(a, 0) ⋖ (a, 1)` splits the
space into two clopen intervals, each homeomorphic to the whole space, so that homeomorphisms of the
two halves can be glued. Using these, any point can be moved to the least point, and any pair
`p < q` (cut between them) to the pair (least point, greatest point); the reversal handles pairs in
the opposite order. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set unitInterval OrderDual

namespace TopologyByExample.OpenProblems.Solutions.Sweep30HDoubleArrow

open TopologyByExample TopologyByExample.DoubleArrow

/-! ### Affine self-maps of the unit interval -/

/-- The affine map `x ↦ a + (b - a) x` from `[0, 1]` onto `[a, b]`. -/
noncomputable def aff (a b : I) (hab : a < b) (x : I) : I :=
  ⟨a + (b - a) * x, by
    have ha := a.property.1
    have hb := b.property.2
    have hx0 := x.property.1
    have hx1 := x.property.2
    have h : (a : ℝ) < b := hab
    constructor <;> nlinarith⟩

variable {a b : I} (hab : a < b)

/-- The affine map is strictly increasing. -/
theorem strictMono_aff : StrictMono (aff a b hab) := by
  intro x y hxy
  have h : (a : ℝ) < b := hab
  have hxy' : (x : ℝ) < y := hxy
  change (a : ℝ) + (b - a) * x < a + (b - a) * y
  nlinarith

/-- The affine map sends `0` to `a`. -/
theorem aff_zero : aff a b hab 0 = a := Subtype.ext (by simp [aff])

/-- The affine map sends `1` to `b`. -/
theorem aff_one : aff a b hab 1 = b := Subtype.ext (by simp [aff])

/-- The affine map is onto `[a, b]`. -/
theorem exists_aff_eq {t : I} (ht : a ≤ t) (ht' : t ≤ b) : ∃ x, aff a b hab x = t := by
  have h : (a : ℝ) < b := hab
  have h1 : (a : ℝ) ≤ t := ht
  have h2 : (t : ℝ) ≤ b := ht'
  have hba : (0 : ℝ) < b - a := by linarith
  refine ⟨⟨(t - a) / (b - a), div_nonneg (by linarith) hba.le,
    (div_le_one hba).2 (by linarith)⟩, Subtype.ext ?_⟩
  change (a : ℝ) + (b - a) * ((t - a) / (b - a)) = t
  field_simp
  ring

/-! ### Lifting increasing maps to the double arrow -/

section Lift

variable {φ : I → I} (hφ : StrictMono φ)

include hφ in
/-- The lifted point lies in the double arrow. -/
theorem lift_mem (p : DoubleArrow) :
    toLex (φ (ofLex p.val).1, (ofLex p.val).2) ∈ Icc leftEnd rightEnd := by
  have hp : (0 < (ofLex p.val).1 ∨ (ofLex p.val).2 = true) ∧
      ((ofLex p.val).1 < 1 ∨ (ofLex p.val).2 = false) := mem_iff.1 p.property
  refine mem_iff.2 ⟨hp.1.imp_left fun h ↦ ?_, hp.2.imp_left fun h ↦ ?_⟩
  · exact unitInterval.nonneg'.trans_lt (hφ h)
  · exact (hφ h).trans_le unitInterval.le_one'

/-- The map `(x, i) ↦ (φ x, i)` of the double arrow, for a strictly increasing `φ`. -/
def lift (p : DoubleArrow) : DoubleArrow := ⟨_, lift_mem hφ p⟩

include hφ in
/-- A strictly increasing self-map of `[0, 1]` keeps positive points positive. -/
theorem lt_of_pos {x : I} (hx : 0 < x) : 0 < φ x :=
  unitInterval.nonneg'.trans_lt (hφ hx)

include hφ in
/-- A strictly increasing self-map of `[0, 1]` keeps points below `1` below `1`. -/
theorem lt_one_of {x : I} (hx : x < 1) : φ x < 1 :=
  (hφ hx).trans_le unitInterval.le_one'

/-- The lift on the lower arrow. -/
theorem lift_lower {x : I} (hx : 0 < x) :
    lift hφ (lower x hx) = lower (φ x) (lt_of_pos hφ hx) := rfl

/-- The lift on the upper arrow. -/
theorem lift_upper {x : I} (hx : x < 1) :
    lift hφ (upper x hx) = upper (φ x) (lt_one_of hφ hx) := rfl

/-- The lift is strictly increasing. -/
theorem strictMono_lift : StrictMono (lift hφ) := by
  intro p q hpq
  induction p using DoubleArrow.induction with
  | lower x hx =>
    induction q using DoubleArrow.induction with
    | lower y hy =>
      rw [lift_lower, lift_lower, lower_lt_lower, hφ.lt_iff_lt]; exact lower_lt_lower.1 hpq
    | upper y hy =>
      rw [lift_lower, lift_upper, lower_lt_upper, hφ.le_iff_le]; exact lower_lt_upper.1 hpq
  | upper x hx =>
    induction q using DoubleArrow.induction with
    | lower y hy =>
      rw [lift_upper, lift_lower, upper_lt_lower, hφ.lt_iff_lt]; exact upper_lt_lower.1 hpq
    | upper y hy =>
      rw [lift_upper, lift_upper, upper_lt_upper, hφ.lt_iff_lt]; exact upper_lt_upper.1 hpq

end Lift

/-! ### Clopen intervals as copies of the double arrow -/

section Interval

variable (ha : a < 1) (hb : 0 < b)

/-- The clopen interval `[(a, 1), (b, 0)]` of the double arrow. -/
abbrev piece : Set DoubleArrow := Icc (upper a ha) (lower b hb)

include hab in
/-- The lift of the affine map lands in the interval `[(a, 1), (b, 0)]`. -/
theorem lift_mem_piece (p : DoubleArrow) : lift (strictMono_aff hab) p ∈ piece ha hb := by
  induction p using DoubleArrow.induction with
  | lower x hx =>
    rw [lift_lower]
    refine ⟨upper_le_lower.2 ?_, lower_le_lower.2 ?_⟩
    · have := strictMono_aff hab hx; rwa [aff_zero] at this
    · have := (strictMono_aff hab).monotone (unitInterval.le_one' (t := x)); rwa [aff_one] at this
  | upper x hx =>
    rw [lift_upper]
    refine ⟨upper_le_upper.2 ?_, upper_le_lower.2 ?_⟩
    · have := (strictMono_aff hab).monotone (unitInterval.nonneg' (t := x)); rwa [aff_zero] at this
    · have := strictMono_aff hab hx; rwa [aff_one] at this

/-- The order isomorphism of the double arrow onto its interval `[(a, 1), (b, 0)]`. -/
noncomputable def pieceIso : DoubleArrow ≃o piece ha hb :=
  StrictMono.orderIsoOfSurjective (fun p ↦ ⟨_, lift_mem_piece hab ha hb p⟩)
    (fun _ _ h ↦ strictMono_lift (strictMono_aff hab) h) (by
      rintro ⟨q, hq1, hq2⟩
      induction q using DoubleArrow.induction with
      | lower t ht =>
        have h1 : a < t := upper_le_lower.1 hq1
        have h2 : t ≤ b := lower_le_lower.1 hq2
        obtain ⟨x, rfl⟩ := exists_aff_eq hab h1.le h2
        have hx : 0 < x := by
          rw [← (strictMono_aff hab).lt_iff_lt, aff_zero]; exact h1
        exact ⟨lower x hx, rfl⟩
      | upper t ht =>
        have h1 : a ≤ t := upper_le_upper.1 hq1
        have h2 : t < b := upper_le_lower.1 hq2
        obtain ⟨x, rfl⟩ := exists_aff_eq hab h1 h2.le
        have hx : x < 1 := by
          rw [← (strictMono_aff hab).lt_iff_lt, aff_one]; exact h2
        exact ⟨upper x hx, rfl⟩)

/-- The homeomorphism of the double arrow onto its interval `[(a, 1), (b, 0)]`. -/
noncomputable def pieceHomeo : DoubleArrow ≃ₜ piece ha hb := (pieceIso hab ha hb).toHomeomorph

/-- The homeomorphism onto the interval is the lift of the affine map. -/
theorem pieceHomeo_apply (p : DoubleArrow) :
    (pieceHomeo hab ha hb p : DoubleArrow) = lift (strictMono_aff hab) p := rfl

end Interval

/-! ### The least and greatest points and the reversal -/

/-- The least point `(0, 1)` of the double arrow. -/
def bot : DoubleArrow := upper 0 zero_lt_one

/-- The greatest point `(1, 0)` of the double arrow. -/
def top : DoubleArrow := lower 1 zero_lt_one

/-- The reversal `(x, i) ↦ (1 - x, 1 - i)` of the double arrow. -/
def rev (p : DoubleArrow) : DoubleArrow :=
  ⟨toLex (σ (ofLex p.val).1, !(ofLex p.val).2), by
    have hp : (0 < (ofLex p.val).1 ∨ (ofLex p.val).2 = true) ∧
        ((ofLex p.val).1 < 1 ∨ (ofLex p.val).2 = false) := mem_iff.1 p.property
    refine mem_iff.2 ⟨?_, ?_⟩
    · rcases hp.2 with h | h
      · exact Or.inl (by rw [← symm_one, symm_lt_symm]; exact h)
      · exact Or.inr (by simp only [h, Bool.not_false])
    · rcases hp.1 with h | h
      · exact Or.inl (by rw [← symm_zero, symm_lt_symm]; exact h)
      · exact Or.inr (by simp only [h, Bool.not_true])⟩

/-- `1 - x` is positive for `x < 1`. -/
theorem symm_pos {x : I} (hx : x < 1) : 0 < σ x := by
  rw [← symm_one, symm_lt_symm]; exact hx

/-- `1 - x` is below `1` for `0 < x`. -/
theorem symm_lt_one {x : I} (hx : 0 < x) : σ x < 1 := by
  rw [← symm_zero, symm_lt_symm]; exact hx

/-- The reversal on the lower arrow. -/
theorem rev_lower {x : I} (hx : 0 < x) : rev (lower x hx) = upper (σ x) (symm_lt_one hx) := rfl

/-- The reversal on the upper arrow. -/
theorem rev_upper {x : I} (hx : x < 1) : rev (upper x hx) = lower (σ x) (symm_pos hx) := rfl

/-- The reversal is an involution. -/
theorem rev_rev (p : DoubleArrow) : rev (rev p) = p := by
  induction p using DoubleArrow.induction with
  | lower x hx => rw [rev_lower, rev_upper, lower_inj, symm_symm]
  | upper x hx => rw [rev_upper, rev_lower, upper_inj, symm_symm]

/-- The reversal is strictly decreasing. -/
theorem strictAnti_rev : StrictAnti rev := by
  intro p q hpq
  induction p using DoubleArrow.induction with
  | lower x hx =>
    induction q using DoubleArrow.induction with
    | lower y hy =>
      rw [rev_lower, rev_lower, upper_lt_upper, symm_lt_symm]; exact lower_lt_lower.1 hpq
    | upper y hy =>
      rw [rev_lower, rev_upper, lower_lt_upper, symm_le_symm]; exact lower_lt_upper.1 hpq
  | upper x hx =>
    induction q using DoubleArrow.induction with
    | lower y hy =>
      rw [rev_upper, rev_lower, upper_lt_lower, symm_lt_symm]; exact upper_lt_lower.1 hpq
    | upper y hy =>
      rw [rev_upper, rev_upper, lower_lt_lower, symm_lt_symm]; exact upper_lt_upper.1 hpq

/-- The reversal as a self-homeomorphism of the double arrow. -/
noncomputable def revHomeo : DoubleArrow ≃ₜ DoubleArrow :=
  have hcont : Continuous rev := by
    let r : DoubleArrow ≃o DoubleArrowᵒᵈ := StrictMono.orderIsoOfSurjective (toDual ∘ rev)
      strictAnti_rev.dual_right (fun y ↦ ⟨rev (ofDual y), by simp [rev_rev]⟩)
    exact continuous_ofDual.comp r.toHomeomorph.continuous
  { toFun := rev
    invFun := rev
    left_inv := rev_rev
    right_inv := rev_rev
    continuous_toFun := hcont
    continuous_invFun := hcont }

/-- The reversal sends the least point to the greatest. -/
theorem revHomeo_bot : revHomeo bot = top := by
  change rev (upper 0 _) = lower 1 _
  rw [rev_upper, lower_inj, symm_zero]

/-- The reversal sends the greatest point to the least. -/
theorem revHomeo_top : revHomeo top = bot := by
  rw [← revHomeo_bot]; exact rev_rev _

/-! ### Splitting at a jump -/

/-- A space is the sum of a clopen set and its complement. -/
noncomputable def clopenSum {X : Type*} [TopologicalSpace X] (S : Set X)
    (hS : IsClopen S) : S ⊕ ↥Sᶜ ≃ₜ X := by
  classical
  exact (Equiv.Set.sumCompl S).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hS.isOpen.isOpenMap_subtypeVal.sumElim hS.compl.isOpen.isOpenMap_subtypeVal)

section Split

variable {c : I} (h0 : 0 < c) (h1 : c < 1)

/-- The left piece is an open initial interval. -/
theorem piece_left_eq : piece zero_lt_one h0 = Iio (upper c h1) := by
  ext p
  induction p using DoubleArrow.induction with
  | lower x hx => simp only [mem_Icc, upper_le_lower, hx, lower_le_lower, true_and, mem_Iio,
      lower_lt_upper]
  | upper y hy => simp only [mem_Icc, upper_le_upper, zero_le, upper_le_lower, true_and, mem_Iio,
      upper_lt_upper]

/-- The right piece is the complement of the left piece. -/
theorem piece_right_eq : piece h1 zero_lt_one = (piece zero_lt_one h0)ᶜ := by
  ext p
  induction p using DoubleArrow.induction with
  | lower x hx => simp only [mem_Icc, upper_le_lower, lower_le_lower, le_one', and_true,
      mem_compl_iff, hx, true_and, not_le]
  | upper y hy => simp only [mem_Icc, upper_le_upper, upper_le_lower, hy, and_true, mem_compl_iff,
      zero_le, true_and, not_lt]

include h1 in
/-- The left piece is clopen. -/
theorem isClopen_piece_left : IsClopen (piece zero_lt_one h0) :=
  ⟨isClosed_Icc, piece_left_eq h0 h1 ▸ isOpen_Iio⟩

/-- The double arrow as the sum of two copies of itself, cut at the jump `(c, 0) ⋖ (c, 1)`. -/
noncomputable def split : DoubleArrow ⊕ DoubleArrow ≃ₜ DoubleArrow :=
  ((pieceHomeo h0 zero_lt_one h0).sumCongr ((pieceHomeo h1 h1 zero_lt_one).trans
    (Homeomorph.setCongr (piece_right_eq h0 h1)))).trans
    (clopenSum _ (isClopen_piece_left h0 h1))

/-- The left copy is the lift of `x ↦ c x`. -/
theorem split_inl (p : DoubleArrow) : split h0 h1 (Sum.inl p) = lift (strictMono_aff h0) p := rfl

/-- The right copy is the lift of `x ↦ c + (1 - c) x`. -/
theorem split_inr (p : DoubleArrow) : split h0 h1 (Sum.inr p) = lift (strictMono_aff h1) p := rfl

/-- The left copy lies below `(c, 0)`. -/
theorem split_inl_le (p : DoubleArrow) : split h0 h1 (Sum.inl p) ≤ lower c h0 :=
  (lift_mem_piece h0 zero_lt_one h0 p).2

/-- The right copy lies above `(c, 1)`. -/
theorem le_split_inr (p : DoubleArrow) : upper c h1 ≤ split h0 h1 (Sum.inr p) :=
  (lift_mem_piece h1 h1 zero_lt_one p).1

/-- The least point of the left copy is the least point. -/
theorem split_inl_bot : split h0 h1 (Sum.inl bot) = bot := by
  rw [split_inl, bot, lift_upper]; exact upper_inj.2 (aff_zero h0)

/-- The greatest point of the right copy is the greatest point. -/
theorem split_inr_top : split h0 h1 (Sum.inr top) = top := by
  rw [split_inr, top, lift_lower]; exact lower_inj.2 (aff_one h1)

/-- The least point of the right copy is `(c, 1)`. -/
theorem split_inr_bot : split h0 h1 (Sum.inr bot) = upper c h1 := by
  rw [split_inr, bot, lift_upper]; exact upper_inj.2 (aff_zero h1)

end Split

/-! ### Moving points -/

/-- Every point can be moved to the least point by a self-homeomorphism. -/
theorem exists_eq_bot (p : DoubleArrow) : ∃ h : DoubleArrow ≃ₜ DoubleArrow, h p = bot := by
  have key : ∀ (x : I) (hx : x < 1), ∃ h : DoubleArrow ≃ₜ DoubleArrow, h (upper x hx) = bot := by
    intro x hx
    rcases unitInterval.nonneg'.lt_or_eq with h0 | h0
    · let s := split h0 hx
      refine ⟨s.symm.trans ((Homeomorph.sumComm _ _).trans s), ?_⟩
      have hs : s.symm (upper x hx) = Sum.inr bot :=
        s.symm_apply_eq.2 (split_inr_bot h0 hx).symm
      simp only [Homeomorph.trans_apply, hs]
      exact split_inl_bot h0 hx
    · subst h0; exact ⟨Homeomorph.refl _, rfl⟩
  induction p using DoubleArrow.induction with
  | upper x hx => exact key x hx
  | lower x hx =>
    obtain ⟨h, hh⟩ := key (σ x) (symm_lt_one hx)
    exact ⟨revHomeo.trans h, hh⟩

/-- Every point can be moved to the greatest point by a self-homeomorphism. -/
theorem exists_eq_top (p : DoubleArrow) : ∃ h : DoubleArrow ≃ₜ DoubleArrow, h p = top := by
  obtain ⟨h, hh⟩ := exists_eq_bot p
  exact ⟨h.trans revHomeo, by simp only [Homeomorph.trans_apply, hh, revHomeo_bot]⟩

/-- Between two points `p < q` of the double arrow there is a jump `(c, 0) ⋖ (c, 1)` with
`p ≤ (c, 0)` and `(c, 1) ≤ q` (the proof follows that of
`TopologyByExample.DoubleArrow.exists_covBy_between`, which states this with an unnamed jump). -/
theorem exists_jump {p q : DoubleArrow} (h : p < q) :
    ∃ c h0 h1, p ≤ lower c h0 ∧ upper c h1 ≤ q := by
  rcases (monotone_proj h.le).lt_or_eq with hpq | hpq
  · obtain ⟨z, hpz, hzq⟩ := exists_between hpq
    refine ⟨z, unitInterval.nonneg'.trans_lt hpz, hzq.trans_le unitInterval.le_one', ?_, ?_⟩
    · induction p using DoubleArrow.induction <;> simp only [proj_lower, proj_upper] at hpz <;>
        simp [hpz, hpz.le]
    · induction q using DoubleArrow.induction <;> simp only [proj_lower, proj_upper] at hzq <;>
        simp [hzq, hzq.le]
  · induction p using DoubleArrow.induction with
    | lower x hx =>
      induction q using DoubleArrow.induction with
      | lower y hy => exact absurd hpq (lower_lt_lower.1 h).ne
      | upper y hy =>
        obtain rfl : x = y := hpq
        exact ⟨x, hx, hy, le_rfl, le_rfl⟩
    | upper x hx =>
      induction q using DoubleArrow.induction with
      | lower y hy => exact absurd hpq (upper_lt_lower.1 h).ne
      | upper y hy => exact absurd hpq (upper_lt_upper.1 h).ne

/-- Any pair `p < q` can be moved to the pair (least point, greatest point). -/
theorem exists_bot_top_of_lt {p q : DoubleArrow} (hpq : p < q) :
    ∃ h : DoubleArrow ≃ₜ DoubleArrow, h p = bot ∧ h q = top := by
  obtain ⟨c, h0, h1, hpc, hcq⟩ := exists_jump hpq
  have hjump : lower c h0 < upper c h1 := lower_lt_upper.2 le_rfl
  let s := split h0 h1
  obtain ⟨p', hp'⟩ : ∃ p', s.symm p = Sum.inl p' := by
    rcases hs : s.symm p with p' | r
    · exact ⟨p', rfl⟩
    · have : s (Sum.inr r) = p := by rw [← hs]; exact s.apply_symm_apply p
      exact absurd (hpc.trans_lt (hjump.trans_le (this ▸ le_split_inr h0 h1 r))) (lt_irrefl _)
  obtain ⟨q', hq'⟩ : ∃ q', s.symm q = Sum.inr q' := by
    rcases hs : s.symm q with r | q'
    · have : s (Sum.inl r) = q := by rw [← hs]; exact s.apply_symm_apply q
      exact absurd ((this ▸ split_inl_le h0 h1 r).trans_lt (hjump.trans_le hcq)) (lt_irrefl _)
    · exact ⟨q', rfl⟩
  obtain ⟨f, hf⟩ := exists_eq_bot p'
  obtain ⟨g, hg⟩ := exists_eq_top q'
  refine ⟨s.symm.trans ((f.sumCongr g).trans s), ?_, ?_⟩
  · simp only [Homeomorph.trans_apply, hp']
    change s (Sum.inl (f p')) = bot
    rw [hf]
    exact split_inl_bot h0 h1
  · simp only [Homeomorph.trans_apply, hq']
    change s (Sum.inr (g q')) = top
    rw [hg]
    exact split_inr_top h0 h1

/-- Any pair of distinct points can be moved to the pair (least point, greatest point). -/
theorem exists_bot_top {p q : DoubleArrow} (hpq : p ≠ q) :
    ∃ h : DoubleArrow ≃ₜ DoubleArrow, h p = bot ∧ h q = top := by
  rcases hpq.lt_or_gt with h | h
  · exact exists_bot_top_of_lt h
  · obtain ⟨g, hq, hp⟩ := exists_bot_top_of_lt h
    exact ⟨g.trans revHomeo, by simp [hp, revHomeo_top], by simp [hq, revHomeo_bot]⟩

/-- The double arrow is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace : StronglyTwoHomogeneousSpace DoubleArrow := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨f, hf₁, hf₂⟩ := exists_bot_top hx
  obtain ⟨g, hg₁, hg₂⟩ := exists_bot_top hy
  refine ⟨f.trans g.symm, ?_, ?_⟩
  · rw [Homeomorph.trans_apply, hf₁, ← hg₁, Homeomorph.symm_apply_apply]
  · rw [Homeomorph.trans_apply, hf₂, ← hg₂, Homeomorph.symm_apply_apply]

end TopologyByExample.OpenProblems.Solutions.Sweep30HDoubleArrow

end
end _Consolidated_004
