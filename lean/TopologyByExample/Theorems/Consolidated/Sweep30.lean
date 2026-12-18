/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Pi.Bounds
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.CompleteBernsteinSpace
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.RightOrderOmegaOneTail
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Sweep30`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Sweep30APointwise.lean
section _Consolidated_001

/-!
# Pointwise criterion for `CompactOpenHomeoGroup` on anticompact spaces

If every compact subset of `X` is finite and every point stabilizer `{h : X ≃ₜ X | h x = h₀ x}` is
open in `compactOpenHomeoTopology X`, then `Homeo(X)` is a topological group in the compact-open
topology: every basic compact-open neighbourhood around a composite or inverse contains a finite
intersection of point stabilizers. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep30APointwise

open TopologyByExample Set Filter Topology

universe u

/-- If every compact subset of `X` is finite and every point-evaluation fibre
`{h : X ≃ₜ X | h x = h₀ x}` is open in `compactOpenHomeoTopology X`, then `Homeo(X)` is a
topological group in the compact-open topology. -/
theorem compactOpenHomeoGroup_of_anticompact_pointwise {X : Type u} [TopologicalSpace X]
    (hfin : ∀ K : Set X, IsCompact K → K.Finite)
    (hstab : ∀ (h₀ : X ≃ₜ X) (x : X),
      @IsOpen (X ≃ₜ X) (compactOpenHomeoTopology X) {h : X ≃ₜ X | h x = h₀ x}) :
    CompactOpenHomeoGroup X := by
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  refine ⟨?_, ?_⟩
  · rw [continuous_induced_rng]
    change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ (p.1.trans p.2).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, _, rfl⟩
    rw [isOpen_iff_mem_nhds]
    rintro ⟨f₀, g₀⟩ hfg₀
    have hKf : K.Finite := hfin K hKc
    let W₁ : Set (X ≃ₜ X) := ⋂ x ∈ K, {f : X ≃ₜ X | f x = f₀ x}
    let W₂ : Set (X ≃ₜ X) := ⋂ x ∈ K, {g : X ≃ₜ X | g (f₀ x) = g₀ (f₀ x)}
    have hW₁o : IsOpen W₁ := hKf.isOpen_biInter fun x _ ↦ hstab f₀ x
    have hW₂o : IsOpen W₂ := hKf.isOpen_biInter fun x _ ↦ hstab g₀ (f₀ x)
    refine Filter.mem_of_superset ((hW₁o.prod hW₂o).mem_nhds ⟨?_, ?_⟩) ?_
    · exact mem_iInter₂.2 fun _ _ ↦ rfl
    · exact mem_iInter₂.2 fun _ _ ↦ rfl
    · rintro ⟨f, g⟩ ⟨hf, hg⟩ x hxK
      have hfx : f x = f₀ x := mem_iInter₂.1 hf x hxK
      have hgx : g (f₀ x) = g₀ (f₀ x) := mem_iInter₂.1 hg x hxK
      change g (f x) ∈ U
      rw [hfx, hgx]
      exact hfg₀ hxK
  · rw [continuous_induced_rng]
    change Continuous (fun h : X ≃ₜ X ↦ h.symm.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, _, rfl⟩
    rw [isOpen_iff_mem_nhds]
    intro h₀ hh₀
    have hKf : K.Finite := hfin K hKc
    let W : Set (X ≃ₜ X) := ⋂ x ∈ K, {h : X ≃ₜ X | h (h₀.symm x) = h₀ (h₀.symm x)}
    have hWo : IsOpen W := hKf.isOpen_biInter fun x _ ↦ hstab h₀ (h₀.symm x)
    refine Filter.mem_of_superset (hWo.mem_nhds (mem_iInter₂.2 fun _ _ ↦ rfl)) ?_
    intro h hh x hxK
    have hhx : h (h₀.symm x) = x := by
      have := mem_iInter₂.1 hh x hxK
      simpa only [Homeomorph.apply_symm_apply, mem_ofPred_eq] using this
    change h.symm x ∈ U
    have hsym : h.symm x = h₀.symm x := h.symm_apply_eq.2 hhx.symm
    rw [hsym]
    exact hh₀ hxK

end TopologyByExample.OpenProblems.Solutions.Sweep30APointwise

end
end _Consolidated_001

-- Source: Sweep30BCompactness.lean
section _Consolidated_002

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
      have hap : apex ∈ U := by simpa only [mem_preimage, iota_kApex] using hz
      obtain ⟨r, hr, hball⟩ := hU.1 hap
      refine Filter.mem_of_superset (Metric.ball_mem_nhds kApex (lt_min hr d0_pos)) ?_
      intro w hw
      have hw1 : dist w kApex < r := lt_of_lt_of_le hw (min_le_left _ _)
      have hw2 : dist w kApex < d0 := lt_of_lt_of_le hw (min_le_right _ _)
      by_cases hwa : w = kApex
      · simpa only [hwa, mem_preimage, iota_kApex] using hap
      · have hwb : w ≠ kBase := fun heq ↦ hw2.ne (by rw [heq]; rfl)
        simpa [iota_of_inner d ⟨w, hwa, hwb⟩] using hball d ⟨w, hwa, hwb⟩ hw1
    · by_cases h2 : z = kBase
      · subst h2
        have hbd : base d ∈ U := by simpa only [mem_preimage, iota_kBase] using hz
        obtain ⟨V, _, hdV, ε, hε, _, hpet⟩ := hU.2.1 d hbd
        refine Filter.mem_of_superset (Metric.ball_mem_nhds kBase (lt_min hε d0_pos)) ?_
        intro w hw
        have hw1 : dist w kBase < ε := lt_of_lt_of_le hw (min_le_left _ _)
        have hw2 : dist w kBase < d0 := lt_of_lt_of_le hw (min_le_right _ _)
        by_cases hwb : w = kBase
        · simpa only [hwb, mem_preimage, iota_kBase] using hbd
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
        have h1 : dist (opt n) s < 1 / 3 := by simpa only [hns, one_div, Metric.mem_ball] using hs'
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

end
end _Consolidated_002

-- Source: Sweep30DConstructions.lean
section _Consolidated_003

/-!
# Small custom constructions for homeomorphism-group frontier rows

Five self-contained constructions witnessing twelve homeomorphism-group Open Row Frontier rows:

* `SigmaCofinite`: `Σ n : ℕ, CofiniteTopology (IterPow n)` with `IterPow 0 = ℕ` and
  `IterPow (n + 1) = Set (IterPow n)`. By Cantor's theorem the connected summands have pairwise
  distinct cardinalities, so every homeomorphism preserves each summand. Thus the orbits are the
  summands (infinitely many, all open), the space is `T₁`, not `T₂`, strongly locally homogeneous,
  and fails the homeomorphism fixed-point property (witnessing 5023, 5040, 5047, 5107).
* `ZigzagChain`: `ℤ × Fin 3` with the Alexandroff upper-set topology of the partial order
  `(n, 0) < (n, 1) < (n, 2)` and `(n, 0) < (n + 1, 2)`. Its autohomeomorphism group is `(ℤ, +)`
  and carries the discrete compact-open topology because `{(k, 2)}` is open (witnessing 5024, 5025).
* `RealCofinite`: `ℝ × CofiniteTopology ℕ`. Pairs with the same first coordinate are exactly the
  pairs inseparable by disjoint open sets, so every homeomorphism preserves fibers `{r} × ℕ`. It is
  connected, non-compact, bihomogeneous, not Hausdorff (hence not a topological group), not
  countable dense homogeneous, and not strongly locally homogeneous (witnessing 5076, 5085).
* `RationalSlopeComb`: `[0, ∞) × {0}` together with `n` hairs of slope `k / n` (`1 ≤ k ≤ n`)
  attached at `(n, 0)` for `n ≥ 1`, as a subspace of `ℝ × ℝ`. Removing `(n, 0)` leaves `n + 2`
  connected components, giving infinitely many orbits, while swapping the two hairs at `(2, 0)`
  shows non-rigidity (witnessing 5067, 5071).
* `RealCoLine`: the real affine plane `ℝ × ℝ` with complements of affine lines as a subbasis,
  adapting `RationalAffinePlaneCoLineSpace` from `ℚ` to `ℝ`. It is `T₁`, strongly 2-homogeneous,
  not strongly locally homogeneous, and has uncountably many and non-torsion translations
  (witnessing 5039, 5117).

All arguments are short arguments; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

open TopologyByExample TopologyByExample.HomeoGroups

/-! ### 1. `SigmaCofinite`: `Σ n : ℕ, CofiniteTopology (IterPow n)` -/

namespace SigmaCofinite

/-- Iterated power set of `ℕ`, producing pairwise non-equipotent infinite types in `Type 0`. -/
def IterPow : ℕ → Type
  | 0 => ℕ
  | n + 1 => Set (IterPow n)

private theorem infinite_iterPow (n : ℕ) : Infinite (IterPow n) := by
  induction n with
  | zero => exact (inferInstance : Infinite ℕ)
  | succ n _ =>
    exact Infinite.of_injective (fun x : IterPow n ↦ ({x} : Set (IterPow n)))
      Set.singleton_injective

private theorem mk_iterPow_strictMono : StrictMono (fun n : ℕ ↦ Cardinal.mk (IterPow n)) :=
  strictMono_nat_of_lt_succ fun n ↦ by
    change Cardinal.mk (IterPow n) < Cardinal.mk (Set (IterPow n))
    rw [Cardinal.mk_set]
    exact Cardinal.cantor _

/-- The disjoint union of cofinite topologies on `IterPow n` for `n : ℕ`. -/
abbrev Sp : Type := Σ n : ℕ, CofiniteTopology (IterPow n)

/-- Fiberwise homeomorphism on a sigma type. -/
private def sigmaHomeoCongrRight {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)]
    (f : ∀ i, X i ≃ₜ X i) : (Σ i, X i) ≃ₜ (Σ i, X i) where
  toEquiv := Equiv.sigmaCongrRight fun i ↦ (f i).toEquiv
  continuous_toFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (f i).continuous
  continuous_invFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (f i).symm.continuous

/-- Every bijection of `α` induces an autohomeomorphism of `CofiniteTopology α`. -/
private def cofiniteEquivHomeo {α : Type*} (e : α ≃ α) :
    CofiniteTopology α ≃ₜ CofiniteTopology α where
  toEquiv := (CofiniteTopology.of.symm.trans e).trans CofiniteTopology.of
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    rw [CofiniteTopology.isOpen_iff] at hU ⊢
    rintro ⟨x, hx⟩
    have hUfin : Uᶜ.Finite := hU ⟨_, hx⟩
    let f : CofiniteTopology α ≃ CofiniteTopology α :=
      (CofiniteTopology.of.symm.trans e).trans CofiniteTopology.of
    have heq : (f ⁻¹' U)ᶜ = f ⁻¹' Uᶜ := rfl
    change (f ⁻¹' U)ᶜ.Finite
    rw [heq]
    exact hUfin.preimage f.injective.injOn
  continuous_invFun := by
    rw [continuous_def]
    intro U hU
    rw [CofiniteTopology.isOpen_iff] at hU ⊢
    rintro ⟨x, hx⟩
    have hUfin : Uᶜ.Finite := hU ⟨_, hx⟩
    let f : CofiniteTopology α ≃ CofiniteTopology α :=
      ((CofiniteTopology.of.symm.trans e).trans CofiniteTopology.of).symm
    have heq : (f ⁻¹' U)ᶜ = f ⁻¹' Uᶜ := rfl
    change (f ⁻¹' U)ᶜ.Finite
    rw [heq]
    exact hUfin.preimage f.injective.injOn

private def swapInFiber (n : ℕ) (a b : CofiniteTopology (IterPow n)) : Sp ≃ₜ Sp := by
  classical
  let e : IterPow n ≃ IterPow n :=
    Equiv.swap (CofiniteTopology.of.symm a) (CofiniteTopology.of.symm b)
  exact sigmaHomeoCongrRight fun k ↦
    if hk : k = n then hk ▸ cofiniteEquivHomeo e else Homeomorph.refl _

private theorem swapInFiber_apply_eq (n : ℕ) (a b : CofiniteTopology (IterPow n)) :
    swapInFiber n a b ⟨n, a⟩ = ⟨n, b⟩ := by
  classical
  change (⟨n, (if hk : n = n then hk ▸ cofiniteEquivHomeo
    (Equiv.swap (CofiniteTopology.of.symm a) (CofiniteTopology.of.symm b))
    else Homeomorph.refl _) a⟩ : Sp) = ⟨n, b⟩
  simp only [↓reduceDIte, cofiniteEquivHomeo, Equiv.symm_trans_swap_trans, Equiv.apply_symm_apply,
      Homeomorph.homeomorph_mk_coe, Equiv.swap_apply_left]

private theorem swapInFiber_fix (n : ℕ) (a b : CofiniteTopology (IterPow n)) (z : Sp)
    (hz1 : z ≠ ⟨n, a⟩) (hz2 : z ≠ ⟨n, b⟩) : swapInFiber n a b z = z := by
  classical
  rcases z with ⟨k, x⟩
  change (⟨k, (if hk : k = n then hk ▸ cofiniteEquivHomeo
    (Equiv.swap (CofiniteTopology.of.symm a) (CofiniteTopology.of.symm b))
    else Homeomorph.refl _) x⟩ : Sp) = ⟨k, x⟩
  by_cases hk : k = n
  · subst hk
    have hx1 : CofiniteTopology.of.symm x ≠ CofiniteTopology.of.symm a :=
      fun h ↦ hz1 (by congr 1; exact CofiniteTopology.of.symm.injective h)
    have hx2 : CofiniteTopology.of.symm x ≠ CofiniteTopology.of.symm b :=
      fun h ↦ hz2 (by congr 1; exact CofiniteTopology.of.symm.injective h)
    simp only [↓reduceDIte]
    congr 1
    change CofiniteTopology.of (Equiv.swap (CofiniteTopology.of.symm a)
      (CofiniteTopology.of.symm b) (CofiniteTopology.of.symm x)) = x
    rw [Equiv.swap_apply_of_ne_of_ne hx1 hx2]
    exact CofiniteTopology.of.apply_symm_apply x
  · simp only [hk, ↓reduceDIte, Homeomorph.refl_apply, id_eq]

/-- Every autohomeomorphism of `SigmaCofinite.Sp` preserves the fiber index `n`. -/
theorem homeo_fst_eq (h : Sp ≃ₜ Sp) (x : Sp) : (h x).1 = x.1 := by
  rcases x with ⟨n, a⟩
  set m := (h ⟨n, a⟩).1
  have hconn_n : PreconnectedSpace (CofiniteTopology (IterPow n)) :=
    have _ : Infinite (IterPow n) := infinite_iterPow n
    (CofiniteTopology.connectedSpace (X := IterPow n)).toPreconnectedSpace
  have hconn_m : PreconnectedSpace (CofiniteTopology (IterPow m)) :=
    have _ : Infinite (IterPow m) := infinite_iterPow m
    (CofiniteTopology.connectedSpace (X := IterPow m)).toPreconnectedSpace
  have hclop_m : IsClopen (range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) m)) :=
    ⟨(IsClosedEmbedding.sigmaMk (σ := fun k ↦ CofiniteTopology (IterPow k))
        (i := m)).isClosed_range,
      (IsOpenEmbedding.sigmaMk (σ := fun k ↦ CofiniteTopology (IterPow k))
        (i := m)).isOpen_range⟩
  have hclop_n : IsClopen (range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) n)) :=
    ⟨(IsClosedEmbedding.sigmaMk (σ := fun k ↦ CofiniteTopology (IterPow k))
        (i := n)).isClosed_range,
      (IsOpenEmbedding.sigmaMk (σ := fun k ↦ CofiniteTopology (IterPow k))
        (i := n)).isOpen_range⟩
  have himg_sub : ∀ y : CofiniteTopology (IterPow n), (h ⟨n, y⟩).1 = m := by
    intro y
    have hpre : IsPreconnected
        (h '' range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) n)) := by
      rw [← image_univ]
      exact (isPreconnected_univ.image _ continuous_sigmaMk.continuousOn).image h
        h.continuous.continuousOn
    have hmem_a : h ⟨n, a⟩ ∈ range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) m) :=
      ⟨(h ⟨n, a⟩).2, rfl⟩
    by_contra hne
    have hmem_y : h ⟨n, y⟩ ∉ range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) m) := by
      rintro ⟨z, hz⟩
      exact hne (congrArg Sigma.fst hz).symm
    have hdisj := hpre _ _ hclop_m.isOpen hclop_m.isClosed.isOpen_compl
      (fun z _ ↦ em (z ∈ range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) m)))
    obtain ⟨z, _, hz1, hz2⟩ := hdisj
      ⟨h ⟨n, a⟩, ⟨⟨n, a⟩, mem_range_self a, rfl⟩, hmem_a⟩
      ⟨h ⟨n, y⟩, ⟨⟨n, y⟩, mem_range_self y, rfl⟩, hmem_y⟩
    exact hz2 hz1
  have hsymm_sub : ∀ y : CofiniteTopology (IterPow m), (h.symm ⟨m, y⟩).1 = n := by
    intro y
    have hpre : IsPreconnected
        (h.symm '' range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) m)) := by
      rw [← image_univ]
      exact (isPreconnected_univ.image _ continuous_sigmaMk.continuousOn).image h.symm
        h.symm.continuous.continuousOn
    have hmem0 : h.symm ⟨m, (h ⟨n, a⟩).2⟩ = ⟨n, a⟩ := by
      have : (⟨m, (h ⟨n, a⟩).2⟩ : Sp) = h ⟨n, a⟩ := rfl
      rw [this, h.symm_apply_apply]
    have hmem_a : h.symm ⟨m, (h ⟨n, a⟩).2⟩ ∈
        range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) n) := by
      rw [hmem0]; exact mem_range_self a
    by_contra hne
    have hmem_y : h.symm ⟨m, y⟩ ∉
        range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) n) := by
      rintro ⟨z, hz⟩
      exact hne (congrArg Sigma.fst hz).symm
    have hdisj := hpre _ _ hclop_n.isOpen hclop_n.isClosed.isOpen_compl
      (fun z _ ↦ em (z ∈ range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) n)))
    obtain ⟨z, _, hz1, hz2⟩ := hdisj
      ⟨h.symm ⟨m, (h ⟨n, a⟩).2⟩, ⟨⟨m, (h ⟨n, a⟩).2⟩, mem_range_self _, rfl⟩, hmem_a⟩
      ⟨h.symm ⟨m, y⟩, ⟨⟨m, y⟩, mem_range_self y, rfl⟩, hmem_y⟩
    exact hz2 hz1
  let toF : IterPow n → IterPow m := fun y ↦
    CofiniteTopology.of.symm (cast (congrArg (fun k ↦ CofiniteTopology (IterPow k))
      (himg_sub (CofiniteTopology.of y))) (h ⟨n, CofiniteTopology.of y⟩).2)
  have htoF_inj : Injective toF := by
    intro y₁ y₂ heq
    have h1 := CofiniteTopology.of.symm.injective heq
    have h2 : h ⟨n, CofiniteTopology.of y₁⟩ = h ⟨n, CofiniteTopology.of y₂⟩ := by
      refine Sigma.ext ((himg_sub _).trans (himg_sub _).symm) ?_
      have hc1 : HEq (h ⟨n, CofiniteTopology.of y₁⟩).2 (cast (congrArg
          (fun k ↦ CofiniteTopology (IterPow k)) (himg_sub (CofiniteTopology.of y₁)))
          (h ⟨n, CofiniteTopology.of y₁⟩).2) := (cast_heq _ _).symm
      have hc2 : HEq (h ⟨n, CofiniteTopology.of y₂⟩).2 (cast (congrArg
          (fun k ↦ CofiniteTopology (IterPow k)) (himg_sub (CofiniteTopology.of y₂)))
          (h ⟨n, CofiniteTopology.of y₂⟩).2) := (cast_heq _ _).symm
      exact hc1.trans ((heq_of_eq h1).trans hc2.symm)
    have h3 : (⟨n, CofiniteTopology.of y₁⟩ : Sp) = ⟨n, CofiniteTopology.of y₂⟩ := h.injective h2
    exact CofiniteTopology.of.injective (eq_of_heq (Sigma.mk.inj h3).2)
  let invF : IterPow m → IterPow n := fun y ↦
    CofiniteTopology.of.symm (cast (congrArg (fun k ↦ CofiniteTopology (IterPow k))
      (hsymm_sub (CofiniteTopology.of y))) (h.symm ⟨m, CofiniteTopology.of y⟩).2)
  have hinvF_inj : Injective invF := by
    intro y₁ y₂ heq
    have h1 := CofiniteTopology.of.symm.injective heq
    have h2 : h.symm ⟨m, CofiniteTopology.of y₁⟩ = h.symm ⟨m, CofiniteTopology.of y₂⟩ := by
      refine Sigma.ext ((hsymm_sub _).trans (hsymm_sub _).symm) ?_
      have hc1 : HEq (h.symm ⟨m, CofiniteTopology.of y₁⟩).2 (cast (congrArg
          (fun k ↦ CofiniteTopology (IterPow k)) (hsymm_sub (CofiniteTopology.of y₁)))
          (h.symm ⟨m, CofiniteTopology.of y₁⟩).2) := (cast_heq _ _).symm
      have hc2 : HEq (h.symm ⟨m, CofiniteTopology.of y₂⟩).2 (cast (congrArg
          (fun k ↦ CofiniteTopology (IterPow k)) (hsymm_sub (CofiniteTopology.of y₂)))
          (h.symm ⟨m, CofiniteTopology.of y₂⟩).2) := (cast_heq _ _).symm
      exact hc1.trans ((heq_of_eq h1).trans hc2.symm)
    have h3 : (⟨m, CofiniteTopology.of y₁⟩ : Sp) = ⟨m, CofiniteTopology.of y₂⟩ :=
      h.symm.injective h2
    exact CofiniteTopology.of.injective (eq_of_heq (Sigma.mk.inj h3).2)
  have hle1 : Cardinal.mk (IterPow n) ≤ Cardinal.mk (IterPow m) :=
    Cardinal.mk_le_of_injective htoF_inj
  have hle2 : Cardinal.mk (IterPow m) ≤ Cardinal.mk (IterPow n) :=
    Cardinal.mk_le_of_injective hinvF_inj
  exact (mk_iterPow_strictMono.injective (le_antisymm hle1 hle2)).symm

/-- `SigmaCofinite.Sp` has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Sp := by
  intro ⟨hfin⟩
  let q : Quotient (homeoOrbitSetoid Sp) → ℕ :=
    Quotient.lift (fun x : Sp ↦ x.1) (by
      rintro x y ⟨h, hh⟩
      rw [← hh]; exact (homeo_fst_eq h x).symm)
  have hsurj : Surjective q := fun n ↦ by
    have _ : Infinite (IterPow n) := infinite_iterPow n
    obtain ⟨x⟩ := (inferInstance : Nonempty (IterPow n))
    exact ⟨Quotient.mk _ ⟨n, CofiniteTopology.of x⟩, rfl⟩
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ) (Finite.of_surjective q hsurj)

/-- `SigmaCofinite.Sp` is strongly locally homogeneous. -/
theorem slh : StronglyLocallyHomogeneousSpace Sp := by
  refine ⟨fun ⟨n, x⟩ W hWo hxW ↦ ?_⟩
  let U : Set Sp := W ∩ range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) n)
  have hopen_mk : IsOpen (range (Sigma.mk (β := fun k ↦ CofiniteTopology (IterPow k)) n)) :=
    (IsOpenEmbedding.sigmaMk (σ := fun k ↦ CofiniteTopology (IterPow k)) (i := n)).isOpen_range
  refine ⟨U, hWo.inter hopen_mk, ⟨hxW, mem_range_self x⟩, inter_subset_left, ?_⟩
  rintro ⟨k₁, a⟩ ⟨haW, ⟨a', ha'⟩⟩ ⟨k₂, b⟩ ⟨hbW, ⟨b', hb'⟩⟩
  cases ha'
  cases hb'
  refine ⟨swapInFiber n a' b', swapInFiber_apply_eq n a' b', fun z hz ↦ ?_⟩
  exact swapInFiber_fix n a' b' z (fun h ↦ hz (h ▸ ⟨haW, mem_range_self a'⟩))
    (fun h ↦ hz (h ▸ ⟨hbW, mem_range_self b'⟩))

/-- `SigmaCofinite.Sp` has open homeomorphism orbits. -/
theorem openOrbits : OpenOrbitsSpace Sp :=
  have := slh
  slh_openOrbits

private def fpfNat : ℕ ≃ ℕ where
  toFun k := if k % 2 = 0 then k + 1 else k - 1
  invFun k := if k % 2 = 0 then k + 1 else k - 1
  left_inv k := by dsimp; split_ifs <;> omega
  right_inv k := by dsimp; split_ifs <;> omega

private def fpfSet (α : Type*) : Set α ≃ Set α where
  toFun s := sᶜ
  invFun s := sᶜ
  left_inv := compl_compl
  right_inv := compl_compl

/-- Fixed-point-free involution on `IterPow n`. -/
private def fpfEquiv : (n : ℕ) → IterPow n ≃ IterPow n
  | 0 => fpfNat
  | n + 1 => fpfSet (IterPow n)

private theorem fpfEquiv_ne (n : ℕ) (x : IterPow n) : fpfEquiv n x ≠ x := by
  cases n with
  | zero =>
    change fpfNat x ≠ x
    dsimp only [fpfNat, Equiv.coe_fn_mk]
    split_ifs <;> omega
  | succ n =>
    let s : Set (IterPow n) := x
    change sᶜ ≠ s
    intro h
    have _ : Infinite (IterPow n) := infinite_iterPow n
    obtain ⟨y⟩ := (inferInstance : Nonempty (IterPow n))
    have hmem : (y ∈ sᶜ) ↔ (y ∈ s) := by rw [h]
    exact iff_not_self hmem.symm

/-- `SigmaCofinite.Sp` fails the homeomorphism fixed-point property. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty Sp := by
  intro h
  let f : Sp ≃ₜ Sp := sigmaHomeoCongrRight fun n ↦ cofiniteEquivHomeo (fpfEquiv n)
  obtain ⟨⟨n, x⟩, hx⟩ := h.out f
  have h1 : CofiniteTopology.of (fpfEquiv n (CofiniteTopology.of.symm x)) = x := by
    have := congrArg (fun p : Sp ↦ p) hx
    exact eq_of_heq (Sigma.mk.inj this).2
  have h2 : fpfEquiv n (CofiniteTopology.of.symm x) = CofiniteTopology.of.symm x := by
    apply CofiniteTopology.of.injective
    simpa only [Equiv.apply_symm_apply] using h1
  exact fpfEquiv_ne n _ h2

/-- `SigmaCofinite.Sp` is `T₁`. -/
instance instT1Space : T1Space Sp where
  t1 := fun ⟨n, x⟩ ↦ by
    rw [← isOpen_compl_iff, isOpen_sigma_iff]
    intro k
    by_cases hk : k = n
    · subst hk
      have : Sigma.mk k ⁻¹' ({⟨k, x⟩}ᶜ : Set Sp) = {x}ᶜ := by
        ext y; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff,
            Sigma.mk.injEq, heq_eq_eq, true_and]
      rw [this]
      exact isClosed_singleton.isOpen_compl
    · have : Sigma.mk k ⁻¹' ({⟨n, x⟩}ᶜ : Set Sp) = univ := by
        ext y; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff,
            Sigma.mk.injEq, hk, false_and, not_false_eq_true, mem_univ]
      rw [this]
      exact isOpen_univ

/-- `SigmaCofinite.Sp` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := fun _ ↦
  CofiniteTopology.not_t2Space (X := ℕ)
    (IsOpenEmbedding.sigmaMk (ι := ℕ) (σ := fun n ↦ CofiniteTopology (IterPow n))
      (i := (0 : ℕ))).isEmbedding.t2Space

/-- `SigmaCofinite.Sp` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp := fun _ ↦ not_t2 inferInstance

end SigmaCofinite

/-! ### 2. `ZigzagChain`: `ℤ × Fin 3` with upper-set topology (`Homeo ≅ (ℤ, +)`) -/

namespace ZigzagChain

/-- Points of the zigzag chain `ℤ × Fin 3`. -/
@[ext]
structure Pt where
  /-- Integer level. -/
  n : ℤ
  /-- Height in `{0, 1, 2}` within the level. -/
  i : Fin 3
  deriving DecidableEq

instance : PartialOrder Pt where
  le x y := x = y ∨ (x.n = y.n ∧ x.i ≤ y.i) ∨ (y.n = x.n + 1 ∧ x.i = 0 ∧ y.i = 2)
  le_refl _ := Or.inl rfl
  le_trans x y z hxy hyz := by
    rcases hxy with rfl | ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
    · exact hyz
    · rcases hyz with rfl | ⟨k1, k2⟩ | ⟨k1, k2, k3⟩
      · exact Or.inr (Or.inl ⟨h1, h2⟩)
      · exact Or.inr (Or.inl ⟨h1.trans k1, h2.trans k2⟩)
      · have hx0 : x.i = 0 := le_antisymm (h2.trans k2.le) (Fin.zero_le _)
        exact Or.inr (Or.inr ⟨by omega, hx0, k3⟩)
    · rcases hyz with rfl | ⟨k1, k2⟩ | ⟨k1, k2, k3⟩
      · exact Or.inr (Or.inr ⟨h1, h2, h3⟩)
      · have hz2 : z.i = 2 := by
          have hle2 : (2 : Fin 3) ≤ z.i := h3 ▸ k2
          have hval : 2 ≤ z.i.val := hle2
          exact Fin.eq_of_val_eq (by have := z.i.isLt; omega)
        exact Or.inr (Or.inr ⟨by omega, h2, hz2⟩)
      · rw [h3] at k2; exact absurd k2 (by decide)
  le_antisymm x y hxy hyx := by
    rcases hxy with rfl | ⟨h1, h2⟩ | ⟨h1, _, _⟩
    · rfl
    · rcases hyx with rfl | ⟨_, k2⟩ | ⟨k1, _, _⟩
      · rfl
      · exact Pt.ext h1 (le_antisymm h2 k2)
      · omega
    · rcases hyx with rfl | ⟨k1, _⟩ | ⟨k1, _, _⟩
      · rfl
      · omega
      · omega

instance : TopologicalSpace Pt := Topology.upperSet Pt
instance : Topology.IsUpperSet Pt := ⟨rfl⟩

/-- `ZigzagChain.Pt` is `T₀`. -/
instance instT0Space : T0Space Pt :=
  (t0Space_iff_inseparable _).2 fun _ _ hab ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

private theorem homeo_le_iff (h : Pt ≃ₜ Pt) (x y : Pt) : h x ≤ h y ↔ x ≤ y := by
  rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
  refine ⟨fun hs ↦ ?_, fun hs ↦ hs.map h.continuous⟩
  have h1 := hs.map h.symm.continuous
  rwa [h.symm_apply_apply, h.symm_apply_apply] at h1

private theorem homeo_lt_iff (h : Pt ≃ₜ Pt) (x y : Pt) : h x < h y ↔ x < y := by
  simp only [lt_iff_le_and_ne, homeo_le_iff, h.injective.ne_iff]

private theorem isMin_iff (x : Pt) : (∀ y : Pt, ¬y < x) ↔ x.i = 0 := by
  have h01 : (0 : Fin 3) ≤ 1 := by decide
  have h02 : (0 : Fin 3) ≤ 2 := by decide
  constructor
  · intro hmin
    rcases x with ⟨n, i⟩
    fin_cases i
    · rfl
    · exfalso
      exact hmin ⟨n, 0⟩ (lt_iff_le_and_ne.2 ⟨Or.inr (Or.inl ⟨rfl, h01⟩), fun h ↦ by cases h⟩)
    · exfalso
      exact hmin ⟨n, 0⟩ (lt_iff_le_and_ne.2 ⟨Or.inr (Or.inl ⟨rfl, h02⟩), fun h ↦ by cases h⟩)
  · intro hi y hy
    obtain ⟨hyx, hne⟩ := lt_iff_le_and_ne.1 hy
    rcases hyx with rfl | ⟨h1, h2⟩ | ⟨_, _, h3⟩
    · exact hne rfl
    · have hy0 : y.i = 0 := le_antisymm (h2.trans hi.le) (Fin.zero_le _)
      exact hne (Pt.ext h1 (hy0.trans hi.symm))
    · rw [hi] at h3; exact absurd h3 (by decide)

private theorem isMax_iff (x : Pt) : (∀ y : Pt, ¬x < y) ↔ x.i = 2 := by
  have h02 : (0 : Fin 3) ≤ 2 := by decide
  have h12 : (1 : Fin 3) ≤ 2 := by decide
  constructor
  · intro hmax
    rcases x with ⟨n, i⟩
    fin_cases i
    · exfalso
      exact hmax ⟨n, 2⟩ (lt_iff_le_and_ne.2 ⟨Or.inr (Or.inl ⟨rfl, h02⟩), fun h ↦ by cases h⟩)
    · exfalso
      exact hmax ⟨n, 2⟩ (lt_iff_le_and_ne.2 ⟨Or.inr (Or.inl ⟨rfl, h12⟩), fun h ↦ by cases h⟩)
    · rfl
  · intro hi y hy
    obtain ⟨hxy, hne⟩ := lt_iff_le_and_ne.1 hy
    rcases hxy with rfl | ⟨h1, h2⟩ | ⟨_, h2, _⟩
    · exact hne rfl
    · have hy2 : y.i = 2 := by
        have hle2 : (2 : Fin 3) ≤ y.i := hi ▸ h2
        have hval : 2 ≤ y.i.val := hle2
        exact Fin.eq_of_val_eq (by have := y.i.isLt; omega)
      exact hne (Pt.ext h1 (hi.trans hy2.symm))
    · rw [hi] at h2; exact absurd h2 (by decide)

private theorem homeo_snd (h : Pt ≃ₜ Pt) (x : Pt) : (h x).i = x.i := by
  have hmin : (h x).i = 0 ↔ x.i = 0 := by
    rw [← isMin_iff, ← isMin_iff]
    constructor
    · intro hm y hy; exact hm (h y) ((homeo_lt_iff h y x).2 hy)
    · intro hm y hy
      have := (homeo_lt_iff h (h.symm y) x).1 (by simpa only [Homeomorph.apply_symm_apply] using hy)
      exact hm (h.symm y) this
  have hmax : (h x).i = 2 ↔ x.i = 2 := by
    rw [← isMax_iff, ← isMax_iff]
    constructor
    · intro hm y hy; exact hm (h y) ((homeo_lt_iff h x y).2 hy)
    · intro hm y hy
      have := (homeo_lt_iff h x (h.symm y)).1 (by simpa only [Homeomorph.apply_symm_apply] using hy)
      exact hm (h.symm y) this
  have hlt1 : (h x).i.val < 3 := (h x).i.isLt
  have hlt2 : x.i.val < 3 := x.i.isLt
  have h0 : (h x).i.val = 0 ↔ x.i.val = 0 :=
    ⟨fun heq ↦ congrArg Fin.val (hmin.1 (Fin.eq_of_val_eq heq)),
      fun heq ↦ congrArg Fin.val (hmin.2 (Fin.eq_of_val_eq heq))⟩
  have h2 : (h x).i.val = 2 ↔ x.i.val = 2 :=
    ⟨fun heq ↦ congrArg Fin.val (hmax.1 (Fin.eq_of_val_eq heq)),
      fun heq ↦ congrArg Fin.val (hmax.2 (Fin.eq_of_val_eq heq))⟩
  exact Fin.eq_of_val_eq (by omega)

/-- Translation by `k : ℤ` on `ZigzagChain.Pt`. -/
def shift (k : ℤ) : Pt ≃ₜ Pt where
  toFun x := ⟨x.n + k, x.i⟩
  invFun x := ⟨x.n - k, x.i⟩
  left_inv x := Pt.ext (by simp only [add_sub_cancel_right]) rfl
  right_inv x := Pt.ext (by simp only [sub_add_cancel]) rfl
  continuous_toFun := by
    refine continuous_def.2 fun U hU ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.2 ?_
    intro x y hle hx
    refine (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU) ?_ hx
    rcases hle with rfl | ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
    · exact le_rfl
    · exact Or.inr (Or.inl ⟨by dsimp only; omega, h2⟩)
    · exact Or.inr (Or.inr ⟨by dsimp only; omega, h2, h3⟩)
  continuous_invFun := by
    refine continuous_def.2 fun U hU ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.2 ?_
    intro x y hle hx
    refine (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU) ?_ hx
    rcases hle with rfl | ⟨h1, h2⟩ | ⟨h1, h2, h3⟩
    · exact le_rfl
    · exact Or.inr (Or.inl ⟨by dsimp only; omega, h2⟩)
    · exact Or.inr (Or.inr ⟨by dsimp only; omega, h2, h3⟩)

/-- Every autohomeomorphism of `ZigzagChain.Pt` is a translation `shift k`. -/
theorem eq_shift (h : Pt ≃ₜ Pt) : ∃ k : ℤ, h = shift k := by
  set k : ℤ := (h ⟨0, 0⟩).n
  have h01 : (0 : Fin 3) ≤ 1 := by decide
  have h12 : (1 : Fin 3) ≤ 2 := by decide
  have h1_of_0 : ∀ n : ℤ, (h ⟨n, 0⟩).n = n + k → (h ⟨n, 1⟩).n = n + k := fun n hn ↦ by
    have hle : h ⟨n, 0⟩ ≤ h ⟨n, 1⟩ :=
      (homeo_le_iff h _ _).2 (Or.inr (Or.inl ⟨rfl, h01⟩))
    have hi0 : (h ⟨n, 0⟩).i = 0 := homeo_snd h ⟨n, 0⟩
    have hi1 : (h ⟨n, 1⟩).i = 1 := homeo_snd h ⟨n, 1⟩
    rcases hle with heq | ⟨h1, _⟩ | ⟨_, _, h3⟩
    · have := congrArg Pt.i heq; rw [hi0, hi1] at this; exact absurd this (by decide)
    · omega
    · rw [hi1] at h3; exact absurd h3 (by decide)
  have h2_of_1 : ∀ n : ℤ, (h ⟨n, 1⟩).n = n + k → (h ⟨n, 2⟩).n = n + k := fun n hn ↦ by
    have hle : h ⟨n, 1⟩ ≤ h ⟨n, 2⟩ :=
      (homeo_le_iff h _ _).2 (Or.inr (Or.inl ⟨rfl, h12⟩))
    have hi1 : (h ⟨n, 1⟩).i = 1 := homeo_snd h ⟨n, 1⟩
    have hi2 : (h ⟨n, 2⟩).i = 2 := homeo_snd h ⟨n, 2⟩
    rcases hle with heq | ⟨h1, _⟩ | ⟨_, h2, _⟩
    · have := congrArg Pt.i heq; rw [hi1, hi2] at this; exact absurd this (by decide)
    · omega
    · rw [hi1] at h2; exact absurd h2 (by decide)
  have h0_of_2 : ∀ n : ℤ, (h ⟨n, 2⟩).n = n + k → (h ⟨n, 0⟩).n = n + k := fun n hn ↦ by
    have hle1 : h ⟨n, 1⟩ ≤ h ⟨n, 2⟩ :=
      (homeo_le_iff h _ _).2 (Or.inr (Or.inl ⟨rfl, h12⟩))
    have hi1 : (h ⟨n, 1⟩).i = 1 := homeo_snd h ⟨n, 1⟩
    have hi2 : (h ⟨n, 2⟩).i = 2 := homeo_snd h ⟨n, 2⟩
    have hn1 : (h ⟨n, 1⟩).n = n + k := by
      rcases hle1 with heq | ⟨h1, _⟩ | ⟨_, h2, _⟩
      · have := congrArg Pt.i heq; rw [hi1, hi2] at this; exact absurd this (by decide)
      · omega
      · rw [hi1] at h2; exact absurd h2 (by decide)
    have hle0 : h ⟨n, 0⟩ ≤ h ⟨n, 1⟩ :=
      (homeo_le_iff h _ _).2 (Or.inr (Or.inl ⟨rfl, h01⟩))
    have hi0 : (h ⟨n, 0⟩).i = 0 := homeo_snd h ⟨n, 0⟩
    rcases hle0 with heq | ⟨h1, _⟩ | ⟨_, _, h3⟩
    · have := congrArg Pt.i heq; rw [hi0, hi1] at this; exact absurd this (by decide)
    · omega
    · rw [hi1] at h3; exact absurd h3 (by decide)
  have hstep_up : ∀ n : ℤ, (h ⟨n, 0⟩).n = n + k → (h ⟨n + 1, 0⟩).n = n + 1 + k := fun n hn ↦ by
    have hn2 : (h ⟨n, 2⟩).n = n + k := h2_of_1 n (h1_of_0 n hn)
    have hle : h ⟨n, 0⟩ ≤ h ⟨n + 1, 2⟩ :=
      (homeo_le_iff h _ _).2 (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))
    have hi0 : (h ⟨n, 0⟩).i = 0 := homeo_snd h ⟨n, 0⟩
    have hi2 : (h ⟨n + 1, 2⟩).i = 2 := homeo_snd h ⟨n + 1, 2⟩
    have hne : h ⟨n + 1, 2⟩ ≠ h ⟨n, 2⟩ := fun heq ↦ by
      have := congrArg Pt.n (h.injective heq); dsimp only [Fin.isValue] at this; omega
    have hn2' : (h ⟨n + 1, 2⟩).n = n + 1 + k := by
      rcases hle with heq | ⟨h1, _⟩ | ⟨h1, _, _⟩
      · have := congrArg Pt.i heq; rw [hi0, hi2] at this; exact absurd this (by decide)
      · exfalso
        exact hne (Pt.ext (by omega) (hi2.trans (homeo_snd h ⟨n, 2⟩).symm))
      · omega
    exact h0_of_2 (n + 1) hn2'
  have hstep_dn : ∀ n : ℤ, (h ⟨n + 1, 0⟩).n = n + 1 + k → (h ⟨n, 0⟩).n = n + k := fun n hn ↦ by
    have hn2 : (h ⟨n + 1, 2⟩).n = n + 1 + k := h2_of_1 (n + 1) (h1_of_0 (n + 1) hn)
    have hle : h ⟨n, 0⟩ ≤ h ⟨n + 1, 2⟩ :=
      (homeo_le_iff h _ _).2 (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))
    have hi0 : (h ⟨n, 0⟩).i = 0 := homeo_snd h ⟨n, 0⟩
    have hi2 : (h ⟨n + 1, 2⟩).i = 2 := homeo_snd h ⟨n + 1, 2⟩
    have hne : h ⟨n, 0⟩ ≠ h ⟨n + 1, 0⟩ := fun heq ↦ by
      have := congrArg Pt.n (h.injective heq); dsimp only [Fin.isValue] at this; omega
    rcases hle with heq | ⟨h1, _⟩ | ⟨h1, _, _⟩
    · have := congrArg Pt.i heq; rw [hi0, hi2] at this; exact absurd this (by decide)
    · exfalso
      exact hne (Pt.ext (by omega) (hi0.trans (homeo_snd h ⟨n + 1, 0⟩).symm))
    · omega
  have hall0 : ∀ n : ℤ, (h ⟨n, 0⟩).n = n + k := fun n ↦ by
    induction n using Int.induction_on with
    | zero => simp only [Fin.isValue, zero_add, k]
    | succ m ih => exact hstep_up m ih
    | pred m ih =>
      have := hstep_dn (-(m : ℤ) - 1) (by simpa only [sub_add_cancel, Fin.isValue] using ih)
      simpa only [Fin.isValue] using this
  refine ⟨k, ?_⟩
  ext ⟨n, i⟩
  · change (h ⟨n, i⟩).n = n + k
    fin_cases i
    · exact hall0 n
    · exact h1_of_0 n (hall0 n)
    · exact h2_of_1 n (h1_of_0 n (hall0 n))
  · exact congrArg Fin.val (homeo_snd h ⟨n, i⟩)

private theorem shift_injective : Injective shift := fun a b hab ↦ by
  have := congrArg (fun f : Pt ≃ₜ Pt ↦ (f ⟨0, 0⟩).n) hab
  simpa only [shift, Fin.isValue, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
      zero_add] using this

/-- The homeomorphism group of `ZigzagChain.Pt` is countable. -/
theorem countableHomeo : CountableHomeomorphismGroup Pt := by
  have hbij : Bijective shift := ⟨shift_injective, fun h ↦ let ⟨k, hk⟩ := eq_shift h; ⟨k, hk.symm⟩⟩
  exact ⟨(Equiv.ofBijective shift hbij).symm.injective.countable⟩

/-- The homeomorphism group of `ZigzagChain.Pt` is infinite. -/
theorem not_finiteHomeo : ¬FiniteHomeomorphismGroup Pt := fun ⟨_⟩ ↦
  not_finite_iff_infinite.2 (inferInstance : Infinite ℤ) (Finite.of_injective shift shift_injective)

/-- The homeomorphism group of `ZigzagChain.Pt` is abelian. -/
theorem abelian : AbelianHomeomorphismGroup Pt := by
  refine ⟨fun f g ↦ ?_⟩
  obtain ⟨a, rfl⟩ := eq_shift f
  obtain ⟨b, rfl⟩ := eq_shift g
  ext ⟨n, i⟩
  · change (n + a) + b = (n + b) + a; omega
  · rfl

/-- The homeomorphism group of `ZigzagChain.Pt` is not torsion. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup Pt := by
  intro htor
  obtain ⟨m, hm, hiter⟩ := htor.out (shift 1)
  have hstep : ∀ t : ℕ, ((shift 1 : Pt → Pt)^[t] ⟨0, 0⟩).n = (t : ℤ) := by
    intro t
    induction t with
    | zero => simp only [Fin.isValue, iterate_zero, id_eq, CharP.cast_eq_zero]
    | succ t ih =>
      rw [Function.iterate_succ_apply']
      change ((shift 1 : Pt → Pt)^[t] ⟨0, 0⟩).n + 1 = ((t + 1 : ℕ) : ℤ)
      rw [ih]; push_cast; rfl
  have h1 : (m : ℤ) = 0 := by
    have := congrArg (fun x : Pt ↦ x.n) (congrFun hiter ⟨0, 0⟩)
    rwa [hstep m] at this
  exact hm.ne' (Int.natCast_eq_zero.1 h1)

/-- The compact-open topology on `Homeo(ZigzagChain.Pt)` is discrete, hence topological. -/
theorem compactOpen : CompactOpenHomeoGroup Pt := by
  let _ : TopologicalSpace (Pt ≃ₜ Pt) := compactOpenHomeoTopology Pt
  have hdisc : DiscreteTopology (Pt ≃ₜ Pt) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro f
    obtain ⟨k, rfl⟩ := eq_shift f
    have hopen_pt : IsOpen ({(⟨k, 2⟩ : Pt)} : Set Pt) := by
      rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
      intro x y hle hx
      rw [mem_singleton_iff] at hx ⊢
      subst hx
      by_contra hne
      exact (isMax_iff ⟨k, 2⟩).2 rfl y (lt_iff_le_and_ne.2 ⟨hle, Ne.symm hne⟩)
    have hsing : ({shift k} : Set (Pt ≃ₜ Pt)) =
        Homeomorph.toContinuousMap ⁻¹'
          {g : C(Pt, Pt) | MapsTo g {⟨0, 2⟩} {⟨k, 2⟩}} := by
      ext g
      simp only [mem_singleton_iff, mem_preimage, mem_ofPred_eq, MapsTo, mem_singleton_iff,
        forall_eq, Homeomorph.coe_toContinuousMap]
      constructor
      · rintro rfl; simp only [shift, Fin.isValue, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
          zero_add]
      · intro hg
        obtain ⟨m, rfl⟩ := eq_shift g
        have hm : m = k := by
          have := congrArg Pt.n hg
          simpa only [shift, Fin.isValue, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
              zero_add] using this
        rw [hm]
    rw [hsing]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hopen_pt).preimage
      continuous_induced_dom
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end ZigzagChain

/-! ### 3. `RealCofinite`: `ℝ × CofiniteTopology ℕ` -/

namespace RealCofinite

/-- The product `ℝ × CofiniteTopology ℕ`. -/
abbrev Sp : Type := ℝ × CofiniteTopology ℕ

instance : PreconnectedSpace (CofiniteTopology ℕ) :=
  (CofiniteTopology.connectedSpace (X := ℕ)).toPreconnectedSpace

/-- `ℝ × CofiniteTopology ℕ` is connected. -/
theorem preconnected : PreconnectedSpace Sp := inferInstance

/-- `ℝ × CofiniteTopology ℕ` is bihomogeneous. -/
theorem bihomogeneous : BihomogeneousSpace Sp := by
  have : StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := cofiniteNat_stronglyTwoHomogeneous
  have : BihomogeneousSpace (CofiniteTopology ℕ) := stronglyTwoHomogeneous_bihomogeneous
  refine ⟨fun ⟨r₁, n₁⟩ ⟨r₂, n₂⟩ ↦ ?_⟩
  obtain ⟨h₂, hn1, hn2⟩ := BihomogeneousSpace.out n₁ n₂
  let h₁ : ℝ ≃ₜ ℝ :=
    { toFun := fun t ↦ r₁ + r₂ - t
      invFun := fun t ↦ r₁ + r₂ - t
      left_inv := fun t ↦ by ring
      right_inv := fun t ↦ by ring
      continuous_toFun := continuous_const.sub continuous_id
      continuous_invFun := continuous_const.sub continuous_id }
  refine ⟨h₁.prodCongr h₂, ?_, ?_⟩
  · exact Prod.ext (by change r₁ + r₂ - r₁ = r₂; ring) hn1
  · exact Prod.ext (by change r₁ + r₂ - r₂ = r₁; ring) hn2

/-- `ℝ × CofiniteTopology ℕ` is not compact. -/
theorem not_compact : ¬CompactSpace Sp := by
  intro _
  have hc : IsCompact (univ : Set ℝ) := by
    have := isCompact_univ.image (continuous_fst : Continuous (Prod.fst : Sp → ℝ))
    rwa [image_univ, Prod.range_fst] at this
  obtain ⟨b, hb⟩ := hc.bddAbove
  linarith [hb (mem_univ (b + 1))]

/-- Two points of `ℝ × CofiniteTopology ℕ` cannot be separated by disjoint open sets iff they
share the same real coordinate. -/
private theorem insep_iff (x y : Sp) :
    (∀ U V : Set Sp, IsOpen U → IsOpen V → x ∈ U → y ∈ V → (U ∩ V).Nonempty) ↔ x.1 = y.1 := by
  constructor
  · intro hinsep
    by_contra hne
    obtain ⟨U₀, V₀, hU₀, hV₀, hxU, hyV, hdisj⟩ := t2_separation hne
    obtain ⟨z, hzU, hzV⟩ := hinsep (U₀ ×ˢ univ) (V₀ ×ˢ univ) (hU₀.prod isOpen_univ)
      (hV₀.prod isOpen_univ) ⟨hxU, trivial⟩ ⟨hyV, trivial⟩
    exact Set.disjoint_left.1 hdisj hzU.1 hzV.1
  · intro hfst U V hUo hVo hxU hyV
    rw [isOpen_prod_iff] at hUo hVo
    obtain ⟨u₁, v₁, _, hv₁, hxu₁, hxv₁, huv₁⟩ := hUo x.1 x.2 hxU
    obtain ⟨u₂, v₂, _, hv₂, hyu₂, hyv₂, huv₂⟩ := hVo y.1 y.2 hyV
    have hv₁c : v₁ᶜ.Finite := (CofiniteTopology.isOpen_iff.1 hv₁) ⟨_, hxv₁⟩
    have hv₂c : v₂ᶜ.Finite := (CofiniteTopology.isOpen_iff.1 hv₂) ⟨_, hyv₂⟩
    have hinf : (univ : Set (CofiniteTopology ℕ)).Infinite :=
      Set.infinite_univ_iff.2 ((Equiv.infinite_iff CofiniteTopology.of).1 inferInstance)
    obtain ⟨w, _, hw⟩ := (hinf.sdiff (hv₁c.union hv₂c)).nonempty
    have hw1 : w ∈ v₁ := by by_contra h; exact hw (Or.inl h)
    have hw2 : w ∈ v₂ := by by_contra h; exact hw (Or.inr h)
    exact ⟨(x.1, w), huv₁ ⟨hxu₁, hw1⟩, huv₂ ⟨hfst ▸ hyu₂, hw2⟩⟩

/-- Every autohomeomorphism of `ℝ × CofiniteTopology ℕ` preserves equality of first coordinates. -/
private theorem homeo_fst_eq_iff (h : Sp ≃ₜ Sp) (x y : Sp) : (h x).1 = (h y).1 ↔ x.1 = y.1 := by
  rw [← insep_iff, ← insep_iff]
  constructor
  · intro H U V hUo hVo hxU hyV
    obtain ⟨z, hzU, hzV⟩ := H (h '' U) (h '' V) (h.isOpenMap _ hUo) (h.isOpenMap _ hVo)
      ⟨x, hxU, rfl⟩ ⟨y, hyV, rfl⟩
    obtain ⟨u, hu, rfl⟩ := hzU
    obtain ⟨v, hv, hveq⟩ := hzV
    exact ⟨u, hu, h.injective hveq ▸ hv⟩
  · intro H U V hUo hVo hxU hyV
    obtain ⟨z, hzU, hzV⟩ := H (h ⁻¹' U) (h ⁻¹' V) (hUo.preimage h.continuous)
      (hVo.preimage h.continuous) hxU hyV
    exact ⟨h z, hzU, hzV⟩

/-- `ℝ × CofiniteTopology ℕ` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := fun _ ↦
  CofiniteTopology.not_t2Space (X := ℕ) (isEmbedding_prodMkRight (0 : ℝ)).t2Space

/-- `ℝ × CofiniteTopology ℕ` does not admit a topological group structure. -/
theorem not_admitsGroup : ¬AdmitsTopologicalGroupStructure Sp := fun _ ↦
  not_t2 t0_admitsGroup_t2

/-- `ℝ × CofiniteTopology ℕ` is not strongly locally homogeneous. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace Sp := by
  intro hslh
  let W : Set Sp := univ ×ˢ ({CofiniteTopology.of (0 : ℕ)}ᶜ : Set (CofiniteTopology ℕ))
  have hWo : IsOpen W := isOpen_univ.prod isClosed_singleton.isOpen_compl
  have hmemW : ((0 : ℝ), CofiniteTopology.of (1 : ℕ)) ∈ W := ⟨trivial, by
    intro h; exact Nat.one_ne_zero (CofiniteTopology.of.injective h)⟩
  obtain ⟨U, hUo, h0U, hUW, hU⟩ := hslh.out (0, CofiniteTopology.of 1) W hWo hmemW
  rw [isOpen_prod_iff] at hUo
  obtain ⟨u, v, huo, _, h0u, h1v, huv⟩ := hUo 0 (CofiniteTopology.of 1) h0U
  obtain ⟨ε, hε, hεu⟩ := Metric.isOpen_iff.1 huo 0 h0u
  have hbU : (ε / 2, CofiniteTopology.of (1 : ℕ)) ∈ U :=
    huv ⟨hεu (by rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by linarith)]; linarith),
      h1v⟩
  obtain ⟨h, hmove, hfix⟩ := hU (0, CofiniteTopology.of 1) h0U (ε / 2, CofiniteTopology.of 1) hbU
  have hfix0 : h (0, CofiniteTopology.of 0) = (0, CofiniteTopology.of 0) :=
    hfix (0, CofiniteTopology.of 0) fun hmem ↦ (hUW hmem).2 rfl
  have hsame : (h (0, CofiniteTopology.of 1)).1 = (h (0, CofiniteTopology.of 0)).1 :=
    (homeo_fst_eq_iff h _ _).2 rfl
  rw [hmove, hfix0] at hsame
  dsimp only at hsame
  linarith

/-- `ℝ × CofiniteTopology ℕ` is not countable dense homogeneous: an injective graph of `ℚ` in
`ℝ × ℕ` is countable dense with pairwise distinct first coordinates, whereas adding one point
in the same fiber yields a countable dense set with two inseparable points. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace Sp := by
  intro hcdh
  obtain ⟨e⟩ := (inferInstance : Nonempty (ℕ ≃ ℚ))
  let D₁ : Set Sp := range fun n : ℕ ↦ ((e n : ℝ), CofiniteTopology.of n)
  let pExtra : Sp := ((e 0 : ℝ), CofiniteTopology.of 1)
  let D₂ : Set Sp := insert pExtra D₁
  have hD₁c : D₁.Countable := Set.countable_range _
  have hD₂c : D₂.Countable := hD₁c.insert _
  have hD₁d : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨⟨r, c⟩, hrc⟩
    rw [isOpen_prod_iff] at hUo
    obtain ⟨u, v, huo, hvo, hru, hcv, huv⟩ := hUo r c hrc
    obtain ⟨ε, hε, hεu⟩ := Metric.isOpen_iff.1 huo r hru
    have hvc : vᶜ.Finite := (CofiniteTopology.isOpen_iff.1 hvo) ⟨_, hcv⟩
    let S : Set ℕ := {n : ℕ | (e n : ℝ) ∈ Ioo (r - ε) (r + ε)}
    have hSinf : S.Infinite := by
      intro hSfin
      have hrat_inf : {q : ℚ | (q : ℝ) ∈ Ioo (r - ε) (r + ε)}.Infinite := by
        intro hfin
        have hfin_pos : {q : ℚ | r < (q : ℝ) ∧ (q : ℝ) < r + ε}.Finite :=
          hfin.subset fun q hq ↦ ⟨by linarith [hq.1], hq.2⟩
        obtain ⟨q₀, hq₀⟩ := exists_rat_btwn (show r < r + ε by linarith)
        have hne : hfin_pos.toFinset.Nonempty := ⟨q₀, hfin_pos.mem_toFinset.2 hq₀⟩
        let qmin := hfin_pos.toFinset.min' hne
        have hqmin : r < (qmin : ℝ) ∧ (qmin : ℝ) < r + ε :=
          hfin_pos.mem_toFinset.1 (Finset.min'_mem _ hne)
        obtain ⟨q', hq'1, hq'2⟩ := exists_rat_btwn hqmin.1
        have hq'mem : q' ∈ hfin_pos.toFinset :=
          hfin_pos.mem_toFinset.2 ⟨hq'1, hq'2.trans hqmin.2⟩
        have hle : qmin ≤ q' := Finset.min'_le _ q' hq'mem
        have : (qmin : ℝ) ≤ (q' : ℝ) := Rat.cast_le.2 hle
        linarith
      have hsub : e.symm '' {q : ℚ | (q : ℝ) ∈ Ioo (r - ε) (r + ε)} ⊆ S := by
        rintro _ ⟨q, hq, rfl⟩
        simpa [S] using hq
      exact (hrat_inf.image e.symm.injective.injOn).mono hsub hSfin
    let F : Set ℕ := CofiniteTopology.of ⁻¹' vᶜ
    have hFfin : F.Finite := hvc.preimage CofiniteTopology.of.injective.injOn
    obtain ⟨n, hnS, hnF⟩ := (hSinf.sdiff hFfin).nonempty
    have hnv : CofiniteTopology.of n ∈ v := by by_contra h; exact hnF h
    have hnu : (e n : ℝ) ∈ u := hεu (by
      rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
      exact ⟨by linarith [hnS.2], by linarith [hnS.1]⟩)
    exact ⟨((e n : ℝ), CofiniteTopology.of n), huv ⟨hnu, hnv⟩, ⟨n, rfl⟩⟩
  have hD₂d : Dense D₂ := hD₁d.mono (subset_insert _ _)
  obtain ⟨h, hh⟩ := hcdh.out D₁ D₂ hD₁c hD₁d hD₂c hD₂d
  have hp1 : pExtra ∈ h '' D₁ := by rw [hh]; exact mem_insert pExtra D₁
  have hp2 : ((e 0 : ℝ), CofiniteTopology.of 0) ∈ h '' D₁ := by
    rw [hh]; exact mem_insert_of_mem pExtra ⟨0, rfl⟩
  obtain ⟨x, ⟨n₁, rfl⟩, hx⟩ := hp1
  obtain ⟨y, ⟨n₂, rfl⟩, hy⟩ := hp2
  have hfst : (e n₁ : ℝ) = (e n₂ : ℝ) := by
    have h1 := (homeo_fst_eq_iff h ((e n₁ : ℝ), CofiniteTopology.of n₁)
      ((e n₂ : ℝ), CofiniteTopology.of n₂)).1 (by rw [hx, hy])
    exact h1
  have hn12 : n₁ = n₂ := e.injective (Rat.cast_injective hfst)
  subst hn12
  have heq : pExtra = ((e 0 : ℝ), CofiniteTopology.of 0) := hx.symm.trans hy
  have h01 : CofiniteTopology.of (1 : ℕ) = CofiniteTopology.of (0 : ℕ) := congrArg Prod.snd heq
  exact Nat.one_ne_zero (CofiniteTopology.of.injective h01)

end RealCofinite

/-! ### 4. `RationalSlopeComb`: connected `T₂` non-rigid space with infinitely many orbits -/

namespace RationalSlopeComb

/-- Predicate defining the comb in `ℝ × ℝ`: the ray `[0, ∞) × {0}` plus `n` segments of
horizontal length `1/4` and slopes `k / n` (`1 ≤ k ≤ n`) emanating from `(n, 0)` for `n ≥ 1`. -/
def inComb (p : ℝ × ℝ) : Prop :=
  (0 ≤ p.1 ∧ p.2 = 0) ∨
    ∃ (n k : ℕ), 1 ≤ n ∧ 1 ≤ k ∧ k ≤ n ∧
      (n : ℝ) < p.1 ∧ p.1 ≤ (n : ℝ) + 1 / 4 ∧ p.2 = ((k : ℝ) / (n : ℝ)) * (p.1 - (n : ℝ))

/-- The rational-slope comb subspace of `ℝ × ℝ`. -/
abbrev Sp : Type := {p : ℝ × ℝ // inComb p}

/-- `RationalSlopeComb.Sp` is path-connected, hence connected. -/
theorem preconnected : PreconnectedSpace Sp := by
  let o : Sp := ⟨(0, 0), Or.inl ⟨le_rfl, rfl⟩⟩
  have baseJoin : ∀ (r : ℝ) (hr : 0 ≤ r), Joined o ⟨(r, 0), Or.inl ⟨hr, rfl⟩⟩ := fun r hr ↦
    ⟨{ toFun := fun t ↦ ⟨((t : ℝ) * r, 0), Or.inl ⟨mul_nonneg t.property.1 hr, rfl⟩⟩
       continuous_toFun := ((continuous_subtypeVal.mul continuous_const).prodMk
         continuous_const).subtype_mk _
       source' := by ext <;> simp [o]
       target' := by ext <;> simp }⟩
  have hjoined : ∀ p : Sp, Joined o p := fun ⟨⟨x, y⟩, hp⟩ ↦ by
    rcases hp with ⟨hx, hy0⟩ | ⟨n, k, hn1, hk1, hkn, hnx, hx4, hy⟩
    · dsimp only at hx hy0
      have hpt : (⟨(x, y), Or.inl ⟨hx, hy0⟩⟩ : Sp) = ⟨(x, 0), Or.inl ⟨hx, rfl⟩⟩ :=
        Subtype.ext (Prod.ext rfl hy0)
      rw [hpt]
      exact baseJoin x hx
    · dsimp only at hnx hx4 hy
      have hn0 : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
      have hj1 : Joined o ⟨((n : ℝ), 0), Or.inl ⟨hn0, rfl⟩⟩ := baseJoin (n : ℝ) hn0
      have hj2 : Joined (⟨((n : ℝ), 0), Or.inl ⟨hn0, rfl⟩⟩ : Sp)
          (⟨(x, y), Or.inr ⟨n, k, hn1, hk1, hkn, hnx, hx4, hy⟩⟩ : Sp) := by
        let γ : Path (⟨((n : ℝ), 0), Or.inl ⟨hn0, rfl⟩⟩ : Sp)
            ⟨(x, y), Or.inr ⟨n, k, hn1, hk1, hkn, hnx, hx4, hy⟩⟩ :=
          { toFun := fun t ↦ ⟨((n : ℝ) + (t : ℝ) * (x - n), (t : ℝ) * y), by
              by_cases ht : (t : ℝ) = 0
              · exact Or.inl ⟨by dsimp; rw [ht]; linarith, by dsimp; rw [ht]; simp⟩
              · have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht)
                refine Or.inr ⟨n, k, hn1, hk1, hkn, by dsimp only; nlinarith,
                  by dsimp only; nlinarith [t.property.2], ?_⟩
                dsimp only; rw [hy]; ring⟩
            continuous_toFun := by fun_prop
            source' := by ext <;> simp
            target' := by ext <;> simp }
        exact ⟨γ⟩
      exact hj1.trans hj2
  have : PathConnectedSpace Sp := ⟨⟨o⟩, fun x y ↦ (hjoined x).symm.trans (hjoined y)⟩
  infer_instance

/-- Swaps the two hairs at `(2, 0)` (slopes `1/2` and `1`) while fixing the rest of the comb. -/
private def swapHairFn (p : ℝ × ℝ) : ℝ × ℝ :=
  if 2 < p.1 ∧ p.1 ≤ (2 : ℝ) + 1 / 4 ∧ 0 < p.2 then
    if p.2 = (1 / 2 : ℝ) * (p.1 - 2) then (p.1, p.1 - 2)
    else (p.1, (1 / 2 : ℝ) * (p.1 - 2))
  else p

private theorem swapHair_mem (p : ℝ × ℝ) (hp : inComb p) : inComb (swapHairFn p) := by
  rcases p with ⟨x, y⟩
  rcases hp with ⟨hx, hy0⟩ | ⟨n, k, hn1, hk1, hkn, hnx, hx4, hy⟩
  · dsimp only at hx hy0
    have hnot : ¬(2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y) := fun hc ↦ by linarith
    dsimp only [swapHairFn]
    simp only [hnot, ↓reduceIte]
    exact Or.inl ⟨hx, hy0⟩
  · dsimp only at hnx hx4 hy
    by_cases h2 : n = 2
    · subst h2
      have hnx2 : (2 : ℝ) < x := by simpa only [Nat.cast_ofNat] using hnx
      have hx42 : x ≤ (2 : ℝ) + 1 / 4 := by simpa only [one_div, Nat.cast_ofNat] using hx4
      have hy2k : y = ((k : ℝ) / 2) * (x - 2) := by simpa only [Nat.cast_ofNat] using hy
      have hpos : (0 : ℝ) < y := by
        rw [hy2k]
        have hk0 : (0 : ℝ) < (k : ℝ) := by exact_mod_cast hk1
        nlinarith
      have hcond : 2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y := ⟨hnx2, hx42, hpos⟩
      rcases (show k = 1 ∨ k = 2 by omega) with rfl | rfl
      · have hy1 : y = (1 / 2 : ℝ) * (x - 2) := by simpa only [one_div, Nat.cast_one] using hy2k
        have hfeq : swapHairFn (x, y) = (x, x - 2) := by
          dsimp only [swapHairFn]
          simp only [hcond, and_self, ↓reduceIte]; simp only [hy1, ↓reduceIte]
        rw [hfeq]
        exact Or.inr ⟨2, 2, by omega, by omega, by omega, by simpa only [Nat.cast_ofNat] using hnx2,
          by simpa only [Nat.cast_ofNat, one_div] using hx42, by norm_num⟩
      · have hy2 : y = x - 2 := by
          have : y = ((2 : ℝ) / 2) * (x - 2) := by simpa only [ne_eq, OfNat.ofNat_ne_zero,
              not_false_eq_true, div_self, one_mul, Nat.cast_ofNat] using hy2k
          linarith
        have hne : y ≠ (1 / 2 : ℝ) * (x - 2) := by linarith
        have hfeq : swapHairFn (x, y) = (x, (1 / 2 : ℝ) * (x - 2)) := by
          dsimp only [swapHairFn]
          simp only [hcond, and_self, ↓reduceIte]; simp only [hne, ↓reduceIte]
        rw [hfeq]
        exact Or.inr ⟨2, 1, by omega, by omega, by omega, by simpa only [Nat.cast_ofNat] using hnx2,
          by simpa only [Nat.cast_ofNat, one_div] using hx42, by norm_num⟩
    · have hnot : ¬(2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y) := by
        intro hc
        rcases (show n ≤ 1 ∨ 3 ≤ n by omega) with hle | hge
        · have h1 : (n : ℝ) ≤ 1 := by exact_mod_cast hle
          linarith
        · have h3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hge
          linarith
      dsimp only [swapHairFn]
      simp only [hnot, ↓reduceIte]
      exact Or.inr ⟨n, k, hn1, hk1, hkn, hnx, hx4, hy⟩

/-- Swapping the two hairs at `(2, 0)` (slopes `1/2` and `1`) is a nontrivial homeomorphism. -/
theorem not_rigid : ¬RigidSpace Sp := by
  let f := swapHairFn
  have hf_mem : ∀ p : ℝ × ℝ, inComb p → inComb (f p) := swapHair_mem
  have hf_invol : ∀ p : Sp, f (f p.val) = p.val := by
    intro ⟨⟨x, y⟩, hp⟩
    rcases hp with ⟨_, hy0⟩ | ⟨n, k, _, hk1, hkn, hnx, hx4, hy⟩
    · dsimp only at hy0
      have hnot : ¬(2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y) := fun hc ↦ by linarith
      change f (f (x, y)) = (x, y)
      dsimp only [f, swapHairFn]; simp only [hnot, ↓reduceIte]
    · dsimp only at hnx hx4 hy
      by_cases h2 : n = 2
      · subst h2
        have hnx2 : (2 : ℝ) < x := by simpa only [Nat.cast_ofNat] using hnx
        have hx42 : x ≤ (2 : ℝ) + 1 / 4 := by simpa only [one_div, Nat.cast_ofNat] using hx4
        have hy2k : y = ((k : ℝ) / 2) * (x - 2) := by simpa only [Nat.cast_ofNat] using hy
        have hpos : (0 : ℝ) < y := by
          rw [hy2k]
          have hk0 : (0 : ℝ) < (k : ℝ) := by exact_mod_cast hk1
          nlinarith
        have hcond : 2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y := ⟨hnx2, hx42, hpos⟩
        rcases (show k = 1 ∨ k = 2 by omega) with rfl | rfl
        · have hy1 : y = (1 / 2 : ℝ) * (x - 2) := by simpa only [one_div, Nat.cast_one] using hy2k
          have hf1 : f (x, y) = (x, x - 2) := by
            dsimp only [f, swapHairFn]
            simp only [hcond, and_self, ↓reduceIte]; simp only [hy1, ↓reduceIte]
          have hcond2 : 2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < x - 2 :=
            ⟨hnx2, hx42, by linarith⟩
          have hne2 : x - 2 ≠ (1 / 2 : ℝ) * (x - 2) := by linarith
          change f (f (x, y)) = (x, y)
          rw [hf1]; dsimp only [f, swapHairFn]
          simp only [hcond2, and_self, ↓reduceIte]; simp only [hne2, ↓reduceIte]; rw [← hy1]
        · have hy2 : y = x - 2 := by
            have : y = ((2 : ℝ) / 2) * (x - 2) := by simpa only [ne_eq, OfNat.ofNat_ne_zero,
                not_false_eq_true, div_self, one_mul, Nat.cast_ofNat] using hy2k
            linarith
          have hne1 : y ≠ (1 / 2 : ℝ) * (x - 2) := by linarith
          have hf1 : f (x, y) = (x, (1 / 2 : ℝ) * (x - 2)) := by
            dsimp only [f, swapHairFn]
            simp only [hcond, and_self, ↓reduceIte]; simp only [hne1, ↓reduceIte]
          have hcond2 : 2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < (1 / 2 : ℝ) * (x - 2) :=
            ⟨hnx2, hx42, by linarith⟩
          change f (f (x, y)) = (x, y)
          rw [hf1]; dsimp only [f, swapHairFn]
          simp only [hcond2, and_self, ↓reduceIte]; rw [← hy2]
      · have hnot : ¬(2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y) := by
          intro hc
          rcases (show n ≤ 1 ∨ 3 ≤ n by omega) with hle | hge
          · have h1 : (n : ℝ) ≤ 1 := by exact_mod_cast hle
            linarith
          · have h3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hge
            linarith
        change f (f (x, y)) = (x, y)
        dsimp only [f, swapHairFn]; simp only [hnot, ↓reduceIte]
  have hf_cont : Continuous (fun p : Sp ↦ (⟨f p.val, hf_mem p.val p.property⟩ : Sp)) := by
    let A : Set Sp := {p | 2 ≤ p.val.1 ∧ p.val.1 ≤ (2 : ℝ) + 1 / 4 ∧
      p.val.2 = (1 / 2 : ℝ) * (p.val.1 - 2)}
    let B : Set Sp := {p | 2 ≤ p.val.1 ∧ p.val.1 ≤ (2 : ℝ) + 1 / 4 ∧
      p.val.2 = p.val.1 - 2}
    let C : Set Sp := {p | p.val.1 ≤ 2 ∨ (2 : ℝ) + 1 / 2 ≤ p.val.1 ∨ p.val.2 = 0}
    have hAc : IsClosed A :=
      (isClosed_le continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
        ((isClosed_le (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
          (isClosed_eq (continuous_snd.comp continuous_subtypeVal)
            (continuous_const.mul
              ((continuous_fst.comp continuous_subtypeVal).sub continuous_const))))
    have hBc : IsClosed B :=
      (isClosed_le continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
        ((isClosed_le (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
          (isClosed_eq (continuous_snd.comp continuous_subtypeVal)
            ((continuous_fst.comp continuous_subtypeVal).sub continuous_const)))
    have hCc : IsClosed C :=
      (isClosed_le (continuous_fst.comp continuous_subtypeVal) continuous_const).union
        ((isClosed_le continuous_const (continuous_fst.comp continuous_subtypeVal)).union
          (isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const))
    have hcov : A ∪ (B ∪ C) = univ := by
      ext ⟨⟨x, y⟩, hp⟩
      simp only [mem_union, mem_univ, iff_true]
      rcases hp with ⟨_, hy0⟩ | ⟨n, k, _, hk1, hkn, hnx, hx4, hy⟩
      · exact Or.inr (Or.inr (Or.inr (Or.inr hy0)))
      · dsimp only at hnx hx4 hy
        by_cases h2 : n = 2
        · subst h2
          rcases (show k = 1 ∨ k = 2 by omega) with rfl | rfl
          · left; exact ⟨by linarith [show (2 : ℝ) < x by simpa only [Nat.cast_ofNat] using hnx],
              by simpa using hx4, by simpa using hy⟩
          · right; left; exact ⟨by linarith [show (2 : ℝ) < x by simpa using hnx],
              by simpa only [one_div, Nat.cast_ofNat] using hx4,
              by
                have h22 : y = ((2 : ℝ) / 2) * (x - 2) := by simpa only [ne_eq,
                    OfNat.ofNat_ne_zero, not_false_eq_true, div_self, one_mul,
                    Nat.cast_ofNat] using hy
                dsimp only; linarith⟩
        · right; right
          rcases (show n ≤ 1 ∨ 3 ≤ n by omega) with hle | hge
          · left
            have h1 : (n : ℝ) ≤ 1 := by exact_mod_cast hle
            linarith
          · right; left
            have h3 : (3 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hge
            linarith
    have hcontA : ContinuousOn (fun p : Sp ↦ f p.val) A := by
      refine (show Continuous (fun p : Sp ↦ (p.val.1, p.val.1 - 2)) by fun_prop).continuousOn.congr
        ?_
      rintro ⟨⟨x, y⟩, _⟩ ⟨hx1, hx2, hy⟩
      dsimp only at hx1 hx2 hy ⊢
      by_cases hxgt : 2 < x
      · have hpos : 0 < y := by linarith
        have hcond : 2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y := ⟨hxgt, hx2, hpos⟩
        dsimp only [f, swapHairFn]
        simp only [hcond, and_self, ↓reduceIte]; simp only [hy, ↓reduceIte]
      · have hx2' : x = 2 := le_antisymm (not_lt.1 hxgt) hx1
        have hy0 : y = 0 := by linarith
        have hnot : ¬(2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y) := fun h ↦ hxgt h.1
        dsimp only [f, swapHairFn]; simp only [hnot, ↓reduceIte]; exact Prod.ext rfl (by linarith)
    have hcontB : ContinuousOn (fun p : Sp ↦ f p.val) B := by
      refine (show Continuous (fun p : Sp ↦ (p.val.1, (1 / 2 : ℝ) * (p.val.1 - 2)))
        by fun_prop).continuousOn.congr ?_
      rintro ⟨⟨x, y⟩, _⟩ ⟨hx1, hx2, hy⟩
      dsimp only at hx1 hx2 hy ⊢
      by_cases hxgt : 2 < x
      · have hpos : 0 < y := by linarith
        have hne : y ≠ (1 / 2 : ℝ) * (x - 2) := by linarith
        have hcond : 2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y := ⟨hxgt, hx2, hpos⟩
        dsimp only [f, swapHairFn]
        simp only [hcond, and_self, ↓reduceIte]; simp only [hne, ↓reduceIte]
      · have hx2' : x = 2 := le_antisymm (not_lt.1 hxgt) hx1
        have hy0 : y = 0 := by linarith
        have hnot : ¬(2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y) := fun h ↦ hxgt h.1
        dsimp only [f, swapHairFn]; simp only [hnot, ↓reduceIte]; exact Prod.ext rfl (by linarith)
    have hcontC : ContinuousOn (fun p : Sp ↦ f p.val) C := by
      refine continuous_subtypeVal.continuousOn.congr ?_
      rintro ⟨⟨x, y⟩, _⟩ hC
      dsimp only [C] at hC
      have hnot : ¬(2 < x ∧ x ≤ (2 : ℝ) + 1 / 4 ∧ 0 < y) := by
        rintro ⟨h1, h2, h3⟩
        rcases hC with h | h | h <;> linarith
      dsimp only [f, swapHairFn]; simp only [hnot, ↓reduceIte]
    exact Continuous.subtype_mk (continuousOn_univ.1 (hcov ▸
      hcontA.union_of_isClosed (hcontB.union_of_isClosed hcontC hBc hCc) hAc (hBc.union hCc))) _
  let swapH : Sp ≃ₜ Sp :=
    { toFun := fun p ↦ ⟨f p.val, hf_mem p.val p.property⟩
      invFun := fun p ↦ ⟨f p.val, hf_mem p.val p.property⟩
      left_inv := fun p ↦ Subtype.ext (hf_invol p)
      right_inv := fun p ↦ Subtype.ext (hf_invol p)
      continuous_toFun := hf_cont
      continuous_invFun := hf_cont }
  intro hrig
  let pt : Sp := ⟨(2 + 1 / 4, 1 / 8), Or.inr ⟨2, 1, by omega, by omega, by omega,
    by norm_num, by norm_num, by norm_num⟩⟩
  have h1 := congrArg (fun k : Sp ≃ₜ Sp ↦ (k pt).val.2) (hrig.out swapH)
  have hcond : (2 : ℝ) < 2 + 1 / 4 ∧ (2 : ℝ) + 1 / 4 ≤ 2 + 1 / 4 ∧ (0 : ℝ) < 1 / 8 := by norm_num
  have heq : (1 / 8 : ℝ) = (1 / 2 : ℝ) * (2 + 1 / 4 - 2) := by norm_num
  have hval : (swapH pt).val.2 = 1 / 4 := by
    change (f (2 + 1 / 4, 1 / 8)).2 = 1 / 4
    dsimp only [f, swapHairFn]
    simp only [hcond, and_self, ↓reduceIte]
    simp only [heq, ↓reduceIte]
    norm_num
  rw [hval] at h1
  norm_num [pt] at h1

/-- Point `(n, 0)` on the spine of the comb. -/
def spinePt (n : ℕ) : Sp := ⟨((n : ℝ), 0), Or.inl ⟨Nat.cast_nonneg n, rfl⟩⟩

/-- Piece index of a point in `Sp \ {spinePt n}` (0 = left, 1 = right, `k + 1` = `k`-th hair). -/
private def combPiece (n : ℕ) (hn : 1 ≤ n) (p : {p : Sp // p ≠ spinePt n}) : Fin (n + 2) :=
  let x := p.val.val.1
  let y := p.val.val.2
  if x < (n : ℝ) then ⟨0, by omega⟩
  else if x ≤ (n : ℝ) + 1 / 4 ∧ 0 < y then
    ⟨min (n - 1) (Nat.floor (y * (n : ℝ) / (x - (n : ℝ)) + 1 / 2) - 1) + 2, by omega⟩
  else ⟨1, by omega⟩

private theorem combPiece_hair {n k : ℕ} (hn : 1 ≤ n) (hk1 : 1 ≤ k) (hkn : k ≤ n)
    (p : {p : Sp // p ≠ spinePt n}) (hnx : (n : ℝ) < p.val.val.1)
    (hx4 : p.val.val.1 ≤ (n : ℝ) + 1 / 4)
    (hy : p.val.val.2 = ((k : ℝ) / (n : ℝ)) * (p.val.val.1 - (n : ℝ))) :
    combPiece n hn p = ⟨(k - 1) + 2, by omega⟩ := by
  have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
  rcases p with ⟨⟨⟨x, y⟩, _⟩, _⟩
  dsimp only at hnx hx4 hy
  have hpos : 0 < y := by
    rw [hy]; have hk0 : (0 : ℝ) < (k : ℝ) := by exact_mod_cast hk1
    have : (0 : ℝ) < (k : ℝ) / (n : ℝ) := by positivity
    nlinarith
  have hratio : y * (n : ℝ) / (x - (n : ℝ)) = (k : ℝ) := by
    rw [hy]
    have hdx : x - (n : ℝ) ≠ 0 := by linarith
    have hn0 : (n : ℝ) ≠ 0 := hn_pos.ne'
    field_simp
  have hfl : Nat.floor ((k : ℝ) + 1 / 2) = k := by
    rw [Nat.floor_eq_iff (by positivity)]
    exact ⟨by linarith, by linarith⟩
  have hnotlt : ¬x < (n : ℝ) := not_lt.2 hnx.le
  simp only [combPiece, hnotlt, ↓reduceIte, hx4, hpos, and_self, hratio, hfl]
  exact Fin.ext (by dsimp only; omega)

private theorem comb_gt_of_not_lt {n : ℕ} (p : {p : Sp // p ≠ spinePt n})
    (hnotlt : ¬p.val.val.1 < (n : ℝ)) : (n : ℝ) < p.val.val.1 := by
  rcases p with ⟨⟨⟨x, y⟩, hcomb⟩, hne⟩
  dsimp only at hnotlt ⊢
  have hge : (n : ℝ) ≤ x := not_lt.1 hnotlt
  rcases lt_or_eq_of_le hge with hgt | heq
  · exact hgt
  · exfalso
    rcases hcomb with ⟨_, hy0⟩ | ⟨m, _, _, _, _, hmx, hx4, _⟩
    · exact hne (Subtype.ext (Prod.ext heq.symm hy0))
    · dsimp only at hmx hx4
      rcases (show m + 1 ≤ n ∨ n ≤ m by omega) with h1 | h2
      · have h1r : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast h1
        linarith
      · have h2r : (n : ℝ) ≤ (m : ℝ) := by exact_mod_cast h2
        linarith

private theorem combPiece_continuous (n : ℕ) (hn : 1 ≤ n) : Continuous (combPiece n hn) := by
  let Xn := {p : Sp // p ≠ spinePt n}
  have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
  have hx_cont : Continuous (fun q : Xn ↦ q.val.val.1) :=
    continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hy_cont : Continuous (fun q : Xn ↦ q.val.val.2) :=
    continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  rw [continuous_discrete_rng]
  intro i
  rw [isOpen_iff_forall_mem_open]
  intro p hp
  rcases p with ⟨⟨⟨x, y⟩, hcomb⟩, hne⟩
  have hp_eq : combPiece n hn ⟨⟨⟨x, y⟩, hcomb⟩, hne⟩ = i := hp
  by_cases hlt : x < (n : ℝ)
  · refine ⟨{q : Xn | q.val.val.1 < (n : ℝ)}, ?_,
      isOpen_lt hx_cont continuous_const, hlt⟩
    rintro ⟨⟨⟨x', y'⟩, hc'⟩, hne'⟩ hx'
    rw [mem_preimage, mem_singleton_iff, ← hp_eq]
    have hx'lt : x' < (n : ℝ) := hx'
    simp only [combPiece, hx'lt, ↓reduceIte, Fin.zero_eta, hlt]
  · have hxgt : (n : ℝ) < x := comb_gt_of_not_lt ⟨⟨⟨x, y⟩, hcomb⟩, hne⟩ hlt
    by_cases hhair : x ≤ (n : ℝ) + 1 / 4 ∧ 0 < y
    · rcases hcomb with ⟨_, hy0⟩ | ⟨m, k, hm1, hk1, hkm, hmx, hx4, hy⟩
      · exfalso; dsimp only at hy0; linarith [hhair.2]
      · dsimp only at hmx hx4 hy
        have hmn : m = n := by
          by_contra hne_mn
          rcases (show m + 1 ≤ n ∨ n + 1 ≤ m by omega) with h1 | h2
          · have h1r : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast h1
            linarith
          · have h2r : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast h2
            linarith
        subst m
        let U : Set Xn := {q : Xn | (n : ℝ) < q.val.val.1 ∧ q.val.val.1 < (n : ℝ) + 1 / 2 ∧
          |q.val.val.2 * (n : ℝ) - (k : ℝ) * (q.val.val.1 - (n : ℝ))| <
            (1 / 2 : ℝ) * (q.val.val.1 - (n : ℝ))}
        have hUo : IsOpen U :=
          (isOpen_lt continuous_const hx_cont).inter
            ((isOpen_lt hx_cont continuous_const).inter
              (isOpen_lt ((hy_cont.mul continuous_const).sub
                (continuous_const.mul (hx_cont.sub continuous_const))).abs
                (continuous_const.mul (hx_cont.sub continuous_const))))
        have hpU : (⟨⟨(x, y), Or.inr ⟨n, k, hm1, hk1, hkm, hmx, hx4, hy⟩⟩, hne⟩ : Xn) ∈ U := by
          refine ⟨hxgt, by linarith, ?_⟩
          have : y * (n : ℝ) - (k : ℝ) * (x - (n : ℝ)) = 0 := by
            rw [hy]; have : (n : ℝ) ≠ 0 := hn_pos.ne'; field_simp; ring
          dsimp only
          rw [this, abs_zero]
          linarith
        refine ⟨U, ?_, hUo, hpU⟩
        rintro ⟨⟨⟨x', y'⟩, hc'⟩, hne'⟩ ⟨hq1, hq2, hq3⟩
        dsimp only at hq1 hq2 hq3
        rw [mem_preimage, mem_singleton_iff, ← hp_eq,
          combPiece_hair hn hk1 hkm ⟨⟨(x, y), Or.inr ⟨n, k, hm1, hk1, hkm, hmx, hx4, hy⟩⟩, hne⟩
            hxgt hx4 hy]
        rcases hc' with ⟨_, hy'0⟩ | ⟨m', k', _, hk1', hkm', hm'x, hx'4, hy'⟩
        · exfalso
          dsimp only at hy'0
          have hk1r : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk1
          have : |y' * (n : ℝ) - (k : ℝ) * (x' - (n : ℝ))| = (k : ℝ) * (x' - (n : ℝ)) := by
            rw [hy'0, zero_mul, zero_sub, abs_neg, abs_of_pos (by nlinarith)]
          rw [this] at hq3
          nlinarith
        · dsimp only at hm'x hx'4 hy'
          have hm'n : m' = n := by
            by_contra hne_mn
            rcases (show m' + 1 ≤ n ∨ n + 1 ≤ m' by omega) with h1 | h2
            · have h1r : (m' : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast h1
              linarith
            · have h2r : (n : ℝ) + 1 ≤ (m' : ℝ) := by exact_mod_cast h2
              linarith
          subst m'
          have hk'eq : k' = k := by
            have hdiff : y' * (n : ℝ) - (k : ℝ) * (x' - (n : ℝ)) =
                ((k' : ℝ) - (k : ℝ)) * (x' - (n : ℝ)) := by
              rw [hy']; have : (n : ℝ) ≠ 0 := hn_pos.ne'; field_simp
            rw [hdiff, abs_mul, abs_of_pos (show 0 < x' - (n : ℝ) by linarith)] at hq3
            have hlt1 : |(k' : ℝ) - (k : ℝ)| < 1 / 2 := by nlinarith
            by_contra hk_ne
            rcases (show k' + 1 ≤ k ∨ k + 1 ≤ k' by omega) with h1 | h2
            · have h1r : (k' : ℝ) + 1 ≤ (k : ℝ) := by exact_mod_cast h1
              rw [abs_sub_comm, abs_of_pos (by linarith)] at hlt1
              linarith
            · have h2r : (k : ℝ) + 1 ≤ (k' : ℝ) := by exact_mod_cast h2
              rw [abs_of_pos (by linarith)] at hlt1
              linarith
          subst k'
          exact combPiece_hair hn hk1 hkm
            ⟨⟨(x', y'), Or.inr ⟨n, k, hm1, hk1', hkm', hm'x, hx'4, hy'⟩⟩, hne'⟩
            hm'x hx'4 hy'
    · let U : Set Xn := {q : Xn | (n : ℝ) < q.val.val.1 ∧
        ((n : ℝ) + 1 / 4 < q.val.val.1 ∨
          q.val.val.2 * (2 * (n : ℝ)) < q.val.val.1 - (n : ℝ))}
      have hUo : IsOpen U :=
        (isOpen_lt continuous_const hx_cont).inter
          ((isOpen_lt continuous_const hx_cont).union
            (isOpen_lt (hy_cont.mul continuous_const) (hx_cont.sub continuous_const)))
      have hpU : (⟨⟨(x, y), hcomb⟩, hne⟩ : Xn) ∈ U := by
        refine ⟨hxgt, ?_⟩
        by_cases hx4' : x ≤ (n : ℝ) + 1 / 4
        · right
          have hy_le : y ≤ 0 := not_lt.1 fun hy_pos ↦ hhair ⟨hx4', hy_pos⟩
          dsimp only; nlinarith
        · left; exact not_le.1 hx4'
      refine ⟨U, ?_, hUo, hpU⟩
      rintro ⟨⟨⟨x', y'⟩, hc'⟩, hne'⟩ ⟨hq1, hq2⟩
      dsimp only at hq1 hq2
      rw [mem_preimage, mem_singleton_iff, ← hp_eq]
      have hnotlt' : ¬x' < (n : ℝ) := not_lt.2 hq1.le
      have hnothair' : ¬(x' ≤ (n : ℝ) + 1 / 4 ∧ 0 < y') := by
        rintro ⟨hx'4, hy'pos⟩
        rcases hq2 with hgt4 | hylt
        · linarith
        · rcases hc' with ⟨_, hy'0⟩ | ⟨m', k', _, hk1', _, hm'x, hx'4m, hy'⟩
          · dsimp only at hy'0; linarith
          · dsimp only at hm'x hx'4m hy'
            have hm'n : m' = n := by
              by_contra hne_mn
              rcases (show m' + 1 ≤ n ∨ n + 1 ≤ m' by omega) with h1 | h2
              · have h1r : (m' : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast h1
                linarith
              · have h2r : (n : ℝ) + 1 ≤ (m' : ℝ) := by exact_mod_cast h2
                linarith
            subst m'
            have hk1r : (1 : ℝ) ≤ (k' : ℝ) := by exact_mod_cast hk1'
            have hy'mul : y' * (2 * (n : ℝ)) = 2 * (k' : ℝ) * (x' - (n : ℝ)) := by
              rw [hy']; have : (n : ℝ) ≠ 0 := hn_pos.ne'; field_simp
            nlinarith
      simp only [combPiece, hlt, hhair, hnotlt', hnothair', ↓reduceIte]

/-- Representative point in each piece of `Sp \ {spinePt n}`. -/
private def combRep (n : ℕ) (hn : 1 ≤ n) (i : Fin (n + 2)) : {p : Sp // p ≠ spinePt n} :=
  have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
  if h0 : i.val = 0 then
    ⟨⟨(0, 0), Or.inl ⟨le_rfl, rfl⟩⟩, fun h ↦ by
      have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩
  else if h1 : i.val = 1 then
    ⟨⟨((n : ℝ) + 1 / 2, 0), Or.inl ⟨by linarith, rfl⟩⟩, fun h ↦ by
      have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩
  else
    let k := i.val - 1
    ⟨⟨((n : ℝ) + 1 / 4, ((k : ℝ) / (n : ℝ)) * (1 / 4)),
      Or.inr ⟨n, k, hn, by omega, by omega, by linarith, le_rfl, by dsimp only; ring⟩⟩, fun h ↦ by
      have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩

private theorem combPiece_combRep (n : ℕ) (hn : 1 ≤ n) (i : Fin (n + 2)) :
    combPiece n hn (combRep n hn i) = i := by
  have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
  by_cases h0 : i.val = 0
  · simp only [combRep, h0, ↓reduceDIte, combPiece, hn_pos, ↓reduceIte]
    exact Fin.ext h0.symm
  · by_cases h1 : i.val = 1
    · simp only [combRep, h1, ↓reduceDIte]
      have h1' : ¬((n : ℝ) + 1 / 2 < (n : ℝ)) := by linarith
      have h2' : ¬((n : ℝ) + 1 / 2 ≤ (n : ℝ) + 1 / 4 ∧ (0 : ℝ) < 0) := fun h ↦ by linarith [h.1]
      change (if (n : ℝ) + 1 / 2 < (n : ℝ) then ⟨0, by omega⟩
        else if (n : ℝ) + 1 / 2 ≤ (n : ℝ) + 1 / 4 ∧ (0 : ℝ) < 0 then _ else ⟨1, by omega⟩) = i
      simp only [h1', h2', ↓reduceIte]
      exact Fin.ext h1.symm
    · simp only [combRep, h0, h1, ↓reduceDIte]
      have heq := combPiece_hair hn (k := i.val - 1) (by omega) (by omega)
        ⟨⟨((n : ℝ) + 1 / 4, (((i.val - 1 : ℕ) : ℝ) / (n : ℝ)) * (1 / 4)),
          Or.inr ⟨n, i.val - 1, hn, by omega, by omega, by linarith, le_rfl, by dsimp only; ring⟩⟩,
          fun h ↦ by have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp [spinePt] at this; linarith⟩
        (by linarith) le_rfl (by dsimp only [ne_eq]; ring)
      rw [heq]; exact Fin.ext (by dsimp only; omega)

private theorem combJoined_rep (n : ℕ) (hn : 1 ≤ n) (p : {p : Sp // p ≠ spinePt n}) :
    Joined p (combRep n hn (combPiece n hn p)) := by
  let Xn := {p : Sp // p ≠ spinePt n}
  have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast hn
  rcases p with ⟨⟨⟨x, y⟩, hcomb⟩, hne⟩
  have joinSeg : ∀ (a b : Xn),
      (∀ t : unitInterval, inComb ((1 - (t : ℝ)) • a.val.val + (t : ℝ) • b.val.val) ∧
        (1 - (t : ℝ)) • a.val.val + (t : ℝ) • b.val.val ≠ (spinePt n).val) →
      Joined a b := fun a b hseg ↦
    ⟨{ toFun := fun t ↦ ⟨⟨_, (hseg t).1⟩, fun h ↦ (hseg t).2 (congrArg Subtype.val h)⟩
       continuous_toFun :=
         (((continuous_const.sub continuous_subtypeVal).smul continuous_const).add
           (continuous_subtypeVal.smul continuous_const)).subtype_mk _ |>.subtype_mk _
       source' := by ext <;> simp
       target' := by ext <;> simp }⟩
  by_cases hlt : x < (n : ℝ)
  · have hp0 : combPiece n hn ⟨⟨⟨x, y⟩, hcomb⟩, hne⟩ = ⟨0, by omega⟩ := by simp only [combPiece,
      hlt, ↓reduceIte, Fin.zero_eta]
    rw [hp0]
    have hrep0 : combRep n hn ⟨0, by omega⟩ = ⟨⟨(0, 0), Or.inl ⟨le_rfl, rfl⟩⟩, fun h ↦ by
      have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩ := by
      simp only [ne_eq, combRep, ↓reduceDIte]
    rw [hrep0]
    have joinBase0 : ∀ (r : ℝ) (hr0 : 0 ≤ r) (hrn : r < (n : ℝ)),
        Joined (⟨⟨(r, 0), Or.inl ⟨hr0, rfl⟩⟩, fun h ↦ by
          have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩ : Xn)
          ⟨⟨(0, 0), Or.inl ⟨le_rfl, rfl⟩⟩, fun h ↦ by
            have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩ := by
      intro r hr0 hrn
      apply joinSeg
      intro t
      have ht0 : (0 : ℝ) ≤ (t : ℝ) := t.property.1
      have ht1 : (t : ℝ) ≤ 1 := t.property.2
      refine ⟨Or.inl ⟨by dsimp; nlinarith, by dsimp; ring⟩, fun h ↦ ?_⟩
      have := congrArg Prod.fst h; dsimp [spinePt] at this; nlinarith
    rcases hcomb with ⟨hx0, hy0⟩ | ⟨m, k, hm1, hk1, hkm, hmx, hx4, hy⟩
    · dsimp only at hx0 hy0
      have hpt : (⟨⟨(x, y), Or.inl ⟨hx0, hy0⟩⟩, hne⟩ : Xn) =
          ⟨⟨(x, 0), Or.inl ⟨hx0, rfl⟩⟩, fun h ↦ by
            have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩ :=
        Subtype.ext (Subtype.ext (Prod.ext rfl hy0))
      rw [hpt]; exact joinBase0 x hx0 hlt
    · dsimp only at hmx hx4 hy
      have hmn : (m : ℝ) < (n : ℝ) := by linarith
      have hm0 : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
      have hj1 : Joined (⟨⟨(x, y), Or.inr ⟨m, k, hm1, hk1, hkm, hmx, hx4, hy⟩⟩, hne⟩ : Xn)
          ⟨⟨((m : ℝ), 0), Or.inl ⟨hm0, rfl⟩⟩, fun h ↦ by
            have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩ := by
        apply joinSeg
        intro t
        have ht0 : (0 : ℝ) ≤ (t : ℝ) := t.property.1
        have ht1 : (t : ℝ) ≤ 1 := t.property.2
        refine ⟨?_, fun h ↦ ?_⟩
        · by_cases ht : (t : ℝ) = 1
          · left; simp only [ht, sub_self, zero_smul, one_smul, zero_add, hm0, and_self]
          · right
            have hlt1 : (t : ℝ) < 1 := lt_of_le_of_ne ht1 ht
            refine ⟨m, k, hm1, hk1, hkm, by dsimp; nlinarith, by dsimp; nlinarith, ?_⟩
            dsimp only [ne_eq, Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk]; rw [hy]; ring
        · have := congrArg Prod.fst h; dsimp [spinePt] at this; nlinarith
      exact hj1.trans (joinBase0 (m : ℝ) hm0 hmn)
  · have hxgt : (n : ℝ) < x := comb_gt_of_not_lt ⟨⟨⟨x, y⟩, hcomb⟩, hne⟩ hlt
    by_cases hhair : x ≤ (n : ℝ) + 1 / 4 ∧ 0 < y
    · rcases hcomb with ⟨_, hy0⟩ | ⟨m, k, hm1, hk1, hkm, hmx, hx4, hy⟩
      · exfalso; dsimp only at hy0; linarith [hhair.2]
      · dsimp only at hmx hx4 hy
        have hmn : m = n := by
          by_contra hne_mn
          rcases (show m + 1 ≤ n ∨ n + 1 ≤ m by omega) with h1 | h2
          · have h1r : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast h1
            linarith
          · have h2r : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast h2
            linarith
        subst m
        have hpk := combPiece_hair hn hk1 hkm
          ⟨⟨(x, y), Or.inr ⟨n, k, hm1, hk1, hkm, hmx, hx4, hy⟩⟩, hne⟩ hxgt hx4 hy
        rw [hpk]
        have hrepk : combRep n hn ⟨(k - 1) + 2, by omega⟩ =
            ⟨⟨((n : ℝ) + 1 / 4, ((k : ℝ) / (n : ℝ)) * (1 / 4)),
              Or.inr ⟨n, k, hn, hk1, hkm, by linarith, le_rfl, by dsimp only; ring⟩⟩, fun h ↦ by
              have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp [spinePt] at this; linarith⟩ := by
          have h0 : ¬((k - 1) + 2 = 0) := by omega
          have h1 : ¬((k - 1) + 2 = 1) := by omega
          have hk' : (k - 1) + 2 - 1 = k := by omega
          simp only [combRep, h0, h1, ↓reduceDIte, hk']
        rw [hrepk]
        apply joinSeg
        intro t
        have ht0 : (0 : ℝ) ≤ (t : ℝ) := t.property.1
        have ht1 : (t : ℝ) ≤ 1 := t.property.2
        refine ⟨Or.inr ⟨n, k, hn, hk1, hkm, by dsimp; nlinarith, by dsimp; nlinarith, ?_⟩,
          fun h ↦ ?_⟩
        · dsimp only [ne_eq, Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk]; rw [hy]; ring
        · have := congrArg Prod.fst h; dsimp [spinePt] at this; nlinarith
    · have hp1 : combPiece n hn ⟨⟨⟨x, y⟩, hcomb⟩, hne⟩ = ⟨1, by omega⟩ := by
        simp only [combPiece, hlt, hhair, ↓reduceIte]
      rw [hp1]
      have hrep1 : combRep n hn ⟨1, by omega⟩ = ⟨⟨((n : ℝ) + 1 / 2, 0), Or.inl ⟨by linarith, rfl⟩⟩,
          fun h ↦ by
            have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩ := by
        simp only [ne_eq, combRep, one_ne_zero, ↓reduceDIte, one_div]
      rw [hrep1]
      have joinBase1 : ∀ (r : ℝ) (hrn : (n : ℝ) < r),
          Joined (⟨⟨(r, 0), Or.inl ⟨by linarith, rfl⟩⟩, fun h ↦ by
            have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩ : Xn)
            ⟨⟨((n : ℝ) + 1 / 2, 0), Or.inl ⟨by linarith, rfl⟩⟩, fun h ↦ by
              have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp [spinePt] at this; linarith⟩ := by
        intro r hrn
        apply joinSeg
        intro t
        have ht0 : (0 : ℝ) ≤ (t : ℝ) := t.property.1
        have ht1 : (t : ℝ) ≤ 1 := t.property.2
        refine ⟨Or.inl ⟨by dsimp; nlinarith, by dsimp; ring⟩, fun h ↦ ?_⟩
        have hfst := congrArg Prod.fst h
        dsimp only [spinePt, ne_eq, Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk] at hfst
        have hdiff : (1 - (t : ℝ)) * (r - (n : ℝ)) + (t : ℝ) * (1 / 2) = 0 := by linarith
        by_cases ht : (t : ℝ) = 0
        · rw [ht] at hdiff; linarith
        · have : 0 < (t : ℝ) := lt_of_le_of_ne ht0 (Ne.symm ht)
          have : 0 ≤ (1 - (t : ℝ)) * (r - (n : ℝ)) := mul_nonneg (by linarith) (by linarith)
          linarith
      rcases hcomb with ⟨hx0, hy0⟩ | ⟨m, k, hm1, hk1, hkm, hmx, hx4, hy⟩
      · dsimp only at hx0 hy0
        have hpt : (⟨⟨(x, y), Or.inl ⟨hx0, hy0⟩⟩, hne⟩ : Xn) =
            ⟨⟨(x, 0), Or.inl ⟨by linarith, rfl⟩⟩, fun h ↦ by
              have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp only [spinePt] at this; linarith⟩ :=
          Subtype.ext (Subtype.ext (Prod.ext rfl hy0))
        rw [hpt]; exact joinBase1 x hxgt
      · dsimp only at hmx hx4 hy
        have hmn : (n : ℝ) < (m : ℝ) := by
          by_contra hle
          have hmn_nat : m ≤ n := by exact_mod_cast not_lt.1 hle
          rcases lt_or_eq_of_le hmn_nat with hlt_m | rfl
          · have h1r : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt_m
            linarith
          · have hypos : 0 < y := by
              rw [hy]; have hk0 : (0 : ℝ) < (k : ℝ) := by exact_mod_cast hk1
              have hm0 : (0 : ℝ) < (m : ℝ) := by exact_mod_cast hm1
              have : (0 : ℝ) < (k : ℝ) / (m : ℝ) := by positivity
              nlinarith
            exact hhair ⟨hx4, hypos⟩
        have hj1 : Joined (⟨⟨(x, y), Or.inr ⟨m, k, hm1, hk1, hkm, hmx, hx4, hy⟩⟩, hne⟩ : Xn)
            ⟨⟨((m : ℝ), 0), Or.inl ⟨by linarith, rfl⟩⟩, fun h ↦ by
              have := congrArg (fun p : Sp ↦ p.val.1) h; dsimp [spinePt] at this; linarith⟩ := by
          apply joinSeg
          intro t
          have ht0 : (0 : ℝ) ≤ (t : ℝ) := t.property.1
          have ht1 : (t : ℝ) ≤ 1 := t.property.2
          refine ⟨?_, fun h ↦ ?_⟩
          · by_cases ht : (t : ℝ) = 1
            · left; refine ⟨by dsimp; rw [ht]; linarith, by dsimp; rw [ht]; ring⟩
            · right
              have hlt1 : (t : ℝ) < 1 := lt_of_le_of_ne ht1 ht
              refine ⟨m, k, hm1, hk1, hkm, by dsimp; nlinarith, by dsimp; nlinarith, ?_⟩
              dsimp only [ne_eq, Prod.smul_mk, smul_eq_mul, Prod.mk_add_mk]; rw [hy]; ring
          · have := congrArg Prod.fst h; dsimp [spinePt] at this; nlinarith
        exact hj1.trans (joinBase1 (m : ℝ) hmn)

/-- For `n ≥ 1`, removing `spinePt n` leaves exactly `n + 2` connected components. -/
private theorem card_connectedComponents_compl (n : ℕ) (hn : 1 ≤ n) :
    Nonempty (ConnectedComponents {p : Sp // p ≠ spinePt n} ≃ Fin (n + 2)) :=
  ⟨{ toFun := Quotient.lift (combPiece n hn) (fun x y hxy ↦ by
      have hconn : IsPreconnected (combPiece n hn '' connectedComponent x) :=
        isPreconnected_connectedComponent.image (combPiece n hn)
          (combPiece_continuous n hn).continuousOn
      have hmemy : y ∈ connectedComponent x := by
        have : connectedComponent x = connectedComponent y := hxy
        rw [this]; exact mem_connectedComponent
      exact (TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := Fin (n + 2))
        (combPiece n hn '' connectedComponent x) (subset_univ _) hconn)
        ⟨x, mem_connectedComponent, rfl⟩ ⟨y, hmemy, rfl⟩)
     invFun := fun i ↦ ConnectedComponents.mk (combRep n hn i)
     left_inv := fun c ↦ by
       induction c using Quotient.inductionOn with
       | h p =>
         change ConnectedComponents.mk (combRep n hn (combPiece n hn p)) = ConnectedComponents.mk p
         apply ConnectedComponents.coe_eq_coe.2
         obtain ⟨γ⟩ := (combJoined_rep n hn p).symm
         have hmem : p ∈ connectedComponent (combRep n hn (combPiece n hn p)) :=
           (isPreconnected_range γ.continuous).subset_connectedComponent
             ⟨0, γ.source⟩ ⟨1, γ.target⟩
         exact connectedComponent_eq hmem
     right_inv := fun i ↦ combPiece_combRep n hn i }⟩

/-- `RationalSlopeComb.Sp` has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Sp := by
  intro ⟨hfin⟩
  have hdiff : ∀ m n : ℕ, 1 ≤ m → 1 ≤ n →
      (∃ h : Sp ≃ₜ Sp, h (spinePt m) = spinePt n) → m = n := by
    rintro m n hm hn ⟨h, hmn⟩
    let e : {p : Sp // p ≠ spinePt m} ≃ₜ {p : Sp // p ≠ spinePt n} :=
      { toFun := fun p ↦ ⟨h p.val, fun heq ↦ p.property (h.injective (heq.trans hmn.symm))⟩
        invFun := fun p ↦ ⟨h.symm p.val, fun heq ↦ p.property (by
          have h1 : p.val = h (h.symm p.val) := (h.apply_symm_apply p.val).symm
          rw [heq, hmn] at h1; exact h1)⟩
        left_inv := fun p ↦ Subtype.ext (h.symm_apply_apply p.val)
        right_inv := fun p ↦ Subtype.ext (h.apply_symm_apply p.val)
        continuous_toFun := (h.continuous.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := (h.symm.continuous.comp continuous_subtypeVal).subtype_mk _ }
    let ce : ConnectedComponents {p : Sp // p ≠ spinePt m} ≃
        ConnectedComponents {p : Sp // p ≠ spinePt n} :=
      { toFun := Quotient.lift (fun x ↦ ConnectedComponents.mk (e x)) (fun x y hxy ↦ by
          change connectedComponent x = connectedComponent y at hxy
          apply ConnectedComponents.coe_eq_coe.2
          have hy : y ∈ connectedComponent x := hxy ▸ mem_connectedComponent
          exact (connectedComponent_eq (e.continuous.mapsTo_connectedComponent x hy)))
        invFun := Quotient.lift (fun x ↦ ConnectedComponents.mk (e.symm x)) (fun x y hxy ↦ by
          change connectedComponent x = connectedComponent y at hxy
          apply ConnectedComponents.coe_eq_coe.2
          have hy : y ∈ connectedComponent x := hxy ▸ mem_connectedComponent
          exact (connectedComponent_eq (e.symm.continuous.mapsTo_connectedComponent x hy)))
        left_inv := fun c ↦ by
          induction c using Quotient.inductionOn with
          | h x =>
            change ConnectedComponents.mk (e.symm (e x)) = ConnectedComponents.mk x
            simp only [ne_eq, Homeomorph.symm_apply_apply]
        right_inv := fun c ↦ by
          induction c using Quotient.inductionOn with
          | h x =>
            change ConnectedComponents.mk (e (e.symm x)) = ConnectedComponents.mk x
            simp only [ne_eq, Homeomorph.apply_symm_apply] }
    obtain ⟨em⟩ := card_connectedComponents_compl m hm
    obtain ⟨en⟩ := card_connectedComponents_compl n hn
    have hcard := Fintype.card_congr ((em.symm.trans ce).trans en)
    simp only [Fintype.card_fin] at hcard
    omega
  have hinj : Injective (fun n : ℕ ↦ Quotient.mk (homeoOrbitSetoid Sp) (spinePt (n + 1))) := by
    intro a b hab
    have h1 := hdiff (a + 1) (b + 1) (by omega) (by omega) (Quotient.exact hab)
    omega
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ) (Finite.of_injective _ hinj)

end RationalSlopeComb

/-! ### 5. `RealCoLine`: the real affine plane `ℝ × ℝ` with the co-line topology -/

namespace RealCoLine

/-- Underlying real affine plane `ℝ × ℝ`. -/
abbrev Plane : Type := ℝ × ℝ

/-- The affine line spanned by `a` and `b` in `ℝ × ℝ`. -/
def spanLine (a b : Plane) : Set Plane := line[ℝ, a, b]

/-- Predicate for affine lines (including points) in `ℝ × ℝ`. -/
def IsLine (L : Set Plane) : Prop := ∃ a b, L = spanLine a b

/-- Subbasis of complements of affine lines in `ℝ × ℝ`. -/
def subbasis : Set (Set Plane) := {U | IsLine Uᶜ}

/-- The co-line topology on `ℝ × ℝ`. -/
local instance planeTopology : TopologicalSpace Plane := generateFrom subbasis

private theorem closed_line {L : Set Plane} (hL : IsLine L) : IsClosed L :=
  isOpen_compl_iff.1 (GenerateOpen.basic _ (show IsLine Lᶜᶜ by simpa only [compl_compl] using hL))

private theorem finite_lines_at {U : Set Plane} (hU : IsOpen U) {p : Plane} (hp : p ∈ U) :
    ∃ F : Set (Set Plane), F.Finite ∧ (∀ L ∈ F, IsLine L ∧ p ∉ L) ∧ Uᶜ ⊆ ⋃₀ F := by
  have hb := isTopologicalBasis_of_subbasis (t := planeTopology) (s := subbasis) rfl
  obtain ⟨_, ⟨G, ⟨hG, hsub⟩, rfl⟩, hpG, hGU⟩ := hb.isOpen_iff.1 hU p hp
  refine ⟨compl '' G, hG.image _, ?_, ?_⟩
  · rintro _ ⟨S, hS, rfl⟩
    exact ⟨hsub hS, fun hn ↦ hn (mem_sInter.1 hpG _ hS)⟩
  · simpa only [compl_sInter, sUnion_image] using compl_subset_compl.mpr hGU

private theorem finite_inter_lines {L M : Set Plane} (hL : IsLine L) (hM : IsLine M)
    (hne : L ≠ M) : (L ∩ M).Finite := by
  obtain ⟨a, b, rfl⟩ := hL
  obtain ⟨c, d, rfl⟩ := hM
  apply Set.Subsingleton.finite
  intro x hx y hy
  by_contra hxy
  apply hne
  have h₁ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.1 hy.1 hxy
  have h₂ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.2 hy.2 hxy
  exact congrArg SetLike.coe (h₁.symm.trans h₂)

private theorem finite_line_sdiff {L U : Set Plane} (hL : IsLine L) (hU : IsOpen U)
    {p : Plane} (hpL : p ∈ L) (hpU : p ∈ U) : (L \ U).Finite := by
  obtain ⟨F, hF, hLines, hCov⟩ := finite_lines_at hU hpU
  have hf := hF.biUnion (t := fun M ↦ L ∩ M) fun M hM ↦
    finite_inter_lines hL (hLines M hM).1 (fun h ↦ (hLines M hM).2 (h ▸ hpL))
  apply hf.subset
  intro q hq
  obtain ⟨M, hM, hqM⟩ := mem_sUnion.1 (hCov hq.2)
  exact mem_iUnion₂.2 ⟨M, hM, hq.1, hqM⟩

private theorem preimage_spanLine (e : Plane ≃ᵃ[ℝ] Plane) (a b : Plane) :
    e ⁻¹' spanLine a b = spanLine (e.symm a) (e.symm b) := by
  change ((line[ℝ, a, b]).comap (e : Plane →ᵃ[ℝ] Plane) : Set Plane) = _
  rw [AffineSubspace.comap_span]
  simp only [← e.image_symm, image_insert_eq, image_singleton, spanLine]

private theorem continuous_affine (e : Plane ≃ᵃ[ℝ] Plane) : Continuous e := by
  apply continuous_generateFrom_iff.2
  intro U hU
  obtain ⟨a, b, hab⟩ := hU
  apply GenerateOpen.basic
  change IsLine (e ⁻¹' U)ᶜ
  rw [← preimage_compl, hab, preimage_spanLine]
  exact ⟨_, _, rfl⟩

private def affineHomeo (e : Plane ≃ᵃ[ℝ] Plane) : Plane ≃ₜ Plane where
  toEquiv := e.toEquiv
  continuous_toFun := continuous_affine e
  continuous_invFun := continuous_affine e.symm

private theorem double_transitive : StronglyTwoHomogeneousSpace Plane where
  out a b c d hab hcd := by
    let u := LinearEquiv.toSpanNonzeroSingleton ℝ Plane (b - a) (sub_ne_zero.mpr hab.symm)
    let v := LinearEquiv.toSpanNonzeroSingleton ℝ Plane (d - c) (sub_ne_zero.mpr hcd.symm)
    obtain ⟨g, hg⟩ := Submodule.exists_linearEquiv_restrict_eq (u.symm.trans v)
    have hdiff : g (b - a) = d - c := by
      have h := hg (u 1)
      rw [LinearEquiv.trans_apply, u.symm_apply_apply] at h
      simpa [u, v] using h.symm
    refine ⟨affineHomeo (AffineEquiv.ofLinearEquiv g a c), ?_, ?_⟩
    · change g (a - a) + c = c
      simp only [sub_self, map_zero, zero_add]
    · change g (b - a) + c = d
      rw [hdiff, sub_add_cancel]

private theorem image_line_subset (e : Plane ≃ₜ Plane) {L : Set Plane} (hL : IsLine L)
    (hinf : L.Infinite) {p : Plane} (hp : p ∉ L) :
    ∃ M, IsLine M ∧ e '' L ⊆ M := by
  have hOpen := (e.isClosedMap L (closed_line hL)).isOpen_compl
  have hp' : e p ∈ (e '' L)ᶜ := fun ⟨_, hx, he⟩ ↦ hp (e.injective he ▸ hx)
  obtain ⟨F, hF, hLines, hCov⟩ := finite_lines_at hOpen hp'
  by_contra! hn
  have hfinite (M) (hM : M ∈ F) : (L ∩ e ⁻¹' M).Finite := by
    obtain ⟨_, ⟨q, hq, rfl⟩, hqM⟩ := not_subset.1 (hn M (hLines M hM).1)
    have hClosed := (closed_line (hLines M hM).1).preimage e.continuous
    simpa only [_root_.sdiff_compl] using finite_line_sdiff hL hClosed.isOpen_compl hq hqM
  apply hinf
  apply (hF.biUnion hfinite).subset
  intro x hx
  obtain ⟨M, hM, hxe⟩ := mem_sUnion.1 (hCov (not_not_intro (mem_image_of_mem e hx)))
  exact mem_iUnion₂.2 ⟨M, hM, hx, hxe⟩

private def horizontal : Set Plane := range fun t : ℝ ↦ (t, 0)
private def vertical : Set Plane := range fun t : ℝ ↦ (0, t)

private theorem horizontal_line : horizontal = spanLine 0 (1, 0) := by
  ext p
  change p ∈ range _ ↔ p ∈ line[ℝ, (0 : Plane), (1, 0)]
  rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
  simp only [mem_range, AffineMap.lineMap_apply_module', sub_zero, Prod.smul_mk, smul_eq_mul,
      mul_one, mul_zero, add_zero]

private theorem vertical_line : vertical = spanLine 0 (0, 1) := by
  ext p
  change p ∈ range _ ↔ p ∈ line[ℝ, (0 : Plane), (0, 1)]
  rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
  simp only [mem_range, AffineMap.lineMap_apply_module', sub_zero, Prod.smul_mk, smul_eq_mul,
      mul_zero, mul_one, add_zero]

private instance : T1Space Plane where
  t1 p := closed_line ⟨p, p, by simp [spanLine]⟩

private theorem not_stronglyLocallyHomogeneous : ¬StronglyLocallyHomogeneousSpace Plane := by
  intro h
  let a : Plane := (1, 0)
  let b : Plane := (2, 0)
  have hL : IsLine horizontal := ⟨_, _, horizontal_line⟩
  have hM : IsLine vertical := ⟨_, _, vertical_line⟩
  have hLinf : horizontal.Infinite := infinite_range_of_injective
    (fun _ _ h ↦ congrArg Prod.fst h)
  have hMinf : vertical.Infinite := infinite_range_of_injective
    (fun _ _ h ↦ congrArg Prod.snd h)
  have hpL : (0 : Plane) ∈ horizontal := ⟨0, rfl⟩
  have hpM : (0 : Plane) ∈ vertical := ⟨0, rfl⟩
  have hOut : ((0, 1) : Plane) ∉ horizontal := by
    rintro ⟨t, ht⟩
    norm_num at ht
  have hne : vertical ≠ horizontal :=
    fun he ↦ hOut (he ▸ mem_range_self (f := fun t : ℝ ↦ (0, t)) 1)
  let W : Set Plane := ({a, b} : Set Plane)ᶜ
  have hW : IsOpen W := ((finite_singleton b).insert a).isClosed.isOpen_compl
  have hpW : (0 : Plane) ∈ W := by norm_num [W, a, b, Prod.ext_iff]
  obtain ⟨U, hU, hpU, hUW, hmove⟩ := h.out 0 W hW hpW
  have hExc := (finite_line_sdiff hM hU hpM hpU).union (finite_inter_lines hM hL hne)
  obtain ⟨q, hqM, hq⟩ := hMinf.exists_notMem_finite hExc
  have hqU : q ∈ U := by_contra fun hn ↦ hq (.inl ⟨hqM, hn⟩)
  obtain ⟨e, hmove₀, hfix⟩ := hmove 0 hpU q hqU
  have ha : e a = a := hfix a fun ha ↦ hUW ha (by simp)
  have hb : e b = b := hfix b fun hb ↦ hUW hb (by simp)
  obtain ⟨_, ⟨c, d, rfl⟩, hImage⟩ := image_line_subset e hL hLinf hOut
  have haL : a ∈ horizontal := ⟨1, rfl⟩
  have hbL : b ∈ horizontal := ⟨2, rfl⟩
  have hab : a ≠ b := by norm_num [a, b]
  have habL : line[ℝ, a, b] = line[ℝ, (0 : Plane), (1, 0)] :=
    affineSpan_pair_eq_of_mem_of_mem_of_ne
      (show a ∈ spanLine 0 (1, 0) from horizontal_line ▸ haL)
      (show b ∈ spanLine 0 (1, 0) from horizontal_line ▸ hbL) hab
  have habI : line[ℝ, a, b] = line[ℝ, c, d] :=
    affineSpan_pair_eq_of_mem_of_mem_of_ne (hImage ⟨a, haL, ha⟩) (hImage ⟨b, hbL, hb⟩) hab
  have heq : horizontal = spanLine c d :=
    horizontal_line.trans (congrArg SetLike.coe (habL.symm.trans habI))
  exact hq (.inr ⟨hqM, heq.symm ▸ hImage ⟨0, hpL, hmove₀⟩⟩)

/-- Wrapper carrying the co-line topology on `ℝ × ℝ`. -/
structure Sp where
  /-- Underlying point of `ℝ × ℝ`. -/
  val : ℝ × ℝ

instance : TopologicalSpace Sp :=
  TopologicalSpace.induced Sp.val planeTopology

private def equivPlane : Sp ≃ₜ Plane where
  toFun := Sp.val
  invFun := Sp.mk
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr continuous_id

/-- `RealCoLine.Sp` is `T₁`. -/
instance instT1Space : T1Space Sp :=
  (TopologyByExample.Homeomorph.t1Space_iff equivPlane).2 inferInstance

/-- `RealCoLine.Sp` is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace Sp :=
  have := double_transitive
  (TopologyByExample.Homeomorph.stronglyTwoHomogeneousSpace_iff equivPlane).2 inferInstance

/-- `RealCoLine.Sp` is not strongly locally homogeneous. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace Sp := fun h ↦
  not_stronglyLocallyHomogeneous
    ((TopologyByExample.Homeomorph.stronglyLocallyHomogeneousSpace_iff equivPlane).1 h)

/-- Horizontal translation by `(t, 0)` on `RealCoLine.Sp`. -/
private def translateSp (t : ℝ) : Sp ≃ₜ Sp :=
  (equivPlane.trans (affineHomeo (AffineEquiv.constVAdd ℝ Plane (t, 0)))).trans equivPlane.symm

/-- `RealCoLine.Sp` has an uncountable homeomorphism group. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup Sp := by
  intro ⟨hc⟩
  have hinj : Injective translateSp := fun s t hst ↦ by
    have h1 := congrArg (fun f : Sp ≃ₜ Sp ↦ (f ⟨(0, 0)⟩).val.1) hst
    change s + 0 = t + 0 at h1
    linarith
  exact not_countable hinj.countable

/-- `RealCoLine.Sp` does not have a torsion homeomorphism group. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup Sp := by
  intro htor
  obtain ⟨n, hn, hiter⟩ := htor.out (translateSp 1)
  have hstep : ∀ k : ℕ, ((translateSp 1 : Sp → Sp)^[k] ⟨(0, 0)⟩).val.1 = (k : ℝ) := by
    intro k
    induction k with
    | zero => simp only [iterate_zero, id_eq, CharP.cast_eq_zero]
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      have : ((translateSp 1 : Sp → Sp) ((translateSp 1 : Sp → Sp)^[k] ⟨(0, 0)⟩)).val.1 =
          1 + ((translateSp 1 : Sp → Sp)^[k] ⟨(0, 0)⟩).val.1 := rfl
      rw [this, ih]; push_cast; ring
  have h1 := congrArg (fun x : Sp ↦ x.val.1) (congrFun hiter ⟨(0, 0)⟩)
  rw [hstep n] at h1
  have hn0 : (n : ℝ) = 0 := h1
  exact hn.ne' (by exact_mod_cast hn0)

end RealCoLine

end TopologyByExample.OpenProblems.Solutions.Sweep30DConstructions

end
end _Consolidated_003

-- Source: Sweep30DHomeo.lean
section _Consolidated_004

/-!
# Shared lemmas and small witness profiles for homeomorphism-group frontier rows

General transfer lemmas and witness profiles used across several homeomorphism-group Open Row
Frontier solutions in the SWEEP30 worker-D batch:

* Compact-open group reflection onto summands (`compactOpenHomeoGroup_sum_left`,
  `compactOpenHomeoGroup_sum_right`, `not_compactOpenHomeoGroup_sum_left`,
  `not_compactOpenHomeoGroup_sum_right`), sum non-connectedness (`not_preconnectedSpace_sum`),
  and upper-topology connectedness (`withUpper_preconnectedSpace`). These duplicate lemmas
  from pull request #358 (same contributor).
* Birkhoff-Kakutani obstruction
  (`not_admitsTopologicalGroupStructure_of_firstCountable_not_metrizable`),
  self-sum bihomogeneity (`bihomogeneous_sum_self`), non-2-homogeneity of sums with a connected
  nontrivial summand (`not_s2h_sum_of_connected_nontrivial`), and strong 2-homogeneity of
  zero-dimensional Hausdorff homogeneous spaces
  (`stronglyTwoHomogeneousSpace_of_zeroDimensional_homogeneous`).
* Reusable witness profiles:
  - `RealRat`: `ℝ × ℚ` (topological group, non-compact, not SLH).
  - `CofinitePair`: `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` (bihomogeneous, not s2h, not T₂).
  - `CofiniteExt`: one-point cofinite extension of `RigidDendrite` (rigid, T₁, not T₂).
  - `DendriteCircle`: `RigidDendrite ⊕ Circle` (compact T₂, uncountable Homeo, infinite orbits).
  - `RP2`: `RealProjectivePlane` (s2h, HFPP, uncountable non-abelian Homeo) and
    `RealProjectivePlane × ℕ` (bihomogeneous, metrizable, non-compact, not a topological group).

All arguments are short arguments; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

open TopologyByExample TopologyByExample.HomeoGroups

universe u v

/-! ### General helpers -/

section Helpers

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private theorem sumMapLeft_trans (f g : X ≃ₜ X) :
    sumMapLeft (Y := Y) (f.trans g) = (sumMapLeft (Y := Y) f).trans (sumMapLeft g) := by
  ext z; cases z <;> rfl

private theorem sumMapLeft_symm (f : X ≃ₜ X) :
    sumMapLeft (Y := Y) f.symm = (sumMapLeft (Y := Y) f).symm := by
  ext z; cases z <;> rfl

/-- If `Homeo(X ⊕ Y)` is a topological group in the compact-open topology, so is `Homeo(X)`.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem compactOpenHomeoGroup_sum_left [hco : CompactOpenHomeoGroup (X ⊕ Y)] :
    CompactOpenHomeoGroup X := by
  let tX : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let tXY : TopologicalSpace ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := compactOpenHomeoTopology (X ⊕ Y)
  have hcomp : Continuous (fun p : ((X ⊕ Y) ≃ₜ (X ⊕ Y)) × ((X ⊕ Y) ≃ₜ (X ⊕ Y)) ↦
      p.1.trans p.2) := hco.continuous_comp
  have hsymm : Continuous (fun f : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ f.symm) := hco.continuous_symm
  have hι : Continuous (sumMapLeft (X := X) (Y := Y)) := by
    refine continuous_induced_rng.2 (ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_)
    have hK₁ : IsCompact (Sum.inl ⁻¹' K : Set X) := IsClosedEmbedding.inl.isCompact_preimage hK
    have heq : {f : X ≃ₜ X | MapsTo ((sumMapLeft (Y := Y) f).toContinuousMap) K U} =
        {f : X ≃ₜ X | MapsTo f.toContinuousMap (Sum.inl ⁻¹' K) (Sum.inl ⁻¹' U)} ∩
          {_f | MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)} := by
      ext f
      simp only [mem_ofPred_eq, mem_inter_iff, MapsTo, mem_preimage,
        Homeomorph.coe_toContinuousMap, id]
      constructor
      · intro h
        exact ⟨fun x hx ↦ h hx, fun y hy ↦ h hy⟩
      · rintro ⟨h₁, h₂⟩ (x | y) hz
        · exact h₁ hz
        · exact h₂ hz
    change IsOpen {f : X ≃ₜ X | MapsTo ((sumMapLeft (Y := Y) f).toContinuousMap) K U}
    rw [heq]
    refine IsOpen.inter ((ContinuousMap.isOpen_setOfPred_mapsTo hK₁
      (hU.preimage continuous_inl)).preimage continuous_induced_dom) ?_
    by_cases h : MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)
    · simp only [h, ofPred_true, isOpen_univ]
    · simp only [h, ofPred_false, isOpen_empty]
  let inl' : C(X, X ⊕ Y) := ⟨Sum.inl, continuous_inl⟩
  let A : (X ≃ₜ X) → C(X, X ⊕ Y) := fun f ↦ inl'.comp f.toContinuousMap
  have hA : IsInducing A :=
    (ContinuousMap.isInducing_postcomp inl' IsEmbedding.inl.isInducing).comp
      (IsInducing.induced _)
  let P : C(X ⊕ Y, X ⊕ Y) → C(X, X ⊕ Y) := fun G ↦ G.comp inl'
  have hP : Continuous P := ContinuousMap.continuous_precomp _
  have hAι : ∀ f : X ≃ₜ X, A f = P (sumMapLeft (Y := Y) f).toContinuousMap := fun f ↦ by
    ext x; rfl
  refine ⟨?_, ?_⟩
  · change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2)
    rw [hA.continuous_iff]
    have : (A ∘ fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
        fun p ↦ P ((sumMapLeft (Y := Y) p.1).trans (sumMapLeft p.2)).toContinuousMap := by
      funext p
      simp only [comp_apply, hAι, sumMapLeft_trans]
    rw [this]
    exact hP.comp (continuous_induced_dom.comp
      (hcomp.comp ((hι.comp continuous_fst).prodMk (hι.comp continuous_snd))))
  · change Continuous (fun f : X ≃ₜ X ↦ f.symm)
    rw [hA.continuous_iff]
    have : (A ∘ fun f : X ≃ₜ X ↦ f.symm) =
        fun f ↦ P (sumMapLeft (Y := Y) f).symm.toContinuousMap := by
      funext f
      simp only [comp_apply, hAι, sumMapLeft_symm]
    rw [this]
    exact hP.comp (continuous_induced_dom.comp (hsymm.comp hι))

/-- If `Homeo(X ⊕ Y)` is a topological group in the compact-open topology, so is `Homeo(Y)`.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem compactOpenHomeoGroup_sum_right [CompactOpenHomeoGroup (X ⊕ Y)] :
    CompactOpenHomeoGroup Y := by
  have : CompactOpenHomeoGroup (Y ⊕ X) :=
    TopologyByExample.Homeomorph.compactOpenHomeoGroup_of_homeomorph (Homeomorph.sumComm X Y)
  exact compactOpenHomeoGroup_sum_left (X := Y) (Y := X)

/-- A sum whose left summand fails `CompactOpenHomeoGroup` also fails it.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_compactOpenHomeoGroup_sum_left (h : ¬CompactOpenHomeoGroup X) :
    ¬CompactOpenHomeoGroup (X ⊕ Y) := fun _ ↦ h (compactOpenHomeoGroup_sum_left (Y := Y))

/-- A sum whose right summand fails `CompactOpenHomeoGroup` also fails it.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_compactOpenHomeoGroup_sum_right (h : ¬CompactOpenHomeoGroup Y) :
    ¬CompactOpenHomeoGroup (X ⊕ Y) := fun _ ↦ h (compactOpenHomeoGroup_sum_right (X := X))

/-- A sum of two nonempty spaces is not connected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_preconnectedSpace_sum [Nonempty X] [Nonempty Y] : ¬PreconnectedSpace (X ⊕ Y) := by
  intro h
  rcases isClopen_iff.1 (isClopen_range_inl (X := X) (Y := Y)) with h₁ | h₁
  · obtain ⟨x⟩ := ‹Nonempty X›
    exact (h₁ ▸ mem_range_self x : Sum.inl x ∈ (∅ : Set (X ⊕ Y)))
  · obtain ⟨y⟩ := ‹Nonempty Y›
    have : Sum.inr y ∈ range (Sum.inl : X → X ⊕ Y) := h₁ ▸ mem_univ _
    obtain ⟨x, hx⟩ := this
    exact Sum.inl_ne_inr hx

/-- Upper topologies on linear orders are connected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem withUpper_preconnectedSpace {α : Type u} [LinearOrder α] :
    PreconnectedSpace (WithUpper α) :=
  (preconnectedSpace_iff_clopen (α := WithUpper α)).2 fun U hU ↦ by
    by_cases hU' : U.Nonempty
    · right
      by_contra hne
      have hUc : Uᶜ.Nonempty := Set.nonempty_compl.2 hne
      obtain ⟨x, hxU, hxUc⟩ :=
        Topology.IsUpper.inter_nonempty_of_isOpen hU.isOpen hU.isClosed.isOpen_compl hU' hUc
      exact hxUc hxU
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hU')

/-- If the left summand is not `T₂`, neither is the sum. -/
theorem not_t2Space_sum_left (h : ¬T2Space X) : ¬T2Space (X ⊕ Y) := fun _ ↦
  h (IsEmbedding.inl (X := X) (Y := Y)).t2Space

/-- If the left summand is not `T₂`, the sum is not metrizable. -/
theorem not_metrizableSpace_sum_left (h : ¬T2Space X) : ¬MetrizableSpace (X ⊕ Y) := fun _ ↦
  not_t2Space_sum_left (Y := Y) h inferInstance

/-- A space that is not first-countable is not metrizable. -/
theorem not_metrizableSpace_of_not_firstCountable (h : ¬FirstCountableTopology X) :
    ¬MetrizableSpace X := fun _ ↦ h inferInstance

/-- Birkhoff-Kakutani obstruction: a first-countable `T₂` non-metrizable space does not admit a
topological group structure. -/
theorem not_admitsTopologicalGroupStructure_of_firstCountable_not_metrizable
    [FirstCountableTopology X] [T2Space X] (hnm : ¬MetrizableSpace X) :
    ¬AdmitsTopologicalGroupStructure X := by
  rintro ⟨hgrp, htg⟩
  let _ : Group X := hgrp
  have _ : IsTopologicalGroup X := htg
  let _ : UniformSpace X := IsTopologicalGroup.rightUniformSpace X
  have _ : (uniformity X).IsCountablyGenerated := Filter.comap.isCountablyGenerated _ _
  exact hnm UniformSpace.metrizableSpace

/-- The disjoint sum `X ⊕ X` of a bihomogeneous space with itself is bihomogeneous. -/
theorem bihomogeneous_sum_self [BihomogeneousSpace X] : BihomogeneousSpace (X ⊕ X) := by
  refine ⟨fun x y ↦ ?_⟩
  rcases x with a | a <;> rcases y with b | b
  · obtain ⟨h, hab, hba⟩ := BihomogeneousSpace.out a b
    exact ⟨sumMapLeft h, by simp only [sumMapLeft_inl, hab], by simp only [sumMapLeft_inl, hba]⟩
  · obtain ⟨h, hab, hba⟩ := BihomogeneousSpace.out a b
    refine ⟨(h.sumCongr h).trans (Homeomorph.sumComm X X), ?_, ?_⟩
    · change Sum.inr (h a) = Sum.inr b; rw [hab]
    · change Sum.inl (h b) = Sum.inl a; rw [hba]
  · obtain ⟨h, hab, hba⟩ := BihomogeneousSpace.out a b
    refine ⟨(h.sumCongr h).trans (Homeomorph.sumComm X X), ?_, ?_⟩
    · change Sum.inl (h a) = Sum.inl b; rw [hab]
    · change Sum.inr (h b) = Sum.inr a; rw [hba]
  · obtain ⟨h, hab, hba⟩ := BihomogeneousSpace.out a b
    exact ⟨sumMapRight h, by simp only [sumMapRight_inr, hab], by simp only [sumMapRight_inr, hba]⟩

/-- If `X` is connected and nontrivial and `Y` is nonempty, then `X ⊕ Y` is not strongly
2-homogeneous: two distinct points in `X` lie in the same connected component, while a point of
`X` and a point of `Y` do not. -/
theorem not_s2h_sum_of_connected_nontrivial [PreconnectedSpace X] [Nontrivial X] [Nonempty Y] :
    ¬StronglyTwoHomogeneousSpace (X ⊕ Y) := by
  intro hs2h
  obtain ⟨x₁, x₂, hne⟩ := exists_pair_ne X
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  obtain ⟨h, h1, h2⟩ := hs2h.out (Sum.inl x₁) (Sum.inl x₂) (Sum.inl x₁) (Sum.inr y₀)
    (fun heq ↦ hne (Sum.inl_injective heq)) Sum.inl_ne_inr
  have hconn : IsPreconnected (h '' range (Sum.inl : X → X ⊕ Y)) := by
    rw [← image_univ]
    exact (isPreconnected_univ.image Sum.inl continuous_inl.continuousOn).image h
      h.continuous.continuousOn
  have hclop : IsClopen (range (Sum.inl : X → X ⊕ Y)) := isClopen_range_inl
  have hmem1 : Sum.inl x₁ ∈ h '' range (Sum.inl : X → X ⊕ Y) :=
    ⟨Sum.inl x₁, mem_range_self x₁, h1⟩
  have hmem2 : Sum.inr y₀ ∈ h '' range (Sum.inl : X → X ⊕ Y) :=
    ⟨Sum.inl x₂, mem_range_self x₂, h2⟩
  have hsub : h '' range (Sum.inl : X → X ⊕ Y) ⊆ range (Sum.inl : X → X ⊕ Y) := by
    have hdisj := hconn _ _ hclop.isOpen hclop.isClosed.isOpen_compl
      (fun z _ ↦ em (z ∈ range Sum.inl))
    by_contra hns
    rw [not_subset] at hns
    obtain ⟨w, hw1, hw2⟩ := hns
    obtain ⟨z, _, hz2, hz3⟩ := hdisj ⟨Sum.inl x₁, hmem1, mem_range_self x₁⟩ ⟨w, hw1, hw2⟩
    exact hz3 hz2
  obtain ⟨z, hz⟩ := hsub hmem2
  exact Sum.inl_ne_inr hz

/-- A Hausdorff zero-dimensional homogeneous space is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace_of_zeroDimensional_homogeneous [T2Space X]
    [ZeroDimensionalSpace X] (htrans : ∀ a b : X, ∃ τ : X ≃ₜ X, τ a = b) :
    StronglyTwoHomogeneousSpace X := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨g, hg⟩ := htrans x₁ y₁
  have hgx₂ : g x₂ ≠ y₁ := fun heq ↦ hx (g.injective (hg.trans heq.symm))
  have hW : IsOpen ({y₁}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  by_cases hgy : g x₂ = y₂
  · exact ⟨g, hg, hgy⟩
  obtain ⟨τ, hτ⟩ := htrans (g x₂) y₂
  obtain ⟨P, Q, hP, hQ, haP, hbQ, hPQ⟩ := t2_separation hgy
  have hN : IsOpen (P ∩ {y₁}ᶜ ∩ τ ⁻¹' ({y₁}ᶜ ∩ Q)) :=
    (hP.inter hW).inter ((hW.inter hQ).preimage τ.continuous)
  obtain ⟨A, hA, haA, hAN⟩ :=
    exists_isClopen_mem_of_isOpen hN ⟨⟨haP, hgx₂⟩, by simpa [hτ] using ⟨hy.symm, hbQ⟩⟩
  have hAP : ∀ z ∈ A, z ∈ P := fun z hz ↦ (hAN hz).1.1
  have hAW : ∀ z ∈ A, z ∈ ({y₁}ᶜ : Set X) := fun z hz ↦ (hAN hz).1.2
  have hτW : ∀ z ∈ A, τ z ∈ ({y₁}ᶜ : Set X) ∧ τ z ∈ Q := fun z hz ↦ (hAN hz).2
  have hdisj : ∀ z ∈ A, τ z ∉ A := fun z hz hz' ↦
    hPQ.ne_of_mem (hAP _ hz') (hτW z hz).2 rfl
  let f := ClopenTranslationSwap.clopenSwap τ A hA hdisj
  refine ⟨g.trans f, ?_, ?_⟩
  · have hyA : y₁ ∉ A := fun h ↦ hAW y₁ h rfl
    have hyA' : τ.symm y₁ ∉ A := fun h ↦ (hτW _ h).1 (by simp)
    rw [Homeomorph.trans_apply, hg]
    exact ClopenTranslationSwap.clopenSwap_apply_of_not_mem τ A hA hdisj hyA hyA'
  · rw [Homeomorph.trans_apply,
      ClopenTranslationSwap.clopenSwap_apply_of_mem τ A hA hdisj haA, hτ]

end Helpers

/-! ### `ℝ × ℚ` (topological group, non-compact, not SLH) -/

namespace RealRat

/-- The additive topological group `ℝ × ℚ`. -/
abbrev Sp : Type := ℝ × ℚ

/-- `ℝ × ℚ` admits a topological group structure. -/
theorem admitsGroup : AdmitsTopologicalGroupStructure Sp := by
  let _ : Group Sp := inferInstanceAs (Group (Multiplicative (ℝ × ℚ)))
  refine ⟨inferInstance, ?_⟩
  exact
    { continuous_mul := continuous_add (M := ℝ × ℚ)
      continuous_inv := continuous_neg (G := ℝ × ℚ) }

/-- `ℝ × ℚ` is bihomogeneous via `z ↦ x + y - z`. -/
theorem bihomogeneous : BihomogeneousSpace Sp := by
  refine ⟨fun x y ↦ ?_⟩
  refine ⟨{
    toFun := fun z ↦ x + y - z
    invFun := fun z ↦ x + y - z
    left_inv := fun z ↦ by ext <;> dsimp <;> ring
    right_inv := fun z ↦ by ext <;> dsimp <;> ring
    continuous_toFun := continuous_const.sub continuous_id
    continuous_invFun := continuous_const.sub continuous_id }, ?_, ?_⟩
  · ext <;> dsimp <;> ring
  · ext <;> dsimp <;> ring

/-- `ℝ × ℚ` is not compact. -/
theorem not_compact : ¬CompactSpace Sp := by
  intro _
  have hcr : CompactSpace ℝ := by
    refine ⟨?_⟩
    have := isCompact_univ.image (continuous_fst : Continuous (Prod.fst : Sp → ℝ))
    rwa [image_univ, Prod.range_fst] at this
  exact not_compactSpace_of_noMaxOrder hcr

/-- `ℝ × ℚ` is not strongly locally homogeneous: any homeomorphism supported in `(-1, 1) × ℚ`
fixes `(2, 0)` and therefore preserves the connected component `ℝ × {0}` of `(0, 0)`. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace Sp := by
  intro hslh
  let W : Set Sp := Ioo (-1 : ℝ) 1 ×ˢ univ
  have hWo : IsOpen W := isOpen_Ioo.prod isOpen_univ
  have h0W : ((0 : ℝ), (0 : ℚ)) ∈ W := ⟨⟨by norm_num, by norm_num⟩, trivial⟩
  obtain ⟨U, hUo, h0U, hUW, hU⟩ := hslh.out (0, 0) W hWo h0W
  rw [isOpen_prod_iff] at hUo
  obtain ⟨u, v, _, hvo, h0u, h0v, huv⟩ := hUo 0 0 h0U
  obtain ⟨ε, hε, hεv⟩ := Metric.isOpen_iff.1 hvo 0 h0v
  obtain ⟨q, hq0, hqε⟩ := exists_rat_btwn hε
  have hq_mem : q ∈ v := hεv (by
    rw [Metric.mem_ball, Rat.dist_eq]
    simpa only [Rat.cast_zero, sub_zero, abs_of_pos hq0] using hqε)
  have hbU : ((0 : ℝ), q) ∈ U := huv ⟨h0u, hq_mem⟩
  obtain ⟨h, h0q, hfix⟩ := hU (0, 0) h0U (0, q) hbU
  have h2notW : ((2 : ℝ), (0 : ℚ)) ∉ W := fun hw ↦ by linarith [hw.1.2]
  have hfix2 : h (2, 0) = (2, 0) := hfix (2, 0) fun h2U ↦ h2notW (hUW h2U)
  let φ : ℝ → ℚ := fun r ↦ (h (r, 0)).2
  have hφ_cont : Continuous φ :=
    continuous_snd.comp (h.continuous.comp (continuous_id.prodMk continuous_const))
  have hconn : IsPreconnected (range φ) := by
    rw [← image_univ]
    exact isPreconnected_univ.image φ hφ_cont.continuousOn
  have hq_in : q ∈ range φ := ⟨0, by simp only [h0q, φ]⟩
  have h0_in : (0 : ℚ) ∈ range φ := ⟨2, by simp only [hfix2, φ]⟩
  have hq_eq : q = 0 :=
    (TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := ℚ) (range φ)
      (subset_univ _) hconn) hq_in h0_in
  exact (Rat.cast_pos.1 hq0).ne' (by simp only [hq_eq])

end RealRat

/-! ### `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` -/

namespace CofinitePair

/-- The disjoint sum of two copies of the cofinite topology on `ℕ`. -/
abbrev Sp : Type := CofiniteTopology ℕ ⊕ CofiniteTopology ℕ

instance : PreconnectedSpace (CofiniteTopology ℕ) :=
  (CofiniteTopology.connectedSpace (X := ℕ)).toPreconnectedSpace

instance : Nontrivial (CofiniteTopology ℕ) := (CofiniteTopology.of (X := ℕ)).symm.nontrivial

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` is bihomogeneous. -/
theorem bihomogeneous : BihomogeneousSpace Sp :=
  have : StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := cofiniteNat_stronglyTwoHomogeneous
  have : BihomogeneousSpace (CofiniteTopology ℕ) := stronglyTwoHomogeneous_bihomogeneous
  bihomogeneous_sum_self

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` is not strongly 2-homogeneous. -/
theorem not_s2h : ¬StronglyTwoHomogeneousSpace Sp := not_s2h_sum_of_connected_nontrivial

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := not_t2Space_sum_left CofiniteTopology.not_t2Space

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` does not admit a topological group structure. -/
theorem not_admitsGroup : ¬AdmitsTopologicalGroupStructure Sp := fun _ ↦
  not_t2 t0_admitsGroup_t2

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace Sp := not_preconnectedSpace_sum

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp :=
  not_metrizableSpace_sum_left CofiniteTopology.not_t2Space

