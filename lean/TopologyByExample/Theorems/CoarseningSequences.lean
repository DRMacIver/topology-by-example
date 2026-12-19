/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningRecognition
import TopologyByExample.Theorems.Compactness

/-!
# Testing continuity with countable closed sets

In a sequential space with unique sequential limits the countable closed sets suffice
as tests for sequential continuity into the space. This gives both sequence and compact
set theorems for the cocountable coarsening.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A compact countable subset of an arbitrary space is sequentially compact. -/
theorem isSeqCompact_of_isCompact_countable {K : Set X} (hk : IsCompact K) (hc : K.Countable) :
    IsSeqCompact K := by
  have : Countable K := hc.to_subtype
  have := isCompact_iff_compactSpace.mp hk
  have := seqCompactSpace_of_compactSpace_of_countable (X := K)
  simpa only [Subtype.range_coe] using
    (IsSeqCompact.range (continuous_subtypeVal (p := (· ∈ K))).seqContinuous)

/-- Passing the countable closed set test implies continuity on the inverse image
of each countable closed subset, without any sequentiality assumption. -/
theorem continuousOn_preimage_of_countable_closed_preimages {f : Y → X}
    (h : ∀ D : Set X, D.Countable → IsClosed D → IsClosed (f ⁻¹' D))
    {D : Set X} (hc : D.Countable) (hd : IsClosed D) : ContinuousOn f (f ⁻¹' D) := by
  rw [continuousOn_iff_continuous_domRestrict, continuous_iff_isClosed]
  intro F hf
  have he : ((f ⁻¹' D).domRestrict f) ⁻¹' F = Subtype.val ⁻¹' (f ⁻¹' (D ∩ F)) := by
    ext x
    exact ⟨fun hx ↦ ⟨x.property, hx⟩, fun hx ↦ hx.2⟩
  rw [he]
  exact (h _ (hc.mono inter_subset_left) (hd.inter hf)).preimage continuous_subtypeVal

section Tests

variable [SequentialSpace X] [UniqueSequentialLimitsSpace X]

/-- Sequentially compact sets are closed when closedness is detected by
sequences and sequential limits are unique. -/
theorem isClosed_of_isSeqCompact_unique {K : Set X} (hk : IsSeqCompact K) : IsClosed K := by
  refine IsSeqClosed.isClosed fun u x hu hx ↦ ?_
  obtain ⟨y, hy, φ, hφ, ht⟩ := hk hu
  exact UniqueSequentialLimitsSpace.eq_of_tendsto ht (hx.comp hφ.tendsto_atTop) ▸ hy

/-- Countable compact subsets of sequential spaces with unique sequential limits are closed. -/
theorem isClosed_of_isCompact_countable_unique {K : Set X} (hk : IsCompact K)
    (hc : K.Countable) : IsClosed K :=
  isClosed_of_isSeqCompact_unique (isSeqCompact_of_isCompact_countable hk hc)

private theorem closed_hull {v : ℕ → X} {z : X} (h : Tendsto v atTop (𝓝 z)) :
    IsClosed (insert z (range v)) :=
  isClosed_of_isCompact_countable_unique h.isCompact_insert_range ((countable_range _).insert _)

/-- Closed preimages of countable closed sets suffice for sequential continuity
into a sequential space with unique sequential limits. -/
theorem seqContinuous_of_countable_closed_preimages {f : Y → X}
    (h : ∀ D : Set X, D.Countable → IsClosed D → IsClosed (f ⁻¹' D)) : SeqContinuous f := by
  intro u y hu
  apply tendsto_nhds.mpr
  intro U ho hy
  by_contra hn
  obtain ⟨φ, hφ, hout⟩ := extraction_of_frequently_atTop
    (show ∃ᶠ n in atTop, f (u n) ∈ Uᶜ from not_eventually.mp hn)
  let v := f ∘ u ∘ φ
  have hv (n) : v n ∈ Uᶜ := hout n
  have hcl : IsClosed (range v) := by
    refine IsSeqClosed.isClosed fun w z hw hz ↦ ?_
    have hz' : z ∉ U := ho.isClosed_compl.mem_of_tendsto hz <|
      Eventually.of_forall fun n ↦ by
        obtain ⟨i, hi⟩ := hw n
        exact hi ▸ hv i
    have he : f y ∉ insert z (range w) := by
      rintro (he | ⟨n, he⟩)
      · exact hz' (he ▸ hy)
      obtain ⟨i, hi⟩ := hw n
      exact hv i ((hi.trans he).symm ▸ hy)
    have hD := h _ ((countable_range w).insert z) (closed_hull hz)
    obtain ⟨N, hN⟩ := eventually_atTop.1
      ((hu.comp hφ.tendsto_atTop).eventually (hD.isOpen_compl.mem_nhds he))
    have hs : range w ⊆ v '' Iio N := by
      rintro _ ⟨n, rfl⟩
      obtain ⟨i, hi⟩ := hw n
      refine ⟨i, lt_of_not_ge fun hle ↦ hN i hle ?_, hi⟩
      exact Or.inr (show v i ∈ range w from ⟨n, hi.symm⟩)
    have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
    obtain ⟨i, _, hi⟩ := ((finite_Iio N).image v).isClosed.mem_of_tendsto hz
      (Eventually.of_forall fun n ↦ hs (mem_range_self n))
    exact ⟨i, hi⟩
  have hm : f y ∈ range v := (h _ (countable_range _) hcl).mem_of_tendsto
    (hu.comp hφ.tendsto_atTop) (Eventually.of_forall fun n ↦ mem_range_self (f := v) n)
  obtain ⟨i, hi⟩ := hm
  exact hv i (hi.symm ▸ hy)

/-- The countable closed set test for maps between sequential spaces. -/
theorem continuous_iff_countable_closed_preimages [SequentialSpace Y] {f : Y → X} :
    Continuous f ↔ ∀ D : Set X, D.Countable → IsClosed D → IsClosed (f ⁻¹' D) :=
  ⟨fun hf _ _ hd ↦ hd.preimage hf,
    fun h ↦ (seqContinuous_of_countable_closed_preimages h).continuous⟩

/-- A map passing the countable closed set test has closed images of compact sets.
No sequentiality of the domain is required. -/
theorem isClosed_image_of_countable_closed_preimages {f : Y → X}
    (h : ∀ D : Set X, D.Countable → IsClosed D → IsClosed (f ⁻¹' D))
    {K : Set Y} (hk : IsCompact K) : IsClosed (f '' K) := by
  refine IsSeqClosed.isClosed fun u x hu hx ↦ ?_
  let D := insert x (range u)
  have hc : D.Countable := (countable_range _).insert _
  have hd := closed_hull hx
  have hs := (hk.inter_right (h D hc hd)).image_of_continuousOn
    ((continuousOn_preimage_of_countable_closed_preimages h hc hd).mono inter_subset_right)
  have hsub : f '' (K ∩ f ⁻¹' D) ⊆ f '' K := image_mono inter_subset_left
  apply hsub
  refine (isClosed_of_isCompact_countable_unique hs (hc.mono ?_)).mem_of_tendsto hx
      (Eventually.of_forall fun n ↦ ?_)
  · rintro _ ⟨y, hy, rfl⟩
    exact hy.2
  obtain ⟨y, hy, he⟩ := hu n
  exact ⟨y, ⟨hy, show f y ∈ D from Or.inr ⟨n, he.symm⟩⟩, he⟩

/-- A countable image of a compact set is compact under the countable closed set test. -/
theorem isCompact_image_of_countable_closed_preimages {f : Y → X}
    (h : ∀ D : Set X, D.Countable → IsClosed D → IsClosed (f ⁻¹' D))
    {K : Set Y} (hc : (f '' K).Countable) (hk : IsCompact K) : IsCompact (f '' K) :=
  hk.image_of_continuousOn ((continuousOn_preimage_of_countable_closed_preimages h hc
    (isClosed_image_of_countable_closed_preimages h hk)).mono (subset_preimage_image f K))

end Tests

namespace CocountableAt

variable {p : Nonempty X → X}

/-- The coarsening retains all countable closed sets. -/
theorem isClosed_val_preimage {D : Set X} (hc : D.Countable) (hd : IsClosed D) :
    IsClosed (val ⁻¹' D : Set (CocountableAt X p)) := by
  apply isOpen_compl_iff.mp
  refine ⟨hd.isOpen_compl, fun _ _ ↦ ?_⟩
  change (Dᶜ)ᶜ.Countable
  rwa [compl_compl]

/-- On any countable closed subset of the input the induced topology is unchanged. -/
theorem continuousOn_val {D : Set X} (hc : D.Countable) (hd : IsClosed D) :
    ContinuousOn (val : CocountableAt X p → X) (val ⁻¹' D) :=
  continuousOn_preimage_of_countable_closed_preimages (fun _ ↦ isClosed_val_preimage) hc hd

variable [SequentialSpace X] [UniqueSequentialLimitsSpace X]

/-- The inverse identity of the coarsening is sequentially continuous. -/
theorem seqContinuous_val_of_sequential : SeqContinuous (val : CocountableAt X p → X) :=
  seqContinuous_of_countable_closed_preimages fun _ ↦ isClosed_val_preimage

/-- The coarsening of a sequential space with unique sequential limits has the same
convergent sequences, including their limits. -/
theorem tendsto_iff_of_sequential (u : ℕ → X) (x : X) :
    Tendsto (includeX p ∘ u) atTop (𝓝 (mk x)) ↔ Tendsto u atTop (𝓝 x) :=
  ⟨fun h ↦ seqContinuous_val_of_sequential h, fun h ↦ ((includeX p).continuous.tendsto x).comp h⟩

/-- Maps from arbitrary sequential domains into the coarsening lift continuously. -/
theorem continuous_val_comp_of_sequential [SequentialSpace Y] {f : Y → CocountableAt X p}
    (hf : Continuous f) : Continuous (val ∘ f) :=
  SeqContinuous.continuous fun _ _ hu ↦ seqContinuous_val_of_sequential (hf.seqContinuous hu)

/-- Compact subsets of the coarsening are closed in the original topology. -/
theorem isClosed_of_isCompact {K : Set X} (hk : IsCompact (val ⁻¹' K : Set (CocountableAt X p))) :
    IsClosed K := by
  have h := isClosed_image_of_countable_closed_preimages (fun _ ↦ isClosed_val_preimage) hk
  rwa [image_preimage_eq _ (show Surjective (val : CocountableAt X p → X)
    from fun x ↦ ⟨mk x, rfl⟩)] at h

omit [SequentialSpace X] [UniqueSequentialLimitsSpace X] in
private theorem isCompact_val_preimage {K : Set X} (h : IsCompact K) :
    IsCompact (val ⁻¹' K : Set (CocountableAt X p)) := by
  have he : val ⁻¹' K = includeX p '' K := by
    ext x
    exact ⟨fun hx ↦ ⟨x.val, hx, rfl⟩, by rintro ⟨y, hy, rfl⟩; exact hy⟩
  rw [he]
  exact h.image (includeX p).continuous

/-- Countable compact subsets are unchanged even for noncompact inputs. -/
theorem isCompact_iff_of_countable {K : Set X} (hc : K.Countable) :
    IsCompact (val ⁻¹' K : Set (CocountableAt X p)) ↔ IsCompact K := by
  constructor
  · intro h
    have h' := h.image_of_continuousOn (continuousOn_val hc (isClosed_of_isCompact h))
    rwa [image_preimage_eq _ (show Surjective (val : CocountableAt X p → X)
      from fun x ↦ ⟨mk x, rfl⟩)] at h'
  · exact isCompact_val_preimage

/-- A compact sequential input with unique sequential limits retains all compact subsets. -/
theorem isCompact_iff_of_compact [CompactSpace X] {K : Set X} :
    IsCompact (val ⁻¹' K : Set (CocountableAt X p)) ↔ IsCompact K :=
  ⟨fun h ↦ (isClosed_of_isCompact h).isCompact, isCompact_val_preimage⟩

end CocountableAt

end TopologyByExample
