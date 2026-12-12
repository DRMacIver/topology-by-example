/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.IndecomposableContinua
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.Theorems.UniformConeTransfers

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
        simp [f, hzU, hzV]
      · have hzV : z ∈ V := hzcov.resolve_left hzU
        simp [f, hzU, hzV]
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
  · simp at hb
  · simp at hb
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
        simpa [hx] using this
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
        simpa [hy] using this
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
      left_inv := fun p ↦ by simp
      right_inv := fun p ↦ by simp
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
    simpa [hxy] using this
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
    simp [WedgeAt.inl]
  have hinr_base : WedgeAt.inr (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀) y₀ = WedgeAt.glue := by
    simp [WedgeAt.inr]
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
    ext z; simp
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
      · have : (Sigma.mk i ⁻¹' (Sigma.fst ⁻¹' s) : Set (F i)) = univ := by ext _; simp [hi]
        rw [this]; exact isOpen_univ
      · have : (Sigma.mk i ⁻¹' (Sigma.fst ⁻¹' s) : Set (F i)) = ∅ := by ext _; simp [hi]
        rw [this]; exact isOpen_empty
  have hcomp : IsPreconnected (range (Sigma.fst ∘ p)) :=
    isPreconnected_range (hfst_cont.comp p.continuous)
  have hfst : x.1 = y.1 := by
    have hx : x.1 ∈ range (Sigma.fst ∘ p) := ⟨0, by simp⟩
    have hy : y.1 ∈ range (Sigma.fst ∘ p) := ⟨1, by simp⟩
    exact TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hcomp hx hy
  rcases x with ⟨n, a⟩
  rcases y with ⟨m, b⟩
  dsimp only at hfst
  subst hfst
  have hp_fst : ∀ t : unitInterval, (p t).1 = n := fun t ↦ by
    have ht : (p t).1 ∈ range (Sigma.fst ∘ p) := ⟨t, rfl⟩
    have h0 : n ∈ range (Sigma.fst ∘ p) := ⟨0, by simp⟩
    exact TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hcomp ht h0
  let q : unitInterval → F n := fun t ↦ (hp_fst t).symm ▸ (p t).2
  have hq_eq : ∀ t, Sigma.mk n (q t) = p t := fun t ↦ by
    apply Sigma.ext
    · exact (hp_fst t).symm
    · dsimp only [q]; rw [eqRec_heq_iff]
  have hq_cont : Continuous q := by
    refine (Topology.IsOpenEmbedding.sigmaMk (σ := F) (i := n)).isInducing.continuous_iff.2 ?_
    simpa [Function.comp_def, hq_eq] using p.continuous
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
  simp [radialBump]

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
      dsimp [T]; abel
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
      dsimp [f]; abel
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
  refine ⟨H.trans h, b, hbD, by simp [Homeomorph.trans_apply, x₀, hhx₀], ?_, ?_, ?_⟩
  · intro x hxA
    have hxB : H x ∈ (B : Set E) := Finset.mem_coe.2 (Finset.mem_image_of_mem H hxA)
    simp [Homeomorph.trans_apply, hsupp (H x) (fun hU ↦ hU.2 hxB)]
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
    | zero => intro x; simp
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
    have h := hfixA x (by simpa [Finset.union_comm] using hx)
    exact ⟨by simpa [Finset.union_comm] using h.1, h.2⟩
  · intro y hy
    have h := hfixB y (by simpa [Finset.union_comm] using hy)
    exact ⟨by simpa [Finset.union_comm] using h.1, h.2⟩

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
