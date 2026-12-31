/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldPart04
import Mathlib.Tactic.TypeStar

/-!
# Good's manifold and Prüfer-attached spaces (part 5)

Consolidated module combining the following components:
- `PrueferAttachmentNativeControl`: Blowdown and central-line control for native attachment
- `PrueferCorridorSelected`: Selected placement avoiding forbidden origins
- `PrueferAttachmentNativeTail`: Whole-envelope convergence in the actual native completion
- `PrueferAttachmentStage`: The controls produced by one actual fibre attachment
- `GoodManifoldPositiveAttachment`: The concrete positive attachment interface
- `GoodManifoldExtensionControl`: Retaining every local control after an actual positive
  attachment
- `PrueferAttachmentSelectedStage`: Constructing a controlled attachment at a limit stage
- `PrueferAttachmentUnselectedStage`: A fibre attachment with no selected old fibres
- `PrueferAttachmentFromStages`: Constructing an attachment from coherent earlier stages
- `GoodManifoldConstruction`: The constructed controlled Dowker manifold
- `GoodManifoldProperties`: The properties of the constructed Good manifold

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Blowdown and central-line control for native attachment -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]

/-- The missing upper endpoint at any positive attachment stage. -/
def nativeEnd : LongRay × Ioc (0 : ℝ) 1 :=
  (cut a.val, ⟨1, zero_lt_one, le_rfl⟩)

omit [TopologicalSpace (old a.val)] in
/-- The new fibre's collapsed value is absent from the entire old stage. -/
theorem nativeEnd_not_mem_range :
    nativeEnd a ∉ range (fun p : old a.val ↦ blowdown p.val) := by
  rintro ⟨⟨p, hp⟩, he⟩
  cases p with
  | inl p =>
    have ht : (p.2 : ℝ) = 1 := congrArg (fun z : LongRay × Ioc (0 : ℝ) 1 ↦ z.2.val) he
    exact (ne_of_lt p.2.property.2) ht
  | inr p =>
    have hc : cut p.1.val = cut a.val := congrArg Prod.fst he
    exact (ne_of_lt hp) (strictMono_cut.injective hc)

omit [TopologicalSpace (old a.val)] in
/-- Original native coordinates converge to the prescribed missing endpoint. -/
theorem nativeStripChart_end :
    Tendsto (fun p : ℝ × ℝ ↦ blowdown (nativeStripInOld a ((nativeStripChart a).symm p)).val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)) := by
  apply blowdown_tendsto_of_native_limits (q := nativeCut a)
  · simpa only [Homeomorph.apply_symm_apply, nativeLongitude_cut] using
      (tendsto_fst : Tendsto (Prod.fst : ℝ × ℝ → ℝ) ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 0))
  · simpa only [Homeomorph.apply_symm_apply] using
      (tendsto_snd : Tendsto (Prod.snd : ℝ × ℝ → ℝ) ((𝓝 (0 : ℝ)) ×ˢ atTop) atTop)