end CofinitePair

/-! ### One-point cofinite extension of `RigidDendrite` -/

namespace CofiniteExt

/-- One-point cofinite extension `Option RigidDendrite`: open sets restrict to open sets on
`RigidDendrite`, and any open set containing `none` misses only finitely many points. -/
structure Sp where
  /-- Underlying element of `Option RigidDendrite`. -/
  val : Option RigidDendrite

/-- Inclusion of `RigidDendrite` into its one-point cofinite extension. -/
def emb : RigidDendrite → Sp := fun d ↦ ⟨some d⟩

private theorem emb_injective : Injective emb :=
  fun _ _ h ↦ Option.some_injective _ (congrArg Sp.val h)

instance : TopologicalSpace Sp where
  IsOpen U := IsOpen (emb ⁻¹' U) ∧ (Sp.mk none ∈ U → (emb ⁻¹' U)ᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp only [preimage_univ, compl_univ, finite_empty]⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    have heq : (emb ⁻¹' (U ∩ V))ᶜ = (emb ⁻¹' U)ᶜ ∪ (emb ⁻¹' V)ᶜ := by
      ext d; simp only [preimage_inter, compl_inf, mem_union, mem_compl_iff, mem_preimage]
    rw [heq]
    exact (hU.2 h.1).union (hV.2 h.2)
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hUF ↦ (hF U hUF).1
    · rintro ⟨U, hUF, hU⟩
      exact ((hF U hUF).2 hU).subset
        (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hUF)))

