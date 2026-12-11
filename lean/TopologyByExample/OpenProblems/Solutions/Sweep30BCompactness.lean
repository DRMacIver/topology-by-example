/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.LocallyCompact
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.CompleteBernsteinSpace
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.RightOrderOmegaOneTail

/-!
# Shared compactness and countability lemmas for SWEEP30 worker B

This module collects reusable arguments used across multiple partial-match solutions:
* `finite_of_forall_isClosed` and `countable_of_forall_isClosed` (closed discrete sets in
  countably compact and Lindelöf spaces; duplicating lemmas from pull request #358 by the
  same contributor);
* `countablyCompactSpace_of_isClosedEmbedding`: closed subspaces preserve countable compactness;
* `not_separableSpace_of_pairwiseDisjoint_open`: uncountably many pairwise disjoint nonempty open
  sets obstruct separability;
* `sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace`: a Lindelöf weakly locally
  compact space is σ-compact;
* `exists_infinite_closed_notMem`: every infinite Hausdorff space has an infinite closed set
  missing some point;
* `KnasterDowkerBouquet` closed embedding of `KnasterKuratowskiFan`, ruling out countable
  compactness and weak local compactness;
* `CompleteArcSpace` and `CompleteBernsteinSpace` obstructions to separability, countable
  compactness, weak local compactness, first countability, and σ-compactness;
* `RightOrderOmegaOneTail` separability and weak local compactness.

These are short standard arguments; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

open TopologyByExample

/-! ### Closed discrete sets, disjoint open families, and Lindelöf weak local compactness -/

/-- In a countably compact space, a set all of whose subsets are closed is finite.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem finite_of_forall_isClosed {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X]
    {s : Set X} (h : ∀ t ⊆ s, IsClosed t) : s.Finite := by
  by_contra hinf
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ s) hinf
  have hc : IsClosed (s \ {a}) := h _ sdiff_subset
  obtain ⟨y, ⟨hy, hys⟩, hya⟩ := accPt_iff_nhds.1 ha _ (hc.isOpen_compl.mem_nhds fun h' ↦ h'.2 rfl)
  exact hy ⟨hys, hya⟩

/-- In a Lindelöf space, a set all of whose subsets are closed is countable.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem countable_of_forall_isClosed {X : Type*} [TopologicalSpace X] [LindelofSpace X]
    {s : Set X} (h : ∀ t ⊆ s, IsClosed t) : s.Countable := by
  refine (h s le_rfl).isLindelof.countable_of_isDiscrete ⟨?_⟩
  refine discreteTopology_iff_isOpen_singleton.2 fun x ↦ ?_
  have : ({x} : Set s) = Subtype.val ⁻¹' (s \ {x.val})ᶜ := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_compl_iff, Set.mem_sdiff, y.property,
      true_and, not_not]
    exact Subtype.ext_iff
  rw [this]
  exact (h _ sdiff_subset).isOpen_compl.preimage continuous_subtypeVal