/-- The joined native chart approaches the same endpoint when the motion is supported on
compact sets in regions shrinking to that endpoint. -/
theorem nativeJoinedChart_end (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (K V : ℕ → Set (old a.val)) (hK : ∀ n, IsCompact (K n))
    (hKV : ∀ n, K n ⊆ V n)
    (hshrink : ∀ W ∈ 𝓝 (nativeEnd a), ∀ᶠ n : ℕ in atTop,
      V n ⊆ (fun p : old a.val ↦ blowdown p.val) ⁻¹' W)
    (hfix : EqOn H id (⋃ n, K n)ᶜ) (hpres : ∀ n, H '' V n = V n) :
    Tendsto (fun p : ℝ × ℝ ↦ blowdown ((nativeJoinedChart a hs H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)) := by
  let u := fun p : ℝ × ℝ ↦ H.symm (nativeStripInOld a ((nativeStripChart a).symm p))
  have h := (tendsto_motion_end_iff hπ (nativeEnd_not_mem_range a) hK hKV hshrink H
    hfix hpres (u := u)).mp (by
      simpa only [u, Function.comp_def, Homeomorph.apply_symm_apply] using nativeStripChart_end a)
  simpa only [u, Function.comp_def, nativeJoinedChart_symm_val] using h

/-- The concrete one-fibre completion built in the actual old-stage native coordinates. -/
def nativeSlitData (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) : SlitCompletion.Data (old a.val) Fibre :=
  placedData (hs.isOpen_range.preimage H.continuous) (nativeJoinedChart a hs.isEmbedding H)
    c hcont hc hzero (nativeJoinedChart_boundaryIdentity a hs.isEmbedding H hπ c hcont hc hzero)

/-- The literal old blowdown extends by the new ordinal cut on the whole inserted fibre. -/
theorem continuous_nativeSlit_blowdown (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hend : Tendsto (fun p : ℝ × ℝ ↦
      blowdown ((nativeJoinedChart a hs.isEmbedding H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a))) :
    Continuous (show (nativeSlitData a hs H hπ c hcont hc hzero).Space →
      LongRay × Ioc (0 : ℝ) 1 from Sum.elim (fun p ↦ blowdown p.val) (fun _ ↦ nativeEnd a)) :=
  continuous_placed_blowdown _ _ c hcont hc hzero _ _ _ hπ hend

/-- The original central vertical line has exactly longitude zero in the joined chart
when the supported motion fixes it. -/
theorem nativeJoinedChart_central (hs : IsEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hcentral : ∀ r, H (nativeCentralLine a r) = nativeCentralLine a r)
    (r : Ioo (0 : ℝ) 1) :
    ((nativeJoinedChart a hs H).symm (0, nativeHeight r) : old a.val) = nativeCentralLine a r := by
  rw [nativeJoinedChart_symm_val]
  have he : (nativeStripChart a).symm (0, nativeHeight r) = (nativeCut a, r) := by
    apply (nativeStripChart a).injective
    simp [nativeStripChart]
  rw [he]
  exact H.symm_apply_eq.mpr (hcentral r).symm

/-- Every prescribed approach up the original central vertical line tends to the new
origin in the completed topology. -/
theorem nativeSlit_central_tendsto (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hcentral : ∀ r, H (nativeCentralLine a r) = nativeCentralLine a r)
    {A : Type*} {l : Filter A} {r : A → Ioo (0 : ℝ) 1}
    (hr : Tendsto (fun i ↦ (r i : ℝ)) l (𝓝 1)) :
    Tendsto (fun i ↦ (nativeSlitData a hs H hπ c hcont hc hzero).old (nativeCentralLine a (r i)))
      l (𝓝 ((nativeSlitData a hs H hπ c hcont hc hzero).fibre PrueferAttachment.fibreZero)) := by
  apply SlitCompletion.Data.tendsto_old
  change Tendsto (fun i ↦ RelativeOpenEmbedding.extend
    (chartSlit (nativeJoinedChart a hs.isEmbedding H) c) (nativeCentralLine a (r i))) l
    (𝓝 (chartRay (nativeJoinedChart a hs.isEmbedding H) PrueferAttachment.fibreZero).val)
  have ht := (continuous_subtypeVal.comp
    (nativeJoinedChart a hs.isEmbedding H).symm.continuous).continuousAt.tendsto.comp
      ((relativeMap_central_tendsto c ((hzero 0).mpr rfl)).comp (tendsto_nativeHeight hr))
  convert ht using 1
  · funext i
    rw [← nativeJoinedChart_central a hs.isEmbedding H hcentral (r i),
      RelativeOpenEmbedding.extend_apply_mem]
    simp only [chartSlit, Function.comp_def, Homeomorph.apply_symm_apply]
  · simp only [chartRay, verticalRay_zero, Function.comp_apply]

end TopologyByExample.GoodManifold
end

/-! ## Selected placement avoiding forbidden origins -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- Extend a selected family by empty sets at all unselected indices. -/
def selectedSets {Y : Type*} (J : Set ℕ) (D : J → Set Y) (n : ℕ) : Set Y := by
  classical
  exact if hn : n ∈ J then D ⟨n, hn⟩ else ∅

/-- At a selected index the extension is the original set. -/
@[simp] theorem selectedSets_mem {Y : Type*} (J : Set ℕ) (D : J → Set Y) (i : J) :
    selectedSets J D i.val = D i := by simp [selectedSets, i.property]

/-- At an unselected index the extension is empty. -/
@[simp] theorem selectedSets_notMem {Y : Type*} (J : Set ℕ) (D : J → Set Y)
    {n : ℕ} (hn : n ∉ J) : selectedSets J D n = ∅ := by simp [selectedSets, hn]

/-- Extending by empty sets leaves the union unchanged. -/
theorem iUnion_selectedSets {Y : Type*} (J : Set ℕ) (D : J → Set Y) :
    (⋃ n, selectedSets J D n) = ⋃ i : J, D i := by
  ext y
  constructor
  · intro hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    by_cases h : n ∈ J
    · exact mem_iUnion.mpr ⟨⟨n, h⟩, by simpa [selectedSets, h] using hn⟩
    · simp [selectedSets, h] at hn
  · intro hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨i.val, by simpa using hi⟩

/-- The actual selected supports exclude the closed forbidden set. -/
def selectedOldBands (G : ClubGuessingStarSequence) (a : LimitStage)
    (J : Set ℕ) (F : Set (old a.val)) : ℕ → Set (old a.val) :=
  selectedSets J (fun i ↦ oldBand G a i.val \ F)

/-- Selected supports stay in their actual high bands and avoid every forbidden point. -/
theorem selectedOldBands_subset (G : ClubGuessingStarSequence) (a : LimitStage)
    (J : Set ℕ) (F : Set (old a.val)) (n : ℕ) :
    selectedOldBands G a J F n ⊆ oldBand G a n \ F := by
  by_cases hn : n ∈ J <;> simp [selectedOldBands, selectedSets, hn]

/-- Selected supports retain the precise missing-end shrinkage needed for supported motions. -/
theorem selectedOldBands_shrink (G : ClubGuessingStarSequence) (a : LimitStage)
    (J : Set ℕ) (F : Set (old a.val))
    {U : Set (LongRay × Ioc (0 : ℝ) 1)}
    (hU : U ∈ 𝓝 (cut a.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1))) :
    ∀ᶠ n : ℕ in atTop, selectedOldBands G a J F n ⊆
      (fun p : old a.val ↦ blowdown p.val) ⁻¹' U := by
  filter_upwards [targetBand_shrink G a U hU] with n hn
  intro p hp
  exact hn ((selectedOldBands_subset G a J F n hp).1)

/-- The selected compact tubes, extended by empty sets at unselected ladder indices. -/
def selectedFibreTubes {Y : Type*} {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    (J : Set ℕ) (e : ∀ n, X n ≃ₜ Complex.slitPlane) (t : ℕ → PrueferAttachment.Fibre)
    (j : ∀ n, PrueferAttachment.Attached (e n) → Y) (ε : J → ℝ) : ℕ → Set Y :=
  selectedSets J (fun i ↦ j i.val '' PrueferAttachment.fibreTube (e i.val) (t i.val) (ε i))

attribute [local instance] oldPositiveLimitTopology

/-- Retained charts construct the native placement for an arbitrary selected set of ladder
indices, avoiding a closed forbidden set. The whole selected compact tubes approach the
new origin uniformly; all forbidden points and the central incoming line remain fixed. -/
theorem exists_selected_nativePlacement (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] [T2Space (old a.val)]
    {A : Type*} [TopologicalSpace A] [Countable A]
    {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    (J : Set ℕ) (F : Set (old a.val)) (hF : IsClosed F)
    (e : ∀ n, X n ≃ₜ Complex.slitPlane) (t : ℕ → PrueferAttachment.Fibre)
    (j : ∀ n, PrueferAttachment.Attached (e n) → old a.val)
    (hj : ∀ n, IsOpenEmbedding (j n)) {o : A → old a.val} (ho : IsClosedEmbedding o)
    (hlabel : ∀ n s, j n (PrueferAttachment.fibre (e n) s) =
      ⟨fibrePoint (positiveLadder G a n) s, (G.ladder a).below (n + 1)⟩)
    (havoid : ∀ i : J, ∀ s ≤ t i.val, j i.val (PrueferAttachment.fibre (e i.val) s) ∉ F)
    (hs : IsOpenEmbedding (nativeStripInOld (positiveLimit G a)))
    (hdense : DenseRange (nativeStripInOld (positiveLimit G a)))
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val)) :
    ∃ ε : J → ℝ, ∃ H : old a.val ≃ₜ old a.val, ∃ c : ℝ → ℝ,
      (∀ i : J, 0 < ε i ∧ selectedFibreTubes J e t j ε i.val ⊆ oldBand G a i.val \ F ∧
        IsClopen (o ⁻¹' selectedFibreTubes J e t j ε i.val) ∧
        IsCompact (o ⁻¹' selectedFibreTubes J e t j ε i.val)) ∧
      (∀ n, H '' selectedFibreTubes J e t j ε n ⊆
        range (nativeStripInOld (positiveLimit G a)) ∩ oldBand G a n) ∧
      EqOn H id F ∧ EqOn H id (⋃ n, oldBand G a n)ᶜ ∧
      (∀ a', (∀ n, o a' ∉ selectedFibreTubes J e t j ε n) → H (o a') = o a') ∧
      (∃ K : ℕ → Set (old a.val), (∀ n, IsCompact (K n) ∧ K n ⊆ selectedOldBands G a J F n) ∧
        EqOn H id (⋃ n, K n)ᶜ ∧
        (∀ n, H '' selectedOldBands G a J F n = selectedOldBands G a J F n)) ∧
      Continuous c ∧ (∀ x, 0 ≤ c x) ∧ (∀ x, c x = 0 ↔ x = 0) ∧
      (∀ U ∈ 𝓝 ((0, 1) : ℝ × ℝ), ∀ᶠ n : ℕ in atTop,
        PrueferAttachment.relativeMap c '' movedNativeCoordinates (positiveLimit G a) H
          (selectedFibreTubes J e t j ε n) ⊆ U) ∧
      (∀ r, H (nativeCentralLine (positiveLimit G a) r) =
        nativeCentralLine (positiveLimit G a) r) := by
  let V : J → Set (old a.val) := fun i ↦ oldBand G a i.val \ F
  have hV : ∀ i, IsOpen (V i) := fun i ↦ (isOpen_oldBand G a hπ i.val).sdiff hF
  have hhead : ∀ i : J,
      (j i.val ∘ PrueferAttachment.fibre (e i.val)) '' Iic (t i.val) ⊆ V i := by
    intro i
    rintro _ ⟨s, hst, rfl⟩
    refine ⟨?_, havoid i s hst⟩
    change j i.val (PrueferAttachment.fibre (e i.val) s) ∈ oldBand G a i.val
    rw [hlabel]
    exact fibre_mem_oldBand G a i.val s
  have hloc : LocallyFinite V :=
    ((locallyFinite_oldBand G a hπ).comp_injective Subtype.val_injective).subset
      (fun _ ↦ sdiff_subset)
  have hdis : Pairwise fun i k : J ↦ Disjoint (V i) (V k) := by
    intro i k hik
    exact (pairwise_disjoint_oldBand G a (fun h ↦ hik (Subtype.ext h))).mono
      sdiff_subset sdiff_subset
  obtain ⟨ε, H, hε, hinto, hfix, horigin, K, hK, hfixK, hpres⟩ :=
    PrueferAttachment.exists_simultaneous_fibreTube_compression
      (fun i : J ↦ e i.val) (fun i : J ↦ t i.val) (fun i : J ↦ j i.val)
      (fun i : J ↦ hj i.val) ho V hV hhead hloc hdis hs.isOpen_range hdense
  let D := selectedFibreTubes J e t j ε
  have hD : ∀ n, IsCompact (D n) := by
    intro n
    by_cases hn : n ∈ J
    · simpa [D, selectedFibreTubes, selectedSets, hn] using
        (PrueferAttachment.isCompact_fibreTube (e n) (t n) (ε ⟨n, hn⟩)).image (hj n).continuous
    · simp [D, selectedFibreTubes, hn]
  have hinto' : ∀ n, H '' D n ⊆ range (nativeStripInOld (positiveLimit G a)) ∩ oldBand G a n := by
    intro n
    by_cases hn : n ∈ J
    · have h := hinto ⟨n, hn⟩
      simpa only [D, selectedFibreTubes, selectedSets, dite_eq_left hn] using
        (show H '' (j n '' PrueferAttachment.fibreTube (e n) (t n) (ε ⟨n, hn⟩)) ⊆
          range (nativeStripInOld (positiveLimit G a)) ∩ oldBand G a n from
            fun y hy ↦ ⟨(h hy).1, (h hy).2.1⟩)
    · simp [D, selectedFibreTubes, hn]
  have hfixAll : EqOn H id (⋃ n, oldBand G a n)ᶜ := by
    intro y hy
    apply hfix
    intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact hy (mem_iUnion.mpr ⟨i.val, hi.1⟩)
  obtain ⟨c, hc, hc0, hcz, _, hcontrol, _⟩ :=
    exists_nativePlacement_coefficient G a hs.isEmbedding H D hD hinto'
  refine ⟨ε, H, c, ?_, hinto', ?_, hfixAll, ?_, ⟨selectedSets J K, ?_, ?_, ?_⟩,
    hc, hc0, hcz, ?_, fixed_nativeCentralLine G a hfixAll⟩
  · intro i
    simpa only [selectedFibreTubes, selectedSets_mem] using hε i
  · intro y hy
    apply hfix
    intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact hi.2 hy
  · intro b hb
    apply horigin b
    intro i hi
    apply hb i.val
    simpa only [selectedFibreTubes, selectedSets_mem] using hi
  · intro n
    by_cases hn : n ∈ J
    · simpa [selectedSets, selectedOldBands, hn, V] using hK ⟨n, hn⟩
    · simp [selectedSets, selectedOldBands, hn]
  · simpa only [iUnion_selectedSets] using hfixK
  · intro n
    by_cases hn : n ∈ J
    · simpa [selectedOldBands, selectedSets, hn, V] using hpres ⟨n, hn⟩
    · simp [selectedOldBands, selectedSets, hn]
  · intro U hU
    exact movedNativeCoordinates_relative_shrink G a H D
      (fun n ↦ (hinto' n).trans inter_subset_right) c hc0 hcontrol hU

end TopologyByExample.GoodManifold
end

/-! ## Whole-envelope convergence in the actual native completion -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]

/-- Uniform slit-coordinate control gives uniform whole-envelope containment in every
neighborhood of the actual inserted origin. -/
theorem nativeSlit_envelopes_shrink (hs : IsOpenEmbedding (nativeStripInOld a))
    (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (E : ℕ → Set (old a.val))
    (hinto : ∀ n, H '' E n ⊆ range (nativeStripInOld a))
    (hshrink : ∀ W ∈ 𝓝 ((0, 1) : ℝ × ℝ), ∀ᶠ n : ℕ in atTop,
      relativeMap c '' movedNativeCoordinates a H (E n) ⊆ W)
    {W : Set (nativeSlitData a hs H hπ c hcont hc hzero).Space}
    (hW : W ∈ 𝓝 ((nativeSlitData a hs H hπ c hcont hc hzero).fibre fibreZero)) :
    ∀ᶠ n : ℕ in atTop, (nativeSlitData a hs H hπ c hcont hc hzero).old '' E n ⊆ W := by
  let D := nativeSlitData a hs H hπ c hcont hc hzero
  let e := nativeJoinedChart a hs.isEmbedding H
  let f : (ℝ × ℝ) → D.Space := fun p ↦ D.coordinate.symm (e.symm p).val
  have hf : Continuous f := D.coordinate.symm.continuous.comp
    (continuous_subtypeVal.comp e.symm.continuous)
  have hf0 : f (0, 1) = D.fibre fibreZero := by
    apply D.coordinate.injective
    simp only [f, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_fibre]
    change (e.symm (0, 1)).val = (chartRay e fibreZero).val
    rw [chartRay, verticalRay_zero]
  have hpre : f ⁻¹' W ∈ 𝓝 ((0, 1) : ℝ × ℝ) := by
    apply hf.continuousAt.preimage_mem_nhds
    rwa [hf0]
  filter_upwards [hshrink _ hpre] with n hn
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨u, hu⟩ := hinto n (mem_image_of_mem H hy)
  have huB : nativeStripChart a u ∈ movedNativeCoordinates a H (E n) :=
    ⟨u, ⟨y, hy, hu.symm⟩, rfl⟩
  have hmem := hn (mem_image_of_mem (relativeMap c) huB)
  have he : (e.symm (nativeStripChart a u)).val = y := by
    rw [nativeJoinedChart_symm_val, Homeomorph.symm_apply_apply, hu, H.symm_apply_apply]
  have heq : f (relativeMap c (nativeStripChart a u)) = D.old y := by
    apply D.coordinate.injective
    simp only [f, Homeomorph.apply_symm_apply, SlitCompletion.Data.coordinate_old]
    change (e.symm (relativeMap c (nativeStripChart a u))).val =
      RelativeOpenEmbedding.extend (chartSlit e c) y
    rw [← he, RelativeOpenEmbedding.extend_apply_mem]
    simp only [chartSlit, Homeomorph.apply_symm_apply]
  exact heq ▸ hmem

/-- The selected compact origin traces are exactly the origins in the joined plane.
This uses the actual supported motion, which fixes every unselected origin. -/
theorem joined_origin_trace {A : Type*} (o : A → old a.val)
    (H : old a.val ≃ₜ old a.val) (E : ℕ → Set (old a.val))
    (horigin : ∀ b, o b ∉ range (nativeStripInOld a))
    (hinto : ∀ n, H '' E n ⊆ range (nativeStripInOld a))
    (hfixed : ∀ b, (∀ n, o b ∉ E n) → H (o b) = o b) :
    range o ∩ (H ⁻¹' range (nativeStripInOld a)) = ⋃ n, range o ∩ E n := by
  ext y
  constructor
  · rintro ⟨⟨b, rfl⟩, hb⟩
    by_contra hn
    have hnot : ∀ n, o b ∉ E n := fun n h ↦
      hn (mem_iUnion.mpr ⟨n, ⟨mem_range_self b, h⟩⟩)
    exact horigin b (by simpa only [mem_preimage, hfixed b hnot] using hb)
  · intro hy
    obtain ⟨n, ho, hn⟩ := mem_iUnion.mp hy
    exact ⟨ho, hinto n (mem_image_of_mem H hn)⟩

end TopologyByExample.GoodManifold
end

/-! ## The controls produced by one actual fibre attachment -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

/-- The new-stage controls supplied by the concrete one-fibre completion.
Its coordinate homeomorphism supplies a plane chart whenever the old stage has one. -/
structure AttachmentControl (a : PositiveIndex) [TopologicalSpace (old a.val)]
    (O F : Set (old a.val)) (D : SlitCompletion.Data (old a.val) Fibre) : Prop where
  /-- The original strip remains open with its original topology. -/
  stripEmbedding : IsOpenEmbedding (D.old ∘ nativeStripInOld a)
  /-- The original strip is dense in the completed stage. -/
  stripDense : DenseRange (D.old ∘ nativeStripInOld a)
  /-- The new fibre has a retained standard insertion chart. -/
  fibreChart : ∃ j : Attached planeSlit → D.Space, IsOpenEmbedding j ∧
    ∀ r : Fibre, j (fibre planeSlit r) = D.fibre r
  /-- The literal blowdown is constant at the new cut on the inserted fibre. -/
  blowdownContinuous : Continuous (show D.Space → LongRay × Ioc (0 : ℝ) 1 from
    Sum.elim (fun p ↦ blowdown p.val) (fun _ ↦ nativeEnd a))
  /-- The old origins together with the new origin form a closed set. -/
  originsClosed : IsClosed (insert (D.fibre fibreZero) (D.old '' O))
  /-- The forbidden origins remain closed and therefore can be avoided near the new origin. -/
  forbiddenClosed : IsClosed (D.old '' F)
  /-- The prescribed original central vertical line approaches the new origin. -/
  verticalLimit : Tendsto (D.old ∘ nativeCentralLine a) atTop (𝓝 (D.fibre fibreZero))

variable (a : PositiveIndex) [TopologicalSpace (old a.val)] [T2Space (old a.val)]

/-- All stage controls follow for the actual native completion from the proved motion-end
and compact-origin controls. The conclusion concerns the explicitly defined native completion. -/
theorem nativeSlit_control (hs : IsOpenEmbedding (nativeStripInOld a))
    (hdense : DenseRange (nativeStripInOld a)) (H : old a.val ≃ₜ old a.val)
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0)
    (hend : Tendsto (fun p : ℝ × ℝ ↦
      blowdown ((nativeJoinedChart a hs.isEmbedding H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)))
    (hcentral : ∀ r, H (nativeCentralLine a r) = nativeCentralLine a r)
    {O F : Set (old a.val)} (hO : IsClosed O) (hF : IsClosed F)
    (hFU : F ⊆ (H ⁻¹' range (nativeStripInOld a))ᶜ)
    (C : ℕ → Set (old a.val)) (hC : ∀ n, IsCompact (C n))
    (htrace : O ∩ (H ⁻¹' range (nativeStripInOld a)) = ⋃ n, C n)
    (htail : ∀ W ∈ 𝓝 ((nativeSlitData a hs H hπ c hcont hc hzero).fibre fibreZero),
      ∀ᶠ n : ℕ in atTop, (nativeSlitData a hs H hπ c hcont hc hzero).old '' C n ⊆ W) :
    AttachmentControl a O F (nativeSlitData a hs H hπ c hcont hc hzero) := by
  let D := nativeSlitData a hs H hπ c hcont hc hzero
  let e := nativeJoinedChart a hs.isEmbedding H
  let hU := hs.isOpen_range.preimage H.continuous
  let hfix := nativeJoinedChart_boundaryIdentity a hs.isEmbedding H hπ c hcont hc hzero
  refine ⟨D.isOpenEmbedding_old.comp hs, ?_, ?_,
    continuous_nativeSlit_blowdown a hs H hπ c hcont hc hzero hend, ?_, ?_, ?_⟩
  · exact (denseRange_placed_old hU e c hcont hc hzero hfix).comp hdense
      D.isOpenEmbedding_old.continuous
  · let j : Attached planeSlit → D.Space :=
      fun p ↦ D.coordinate.symm (e.symm (verticalRayChart p)).val
    refine ⟨j, D.coordinate.symm.isOpenEmbedding.comp
      (hU.isOpenEmbedding_subtypeVal.comp
        (e.symm.isOpenEmbedding.comp verticalRayChart.isOpenEmbedding)), ?_⟩
    intro r
    apply D.coordinate.injective
    simp only [j, Homeomorph.apply_symm_apply, verticalRayChart_fibre]
    rfl
  · exact isClosed_placed_origins hU e c hcont hc hzero hfix hO C hC htrace htail
  · apply isClosed_old_image_of_fixed D hF
    intro y hy
    exact RelativeOpenEmbedding.extend_apply_notMem (chartSlit e c) (hFU hy)
  · exact nativeSlit_central_tendsto a hs H hπ c hcont hc hzero hcentral
      (tendsto_height_of_nativeHeight nativeHeight.tendsto_atTop)

end TopologyByExample.GoodManifold
end

/-! ## The concrete positive attachment interface -/

noncomputable section
open Set Order Filter Topology

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The literal set of all origins already present in an old stage. -/
def oldOriginSet (a : Index) : Set (old a) := {p | ∃ b : PositiveIndex, p.val = origin b}

/-- Compact selected fibre tails at the newly inserted origin, when its index is a limit. -/
def NewCompactTail (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : PositiveIndex)
    [TopologicalSpace (old a.val)] (C : SlitCompletion.Data (old a.val) Fibre) : Prop :=
  ∀ h : IsSuccLimit a.val, ∀ K : Set Fibre, IsCompact K →
    ∀ U ∈ 𝓝 (C.fibre icoZero), ∃ k : ℕ, ∀ n ≥ k, Active G S ⟨a.val, h⟩ n →
      (fun r : Fibre ↦ C.old ⟨fibrePoint (positiveLadder G ⟨a.val, h⟩ n) r,
        (G.ladder ⟨a.val, h⟩).below (n + 1)⟩) '' K ⊆ U

/-- Actual completion data and the proved new-origin controls for one positive stage. -/
structure PositiveAttachment (G : ClubGuessingStarSequence) (S : StationaryLevels)
    (a : PositiveIndex) [TopologicalSpace (old a.val)] where
  /-- The explicitly constructed completion. -/
  completion : SlitCompletion.Data (old a.val) Fibre
  /-- The old origins excluded near the new origin. -/
  forbidden : Set (old a.val)
  /-- The geometric control supplied by the concrete native slit construction. -/
  control : AttachmentControl a (oldOriginSet a.val) forbidden completion
  /-- Every old origin of rank at least the new rank belongs to the forbidden set. -/
  rankCover : ∀ b : PositiveIndex, ∀ hb : b.val < a.val, S.level a.val ≤ S.level b.val →
    (⟨origin b, hb⟩ : old a.val) ∈ forbidden
  /-- Compact old fibre pieces converge along the selected ladder when the new index is a limit. -/
  compactTail : NewCompactTail G S a completion

end TopologyByExample.GoodManifold
end

/-! ## Retaining every local control after an actual positive attachment -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]
  (C : SlitCompletion.Data (old a.val) Fibre)

/-- The literal origin set is precisely the transported old origins together with the new one. -/
theorem completed_originSet :
    (completedStageHomeomorph a C).symm ''
      insert (C.fibre icoZero) (C.old '' oldOriginSet a.val) =
        {p : CompletedStage a C | ∃ b : PositiveIndex, p.val = origin b} := by
  ext p
  constructor
  · rintro ⟨q, hq, rfl⟩
    rcases hq with rfl | ⟨r, ⟨b, hb⟩, rfl⟩
    · exact ⟨a, rfl⟩
    · exact ⟨b, hb⟩
  · rintro ⟨b, hb⟩
    have hba : b.val ≤ a.val := by
      have hp := p.property
      rw [hb] at hp
      exact hp
    rcases hba.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      exact ⟨C.fibre icoZero, Or.inl rfl, Subtype.ext hb.symm⟩
    · let q : old a.val := ⟨origin b, hlt⟩
      exact ⟨C.old q, Or.inr ⟨q, ⟨b, rfl⟩, rfl⟩, Subtype.ext hb.symm⟩

/-- Blowdown on the transported carrier is the literal sum blowdown. -/
theorem completed_blowdown (p : C.Space) :
    blowdown ((completedStageHomeomorph a C).symm p).val =
      Sum.elim (fun q : old a.val ↦ blowdown q.val) (fun _ : Fibre ↦ nativeEnd a) p := by
  cases p <;> rfl

/-- The actual attachment extends every previously proved local control. -/
theorem localControl_of_positiveAttachment
    (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : PositiveIndex)
    (t : ∀ b, b < a.val → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a.val), LocalControl G S b (t b hb))
    (hc : CoherentBefore a.val t) :
    letI : TopologicalSpace (old a.val) :=
      inferInstanceAs (TopologicalSpace (earlierStages G S a.val t ht hc).Old)
    ∀ Q : PositiveAttachment G S a,
      LocalControl G S a.val (completedStageTopology a Q.completion) := by
  let D := earlierStages G S a.val t ht hc
  let : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace D.Old)
  intro Q
  let C := Q.completion
  let : TopologicalSpace (stage a.val) := completedStageTopology a C
  let e := completedStageHomeomorph a C
  let inc : D.Old → stage a.val := fun p ↦ ⟨p.val, old_subset_stage a.val p.property⟩
  have hi : IsOpenEmbedding inc := isOpenEmbedding_completed_old a C
  let prev (b : Index) (hb : b < a.val) : D.Stage ⟨b, hb⟩ → stage a.val :=
    inc ∘ D.piece (some ⟨b, hb⟩)
  have hpemb (b : Index) (hb : b < a.val) : IsOpenEmbedding (prev b hb) :=
    hi.comp (D.isOpenEmbedding_piece (some ⟨b, hb⟩))
  refine {
    plane := ⟨completedStageChart a C (Classical.choice (D.nonempty_homeomorph_old a.property))⟩
    stripEmbedding := ?_
    stripDense := ?_
    blowdownContinuous := ?_
    originsClosed := ?_
    lowerOriginNeighbourhood := ?_
    fibreCharts := ?_
    verticalLimit := ?_
    compactTail := ?_ }
  · exact e.symm.isOpenEmbedding.comp Q.control.stripEmbedding
  · exact e.symm.surjective.denseRange.comp Q.control.stripDense e.symm.continuous
  · have hh := Q.control.blowdownContinuous.comp e.continuous
    apply hh.congr
    intro p
    symm
    exact (congrArg (fun q : CompletedStage a C ↦ blowdown q.val)
      (e.symm_apply_apply p)).symm.trans (completed_blowdown a C (e p))
  · exact (completed_originSet a C) ▸ e.symm.isClosedMap _ Q.control.originsClosed
  · intro b hb
    rcases hb.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      let U : Set (stage a.val) := e ⁻¹' (C.old '' Q.forbidden)ᶜ
      refine ⟨U, Q.control.forbiddenClosed.isOpen_compl.preimage e.continuous, ?_, ?_⟩
      · change e (stageOriginPoint a.val a le_rfl) ∉ C.old '' Q.forbidden
        have he : e (stageOriginPoint a.val a le_rfl) = C.fibre icoZero :=
          completedStageHomeomorph_fibre a C icoZero
        rintro ⟨p, _, hp⟩
        have h := hp.trans he
        change Sum.inl _ = Sum.inr _ at h
        cases h
      · intro b hb hU
        rcases hb.eq_or_lt with heq | hlt
        · exact Or.inl (Subtype.ext heq)
        · apply Or.inr
          by_contra hn
          have hF := Q.rankCover b hlt (le_of_not_gt hn)
          apply hU
          refine ⟨⟨origin b, hlt⟩, hF, ?_⟩
          exact (completedStageHomeomorph_old a C ⟨origin b, hlt⟩).symm
    · obtain ⟨V, hV, hbV, hlow⟩ := (ht b.val hlt).lowerOriginNeighbourhood b le_rfl
      refine ⟨prev b.val hlt '' V, (hpemb b.val hlt).isOpenMap V hV,
        ⟨stageOriginPoint b.val b le_rfl, hbV, rfl⟩, ?_⟩
      intro c hca hcV
      obtain ⟨p, hp, he⟩ := hcV
      have hep : p.val = origin c := congrArg (fun p : stage a.val ↦ p.val) he
      have hcb : c.val ≤ b.val := by
        have hs := p.property
        rw [hep] at hs
        exact hs
      apply hlow c hcb
      have he' : stageOriginPoint b.val c hcb = p := Subtype.ext hep.symm
      rwa [he']
  · intro b hb
    rcases hb.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      obtain ⟨j, hj, hf⟩ := Q.control.fibreChart
      refine ⟨e.symm ∘ j, e.symm.isOpenEmbedding.comp hj, ?_⟩
      intro r
      exact congrArg e.symm (hf r)
    · obtain ⟨j, hj, hf⟩ := (ht b.val hlt).fibreCharts b le_rfl
      refine ⟨prev b.val hlt ∘ j, (hpemb b.val hlt).comp hj, ?_⟩
      intro r
      exact congrArg (prev b.val hlt) (hf r)
  · intro b hb
    rcases hb.eq_or_lt with heq | hlt
    · have he : b = a := Subtype.ext heq
      subst b
      exact e.symm.continuous.continuousAt.tendsto.comp Q.control.verticalLimit
    · let := t b.val hlt
      exact (hpemb b.val hlt).continuous.continuousAt.tendsto.comp
        ((ht b.val hlt).verticalLimit b le_rfl)
  · intro b hb K hK U hU
    rcases hb.eq_or_lt with heq | hlt
    · have hlim : IsSuccLimit a.val := heq ▸ b.property
      have hb' : b = (⟨a.val, hlim⟩ : LimitStage) := Subtype.ext heq
      subst b
      have hpre : e.symm ⁻¹' U ∈ 𝓝 (C.fibre icoZero) :=
        e.symm.continuous.continuousAt.preimage_mem_nhds hU
      obtain ⟨k, hk⟩ := Q.compactTail hlim K hK _ hpre
      refine ⟨k, fun n hn ha ↦ ?_⟩
      rintro _ ⟨r, hr, rfl⟩
      exact hk n hn ha ⟨r, hr, rfl⟩
    · let := t b.val hlt
      have hpre : prev b.val hlt ⁻¹' U ∈
          𝓝 (stageOriginPoint b.val (positiveLimit G b) le_rfl) :=
        (hpemb b.val hlt).continuous.continuousAt.preimage_mem_nhds hU
      obtain ⟨k, hk⟩ := (ht b.val hlt).compactTail b le_rfl K hK _ hpre
      refine ⟨k, fun n hn ha ↦ ?_⟩
      rintro _ ⟨r, hr, rfl⟩
      exact hk n hn ha ⟨r, hr, rfl⟩

/-- Every earlier completed stage remains open after the actual positive attachment. -/
theorem isOpenEmbedding_earlier_completed
    (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : PositiveIndex)
    (t : ∀ b, b < a.val → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a.val), LocalControl G S b (t b hb))
    (hc : CoherentBefore a.val t) :
    letI : TopologicalSpace (old a.val) :=
      inferInstanceAs (TopologicalSpace (earlierStages G S a.val t ht hc).Old)
    ∀ Q : PositiveAttachment G S a, ∀ b (hb : b < a.val),
      @IsOpenEmbedding (stage b) (stage a.val) (t b hb)
        (completedStageTopology a Q.completion)
        (fun p ↦ ⟨p.val, monotone_stage hb.le p.property⟩) := by
  let D := earlierStages G S a.val t ht hc
  let : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace D.Old)
  intro Q b hb
  let := completedStageTopology a Q.completion
  exact (isOpenEmbedding_completed_old a Q.completion).comp
    (D.isOpenEmbedding_piece (some ⟨b, hb⟩))

end TopologyByExample.GoodManifold
end

/-! ## Constructing a controlled attachment at a limit stage -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics PrueferAttachment

attribute [local instance] oldPositiveLimitTopology

/-- The literal earlier fibre at one positive ladder point, in the old-stage carrier. -/
def oldLadderFibre (G : ClubGuessingStarSequence) (a : LimitStage) (n : ℕ)
    (s : Fibre) : old a.val :=
  ⟨fibrePoint (positiveLadder G a n) s, (G.ladder a).below (n + 1)⟩

/-- The actual controlled one-fibre attachment at a limit stage. The hypotheses concern
only already constructed old-stage topology and retained charts; the new topology,
ambient placement, and compact-tail behavior are constructed in the proof. -/
theorem exists_selected_attachment (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] [T2Space (old a.val)]
    {A : Type*} [TopologicalSpace A] [Countable A]
    (J : Set ℕ) (F : Set (old a.val)) (hF : IsClosed F)
    (j : ℕ → Attached planeSlit → old a.val) (hj : ∀ n, IsOpenEmbedding (j n))
    {o : A → old a.val} (ho : IsClosedEmbedding o)
    (hlabel : ∀ n s, j n (fibre planeSlit s) = oldLadderFibre G a n s)
    (havoid : ∀ i : J, ∀ s : Fibre, oldLadderFibre G a i.val s ∉ F)
    (hs : IsOpenEmbedding (nativeStripInOld (positiveLimit G a)))
    (hdense : DenseRange (nativeStripInOld (positiveLimit G a)))
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (horigin : ∀ b, o b ∉ range (nativeStripInOld (positiveLimit G a)))
    (hFM : F ⊆ (range (nativeStripInOld (positiveLimit G a)))ᶜ) :
    ∃ D : SlitCompletion.Data (old a.val) Fibre,
      AttachmentControl (positiveLimit G a) (range o) F D ∧
      ∀ K : Set Fibre, IsCompact K → ∀ W ∈ 𝓝 (D.fibre fibreZero),
        ∀ᶠ n : ℕ in atTop, n ∈ J → (D.old ∘ oldLadderFibre G a n) '' K ⊆ W := by
  let : T2Space (old (positiveLimit G a).val) := inferInstanceAs (T2Space (old a.val))
  obtain ⟨ε, H, c, hε, hinto, hfixF, _, horigfix, ⟨K, hK, hfixK, hpres⟩,
      hcont, hc, hzero, hshrink, hcentral⟩ :=
    exists_selected_nativePlacement G a J F hF (fun _ ↦ planeSlit) exhaustingHead j hj ho
      hlabel (fun i s _ ↦ by rw [hlabel]; exact havoid i s) hs hdense hπ
  let E := selectedFibreTubes J (fun _ ↦ planeSlit) exhaustingHead j ε
  let D := nativeSlitData (positiveLimit G a) hs H hπ c hcont hc hzero
  have hE : ∀ n, IsCompact (E n) := by
    intro n
    by_cases hn : n ∈ J
    · simpa only [E, selectedFibreTubes, selectedSets, dite_eq_left hn] using
        (isCompact_fibreTube planeSlit (exhaustingHead n) (ε ⟨n, hn⟩)).image (hj n).continuous
    · simp [E, selectedFibreTubes, hn]
  have hintoM : ∀ n, H '' E n ⊆ range (nativeStripInOld (positiveLimit G a)) :=
    fun n ↦ (hinto n).trans inter_subset_left
  have htailE : ∀ W ∈ 𝓝 (D.fibre fibreZero), ∀ᶠ n : ℕ in atTop, D.old '' E n ⊆ W :=
    fun _ hW ↦ nativeSlit_envelopes_shrink (positiveLimit G a) hs H hπ c hcont hc hzero
      E hintoM hshrink hW
  have hend := nativeJoinedChart_end (positiveLimit G a) hs.isEmbedding H hπ K
    (selectedOldBands G a J F) (fun n ↦ (hK n).1) (fun n ↦ (hK n).2)
    (fun _ hW ↦ selectedOldBands_shrink G a J F hW) hfixK hpres
  have hFU : F ⊆ (H ⁻¹' range (nativeStripInOld (positiveLimit G a)))ᶜ := by
    intro y hy hmem
    exact hFM hy (by simpa only [mem_preimage, hfixF hy, id_eq] using hmem)
  have htrace := joined_origin_trace (positiveLimit G a) o H E horigin hintoM horigfix
  have hcontrol : AttachmentControl (positiveLimit G a) (range o) F D := by
    apply nativeSlit_control (positiveLimit G a) hs hdense H hπ c hcont hc hzero hend hcentral
      ho.isClosed_range hF hFU (fun n ↦ range o ∩ E n)
      (fun n ↦ (hE n).inter_left ho.isClosed_range) htrace
    intro W hW
    filter_upwards [htailE W hW] with n hn
    exact (image_mono inter_subset_right).trans hn
  refine ⟨D, hcontrol, ?_⟩
  intro L hL W hW
  apply compactTail_of_cofinal_heads_selected
    (fun n ↦ D.old ∘ oldLadderFibre G a n) exhaustingHead (D.fibre fibreZero)
    (fun n ↦ n ∈ J) cofinal_exhaustingHead ?_ hL hW
  intro V hV
  filter_upwards [htailE V hV] with n hn hactive
  rintro _ ⟨s, hs, rfl⟩
  apply hn
  refine ⟨oldLadderFibre G a n s, ?_, rfl⟩
  change oldLadderFibre G a n s ∈ selectedFibreTubes J (fun _ ↦ planeSlit) exhaustingHead j ε n
  rw [selectedFibreTubes, selectedSets_mem J _ (⟨n, hactive⟩ : J)]
  rw [← hlabel n s]
  apply mem_image_of_mem
  exact interior_subset (fibre_initial_subset_interior_tube planeSlit (exhaustingHead n)
    (hε ⟨n, hactive⟩).1 ⟨s, hs, rfl⟩)

end TopologyByExample.GoodManifold
end

/-! ## A fibre attachment with no selected old fibres -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open PrueferAttachment

/-- The actual empty-selection attachment at any positive cut, in particular at a
successor stage. No motion or ambient extension is supplied as a hypothesis. -/
theorem exists_unselected_attachment (a : PositiveIndex)
    [TopologicalSpace (old a.val)] [T2Space (old a.val)]
    (hs : IsOpenEmbedding (nativeStripInOld a))
    (hdense : DenseRange (nativeStripInOld a))
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    {O : Set (old a.val)} (hO : IsClosed O)
    (hOM : O ⊆ (range (nativeStripInOld a))ᶜ) :
    ∃ D : SlitCompletion.Data (old a.val) Fibre, AttachmentControl a O O D := by
  let H := Homeomorph.refl (old a.val)
  let c := fun x : ℝ ↦ |x|
  have hcont : Continuous c := continuous_abs
  have hc : ∀ x, 0 ≤ c x := abs_nonneg
  have hzero : ∀ x, c x = 0 ↔ x = 0 := fun _ ↦ abs_eq_zero
  let D := nativeSlitData a hs H hπ c hcont hc hzero
  have hend : Tendsto (fun p : ℝ × ℝ ↦
      blowdown ((nativeJoinedChart a hs.isEmbedding H).symm p).val.val)
      ((𝓝 (0 : ℝ)) ×ˢ atTop) (𝓝 (nativeEnd a)) := by
    simpa only [nativeJoinedChart_symm_val, H, Homeomorph.refl_symm,
      Homeomorph.refl_apply, id_eq] using nativeStripChart_end a
  refine ⟨D, nativeSlit_control a hs hdense H hπ c hcont hc hzero hend
    (fun _ ↦ rfl) hO hO hOM (fun _ ↦ ∅) (fun _ ↦ isCompact_empty) ?_ ?_⟩
  · simp only [H, Homeomorph.refl_apply, preimage_id_eq, iUnion_empty]
    exact disjoint_iff_inter_eq_empty.mp (disjoint_left.mpr fun y hy hyM ↦ hOM hy hyM)
  · intro W _
    exact Eventually.of_forall fun _ ↦ by simp

end TopologyByExample.GoodManifold
end

/-! ## Constructing an attachment from coherent earlier stages -/

noncomputable section
open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics PrueferAttachment

/-- A literal old origin never belongs to the original strip parametrization. -/
theorem oldOrigin_not_mem_native (a : PositiveIndex) (D : EarlierStages a.val)
    (b : OldOriginIndex a.val) : D.oldOrigin b ∉ range (nativeStripInOld a) := by
  rintro ⟨p, hp⟩
  have he : (p.2 : ℝ) = 1 := congrArg (fun y : old a.val ↦ height y.val) hp
  exact (ne_of_lt p.2.property.2) he

/-- Every coherent family of controlled earlier stages admits an actual controlled positive
attachment. All topology, chart, support, and compact-tail hypotheses are discharged here. -/
theorem exists_positiveAttachment_of_earlier (G : ClubGuessingStarSequence)
    (S : StationaryLevels) (a : PositiveIndex)
    (t : ∀ b, b < a.val → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a.val), LocalControl G S b (t b hb))
    (hcoh : CoherentBefore a.val t) :
    let E := earlierStages G S a.val t ht hcoh
    letI : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace E.Old)
    Nonempty (PositiveAttachment G S a) := by
  let E := earlierStages G S a.val t ht hcoh
  let : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace E.Old)
  let eOld := Classical.choice (E.nonempty_homeomorph_old a.property)
  let : T2Space (old a.val) := eOld.isEmbedding.t2Space
  let : TopologicalSpace (OldOriginIndex a.val) :=
    TopologicalSpace.induced E.oldOrigin inferInstance
  have hs : IsOpenEmbedding (nativeStripInOld a) := E.isOpenEmbedding_piece none
  have hdense : DenseRange (nativeStripInOld a) :=
    LocalControl.denseRange_old_strip G S a.val t ht hcoh
  have hπ : Continuous (fun p : old a.val ↦ blowdown p.val) :=
    LocalControl.continuous_old_blowdown G S a.val t ht hcoh
  have ho : IsClosedEmbedding E.oldOrigin :=
    LocalControl.isClosedEmbedding_oldOrigin G S a.val t ht hcoh
  have hO : range E.oldOrigin = oldOriginSet a.val :=
    LocalControl.range_oldOrigin G S a.val t ht hcoh
  have horigin : ∀ b, E.oldOrigin b ∉ range (nativeStripInOld a) :=
    oldOrigin_not_mem_native a E
  by_cases hlim : IsSuccLimit a.val
  · let J : Set ℕ := {n | Active G S ⟨a.val, hlim⟩ n}
    let F := E.oldOrigin '' {q : OldOriginIndex a.val | S.level a.val ≤ S.level q.val.val}
    have hF : IsClosed F := LocalControl.isClosed_old_upper_rank G S a.val t ht hcoh _
    choose j hj hlabel using fun n ↦
      LocalControl.old_fibre_chart G S a.val t ht hcoh
        ⟨positiveLadder G ⟨a.val, hlim⟩ n, (G.ladder ⟨a.val, hlim⟩).below (n + 1)⟩
    have havoid : ∀ i : J, ∀ s : Fibre, oldLadderFibre G ⟨a.val, hlim⟩ i.val s ∉ F := by
      intro i s
      apply LocalControl.old_fibre_avoids_upper_rank G S a.val t ht hcoh (S.level a.val)
        ⟨positiveLadder G ⟨a.val, hlim⟩ i.val, (G.ladder ⟨a.val, hlim⟩).below (i.val + 1)⟩
      have hi := i.property
      change S.level ((G.ladder ⟨a.val, hlim⟩).point (i.val + 1)) + 1 = S.level a.val at hi
      change S.level ((G.ladder ⟨a.val, hlim⟩).point (i.val + 1)) < S.level a.val
      omega
    have hFM : F ⊆ (range (nativeStripInOld a))ᶜ := by
      rintro _ ⟨q, _, rfl⟩
      exact horigin q
    obtain ⟨C, hC, htail⟩ := @exists_selected_attachment G ⟨a.val, hlim⟩
      (inferInstanceAs (TopologicalSpace E.Old)) eOld.isEmbedding.t2Space
      (OldOriginIndex a.val) (TopologicalSpace.induced E.oldOrigin inferInstance) inferInstance
      J F hF j hj E.oldOrigin ho hlabel havoid hs hdense hπ horigin hFM
    refine ⟨⟨C, F, ?_, ?_, ?_⟩⟩
    · rw [← hO]
      exact hC
    · intro q hq hlevel
      exact ⟨⟨q, hq⟩, hlevel, rfl⟩
    · intro h K hK U hU
      obtain ⟨k, hk⟩ := eventually_atTop.mp (htail K hK U hU)
      refine ⟨k, ?_⟩
      intro n hn hactive
      exact hk n hn hactive
  · have hOM : oldOriginSet a.val ⊆ (range (nativeStripInOld a))ᶜ := by
      rw [← hO]
      rintro _ ⟨q, rfl⟩
      exact horigin q
    obtain ⟨C, hC⟩ := exists_unselected_attachment a hs hdense hπ (hO ▸ ho.isClosed_range) hOM
    refine ⟨⟨C, oldOriginSet a.val, hC, ?_, ?_⟩⟩
    · intro q hq _
      exact ⟨q, rfl⟩
    · intro h
      exact (hlim h).elim

end TopologyByExample.GoodManifold
end

/-! ## The constructed controlled Dowker manifold -/

noncomputable section
open Set Order Topology

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The actual initial and positive constructions extend every coherent controlled history. -/
theorem localControl_hasStageExtension (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    HasStageExtension (LocalControl G S) := by
  intro a t ht hc
  by_cases ha : a = zero
  · subst a
    refine ⟨initialTopology, initialLocalControl G S, ?_⟩
    intro b hb
    exact ((not_lt_of_ge (zero_le b)) hb).elim
  · let a' : PositiveIndex := ⟨a, lt_of_le_of_ne (zero_le a) (Ne.symm ha)⟩
    let D := earlierStages G S a t ht hc
    let : TopologicalSpace (old a) := inferInstanceAs (TopologicalSpace D.Old)
    obtain ⟨Q⟩ := exists_positiveAttachment_of_earlier G S a' t ht hc
    exact ⟨completedStageTopology a' Q.completion,
      localControl_of_positiveAttachment G S a' t ht hc Q,
      isOpenEmbedding_earlier_completed G S a' t ht hc Q⟩

/-- Actual controlled stage topologies exist simultaneously at every countable ordinal. -/
theorem exists_controlled_topologies (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    ∃ t : ∀ a : Index, TopologicalSpace (stage a), (∀ a, LocalControl G S a (t a)) ∧
      ∀ a b (hab : a ≤ b), @IsOpenEmbedding (stage a) (stage b) (t a) (t b)
        (fun p ↦ ⟨p.val, monotone_stage hab p.property⟩) :=
  (localControl_hasStageExtension G S).exists_coherent_topologies

/-- The constructed family retains both the surface controls and every stage control. -/
theorem exists_surface_with_stages (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    ∃ D : StageData, ∃ P : OriginProfile G S,
      SurfaceControl D P ∧ ∀ a, LocalControl G S a (D.topology a) := by
  obtain ⟨t, ht, hc⟩ := exists_controlled_topologies G S
  exact ⟨controlledStageData G S t ht hc, (LocalControl.inducedOriginControl G S t ht hc).profile,
    LocalControl.surfaceControl G S t ht hc, ht⟩

/-- The actual stage family and its induced origin profile satisfy every surface control. -/
theorem exists_controlled_surface (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    ∃ D : StageData, ∃ P : OriginProfile G S, SurfaceControl D P := by
  obtain ⟨D, P, H, _⟩ := exists_surface_with_stages G S
  exact ⟨D, P, H⟩

/-- The constructed stage family, selected from the proved simultaneous construction. -/
def constructedStages (G : ClubGuessingStarSequence) (S : StationaryLevels) : StageData :=
  Classical.choose (exists_surface_with_stages G S)

/-- The actual origin profile in the selected construction. -/
def constructedOriginProfile (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    OriginProfile G S := Classical.choose (Classical.choose_spec (exists_surface_with_stages G S))

/-- All controls hold for the selected actual construction. -/
theorem constructedSurfaceControl (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    SurfaceControl (constructedStages G S) (constructedOriginProfile G S) :=
  (Classical.choose_spec (Classical.choose_spec (exists_surface_with_stages G S))).1

/-- Local plane charts, density of the original strip and the attached interval
charts survive in the selected stage topologies. -/
theorem constructedLocalControl (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    ∀ a, LocalControl G S a ((constructedStages G S).topology a) :=
  (Classical.choose_spec (Classical.choose_spec (exists_surface_with_stages G S))).2

/-- Good's manifold under the precise club-guessing principle. -/
abbrev Space (h : ClubGuessingStar) :=
  (constructedStages (Classical.choice h) stationaryLevels).Space

/-- The proved control of Good's manifold, with no topological existence hypothesis. -/
theorem space_control (h : ClubGuessingStar) :
    SurfaceControl (constructedStages (Classical.choice h) stationaryLevels)
      (constructedOriginProfile (Classical.choice h) stationaryLevels) :=
  constructedSurfaceControl (Classical.choice h) stationaryLevels

end TopologyByExample.GoodManifold
end

/-! ## The properties of the constructed Good manifold -/

noncomputable section
namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable (h : ClubGuessingStar)

/-- The constructed manifold is normal. -/
theorem normalSpace : NormalSpace (Space h) := (space_control h).normalSpace

/-- The constructed manifold is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (Space h) :=
  (space_control h).toOriginStageData.not_completelyNormalSpace

/-- The constructed manifold is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace (Space h) :=
  (space_control h).toOriginStageData.not_countablyMetacompactSpace

/-- The constructed manifold has more than one point. -/
instance : Nontrivial (Space h) := by
  apply not_subsingleton_iff_nontrivial.mp
  intro hs
  exact not_completelyNormalSpace h inferInstance

/-- Six direct facts determine the manifold's connectedness, separation and covering profile. -/
theorem study_facts :
    T2Space (Space h) ∧ NormalSpace (Space h) ∧ ¬CompletelyNormalSpace (Space h) ∧
    InjectivelyPathConnectedSpace (Space h) ∧ LocallyInjectivelyPathConnectedSpace (Space h) ∧
    ¬CountablyMetacompactSpace (Space h) :=
  (space_control h).study_facts

end TopologyByExample.GoodManifold
end