private theorem isOpen_sp_iff {U : Set Sp} :
    IsOpen U ↔ IsOpen (emb ⁻¹' U) ∧ (Sp.mk none ∈ U → (emb ⁻¹' U)ᶜ.Finite) := Iff.rfl

private theorem isOpenEmbedding_emb : IsOpenEmbedding emb where
  eq_induced := by
    ext U
    constructor
    · intro hU
      refine ⟨emb '' U, ?_, preimage_image_eq _ emb_injective⟩
      rw [isOpen_sp_iff]
      refine ⟨by rwa [preimage_image_eq _ emb_injective], fun h ↦ ?_⟩
      rcases h with ⟨d, _, hd⟩
      exact absurd (congrArg Sp.val hd) (by simp only [emb, reduceCtorEq, not_false_eq_true])
    · rintro ⟨V, hV, rfl⟩
      exact (isOpen_sp_iff.1 hV).1
  injective := emb_injective
  isOpen_range := by
    rw [isOpen_sp_iff]
    refine ⟨?_, fun h ↦ ?_⟩
    · have : emb ⁻¹' range emb = univ := by ext d; simp only [preimage_range, mem_univ]
      rw [this]; exact isOpen_univ
    · rcases h with ⟨d, hd⟩
      exact absurd (congrArg Sp.val hd) (by simp only [emb, reduceCtorEq, not_false_eq_true])