/-- Closed embeddings reflect countable compactness. -/
theorem countablyCompactSpace_of_isClosedEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CountablyCompactSpace Y] {f : X → Y} (hf : IsClosedEmbedding f) :
    CountablyCompactSpace X := by
  refine ⟨fun {l} hl hcg _ ↦ ?_⟩
  have hmap_ne : (l.map f).NeBot := hl.map f
  have hmap_cg : (l.map f).IsCountablyGenerated := inferInstance
  have hle : l.map f ≤ 𝓟 (range f) :=
    le_principal_iff.2 (mem_map.2 (Filter.univ_mem' fun x ↦ mem_range_self x))
  obtain ⟨y, -, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ (f := l.map f) (by simp)
  have hy_mem : y ∈ range f := by
    rw [← hf.isClosed_range.closure_eq, mem_closure_iff_clusterPt]
    exact hy.mono hle
  obtain ⟨x, rfl⟩ := hy_mem
  refine ⟨x, mem_univ x, ?_⟩
  rw [ClusterPt, hf.isInducing.nhds_eq_comap, ← map_neBot_iff f, Filter.map_inf hf.injective,
    Filter.map_comap, inf_assoc, inf_eq_right.2 hle]
  exact hy

/-- A space admitting an uncountable family of pairwise disjoint nonempty open sets is not
separable. -/
theorem not_separableSpace_of_pairwiseDisjoint_open {X ι : Type*} [TopologicalSpace X]
    (hι : ¬Countable ι) (U : ι → Set X) (hopen : ∀ i, IsOpen (U i))
    (hne : ∀ i, (U i).Nonempty) (hdisj : ∀ i j, i ≠ j → Disjoint (U i) (U j)) :
    ¬SeparableSpace X := by
  intro _
  obtain ⟨D, hDcount, hDdense⟩ := exists_countable_dense X
  have hmem : ∀ i, ∃ x ∈ D, x ∈ U i := fun i ↦ by
    obtain ⟨x, hxU, hxD⟩ := hDdense.inter_open_nonempty (U i) (hopen i) (hne i)
    exact ⟨x, hxD, hxU⟩
  choose f hfD hfU using hmem
  have hinj : Function.Injective f := by
    intro i j hij
    by_contra hneij
    exact disjoint_left.1 (hdisj i j hneij) (hfU i) (hij ▸ hfU j)
  have hcount : Countable ι := by
    have : Countable D := hDcount.to_subtype
    exact Function.Injective.countable (f := fun i ↦ (⟨f i, hfD i⟩ : D))
      fun i j h ↦ hinj (congrArg Subtype.val h)
  exact hι hcount

/-- Every Lindelöf weakly locally compact space is σ-compact. -/
theorem sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace
    {X : Type*} [TopologicalSpace X] [LindelofSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X := by
  choose K hKcomp hKnhds using fun x : X ↦ exists_compact_mem_nhds x
  have hcov : (univ : Set X) ⊆ ⋃ x : X, interior (K x) := fun x _ ↦
    mem_iUnion.2 ⟨x, mem_interior_iff_mem_nhds.2 (hKnhds x)⟩
  obtain ⟨t, htcount, htcov⟩ :=
    isLindelof_univ.elim_countable_subcover (fun x ↦ interior (K x))
      (fun _ ↦ isOpen_interior) hcov
  rw [← isSigmaCompact_univ_iff]
  have huniv : (univ : Set X) = ⋃ x : t, K x.val := by
    refine subset_antisymm ?_ (subset_univ _)
    intro y _
    obtain ⟨x, hxt, hyx⟩ := mem_iUnion₂.1 (htcov (mem_univ y))
    exact mem_iUnion.2 ⟨⟨x, hxt⟩, interior_subset hyx⟩
  have : Countable t := htcount.to_subtype
  rw [huniv]
  exact isSigmaCompact_iUnion_of_isCompact (fun x : t ↦ K x.val) fun x ↦ hKcomp x.val

/-- Every infinite Hausdorff space has a point outside an infinite closed subset. -/
theorem exists_infinite_closed_notMem {X : Type*} [TopologicalSpace X] [T2Space X] [Infinite X] :
    ∃ (x : X) (F : Set X), IsClosed F ∧ F.Infinite ∧ x ∉ F := by
  by_cases hiso : ∃ x : X, IsOpen ({x} : Set X)
  · obtain ⟨x, hx⟩ := hiso
    exact ⟨x, {x}ᶜ, hx.isClosed_compl, (Set.finite_singleton x).infinite_compl, fun h ↦ h rfl⟩
  · push Not at hiso
    obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    obtain ⟨U, V, hU, hV, hxU, hyV, hdisj⟩ := t2_separation hxy
    refine ⟨x, Uᶜ, hU.isClosed_compl, ?_, fun h ↦ h hxU⟩
    refine Set.Infinite.mono (disjoint_left.1 hdisj.symm) ?_
    intro hVfin
    have hcl : IsClosed (V \ {y}) := hVfin.sdiff.isClosed
    have hyopen : IsOpen ({y} : Set X) := by
      have heq : ({y} : Set X) = V ∩ (V \ {y})ᶜ := by
        ext z
        simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, Set.mem_sdiff, not_and,
          not_not]
        exact ⟨fun h ↦ ⟨h ▸ hyV, fun _ ↦ h⟩, fun ⟨hzV, h⟩ ↦ h hzV⟩
      rw [heq]
      exact hV.inter hcl.isOpen_compl
    exact hiso y hyopen

/-! ### `KnasterDowkerBouquet` closed embedding of `KnasterKuratowskiFan` -/

/-- For a $T_1$ base space `D`, the inclusion `iota d` of `KnasterKuratowskiFan` into the `d`-th
petal of `KnasterDowkerBouquet D` is a closed embedding. -/
theorem knasterDowkerBouquet_isClosedEmbedding_iota {D : Type*} [TopologicalSpace D] [T1Space D]
    (d : D) : IsClosedEmbedding (KnasterDowkerBouquet.iota d) := by
  open KnasterDowkerBouquet in
  have hinj : Function.Injective (iota d) := by
    intro z₁ z₂ h
    by_cases h1 : z₁ = kApex <;> by_cases h2 : z₂ = kApex
    · exact h1.trans h2.symm
    · rw [h1, iota_kApex] at h
      by_cases hb2 : z₂ = kBase
      · rw [hb2, iota_kBase] at h; cases h
      · rw [iota_of_inner d ⟨z₂, h2, hb2⟩] at h; cases h
    · rw [h2, iota_kApex] at h
      by_cases hb1 : z₁ = kBase
      · rw [hb1, iota_kBase] at h; cases h
      · rw [iota_of_inner d ⟨z₁, h1, hb1⟩] at h; cases h
    · by_cases hb1 : z₁ = kBase <;> by_cases hb2 : z₂ = kBase
      · exact hb1.trans hb2.symm
      · rw [hb1, iota_kBase, iota_of_inner d ⟨z₂, h2, hb2⟩] at h; cases h
      · rw [hb2, iota_kBase, iota_of_inner d ⟨z₁, h1, hb1⟩] at h; cases h
      · rw [iota_of_inner d ⟨z₁, h1, hb1⟩, iota_of_inner d ⟨z₂, h2, hb2⟩] at h
        exact congrArg Subtype.val (petal_injective d h)
  have hcont : Continuous (iota d) := by
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff_mem_nhds]
    intro z hz
    by_cases h1 : z = kApex
    · subst h1
      have hap : apex ∈ U := by simpa [iota_kApex] using hz
      obtain ⟨r, hr, hball⟩ := hU.1 hap
      refine Filter.mem_of_superset (Metric.ball_mem_nhds kApex (lt_min hr d0_pos)) ?_
      intro w hw
      have hw1 : dist w kApex < r := lt_of_lt_of_le hw (min_le_left _ _)
      have hw2 : dist w kApex < d0 := lt_of_lt_of_le hw (min_le_right _ _)
      by_cases hwa : w = kApex
      · simpa [hwa, iota_kApex] using hap
      · have hwb : w ≠ kBase := fun heq ↦ hw2.ne (by rw [heq]; rfl)
        simpa [iota_of_inner d ⟨w, hwa, hwb⟩] using hball d ⟨w, hwa, hwb⟩ hw1
    · by_cases h2 : z = kBase
      · subst h2
        have hbd : base d ∈ U := by simpa [iota_kBase] using hz
        obtain ⟨V, _, hdV, ε, hε, _, hpet⟩ := hU.2.1 d hbd
        refine Filter.mem_of_superset (Metric.ball_mem_nhds kBase (lt_min hε d0_pos)) ?_
        intro w hw
        have hw1 : dist w kBase < ε := lt_of_lt_of_le hw (min_le_left _ _)
        have hw2 : dist w kBase < d0 := lt_of_lt_of_le hw (min_le_right _ _)
        by_cases hwb : w = kBase
        · simpa [hwb, iota_kBase] using hbd
        · have hwa : w ≠ kApex := fun heq ↦ hw2.ne (by rw [heq, dist_comm]; rfl)
          simpa [iota_of_inner d ⟨w, hwa, hwb⟩] using hpet d hdV ⟨w, hwa, hwb⟩ hw1
      · let zi : KInner := ⟨z, h1, h2⟩
        have hopen_inner : IsOpen (petal d ⁻¹' U) := hU.2.2 d
        have hopen_K : IsOpen ({w : K | w ≠ kApex ∧ w ≠ kBase}) :=
          isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl
        have hmem_zi : zi ∈ petal d ⁻¹' U := by
          change petal d zi ∈ U
          rwa [← iota_of_inner d zi]
        refine Filter.mem_of_superset
          ((hopen_K.isOpenEmbedding_subtypeVal.isOpenMap _ hopen_inner).mem_nhds
            ⟨zi, hmem_zi, rfl⟩) ?_
        rintro _ ⟨w, hw, rfl⟩
        change iota d w.val ∈ U
        rwa [iota_of_inner d w]
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap hcont hinj fun F hF ↦ ?_
  rw [← isOpen_compl_iff]
  refine ⟨?_, ?_, ?_⟩
  · intro hap
    have hnot : kApex ∉ F := fun hmem ↦ hap ⟨kApex, hmem, iota_kApex d⟩
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.1 hF.isOpen_compl kApex hnot
    refine ⟨r, hr, fun d' z hz ⟨w, hwF, hweq⟩ ↦ ?_⟩
    by_cases h1 : w = kApex
    · exact hnot (h1 ▸ hwF)
    · by_cases h2 : w = kBase
      · rw [h2, iota_kBase] at hweq; cases hweq
      · rw [iota_of_inner d ⟨w, h1, h2⟩] at hweq
        injection hweq with _ hzw
        have hwval : w = z.val := congrArg Subtype.val hzw
        exact hsub (show dist w kApex < r from hwval ▸ hz) hwF
  · intro d' hd'
    by_cases hdd : d' = d
    · subst d'
      have hnot : kBase ∉ F := fun hmem ↦ hd' ⟨kBase, hmem, iota_kBase d⟩
      obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.1 hF.isOpen_compl kBase hnot
      refine ⟨univ, isOpen_univ, trivial, ε, hε, fun x _ ⟨w, hwF, hweq⟩ ↦ ?_,
        fun x _ z hz ⟨w, hwF, hweq⟩ ↦ ?_⟩
      · by_cases h1 : w = kApex
        · rw [h1, iota_kApex] at hweq; cases hweq
        · by_cases h2 : w = kBase
          · exact hnot (h2 ▸ hwF)
          · rw [iota_of_inner d ⟨w, h1, h2⟩] at hweq; cases hweq
      · by_cases h1 : w = kApex
        · rw [h1, iota_kApex] at hweq; cases hweq
        · by_cases h2 : w = kBase
          · rw [h2, iota_kBase] at hweq; cases hweq
          · rw [iota_of_inner d ⟨w, h1, h2⟩] at hweq
            injection hweq with _ hzw
            have hwval : w = z.val := congrArg Subtype.val hzw
            exact hsub (show dist w kBase < ε from hwval ▸ hz) hwF
    · refine ⟨{d}ᶜ, isClosed_singleton.isOpen_compl, hdd, 1, one_pos,
        fun x hx ⟨w, _, hweq⟩ ↦ ?_, fun x hx z _ ⟨w, _, hweq⟩ ↦ ?_⟩
      · by_cases h1 : w = kApex
        · rw [h1, iota_kApex] at hweq; cases hweq
        · by_cases h2 : w = kBase
          · rw [h2, iota_kBase] at hweq
            exact hx (base_injective hweq.symm)
          · rw [iota_of_inner d ⟨w, h1, h2⟩] at hweq; cases hweq
      · by_cases h1 : w = kApex
        · rw [h1, iota_kApex] at hweq; cases hweq
        · by_cases h2 : w = kBase
          · rw [h2, iota_kBase] at hweq; cases hweq
          · rw [iota_of_inner d ⟨w, h1, h2⟩] at hweq
            injection hweq with hdx _
            exact hx hdx.symm
  · intro d'
    by_cases hdd : d' = d
    · subst d'
      have hpre : petal d ⁻¹' (iota d '' F)ᶜ = ((↑) : KInner → K) ⁻¹' Fᶜ := by
        ext z
        simp only [mem_preimage, mem_compl_iff, mem_image]
        constructor
        · intro h hzF
          exact h ⟨z.val, hzF, iota_of_inner d z⟩
        · rintro h ⟨w, hwF, hweq⟩
          rw [← iota_of_inner d z] at hweq
          exact h (hinj hweq ▸ hwF)
      rw [hpre]
      exact hF.isOpen_compl.preimage continuous_subtypeVal
    · have hpre : petal d' ⁻¹' (iota d '' F)ᶜ = univ := by
        refine eq_univ_of_forall fun z ⟨w, _, hweq⟩ ↦ ?_
        by_cases h1 : w = kApex
        · rw [h1, iota_kApex] at hweq; cases hweq
        · by_cases h2 : w = kBase
          · rw [h2, iota_kBase] at hweq; cases hweq
          · rw [iota_of_inner d ⟨w, h1, h2⟩] at hweq
            injection hweq with hdx _
            exact hdd hdx.symm
      rw [hpre]
      exact isOpen_univ

/-- `KnasterDowkerBouquet D` is never countably compact for a nonempty $T_1$ space `D`. -/
theorem knasterDowkerBouquet_not_countablyCompactSpace {D : Type*} [TopologicalSpace D]
    [T1Space D] [Nonempty D] : ¬CountablyCompactSpace (KnasterDowkerBouquet D) := by
  intro _
  have : CountablyCompactSpace KnasterKuratowskiFan :=
    countablyCompactSpace_of_isClosedEmbedding
      (knasterDowkerBouquet_isClosedEmbedding_iota (Classical.arbitrary D))
  have : CompactSpace KnasterKuratowskiFan := LindelofSpace.compactSpace
  exact KnasterKuratowskiFan.not_sigmaCompactSpace inferInstance

/-- `KnasterDowkerBouquet D` is never weakly locally compact for a nonempty $T_1$ space `D`. -/
theorem knasterDowkerBouquet_not_weaklyLocallyCompactSpace {D : Type*} [TopologicalSpace D]
    [T1Space D] [Nonempty D] : ¬WeaklyLocallyCompactSpace (KnasterDowkerBouquet D) := by
  intro _
  have : WeaklyLocallyCompactSpace KnasterKuratowskiFan :=
    (knasterDowkerBouquet_isClosedEmbedding_iota
      (Classical.arbitrary D)).weaklyLocallyCompactSpace
  exact KnasterKuratowskiFan.not_sigmaCompactSpace
    sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

/-! ### `CompleteArcSpace` obstructions -/

/-- `CompleteArcSpace X` is not separable whenever `X` is uncountable. -/
theorem completeArcSpace_not_separableSpace_of_uncountable {X : Type*} [TopologicalSpace X]
    (hX : ¬Countable X) : ¬SeparableSpace (CompleteArcSpace X) := by
  have : Infinite X := not_finite_iff_infinite.mp fun _ ↦ hX inferInstance
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  let ι := { y : X // y ≠ x₀ }
  have hι : ¬Countable ι := fun _ ↦ by
    apply hX
    have : Countable (Option ι) := inferInstance
    refine Function.Surjective.countable (f := fun o : Option ι ↦ o.elim x₀ Subtype.val) ?_
    intro x
    by_cases hx : x = x₀
    · exact ⟨none, hx.symm⟩
    · exact ⟨some ⟨x, hx⟩, rfl⟩
  let edgeOf (y : ι) : CompleteArcSpace.Edge X := ⟨(x₀, y.val), y.property.symm⟩
  let U (y : ι) : Set (CompleteArcSpace X) := range (CompleteArcSpace.edgePt (edgeOf y))
  refine not_separableSpace_of_pairwiseDisjoint_open hι U
    (fun y ↦ (CompleteArcSpace.isOpenEmbedding_edgePt (edgeOf y)).isOpen_range)
    (fun y ↦ ⟨_, ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩⟩) ?_
  intro y₁ y₂ hne
  rw [disjoint_left]
  rintro _ ⟨t₁, rfl⟩ ⟨t₂, ht⟩
  have he := (CompleteArcSpace.edgePt_eq_iff.1 ht).1
  exact hne (Subtype.ext (congrArg (fun e : CompleteArcSpace.Edge X ↦ e.val.2) he.symm))

/-- Every subset of a single-point-per-edge selection `{edgePt (x, y) (t y) | y ∈ F}` (with
`F` closed, `x ∉ F`, and `t y < 1 / 2`) is closed in `CompleteArcSpace X` for $T_1$ `X`. -/
theorem completeArcSpace_isClosed_selection {X : Type*} [TopologicalSpace X] [T1Space X]
    {x : X} {F : Set X} (hF : IsClosed F) (hxF : x ∉ F)
    (t : { y : X // y ∈ F } → CompleteArcSpace.OpenI)
    (ht : ∀ y, (t y).val < 1 / 2)
    (S : Set { y : X // y ∈ F }) :
    IsClosed ((fun y : { y : X // y ∈ F } ↦
      CompleteArcSpace.edgePt ⟨(x, y.val), fun h : x = y.val ↦ hxF (h ▸ y.property)⟩ (t y)) ''
      S) := by
  classical
  let f (y : { y : X // y ∈ F }) : CompleteArcSpace X :=
    CompleteArcSpace.edgePt ⟨(x, y.val), fun h : x = y.val ↦ hxF (h ▸ y.property)⟩ (t y)
  rw [← isOpen_compl_iff]
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hpre : CompleteArcSpace.vertex ⁻¹' (f '' S)ᶜ = univ :=
      eq_univ_of_forall fun v ⟨y, _, hy⟩ ↦ CompleteArcSpace.vertex_ne_edgePt v _ _ hy.symm
    rw [hpre]
    exact isOpen_univ
  · intro e
    by_cases h1 : e.val.1 = x
    · by_cases h2 : e.val.2 ∈ F
      · let y₀ : { y : X // y ∈ F } := ⟨e.val.2, h2⟩
        have hsub : CompleteArcSpace.edgePt e ⁻¹' (f '' S) ⊆ {t y₀} := by
          rintro s ⟨y, _, hy⟩
          obtain ⟨heq, hteq⟩ := CompleteArcSpace.edgePt_eq_iff.1 hy
          have hyy : y = y₀ := Subtype.ext (congrArg (fun p : CompleteArcSpace.Edge X ↦ p.val.2)
            heq)
          exact hyy ▸ hteq.symm
        exact ((Set.finite_singleton (t y₀)).subset hsub).isClosed.isOpen_compl
      · have hpre : CompleteArcSpace.edgePt e ⁻¹' (f '' S)ᶜ = univ :=
          eq_univ_of_forall fun s ⟨y, _, hy⟩ ↦ by
            have heq := (CompleteArcSpace.edgePt_eq_iff.1 hy).1
            have hy2 : y.val = e.val.2 := congrArg (fun p : CompleteArcSpace.Edge X ↦ p.val.2) heq
            exact h2 (hy2 ▸ y.property)
        rw [hpre]
        exact isOpen_univ
    · have hpre : CompleteArcSpace.edgePt e ⁻¹' (f '' S)ᶜ = univ :=
        eq_univ_of_forall fun s ⟨y, _, hy⟩ ↦ by
          have heq := (CompleteArcSpace.edgePt_eq_iff.1 hy).1
          have hy1 : x = e.val.1 := congrArg (fun p : CompleteArcSpace.Edge X ↦ p.val.1) heq
          exact h1 hy1.symm
      rw [hpre]
      exact isOpen_univ
  · intro v _ w hvw
    constructor
    · by_cases hvx : v = x
      · by_cases hwF : w ∈ F
        · refine ⟨(t ⟨w, hwF⟩).val, (t ⟨w, hwF⟩).property.1, fun s hs ⟨y, _, hy⟩ ↦ ?_⟩
          obtain ⟨heq, hteq⟩ := CompleteArcSpace.edgePt_eq_iff.1 hy
          have hyw : y = ⟨w, hwF⟩ := Subtype.ext
            (congrArg (fun p : CompleteArcSpace.Edge X ↦ p.val.2) heq)
          subst hyw
          exact hs.ne (congrArg Subtype.val hteq.symm)
        · refine ⟨1 / 2, by norm_num, fun s _ ⟨y, _, hy⟩ ↦ ?_⟩
          have heq := (CompleteArcSpace.edgePt_eq_iff.1 hy).1
          have hyw : y.val = w := congrArg (fun p : CompleteArcSpace.Edge X ↦ p.val.2) heq
          exact hwF (hyw ▸ y.property)
      · refine ⟨1 / 2, by norm_num, fun s _ ⟨y, _, hy⟩ ↦ ?_⟩
        have heq := (CompleteArcSpace.edgePt_eq_iff.1 hy).1
        have hv1 : x = v := congrArg (fun p : CompleteArcSpace.Edge X ↦ p.val.1) heq
        exact hvx hv1.symm
    · refine ⟨1 / 2, by norm_num, fun s hs ⟨y, _, hy⟩ ↦ ?_⟩
      obtain ⟨_, hteq⟩ := CompleteArcSpace.edgePt_eq_iff.1 hy
      have := ht y
      have hst : (t y).val = s.val := congrArg Subtype.val hteq
      linarith
  · intro v _
    by_cases hvF : v ∈ F
    · refine ⟨{x}ᶜ, isClosed_singleton.isOpen_compl, fun h ↦ hxF (h ▸ hvF),
        fun u _ ⟨y, _, hy⟩ ↦ CompleteArcSpace.vertex_ne_edgePt u _ _ hy.symm,
        fun u hu _ _ _ _ ⟨y, _, hy⟩ ↦ ?_⟩
      have heq := (CompleteArcSpace.edgePt_eq_iff.1 hy).1
      exact hu (congrArg (fun p : CompleteArcSpace.Edge X ↦ p.val.1) heq).symm
    · refine ⟨Fᶜ, hF.isOpen_compl, hvF,
        fun u _ ⟨y, _, hy⟩ ↦ CompleteArcSpace.vertex_ne_edgePt u _ _ hy.symm,
        fun _ _ w hw _ _ ⟨y, _, hy⟩ ↦ ?_⟩
      have heq := (CompleteArcSpace.edgePt_eq_iff.1 hy).1
      have hyw : y.val = w := congrArg (fun p : CompleteArcSpace.Edge X ↦ p.val.2) heq
      exact hw (hyw ▸ y.property)

/-- `CompleteArcSpace X` is not countably compact for any infinite Hausdorff space `X`. -/
theorem completeArcSpace_not_countablyCompactSpace {X : Type*} [TopologicalSpace X] [T2Space X]
    [Infinite X] : ¬CountablyCompactSpace (CompleteArcSpace X) := by
  intro _
  obtain ⟨x, F, hF, hFinf, hxF⟩ := exists_infinite_closed_notMem (X := X)
  let t0 : CompleteArcSpace.OpenI := ⟨1 / 4, by norm_num, by norm_num⟩
  let f (y : { y : X // y ∈ F }) : CompleteArcSpace X :=
    CompleteArcSpace.edgePt ⟨(x, y.val), fun h : x = y.val ↦ hxF (h ▸ y.property)⟩ t0
  have hinj : Function.Injective f := fun y₁ y₂ h ↦
    Subtype.ext (congrArg (fun p : CompleteArcSpace.Edge X ↦ p.val.2)
      (CompleteArcSpace.edgePt_eq_iff.1 h).1)
  have hfin : (range f).Finite := by
    refine finite_of_forall_isClosed fun T hT ↦ ?_
    have hTeq : T = f '' (f ⁻¹' T) := (image_preimage_eq_iff.2 hT).symm
    rw [hTeq]
    exact completeArcSpace_isClosed_selection hF hxF (fun _ ↦ t0) (fun _ ↦ by norm_num [t0]) _
  have hFfin : F.Finite := by
    have : Finite (range f) := hfin.to_subtype
    have : Finite { y : X // y ∈ F } := Finite.of_injective
      (fun y ↦ (⟨f y, mem_range_self y⟩ : range f)) (fun y₁ y₂ h ↦ hinj (congrArg Subtype.val h))
    exact Set.toFinite F
  exact hFinf hFfin

/-- `CompleteArcSpace X` is not weakly locally compact for any infinite Hausdorff space `X`. -/
theorem completeArcSpace_not_weaklyLocallyCompactSpace {X : Type*} [TopologicalSpace X]
    [T2Space X] [Infinite X] : ¬WeaklyLocallyCompactSpace (CompleteArcSpace X) := by
  intro _
  obtain ⟨x, F, hF, hFinf, hxF⟩ := exists_infinite_closed_notMem (X := X)
  obtain ⟨K, hKcomp, hKnhds⟩ := exists_compact_mem_nhds (CompleteArcSpace.vertex x)
  obtain ⟨W, hWK, hWopen, hxW⟩ := mem_nhds_iff.1 hKnhds
  have hpick : ∀ y : { y : X // y ∈ F }, ∃ t : CompleteArcSpace.OpenI, t.val < 1 / 2 ∧
      CompleteArcSpace.edgePt ⟨(x, y.val), fun h : x = y.val ↦ hxF (h ▸ y.property)⟩ t ∈ W :=
    fun y ↦ by
      obtain ⟨⟨ε, hε, hout⟩, _⟩ := hWopen.2.2.1 x hxW y.val (fun h ↦ hxF (h ▸ y.property))
      let r : ℝ := min (ε / 2) (1 / 4)
      have hr0 : 0 < r := lt_min (half_pos hε) (by norm_num)
      have hr1 : r < 1 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
      refine ⟨⟨r, hr0, hr1⟩, lt_of_le_of_lt (min_le_right _ _) (by norm_num),
        hout ⟨r, hr0, hr1⟩ (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε))⟩
  choose t ht htW using hpick
  let f (y : { y : X // y ∈ F }) : CompleteArcSpace X :=
    CompleteArcSpace.edgePt ⟨(x, y.val), fun h : x = y.val ↦ hxF (h ▸ y.property)⟩ (t y)
  have hinj : Function.Injective f := fun y₁ y₂ h ↦
    Subtype.ext (congrArg (fun p : CompleteArcSpace.Edge X ↦ p.val.2)
      (CompleteArcSpace.edgePt_eq_iff.1 h).1)
  have hsubK : range f ⊆ K := by
    rintro _ ⟨y, rfl⟩
    exact hWK (htW y)
  have hcomp : IsCompact (range f) := by
    have hcl : IsClosed (range f) := by
      simpa only [image_univ] using completeArcSpace_isClosed_selection hF hxF t ht univ
    exact hKcomp.of_isClosed_subset hcl hsubK
  have hfin : (range f).Finite := by
    have : CompactSpace (range f) := isCompact_iff_compactSpace.1 hcomp
    have hfin_univ : (univ : Set (range f)).Finite := by
      refine finite_of_forall_isClosed fun S _ ↦ ?_
      have hcl : IsClosed (Subtype.val '' S) := by
        have heq : Subtype.val '' S = f '' (f ⁻¹' (Subtype.val '' S)) :=
          (image_preimage_eq_iff.2 (by rintro _ ⟨z, _, rfl⟩; exact z.property)).symm
        rw [heq]
        exact completeArcSpace_isClosed_selection hF hxF t ht _
      have hpre : S = Subtype.val ⁻¹' (Subtype.val '' S) :=
        (preimage_image_eq S Subtype.val_injective).symm
      rw [hpre]
      exact hcl.preimage continuous_subtypeVal
    exact Set.finite_coe_iff.1 (Set.finite_univ_iff.1 hfin_univ)
  have hFfin : F.Finite := by
    have : Finite (range f) := hfin.to_subtype
    have : Finite { y : X // y ∈ F } := Finite.of_injective
      (fun y ↦ (⟨f y, mem_range_self y⟩ : range f)) (fun y₁ y₂ h ↦ hinj (congrArg Subtype.val h))
    exact Set.toFinite F
  exact hFinf hFfin

/-! ### `CompleteBernsteinSpace` obstructions -/

/-- A closed subset of `OpenB` staying bounded away from both `p₀` and `p₁` maps to a closed
subset of `CompleteBernsteinSpace X` whenever `X` is $T_1$. -/
theorem completeBernsteinSpace_isClosed_edgePt_image {X : Type*} [TopologicalSpace X] [T1Space X]
    (e : CompleteBernsteinSpace.Edge X) {C : Set CompleteBernsteinSpace.OpenB}
    (hC : IsClosed C) {r : ℝ} (hr : 0 < r)
    (hsep : ∀ s ∈ C, r ≤ dist s.val CompleteBernsteinSpace.p₀ ∧
      r ≤ dist s.val CompleteBernsteinSpace.p₁) :
    IsClosed (CompleteBernsteinSpace.edgePt e '' C) := by
  open CompleteBernsteinSpace in
  rw [← isOpen_compl_iff]
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hpre : vertex ⁻¹' (edgePt e '' C)ᶜ = univ :=
      eq_univ_of_forall fun v ⟨s, _, hs⟩ ↦ vertex_ne_edgePt v e s hs.symm
    rw [hpre]
    exact isOpen_univ
  · intro e'
    by_cases he : e' = e
    · subst he
      have hpre : edgePt e' ⁻¹' (edgePt e' '' C)ᶜ = Cᶜ := by
        ext s
        simp only [mem_preimage, mem_compl_iff, (edgePt_injective e').mem_set_image]
      rw [hpre]
      exact hC.isOpen_compl
    · have hpre : edgePt e' ⁻¹' (edgePt e '' C)ᶜ = univ :=
        eq_univ_of_forall fun s ⟨s', _, hs'⟩ ↦ he (edgePt_eq_iff.1 hs').1.symm
      rw [hpre]
      exact isOpen_univ
  · intro x _ y hxy
    refine ⟨⟨r, hr, fun s hs ⟨s', hs'C, hseq⟩ ↦ ?_⟩,
      ⟨r, hr, fun s hs ⟨s', hs'C, hseq⟩ ↦ ?_⟩⟩
    · obtain ⟨_, rfl⟩ := edgePt_eq_iff.1 hseq
      exact (not_lt.2 (hsep s' hs'C).1) hs
    · obtain ⟨_, rfl⟩ := edgePt_eq_iff.1 hseq
      exact (not_lt.2 (hsep s' hs'C).2) hs
  · intro x _
    by_cases hx1 : x = e.val.1
    · refine ⟨{e.val.2}ᶜ, isClosed_singleton.isOpen_compl, fun h ↦ e.property (hx1.symm.trans h),
        fun u _ ⟨s, _, hs⟩ ↦ vertex_ne_edgePt u e s hs.symm,
        fun _ _ v hv _ _ ⟨s, _, hs⟩ ↦ ?_⟩
      have heq := (edgePt_eq_iff.1 hs).1
      exact hv (congrArg (fun p : Edge X ↦ p.val.2) heq).symm
    · refine ⟨{e.val.1}ᶜ, isClosed_singleton.isOpen_compl, hx1,
        fun u _ ⟨s, _, hs⟩ ↦ vertex_ne_edgePt u e s hs.symm,
        fun u hu _ _ _ _ ⟨s, _, hs⟩ ↦ ?_⟩
      have heq := (edgePt_eq_iff.1 hs).1
      exact hu (congrArg (fun p : Edge X ↦ p.val.1) heq).symm

/-- `CompleteBernsteinSpace X` is not σ-compact for any nontrivial $T_1$ space `X`. -/
theorem completeBernsteinSpace_not_sigmaCompactSpace {X : Type*} [TopologicalSpace X] [T1Space X]
    [Nontrivial X] : ¬SigmaCompactSpace (CompleteBernsteinSpace X) := by
  open CompleteBernsteinSpace in
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let e : Edge X := ⟨(x, y), hxy⟩
  let F (n : ℕ) : Set OpenB :=
    { s | 1 / ((n : ℝ) + 1) ≤ dist s.val p₀ ∧ 1 / ((n : ℝ) + 1) ≤ dist s.val p₁ }
  have hFσ : ∀ n, IsSigmaCompact (((↑) : OpenB → Bernstein) '' F n) := fun n ↦ by
    have hFcl : IsClosed (F n) :=
      (isClosed_le continuous_const (continuous_subtypeVal.dist continuous_const)).inter
        (isClosed_le continuous_const (continuous_subtypeVal.dist continuous_const))
    have himgcl : IsClosed (edgePt e '' F n) :=
      completeBernsteinSpace_isClosed_edgePt_image e hFcl (by positivity) fun _ hs ↦ hs
    have himgσ : IsSigmaCompact (edgePt e '' F n) :=
      isSigmaCompact_univ.of_isClosed_subset himgcl (subset_univ _)
    obtain ⟨K, hKcomp, hKeq⟩ := himgσ
    have hFσ' : IsSigmaCompact (F n) := by
      have hsub : ∀ k, K k ⊆ range (edgePt e) := fun k ↦
        (subset_iUnion K k).trans (hKeq ▸ image_subset_range _ _)
      have hpre : F n = ⋃ k, edgePt e ⁻¹' K k := by
        rw [← preimage_iUnion, hKeq, preimage_image_eq _ (edgePt_injective e)]
      rw [hpre]
      exact isSigmaCompact_iUnion_of_isCompact (fun k ↦ edgePt e ⁻¹' K k) fun k ↦
        ((isOpenEmbedding_edgePt e).isInducing.isCompact_preimage_iff (hsub k)).mpr (hKcomp k)
    exact hFσ'.image continuous_subtypeVal
  have huniv : (univ : Set Bernstein) = {p₀, p₁} ∪ ⋃ n : ℕ, ((↑) : OpenB → Bernstein) '' F n := by
    refine subset_antisymm (fun z _ ↦ ?_) (subset_univ _)
    by_cases h0 : z = p₀
    · exact Or.inl (Or.inl h0)
    · by_cases h1 : z = p₁
      · exact Or.inl (Or.inr h1)
      · right
        obtain ⟨n₁, hn₁⟩ := exists_nat_one_div_lt (dist_pos.2 h0)
        obtain ⟨n₂, hn₂⟩ := exists_nat_one_div_lt (dist_pos.2 h1)
        let n := max n₁ n₂
        have hle1 : (n₁ : ℝ) + 1 ≤ (n : ℝ) + 1 := by
          exact_mod_cast Nat.succ_le_succ (le_max_left n₁ n₂)
        have hle2 : (n₂ : ℝ) + 1 ≤ (n : ℝ) + 1 := by
          exact_mod_cast Nat.succ_le_succ (le_max_right n₁ n₂)
        have h1' : 1 / ((n : ℝ) + 1) ≤ dist z p₀ :=
          (one_div_le_one_div_of_le (by positivity) hle1).trans hn₁.le
        have h2' : 1 / ((n : ℝ) + 1) ≤ dist z p₁ :=
          (one_div_le_one_div_of_le (by positivity) hle2).trans hn₂.le
        exact mem_iUnion.2 ⟨n, ⟨z, h0, h1⟩, ⟨h1', h2'⟩, rfl⟩
  have hσ : SigmaCompactSpace Bernstein := by
    rw [← isSigmaCompact_univ_iff]
    have hU : ⋃ o : Option ℕ, o.elim ({p₀, p₁} : Set Bernstein)
        (fun n ↦ ((↑) : OpenB → Bernstein) '' F n) = univ := by
      refine eq_univ_of_forall fun z ↦ ?_
      have hz : z ∈ ({p₀, p₁} : Set Bernstein) ∪ ⋃ n : ℕ, ((↑) : OpenB → Bernstein) '' F n :=
        huniv ▸ mem_univ z
      rcases hz with h | h
      · exact mem_iUnion.2 ⟨none, h⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.1 h
        exact mem_iUnion.2 ⟨some n, hn⟩
    rw [← hU]
    exact isSigmaCompact_iUnion _ fun
      | none => (isCompact_singleton.union isCompact_singleton).isSigmaCompact
      | some n => hFσ n
  exact BernsteinPlane.not_sigmaCompactSpace hσ

/-- `CompleteBernsteinSpace X` is not countably compact for any nontrivial $T_1$ space `X`. -/
theorem completeBernsteinSpace_not_countablyCompactSpace {X : Type*} [TopologicalSpace X]
    [T1Space X] [Nontrivial X] : ¬CountablyCompactSpace (CompleteBernsteinSpace X) := by
  open CompleteBernsteinSpace in
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let e : Edge X := ⟨(x, y), hxy⟩
  let pt (n : ℕ) : Bernstein :=
    ⟨(BernsteinPlane.meets (BernsteinPlane.vertical ((n : ℝ) + 2))).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical ((n : ℝ) + 2))).choose_spec.2⟩
  have hpt_fst (n : ℕ) : (pt n).val.1 = (n : ℝ) + 2 :=
    (BernsteinPlane.meets (BernsteinPlane.vertical ((n : ℝ) + 2))).choose_spec.1
  have hdist0 (n : ℕ) : 1 ≤ dist (pt n) p₀ := by
    have h1 : |(pt n).val.1 - p₀.val.1| ≤ dist (pt n) p₀ := by
      change |(pt n).val.1 - p₀.val.1| ≤ dist (pt n).val p₀.val
      rw [Prod.dist_eq, ← Real.dist_eq]
      exact le_max_left _ _
    rw [hpt_fst, p₀_fst] at h1
    have hpos : (0 : ℝ) ≤ (n : ℝ) + 2 - 0 := by linarith [Nat.cast_nonneg (α := ℝ) n]
    rw [abs_of_nonneg hpos] at h1
    linarith [Nat.cast_nonneg (α := ℝ) n]
  have hdist1 (n : ℕ) : 1 ≤ dist (pt n) p₁ := by
    have h1 : |(pt n).val.1 - p₁.val.1| ≤ dist (pt n) p₁ := by
      change |(pt n).val.1 - p₁.val.1| ≤ dist (pt n).val p₁.val
      rw [Prod.dist_eq, ← Real.dist_eq]
      exact le_max_left _ _
    rw [hpt_fst, p₁_fst] at h1
    have hpos : (0 : ℝ) ≤ (n : ℝ) + 2 - 1 := by linarith [Nat.cast_nonneg (α := ℝ) n]
    rw [abs_of_nonneg hpos] at h1
    linarith [Nat.cast_nonneg (α := ℝ) n]
  let opt (n : ℕ) : OpenB :=
    ⟨pt n, fun h ↦ by have := hdist0 n; rw [h, dist_self] at this; linarith,
      fun h ↦ by have := hdist1 n; rw [h, dist_self] at this; linarith⟩
  have hopt_inj : Function.Injective opt := fun m n h ↦ by
    have h1 := congrArg (fun s : OpenB ↦ s.val.val.1) h
    dsimp only [opt] at h1
    rw [hpt_fst, hpt_fst] at h1
    exact_mod_cast (by linarith : (m : ℝ) = n)
  let f (n : ℕ) : CompleteBernsteinSpace X := edgePt e (opt n)
  have hf_inj : Function.Injective f := (edgePt_injective e).comp hopt_inj
  have hfin : (range f).Finite := by
    refine finite_of_forall_isClosed fun T hT ↦ ?_
    have hTeq : T = edgePt e '' (opt '' (f ⁻¹' T)) := by
      ext z
      constructor
      · intro hz
        obtain ⟨n, rfl⟩ := hT hz
        exact ⟨opt n, ⟨n, hz, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨n, hn, rfl⟩, rfl⟩
        exact hn
    rw [hTeq]
    refine completeBernsteinSpace_isClosed_edgePt_image e ?_ one_pos ?_
    · rw [← isOpen_compl_iff, Metric.isOpen_iff]
      intro s hs
      have hsep_pair : ∀ m n : ℕ, m ≠ n → 1 ≤ dist (opt m) (opt n) := fun m n hmn ↦ by
        have h1 : |(pt m).val.1 - (pt n).val.1| ≤ dist (opt m) (opt n) := by
          change |(pt m).val.1 - (pt n).val.1| ≤ dist (pt m).val (pt n).val
          rw [Prod.dist_eq, ← Real.dist_eq]
          exact le_max_left _ _
        rw [hpt_fst, hpt_fst] at h1
        have hge : (1 : ℝ) ≤ |((m : ℝ) + 2) - ((n : ℝ) + 2)| := by
          rw [show ((m : ℝ) + 2) - ((n : ℝ) + 2) = (m : ℝ) - (n : ℝ) by ring]
          rcases lt_or_gt_of_ne hmn with hlt | hgt
          · have hle : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt
            rw [abs_of_neg (by linarith)]
            linarith
          · have hle : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast hgt
            rw [abs_of_pos (by linarith)]
            linarith
        linarith
      by_cases hex : ∃ m : ℕ, m ∈ f ⁻¹' T ∧ dist (opt m) s < 1 / 3
      · obtain ⟨m, hmT, hm⟩ := hex
        have hne : opt m ≠ s := fun heq ↦ hs ⟨m, hmT, heq⟩
        refine ⟨min (1 / 3) (dist (opt m) s), lt_min (by norm_num) (dist_pos.2 hne),
          fun s' hs' ⟨n, hnT, hns⟩ ↦ ?_⟩
        by_cases hmn : m = n
        · subst hmn
          have h1 : dist s' s < dist (opt m) s := lt_of_lt_of_le hs' (min_le_right _ _)
          rw [← hns] at h1
          exact h1.ne rfl
        · have h1 : dist (opt n) s < 1 / 3 := by
            rw [hns]
            exact lt_of_lt_of_le hs' (min_le_left _ _)
          have htri := dist_triangle (opt m) s (opt n)
          rw [dist_comm s (opt n)] at htri
          linarith [hsep_pair m n hmn]
      · push Not at hex
        refine ⟨1 / 3, by norm_num, fun s' hs' ⟨n, hnT, hns⟩ ↦ ?_⟩
        have h1 : dist (opt n) s < 1 / 3 := by simpa [hns] using hs'
        exact (not_lt.2 (hex n hnT)) h1
    · rintro _ ⟨n, _, rfl⟩
      exact ⟨hdist0 n, hdist1 n⟩
  exact Set.infinite_range_of_injective hf_inj hfin

/-- Every subset of a single-point-per-edge selection `{edgePt (x, y) (s y) | y ∈ F}` (with
`F` closed, `x ∉ F`, and `dist (s y) p₀ < d₀ / 2`) is closed in `CompleteBernsteinSpace X`
for $T_1$ `X`. -/
theorem completeBernsteinSpace_isClosed_selection {X : Type*} [TopologicalSpace X] [T1Space X]
    {x : X} {F : Set X} (hF : IsClosed F) (hxF : x ∉ F)
    (s : { y : X // y ∈ F } → CompleteBernsteinSpace.OpenB)
    (hs : ∀ y, dist (s y).val CompleteBernsteinSpace.p₀ < CompleteBernsteinSpace.d₀ / 2)
    (S : Set { y : X // y ∈ F }) :
    IsClosed ((fun y : { y : X // y ∈ F } ↦
      CompleteBernsteinSpace.edgePt ⟨(x, y.val), fun h : x = y.val ↦ hxF (h ▸ y.property)⟩
        (s y)) '' S) := by
  open CompleteBernsteinSpace in
  let f (y : { y : X // y ∈ F }) : CompleteBernsteinSpace X :=
    edgePt ⟨(x, y.val), fun h : x = y.val ↦ hxF (h ▸ y.property)⟩ (s y)
  rw [← isOpen_compl_iff]
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hpre : vertex ⁻¹' (f '' S)ᶜ = univ :=
      eq_univ_of_forall fun v ⟨y, _, hy⟩ ↦ vertex_ne_edgePt v _ _ hy.symm
    rw [hpre]
    exact isOpen_univ
  · intro e
    by_cases h1 : e.val.1 = x
    · by_cases h2 : e.val.2 ∈ F
      · let y₀ : { y : X // y ∈ F } := ⟨e.val.2, h2⟩
        have hsub : edgePt e ⁻¹' (f '' S) ⊆ {s y₀} := by
          rintro w ⟨y, _, hy⟩
          obtain ⟨heq, hweq⟩ := edgePt_eq_iff.1 hy
          have hyy : y = y₀ := Subtype.ext (congrArg (fun p : Edge X ↦ p.val.2) heq)
          exact hyy ▸ hweq.symm
        exact ((Set.finite_singleton (s y₀)).subset hsub).isClosed.isOpen_compl
      · have hpre : edgePt e ⁻¹' (f '' S)ᶜ = univ :=
          eq_univ_of_forall fun w ⟨y, _, hy⟩ ↦ by
            have heq := (edgePt_eq_iff.1 hy).1
            have hy2 : y.val = e.val.2 := congrArg (fun p : Edge X ↦ p.val.2) heq
            exact h2 (hy2 ▸ y.property)
        rw [hpre]
        exact isOpen_univ
    · have hpre : edgePt e ⁻¹' (f '' S)ᶜ = univ :=
        eq_univ_of_forall fun w ⟨y, _, hy⟩ ↦ by
          have heq := (edgePt_eq_iff.1 hy).1
          have hy1 : x = e.val.1 := congrArg (fun p : Edge X ↦ p.val.1) heq
          exact h1 hy1.symm
      rw [hpre]
      exact isOpen_univ
  · intro v _ w hvw
    constructor
    · by_cases hvx : v = x
      · by_cases hwF : w ∈ F
        · refine ⟨dist (s ⟨w, hwF⟩).val p₀, dist_pos.2 (s ⟨w, hwF⟩).property.1,
            fun u hu ⟨y, _, hy⟩ ↦ ?_⟩
          obtain ⟨heq, hueq⟩ := edgePt_eq_iff.1 hy
          have hyw : y = ⟨w, hwF⟩ := Subtype.ext (congrArg (fun p : Edge X ↦ p.val.2) heq)
          subst hyw
          exact hu.ne (congrArg (fun z : OpenB ↦ dist z.val p₀) hueq.symm)
        · refine ⟨1, one_pos, fun u _ ⟨y, _, hy⟩ ↦ ?_⟩
          have heq := (edgePt_eq_iff.1 hy).1
          have hyw : y.val = w := congrArg (fun p : Edge X ↦ p.val.2) heq
          exact hwF (hyw ▸ y.property)
      · refine ⟨1, one_pos, fun u _ ⟨y, _, hy⟩ ↦ ?_⟩
        have heq := (edgePt_eq_iff.1 hy).1
        have hv1 : x = v := congrArg (fun p : Edge X ↦ p.val.1) heq
        exact hvx hv1.symm
    · refine ⟨d₀ / 2, half_pos d₀_pos, fun u hu ⟨y, _, hy⟩ ↦ ?_⟩
      obtain ⟨_, hueq⟩ := edgePt_eq_iff.1 hy
      have htri : d₀ ≤ dist p₀ (s y).val + dist (s y).val p₁ := dist_triangle p₀ (s y).val p₁
      rw [dist_comm p₀] at htri
      have h1 := hs y
      have h2 : dist (s y).val p₁ < d₀ / 2 := hueq ▸ hu
      linarith
  · intro v _
    by_cases hvF : v ∈ F
    · refine ⟨{x}ᶜ, isClosed_singleton.isOpen_compl, fun h ↦ hxF (h ▸ hvF),
        fun u _ ⟨y, _, hy⟩ ↦ vertex_ne_edgePt u _ _ hy.symm,
        fun u hu _ _ _ _ ⟨y, _, hy⟩ ↦ ?_⟩
      have heq := (edgePt_eq_iff.1 hy).1
      exact hu (congrArg (fun p : Edge X ↦ p.val.1) heq).symm
    · refine ⟨Fᶜ, hF.isOpen_compl, hvF,
        fun u _ ⟨y, _, hy⟩ ↦ vertex_ne_edgePt u _ _ hy.symm,
        fun _ _ w hw _ _ ⟨y, _, hy⟩ ↦ ?_⟩
      have heq := (edgePt_eq_iff.1 hy).1
      have hyw : y.val = w := congrArg (fun p : Edge X ↦ p.val.2) heq
      exact hw (hyw ▸ y.property)

/-- Every open metric ball around `p₀` in `Bernstein` contains a point of `OpenB`. -/
private theorem exists_openB_dist_lt {ε : ℝ} (hε : 0 < ε) :
    ∃ s : CompleteBernsteinSpace.OpenB, dist s.val CompleteBernsteinSpace.p₀ < ε := by
  open CompleteBernsteinSpace in
  let r := min ε d₀
  have hr : 0 < r := lt_min hε d₀_pos
  have hopen : IsOpen (Metric.ball p₀.val r \ {p₀.val}) :=
    Metric.isOpen_ball.sdiff isClosed_singleton
  have hne : (Metric.ball p₀.val r \ {p₀.val}).Nonempty := by
    refine ⟨(p₀.val.1 + r / 2, p₀.val.2), ?_, ?_⟩
    · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, dist_self]
      have h1 : |p₀.val.1 + r / 2 - p₀.val.1| = r / 2 := by
        rw [show p₀.val.1 + r / 2 - p₀.val.1 = r / 2 by ring, abs_of_pos (half_pos hr)]
      rw [h1, max_eq_left (half_pos hr).le]
      exact half_lt_self hr
    · intro h
      have h1 := congrArg Prod.fst h
      dsimp only at h1
      linarith
  obtain ⟨z, ⟨hzb, hzne⟩, hzcar⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty _ hopen hne
  have hlt_r : dist (⟨z, hzcar⟩ : Bernstein) p₀ < r := hzb
  have hne0 : (⟨z, hzcar⟩ : Bernstein) ≠ p₀ := fun h ↦ hzne (congrArg Subtype.val h)
  have hne1 : (⟨z, hzcar⟩ : Bernstein) ≠ p₁ := fun h ↦ by
    have : dist p₁ p₀ < d₀ := h ▸ lt_of_lt_of_le hlt_r (min_le_right _ _)
    rw [dist_comm] at this
    exact this.ne rfl
  exact ⟨⟨⟨z, hzcar⟩, hne0, hne1⟩, lt_of_lt_of_le hlt_r (min_le_left _ _)⟩

/-- `CompleteBernsteinSpace X` is not weakly locally compact for any infinite Hausdorff `X`. -/
theorem completeBernsteinSpace_not_weaklyLocallyCompactSpace {X : Type*} [TopologicalSpace X]
    [T2Space X] [Infinite X] : ¬WeaklyLocallyCompactSpace (CompleteBernsteinSpace X) := by
  open CompleteBernsteinSpace in
  intro _
  obtain ⟨x, F, hF, hFinf, hxF⟩ := exists_infinite_closed_notMem (X := X)
  obtain ⟨K, hKcomp, hKnhds⟩ := exists_compact_mem_nhds (vertex x)
  obtain ⟨W, hWK, hWopen, hxW⟩ := mem_nhds_iff.1 hKnhds
  have hpick : ∀ y : { y : X // y ∈ F }, ∃ s : OpenB, dist s.val p₀ < d₀ / 2 ∧
      edgePt ⟨(x, y.val), fun h : x = y.val ↦ hxF (h ▸ y.property)⟩ s ∈ W := fun y ↦ by
    obtain ⟨⟨ε, hε, hout⟩, _⟩ := hWopen.2.2.1 x hxW y.val (fun h ↦ hxF (h ▸ y.property))
    obtain ⟨s, hs⟩ := exists_openB_dist_lt (lt_min hε (half_pos d₀_pos))
    exact ⟨s, lt_of_lt_of_le hs (min_le_right _ _),
      hout s (lt_of_lt_of_le hs (min_le_left _ _))⟩
  choose s hs hsW using hpick
  let f (y : { y : X // y ∈ F }) : CompleteBernsteinSpace X :=
    edgePt ⟨(x, y.val), fun h : x = y.val ↦ hxF (h ▸ y.property)⟩ (s y)
  have hinj : Function.Injective f := fun y₁ y₂ h ↦
    Subtype.ext (congrArg (fun p : Edge X ↦ p.val.2) (edgePt_eq_iff.1 h).1)
  have hsubK : range f ⊆ K := by
    rintro _ ⟨y, rfl⟩
    exact hWK (hsW y)
  have hcomp : IsCompact (range f) := by
    have hcl : IsClosed (range f) := by
      simpa only [image_univ] using completeBernsteinSpace_isClosed_selection hF hxF s hs univ
    exact hKcomp.of_isClosed_subset hcl hsubK
  have hfin : (range f).Finite := by
    have : CompactSpace (range f) := isCompact_iff_compactSpace.1 hcomp
    have hfin_univ : (univ : Set (range f)).Finite := by
      refine finite_of_forall_isClosed fun S _ ↦ ?_
      have hcl : IsClosed (Subtype.val '' S) := by
        have heq : Subtype.val '' S = f '' (f ⁻¹' (Subtype.val '' S)) :=
          (image_preimage_eq_iff.2 (by rintro _ ⟨z, _, rfl⟩; exact z.property)).symm
        rw [heq]
        exact completeBernsteinSpace_isClosed_selection hF hxF s hs _
      have hpre : S = Subtype.val ⁻¹' (Subtype.val '' S) :=
        (preimage_image_eq S Subtype.val_injective).symm
      rw [hpre]
      exact hcl.preimage continuous_subtypeVal
    exact Set.finite_coe_iff.1 (Set.finite_univ_iff.1 hfin_univ)
  have hFfin : F.Finite := by
    have : Finite (range f) := hfin.to_subtype
    have : Finite { y : X // y ∈ F } := Finite.of_injective
      (fun y ↦ (⟨f y, mem_range_self y⟩ : range f)) (fun y₁ y₂ h ↦ hinj (congrArg Subtype.val h))
    exact Set.toFinite F
  exact hFinf hFfin

/-- `CompleteBernsteinSpace X` is not first countable for any infinite Hausdorff space `X`. -/
theorem completeBernsteinSpace_not_firstCountableTopology {X : Type*} [TopologicalSpace X]
    [T2Space X] [Infinite X] : ¬FirstCountableTopology (CompleteBernsteinSpace X) := by
  open CompleteBernsteinSpace in
  intro _
  obtain ⟨x, F, hF, hFinf, hxF⟩ := exists_infinite_closed_notMem (X := X)
  have : Infinite { y : X // y ∈ F } := hFinf.to_subtype
  let g : ℕ ↪ { y : X // y ∈ F } := Infinite.natEmbedding { y : X // y ∈ F }
  obtain ⟨B, hB⟩ := (nhds (vertex x)).exists_antitone_basis
  have hpick : ∀ n : ℕ, ∃ s : OpenB, dist s.val p₀ < d₀ / 2 ∧
      edgePt ⟨(x, (g n).val), fun h : x = (g n).val ↦ hxF (h ▸ (g n).property)⟩ s ∈ B n :=
    fun n ↦ by
      obtain ⟨W, hWB, hWopen, hxW⟩ := mem_nhds_iff.1 (hB.mem n)
      obtain ⟨⟨ε, hε, hout⟩, _⟩ :=
        hWopen.2.2.1 x hxW (g n).val (fun h ↦ hxF (h ▸ (g n).property))
      obtain ⟨s, hs⟩ := exists_openB_dist_lt (lt_min hε (half_pos d₀_pos))
      exact ⟨s, lt_of_lt_of_le hs (min_le_right _ _),
        hWB (hout s (lt_of_lt_of_le hs (min_le_left _ _)))⟩
  choose sn hsn hsnB using hpick
  classical
  let s (y : { y : X // y ∈ F }) : OpenB :=
    if h : ∃ n, g n = y then sn h.choose else (exists_openB_dist_lt (half_pos d₀_pos)).choose
  have hs : ∀ y, dist (s y).val p₀ < d₀ / 2 := fun y ↦ by
    dsimp only [s]
    split_ifs with h
    · exact hsn h.choose
    · exact (exists_openB_dist_lt (half_pos d₀_pos)).choose_spec
  let S : Set { y : X // y ∈ F } := range g
  let C : Set (CompleteBernsteinSpace X) :=
    (fun y : { y : X // y ∈ F } ↦
      edgePt ⟨(x, y.val), fun h : x = y.val ↦ hxF (h ▸ y.property)⟩ (s y)) '' S
  have hCcl : IsClosed C := completeBernsteinSpace_isClosed_selection hF hxF s hs S
  have hxnotC : vertex x ∉ C := fun ⟨y, _, hy⟩ ↦ vertex_ne_edgePt x _ _ hy.symm
  obtain ⟨n, hBnC⟩ := hB.mem_iff.1 (hCcl.isOpen_compl.mem_nhds hxnotC)
  have hgn : s (g n) = sn n := by
    dsimp only [s]
    have hex : ∃ m, g m = g n := ⟨n, rfl⟩
    rw [dite_eq_left hex]
    exact congrArg sn (g.injective hex.choose_spec)
  have hmemC : edgePt ⟨(x, (g n).val), fun h : x = (g n).val ↦ hxF (h ▸ (g n).property)⟩
      (sn n) ∈ C :=
    ⟨g n, mem_range_self n, by dsimp only; rw [hgn]⟩
  exact hBnC (hsnB n) hmemC

/-! ### `RightOrderOmegaOneTail` separability and weak local compactness -/

/-- `RightOrderOmegaOneTail X` is separable whenever `X` is nonempty and separable. -/
theorem rightOrderOmegaOneTail_separableSpace {X : Type*} [TopologicalSpace X] [Nonempty X]
    [SeparableSpace X] : SeparableSpace (RightOrderOmegaOneTail X) := by
  obtain ⟨D, hDcount, hDdense⟩ := exists_countable_dense X
  refine ⟨⟨RightOrderOmegaOneTail.inl '' D, hDcount.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨z, hzU⟩
  rcases z with x | α
  · obtain ⟨y, hyU, hyD⟩ := hDdense.inter_open_nonempty _ hU.1 ⟨x, hzU⟩
    exact ⟨RightOrderOmegaOneTail.inl y, hyU, y, hyD, rfl⟩
  · obtain ⟨y, hyD⟩ := hDdense.nonempty
    exact ⟨RightOrderOmegaOneTail.inl y, hU.2.2 ⟨α, hzU⟩ y, y, hyD, rfl⟩

/-- `RightOrderOmegaOneTail X` is always weakly locally compact (`upTo α` is open and compact). -/
theorem rightOrderOmegaOneTail_weaklyLocallyCompactSpace {X : Type*} [TopologicalSpace X] :
    WeaklyLocallyCompactSpace (RightOrderOmegaOneTail X) := by
  have hmem_upTo : ∀ α : OmegaOne,
      RightOrderOmegaOneTail.inr α ∈ RightOrderOmegaOneTail.upTo (X := X) α := fun α ↦ by
    change α ≤ α
    exact le_rfl
  have hcomp : ∀ α : OmegaOne, IsCompact (RightOrderOmegaOneTail.upTo (X := X) α) := fun α ↦ by
    refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (hmem_upTo α))
    refine ⟨{i}, fun z hz ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
    rcases z with x | β
    · exact (hU i).2.2 ⟨α, hi⟩ x
    · exact (hU i).2.1 α β hz hi
  refine ⟨fun z ↦ ?_⟩
  rcases z with x | α
  · exact ⟨RightOrderOmegaOneTail.upTo ⊥, hcomp ⊥,
      (RightOrderOmegaOneTail.isOpen_upTo ⊥).mem_nhds trivial⟩
  · exact ⟨RightOrderOmegaOneTail.upTo α, hcomp α,
      (RightOrderOmegaOneTail.isOpen_upTo α).mem_nhds (hmem_upTo α)⟩

end TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
