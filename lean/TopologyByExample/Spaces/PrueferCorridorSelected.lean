/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferCorridorPlacement

/-!
# Selected placement avoiding forbidden origins

Only the selected ladder fibres are moved. Their open supports are the actual
high bands minus a prescribed closed forbidden set, and every unselected term
is extended by the empty set. Thus the quantitative placement preserves all
forbidden origins while retaining compact supports and the missing-end control.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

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