/-- `CofiniteExt.Sp` is `T₁`. -/
instance instT1Space : T1Space Sp where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_sp_iff]
    cases x with
    | mk o =>
      cases o with
      | none =>
        refine ⟨?_, fun h ↦ (h rfl).elim⟩
        have : emb ⁻¹' ({Sp.mk none}ᶜ : Set Sp) = univ := by
          ext d; simp only [preimage_compl, mem_compl_iff, mem_preimage, emb, mem_singleton_iff,
              Sp.mk.injEq, reduceCtorEq, not_false_eq_true, mem_univ]
        exact this ▸ isOpen_univ
      | some d =>
        have hpre : emb ⁻¹' ({Sp.mk (some d)}ᶜ : Set Sp) = {d}ᶜ := by
          ext y; simp only [preimage_compl, mem_compl_iff, mem_preimage, emb, mem_singleton_iff,
              Sp.mk.injEq, Option.some.injEq]
        refine ⟨hpre ▸ isClosed_singleton.isOpen_compl, fun _ ↦ ?_⟩
        rw [hpre, compl_compl]
        exact finite_singleton d

/-- Every nonempty open set in `RigidDendrite` is infinite (connected nontrivial `T₁` space). -/
private theorem rigidDendrite_infinite_of_isOpen {U : Set RigidDendrite} (hUo : IsOpen U)
    (hUne : U.Nonempty) : U.Infinite := by
  intro hfin
  obtain ⟨x, hx⟩ := hUne
  have hcl : IsClosed U := hfin.isClosed
  have hclop : IsClopen U := ⟨hcl, hUo⟩
  have : PreconnectedSpace RigidDendrite := RigidDendrite.connectedSpace.toPreconnectedSpace
  rcases isClopen_iff.1 hclop with he | hu
  · exact Set.notMem_empty x (he ▸ hx)
  · have hfinAll : Finite RigidDendrite := Set.finite_univ_iff.1 (hu ▸ hfin)
    have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
    obtain ⟨a, b, hab⟩ := exists_pair_ne RigidDendrite
    have : DiscreteTopology RigidDendrite := Finite.instDiscreteTopology
    have : IsClopen ({a} : Set RigidDendrite) := isClopen_discrete {a}
    rcases isClopen_iff.1 this with he' | hu'
    · exact Set.notMem_empty a (he' ▸ mem_singleton a)
    · exact hab.symm (mem_singleton_iff.1 (hu' ▸ mem_univ b))

/-- `none` cannot be separated from any `emb d` by disjoint open sets. -/
private theorem not_separated_none (d : RigidDendrite) (U V : Set Sp) (hUo : IsOpen U)
    (hVo : IsOpen V) (hnone : Sp.mk none ∈ U) (hd : emb d ∈ V) : (U ∩ V).Nonempty := by
  have hinf : (emb ⁻¹' V).Infinite :=
    rigidDendrite_infinite_of_isOpen (isOpen_sp_iff.1 hVo).1 ⟨d, hd⟩
  have hfin : (emb ⁻¹' U)ᶜ.Finite := (isOpen_sp_iff.1 hUo).2 hnone
  obtain ⟨y, hyV, hyU⟩ := (hinf.sdiff hfin).nonempty
  refine ⟨emb y, ?_, hyV⟩
  by_contra hnot
  exact hyU hnot

/-- `CofiniteExt.Sp` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := by
  intro _
  obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ :=
    t2_separation (show Sp.mk none ≠ emb RigidDendrite.root from fun h ↦ by
      exact absurd (congrArg Sp.val h) (by simp only [emb, reduceCtorEq, not_false_eq_true]))
  obtain ⟨z, hzU, hzV⟩ := not_separated_none RigidDendrite.root U V hUo hVo h1 h2
  exact Set.disjoint_left.1 hdisj hzU hzV

/-- `CofiniteExt.Sp` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp := fun _ ↦ not_t2 inferInstance

/-- `CofiniteExt.Sp` is rigid: every homeomorphism fixes `none` (the unique point inseparable
from every other point) and restricts to the identity on `RigidDendrite`. -/
theorem rigid : RigidSpace Sp := by
  refine ⟨fun h ↦ ?_⟩
  have hnone : h (Sp.mk none) = Sp.mk none := by
    by_contra hne
    rcases h_eq : h (Sp.mk none) with ⟨o⟩
    cases o with
    | none => exact hne h_eq
    | some d =>
      have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
      obtain ⟨d', hd'⟩ := exists_ne d
      obtain ⟨U, V, hUo, hVo, hdU, hd'V, hdisj⟩ := t2_separation hd'.symm
      have hU' : IsOpen (emb '' U) := isOpenEmbedding_emb.isOpenMap U hUo
      have hV' : IsOpen (emb '' V) := isOpenEmbedding_emb.isOpenMap V hVo
      have hmem1 : Sp.mk none ∈ h ⁻¹' (emb '' U) := by
        rw [mem_preimage, h_eq]; exact ⟨d, hdU, rfl⟩
      have hne_pre : h.symm (emb d') ≠ Sp.mk none := fun heq ↦ by
        have h1 : emb d' = h (Sp.mk none) := by rw [← heq, h.apply_symm_apply]
        rw [h_eq] at h1
        exact hd' (emb_injective h1)
      rcases hpre_eq : h.symm (emb d') with ⟨o'⟩
      cases o' with
      | none => exact hne_pre hpre_eq
      | some d₂ =>
        have hmem2 : emb d₂ ∈ h ⁻¹' (emb '' V) := by
          rw [mem_preimage]
          have : h (emb d₂) = emb d' := by
            have := congrArg h hpre_eq
            simpa only [emb, Homeomorph.apply_symm_apply] using this.symm
          rw [this]; exact ⟨d', hd'V, rfl⟩
        obtain ⟨z, hzU, hzV⟩ := not_separated_none d₂ (h ⁻¹' (emb '' U)) (h ⁻¹' (emb '' V))
          (hU'.preimage h.continuous) (hV'.preimage h.continuous) hmem1 hmem2
        rcases hzU with ⟨u, hu, hequ⟩
        rcases hzV with ⟨v, hv, heqv⟩
        have : u = v := emb_injective (hequ.trans heqv.symm)
        exact Set.disjoint_left.1 hdisj hu (this ▸ hv)
  have hnone_symm : h.symm (Sp.mk none) = Sp.mk none := h.symm_apply_eq.2 hnone.symm
  have himg : ∀ d : RigidDendrite, ∃ d' : RigidDendrite, h (emb d) = emb d' := fun d ↦ by
    rcases heq : h (emb d) with ⟨o⟩
    cases o with
    | none =>
      have : emb d = Sp.mk none := h.injective (heq.trans hnone.symm)
      exact absurd (congrArg Sp.val this) (by simp only [emb, reduceCtorEq, not_false_eq_true])
    | some d' => exact ⟨d', rfl⟩
  have himg_symm : ∀ d : RigidDendrite, ∃ d' : RigidDendrite, h.symm (emb d) = emb d' := fun d ↦ by
    rcases heq : h.symm (emb d) with ⟨o⟩
    cases o with
    | none =>
      have : emb d = Sp.mk none := h.symm.injective (heq.trans hnone_symm.symm)
      exact absurd (congrArg Sp.val this) (by simp only [emb, reduceCtorEq, not_false_eq_true])
    | some d' => exact ⟨d', rfl⟩
  choose f hf using himg
  choose g hg using himg_symm
  let k : RigidDendrite ≃ₜ RigidDendrite :=
    { toFun := f
      invFun := g
      left_inv := fun d ↦ emb_injective (by rw [← hg, ← hf, h.symm_apply_apply])
      right_inv := fun d ↦ emb_injective (by rw [← hf, ← hg, h.apply_symm_apply])
      continuous_toFun := isOpenEmbedding_emb.isInducing.continuous_iff.2
        (by convert h.continuous.comp isOpenEmbedding_emb.continuous using 1
            funext d; exact (hf d).symm)
      continuous_invFun := isOpenEmbedding_emb.isInducing.continuous_iff.2
        (by convert h.symm.continuous.comp isOpenEmbedding_emb.continuous using 1
            funext d; exact (hg d).symm) }
  have hk : k = Homeomorph.refl RigidDendrite := RigidDendrite.rigidSpace.out k
  ext ⟨o⟩
  cases o with
  | none => exact hnone
  | some d =>
    have hfd : f d = d := congrArg (fun e : RigidDendrite ≃ₜ RigidDendrite ↦ e d) hk
    exact (hf d).trans (congrArg emb hfd)

/-- `CofiniteExt.Sp` has a finite homeomorphism group. -/
theorem finiteHomeo : FiniteHomeomorphismGroup Sp :=
  have := rigid
  rigid_finiteHomeomorphismGroup

/-- `CofiniteExt.Sp` has a countable homeomorphism group. -/
theorem countableHomeo : CountableHomeomorphismGroup Sp :=
  have := finiteHomeo
  finiteHomeomorphismGroup_countableHomeomorphismGroup

end CofiniteExt

/-! ### `RigidDendrite ⊕ Circle` -/

namespace DendriteCircle

/-- The compact Hausdorff sum `RigidDendrite ⊕ Circle`. -/
abbrev Sp : Type := RigidDendrite ⊕ Circle

instance : Nonempty RigidDendrite := ⟨RigidDendrite.root⟩
instance : PreconnectedSpace RigidDendrite := RigidDendrite.connectedSpace.toPreconnectedSpace
instance : RigidSpace RigidDendrite := RigidDendrite.rigidSpace

/-- Every homeomorphism of `RigidDendrite ⊕ Circle` preserves the `RigidDendrite` summand. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl := by
  refine sum_preserves_inl_of_connected_not_homeomorph ⟨fun e ↦ ?_⟩ h
  have hrig : RigidSpace Circle :=
    (TopologyByExample.Homeomorph.rigidSpace_iff e).1 RigidDendrite.rigidSpace
  have h1 := congrArg (fun k : Circle ≃ₜ Circle ↦ (k 1 : ℂ))
    (hrig.out (Homeomorph.mulLeft (-1 : Circle)))
  norm_num at h1

/-- `RigidDendrite ⊕ Circle` has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Sp := by
  intro _
  have : FinitelyManyOrbitsSpace RigidDendrite := (sum_finitelyManyOrbits_reflects_of_inv hinv).1
  have hfin : Finite RigidDendrite := finitelyManyOrbits_rigid_finite
  have : Infinite RigidDendrite := by
    have hinf : (univ : Set RigidDendrite).Infinite := by
      intro hf
      have hfin' : Finite RigidDendrite := Set.finite_univ_iff.1 hf
      have : DiscreteTopology RigidDendrite := Finite.instDiscreteTopology
      have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
      obtain ⟨a, b, hab⟩ := exists_pair_ne RigidDendrite
      rcases isClopen_iff.1 (isClopen_discrete ({a} : Set RigidDendrite)) with he | hu
      · exact Set.notMem_empty a (he ▸ mem_singleton a)
      · exact hab.symm (mem_singleton_iff.1 (hu ▸ mem_univ b))
    exact Set.infinite_univ_iff.1 hinf
  exact not_finite_iff_infinite.2 this hfin

/-- `RigidDendrite ⊕ Circle` has an uncountable homeomorphism group. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup Sp := by
  intro _
  have : CountableHomeomorphismGroup Circle :=
    (sum_countableHomeo_reflects (X := RigidDendrite) (Y := Circle)).2
  have : HomogeneousSpace Circle :=
    have : StronglyTwoHomogeneousSpace Circle := circle_stronglyTwoHomogeneous
    have : BihomogeneousSpace Circle := stronglyTwoHomogeneous_bihomogeneous
    ⟨fun x y ↦ let ⟨h, hx, _⟩ := BihomogeneousSpace.out x y; ⟨h, hx⟩⟩
  have hfin : Finite Circle := compact_t2_homogeneous_countableHomeo_finite
  have hinf : Infinite Circle := by
    refine Infinite.of_injective (fun n : ℕ ↦ Circle.exp (1 / ((n : ℝ) + 2))) ?_
    intro m n hmn
    obtain ⟨k, hk⟩ := Circle.exp_eq_exp.1 hmn
    have hpi : (3 : ℝ) < Real.pi := Real.pi_gt_three
    have hm_pos : (0 : ℝ) < 1 / ((m : ℝ) + 2) := by positivity
    have hn_pos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    have hm_lt : 1 / ((m : ℝ) + 2) < 1 := by
      rw [div_lt_one (by positivity)]; linarith
    have hn_lt : 1 / ((n : ℝ) + 2) < 1 := by
      rw [div_lt_one (by positivity)]; linarith
    have hk0 : k = 0 := by
      by_contra hne
      have h1 : (1 : ℝ) ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hne
      have h2 : |1 / ((m : ℝ) + 2) - 1 / ((n : ℝ) + 2)| = |(k : ℝ)| * (2 * Real.pi) := by
        have hsub : 1 / ((m : ℝ) + 2) - 1 / ((n : ℝ) + 2) = (k : ℝ) * (2 * Real.pi) := by linarith
        rw [hsub, abs_mul, abs_of_pos (show (0 : ℝ) < 2 * Real.pi by linarith)]
      have h3 : |1 / ((m : ℝ) + 2) - 1 / ((n : ℝ) + 2)| < 1 :=
        abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
      nlinarith
    subst hk0
    have heq : (1 : ℝ) / ((m : ℝ) + 2) = 1 / ((n : ℝ) + 2) := by simpa only [one_div, inv_inj,
        add_left_inj, Nat.cast_inj, Int.cast_zero, zero_mul, add_zero] using hk
    have hmn' : (m : ℝ) + 2 = (n : ℝ) + 2 := by
      have hm0 : (m : ℝ) + 2 ≠ 0 := by positivity
      have hn0 : (n : ℝ) + 2 ≠ 0 := by positivity
      field_simp at heq
      linarith
    exact_mod_cast (by linarith : (m : ℝ) = n)
  exact not_finite_iff_infinite.2 hinf hfin

/-- `RigidDendrite ⊕ Circle` does not have a finite homeomorphism group. -/
theorem not_finiteHomeo : ¬FiniteHomeomorphismGroup Sp := fun _ ↦
  not_countableHomeo finiteHomeomorphismGroup_countableHomeomorphismGroup

end DendriteCircle

/-! ### `RealProjectivePlane` and `RealProjectivePlane × ℕ` -/

namespace RP2

open scoped LinearAlgebra.Projectivization

private abbrev E3 : Type := EuclideanSpace ℝ (Fin 3)

/-- `RealProjectivePlane` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty RealProjectivePlane :=
  have : FixedPointProperty RealProjectivePlane :=
    PolishSpaces.realProjectivePlane_fixedPointProperty
  fixedPointProperty_hfpp

/-- Two nonzero vectors representing distinct points of `ℝP²` are linearly independent. -/
private theorem linearIndependent_pair_of_mk_ne {v₁ v₂ : E3}
    (hv₁ : v₁ ≠ 0) (hv₂ : v₂ ≠ 0)
    (hne : Projectivization.mk ℝ v₁ hv₁ ≠ Projectivization.mk ℝ v₂ hv₂) :
    LinearIndependent ℝ ![v₁, v₂] := by
  rw [linearIndependent_fin2]
  refine ⟨hv₂, fun a ha ↦ ?_⟩
  apply hne
  rw [Projectivization.mk_eq_mk_iff]
  have ha' : a • v₂ = v₁ := by simpa only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue,
      Matrix.cons_val_one, Matrix.cons_val_fin_one, Matrix.cons_val_zero] using ha
  have ha0 : a ≠ 0 := fun h0 ↦ hv₁ (by simpa only [h0, zero_smul] using ha'.symm)
  exact ⟨Units.mk0 a ha0, ha'⟩

/-- Extend two linearly independent vectors in `E3` to a linear automorphism sending them to
another linearly independent pair. -/
private theorem exists_linearEquiv_pair {v₁ v₂ w₁ w₂ : E3}
    (hv : LinearIndependent ℝ ![v₁, v₂]) (hw : LinearIndependent ℝ ![w₁, w₂]) :
    ∃ A : E3 ≃ₗ[ℝ] E3, A v₁ = w₁ ∧ A v₂ = w₂ := by
  have hcard : ∀ (u₁ u₂ : E3), LinearIndependent ℝ ![u₁, u₂] →
      ∃ u₃ : E3, LinearIndependent ℝ ![u₁, u₂, u₃] := by
    intro u₁ u₂ hu
    have hlt : Module.finrank ℝ (Submodule.span ℝ (range ![u₁, u₂])) <
        Module.finrank ℝ E3 := by
      rw [finrank_span_eq_card hu, finrank_euclideanSpace_fin]
      norm_num
    have hne_top : Submodule.span ℝ (range ![u₁, u₂]) ≠ ⊤ := fun htop ↦ by
      rw [htop, finrank_top] at hlt
      exact lt_irrefl _ hlt
    obtain ⟨u₃, hu₃⟩ : ∃ u₃, u₃ ∉ Submodule.span ℝ (range ![u₁, u₂]) := by
      by_contra h
      push Not at h
      exact hne_top (eq_top_iff.2 fun x _ ↦ h x)
    refine ⟨u₃, ?_⟩
    rw [Fintype.linearIndependent_iff]
    intro c hc
    have hc2 : c 2 = 0 := by
      by_contra h2
      have : u₃ ∈ Submodule.span ℝ (range ![u₁, u₂]) := by
        have hsum : c 0 • u₁ + c 1 • u₂ + c 2 • u₃ = 0 := by
          simpa only [Fin.isValue, Nat.succ_eq_add_one, Nat.reduceAdd, Fin.sum_univ_three,
              Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] using hc
        have hu3_eq : u₃ = ((c 2)⁻¹ * -c 0) • u₁ + ((c 2)⁻¹ * -c 1) • u₂ := by
          have h1 : c 2 • u₃ = -(c 0 • u₁ + c 1 • u₂) := eq_neg_of_add_eq_zero_right hsum
          have h2' := congrArg ((c 2)⁻¹ • ·) h1
          simp only [inv_smul_smul₀ h2, smul_add, smul_smul, neg_add, ← neg_smul] at h2'
          exact h2'
        rw [hu3_eq]
        exact Submodule.add_mem _
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
      exact hu₃ this
    have hsum2 : c 0 • u₁ + c 1 • u₂ = 0 := by
      simpa only [Fin.isValue, Nat.succ_eq_add_one, Nat.reduceAdd, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, hc2, Matrix.cons_val, zero_smul,
          add_zero] using hc
    have h01 := (Fintype.linearIndependent_iff.1 hu) ![c 0, c 1]
      (by simpa [Fin.sum_univ_two] using hsum2)
    intro i
    fin_cases i
    · exact h01 0
    · exact h01 1
    · exact hc2
  obtain ⟨v₃, hv₃⟩ := hcard v₁ v₂ hv
  obtain ⟨w₃, hw₃⟩ := hcard w₁ w₂ hw
  let bv : Module.Basis (Fin 3) ℝ E3 :=
    basisOfLinearIndependentOfCardEqFinrank hv₃ (by simp)
  let bw : Module.Basis (Fin 3) ℝ E3 :=
    basisOfLinearIndependentOfCardEqFinrank hw₃ (by simp)
  refine ⟨bv.equiv bw (Equiv.refl (Fin 3)), ?_, ?_⟩
  · have h1 : bv 0 = v₁ := by simp only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue,
      coe_basisOfLinearIndependentOfCardEqFinrank, Matrix.cons_val_zero, bv]
    have h2 : bw 0 = w₁ := by simp only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue,
        coe_basisOfLinearIndependentOfCardEqFinrank, Matrix.cons_val_zero, bw]
    rw [← h1, bv.equiv_apply, Equiv.refl_apply, h2]
  · have h1 : bv 1 = v₂ := by simp only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue,
      coe_basisOfLinearIndependentOfCardEqFinrank, Matrix.cons_val_one, Matrix.cons_val_zero, bv]
    have h2 : bw 1 = w₂ := by simp only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue,
        coe_basisOfLinearIndependentOfCardEqFinrank, Matrix.cons_val_one, Matrix.cons_val_zero, bw]
    rw [← h1, bv.equiv_apply, Equiv.refl_apply, h2]

/-- `RealProjectivePlane` is strongly 2-homogeneous via `PGL(3, ℝ)`. -/
theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace RealProjectivePlane := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  induction x₁ using Projectivization.ind with | h v₁ hv₁ =>
  induction x₂ using Projectivization.ind with | h v₂ hv₂ =>
  induction y₁ using Projectivization.ind with | h w₁ hw₁ =>
  induction y₂ using Projectivization.ind with | h w₂ hw₂ =>
  obtain ⟨A, hA1, hA2⟩ := exists_linearEquiv_pair
    (linearIndependent_pair_of_mk_ne hv₁ hv₂ hx)
    (linearIndependent_pair_of_mk_ne hw₁ hw₂ hy)
  let e : E3 ≃L[ℝ] E3 := A.toContinuousLinearEquiv
  refine ⟨projHomeoOfCLE e, ?_, ?_⟩
  · change Projectivization.mk ℝ (A v₁) _ = Projectivization.mk ℝ w₁ hw₁
    simp only [hA1]
  · change Projectivization.mk ℝ (A v₂) _ = Projectivization.mk ℝ w₂ hw₂
    simp only [hA2]

/-- `RealProjectivePlane` has an uncountable homeomorphism group. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup RealProjectivePlane := by
  intro _
  have : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have : StronglyTwoHomogeneousSpace RealProjectivePlane := stronglyTwoHomogeneous
  have : BihomogeneousSpace RealProjectivePlane := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace RealProjectivePlane :=
    ⟨fun x y ↦ let ⟨h, hx, _⟩ := BihomogeneousSpace.out x y; ⟨h, hx⟩⟩
  exact RealProjectivePlane.not_finite compact_t2_homogeneous_countableHomeo_finite

/-- `RealProjectivePlane` has a non-abelian homeomorphism group. -/
theorem not_abelian : ¬AbelianHomeomorphismGroup RealProjectivePlane := by
  intro _
  have : StronglyTwoHomogeneousSpace RealProjectivePlane := stronglyTwoHomogeneous
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have : DiscreteTopology RealProjectivePlane := stronglyTwoHomogeneous_abelian_t0_discrete
  have : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  exact RealProjectivePlane.not_finite
    (Set.finite_univ_iff.1 isCompact_univ.finite_of_discrete)

/-- `RealProjectivePlane × ℕ` is metrizable. -/
theorem prodNat_metrizable : MetrizableSpace (RealProjectivePlane × ℕ) :=
  have : MetrizableSpace RealProjectivePlane := RealProjectivePlane.metrizableSpace
  inferInstance

/-- `RealProjectivePlane × ℕ` is bihomogeneous. -/
theorem prodNat_bihomogeneous : BihomogeneousSpace (RealProjectivePlane × ℕ) := by
  have : BihomogeneousSpace RealProjectivePlane :=
    PolishSpaces.realProjectivePlane_bihomogeneous
  refine ⟨fun ⟨p₁, n₁⟩ ⟨p₂, n₂⟩ ↦ ?_⟩
  obtain ⟨h, hp1, hp2⟩ := BihomogeneousSpace.out p₁ p₂
  refine ⟨h.prodCongr (discreteHomeomorph (Equiv.swap n₁ n₂)), ?_, ?_⟩
  · ext <;> simp [hp1, discreteHomeomorph]
  · ext <;> simp [hp2, discreteHomeomorph]

/-- `RealProjectivePlane × ℕ` is not compact. -/
theorem prodNat_not_compact : ¬CompactSpace (RealProjectivePlane × ℕ) := by
  intro _
  let v0 : E3 := WithLp.toLp 2 ![1, 0, 0]
  have hv0 : v0 ≠ 0 := fun h ↦ by
    have := congrArg (fun x : E3 ↦ x.ofLp 0) h
    simp only [Fin.isValue, Matrix.cons_val_zero, PiLp.zero_apply, one_ne_zero, v0] at this
  have : Nonempty RealProjectivePlane := ⟨Projectivization.mk ℝ v0 hv0⟩
  have hc : IsCompact (univ : Set ℕ) := by
    have := isCompact_univ.image
      (continuous_snd : Continuous (Prod.snd : RealProjectivePlane × ℕ → ℕ))
    rwa [image_univ, Prod.range_snd] at this
  have hfin : (univ : Set ℕ).Finite := hc.finite_of_discrete
  exact not_finite_iff_infinite.2 inferInstance (Set.finite_univ_iff.1 hfin)

/-- `RealProjectivePlane × ℕ` does not admit a topological group structure: the connected
component of the identity would be a topological group homeomorphic to `RealProjectivePlane`. -/
theorem prodNat_not_admitsGroup : ¬AdmitsTopologicalGroupStructure (RealProjectivePlane × ℕ) := by
  rintro ⟨hgrp, htg⟩
  let _ : Group (RealProjectivePlane × ℕ) := hgrp
  have _ : IsTopologicalGroup (RealProjectivePlane × ℕ) := htg
  let G := Subgroup.connectedComponentOfOne (RealProjectivePlane × ℕ)
  have _ : PathPreconnectedSpace RealProjectivePlane :=
    RealProjectivePlane.pathPreconnectedSpace
  have hcomp : ∀ x : RealProjectivePlane × ℕ,
      x ∈ G ↔ x.2 = (1 : RealProjectivePlane × ℕ).2 := by
    intro ⟨p, n⟩
    change (p, n) ∈ connectedComponent (1 : RealProjectivePlane × ℕ) ↔ _
    rw [connectedComponent_prod]
    simp only [PreconnectedSpace.connectedComponent_eq_univ, connectedComponent_eq_singleton,
        mem_prod, mem_univ, mem_singleton_iff, true_and]
  let e : RealProjectivePlane ≃ₜ G :=
    { toFun := fun p ↦ ⟨(p, (1 : RealProjectivePlane × ℕ).2), (hcomp _).2 rfl⟩
      invFun := fun x ↦ x.val.1
      left_inv := fun _ ↦ rfl
      right_inv := fun ⟨⟨p, n⟩, hn⟩ ↦
        Subtype.ext (Prod.ext rfl ((hcomp (p, n)).1 hn).symm)
      continuous_toFun := (continuous_id.prodMk continuous_const).subtype_mk _
      continuous_invFun := continuous_fst.comp continuous_subtypeVal }
  have hadmG : AdmitsTopologicalGroupStructure G := ⟨inferInstance, inferInstance⟩
  have hadmRP2 : AdmitsTopologicalGroupStructure RealProjectivePlane :=
    (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff e).2 hadmG
  exact PolishSpaces.realProjectivePlane_not_admitsTopologicalGroupStructure hadmRP2

end RP2

end TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

end
end _Consolidated_004

-- Source: Sweep30GUpperRat.lean
section _Consolidated_005

/-!
# Shared witness lemmas for `Topology.WithUpper ℚ` and `OnePoint ℕ`

This module establishes the domain-theoretic properties of the rationals with the upper topology
`UpperRat := Topology.WithUpper ℚ` (Scott topology, $C$-space, not $B$-space, not compact, not
prespectral, not Baire, countable, first countable, locally compact) together with two short
negative lemmas for `OnePoint ℕ` (neither a $C$-space nor a Scott topology). Combined with the
library's product and closed-extension transfers, these resolve eight non-Hausdorff frontier rows.
Short standard arguments; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

open TopologyByExample

/-! ### `UpperRat := Topology.WithUpper ℚ` -/

/-- The rationals equipped with the upper topology. -/
abbrev UpperRat : Type := Topology.WithUpper ℚ

namespace UpperRat

/-- `UpperRat` is nonempty. -/
instance instNonempty : Nonempty UpperRat := ⟨WithUpper.toUpper (0 : ℚ)⟩

/-- `UpperRat` is countable. -/
instance instCountable : Countable UpperRat :=
  WithUpper.ofUpper.injective.countable

/-- `UpperRat` is densely ordered. -/
instance instDenselyOrdered : DenselyOrdered UpperRat where
  dense a b hab := by
    obtain ⟨c, hac, hcb⟩ := exists_between (show WithUpper.ofUpper a < WithUpper.ofUpper b from hab)
    exact ⟨WithUpper.toUpper c, hac, hcb⟩

/-- Specialisation in `UpperRat` coincides with the usual order on `ℚ`. -/
theorem specLE_iff {x y : UpperRat} : SpecLE x y ↔ x ≤ y := by
  rw [specLE_iff_specializes, Topology.IsUpper.specializes_iff]

/-- The saturation of a singleton in `UpperRat` is the closed upper ray `Ici x`. -/
theorem saturation_singleton (x : UpperRat) :
    saturation ({x} : Set UpperRat) = Ici x := by
  ext y
  simp only [saturation_singleton_eq, specLE_iff, mem_ofPred_eq, mem_Ici]

/-- A set in `UpperRat` is open iff it is upward closed and has no least element. -/
theorem isOpen_iff {U : Set UpperRat} :
    IsOpen U ↔ IsUpperSet U ∧ ∀ x ∈ U, ∃ y ∈ U, y < x := by
  constructor
  · intro hU
    refine ⟨IsUpper.isUpperSet_of_isOpen hU, fun x hx ↦ ?_⟩
    rcases Topology.IsUpper.exists_Ioi_subset_of_mem_nhds (hU.mem_nhds hx) with
      ⟨a, hax, haU⟩ | rfl
    · obtain ⟨y, hay, hyx⟩ := exists_between hax
      exact ⟨y, haU hay, hyx⟩
    · exact ⟨WithUpper.toUpper (WithUpper.ofUpper x - 1), mem_univ _,
        sub_lt_self (WithUpper.ofUpper x) zero_lt_one⟩
  · rintro ⟨hup, hno⟩
    have hEq : U = ⋃ y ∈ U, Ioi y := by
      refine subset_antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun y hy z hz ↦ hup (le_of_lt hz) hy)
      obtain ⟨y, hy, hyx⟩ := hno x hx
      exact mem_biUnion hy hyx
    rw [hEq]
    exact isOpen_biUnion fun y _ ↦ isOpen_Ioi

/-- `UpperRat` carries the Scott topology of its specialisation order. -/
theorem scottTopologySpace : ScottTopologySpace UpperRat where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hU
      refine ⟨IsOpen.isSaturated hU, fun D _ _ s hs hsU ↦ ?_⟩
      obtain ⟨y, hyU, hys⟩ := (isOpen_iff.1 hU).2 s hsU
      by_contra hdisj
      have hle : ∀ d ∈ D, SpecLE d y := fun d hd ↦ specLE_iff.2 (le_of_not_gt fun hyd ↦
        hdisj ⟨d, hd, (isOpen_iff.1 hU).1 (le_of_lt hyd) hyU⟩)
      exact not_le_of_gt hys (specLE_iff.1 (hs.2 y hle))
    · rintro ⟨hsat, hdir⟩
      have hup : IsUpperSet U := fun a b hab ha ↦
        isSaturated_iff_forall_specLE.1 hsat a ha b (specLE_iff.2 hab)
      refine isOpen_iff.2 ⟨hup, fun x hx ↦ ?_⟩
      let D : Set UpperRat := Iio x
      have hDne : D.Nonempty := ⟨WithUpper.toUpper (WithUpper.ofUpper x - 1),
        sub_lt_self (WithUpper.ofUpper x) zero_lt_one⟩
      have hDdir : DirectedOn SpecLE D := fun a ha b hb ↦ by
        rcases le_total a b with hab | hba
        · exact ⟨b, hb, specLE_iff.2 hab, specLE_refl b⟩
        · exact ⟨a, ha, specLE_refl a, specLE_iff.2 hba⟩
      have hDlub : IsSpecLUB D x := by
        refine ⟨fun d hd ↦ specLE_iff.2 (le_of_lt hd), fun u hu ↦ specLE_iff.2 ?_⟩
        by_contra hlt
        obtain ⟨d, hud, hdx⟩ := exists_between (lt_of_not_ge hlt)
        exact not_le_of_gt hud (specLE_iff.1 (hu d hdx))
      obtain ⟨y, hyD, hyU⟩ := hdir D hDne hDdir x hDlub hx
      exact ⟨y, hyU, hyD⟩

/-- `UpperRat` is a $C$-space (locally supercompact). -/
theorem cSpace : CSpace UpperRat where
  exists_mem_interior_saturation U hU x hx := by
    obtain ⟨y, hyU, hyx⟩ := (isOpen_iff.1 hU).2 x hx
    refine ⟨y, hyU, ?_⟩
    rw [saturation_singleton]
    exact mem_interior.2 ⟨Ioi y, Ioi_subset_Ici_self, isOpen_Ioi, hyx⟩

/-- `UpperRat` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace UpperRat :=
  haveI : CSpace UpperRat := cSpace
  locallyCompactSpace_of_cSpace

/-- `UpperRat` is first countable. -/
theorem firstCountableTopology : FirstCountableTopology UpperRat :=
  haveI : CSpace UpperRat := cSpace
  haveI : SecondCountableTopology UpperRat := secondCountableTopology_of_countable_of_cSpace
  inferInstance

/-- `UpperRat` is not a $B$-space: no principal upper set `Ici y` is open. -/
theorem not_bSpace : ¬BSpace UpperRat := by
  intro hB
  obtain ⟨y, -, hopen, -⟩ :=
    hB.exists_open_saturation univ isOpen_univ (WithUpper.toUpper (0 : ℚ)) (mem_univ _)
  rw [saturation_singleton] at hopen
  obtain ⟨z, hzy, hlt⟩ := (isOpen_iff.1 hopen).2 y (mem_Ici.2 le_rfl)
  exact not_le_of_gt hlt hzy

/-- No nonempty open subset of `UpperRat` is compact. -/
theorem not_isCompact_of_isOpen_of_nonempty {U : Set UpperRat} (hU : IsOpen U) (hne : U.Nonempty) :
    ¬IsCompact U := by
  intro hK
  have hcov : U ⊆ ⋃ y : U, Ioi y.val := fun x hx ↦ by
    obtain ⟨y, hyU, hyx⟩ := (isOpen_iff.1 hU).2 x hx
    exact mem_iUnion.2 ⟨⟨y, hyU⟩, hyx⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun y : U ↦ Ioi y.val) (fun _ ↦ isOpen_Ioi) hcov
  by_cases hte : t.Nonempty
  · let m : UpperRat := (t.image Subtype.val).min' (hte.image _)
    have hm_mem : m ∈ t.image Subtype.val := Finset.min'_mem _ _
    obtain ⟨u, -, huEq⟩ := Finset.mem_image.1 hm_mem
    have hmU : m ∈ U := huEq ▸ u.property
    obtain ⟨y, hy, hmy⟩ := mem_iUnion₂.1 (ht hmU)
    have hle : m ≤ y.val := Finset.min'_le _ _ (Finset.mem_image_of_mem _ hy)
    exact not_le_of_gt hmy hle
  · rw [Finset.not_nonempty_iff_eq_empty] at hte
    obtain ⟨x, hx⟩ := hne
    have := ht hx
    simp only [hte, Finset.notMem_empty, iUnion_of_empty, iUnion_empty, mem_empty_iff_false] at this

/-- `UpperRat` is not compact. -/
theorem not_compactSpace : ¬CompactSpace UpperRat := fun h ↦
  not_isCompact_of_isOpen_of_nonempty isOpen_univ univ_nonempty h.isCompact_univ

/-- `UpperRat` does not have a basis of compact open sets (`¬PrespectralSpace`). -/
theorem not_prespectralSpace : ¬PrespectralSpace UpperRat := by
  intro hP
  obtain ⟨U, ⟨hUo, hUc⟩, h0U, -⟩ :=
    hP.isTopologicalBasis.exists_subset_of_mem_open (mem_univ (WithUpper.toUpper (0 : ℚ)))
      isOpen_univ
  exact not_isCompact_of_isOpen_of_nonempty hUo ⟨_, h0U⟩ hUc

/-- `UpperRat` is not a Baire space: the dense open rays `Ioi n` have empty intersection. -/
theorem not_baireSpace : ¬BaireSpace UpperRat := by
  intro hB
  let f : ℕ → Set UpperRat := fun n ↦ Ioi (WithUpper.toUpper (n : ℚ))
  have hfopen : ∀ n, IsOpen (f n) := fun _ ↦ isOpen_Ioi
  have hfdense : ∀ n, Dense (f n) := fun n ↦ dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ by
    let z : UpperRat := max x (WithUpper.toUpper ((n + 1 : ℕ) : ℚ))
    refine ⟨z, (isOpen_iff.1 hU).1 (le_max_left _ _) hx, ?_⟩
    have hlt : WithUpper.toUpper (n : ℚ) < WithUpper.toUpper ((n + 1 : ℕ) : ℚ) :=
      Nat.cast_lt (α := ℚ) |>.2 (Nat.lt_succ_self n)
    exact lt_of_lt_of_le hlt (le_max_right _ _)
  have hempty : (⋂ n : ℕ, f n) = ∅ := eq_empty_of_forall_notMem fun x hx ↦ by
    obtain ⟨n, hn⟩ := exists_nat_ge (WithUpper.ofUpper x)
    exact not_le_of_gt (mem_iInter.1 hx n) hn
  have hdense := hB.baire_property f hfopen hfdense
  rw [hempty] at hdense
  obtain ⟨x, -, hx⟩ := hdense.inter_open_nonempty univ isOpen_univ univ_nonempty
  exact hx

end UpperRat

/-! ### `OnePoint ℕ` negative lemmas -/

/-- The point at infinity in `OnePoint ℕ` is not isolated. -/
theorem onePointNat_not_isOpen_singleton_infty :
    ¬IsOpen ({(OnePoint.infty : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  intro hopen
  have h1 := (OnePoint.isOpen_iff_of_mem (s := ({(OnePoint.infty : OnePoint ℕ)} : Set (OnePoint ℕ)))
    rfl).1 hopen
  have h2 : (OnePoint.some ⁻¹' ({(OnePoint.infty : OnePoint ℕ)} : Set (OnePoint ℕ)))ᶜ =
      (univ : Set ℕ) := by
    ext n
    exact ⟨fun _ ↦ trivial, fun _ ↦ Option.some_ne_none n⟩
  have hcmp : IsCompact (univ : Set ℕ) := h2 ▸ h1.2
  exact Set.infinite_univ (isCompact_iff_finite.1 hcmp)

/-- `OnePoint ℕ` is not a $C$-space: as a $T_1$ space its principal upper sets are singletons,
yet `{∞}` is not open. -/
theorem onePointNat_not_cSpace : ¬CSpace (OnePoint ℕ) := by
  intro hC
  obtain ⟨y, -, hy⟩ :=
    hC.exists_mem_interior_saturation univ isOpen_univ (OnePoint.infty : OnePoint ℕ) trivial
  have hsat : saturation ({y} : Set (OnePoint ℕ)) = {y} := by
    ext z
    simp only [saturation_singleton_eq, mem_ofPred_eq, mem_singleton_iff, SpecLE,
      closure_singleton]
    exact eq_comm
  rw [hsat] at hy
  have hy_eq : (OnePoint.infty : OnePoint ℕ) = y := mem_singleton_iff.1 (interior_subset hy)
  subst hy_eq
  have hopen : IsOpen ({(OnePoint.infty : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    rw [← interior_eq_iff_isOpen]
    exact subset_antisymm interior_subset (singleton_subset_iff.2 hy)
  exact onePointNat_not_isOpen_singleton_infty hopen

/-- `OnePoint ℕ` does not carry the Scott topology: as a $T_1$ space every subset is Scott-open,
yet `{∞}` is not open. -/
theorem onePointNat_not_scottTopologySpace : ¬ScottTopologySpace (OnePoint ℕ) := by
  intro hS
  have hscott : IsScottOpenSpec ({(OnePoint.infty : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    refine ⟨isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_,
      fun D ⟨d, hd⟩ _ s hs hsU ↦ ?_⟩
    · have hEq : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
        IsClosed.closure_eq, mem_singleton_iff] using hab
      exact hEq ▸ ha
    · have hds : d = s := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
        IsClosed.closure_eq, mem_singleton_iff] using hs.1 d hd
      exact ⟨d, hd, hds ▸ hsU⟩
  exact onePointNat_not_isOpen_singleton_infty ((hS.isOpen_iff_isScottOpenSpec _).2 hscott)

end TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

end
end _Consolidated_005
