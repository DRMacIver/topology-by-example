/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.NumberTheory.Real.Irrational
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableMetricHedgehog
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.IrrationalCoordinateArcs
public import TopologyByExample.Spaces.IrrationalCoordinateCategory
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Theorems.BiconnectedBridgeTreeBasic
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.Consolidated.Sweep30Part03
public import TopologyByExample.Theorems.HewittBaseCondensation
public import TopologyByExample.Theorems.HewittTPDCondensation
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.SolenoidProducts

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Sweep30Part04`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Sweep30BConstructions.lean
section _Consolidated_001

/-!
# Shared construction lemmas for SWEEP30 worker B

This module collects reusable arguments for the bridge-tree, Hewitt-condensation, and
`ScatteredOmegaOneInterval` families:
* `biconnectedBridgeTree_not_countablyCompactSpace`: global apexes form an infinite closed
  discrete subset of `BiconnectedBridgeTree B`;
* `biconnectedBridgeTree_not_separableSpace_of_uncountable`: strict descendant subtrees of
  distinct base points form pairwise disjoint nonempty open sets;
* `hewittBaseCondensation_not_separableSpace` and `hewittTPDCondensation_not_separableSpace`:
  closing a countable set under anchor indices leaves a nonempty open set of unvisited corkscrew
  copies disjoint from it;
* `hewittBaseCondensation_not_countablyCompactSpace`: picking one ordinary point per corkscrew
  copy yields an infinite closed discrete subset;
* `scatteredOmegaOneInterval_countable_of_isCompact`: by well-founded induction on an ordinal
  upper bound, every compact subset of `ScatteredOmegaOneInterval` is countable.

These are short standard arguments; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

open TopologyByExample
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-! ### `BiconnectedBridgeTree` obstructions -/

/-- `BiconnectedBridgeTree B` is never countably compact: every subset of the global apexes is
closed. -/
theorem biconnectedBridgeTree_not_countablyCompactSpace {B : Type} [TopologicalSpace B] :
    ¬CountablyCompactSpace (BiconnectedBridgeTree B) := by
  intro _
  have hfin : (range (BiconnectedBridgeTree.apex (B := B))).Finite := by
    refine finite_of_forall_isClosed fun T hT ↦ ?_
    have hTeq : T = BiconnectedBridgeTree.apex '' (BiconnectedBridgeTree.apex ⁻¹' T) :=
      (image_preimage_eq_iff.2 hT).symm
    rw [hTeq]
    exact BiconnectedBridgeTree.isClosed_apex_image _
  exact Set.infinite_range_of_injective BiconnectedBridgeTree.apex_injective hfin

/-- The root base point (if any) of a node in `BiconnectedBridgeTree B`. -/
private def bridgeRoot {B : Type} : BiconnectedBridgeTree B → Option B
  | .apex _ => none
  | .base b => some b
  | .child w _ => bridgeRoot w

/-- A concrete ordinary point of `BiconnectedBridge.Space`. -/
private def witnessBridgeOrd : BiconnectedBridge.Ord :=
  ⟨BiconnectedBridge.slice 0 BiconnectedBridge.p,
    fun h ↦ BiconnectedBridge.neg_notMem_row 0
      (h ▸ (BiconnectedBridge.range_slice 0 ▸ mem_range_self BiconnectedBridge.p)),
    fun _ h ↦ BiconnectedBridge.p_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩

/-- `BiconnectedBridgeTree B` is not separable whenever `B` is uncountable: the strict descendant
subtrees of distinct base points form pairwise disjoint nonempty open sets. -/
theorem biconnectedBridgeTree_not_separableSpace_of_uncountable {B : Type} [TopologicalSpace B]
    (hB : ¬Countable B) : ¬SeparableSpace (BiconnectedBridgeTree B) := by
  let U (b : B) : Set (BiconnectedBridgeTree B) :=
    { x | bridgeRoot x = some b ∧ x ≠ .base b }
  refine not_separableSpace_of_pairwiseDisjoint_open hB U (fun b ↦ ?_) (fun b ↦ ?_) ?_
  · rw [BiconnectedBridgeTree.isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have hpre : BiconnectedBridgeTree.base ⁻¹' U b = ∅ := by
        ext c
        simp [U, bridgeRoot]
      rw [hpre]
      exact isOpen_empty
    · by_cases hw : bridgeRoot w = some b
      · rw [← isClosed_compl_iff]
        refine BiconnectedBridge.isClosed_of_subset_ports fun x hx ↦ ?_
        rw [mem_compl_iff, BiconnectedBridgeTree.mem_copy_preimage] at hx
        rcases BiconnectedBridgeTree.bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · exact Or.inl rfl
        · exact Or.inr (mem_range_self n)
        · exfalso
          exact hx (Or.inr (Or.inr ⟨p, rfl, hw, fun h ↦ by cases h⟩))
      · have hpre : BiconnectedBridgeTree.copy w ⁻¹' U b = ∅ := by
          ext x
          rw [BiconnectedBridgeTree.mem_copy_preimage, mem_empty_iff_false, iff_false]
          rintro (⟨_, hwU⟩ | ⟨n, _, hnU⟩ | ⟨p, _, hpU⟩)
          · exact hw hwU.1
          · cases hnU.1
          · exact hw hpU.1
        rw [hpre]
        exact isOpen_empty
  · exact ⟨.child (.base b) witnessBridgeOrd, rfl, fun h ↦ by cases h⟩
  · intro b₁ b₂ hne
    rw [disjoint_left]
    rintro x ⟨h1, _⟩ ⟨h2, _⟩
    exact hne (Option.some.inj (h1.symm.trans h2))

/-! ### `HewittBaseCondensation` and `HewittTPDCondensation` obstructions -/

/-- The corkscrew copy index of a point in `HewittBaseCondensation.Condensed B attach`, if it is
not a base point. -/
private def hewittBaseIdx {B : Type} {attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B ×
    HewittBaseCondensation.RawPoint B}
    (x : HewittBaseCondensation.Condensed B attach) : Option (B ⊕ ℝ) :=
  match x.toRaw with
  | .base _ => none
  | .cork i _ _ => some i

/-- `HewittBaseCondensation.Condensed B attach` is never separable (for any `B` and `attach`). -/
theorem hewittBaseCondensation_not_separableSpace {B : Type} [TopologicalSpace B]
    (attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B × HewittBaseCondensation.RawPoint B) :
    ¬SeparableSpace (HewittBaseCondensation.Condensed B attach) := by
  open HewittBaseCondensation in
  intro _
  obtain ⟨D, hDcount, hDdense⟩ := exists_countable_dense (Condensed B attach)
  let J : ℕ → Set (B ⊕ ℝ) := Nat.rec
    { i | ∃ x ∈ D, hewittBaseIdx x = some i }
    (fun _ prev ↦ { i | ∃ j ∈ prev, ∃ b : Bool, hewittBaseIdx (anchor attach j b) = some i })
  have hJcount : ∀ n, (J n).Countable := by
    intro n
    induction n with
    | zero =>
      have hsub : J 0 ⊆ (fun o : Option (B ⊕ ℝ) ↦ o.elim (Sum.inr 0) id) ''
          (hewittBaseIdx '' D) := by
        rintro i ⟨x, hxD, hxi⟩
        exact ⟨some i, ⟨x, hxD, hxi⟩, rfl⟩
      exact ((hDcount.image hewittBaseIdx).image _).mono hsub
    | succ n ih =>
      let f : (B ⊕ ℝ) × Bool → Option (B ⊕ ℝ) := fun p ↦ hewittBaseIdx (anchor attach p.1 p.2)
      have hprod : (J n ×ˢ (univ : Set Bool)).Countable := ih.prod Set.countable_univ
      have hsub : J (n + 1) ⊆ (fun o : Option (B ⊕ ℝ) ↦ o.elim (Sum.inr 0) id) ''
          (f '' (J n ×ˢ (univ : Set Bool))) := by
        rintro i ⟨j, hj, b, hjb⟩
        exact ⟨some i, ⟨(j, b), ⟨hj, trivial⟩, hjb⟩, rfl⟩
      exact ((hprod.image f).image _).mono hsub
  let Jall : Set (B ⊕ ℝ) := ⋃ n, J n
  have hJall_count : Jall.Countable := Set.countable_iUnion hJcount
  have hex : ∃ i₀ : B ⊕ ℝ, i₀ ∉ Jall := by
    by_contra h
    push Not at h
    have hcount : Countable (B ⊕ ℝ) :=
      (Set.countable_univ_iff.1 (by rwa [eq_univ_of_forall h] at hJall_count))
    have hR : Countable ℝ := Function.Injective.countable (Sum.inr_injective (α := B) (β := ℝ))
    exact (not_le_of_gt Cardinal.aleph0_lt_continuum) (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0)
  obtain ⟨i₀, hi₀⟩ := hex
  let W : Set (Condensed B attach) := { x | ∃ i ∉ Jall, hewittBaseIdx x = some i }
  have hWopen : IsOpen W := by
    rw [isOpen_iff]
    refine ⟨?_, fun j ↦ ?_⟩
    · have hpre : base attach ⁻¹' W = ∅ := by
        ext b
        simp [W, hewittBaseIdx, base]
      rw [hpre]
      exact isOpen_empty
    · by_cases hj : j ∈ Jall
      · obtain ⟨n, hjn⟩ := mem_iUnion.1 hj
        have hpre : copy attach j ⁻¹' W = ∅ := by
          ext t
          simp only [mem_preimage, mem_empty_iff_false, iff_false]
          rintro ⟨i, hi, hti⟩
          cases t with
          | neg =>
            exact hi (mem_iUnion.2 ⟨n + 1, j, hjn, false, hti⟩)
          | pos =>
            exact hi (mem_iUnion.2 ⟨n + 1, j, hjn, true, hti⟩)
          | point k y =>
            have hji : j = i := Option.some.inj hti
            exact hi (hji ▸ hj)
        rw [hpre]
        exact isOpen_empty
      · rw [← isClosed_compl_iff]
        have hsub : (copy attach j ⁻¹' W)ᶜ ⊆ {DoubleJones.Space.neg, DoubleJones.Space.pos} := by
          intro t ht
          cases t with
          | neg => exact Or.inl rfl
          | pos => exact Or.inr rfl
          | point k y => exact (ht ⟨j, hj, rfl⟩).elim
        exact ((Set.finite_singleton _).union (Set.finite_singleton _)).subset hsub |>.isClosed
  have hWne : W.Nonempty :=
    ⟨⟨.cork i₀ 0 (Niemytzki.axisPt 0)⟩, i₀, hi₀, rfl⟩
  obtain ⟨x, ⟨i, hi, hxi⟩, hxD⟩ := hDdense.inter_open_nonempty W hWopen hWne
  exact hi (mem_iUnion.2 ⟨0, x, hxD, hxi⟩)

/-- `HewittBaseCondensation.Condensed B attach` is never countably compact: picking one ordinary
point per real-indexed corkscrew copy yields an infinite closed discrete subset. -/
theorem hewittBaseCondensation_not_countablyCompactSpace {B : Type} [TopologicalSpace B]
    (attach : (B ⊕ ℝ) → HewittBaseCondensation.RawPoint B × HewittBaseCondensation.RawPoint B) :
    ¬CountablyCompactSpace (HewittBaseCondensation.Condensed B attach) := by
  open HewittBaseCondensation in
  intro _
  let f (n : ℕ) : Condensed B attach := ⟨.cork (.inr (n : ℝ)) 0 (Niemytzki.axisPt 0)⟩
  have hfinj : Function.Injective f := fun m n h ↦ by
    have hraw := congrArg Condensed.toRaw h
    injection hraw with hi _ _
    exact_mod_cast Sum.inr.inj hi
  have hfin : (range f).Finite := by
    refine finite_of_forall_isClosed fun T hT ↦ ?_
    rw [isClosed_iff]
    refine ⟨?_, fun j ↦ ?_⟩
    · have hpre : base attach ⁻¹' T = ∅ := eq_empty_of_forall_notMem fun b hb ↦ by
        obtain ⟨n, hn⟩ := hT hb
        have hraw := congrArg Condensed.toRaw hn
        cases hraw
      rw [hpre]
      exact isClosed_empty
    · have hsub : copy attach j ⁻¹' T ⊆
          {DoubleJones.Space.neg, DoubleJones.Space.pos,
            DoubleJones.Space.point 0 (Niemytzki.axisPt 0)} := by
        intro t ht
        cases t with
        | neg => exact Or.inl rfl
        | pos => exact Or.inr (Or.inl rfl)
        | point k y =>
          obtain ⟨n, hn⟩ := hT ht
          have hraw := congrArg Condensed.toRaw hn
          injection hraw with _ hk hy
          exact Or.inr (Or.inr (by subst hk hy; rfl))
      exact (((Set.finite_singleton _).insert _).insert _).subset hsub |>.isClosed
  exact Set.infinite_range_of_injective hfinj hfin

/-- The corkscrew copy index of a point in `HewittTPDCondensation.Condensed B attach`, if it is
not a base point. -/
private def hewittTPDIdx {B : Type} {attach : (B ⊕ ℝ) → HewittTPDCondensation.RawPoint B ×
    HewittTPDCondensation.RawPoint B}
    (x : HewittTPDCondensation.Condensed B attach) : Option (B ⊕ ℝ) :=
  match x.toRaw with
  | .base _ => none
  | .cork i _ _ => some i

/-- `HewittTPDCondensation.Condensed B attach` is never separable (for any `B` and `attach`). -/
theorem hewittTPDCondensation_not_separableSpace {B : Type} [TopologicalSpace B]
    (attach : (B ⊕ ℝ) → HewittTPDCondensation.RawPoint B × HewittTPDCondensation.RawPoint B) :
    ¬SeparableSpace (HewittTPDCondensation.Condensed B attach) := by
  open HewittTPDCondensation in
  intro _
  obtain ⟨D, hDcount, hDdense⟩ := exists_countable_dense (Condensed B attach)
  let J : ℕ → Set (B ⊕ ℝ) := Nat.rec
    { i | ∃ x ∈ D, hewittTPDIdx x = some i }
    (fun _ prev ↦ { i | ∃ j ∈ prev, ∃ b : Bool, hewittTPDIdx (anchor attach j b) = some i })
  have hJcount : ∀ n, (J n).Countable := by
    intro n
    induction n with
    | zero =>
      have hsub : J 0 ⊆ (fun o : Option (B ⊕ ℝ) ↦ o.elim (Sum.inr 0) id) ''
          (hewittTPDIdx '' D) := by
        rintro i ⟨x, hxD, hxi⟩
        exact ⟨some i, ⟨x, hxD, hxi⟩, rfl⟩
      exact ((hDcount.image hewittTPDIdx).image _).mono hsub
    | succ n ih =>
      let f : (B ⊕ ℝ) × Bool → Option (B ⊕ ℝ) := fun p ↦ hewittTPDIdx (anchor attach p.1 p.2)
      have hprod : (J n ×ˢ (univ : Set Bool)).Countable := ih.prod Set.countable_univ
      have hsub : J (n + 1) ⊆ (fun o : Option (B ⊕ ℝ) ↦ o.elim (Sum.inr 0) id) ''
          (f '' (J n ×ˢ (univ : Set Bool))) := by
        rintro i ⟨j, hj, b, hjb⟩
        exact ⟨some i, ⟨(j, b), ⟨hj, trivial⟩, hjb⟩, rfl⟩
      exact ((hprod.image f).image _).mono hsub
  let Jall : Set (B ⊕ ℝ) := ⋃ n, J n
  have hJall_count : Jall.Countable := Set.countable_iUnion hJcount
  have hex : ∃ i₀ : B ⊕ ℝ, i₀ ∉ Jall := by
    by_contra h
    push Not at h
    have hcount : Countable (B ⊕ ℝ) :=
      (Set.countable_univ_iff.1 (by rwa [eq_univ_of_forall h] at hJall_count))
    have hR : Countable ℝ := Function.Injective.countable (Sum.inr_injective (α := B) (β := ℝ))
    exact (not_le_of_gt Cardinal.aleph0_lt_continuum) (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0)
  obtain ⟨i₀, hi₀⟩ := hex
  let W : Set (Condensed B attach) := { x | ∃ i ∉ Jall, hewittTPDIdx x = some i }
  have hWopen : IsOpen W := by
    rw [isOpen_iff]
    refine ⟨?_, fun j ↦ ?_⟩
    · have hpre : base attach ⁻¹' W = ∅ := by
        ext b
        simp [W, hewittTPDIdx, base]
      rw [hpre]
      exact isOpen_empty
    · by_cases hj : j ∈ Jall
      · obtain ⟨n, hjn⟩ := mem_iUnion.1 hj
        have hpre : copy attach j ⁻¹' W = ∅ := by
          ext t
          simp only [mem_preimage, mem_empty_iff_false, iff_false]
          rintro ⟨i, hi, hti⟩
          cases t with
          | neg => exact hi (mem_iUnion.2 ⟨n + 1, j, hjn, false, hti⟩)
          | pos => exact hi (mem_iUnion.2 ⟨n + 1, j, hjn, true, hti⟩)
          | point k y =>
            have hji : j = i := Option.some.inj hti
            exact hi (hji ▸ hj)
        rw [hpre]
        exact isOpen_empty
      · rw [← isClosed_compl_iff]
        have hsub : (copy attach j ⁻¹' W)ᶜ ⊆ {DoubleJones.Space.neg, DoubleJones.Space.pos} := by
          intro t ht
          cases t with
          | neg => exact Or.inl rfl
          | pos => exact Or.inr rfl
          | point k y => exact (ht ⟨j, hj, rfl⟩).elim
        exact ((Set.finite_singleton _).union (Set.finite_singleton _)).subset hsub |>.isClosed
  have hWne : W.Nonempty :=
    ⟨⟨.cork i₀ 0 (BernsteinTPDCorkscrew.axis 0)⟩, i₀, hi₀, rfl⟩
  obtain ⟨x, ⟨i, hi, hxi⟩, hxD⟩ := hDdense.inter_open_nonempty W hWopen hWne
  exact hi (mem_iUnion.2 ⟨0, x, hxD, hxi⟩)

/-! ### `ScatteredOmegaOneInterval` compact sets are countable -/

/-- Open set `{p | p.level < α}` in `ScatteredOmegaOneInterval`. -/
private theorem isOpen_level_lt (α : OmegaOne) :
    IsOpen { p : ScatteredOmegaOneInterval | p.level < α } := by
  refine ⟨fun _ _ _ hp hβα ↦ hβα.trans hp, fun t _ hp _ ↦ ?_⟩
  exact ⟨univ, isOpen_univ, mem_univ t, fun _ _ _ hβα ↦ hβα.trans hp⟩

/-- Open wedge `{⟨t₀, α₀⟩} ∪ (V × {β | β < α₀})` around `⟨t₀, α₀⟩` in
`ScatteredOmegaOneInterval`. -/
private theorem isOpen_wedge (t₀ : unitInterval) (α₀ : OmegaOne) {V : Set unitInterval}
    (hV : IsOpen V) (ht₀ : t₀ ∈ V) :
    IsOpen ({⟨t₀, α₀⟩} ∪ { p : ScatteredOmegaOneInterval | p.coord ∈ V ∧ p.level < α₀ }) := by
  refine ⟨fun t α β hp hβα ↦ ?_, fun t α hp _ ↦ ?_⟩
  · rcases hp with h | ⟨htV, hlt⟩
    · rw [mem_singleton_iff] at h
      have ht : t = t₀ := congrArg ScatteredOmegaOneInterval.coord h
      have hα : α = α₀ := congrArg ScatteredOmegaOneInterval.level h
      exact Or.inr ⟨ht ▸ ht₀, hα ▸ hβα⟩
    · exact Or.inr ⟨htV, hβα.trans hlt⟩
  · rcases hp with h | ⟨htV, hlt⟩
    · rw [mem_singleton_iff] at h
      have ht : t = t₀ := congrArg ScatteredOmegaOneInterval.coord h
      have hα : α = α₀ := congrArg ScatteredOmegaOneInterval.level h
      exact ⟨V, hV, ht ▸ ht₀, fun s hs β hβα ↦ Or.inr ⟨hs, hα ▸ hβα⟩⟩
    · exact ⟨V, hV, htV, fun s hs β hβα ↦ Or.inr ⟨hs, hβα.trans hlt⟩⟩

/-- Open set `{p | p.level ≤ α}` in `ScatteredOmegaOneInterval`. -/
private theorem isOpen_level_le (α : OmegaOne) :
    IsOpen { p : ScatteredOmegaOneInterval | p.level ≤ α } := by
  refine ⟨fun _ _ _ hp hβα ↦ hβα.le.trans hp, fun t _ hp _ ↦ ?_⟩
  exact ⟨univ, isOpen_univ, mem_univ t, fun _ _ _ hβα ↦ hβα.le.trans hp⟩

/-- Every compact subset of `ScatteredOmegaOneInterval` contained in `{p | p.level ≤ α}` is
countable. -/
private theorem countable_of_isCompact_le (α : OmegaOne) :
    ∀ K : Set ScatteredOmegaOneInterval, IsCompact K → (∀ p ∈ K, p.level ≤ α) → K.Countable := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro K hK hKle
    let top : Set ScatteredOmegaOneInterval := K ∩ { p | p.level = α }
    have htop_cl : IsClosed ({ p : ScatteredOmegaOneInterval | α ≤ p.level }) := by
      have heq : { p : ScatteredOmegaOneInterval | α ≤ p.level } =
          { p : ScatteredOmegaOneInterval | p.level < α }ᶜ := by
        ext p
        simp only [Set.mem_ofPred_eq, mem_compl_iff, not_lt]
      rw [heq]
      exact (isOpen_level_lt α).isClosed_compl
    have htop_eq : top = K ∩ { p | α ≤ p.level } := by
      ext p
      exact ⟨fun ⟨hpK, hpeq⟩ ↦ ⟨hpK, hpeq.ge⟩,
        fun ⟨hpK, hpge⟩ ↦ ⟨hpK, le_antisymm (hKle p hpK) hpge⟩⟩
    have htop_comp : IsCompact top := htop_eq ▸ hK.inter_right htop_cl
    have htop_fin : top.Finite := by
      let U (p : ScatteredOmegaOneInterval) : Set ScatteredOmegaOneInterval :=
        {p} ∪ { q | q.level < α }
      have hUopen : ∀ p ∈ top, IsOpen (U p) := fun p hp ↦ by
        have hpeq : p = ⟨p.coord, α⟩ := ScatteredOmegaOneInterval.ext rfl hp.2
        have hUeq : U p = {⟨p.coord, α⟩} ∪ { q | q.level < α } := by
          dsimp only [U]
          nth_rw 1 [hpeq]
        rw [hUeq]
        exact ScatteredOmegaOneInterval.isOpen_singleton_union_lt p.coord α
      have hcov : top ⊆ ⋃ p ∈ top, U p := fun p hp ↦ mem_biUnion hp (Or.inl rfl)
      obtain ⟨s, -, hs_fin, hs⟩ := htop_comp.elim_finite_subcover_image hUopen hcov
      refine hs_fin.subset fun p hp ↦ ?_
      obtain ⟨q, hqs, hpq⟩ := mem_iUnion₂.1 (hs hp)
      rcases hpq with rfl | hlt
      · exact hqs
      · exact (hlt.ne hp.2).elim
    let W (n : ℕ) : Set ScatteredOmegaOneInterval :=
      ⋃ p ∈ top, ({p} ∪ { q | q.coord ∈ Metric.ball p.coord (1 / ((n : ℝ) + 1)) ∧ q.level < α })
    have hWopen (n : ℕ) : IsOpen (W n) :=
      isOpen_biUnion fun p hp ↦ by
        have hpeq : p = ⟨p.coord, α⟩ := ScatteredOmegaOneInterval.ext rfl hp.2
        rw [hpeq]
        exact isOpen_wedge p.coord α Metric.isOpen_ball (Metric.mem_ball_self (by positivity))
    have hrest_count (n : ℕ) : (K \ W n).Countable := by
      have hcomp_n : IsCompact (K \ W n) := hK.diff (hWopen n)
      have hlt_n : ∀ p ∈ K \ W n, p.level < α := fun p ⟨hpK, hpW⟩ ↦
        lt_of_le_of_ne (hKle p hpK) fun heq ↦
          hpW (mem_biUnion ⟨hpK, heq⟩ (Or.inl rfl))
      have hcov : K \ W n ⊆ ⋃ β : Iio α, { p : ScatteredOmegaOneInterval | p.level ≤ β.val } :=
        fun p hp ↦ mem_iUnion.2 ⟨⟨p.level, hlt_n p hp⟩, le_rfl (a := p.level)⟩
      obtain ⟨s, hs⟩ := hcomp_n.elim_finite_subcover
        (fun β : Iio α ↦ { p : ScatteredOmegaOneInterval | p.level ≤ β.val })
        (fun β ↦ isOpen_level_le β.val) hcov
      by_cases hsne : s.Nonempty
      · let γ : Iio α := s.sup' hsne id
        refine ih γ.val γ.property (K \ W n) hcomp_n fun p hp ↦ ?_
        obtain ⟨β, hβs, hpβ⟩ := mem_iUnion₂.1 (hs hp)
        exact hpβ.trans (Finset.le_sup' (f := id) hβs)
      · rw [Finset.not_nonempty_iff_eq_empty] at hsne
        have hempty : K \ W n = ∅ := eq_empty_of_subset_empty (by simpa [hsne] using hs)
        rw [hempty]
        exact Set.countable_empty
    let cols : Set ScatteredOmegaOneInterval :=
      ⋃ p ∈ top, (fun β : OmegaOne ↦ (⟨p.coord, β⟩ : ScatteredOmegaOneInterval)) '' Iio α
    have hcols_count : cols.Countable :=
      htop_fin.countable.biUnion fun p _ ↦ (OmegaOne.countable_Iio α).image _
    have hsub : K ⊆ top ∪ (⋃ n : ℕ, K \ W n) ∪ cols := by
      intro q hqK
      by_cases hqtop : q ∈ top
      · exact Or.inl (Or.inl hqtop)
      · by_cases hall : ∀ n : ℕ, q ∈ W n
        · right
          have hqlt : q.level < α := lt_of_le_of_ne (hKle q hqK) fun heq ↦ hqtop ⟨hqK, heq⟩
          have hex : ∃ p ∈ top, q.coord = p.coord := by
            by_contra hnone
            push Not at hnone
            have htopne : top.Nonempty := by
              obtain ⟨p, hptop, _⟩ := mem_iUnion₂.1 (hall 0)
              exact ⟨p, hptop⟩
            have hdpos : ∀ p ∈ top, 0 < dist q.coord p.coord := fun p hp ↦
              dist_pos.2 (hnone p hp)
            let s : Finset ScatteredOmegaOneInterval := htop_fin.toFinset
            have hsne : s.Nonempty := by
              obtain ⟨p, hp⟩ := htopne
              exact ⟨p, htop_fin.mem_toFinset.2 hp⟩
            let d : ℝ := s.inf' hsne fun p ↦ dist q.coord p.coord
            have hd : 0 < d := (Finset.lt_inf'_iff hsne).2 fun p hp ↦
              hdpos p (htop_fin.mem_toFinset.1 hp)
            obtain ⟨n, hn⟩ := exists_nat_one_div_lt hd
            obtain ⟨p, hptop, hqp⟩ := mem_iUnion₂.1 (hall n)
            rcases hqp with rfl | ⟨hball, _⟩
            · exact hqtop hptop
            · have hle : d ≤ dist q.coord p.coord :=
                Finset.inf'_le (f := fun p ↦ dist q.coord p.coord) (htop_fin.mem_toFinset.2 hptop)
              have hlt : dist q.coord p.coord < 1 / ((n : ℝ) + 1) := hball
              linarith
          obtain ⟨p, hptop, hqp⟩ := hex
          refine mem_biUnion hptop ⟨q.level, hqlt, ?_⟩
          exact ScatteredOmegaOneInterval.ext hqp.symm rfl
        · push Not at hall
          obtain ⟨n, hn⟩ := hall
          exact Or.inl (Or.inr (mem_iUnion.2 ⟨n, hqK, hn⟩))
    exact ((htop_fin.countable.union (Set.countable_iUnion hrest_count)).union hcols_count).mono
      hsub

/-- Every compact subset of `ScatteredOmegaOneInterval` is countable. -/
theorem scatteredOmegaOneInterval_countable_of_isCompact {K : Set ScatteredOmegaOneInterval}
    (hK : IsCompact K) : K.Countable := by
  have hcov : K ⊆ ⋃ α : OmegaOne, { p : ScatteredOmegaOneInterval | p.level < α } := by
    intro p _
    obtain ⟨α, hα⟩ := exists_gt p.level
    exact mem_iUnion.2 ⟨α, hα⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun α ↦ { p | p.level < α }) isOpen_level_lt hcov
  obtain ⟨α, hα⟩ := (s.finite_toSet.bddAbove : BddAbove (s : Set OmegaOne))
  refine countable_of_isCompact_le α K hK fun p hp ↦ ?_
  obtain ⟨β, hβs, hlt⟩ := mem_iUnion₂.1 (hs hp)
  exact hlt.le.trans (hα hβs)

end TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

end
end _Consolidated_001

-- Source: Sweep30F1Witnesses.lean
section _Consolidated_002

/-!
# Witness spaces for Polish-space open rows (SWEEP30 worker F1)

Reusable Polish witness spaces and their property proofs for open rows of the Polish spaces study
assigned to worker F1. Each proof combines library spaces and theorems with the transfer lemmas of
`Sweep30F1Toolkit`. All arguments are short and standard; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter Metric unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

open TopologyByExample TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F1Toolkit
open TopologyByExample.OpenProblems.Solutions.SolenoidProducts

/-! ### 1. `(DyadicSolenoid × ℝ) × Bool` (rows 5432, 5443) -/

/-- `ℝ` is not totally path-disconnected.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem real_not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace ℝ := fun h ↦
  zero_ne_one (h.eq_of_joined (0 : ℝ) 1
    (JoinedIn.joined (JoinedIn.of_segment_subset (subset_univ _))))

/-- `(S × ℝ) × Bool` is homogeneous. -/
theorem solenoidRealBool_homogeneous : HomogeneousSpace ((S × ℝ) × Bool) := by
  have _ : BihomogeneousSpace (S × ℝ) := solenoidReal_bihomogeneous
  have _ : BihomogeneousSpace Bool := bool_bihomogeneous
  have _ : BihomogeneousSpace ((S × ℝ) × Bool) := prod_bihomogeneous
  exact bihomogeneous_homogeneous

/-- `(S × ℝ) × Bool` is not preconnected. -/
theorem solenoidRealBool_not_preconnected : ¬PreconnectedSpace ((S × ℝ) × Bool) :=
  prod_not_preconnected_right (discrete_not_preconnected Bool.false_ne_true)

/-- `(S × ℝ) × Bool` is not locally connected. -/
theorem solenoidRealBool_not_locallyConnected : ¬LocallyConnectedSpace ((S × ℝ) × Bool) :=
  prod_not_locallyConnected_left (prod_not_locallyConnected_left solenoid_not_locallyConnected)

/-- `(S × ℝ) × Bool` is not totally path-disconnected. -/
theorem solenoidRealBool_not_totallyPathDisconnected :
    ¬TotallyPathDisconnectedSpace ((S × ℝ) × Bool) :=
  prod_not_totallyPathDisconnected_left
    (prod_not_totallyPathDisconnected_right real_not_totallyPathDisconnected)

/-- `(S × ℝ) × Bool` is not totally disconnected. -/
theorem solenoidRealBool_not_totallyDisconnected :
    ¬TotallyDisconnectedSpace ((S × ℝ) × Bool) :=
  not_totallyDisconnected_of_not_totallyPathDisconnected
    solenoidRealBool_not_totallyPathDisconnected

/-! ### 2. `CompleteErdosInfinity × (ℕ → Bool)` (row 5435) -/

/-- The Cantor set has no isolated points.
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem cantor_no_isolatedPoint : ¬HasIsolatedPoint (ℕ → Bool) := piNat_not_hasIsolatedPoint

/-- `CompleteErdosInfinity` is not totally disconnected (it is connected and nontrivial). -/
theorem completeErdosInfinity_not_totallyDisconnected :
    ¬TotallyDisconnectedSpace CompleteErdosInfinity := fun _ ↦
  completeErdosDispersion_not_embeddableInRealLine <|
    have _ : Subsingleton CompleteErdosInfinity :=
      subsingleton_of_preconnected_totallyDisconnected
    embeddableInRealLine_of_subsingleton

/-- `CompleteErdosInfinity × (ℕ → Bool)` is punctiform. -/
theorem erdosCantor_punctiform : PunctiformSpace (CompleteErdosInfinity × (ℕ → Bool)) := by
  have _ : PunctiformSpace CompleteErdosInfinity := biconnected_t2_punctiform
  have _ : PunctiformSpace (ℕ → Bool) := totallyDisconnected_punctiform
  exact prod_punctiform

/-- `CompleteErdosInfinity × (ℕ → Bool)` does not have a countable dispersion set. -/
theorem erdosCantor_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet (CompleteErdosInfinity × (ℕ → Bool)) :=
  prod_not_hasCountableDispersionSet_of_not_td_baire_noIsolatedPoint
    completeErdosInfinity_not_totallyDisconnected cantor_no_isolatedPoint

/-- `CompleteErdosInfinity × (ℕ → Bool)` is weakly infinite-dimensional. -/
theorem erdosCantor_weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace (CompleteErdosInfinity × (ℕ → Bool)) := by
  have _ : DimAtMostOneSpace CompleteErdosInfinity := completeErdosDispersion_dimAtMostOne
  have _ : CountableDimensionalSpace CompleteErdosInfinity :=
    dimAtMostOne_secondCountable_regular_countableDimensional
  have _ : CountableDimensionalSpace (ℕ → Bool) := zeroDimensional_countableDimensional
  have _ : CountableDimensionalSpace (CompleteErdosInfinity × (ℕ → Bool)) :=
    prod_countableDimensional
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-! ### 3. `SineInsertionConstruction.Space ⊕ Bool` (rows 5407, 5408) -/

/-- `SineInsertionConstruction.Space ⊕ Bool` is completely metrizable. -/
theorem arclessBool_completelyMetrizable :
    IsCompletelyMetrizableSpace (SineInsertionConstruction.Space ⊕ Bool) := by
  have _ : IsCompletelyMetrizableSpace SineInsertionConstruction.Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact inferInstance

/-- `SineInsertionConstruction.Space ⊕ Bool` is separable. -/
theorem arclessBool_separable : SeparableSpace (SineInsertionConstruction.Space ⊕ Bool) := by
  have _ : SecondCountableTopology SineInsertionConstruction.Space :=
    SineInsertionConstruction.secondCountableTopology
  exact inferInstance

/-- `SineInsertionConstruction.Space ⊕ Bool` is not preconnected. -/
theorem arclessBool_not_preconnected :
    ¬PreconnectedSpace (SineInsertionConstruction.Space ⊕ Bool) :=
  not_preconnectedSpace_sum

/-- `SineInsertionConstruction.Space ⊕ Bool` does not have the fixed-point property. -/
theorem arclessBool_not_fpp : ¬FixedPointProperty (SineInsertionConstruction.Space ⊕ Bool) :=
  not_fpp_of_not_preconnected arclessBool_not_preconnected

/-- `SineInsertionConstruction.Space ⊕ Bool` has a countable dispersion set. -/
theorem arclessBool_hasCountableDispersionSet :
    HasCountableDispersionSet (SineInsertionConstruction.Space ⊕ Bool) := by
  have _ : HasCountableDispersionSet SineInsertionConstruction.Space :=
    OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
  have _ : HasCountableDispersionSet Bool := totallyDisconnected_hasCountableDispersionSet
  exact sum_hasCountableDispersionSet_iff.2 ⟨inferInstance, inferInstance⟩

/-- `SineInsertionConstruction.Space ⊕ Bool` is not punctiform. -/
theorem arclessBool_not_punctiform : ¬PunctiformSpace (SineInsertionConstruction.Space ⊕ Bool) :=
  fun h ↦ sineInsertion_not_punctiform (sum_punctiform_iff.1 h).1

/-- `SineInsertionConstruction.Space ⊕ Bool` is totally path-disconnected. -/
theorem arclessBool_totallyPathDisconnected :
    TotallyPathDisconnectedSpace (SineInsertionConstruction.Space ⊕ Bool) :=
  sum_totallyPathDisconnected

/-! ### 4. `ClopenTransversalSeed.Space ⊕ Unit` (rows 5430, 5440) -/

/-- `ClopenTransversalSeed.Space` is not locally compact (a locally compact second-countable
Hausdorff totally disconnected space is σ-compact and punctiform, hence zero-dimensional and
totally separated). -/
theorem clopenTransversal_not_locallyCompact :
    ¬LocallyCompactSpace ClopenTransversalSeed.Space := fun _ ↦ by
  have _ : PunctiformSpace ClopenTransversalSeed.Space := totallyDisconnected_punctiform
  have _ : ZeroDimensionalSpace ClopenTransversalSeed.Space :=
    sigmaCompact_regular_t1_punctiform_zeroDimensional
  exact ClopenTransversalSeed.not_totallySeparatedSpace inferInstance

/-- `ClopenTransversalSeed.Space ⊕ Unit` is not homogeneous. -/
theorem clopenTransversalUnit_not_homogeneous :
    ¬HomogeneousSpace (ClopenTransversalSeed.Space ⊕ Unit) :=
  sum_not_homogeneous_of_not_locallyCompact_locallyCompact clopenTransversal_not_locallyCompact

/-- `ClopenTransversalSeed.Space ⊕ Unit` is not bihomogeneous. -/
theorem clopenTransversalUnit_not_bihomogeneous :
    ¬BihomogeneousSpace (ClopenTransversalSeed.Space ⊕ Unit) :=
  not_bihomogeneous_of_not_homogeneous clopenTransversalUnit_not_homogeneous

/-- `ClopenTransversalSeed.Space ⊕ Unit` is totally disconnected. -/
theorem clopenTransversalUnit_totallyDisconnected :
    TotallyDisconnectedSpace (ClopenTransversalSeed.Space ⊕ Unit) := inferInstance

/-- `ClopenTransversalSeed.Space ⊕ Unit` is not totally separated. -/
theorem clopenTransversalUnit_not_totallySeparated :
    ¬TotallySeparatedSpace (ClopenTransversalSeed.Space ⊕ Unit) :=
  sum_not_totallySeparated_left ClopenTransversalSeed.not_totallySeparatedSpace

/-! ### 5. `RigidNowhereLocallyCompactPolish.Space` (rows 5361, 5365, 5381, 5412) -/

/-- `RigidNowhereLocallyCompactPolish.Space` is not contractible. -/
theorem rnlcp_not_contractible :
    ¬ContractibleSpace Spaces.RigidNowhereLocallyCompactPolish.Space :=
  not_contractible_of_not_preconnected
    Spaces.RigidNowhereLocallyCompactPolish.not_preconnectedSpace

/-- `RigidNowhereLocallyCompactPolish.Space` does not have the fixed-point property. -/
theorem rnlcp_not_fpp :
    ¬FixedPointProperty Spaces.RigidNowhereLocallyCompactPolish.Space :=
  not_fpp_of_not_preconnected Spaces.RigidNowhereLocallyCompactPolish.not_preconnectedSpace

/-- `RigidNowhereLocallyCompactPolish.Space` is not locally compact. -/
theorem rnlcp_not_locallyCompact :
    ¬LocallyCompactSpace Spaces.RigidNowhereLocallyCompactPolish.Space := by
  have _ : Nonempty Spaces.RigidNowhereLocallyCompactPolish.Space :=
    Spaces.RigidNowhereLocallyCompactPolish.nonemptySpace
  have _ : NowhereLocallyCompactSpace Spaces.RigidNowhereLocallyCompactPolish.Space :=
    Spaces.RigidNowhereLocallyCompactPolish.nowhereLocallyCompactSpace
  exact not_locallyCompact_of_nowhereLocallyCompact

/-- `RigidNowhereLocallyCompactPolish.Space` is not locally connected: every connected component
lies in a single vertical fiber over Baire space, which has empty interior. -/
theorem rnlcp_not_locallyConnected :
    ¬LocallyConnectedSpace Spaces.RigidNowhereLocallyCompactPolish.Space := by
  intro hlc
  obtain ⟨x₀⟩ := Spaces.RigidNowhereLocallyCompactPolish.nonemptySpace
  have hcomp_open : IsOpen (connectedComponent x₀) := isOpen_connectedComponent
  obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hcomp_open
  have hx₀W : x₀.val ∈ W := by
    have : x₀ ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ mem_connectedComponent
    exact this
  obtain ⟨U, V, hUo, hVo, h1U, h2V, hUV⟩ := isOpen_prod_iff.1 hWo x₀.val.1 x₀.val.2 hx₀W
  have hn : NowhereLocallyCompactSpace (ℕ → ℕ) :=
    piNat_nowhereLocallyCompact (X := ℕ) fun _ ↦
      Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ))
  let badSeq : ℕ → (ℕ → ℕ) := fun n ↦
    match n with
    | 0 => x₀.val.1
    | k + 1 => Spaces.RigidNowhereLocallyCompactPolish.baseSeq k
  have hdense : Dense (⋂ n : ℕ, ({badSeq n}ᶜ : Set (ℕ → ℕ))) := by
    refine dense_iInter_of_isOpen (fun n ↦ isOpen_compl_singleton) fun n ↦ ?_
    exact dense_compl_singleton_iff_not_open.2 fun ho ↦ by
      have he := hn.out _ (isCompact_singleton (x := badSeq n))
      simp [ho.interior_eq] at he
  obtain ⟨q, hqU, hqnot⟩ := hdense.inter_open_nonempty U hUo ⟨x₀.val.1, h1U⟩
  have hqne : q ≠ x₀.val.1 := mem_iInter.1 hqnot 0
  have hqmem : (q, x₀.val.2) ∈ (range fun n ↦
      (Spaces.RigidNowhereLocallyCompactPolish.baseSeq n,
        Spaces.RigidNowhereLocallyCompactPolish.fiberSeq n))ᶜ := by
    rintro ⟨n, hn⟩
    exact mem_iInter.1 hqnot (n + 1) (congrArg Prod.fst hn).symm
  let y : Spaces.RigidNowhereLocallyCompactPolish.Space := ⟨(q, x₀.val.2), hqmem⟩
  have hycomp : y ∈ connectedComponent x₀ := by
    rw [← hWpre]
    exact hUV ⟨hqU, h2V⟩
  have hfst : Continuous (fun z : Spaces.RigidNowhereLocallyCompactPolish.Space ↦ z.val.1) :=
    continuous_fst.comp continuous_subtypeVal
  have himg : IsPreconnected ((fun z : Spaces.RigidNowhereLocallyCompactPolish.Space ↦ z.val.1) ''
      connectedComponent x₀) :=
    isPreconnected_connectedComponent.image _ hfst.continuousOn
  have hsub := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) himg
  exact hqne (hsub ⟨y, hycomp, rfl⟩ ⟨x₀, mem_connectedComponent, rfl⟩)

/-- `RigidNowhereLocallyCompactPolish.Space` is weakly infinite-dimensional (it embeds into
`(ℕ → ℕ) × RigidDendrite`, which is countable-dimensional). -/
theorem rnlcp_weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace Spaces.RigidNowhereLocallyCompactPolish.Space := by
  have _ : PolishSpace Spaces.RigidNowhereLocallyCompactPolish.Space :=
    Spaces.RigidNowhereLocallyCompactPolish.polishSpace
  have _ : PolishSpace RigidDendrite := RigidDendrite.polishSpace
  have _ : DimAtMostOneSpace RigidDendrite := RigidDendrite.dimAtMostOneSpace
  have _ : CountableDimensionalSpace RigidDendrite :=
    dimAtMostOne_secondCountable_regular_countableDimensional
  have _ : CountableDimensionalSpace (ℕ → ℕ) := zeroDimensional_countableDimensional
  have _ : CountableDimensionalSpace ((ℕ → ℕ) × RigidDendrite) := prod_countableDimensional
  have _ : CountableDimensionalSpace Spaces.RigidNowhereLocallyCompactPolish.Space :=
    countableDimensionalSpace_of_isEmbedding
      (f := Subtype.val) Topology.IsEmbedding.subtypeVal
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-! ### 6. `CountableMetricHedgehog.Hedgehog` (rows 5376, 5387, 5437) -/

/-- The countable metric hedgehog is contractible (by radial contraction to the origin). -/
theorem hedgehog_contractible : ContractibleSpace Spaces.CountableMetricHedgehog.Hedgehog := by
  let H := Spaces.CountableMetricHedgehog.Hedgehog
  let z0 : H := ⟨0, fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩
  have hmem : ∀ (p : I × H), ((p.1 : ℝ) • p.2.val) ∈
      Spaces.CountableMetricHedgehog.carrier := fun ⟨t, x⟩ ↦ by
    refine ⟨fun i ↦ ?_, fun i j hij ↦ ?_⟩
    · change (t : ℝ) * x.val i ∈ Icc (0 : ℝ) 1
      have hxi := x.property.1 i
      exact ⟨mul_nonneg t.property.1 hxi.1, by nlinarith [t.property.1, t.property.2, hxi.1, hxi.2]⟩
    · change (t : ℝ) * x.val i = 0 ∨ (t : ℝ) * x.val j = 0
      rcases x.property.2 i j hij with h | h
      · exact Or.inl (by simp [h])
      · exact Or.inr (by simp [h])
  let heq : ContinuousMap.HomotopyEquiv H Unit :=
    { toFun := ContinuousMap.const H ()
      invFun := ContinuousMap.const Unit z0
      left_inv := ⟨{
        toFun := fun p ↦ ⟨(p.1 : ℝ) • p.2.val, hmem p⟩
        continuous_toFun :=
          ((continuous_subtypeVal.comp continuous_fst).smul
            (continuous_subtypeVal.comp continuous_snd)).subtype_mk hmem
        map_zero_left := fun x ↦ Subtype.ext (by simp [z0])
        map_one_left := fun x ↦ Subtype.ext (by simp) }⟩
      right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }
  exact ⟨⟨heq⟩⟩

/-- The countable metric hedgehog is path preconnected. -/
theorem hedgehog_pathPreconnected :
    PathPreconnectedSpace Spaces.CountableMetricHedgehog.Hedgehog := by
  have _ : ContractibleSpace Spaces.CountableMetricHedgehog.Hedgehog := hedgehog_contractible
  exact contractible_pathPreconnected

/-- The countable metric hedgehog is not locally compact (the closed ball of any positive radius
around the origin contains an infinite discrete sequence on distinct spines). -/
theorem hedgehog_not_locallyCompact :
    ¬LocallyCompactSpace Spaces.CountableMetricHedgehog.Hedgehog := by
  intro hlc
  let H := Spaces.CountableMetricHedgehog.Hedgehog
  let z0 : H := ⟨0, fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩
  obtain ⟨K, hKnhds, _, hKcmp⟩ := hlc.local_compact_nhds z0 univ Filter.univ_mem
  obtain ⟨r, hrpos, hrsub⟩ := Metric.mem_nhds_iff.1 hKnhds
  let t : ℝ := min (r / 2) 1
  have htpos : 0 < t := lt_min (half_pos hrpos) zero_lt_one
  have htle1 : t ≤ 1 := min_le_right _ _
  have htltr : t < r := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hrpos)
  let seq : ℕ → H := fun i ↦
    ⟨lp.single (E := fun _ : ℕ ↦ ℝ) 1 i t, fun j ↦ by
      by_cases h : j = i
      · subst j; simp [htpos.le, htle1]
      · rw [lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i t h]; exact ⟨le_rfl, zero_le_one⟩,
     fun j k hjk ↦ by
      by_cases hj : j = i
      · exact Or.inr (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i t (hjk.symm.trans_eq hj))
      · exact Or.inl (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i t hj)⟩
  have hseqK : ∀ i, seq i ∈ K := fun i ↦ hrsub <| by
    change dist (lp.single (E := fun _ : ℕ ↦ ℝ) 1 i t) 0 < r
    rw [dist_zero_right, lp.norm_single (by norm_num : (0 : ENNReal) < 1),
      Real.norm_eq_abs, abs_of_pos htpos]
    exact htltr
  have hdist : ∀ i j, i ≠ j → t ≤ dist (seq i) (seq j) := fun i j hij ↦ by
    have hcoord : |(seq i).val i - (seq j).val i| ≤ dist (seq i) (seq j) := by
      have h1 : ‖(seq i).val i - (seq j).val i‖ ≤ ‖(seq i).val - (seq j).val‖ := by
        simpa using lp.norm_apply_le_norm (by norm_num : (1 : ENNReal) ≠ 0)
          ((seq i).val - (seq j).val) i
      change |(seq i).val i - (seq j).val i| ≤ dist (seq i).val (seq j).val
      rw [dist_eq_norm]
      simpa [Real.norm_eq_abs] using h1
    have hsi : (seq i).val i = t := lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 i t
    have hsj : (seq j).val i = 0 := lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 j t hij
    rw [hsi, hsj, sub_zero, abs_of_pos htpos] at hcoord
    exact hcoord
  obtain ⟨a, _, φ, hφmono, hφtend⟩ := hKcmp.tendsto_subseq hseqK
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hφtend (t / 2) (half_pos htpos)
  have hne : φ N ≠ φ (N + 1) := (hφmono (Nat.lt_succ_self N)).ne
  have hle : t ≤ dist (seq (φ N)) (seq (φ (N + 1))) := hdist _ _ hne
  have htri : dist (seq (φ N)) (seq (φ (N + 1))) ≤
      dist (seq (φ N)) a + dist (seq (φ (N + 1))) a := dist_triangle_right _ _ _
  have h1 : dist (seq (φ N)) a < t / 2 := hN N le_rfl
  have h2 : dist (seq (φ (N + 1))) a < t / 2 := hN (N + 1) (Nat.le_succ N)
  linarith

/-- The countable metric hedgehog has a countable dispersion set (the origin together with all
rational points on all spines). -/
theorem hedgehog_hasCountableDispersionSet :
    HasCountableDispersionSet Spaces.CountableMetricHedgehog.Hedgehog := by
  let H := Spaces.CountableMetricHedgehog.Hedgehog
  let z0 : H := ⟨0, fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩
  let D : Set H := insert z0 {x : H | ∃ i : ℕ, ∃ q : ℚ, x.val = lp.single 1 i (q : ℝ)}
  refine ⟨D, ?_, ?_⟩
  · refine Set.Countable.insert z0 ?_
    have hsub : {x : H | ∃ i : ℕ, ∃ q : ℚ, x.val = lp.single 1 i (q : ℝ)} ⊆
        Subtype.val ⁻¹'
          (range fun p : ℕ × ℚ ↦ lp.single (E := fun _ : ℕ ↦ ℝ) 1 p.1 (p.2 : ℝ)) := by
      rintro x ⟨i, q, hxq⟩
      exact ⟨(i, q), hxq.symm⟩
    exact ((countable_range _).preimage Subtype.val_injective).mono hsub
  · intro s hsD hsconn x hx y hy
    by_contra hxy
    have hx_ne0 : x ≠ z0 := fun h ↦ hsD hx (Or.inl h)
    have hex : ∃ i, x.val i ≠ 0 := by
      by_contra hall
      push Not at hall
      exact hx_ne0 (Subtype.ext (by ext i; exact hall i))
    obtain ⟨i, hxi⟩ := hex
    have hx_pos : 0 < x.val i := lt_of_le_of_ne (x.property.1 i).1 hxi.symm
    have hcoord_cont : Continuous (fun z : H ↦ z.val i) :=
      (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 i).continuous.comp continuous_subtypeVal
    by_cases hval : x.val i = y.val i
    · have hy_pos : 0 < y.val i := hval ▸ hx_pos
      have hy_eq_x : x = y := by
        apply Subtype.ext
        ext j
        by_cases hj : j = i
        · subst hj; exact hval
        · have hx0 : x.val j = 0 := (x.property.2 j i hj).resolve_right hxi
          have hy0 : y.val j = 0 := (y.property.2 j i hj).resolve_right hy_pos.ne'
          exact hx0.trans hy0.symm
      exact hxy hy_eq_x
    · have himg_conn : IsPreconnected ((fun z : H ↦ z.val i) '' s) :=
        hsconn.image _ hcoord_cont.continuousOn
      rcases lt_or_gt_of_ne hval with hlt | hgt
      · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
        have hqmem : (q : ℝ) ∈ (fun z : H ↦ z.val i) '' s :=
          himg_conn.ordConnected.out ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩ ⟨hq1.le, hq2.le⟩
        obtain ⟨z, hzs, hzi⟩ := hqmem
        have hz_pos : 0 < z.val i := by linarith
        have hzeq : z.val = lp.single 1 i (q : ℝ) := by
          ext j
          by_cases hj : j = i
          · subst hj; rw [lp.single_apply_self]; exact hzi
          · rw [lp.single_apply_ne _ _ _ hj]
            exact (z.property.2 j i hj).resolve_right hz_pos.ne'
        exact hsD hzs (Or.inr ⟨i, q, hzeq⟩)
      · have hylt : max 0 (y.val i) < x.val i := max_lt hx_pos hgt
        obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hylt
        have hqpos : (0 : ℝ) < q := lt_of_le_of_lt (le_max_left _ _) hq1
        have hqgt : y.val i < q := lt_of_le_of_lt (le_max_right _ _) hq1
        have hqmem : (q : ℝ) ∈ (fun z : H ↦ z.val i) '' s :=
          himg_conn.ordConnected.out ⟨y, hy, rfl⟩ ⟨x, hx, rfl⟩ ⟨hqgt.le, hq2.le⟩
        obtain ⟨z, hzs, hzi⟩ := hqmem
        have hz_pos : 0 < z.val i := by linarith
        have hzeq : z.val = lp.single 1 i (q : ℝ) := by
          ext j
          by_cases hj : j = i
          · subst hj; rw [lp.single_apply_self]; exact hzi
          · rw [lp.single_apply_ne _ _ _ hj]
            exact (z.property.2 j i hj).resolve_right hz_pos.ne'
        exact hsD hzs (Or.inr ⟨i, q, hzeq⟩)

/-! ### 7. `ClosedPointWedge Hedgehog (I × I)` (row 5364) -/

private theorem hedgehog_nonempty : Nonempty Spaces.CountableMetricHedgehog.Hedgehog :=
  ⟨⟨0, fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩⟩

private theorem hedgehog_hasClosedPoint :
    HasClosedPoint Spaces.CountableMetricHedgehog.Hedgehog :=
  have _ := hedgehog_nonempty; hasClosedPoint_of_t1Space

private theorem unitSq_hasClosedPoint : HasClosedPoint (I × I) := hasClosedPoint_of_t1Space

/-- `ClosedPointWedge Hedgehog (I × I)` is completely metrizable. -/
theorem hedgehogSq_completelyMetrizable :
    IsCompletelyMetrizableSpace
      (ClosedPointWedge Spaces.CountableMetricHedgehog.Hedgehog (I × I)) := by
  have _ := hedgehog_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  have _ : IsCompletelyMetrizableSpace Spaces.CountableMetricHedgehog.Hedgehog :=
    Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace
  exact ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge Hedgehog (I × I)` is separable. -/
theorem hedgehogSq_separable :
    SeparableSpace (ClosedPointWedge Spaces.CountableMetricHedgehog.Hedgehog (I × I)) := by
  have _ := hedgehog_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  have _ : SeparableSpace Spaces.CountableMetricHedgehog.Hedgehog :=
    Spaces.CountableMetricHedgehog.separable
  exact wedge_separable

/-- `ClosedPointWedge Hedgehog (I × I)` is not compact. -/
theorem hedgehogSq_not_compact :
    ¬CompactSpace (ClosedPointWedge Spaces.CountableMetricHedgehog.Hedgehog (I × I)) := by
  have _ := hedgehog_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  exact wedge_not_compact_left Spaces.CountableMetricHedgehog.not_compact

/-- `ClosedPointWedge Hedgehog (I × I)` has the fixed-point property. -/
theorem hedgehogSq_fpp :
    FixedPointProperty (ClosedPointWedge Spaces.CountableMetricHedgehog.Hedgehog (I × I)) := by
  have _ := hedgehog_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  have _ : FixedPointProperty Spaces.CountableMetricHedgehog.Hedgehog :=
    Spaces.CountableMetricHedgehog.fpp
  have _ : FixedPointProperty (I × I) := by
    have _ : FixedPointProperty (Fin 2 → I) := fixedPointProperty_fin_unitInterval 2
    exact Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.finTwoArrow (X := I))
  exact wedge_fixedPointProperty_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge Hedgehog (I × I)` does not have a countable dispersion set. -/
theorem hedgehogSq_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet
      (ClosedPointWedge Spaces.CountableMetricHedgehog.Hedgehog (I × I)) := fun h ↦ by
  have _ := hedgehog_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  have _ : HasCountableDispersionSet (I × I) := (wedge_hasCountableDispersionSet_iff.1 h).2
  have _ : DimAtMostOneSpace (I × I) :=
    sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne
  exact not_dimAtMostOneSpace_unitInterval_sq inferInstance

/-! ### 8. `ClosedPointWedge CombSpace (I × I)` (rows 5373, 5404, 5419) -/

private theorem combSpace_hasClosedPoint : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space

/-- `ClosedPointWedge CombSpace (I × I)` is completely metrizable. -/
theorem combSq_completelyMetrizable :
    IsCompletelyMetrizableSpace (ClosedPointWedge CombSpace (I × I)) := by
  have _ := combSpace_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  exact ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge CombSpace (I × I)` is separable. -/
theorem combSq_separable : SeparableSpace (ClosedPointWedge CombSpace (I × I)) := by
  have _ := combSpace_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  exact wedge_separable

/-- `ClosedPointWedge CombSpace (I × I)` is preconnected. -/
theorem combSq_preconnected : PreconnectedSpace (ClosedPointWedge CombSpace (I × I)) := by
  have _ := combSpace_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  exact ClosedPointWedge.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge CombSpace (I × I)` is not locally connected. -/
theorem combSq_not_locallyConnected :
    ¬LocallyConnectedSpace (ClosedPointWedge CombSpace (I × I)) := fun h ↦ by
  have _ := combSpace_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  exact CombSpace.not_locallyConnectedSpace (ClosedPointWedge.locallyConnectedSpace_iff.1 h).1

/-- `ClosedPointWedge CombSpace (I × I)` has the fixed-point property. -/
theorem combSq_fpp : FixedPointProperty (ClosedPointWedge CombSpace (I × I)) := by
  have _ := combSpace_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  have _ : FixedPointProperty CombSpace := combSpace_fixedPointProperty
  have _ : FixedPointProperty (I × I) := by
    have _ : FixedPointProperty (Fin 2 → I) := fixedPointProperty_fin_unitInterval 2
    exact Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.finTwoArrow (X := I))
  exact wedge_fixedPointProperty_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge CombSpace (I × I)` does not have covering dimension at most one. -/
theorem combSq_not_dimAtMostOne :
    ¬DimAtMostOneSpace (ClosedPointWedge CombSpace (I × I)) := fun h ↦ by
  have _ := combSpace_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  exact not_dimAtMostOneSpace_unitInterval_sq (wedge_dimAtMostOne_iff.1 h).2

/-- `ClosedPointWedge CombSpace (I × I)` is finite-dimensional. -/
theorem combSq_finiteDimensional :
    FiniteDimensionalSpace (ClosedPointWedge CombSpace (I × I)) := by
  have _ := combSpace_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  have _ : FiniteDimensionalSpace (ℝ × ℝ) := plane_finiteDimensional
  have _ : FiniteDimensionalSpace CombSpace := by
    have hcl : IsClosedEmbedding (Subtype.val : CombSpace → ℝ × ℝ) :=
      continuous_subtypeVal.isClosedEmbedding Subtype.val_injective
    exact finiteDimensionalSpace_of_isClosedEmbedding hcl
  have _ : FiniteDimensionalSpace (I × I) := by
    have hcl : IsClosedEmbedding (fun p : I × I ↦ ((p.1 : ℝ), (p.2 : ℝ))) :=
      IsClosedEmbedding.prodMap isClosed_Icc.isClosedEmbedding_subtypeVal
        isClosed_Icc.isClosedEmbedding_subtypeVal
    exact finiteDimensionalSpace_of_isClosedEmbedding hcl
  exact wedge_finiteDimensional_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge CombSpace (I × I)` is countable-dimensional. -/
theorem combSq_countableDimensional :
    CountableDimensionalSpace (ClosedPointWedge CombSpace (I × I)) := by
  have _ := combSpace_hasClosedPoint
  have _ := unitSq_hasClosedPoint
  have _ : FiniteDimensionalSpace (ℝ × ℝ) := plane_finiteDimensional
  have _ : FiniteDimensionalSpace CombSpace :=
    finiteDimensionalSpace_of_isClosedEmbedding
      (continuous_subtypeVal.isClosedEmbedding Subtype.val_injective)
  have _ : CountableDimensionalSpace CombSpace :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have _ : CountableDimensionalSpace (I × I) := by
    have _ : CountableDimensionalSpace I := by
      have _ : EmbeddableInRealLine I := ⟨Subtype.val, Topology.IsEmbedding.subtypeVal⟩
      have _ : DimAtMostOneSpace I := embeddableInRealLine_dimAtMostOne
      exact dimAtMostOne_secondCountable_regular_countableDimensional
    exact prod_countableDimensional
  exact wedge_countableDimensional_iff.2 ⟨inferInstance, inferInstance⟩

/-! ### 9. `ClosedPointWedge CompleteQBranchingTree I` (row 5385) -/

private theorem qTree_hasClosedPoint :
    HasClosedPoint OpenProblemFrontierSpaces.CompleteQBranchingTree := by
  have _ : Nonempty OpenProblemFrontierSpaces.CompleteQBranchingTree := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact OpenProblemFrontierSpaces.completeQBranchingTree_not_sigmaCompact inferInstance
  exact hasClosedPoint_of_t1Space

private theorem unitI_hasClosedPoint : HasClosedPoint I := hasClosedPoint_of_t1Space

/-- `ClosedPointWedge CompleteQBranchingTree I` is completely metrizable. -/
theorem qTreeUnit_completelyMetrizable :
    IsCompletelyMetrizableSpace
      (ClosedPointWedge OpenProblemFrontierSpaces.CompleteQBranchingTree I) := by
  have _ := qTree_hasClosedPoint
  have _ := unitI_hasClosedPoint
  exact ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge CompleteQBranchingTree I` is separable. -/
theorem qTreeUnit_separable :
    SeparableSpace (ClosedPointWedge OpenProblemFrontierSpaces.CompleteQBranchingTree I) := by
  have _ := qTree_hasClosedPoint
  have _ := unitI_hasClosedPoint
  exact wedge_separable

/-- `ClosedPointWedge CompleteQBranchingTree I` has the fixed-point property. -/
theorem qTreeUnit_fpp :
    FixedPointProperty (ClosedPointWedge OpenProblemFrontierSpaces.CompleteQBranchingTree I) := by
  have _ := qTree_hasClosedPoint
  have _ := unitI_hasClosedPoint
  have _ : FixedPointProperty OpenProblemFrontierSpaces.CompleteQBranchingTree :=
    OpenProblemFrontierSpaces.completeQBranchingTree_fpp
  have _ : FixedPointProperty I := unitInterval_fixedPointProperty
  exact wedge_fixedPointProperty_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge CompleteQBranchingTree I` is not σ-compact. -/
theorem qTreeUnit_not_sigmaCompact :
    ¬SigmaCompactSpace (ClosedPointWedge OpenProblemFrontierSpaces.CompleteQBranchingTree I) := by
  have _ := qTree_hasClosedPoint
  have _ := unitI_hasClosedPoint
  exact wedge_not_sigmaCompact_left
    OpenProblemFrontierSpaces.completeQBranchingTree_not_sigmaCompact

/-- `ClosedPointWedge CompleteQBranchingTree I` is not biconnected. -/
theorem qTreeUnit_not_biconnected :
    ¬BiconnectedSpace (ClosedPointWedge OpenProblemFrontierSpaces.CompleteQBranchingTree I) := by
  have _ := qTree_hasClosedPoint
  have _ := unitI_hasClosedPoint
  have hI_noDisp : ¬HasDispersionPoint I := fun ⟨p, hp⟩ ↦ by
    by_cases hp0 : (p : ℝ) ≤ 1 / 2
    · have hconn : IsPreconnected {t : I | (1 / 2 : ℝ) < t} := by
        have h1 : IsPreconnected (Ioc (1 / 2 : ℝ) 1) := isPreconnected_Ioc
        let f : ℝ → I := projIcc 0 1 zero_le_one
        have heq : f '' Ioc (1 / 2 : ℝ) 1 = {t : I | (1 / 2 : ℝ) < t} := by
          ext t
          simp only [mem_image, mem_Ioc, mem_ofPred_eq]
          constructor
          · rintro ⟨r, ⟨hr1, hr2⟩, rfl⟩
            change (1 / 2 : ℝ) < max 0 (min 1 r)
            rw [min_eq_right hr2, max_eq_right (by linarith)]
            exact hr1
          · intro ht
            refine ⟨t.val, ⟨ht, t.property.2⟩, Subtype.ext ?_⟩
            change max 0 (min 1 t.val) = t.val
            rw [min_eq_right t.property.2, max_eq_right t.property.1]
        rw [← heq]
        exact h1.image f continuous_projIcc.continuousOn
      have hdisj : {t : I | (1 / 2 : ℝ) < t} ⊆ ({p}ᶜ : Set I) := fun t ht htp ↦ by
        subst htp
        have ht' : (1 / 2 : ℝ) < t.val := ht
        linarith
      have hss := hp _ hdisj hconn
      have ha : (⟨3 / 4, by norm_num, by norm_num⟩ : I) ∈ {t : I | (1 / 2 : ℝ) < t} := by
        change (1 / 2 : ℝ) < 3 / 4; norm_num
      have hb : (1 : I) ∈ {t : I | (1 / 2 : ℝ) < t} := by change (1 / 2 : ℝ) < 1; norm_num
      have := congrArg Subtype.val (hss ha hb)
      norm_num at this
    · have hconn : IsPreconnected {t : I | (t : ℝ) < 1 / 2} := by
        have h1 : IsPreconnected (Ico (0 : ℝ) (1 / 2)) := isPreconnected_Ico
        let f : ℝ → I := projIcc 0 1 zero_le_one
        have heq : f '' Ico (0 : ℝ) (1 / 2) = {t : I | (t : ℝ) < 1 / 2} := by
          ext t
          simp only [mem_image, mem_Ico, mem_ofPred_eq]
          constructor
          · rintro ⟨r, ⟨hr1, hr2⟩, rfl⟩
            change max 0 (min 1 r) < 1 / 2
            rw [min_eq_right (by linarith), max_eq_right hr1]
            exact hr2
          · intro ht
            refine ⟨t.val, ⟨t.property.1, ht⟩, Subtype.ext ?_⟩
            change max 0 (min 1 t.val) = t.val
            rw [min_eq_right t.property.2, max_eq_right t.property.1]
        rw [← heq]
        exact h1.image f continuous_projIcc.continuousOn
      have hdisj : {t : I | (t : ℝ) < 1 / 2} ⊆ ({p}ᶜ : Set I) := fun t ht htp ↦ by
        subst htp
        have ht' : (t : ℝ) < 1 / 2 := ht
        linarith
      have hss := hp _ hdisj hconn
      have ha : (0 : I) ∈ {t : I | (t : ℝ) < 1 / 2} := by change (0 : ℝ) < 1 / 2; norm_num
      have hb : (⟨1 / 4, by norm_num, by norm_num⟩ : I) ∈ {t : I | (t : ℝ) < 1 / 2} := by
        change (1 / 4 : ℝ) < 1 / 2; norm_num
      have := congrArg Subtype.val (hss ha hb)
      norm_num at this
  have _ : PreconnectedSpace OpenProblemFrontierSpaces.CompleteQBranchingTree := by
    by_contra h
    exact not_fpp_of_not_preconnected h OpenProblemFrontierSpaces.completeQBranchingTree_fpp
  have _ : Nontrivial OpenProblemFrontierSpaces.CompleteQBranchingTree := by
    by_contra hsub
    rw [not_nontrivial_iff_subsingleton] at hsub
    exact OpenProblemFrontierSpaces.completeQBranchingTree_not_sigmaCompact inferInstance
  exact ClosedPointWedge.not_biconnectedSpace_of_not_hasDispersionPoint_right hI_noDisp

/-! ### 10. `ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)` (row 5421) -/

private theorem sineCurve_hasClosedPoint : HasClosedPoint ClosedTopologistsSineCurve :=
  hasClosedPoint_of_t1Space

private theorem hilbertCube_hasClosedPoint : HasClosedPoint (ℕ → I) := hasClosedPoint_of_t1Space

/-- `ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)` is completely metrizable. -/
theorem sineHc_completelyMetrizable :
    IsCompletelyMetrizableSpace (ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)) := by
  have _ := sineCurve_hasClosedPoint
  have _ := hilbertCube_hasClosedPoint
  have _ : IsCompletelyMetrizableSpace ClosedTopologistsSineCurve :=
    ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
  exact ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)` is separable. -/
theorem sineHc_separable :
    SeparableSpace (ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)) := by
  have _ := sineCurve_hasClosedPoint
  have _ := hilbertCube_hasClosedPoint
  exact wedge_separable

/-- `ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)` is not contractible. -/
theorem sineHc_not_contractible :
    ¬ContractibleSpace (ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)) := fun _ ↦ by
  have _ := sineCurve_hasClosedPoint
  have _ := hilbertCube_hasClosedPoint
  have _ : ContractibleSpace ClosedTopologistsSineCurve :=
    wedge_contractible_left (Y := ℕ → I)
  have _ : PathPreconnectedSpace ClosedTopologistsSineCurve := contractible_pathPreconnected
  exact ClosedTopologistsSineCurve.not_pathPreconnectedSpace inferInstance

/-- `ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)` is not finite-dimensional. -/
theorem sineHc_not_finiteDimensional :
    ¬FiniteDimensionalSpace (ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)) := fun h ↦ by
  have _ := sineCurve_hasClosedPoint
  have _ := hilbertCube_hasClosedPoint
  exact not_finiteDimensionalSpace_hilbertCube (wedge_finiteDimensional_iff.1 h).2

/-- `ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)` has the fixed-point property. -/
theorem sineHc_fpp :
    FixedPointProperty (ClosedPointWedge ClosedTopologistsSineCurve (ℕ → I)) := by
  have _ := sineCurve_hasClosedPoint
  have _ := hilbertCube_hasClosedPoint
  have _ : FixedPointProperty ClosedTopologistsSineCurve := closedSineCurve_fixedPointProperty
  have _ : FixedPointProperty (ℕ → I) := fixedPointProperty_hilbertCube
  exact wedge_fixedPointProperty_iff.2 ⟨inferInstance, inferInstance⟩

/-! ### 11. `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)` (rows 5411, 5417) -/

private theorem realPower_hasClosedPoint : HasClosedPoint (ℕ → ℝ) := hasClosedPoint_of_t1Space

/-- `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)` is completely metrizable. -/
theorem realPowerWedge_completelyMetrizable :
    IsCompletelyMetrizableSpace (ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)) := by
  have _ := realPower_hasClosedPoint
  exact ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)` is separable. -/
theorem realPowerWedge_separable : SeparableSpace (ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)) := by
  have _ := realPower_hasClosedPoint
  exact wedge_separable

/-- `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)` is locally connected. -/
theorem realPowerWedge_locallyConnected :
    LocallyConnectedSpace (ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)) := by
  have _ := realPower_hasClosedPoint
  exact ClosedPointWedge.locallyConnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)` is path preconnected. -/
theorem realPowerWedge_pathPreconnected :
    PathPreconnectedSpace (ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)) := by
  have _ := realPower_hasClosedPoint
  exact ClosedPointWedge.pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)` is nowhere locally compact. -/
theorem realPowerWedge_nowhereLocallyCompact :
    NowhereLocallyCompactSpace (ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)) := by
  have _ := realPower_hasClosedPoint
  have _ : NowhereLocallyCompactSpace (ℕ → ℝ) :=
    piNat_nowhereLocallyCompact (X := ℝ) fun _ ↦ noncompact_univ ℝ isCompact_univ
  exact wedge_nowhereLocallyCompact

/-- No single point disconnects `ℕ → ℝ`. -/
private theorem realPower_compl_singleton_preconnected (q : ℕ → ℝ) :
    IsPreconnected ({q}ᶜ : Set (ℕ → ℝ)) := by
  let e : (ℕ → ℝ) ≃ₜ ℝ × (ℕ → ℝ) :=
    { toFun := fun f ↦ (f 0, fun n ↦ f (n + 1))
      invFun := fun p n ↦ match n with | 0 => p.1 | k + 1 => p.2 k
      left_inv := fun f ↦ by ext n; cases n <;> rfl
      right_inv := fun p ↦ by ext <;> rfl
      continuous_toFun := (continuous_apply 0).prodMk
        (continuous_pi fun n ↦ continuous_apply (n + 1))
      continuous_invFun := continuous_pi fun n ↦ by
        cases n
        · exact continuous_fst
        · exact (continuous_apply _).comp continuous_snd }
  have hp : IsPreconnected ({e q}ᶜ : Set (ℝ × (ℕ → ℝ))) := by
    obtain ⟨a, ha⟩ := exists_ne (e q).1
    obtain ⟨b, hb⟩ := exists_ne (e q).2
    let col (x : ℝ) : Set (ℝ × (ℕ → ℝ)) := {x} ×ˢ univ
    let row (y : ℕ → ℝ) : Set (ℝ × (ℕ → ℝ)) := univ ×ˢ {y}
    have hcol (x : ℝ) : IsPreconnected (col x) := isPreconnected_singleton.prod isPreconnected_univ
    have hrow (y : ℕ → ℝ) : IsPreconnected (row y) :=
      isPreconnected_univ.prod isPreconnected_singleton
    refine isPreconnected_of_forall (a, b) fun ⟨x, y⟩ hxy ↦ ?_
    by_cases hx : x = (e q).1
    · have hy : y ≠ (e q).2 := fun h ↦ hxy (Prod.ext hx h)
      refine ⟨col a ∪ row y, union_subset (fun z hz he ↦ ha ((mem_singleton_iff.1 hz.1).symm.trans
        (congrArg Prod.fst he))) (fun z hz he ↦ hy ((mem_singleton_iff.1 hz.2).symm.trans
        (congrArg Prod.snd he))), Or.inl ⟨rfl, trivial⟩, Or.inr ⟨trivial, rfl⟩,
        (hcol a).union (a, y) ⟨rfl, trivial⟩ ⟨trivial, rfl⟩ (hrow y)⟩
    · refine ⟨row b ∪ col x, union_subset (fun z hz he ↦ hb ((mem_singleton_iff.1 hz.2).symm.trans
        (congrArg Prod.snd he))) (fun z hz he ↦ hx ((mem_singleton_iff.1 hz.1).symm.trans
        (congrArg Prod.fst he))), Or.inl ⟨trivial, rfl⟩, Or.inr ⟨rfl, trivial⟩,
        (hrow b).union (x, b) ⟨trivial, rfl⟩ ⟨rfl, trivial⟩ (hcol x)⟩
  have heq : e.symm '' ({e q}ᶜ : Set (ℝ × (ℕ → ℝ))) = {q}ᶜ := by
    rw [e.symm.image_compl, image_singleton, e.symm_apply_apply]
  rw [← heq]
  exact hp.image e.symm e.symm.continuous.continuousOn

/-- `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)` is not homogeneous. -/
theorem realPowerWedge_not_homogeneous :
    ¬HomogeneousSpace (ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)) := by
  have _ := realPower_hasClosedPoint
  obtain ⟨q, hq⟩ := exists_ne (ClosedPointWedge.canonicalBasepoint realPower_hasClosedPoint)
  exact wedge_not_homogeneous_of_nonCutPoint_left ⟨q, hq, realPower_compl_singleton_preconnected q⟩

/-- `ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)` is not bihomogeneous. -/
theorem realPowerWedge_not_bihomogeneous :
    ¬BihomogeneousSpace (ClosedPointWedge (ℕ → ℝ) (ℕ → ℝ)) :=
  not_bihomogeneous_of_not_homogeneous realPowerWedge_not_homogeneous

/-! ### 12. `ℝ ⊕ (ℝ × ℝ)` (rows 5420, 5424) -/

/-- `ℝ ⊕ (ℝ × ℝ)` is countable dense homogeneous. -/
theorem realSumPlane_cdh : CountableDenseHomogeneousSpace (ℝ ⊕ (ℝ × ℝ)) := by
  have _ : CountableDenseHomogeneousSpace ℝ := realLine_countableDenseHomogeneous
  have _ : CountableDenseHomogeneousSpace (ℝ × ℝ) := plane_countableDenseHomogeneous
  exact sum_cdh_of_cdh

/-- `ℝ ⊕ (ℝ × ℝ)` has no isolated points. -/
theorem realSumPlane_not_hasIsolatedPoint : ¬HasIsolatedPoint (ℝ ⊕ (ℝ × ℝ)) := by
  have hR : ¬HasIsolatedPoint ℝ := fun ⟨⟨x, hx⟩⟩ ↦ by
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hx x rfl
    have : x + ε / 2 ∈ ({x} : Set ℝ) :=
      hball (by rw [Metric.mem_ball, Real.dist_eq]; simp [abs_of_pos (half_pos hε)]; linarith)
    linarith [mem_singleton_iff.1 this]
  have hP : ¬HasIsolatedPoint (ℝ × ℝ) := fun ⟨⟨p, hp⟩⟩ ↦ by
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hp p rfl
    have : (p.1 + ε / 2, p.2) ∈ ({p} : Set (ℝ × ℝ)) := hball <| by
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp [abs_of_pos (half_pos hε), max_lt_iff, hε]
    have := congrArg Prod.fst (mem_singleton_iff.1 this)
    linarith
  exact sum_not_hasIsolatedPoint hR hP

/-- `ℝ ⊕ (ℝ × ℝ)` is not homogeneous (removing a point from the `ℝ` component disconnects it,
whereas removing a point from the `ℝ × ℝ` component leaves it connected). -/
theorem realSumPlane_not_homogeneous : ¬HomogeneousSpace (ℝ ⊕ (ℝ × ℝ)) := by
  intro hh
  obtain ⟨h, h0⟩ := hh.out (Sum.inl (0 : ℝ)) (Sum.inr (0, 0))
  have hL : connectedComponent (Sum.inl (0 : ℝ) : ℝ ⊕ (ℝ × ℝ)) = range Sum.inl := by
    apply Subset.antisymm
    · exact (isClopen_range_inl : IsClopen (range (Sum.inl : ℝ → ℝ ⊕ (ℝ × ℝ))))
        |>.connectedComponent_subset ⟨0, rfl⟩
    · exact (isPreconnected_range continuous_inl).subset_connectedComponent ⟨0, rfl⟩
  have hR : connectedComponent (Sum.inr ((0 : ℝ), (0 : ℝ)) : ℝ ⊕ (ℝ × ℝ)) = range Sum.inr := by
    apply Subset.antisymm
    · exact (isClopen_range_inr : IsClopen (range (Sum.inr : ℝ × ℝ → ℝ ⊕ (ℝ × ℝ))))
        |>.connectedComponent_subset ⟨(0, 0), rfl⟩
    · exact (isPreconnected_range continuous_inr).subset_connectedComponent ⟨(0, 0), rfl⟩
  have hcomp_eq : h '' range (Sum.inl : ℝ → ℝ ⊕ (ℝ × ℝ)) =
      range (Sum.inr : ℝ × ℝ → ℝ ⊕ (ℝ × ℝ)) := by
    apply Subset.antisymm
    · rw [← hL, ← hR, ← h0]
      exact (isPreconnected_connectedComponent.image h
        h.continuous.continuousOn).subset_connectedComponent
        ⟨Sum.inl 0, mem_connectedComponent, rfl⟩
    · intro y hy
      have hpre : h.symm '' range (Sum.inr : ℝ × ℝ → ℝ ⊕ (ℝ × ℝ)) ⊆
          range (Sum.inl : ℝ → ℝ ⊕ (ℝ × ℝ)) := by
        rw [← hL, ← hR]
        have h0' : h.symm (Sum.inr (0, 0)) = Sum.inl 0 := by rw [← h0, h.symm_apply_apply]
        rw [← h0']
        exact (isPreconnected_connectedComponent.image h.symm
          h.symm.continuous.continuousOn).subset_connectedComponent
          ⟨Sum.inr (0, 0), mem_connectedComponent, rfl⟩
      exact ⟨h.symm y, hpre ⟨y, hy, rfl⟩, h.apply_symm_apply y⟩
  have hR_punct : IsPreconnected ((range (Sum.inr : ℝ × ℝ → ℝ ⊕ (ℝ × ℝ))) \ {Sum.inr (0, 0)}) := by
    have hP : IsPreconnected ({((0 : ℝ), (0 : ℝ))}ᶜ : Set (ℝ × ℝ)) := by
      let col (x : ℝ) : Set (ℝ × ℝ) := {x} ×ˢ univ
      let row (y : ℝ) : Set (ℝ × ℝ) := univ ×ˢ {y}
      refine isPreconnected_of_forall ((1 : ℝ), (1 : ℝ)) fun ⟨x, y⟩ hxy ↦ ?_
      by_cases hx : x = 0
      · have hy : y ≠ 0 := fun h ↦ hxy (Prod.ext hx h)
        refine ⟨col 1 ∪ row y, union_subset (fun z hz he ↦ by
            have := mem_singleton_iff.1 hz.1; have := congrArg Prod.fst he; linarith)
          (fun z hz he ↦ hy ((mem_singleton_iff.1 hz.2).symm.trans (congrArg Prod.snd he))),
          Or.inl ⟨rfl, trivial⟩, Or.inr ⟨trivial, rfl⟩,
          (isPreconnected_singleton.prod isPreconnected_univ).union (1, y)
            ⟨rfl, trivial⟩ ⟨trivial, rfl⟩ (isPreconnected_univ.prod isPreconnected_singleton)⟩
      · refine ⟨row 1 ∪ col x, union_subset (fun z hz he ↦ by
            have := mem_singleton_iff.1 hz.2; have := congrArg Prod.snd he; linarith)
          (fun z hz he ↦ hx ((mem_singleton_iff.1 hz.1).symm.trans (congrArg Prod.fst he))),
          Or.inl ⟨trivial, rfl⟩, Or.inr ⟨rfl, trivial⟩,
          (isPreconnected_univ.prod isPreconnected_singleton).union (x, 1)
            ⟨trivial, rfl⟩ ⟨rfl, trivial⟩ (isPreconnected_singleton.prod isPreconnected_univ)⟩
    have heq : Sum.inr '' ({((0 : ℝ), (0 : ℝ))}ᶜ : Set (ℝ × ℝ)) =
        (range (Sum.inr : ℝ × ℝ → ℝ ⊕ (ℝ × ℝ))) \ {Sum.inr (0, 0)} := by
      ext z
      simp only [mem_image, mem_compl_iff, mem_singleton_iff, Set.mem_sdiff, mem_range]
      constructor
      · rintro ⟨p, hp, rfl⟩; exact ⟨⟨p, rfl⟩, fun he ↦ hp (Sum.inr_injective he)⟩
      · rintro ⟨⟨p, rfl⟩, hp⟩; exact ⟨p, fun he ↦ hp (congrArg Sum.inr he), rfl⟩
    rw [← heq]
    exact hP.image _ continuous_inr.continuousOn
  have hL_punct : IsPreconnected ((range (Sum.inl : ℝ → ℝ ⊕ (ℝ × ℝ))) \ {Sum.inl 0}) := by
    have heq : h.symm '' ((range (Sum.inr : ℝ × ℝ → ℝ ⊕ (ℝ × ℝ))) \ {Sum.inr (0, 0)}) =
        (range (Sum.inl : ℝ → ℝ ⊕ (ℝ × ℝ))) \ {Sum.inl 0} := by
      rw [← hcomp_eq, ← h0, image_sdiff h.symm.injective, image_singleton]
      ext z; simp
    rw [← heq]
    exact hR_punct.image h.symm h.symm.continuous.continuousOn
  obtain ⟨z, _, hz1, hz2⟩ := hL_punct (Sum.inl '' Iio 0) (Sum.inl '' Ioi 0)
    (isOpenMap_inl _ isOpen_Iio) (isOpenMap_inl _ isOpen_Ioi)
    (by
      rintro _ ⟨⟨r, rfl⟩, hr⟩
      have hr0 : r ≠ 0 := fun h ↦ hr (congrArg Sum.inl h)
      rcases lt_or_gt_of_ne hr0 with hlt | hgt
      · exact Or.inl ⟨r, hlt, rfl⟩
      · exact Or.inr ⟨r, hgt, rfl⟩)
    ⟨Sum.inl (-1), ⟨⟨-1, rfl⟩, fun h ↦ by linarith [Sum.inl_injective h]⟩, -1, by norm_num, rfl⟩
    ⟨Sum.inl 1, ⟨⟨1, rfl⟩, fun h ↦ by linarith [Sum.inl_injective h]⟩, 1, by norm_num, rfl⟩
  obtain ⟨r1, hr1, rfl⟩ := hz1
  obtain ⟨r2, hr2, heq⟩ := hz2
  have := Sum.inl_injective heq
  linarith [show r1 < 0 from hr1, show (0 : ℝ) < r2 from hr2]

/-- `ℝ ⊕ (ℝ × ℝ)` is not bihomogeneous. -/
theorem realSumPlane_not_bihomogeneous : ¬BihomogeneousSpace (ℝ ⊕ (ℝ × ℝ)) :=
  not_bihomogeneous_of_not_homogeneous realSumPlane_not_homogeneous

/-- `ℝ ⊕ (ℝ × ℝ)` is locally compact. -/
theorem realSumPlane_locallyCompact : LocallyCompactSpace (ℝ ⊕ (ℝ × ℝ)) := sum_locallyCompact

/-- `ℝ ⊕ (ℝ × ℝ)` is σ-compact. -/
theorem realSumPlane_sigmaCompact : SigmaCompactSpace (ℝ ⊕ (ℝ × ℝ)) := sum_sigmaCompact

/-- `ℝ ⊕ (ℝ × ℝ)` is locally connected. -/
theorem realSumPlane_locallyConnected : LocallyConnectedSpace (ℝ ⊕ (ℝ × ℝ)) := sum_locallyConnected

/-! ### 13. `ℝ ⊕ OnePoint ℕ` (rows 5410, 5414) -/

/-- `OnePoint ℕ` is Polish (compact, second-countable, metrizable via embedding in `ℝ`). -/
private theorem onePointNat_polish : PolishSpace (OnePoint ℕ) := by
  have _ : EmbeddableInRealLine (OnePoint ℕ) :=
    onePoint_embeddableInRealLine_of_discrete_countable
  obtain ⟨f, hf⟩ := EmbeddableInRealLine.out (X := OnePoint ℕ)
  have _ : SecondCountableTopology (OnePoint ℕ) := hf.secondCountableTopology
  have _ : MetrizableSpace (OnePoint ℕ) := hf.metrizableSpace
  have _ : IsCompletelyMetrizableSpace (OnePoint ℕ) :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact inferInstance

/-- `ℝ ⊕ OnePoint ℕ` is completely metrizable. -/
theorem realSumOnePointNat_completelyMetrizable :
    IsCompletelyMetrizableSpace (ℝ ⊕ OnePoint ℕ) := by
  have _ : PolishSpace (OnePoint ℕ) := onePointNat_polish
  exact inferInstance

/-- `ℝ ⊕ OnePoint ℕ` is separable. -/
theorem realSumOnePointNat_separable : SeparableSpace (ℝ ⊕ OnePoint ℕ) := by
  have _ : PolishSpace (OnePoint ℕ) := onePointNat_polish
  exact inferInstance

/-- `ℝ ⊕ OnePoint ℕ` embeds in the real line. -/
theorem realSumOnePointNat_embeddableInRealLine : EmbeddableInRealLine (ℝ ⊕ OnePoint ℕ) := by
  have _ : EmbeddableInRealLine ℝ := ⟨id, Topology.IsEmbedding.id⟩
  have _ : EmbeddableInRealLine (OnePoint ℕ) :=
    onePoint_embeddableInRealLine_of_discrete_countable
  exact sum_embeddableInRealLine_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ℝ ⊕ OnePoint ℕ` is not linearly orderable. -/
theorem realSumOnePointNat_not_linearlyOrderable :
    ¬∃ o : LinearOrder (ℝ ⊕ OnePoint ℕ), @OrderTopology (ℝ ⊕ OnePoint ℕ) _ o.toPreorder :=
  not_linearlyOrderable_real_sum_compact

/-- Every open neighborhood of `∞` in `OnePoint ℕ` contains `OnePoint.some n` for some `n`. -/
private theorem exists_some_mem_of_infty_mem {U : Set (OnePoint ℕ)} (hUo : IsOpen U)
    (hinf : OnePoint.infty ∈ U) : ∃ n : ℕ, OnePoint.some n ∈ U := by
  have hcomp : IsCompact (((OnePoint.some : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ) :=
    ((OnePoint.isOpen_iff_of_mem hinf).1 hUo).2
  have hfin : (((OnePoint.some : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ).Finite :=
    hcomp.finite_of_discrete
  by_contra h
  push Not at h
  have huniv : (((OnePoint.some : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ) = univ :=
    eq_univ_of_forall fun n ↦ h n
  rw [huniv] at hfin
  exact Infinite.not_finite (Set.finite_univ_iff.1 hfin)

/-- `OnePoint ℕ` is not locally connected. -/
private theorem onePointNat_not_locallyConnected : ¬LocallyConnectedSpace (OnePoint ℕ) := by
  intro hlc
  obtain ⟨V, _, hVo, hinfV, hVconn⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
    hlc (OnePoint.infty : OnePoint ℕ) univ Filter.univ_mem
  obtain ⟨n, hn⟩ := exists_some_mem_of_infty_mem hVo hinfV
  have hclopen : IsClopen ({OnePoint.some n} : Set (OnePoint ℕ)) :=
    ⟨isClosed_singleton, by
      simpa [image_singleton] using
        OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete {n})⟩
  obtain ⟨z, _, hz1, hz2⟩ := hVconn.2 ({OnePoint.some n}) ({OnePoint.some n}ᶜ) hclopen.isOpen
    hclopen.isClosed.isOpen_compl (fun z _ ↦ by by_cases h : z = OnePoint.some n <;> simp [h])
    ⟨OnePoint.some n, hn, rfl⟩ ⟨OnePoint.infty, hinfV, by simp⟩
  exact hz2 hz1

/-- `ℝ ⊕ OnePoint ℕ` is not locally connected. -/
theorem realSumOnePointNat_not_locallyConnected : ¬LocallyConnectedSpace (ℝ ⊕ OnePoint ℕ) :=
  sum_not_locallyConnected_right onePointNat_not_locallyConnected

/-- `ℝ ⊕ OnePoint ℕ` is not countable dense homogeneous (its set of isolated points is not closed,
since `∞` lies in the closure of `ℕ`). -/
theorem realSumOnePointNat_not_cdh : ¬CountableDenseHomogeneousSpace (ℝ ⊕ OnePoint ℕ) := by
  intro _
  have _ : PolishSpace (OnePoint ℕ) := onePointNat_polish
  have hcl : IsClosed {z : ℝ ⊕ OnePoint ℕ | IsOpen ({z} : Set (ℝ ⊕ OnePoint ℕ))} :=
    (cdh_isClopen_isolatedPoints (X := ℝ ⊕ OnePoint ℕ)).isClosed
  have hinf_not : Sum.inr (OnePoint.infty : OnePoint ℕ) ∉
      {z : ℝ ⊕ OnePoint ℕ | IsOpen ({z} : Set (ℝ ⊕ OnePoint ℕ))} := by
    intro hopen
    have h1 : IsOpen ({OnePoint.infty} : Set (OnePoint ℕ)) := by
      have hpre : Sum.inr ⁻¹' ({Sum.inr OnePoint.infty} : Set (ℝ ⊕ OnePoint ℕ)) =
          {OnePoint.infty} := by ext z; simp
      rw [← hpre]
      exact hopen.preimage continuous_inr
    obtain ⟨n, hn⟩ := exists_some_mem_of_infty_mem h1 rfl
    exact OnePoint.coe_ne_infty n hn
  have hinf_cl : Sum.inr (OnePoint.infty : OnePoint ℕ) ∈
      closure {z : ℝ ⊕ OnePoint ℕ | IsOpen ({z} : Set (ℝ ⊕ OnePoint ℕ))} := by
    rw [_root_.mem_closure_iff]
    intro U hUo hinfU
    have hU' : IsOpen (Sum.inr ⁻¹' U : Set (OnePoint ℕ)) := hUo.preimage continuous_inr
    obtain ⟨n, hn⟩ := exists_some_mem_of_infty_mem hU' hinfU
    refine ⟨Sum.inr (OnePoint.some n), hn, ?_⟩
    have ho1 : IsOpen ({OnePoint.some n} : Set (OnePoint ℕ)) := by
      simpa [image_singleton] using
        OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete {n})
    simpa [image_singleton] using isOpenMap_inr _ ho1
  exact hinf_not (hcl.closure_eq ▸ hinf_cl)

/-! ### 14. `[0, 1] ∪ ([√2 + 1, 3) \ ℚ)` inside `ℝ` (rows 5433, 5438) -/

/-- The left endpoint `√2 + 1` of the irrational piece of `IntervalPlusIrrationals`. -/
def irrCut : ℝ := Real.sqrt 2 + 1

private theorem irrCut_gt_two : 2 < irrCut := by
  have h1 : (1 : ℝ) < Real.sqrt 2 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  unfold irrCut; linarith

private theorem irrCut_lt_three : irrCut < 3 := by
  have h2 : Real.sqrt 2 < 2 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  unfold irrCut; linarith

private theorem irrational_irrCut : Irrational irrCut := by
  simpa [irrCut, add_comm] using irrational_sqrt_two.ratCast_add 1

/-- The subspace `[0, 1] ∪ ([√2 + 1, 3) \ ℚ)` of `ℝ`. -/
abbrev IntervalPlusIrrationals : Type :=
  {x : ℝ // x ∈ Icc (0 : ℝ) 1 ∨ (irrCut ≤ x ∧ x < 3 ∧ Irrational x)}

/-- The irrational right piece `[√2 + 1, 3) \ ℚ` of `IntervalPlusIrrationals`. -/
abbrev IrrTail : Type := {x : ℝ // irrCut ≤ x ∧ x < 3 ∧ Irrational x}

/-- `IntervalPlusIrrationals` is Polish (a `G_δ` subset of `ℝ`). -/
theorem intervalPlusIrr_polish : PolishSpace IntervalPlusIrrationals := by
  let S : Set ℝ := {x : ℝ | x ∈ Icc (0 : ℝ) 1 ∨ (irrCut ≤ x ∧ x < 3 ∧ Irrational x)}
  have hS : S = (Icc (0 : ℝ) 1 ∪ Ici irrCut) ∩ Iio 3 ∩
      (range ((↑) : ℚ → ℝ) \ Icc (0 : ℝ) 1)ᶜ := by
    ext x
    simp only [S, mem_ofPred_eq, mem_inter_iff, mem_union, mem_Icc, mem_Ici, mem_Iio,
      mem_compl_iff, Set.mem_sdiff, Irrational]
    have h2 : 2 < irrCut := irrCut_gt_two
    constructor
    · rintro (⟨h0, h1⟩ | ⟨hm, h3, hirr⟩)
      · exact ⟨⟨Or.inl ⟨h0, h1⟩, by linarith⟩, fun h ↦ h.2 ⟨h0, h1⟩⟩
      · exact ⟨⟨Or.inr hm, h3⟩, fun h ↦ hirr h.1⟩
    · rintro ⟨⟨⟨h0, h1⟩ | hm, h3⟩, hq⟩
      · exact Or.inl ⟨h0, h1⟩
      · refine Or.inr ⟨hm, h3, fun hrat ↦ hq ⟨hrat, ?_⟩⟩
        rintro ⟨_, hx1⟩; linarith
  have hG : IsGδ S := by
    rw [hS]
    exact (((isClosed_Icc.union isClosed_Ici).isGδ).inter isOpen_Iio.isGδ).inter
      (((countable_range _).mono sdiff_subset).isGδ_compl)
  exact hG.polishSpace

/-- `IntervalPlusIrrationals` is completely metrizable. -/
theorem intervalPlusIrr_completelyMetrizable :
    IsCompletelyMetrizableSpace IntervalPlusIrrationals :=
  have := intervalPlusIrr_polish; inferInstance

/-- `IntervalPlusIrrationals` is separable. -/
theorem intervalPlusIrr_separable : SeparableSpace IntervalPlusIrrationals :=
  have := intervalPlusIrr_polish; inferInstance

/-- `IntervalPlusIrrationals` embeds in `ℝ`. -/
theorem intervalPlusIrr_embeddableInRealLine : EmbeddableInRealLine IntervalPlusIrrationals :=
  ⟨Subtype.val, Topology.IsEmbedding.subtypeVal⟩

/-- `IrrTail` is nowhere locally compact (every nonempty open interval in `[√2 + 1, 3)` contains
a rational number outside `IrrTail`). -/
private theorem irrTail_nowhereLocallyCompact : NowhereLocallyCompactSpace IrrTail := by
  refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_⟩
  obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 (isOpen_interior (s := K))
  have hxW : x.val ∈ W := by
    have : x ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hx
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo x.val hxW
  let u : ℝ := x.val
  let v : ℝ := min 3 (x.val + ε)
  have huv : u < v := lt_min x.property.2.1 (by linarith)
  obtain ⟨q, hqu, hqv⟩ := exists_rat_btwn huv
  have hKcl : IsClosed (Subtype.val '' K : Set ℝ) :=
    (hK.image continuous_subtypeVal).isClosed
  have hqcl : (q : ℝ) ∈ closure (Subtype.val '' K : Set ℝ) := by
    rw [_root_.mem_closure_iff]
    intro U hUo hqU
    obtain ⟨δ, hδ, hδball⟩ := Metric.isOpen_iff.1 hUo (q : ℝ) hqU
    let a : ℝ := max u ((q : ℝ) - δ)
    let b : ℝ := min v ((q : ℝ) + δ)
    have hab : a < b :=
      max_lt (lt_min huv (by linarith)) (lt_min (by linarith) (by linarith))
    obtain ⟨y, ⟨hy1, hy2⟩, hyirr⟩ := dense_irrational.inter_open_nonempty (Ioo a b) isOpen_Ioo
      ⟨(a + b) / 2, by linarith, by linarith⟩
    have hy_ge : irrCut ≤ y := x.property.1.trans (le_of_lt ((le_max_left _ _).trans_lt hy1))
    have hy_lt3 : y < 3 := hy2.trans_le ((min_le_left _ _).trans (min_le_left _ _))
    have hy_ball : y ∈ Metric.ball x.val ε := by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have h1 : x.val < y := (le_max_left _ _).trans_lt hy1
      have h2 : y < x.val + ε := hy2.trans_le ((min_le_left _ _).trans (min_le_right _ _))
      exact ⟨by linarith, by linarith⟩
    have hyK : (⟨y, hy_ge, hy_lt3, hyirr⟩ : IrrTail) ∈ K :=
      interior_subset (by rw [← hWpre]; exact hball hy_ball)
    have hyU : y ∈ U := hδball <| by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have h1 : (q : ℝ) - δ < y := (le_max_right _ _).trans_lt hy1
      have h2 : y < (q : ℝ) + δ := hy2.trans_le (min_le_right _ _)
      exact ⟨by linarith, by linarith⟩
    exact ⟨y, hyU, ⟨y, hy_ge, hy_lt3, hyirr⟩, hyK, rfl⟩
  have hqmem : (q : ℝ) ∈ Subtype.val '' K := hKcl.closure_eq ▸ hqcl
  obtain ⟨z, _, hzq⟩ := hqmem
  exact z.property.2.2 ⟨q, hzq.symm⟩

/-- `IntervalPlusIrrationals` is homeomorphic to `IrrTail ⊕ I`. -/
private def intervalPlusIrrHomeo : IntervalPlusIrrationals ≃ₜ IrrTail ⊕ I :=
  { toFun := fun x ↦
      if h : x.val ≤ 1 then
        Sum.inr ⟨x.val, x.property.elim id fun h' ↦
          (not_le_of_gt (by linarith [h'.1, irrCut_gt_two]) h).elim⟩
      else
        Sum.inl ⟨x.val, x.property.elim (fun h' ↦ (h h'.2).elim) id⟩
    invFun := fun z ↦ match z with
      | Sum.inl y => ⟨y.val, Or.inr y.property⟩
      | Sum.inr t => ⟨t.val, Or.inl t.property⟩
    left_inv := fun x ↦ by
      by_cases h : x.val ≤ 1
      · simp only [h, ↓reduceDIte]
      · simp only [h, ↓reduceDIte]
    right_inv := fun z ↦ by
      rcases z with y | t
      · have hnot : ¬y.val ≤ 1 := not_le_of_gt (by linarith [y.property.1, irrCut_gt_two])
        simp only [hnot, ↓reduceDIte]
      · simp only [t.property.2, ↓reduceDIte]
    continuous_toFun := by
      refine continuous_def.2 fun U hUo ↦ ?_
      obtain ⟨W₁, hW₁o, hW₁⟩ := isOpen_induced_iff.1 (hUo.preimage continuous_inl)
      obtain ⟨W₂, hW₂o, hW₂⟩ := isOpen_induced_iff.1 (hUo.preimage continuous_inr)
      have heq : (fun x : IntervalPlusIrrationals ↦
          if h : x.val ≤ 1 then
            Sum.inr ⟨x.val, x.property.elim id fun h' ↦
              (not_le_of_gt (by linarith [h'.1, irrCut_gt_two]) h).elim⟩
          else Sum.inl ⟨x.val, x.property.elim (fun h' ↦ (h h'.2).elim) id⟩) ⁻¹' U =
          (Subtype.val ⁻¹' (W₁ ∩ Ioi (2 : ℝ))) ∪ (Subtype.val ⁻¹' (W₂ ∩ Iio (2 : ℝ))) := by
        ext x
        simp only [mem_preimage, mem_union, mem_inter_iff, mem_Ioi, mem_Iio]
        by_cases h : x.val ≤ 1
        · have hxlt2 : x.val < 2 := by linarith
          have hxnotgt2 : ¬(2 : ℝ) < x.val := by linarith
          simp only [h, ↓reduceDIte, hxnotgt2, and_false, false_or, hxlt2]
          have hmem : (⟨x.val, x.property.elim id fun h' ↦
              (not_le_of_gt (by linarith [h'.1, irrCut_gt_two]) h).elim⟩ : I) ∈
              Sum.inr ⁻¹' U ↔ x.val ∈ W₂ := by
            rw [← hW₂]; rfl
          simpa using hmem
        · have h' := x.property.elim (fun h1 ↦ (h h1.2).elim) id
          have hxgt2 : 2 < x.val := by linarith [h'.1, irrCut_gt_two]
          have hxnotlt2 : ¬x.val < 2 := by linarith
          simp only [h, ↓reduceDIte, hxnotlt2, and_false, or_false, hxgt2]
          have hmem : (⟨x.val, x.property.elim (fun h1 ↦ (h h1.2).elim) id⟩ : IrrTail) ∈
              Sum.inl ⁻¹' U ↔ x.val ∈ W₁ := by
            rw [← hW₁]; rfl
          simpa using hmem
      rw [heq]
      exact ((hW₁o.inter isOpen_Ioi).preimage continuous_subtypeVal).union
        ((hW₂o.inter isOpen_Iio).preimage continuous_subtypeVal)
    continuous_invFun := continuous_sum_dom.2
      ⟨continuous_subtypeVal.subtype_mk _, continuous_subtypeVal.subtype_mk _⟩ }

/-- `IntervalPlusIrrationals` is linearly orderable (its subspace order from `ℝ` induces its
topology, since `1` and `√2 + 1` are adjacent in the order). -/
theorem intervalPlusIrr_linearlyOrderable :
    ∃ o : LinearOrder IntervalPlusIrrationals,
      @OrderTopology IntervalPlusIrrationals _ o.toPreorder := by
  let o : LinearOrder IntervalPlusIrrationals := Subtype.instLinearOrder _
  refine ⟨o, ?_⟩
  let _ : LinearOrder IntervalPlusIrrationals := o
  refine ⟨le_antisymm ?_ ?_⟩
  · refine le_generateFrom ?_
    rintro s ⟨a, rfl | rfl⟩
    · exact isOpen_Ioi.preimage continuous_subtypeVal
    · exact isOpen_Iio.preimage continuous_subtypeVal
  · intro U hUo
    let tOrd : TopologicalSpace IntervalPlusIrrationals :=
      generateFrom {s | ∃ a, s = Ioi a ∨ s = Iio a}
    have hIoi : ∀ a : IntervalPlusIrrationals, IsOpen[tOrd] (Ioi a) := fun a ↦
      TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩
    have hIio : ∀ b : IntervalPlusIrrationals, IsOpen[tOrd] (Iio b) := fun b ↦
      TopologicalSpace.isOpen_generateFrom_of_mem ⟨b, Or.inr rfl⟩
    have hIoo : ∀ a b : IntervalPlusIrrationals, IsOpen[tOrd] (Ioo a b) := fun a b ↦
      (hIoi a).inter (hIio b)
    change IsOpen[tOrd] U
    rw [isOpen_iff_forall_mem_open]
    intro x hxU
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hUo
    have hxW : x.val ∈ W := by
      have : x ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hxU
      exact this
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo x.val hxW
    have hsub_of_ball : ∀ V : Set IntervalPlusIrrationals,
        (∀ y ∈ V, |y.val - x.val| < ε) → V ⊆ U := fun V hV y hy ↦ by
      rw [← hWpre]
      exact hball (by rw [Metric.mem_ball, Real.dist_eq]; exact hV y hy)
    let pt1 : IntervalPlusIrrationals := ⟨1, Or.inl ⟨zero_le_one, le_rfl⟩⟩
    let ptCut : IntervalPlusIrrationals :=
      ⟨irrCut, Or.inr ⟨le_rfl, irrCut_lt_three, irrational_irrCut⟩⟩
    rcases x.property with ⟨hx0, hx1⟩ | ⟨hxm, hx3, hxirr⟩
    · by_cases h0 : x.val = 0
      · let b : IntervalPlusIrrationals :=
          ⟨min 1 (ε / 2), Or.inl ⟨le_min zero_le_one (half_pos hε).le, min_le_left _ _⟩⟩
        refine ⟨Iio b, hsub_of_ball _ fun y hy ↦ ?_, hIio b, ?_⟩
        · have hyb : y.val < min 1 (ε / 2) := hy
          have hy0 : 0 ≤ y.val := y.property.elim (fun h ↦ h.1) fun h ↦ by
            linarith [h.1, irrCut_gt_two]
          rw [abs_lt]; exact ⟨by linarith, by linarith [min_le_right (1 : ℝ) (ε / 2)]⟩
        · change x.val < min 1 (ε / 2)
          rw [h0]; exact lt_min zero_lt_one (half_pos hε)
      · have hxpos : 0 < x.val := lt_of_le_of_ne hx0 (Ne.symm h0)
        let a : IntervalPlusIrrationals :=
          ⟨max 0 (x.val - ε / 2), Or.inl ⟨le_max_left _ _, max_le zero_le_one (by linarith)⟩⟩
        have hax : a < x := max_lt hxpos (by linarith)
        by_cases h1 : x.val = 1
        · refine ⟨Ioo a ptCut, hsub_of_ball _ fun y hy ↦ ?_, hIoo a ptCut, ⟨hax, ?_⟩⟩
          · have hy1 : y.val ≤ 1 := y.property.elim (fun h ↦ h.2) fun h ↦
              (not_le_of_gt (show y.val < irrCut from hy.2) h.1).elim
            have hya : x.val - ε / 2 < y.val := lt_of_le_of_lt (le_max_right _ _) hy.1
            rw [abs_lt]; exact ⟨by linarith, by linarith⟩
          · change x.val < irrCut; linarith [irrCut_gt_two]
        · have hxlt1 : x.val < 1 := lt_of_le_of_ne hx1 h1
          let b : IntervalPlusIrrationals :=
            ⟨min 1 (x.val + ε / 2), Or.inl ⟨le_min zero_le_one (by linarith), min_le_left _ _⟩⟩
          have hxb : x < b := lt_min hxlt1 (by linarith)
          refine ⟨Ioo a b, hsub_of_ball _ fun y hy ↦ ?_, hIoo a b, ⟨hax, hxb⟩⟩
          · have hya : x.val - ε / 2 < y.val := lt_of_le_of_lt (le_max_right _ _) hy.1
            have hyb : y.val < x.val + ε / 2 := lt_of_lt_of_le hy.2 (min_le_right _ _)
            rw [abs_lt]; exact ⟨by linarith, by linarith⟩
    · have hupper : ∃ b : IntervalPlusIrrationals, x < b ∧ b.val < x.val + ε := by
        let r : ℝ := min 3 (x.val + ε)
        have hxr : x.val < r := lt_min hx3 (by linarith)
        obtain ⟨b, ⟨hb1, hb2⟩, hbirr⟩ := dense_irrational.inter_open_nonempty (Ioo x.val r)
          isOpen_Ioo ⟨(x.val + r) / 2, by linarith, by linarith⟩
        refine ⟨⟨b, Or.inr ⟨hxm.trans hb1.le, hb2.trans_le (min_le_left _ _), hbirr⟩⟩, hb1,
          hb2.trans_le (min_le_right _ _)⟩
      obtain ⟨b, hxb, hbε⟩ := hupper
      by_cases hm : x.val = irrCut
      · refine ⟨Ioo pt1 b, hsub_of_ball _ fun y hy ↦ ?_, hIoo pt1 b, ⟨?_, hxb⟩⟩
        · have hyge : irrCut ≤ y.val := y.property.elim (fun h ↦
            (not_le_of_gt (show (1 : ℝ) < y.val from hy.1) h.2).elim) (fun h ↦ h.1)
          have hyb : y.val < b.val := hy.2
          rw [abs_lt]; exact ⟨by linarith, by linarith⟩
        · change (1 : ℝ) < x.val; linarith [irrCut_gt_two]
      · have hxgt : irrCut < x.val := lt_of_le_of_ne hxm (Ne.symm hm)
        let l : ℝ := max irrCut (x.val - ε)
        have hlx : l < x.val := max_lt hxgt (by linarith)
        obtain ⟨a, ⟨ha1, ha2⟩, hairr⟩ := dense_irrational.inter_open_nonempty (Ioo l x.val)
          isOpen_Ioo ⟨(l + x.val) / 2, by linarith, by linarith⟩
        let aPt : IntervalPlusIrrationals :=
          ⟨a, Or.inr ⟨(le_max_left _ _).trans ha1.le, ha2.trans hx3, hairr⟩⟩
        refine ⟨Ioo aPt b, hsub_of_ball _ fun y hy ↦ ?_, hIoo aPt b, ⟨ha2, hxb⟩⟩
        have hya : x.val - ε < y.val := ((le_max_right _ _).trans_lt ha1).trans hy.1
        have hyb : y.val < x.val + ε := lt_trans hy.2 hbε
        rw [abs_lt]; exact ⟨by linarith, by linarith⟩

/-- `IntervalPlusIrrationals` is not locally compact. -/
theorem intervalPlusIrr_not_locallyCompact : ¬LocallyCompactSpace IntervalPlusIrrationals := by
  intro _
  have _ : LocallyCompactSpace (IrrTail ⊕ I) :=
    intervalPlusIrrHomeo.symm.isOpenEmbedding.locallyCompactSpace
  have _ : LocallyCompactSpace IrrTail :=
    (IsOpenEmbedding.inl : IsOpenEmbedding (Sum.inl : IrrTail → IrrTail ⊕ I)).locallyCompactSpace
  have _ : NowhereLocallyCompactSpace IrrTail := irrTail_nowhereLocallyCompact
  have _ : Nonempty IrrTail := ⟨⟨irrCut, le_rfl, irrCut_lt_three, irrational_irrCut⟩⟩
  exact not_locallyCompact_of_nowhereLocallyCompact ‹LocallyCompactSpace IrrTail›

/-- `IntervalPlusIrrationals` is not countable dense homogeneous. -/
theorem intervalPlusIrr_not_cdh : ¬CountableDenseHomogeneousSpace IntervalPlusIrrationals := by
  intro _
  have _ : PolishSpace IntervalPlusIrrationals := intervalPlusIrr_polish
  have _ : PolishSpace (IrrTail ⊕ I) :=
    intervalPlusIrrHomeo.symm.isClosedEmbedding.polishSpace
  have _ : CountableDenseHomogeneousSpace (IrrTail ⊕ I) :=
    Homeomorph.countableDenseHomogeneousSpace_of_homeomorph intervalPlusIrrHomeo
  have _ : NowhereLocallyCompactSpace IrrTail := irrTail_nowhereLocallyCompact
  have hcdh := (sum_cdh_iff_of_nowhereLocallyCompact_locallyCompact (X := IrrTail) (Y := I)).1
    inferInstance
  exact unitInterval_not_countableDenseHomogeneous hcdh.2

/-- `IntervalPlusIrrationals` is not totally path-disconnected (it contains `[0, 1]`). -/
theorem intervalPlusIrr_not_totallyPathDisconnected :
    ¬TotallyPathDisconnectedSpace IntervalPlusIrrationals := fun ht ↦ by
  let f : I → IntervalPlusIrrationals := fun t ↦ ⟨t.val, Or.inl t.property⟩
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  have hjoined : Joined (f 0) (f 1) :=
    ⟨{ toFun := f, continuous_toFun := hf, source' := rfl, target' := rfl }⟩
  have := congrArg Subtype.val (ht.eq_of_joined _ _ hjoined)
  norm_num [f] at this

/-- `IntervalPlusIrrationals` is not totally disconnected. -/
theorem intervalPlusIrr_not_totallyDisconnected :
    ¬TotallyDisconnectedSpace IntervalPlusIrrationals :=
  not_totallyDisconnected_of_not_totallyPathDisconnected
    intervalPlusIrr_not_totallyPathDisconnected

/-! ### 15. `UniformCone CompactCubes` (rows 5356, 5358, 5426) -/

/-- `UniformCone CompactCubes` is completely metrizable (compact and metrizable). -/
theorem coneCubes_completelyMetrizable :
    IsCompletelyMetrizableSpace (UniformCone CompactCubes) := by
  have _ : CompactSpace CompactCubes := CompactCubes.compactSpace
  have _ : T2Space CompactCubes := CompactCubes.t2Space
  have _ : SecondCountableTopology CompactCubes := CompactCubes.secondCountableTopology
  have _ : CompactSpace (UniformCone CompactCubes) := UniformCone.compactSpace
  have _ : SecondCountableTopology (UniformCone CompactCubes) :=
    UniformCone.secondCountableTopology
  have _ : MetrizableSpace (UniformCone CompactCubes) :=
    TopologicalSpace.metrizableSpace_of_t3_secondCountable _
  exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

/-- `UniformCone CompactCubes` is separable. -/
theorem coneCubes_separable : SeparableSpace (UniformCone CompactCubes) := by
  have _ : SecondCountableTopology CompactCubes := CompactCubes.secondCountableTopology
  have _ : SecondCountableTopology (UniformCone CompactCubes) :=
    UniformCone.secondCountableTopology
  exact inferInstance

/-- `UniformCone CompactCubes` is path preconnected. -/
theorem coneCubes_pathPreconnected : PathPreconnectedSpace (UniformCone CompactCubes) := by
  have _ : ContractibleSpace (UniformCone CompactCubes) := uniformCone_contractible
  exact contractible_pathPreconnected

/-- `UniformCone CompactCubes` is preconnected. -/
theorem coneCubes_preconnected : PreconnectedSpace (UniformCone CompactCubes) :=
  have := coneCubes_pathPreconnected; inferInstance

/-- `UniformCone CompactCubes` is countable-dimensional. -/
theorem coneCubes_countableDimensional :
    CountableDimensionalSpace (UniformCone CompactCubes) := by
  have _ : CountableDimensionalSpace CompactCubes := CompactCubes.countableDimensionalSpace
  exact uniformCone_countableDimensional

/-- `UniformCone CompactCubes` is weakly infinite-dimensional. -/
theorem coneCubes_weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace (UniformCone CompactCubes) := by
  have _ : IsCompletelyMetrizableSpace (UniformCone CompactCubes) := coneCubes_completelyMetrizable
  have _ : SeparableSpace (UniformCone CompactCubes) := coneCubes_separable
  have _ : CountableDimensionalSpace (UniformCone CompactCubes) := coneCubes_countableDimensional
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- `UniformCone CompactCubes` is not finite-dimensional (it contains a closed copy of
`CompactCubes`). -/
theorem coneCubes_not_finiteDimensional :
    ¬FiniteDimensionalSpace (UniformCone CompactCubes) := fun _ ↦
  compactCubes_not_finiteDimensional
    (finiteDimensionalSpace_of_isClosedEmbedding UniformCone.isClosedEmbedding_base)

/-! ### 16. `HighDimDispersion`: `ClopenTransversalSeed × RSWSpace` collapsed on `T × RSWSpace`
(rows 5367, 5384, 5391, 5402) -/

private theorem exists_collapsed_with_slice {Y Z : Type} [TopologicalSpace Y] [PolishSpace Y]
    [TotallyDisconnectedSpace Y] [TopologicalSpace Z] [PolishSpace Z]
    [TotallyDisconnectedSpace Z] (z : Z)
    {T : Set Y} (hT : IsClosed T) {b : Y} (hb : b ∉ T)
    (hit : ∀ U : Set Y, IsClopen U → U.Nonempty → (U ∩ T).Nonempty) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PolishSpace X ∧ HasDispersionPoint X ∧ ∃ f : Z → X, IsClosedEmbedding f := by
  let _ : MetricSpace Y := completelyMetrizableMetric Y
  let _ : CompleteSpace Y := complete_completelyMetrizableMetric Y
  let _ : MetricSpace Z := completelyMetrizableMetric Z
  let _ : CompleteSpace Z := complete_completelyMetrizableMetric Z
  let S : Set (Y × Z) := Prod.fst ⁻¹' T
  obtain ⟨t, _, ht⟩ := hit univ isClopen_univ ⟨b, trivial⟩
  have hS : S.Nonempty := ⟨(t, z), ht⟩
  have hdisp : HasDispersionPoint (ClosedSetMetricCollapse.Space S) := by
    apply ClosedSetMetricCollapse.hasDispersionPoint_of_transversal S
      (hT.preimage continuous_fst) hS
    rintro U hU ⟨⟨y, w⟩, hy⟩
    have hslice : Continuous (fun x : Y ↦ (x, w)) := continuous_id.prodMk continuous_const
    obtain ⟨a, haU, haT⟩ := hit _ (hU.preimage hslice) ⟨y, hy⟩
    exact ⟨(a, w), haU, haT⟩
  have hpol : PolishSpace (ClosedSetMetricCollapse.Space S) :=
    ClosedSetMetricCollapse.polishSpace S hS
  have hr : 0 < infDist b T := (hT.notMem_iff_infDist_pos ⟨t, ht⟩).mp hb
  have hl : ∀ w : Z, infDist b T ≤ infDist (b, w) S := fun w ↦
    (le_infDist hS).mpr fun y hy ↦
      (infDist_le_dist_of_mem (show y.1 ∈ T from hy)).trans (le_max_left _ _)
  have hcl : IsClosedEmbedding (fun w : Z ↦ ClosedSetMetricCollapse.mk S (b, w)) := by
    apply IsUniformEmbedding.isClosedEmbedding
    apply Metric.isUniformEmbedding_iff'.mpr
    constructor
    · intro ε hε
      refine ⟨ε, hε, fun {z₁ z₂} h ↦ ?_⟩
      rw [ClosedSetMetricCollapse.dist_mk]
      apply min_lt_of_left_lt
      simpa [Prod.dist_eq] using h
    · intro ε hε
      refine ⟨min ε (infDist b T), lt_min hε hr, fun {z₁ z₂} h ↦ ?_⟩
      have hd := ClosedSetMetricCollapse.dist_lt_of_mk_dist_lt S
        (x := (b, z₁)) (y := (b, z₂)) (h.trans_le (min_le_min_left ε (hl z₁)))
      simpa [Prod.dist_eq] using hd
  exact ⟨ClosedSetMetricCollapse.Space S, inferInstance, hpol, hdisp, _, hcl⟩

/-- Existence of a Polish dispersion-point space containing `RSWSpace` as a closed subspace
(explicit witness of the `HighDimDispersionPolishSpace` construction). -/
theorem exists_highDimDispersion :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PolishSpace X ∧ HasDispersionPoint X ∧
        ∃ f : RSWSpace → X, IsClosedEmbedding f := by
  have _ : IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
  have _ : SeparableSpace RSWSpace := rswSpace_separable
  have _ : PolishSpace RSWSpace := inferInstance
  have _ : TotallyDisconnectedSpace RSWSpace := rswSpace_totallyDisconnected
  obtain ⟨z0, _⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
  exact exists_collapsed_with_slice z0 ClopenTransversalSeed.isCompact_transversal.isClosed
    ClopenTransversalSeed.boundary_notMem_transversal fun _ ↦
      ClopenTransversalSeed.clopen_meets_transversal

/-- The chosen Polish dispersion-point space containing `RSWSpace` as a closed subspace. -/
abbrev HighDimDispersion : Type := exists_highDimDispersion.choose

/-- Topology on `HighDimDispersion`. -/
instance : TopologicalSpace HighDimDispersion := exists_highDimDispersion.choose_spec.choose

/-- `HighDimDispersion` is completely metrizable. -/
theorem hdd_completelyMetrizable : IsCompletelyMetrizableSpace HighDimDispersion :=
  have := exists_highDimDispersion.choose_spec.choose_spec.1; inferInstance

/-- `HighDimDispersion` is separable. -/
theorem hdd_separable : SeparableSpace HighDimDispersion :=
  have := exists_highDimDispersion.choose_spec.choose_spec.1; inferInstance

/-- `HighDimDispersion` has a dispersion point. -/
theorem hdd_hasDispersionPoint : HasDispersionPoint HighDimDispersion :=
  exists_highDimDispersion.choose_spec.choose_spec.2.1

/-- `HighDimDispersion` is biconnected. -/
theorem hdd_biconnected : BiconnectedSpace HighDimDispersion :=
  have := hdd_hasDispersionPoint; inferInstance

/-- `HighDimDispersion` has a countable dispersion set. -/
theorem hdd_hasCountableDispersionSet : HasCountableDispersionSet HighDimDispersion :=
  have := hdd_hasDispersionPoint; hasDispersionPoint_hasCountableDispersionSet

/-- `HighDimDispersion` has no isolated points (it is connected, T₁, and nontrivial). -/
theorem hdd_not_hasIsolatedPoint : ¬HasIsolatedPoint HighDimDispersion := by
  have _ : PolishSpace HighDimDispersion := exists_highDimDispersion.choose_spec.choose_spec.1
  have _ : HasDispersionPoint HighDimDispersion := hdd_hasDispersionPoint
  have _ : PreconnectedSpace HighDimDispersion := inferInstance
  intro hiso
  have _ : HasIsolatedPoint HighDimDispersion := hiso
  have hsub : Subsingleton HighDimDispersion := connected_t1_hasIsolatedPoint_subsingleton
  obtain ⟨f, hf⟩ := exists_highDimDispersion.choose_spec.choose_spec.2.2
  have _ : Subsingleton RSWSpace := hf.injective.subsingleton
  exact rswSpace_not_finiteDimensional finiteDimensional_of_subsingleton

/-- `HighDimDispersion` is not finite-dimensional. -/
theorem hdd_not_finiteDimensional : ¬FiniteDimensionalSpace HighDimDispersion := fun _ ↦ by
  obtain ⟨f, hf⟩ := exists_highDimDispersion.choose_spec.choose_spec.2.2
  exact rswSpace_not_finiteDimensional (finiteDimensionalSpace_of_isClosedEmbedding hf)

/-- `HighDimDispersion` is not countable-dimensional. -/
theorem hdd_not_countableDimensional : ¬CountableDimensionalSpace HighDimDispersion := fun _ ↦ by
  obtain ⟨f, hf⟩ := exists_highDimDispersion.choose_spec.choose_spec.2.2
  exact rswSpace_not_countableDimensional (countableDimensionalSpace_of_isEmbedding hf.isEmbedding)

/-! ### 17. `ClosedPointWedge PseudoArc PseudoArc` (rows 5400, 5401, 5416) -/

/-- Short alias for the constructed pseudo-arc. -/
abbrev PA : Type := PseudoArcConstruction.Space

private theorem pa_hasClosedPoint : HasClosedPoint PA := hasClosedPoint_of_t1Space

private theorem pa_nontrivial : Nontrivial PA :=
  ⟨⟨⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩,
    ⟨(1, 0), PseudoArcConstruction.one_mem_carrier⟩, by
      intro h; have := congrArg (fun p : PA ↦ p.val.1) h; norm_num at this⟩⟩

/-- `ClosedPointWedge PA PA` is completely metrizable. -/
theorem paWedge_completelyMetrizable : IsCompletelyMetrizableSpace (ClosedPointWedge PA PA) := by
  have _ := pa_hasClosedPoint
  exact ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge PA PA` is separable. -/
theorem paWedge_separable : SeparableSpace (ClosedPointWedge PA PA) := by
  have _ := pa_hasClosedPoint
  exact wedge_separable

/-- `ClosedPointWedge PA PA` has the fixed-point property. -/
theorem paWedge_fpp : FixedPointProperty (ClosedPointWedge PA PA) := by
  have _ := pa_hasClosedPoint
  have _ : FixedPointProperty PA := pseudoArc_fixedPointProperty
  exact wedge_fixedPointProperty_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge PA PA` is preconnected. -/
theorem paWedge_preconnected : PreconnectedSpace (ClosedPointWedge PA PA) := by
  have _ := pa_hasClosedPoint
  exact ClosedPointWedge.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- `ClosedPointWedge PA PA` is totally path-disconnected. -/
theorem paWedge_totallyPathDisconnected :
    TotallyPathDisconnectedSpace (ClosedPointWedge PA PA) := by
  let _ := pa_hasClosedPoint
  have _ : TotallyPathDisconnectedSpace PA := PseudoArcConstruction.totallyPathDisconnectedSpace
  let e := ClosedPointWedge.equivWedgeAt (X := PA) (Y := PA)
  have _ : TotallyPathDisconnectedSpace (WedgeAt PA PA
      (ClosedPointWedge.canonicalBasepoint pa_hasClosedPoint)
      (ClosedPointWedge.canonicalBasepoint pa_hasClosedPoint)) :=
    WedgeAt.totallyPathDisconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  exact ⟨fun a b h ↦ e.injective
    (TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map e.continuous))⟩

/-- `ClosedPointWedge PA PA` is not homogeneous (the wedge point is a cut point whereas any other
point is a non-cut point of the indecomposable pseudo-arc summand). -/
theorem paWedge_not_homogeneous : ¬HomogeneousSpace (ClosedPointWedge PA PA) := by
  have _ := pa_hasClosedPoint
  have _ := pa_nontrivial
  have hInd : IndecomposableSpace PA := pseudoArc_indecomposable
  obtain ⟨q, hq⟩ := exists_ne (ClosedPointWedge.canonicalBasepoint pa_hasClosedPoint)
  exact wedge_not_homogeneous_of_nonCutPoint_left
    ⟨q, hq, hInd.isPreconnected_compl isClosed_singleton isPreconnected_singleton⟩

/-- `ClosedPointWedge PA PA` is not bihomogeneous. -/
theorem paWedge_not_bihomogeneous : ¬BihomogeneousSpace (ClosedPointWedge PA PA) :=
  not_bihomogeneous_of_not_homogeneous paWedge_not_homogeneous

/-- `ClosedPointWedge PA PA` is not biconnected (it contains the nondegenerate continuum `PA`,
hence is not punctiform). -/
theorem paWedge_not_biconnected : ¬BiconnectedSpace (ClosedPointWedge PA PA) := by
  let _ := pa_hasClosedPoint
  have _ := pa_nontrivial
  intro _
  have _ : IsCompletelyMetrizableSpace (ClosedPointWedge PA PA) := paWedge_completelyMetrizable
  have _ : T2Space (ClosedPointWedge PA PA) := inferInstance
  have hP : PunctiformSpace (ClosedPointWedge PA PA) := biconnected_t2_punctiform
  let e := ClosedPointWedge.equivWedgeAt (X := PA) (Y := PA)
  let f : PA → ClosedPointWedge PA PA := e.symm ∘ WedgeAt.inl
  have hf : Continuous f := e.symm.continuous.comp WedgeAt.continuous_inl
  have hsub := hP.out (range f) (isCompact_range hf) (isPreconnected_range hf)
  obtain ⟨a, b, hab⟩ := pa_nontrivial
  exact hab (WedgeAt.inl_injective (e.symm.injective (hsub ⟨a, rfl⟩ ⟨b, rfl⟩)))

/-! ### 18. `DyadicL2Group`: `{x ∈ ℓ² : ∀ n, x n ∈ (1 / 2 ^ n) ℤ}` (row 5366) -/

/-- The additive subgroup of `ℓ²(ℕ, ℝ)` consisting of sequences whose `n`-th coordinate is an
integer multiple of `2⁻ⁿ`. -/
def dyadicL2Subgroup : AddSubgroup (lp (fun _ : ℕ ↦ ℝ) 2) where
  carrier := {x | ∀ n : ℕ, ∃ k : ℤ, x n = (k : ℝ) / (2 : ℝ) ^ n}
  add_mem' := fun {x y} hx hy n ↦ by
    obtain ⟨k₁, hk₁⟩ := hx n
    obtain ⟨k₂, hk₂⟩ := hy n
    refine ⟨k₁ + k₂, ?_⟩
    change x n + y n = _
    rw [hk₁, hk₂, ← add_div, Int.cast_add]
  zero_mem' := fun n ↦ ⟨0, by simp⟩
  neg_mem' := fun {x} hx n ↦ by
    obtain ⟨k, hk⟩ := hx n
    refine ⟨-k, ?_⟩
    change -(x n) = _
    rw [hk, Int.cast_neg, neg_div]

/-- The Erdős-type Polish topological group `{x ∈ ℓ²(ℕ, ℝ) : ∀ n, x n ∈ 2⁻ⁿ ℤ}`. -/
abbrev DyadicL2Group : Type := dyadicL2Subgroup

private theorem mem_dyadicL2Subgroup {x : lp (fun _ : ℕ ↦ ℝ) 2} :
    x ∈ dyadicL2Subgroup ↔ ∀ n : ℕ, ∃ k : ℤ, x n = (k : ℝ) / (2 : ℝ) ^ n := Iff.rfl

private theorem isClosed_dyadicL2Subgroup :
    IsClosed (dyadicL2Subgroup : Set (lp (fun _ : ℕ ↦ ℝ) 2)) := by
  have heq : (dyadicL2Subgroup : Set (lp (fun _ : ℕ ↦ ℝ) 2)) =
      ⋂ n : ℕ, (fun x : lp (fun _ : ℕ ↦ ℝ) 2 ↦ (2 : ℝ) ^ n * x n) ⁻¹'
        range ((↑) : ℤ → ℝ) := by
    ext x
    rw [SetLike.mem_coe, mem_dyadicL2Subgroup]
    simp only [mem_iInter, mem_preimage, mem_range]
    refine forall_congr' fun n ↦ exists_congr fun k ↦ ?_
    have hpos : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
    constructor
    · intro h; rw [h, mul_div_cancel₀ _ hpos.ne']
    · intro h; rw [eq_div_iff hpos.ne', mul_comm, h]
  rw [heq]
  refine isClosed_iInter fun n ↦ ?_
  have hclZ : IsClosed (range ((↑) : ℤ → ℝ)) := Int.isClosedEmbedding_coe_real.isClosed_range
  exact hclZ.preimage (continuous_const.mul (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous)

/-- `DyadicL2Group` is completely metrizable. -/
theorem dyadicL2_completelyMetrizable : IsCompletelyMetrizableSpace DyadicL2Group := by
  have _ : CompleteSpace DyadicL2Group := isClosed_dyadicL2Subgroup.isComplete.completeSpace_coe
  exact inferInstance

private theorem dyadicL2_norm_sq_eq (x : lp (fun _ : ℕ ↦ ℝ) 2) :
    ‖x‖ ^ 2 = ∑' n : ℕ, (x n) ^ 2 := by
  have h2 : (0 : ℝ) < ((2 : ENNReal).toReal) := by norm_num
  have hnorm := lp.norm_rpow_eq_tsum (p := (2 : ENNReal)) h2 x
  have hcast : ((2 : ENNReal).toReal) = (2 : ℝ) := by norm_num
  rw [hcast] at hnorm
  simpa only [Real.rpow_two, Real.norm_eq_abs, sq_abs] using hnorm

/-- `DyadicL2Group` is separable (finitely supported elements form a countable dense subset). -/
theorem dyadicL2_separable : SeparableSpace DyadicL2Group := by
  classical
  let finPt : (N : ℕ) → (Fin N → ℤ) → DyadicL2Group := fun N f ↦
    ⟨⟨fun n ↦ if h : n < N then (f ⟨n, h⟩ : ℝ) / (2 : ℝ) ^ n else 0, by
      change Memℓp _ 2
      rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)]
      refine summable_of_ne_finset_zero (s := Finset.range N) fun n hn ↦ ?_
      have hnot : ¬n < N := by simpa [Finset.mem_range] using hn
      simp [hnot]⟩, fun n ↦ by
      by_cases h : n < N
      · exact ⟨f ⟨n, h⟩, by simp [h]⟩
      · exact ⟨0, by simp [h]⟩⟩
  let D : Set DyadicL2Group := ⋃ N : ℕ, range (finPt N)
  have hDc : D.Countable := countable_iUnion fun N ↦ countable_range _
  refine ⟨⟨D, hDc, ?_⟩⟩
  rw [Metric.dense_iff]
  intro x ε hε
  have hsum : Summable (fun n : ℕ ↦ (x.val n) ^ 2) := by
    have hs := (memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)).1 x.val.property
    simpa [Real.rpow_two, Real.norm_eq_abs, sq_abs] using hs
  have htend : Filter.Tendsto (fun N : ℕ ↦ ∑' n : ℕ, if n < N then 0 else (x.val n) ^ 2)
      Filter.atTop (𝓝 0) := by
    have heq : ∀ N : ℕ, (∑' n : ℕ, if n < N then 0 else (x.val n) ^ 2) =
        (∑' n : ℕ, (x.val n) ^ 2) - ∑ n ∈ Finset.range N, (x.val n) ^ 2 := fun N ↦ by
      have hadd := hsum.sum_add_tsum_nat_add N
      have hshift : (∑' n : ℕ, if n < N then 0 else (x.val n) ^ 2) =
          ∑' k : ℕ, (x.val (k + N)) ^ 2 := by
        have hsum_ite : Summable (fun n : ℕ ↦ if n < N then 0 else (x.val n) ^ 2) :=
          hsum.of_nonneg_of_le (fun n ↦ by split_ifs <;> positivity)
            (fun n ↦ by split_ifs <;> simp [sq_nonneg])
        have hpart := hsum_ite.sum_add_tsum_nat_add N
        have hzero : (∑ i ∈ Finset.range N, if i < N then (0 : ℝ) else (x.val i) ^ 2) = 0 :=
          Finset.sum_eq_zero fun i hi ↦ by simp [Finset.mem_range.1 hi]
        rw [hzero, zero_add] at hpart
        rw [← hpart]
        congr 1
        funext k
        have hnot : ¬k + N < N := by omega
        simp [hnot]
      rw [hshift]
      linarith
    have hsub0 : (∑' n : ℕ, (x.val n) ^ 2) - (∑' n : ℕ, (x.val n) ^ 2) = 0 := sub_self _
    have ht0 : Filter.Tendsto
        (fun N : ℕ ↦ (∑' n : ℕ, (x.val n) ^ 2) - ∑ n ∈ Finset.range N, (x.val n) ^ 2)
        Filter.atTop (𝓝 0) := by
      rw [← hsub0]
      exact tendsto_const_nhds.sub hsum.hasSum.tendsto_sum_nat
    exact ht0.congr fun N ↦ (heq N).symm
  obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 htend) (ε ^ 2) (sq_pos_of_pos hε)
  have htail : (∑' n : ℕ, if n < N then 0 else (x.val n) ^ 2) < ε ^ 2 := by
    have hlt := hN N le_rfl
    have hnn : 0 ≤ ∑' n : ℕ, if n < N then 0 else (x.val n) ^ 2 :=
      tsum_nonneg fun n ↦ by split_ifs <;> positivity
    rwa [Real.dist_eq, sub_zero, abs_of_nonneg hnn] at hlt
  let f : Fin N → ℤ := fun i ↦ (mem_dyadicL2Subgroup.1 x.property i.val).choose
  have hf : ∀ i : Fin N, x.val i.val = (f i : ℝ) / (2 : ℝ) ^ i.val :=
    fun i ↦ (mem_dyadicL2Subgroup.1 x.property i.val).choose_spec
  refine ⟨finPt N f, ?_, mem_iUnion.2 ⟨N, mem_range_self f⟩⟩
  rw [Metric.mem_ball, Subtype.dist_eq, dist_eq_norm]
  have hsq : ‖(finPt N f).val - x.val‖ ^ 2 < ε ^ 2 := by
    rw [dyadicL2_norm_sq_eq]
    have hterm : (fun n : ℕ ↦ (((finPt N f).val - x.val : lp (fun _ : ℕ ↦ ℝ) 2) n) ^ 2) =
        fun n ↦ if n < N then 0 else (x.val n) ^ 2 := by
      funext n
      change ((finPt N f).val n - x.val n) ^ 2 = _
      by_cases h : n < N
      · simp [finPt, h, ← hf ⟨n, h⟩]
      · simp [finPt, h]
    rw [hterm]
    exact htail
  nlinarith [norm_nonneg ((finPt N f).val - x.val)]

/-- `DyadicL2Group` is bihomogeneous (it is a topological additive group). -/
theorem dyadicL2_bihomogeneous : BihomogeneousSpace DyadicL2Group := by
  have _ : AdmitsTopologicalGroupStructure DyadicL2Group :=
    admitsTopologicalGroupStructure_of_addGroup
  exact admitsTopologicalGroupStructure_bihomogeneous

/-- `DyadicL2Group` is totally disconnected. -/
theorem dyadicL2_totallyDisconnected : TotallyDisconnectedSpace DyadicL2Group := by
  refine ⟨fun s _ hs x hx y hy ↦ Subtype.ext (lp.ext (funext fun n ↦ ?_))⟩
  let g : DyadicL2Group → ℝ := fun z ↦ (2 : ℝ) ^ n * z.val n
  have hg : Continuous g :=
    continuous_const.mul ((lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 2 n).continuous.comp continuous_subtypeVal)
  have himg : g '' s ⊆ range ((↑) : ℤ → ℝ) := by
    rintro _ ⟨z, _, rfl⟩
    obtain ⟨k, hk⟩ := mem_dyadicL2Subgroup.1 z.property n
    exact ⟨k, by dsimp [g]; rw [hk, mul_div_cancel₀ _ (by positivity)]⟩
  have hconn : IsPreconnected (g '' s) := hs.image g hg.continuousOn
  have heq : g x = g y := by
    by_contra hne
    have hord : (g '' s).OrdConnected := hconn.ordConnected
    obtain ⟨k₁, hk₁⟩ := himg ⟨x, hx, rfl⟩
    obtain ⟨k₂, hk₂⟩ := himg ⟨y, hy, rfl⟩
    have hmid : ∃ r : ℝ, r ∉ range ((↑) : ℤ → ℝ) ∧ r ∈ Icc (min (g x) (g y)) (max (g x) (g y)) := by
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have hklt : k₁ < k₂ := by exact_mod_cast (hk₁.trans_lt (hlt.trans_eq hk₂.symm))
        have hle : (k₁ : ℝ) + 1 ≤ (k₂ : ℝ) := by exact_mod_cast hklt
        refine ⟨(k₁ : ℝ) + 1 / 2, ?_, ?_, ?_⟩
        · rintro ⟨m, hm⟩
          have h1 : (k₁ : ℝ) < (m : ℝ) := by linarith
          have h2 : (m : ℝ) < (k₁ : ℝ) + 1 := by linarith
          have hm1 : k₁ < m := by exact_mod_cast h1
          have hm2 : m < k₁ + 1 := by exact_mod_cast h2
          omega
        · rw [min_eq_left hlt.le, ← hk₁]; linarith
        · rw [max_eq_right hlt.le, ← hk₂]; linarith
      · have hklt : k₂ < k₁ := by exact_mod_cast (hk₂.trans_lt (hgt.trans_eq hk₁.symm))
        have hle : (k₂ : ℝ) + 1 ≤ (k₁ : ℝ) := by exact_mod_cast hklt
        refine ⟨(k₂ : ℝ) + 1 / 2, ?_, ?_, ?_⟩
        · rintro ⟨m, hm⟩
          have h1 : (k₂ : ℝ) < (m : ℝ) := by linarith
          have h2 : (m : ℝ) < (k₂ : ℝ) + 1 := by linarith
          have hm1 : k₂ < m := by exact_mod_cast h1
          have hm2 : m < k₂ + 1 := by exact_mod_cast h2
          omega
        · rw [min_eq_right hgt.le, ← hk₂]; linarith
        · rw [max_eq_left hgt.le, ← hk₁]; linarith
    obtain ⟨r, hrZ, hrIcc⟩ := hmid
    rcases le_total (g x) (g y) with hle | hle
    · rw [min_eq_left hle, max_eq_right hle] at hrIcc
      exact hrZ (himg (hord.out ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩ hrIcc))
    · rw [min_eq_right hle, max_eq_left hle] at hrIcc
      exact hrZ (himg (hord.out ⟨y, hy, rfl⟩ ⟨x, hx, rfl⟩ hrIcc))
  have hpos : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
  exact mul_left_cancel₀ hpos.ne' heq

/-- `DyadicL2Group` is totally path-disconnected. -/
theorem dyadicL2_totallyPathDisconnected : TotallyPathDisconnectedSpace DyadicL2Group :=
  have := dyadicL2_totallyDisconnected; inferInstance

/-- Helper constructing a finitely-supported point in `DyadicL2Group` from a function `ℕ → ℤ`
truncated below `N`. -/
def dyadicPrefix (f : ℕ → ℤ) (N : ℕ) : DyadicL2Group :=
  ⟨⟨fun n ↦ if n < N then (f n : ℝ) / (2 : ℝ) ^ n else 0, by
    change Memℓp _ 2
    rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)]
    refine summable_of_ne_finset_zero (s := Finset.range N) fun n hn ↦ ?_
    have hnot : ¬n < N := by simpa [Finset.mem_range] using hn
    simp [hnot]⟩, fun n ↦ by
    by_cases h : n < N
    · exact ⟨f n, by simp [h]⟩
    · exact ⟨0, by simp [h]⟩⟩

private theorem dyadicPrefix_apply (f : ℕ → ℤ) (N n : ℕ) :
    (dyadicPrefix f N).val n = if n < N then (f n : ℝ) / (2 : ℝ) ^ n else 0 := rfl

private theorem dyadicL2_step {U : Set DyadicL2Group} (hUball : U ⊆ Metric.ball 0 1)
    (N : ℕ) (f : ℕ → ℤ) (hfU : dyadicPrefix f N ∈ U) :
    ∃ k : ℤ, dyadicPrefix (Function.update f N k) (N + 1) ∈ U ∧
      dyadicPrefix (Function.update f N (k + 1)) (N + 1) ∉ U := by
  classical
  have hnotAll : ¬∀ m : ℕ, dyadicPrefix (Function.update f N (m : ℤ)) (N + 1) ∈ U := by
    intro hall
    let M : ℕ := 2 ^ N
    have hM : dist (dyadicPrefix (Function.update f N (M : ℤ)) (N + 1)).val 0 < 1 :=
      hUball (hall M)
    rw [dist_zero_right] at hM
    have hcoord := lp.norm_apply_le_norm (p := (2 : ENNReal)) (by norm_num)
      (dyadicPrefix (Function.update f N (M : ℤ)) (N + 1)).val N
    have hval : (dyadicPrefix (Function.update f N (M : ℤ)) (N + 1)).val N = 1 := by
      rw [dyadicPrefix_apply, ite_eq_left (Nat.lt_succ_self N), Function.update_self]
      dsimp [M]; push_cast
      exact div_self (by positivity)
    rw [hval, Real.norm_eq_abs, abs_one] at hcoord
    linarith
  push Not at hnotAll
  let m₀ := Nat.find hnotAll
  have hm₀_not : dyadicPrefix (Function.update f N (m₀ : ℤ)) (N + 1) ∉ U := Nat.find_spec hnotAll
  have hm₀_pos : 0 < m₀ := by
    by_contra h0
    have hm0 : m₀ = 0 := by omega
    apply hm₀_not
    have heq : dyadicPrefix (Function.update f N (m₀ : ℤ)) (N + 1) = dyadicPrefix f N := by
      apply Subtype.ext; apply lp.ext; funext n
      rw [dyadicPrefix_apply, dyadicPrefix_apply]
      by_cases hlt : n < N
      · have hne : n ≠ N := by omega
        have hlt' : n < N + 1 := by omega
        simp [hlt, hlt', hne]
      · by_cases heq' : n = N
        · subst heq'; simp [hm0]
        · have hnot : ¬n < N + 1 := by omega
          simp [hlt, hnot]
    rw [heq]; exact hfU
  refine ⟨((m₀ - 1 : ℕ) : ℤ), not_not.1 (Nat.find_min hnotAll (by omega)), ?_⟩
  have hcast : ((m₀ - 1 : ℕ) : ℤ) + 1 = (m₀ : ℤ) := by omega
  rw [hcast]; exact hm₀_not

/-- `DyadicL2Group` is not zero-dimensional (Erdős's coordinatewise boundary-chasing argument on
any clopen neighborhood of `0` inside the open unit ball). -/
theorem dyadicL2_not_zeroDimensional : ¬ZeroDimensionalSpace DyadicL2Group := by
  classical
  intro hzd
  have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := DyadicL2Group)).1 hzd
  obtain ⟨U, hUclopen, h0U, hUball⟩ := hbas.exists_subset_of_mem_open
    (Metric.mem_ball_self zero_lt_one) (Metric.isOpen_ball (x := (0 : DyadicL2Group)) (ε := 1))
  let recState : (N : ℕ) → {f : ℕ → ℤ // dyadicPrefix f N ∈ U} := Nat.rec
    ⟨fun _ ↦ 0, by
      have h0 : dyadicPrefix (fun _ ↦ 0) 0 = 0 := by
        apply Subtype.ext; apply lp.ext; funext n
        rw [dyadicPrefix_apply]; simp
      rw [h0]; exact h0U⟩
    fun N s ↦ ⟨Function.update s.val N (dyadicL2_step hUball N s.val s.property).choose,
      (dyadicL2_step hUball N s.val s.property).choose_spec.1⟩
  have hrec_eq : ∀ N k, k < N → (recState (N + 1)).val k = (recState N).val k := fun N k hk ↦ by
    change Function.update (recState N).val N _ k = (recState N).val k
    exact Function.update_of_ne (by omega) _ _
  have hrec_stable : ∀ m n k, k < m → m ≤ n → (recState n).val k = (recState m).val k := by
    intro m n k hkm hmn
    induction hmn with
    | refl => rfl
    | @step n' hmn' ih => exact (hrec_eq n' k (lt_of_lt_of_le hkm hmn')).trans ih
  let g : ℕ → ℤ := fun n ↦ (recState (n + 1)).val n
  have hpref_eq : ∀ N, dyadicPrefix g N = dyadicPrefix (recState N).val N := fun N ↦ by
    apply Subtype.ext; apply lp.ext; funext n
    rw [dyadicPrefix_apply, dyadicPrefix_apply]
    by_cases h : n < N
    · simp only [h, ↓reduceIte, g]
      rw [hrec_stable (n + 1) N n (Nat.lt_succ_self n) h]
    · simp [h]
  have hpref_U : ∀ N, dyadicPrefix g N ∈ U := fun N ↦ (hpref_eq N).symm ▸ (recState N).property
  have hsum_le : ∀ N : ℕ, ∑ n ∈ Finset.range N, ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2 ≤ 1 := fun N ↦ by
    have hlt : dist (dyadicPrefix g N).val 0 < 1 := hUball (hpref_U N)
    rw [dist_zero_right] at hlt
    have hsq : ‖(dyadicPrefix g N).val‖ ^ 2 ≤ 1 := by nlinarith [norm_nonneg (dyadicPrefix g N).val]
    rw [dyadicL2_norm_sq_eq] at hsq
    have hts : (∑' n : ℕ, ((dyadicPrefix g N).val n) ^ 2) =
        ∑ n ∈ Finset.range N, ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2 := by
      rw [tsum_eq_sum (s := Finset.range N)]
      · refine Finset.sum_congr rfl fun n hn ↦ ?_
        rw [dyadicPrefix_apply, ite_eq_left (Finset.mem_range.1 hn)]
      · intro n hn
        have hnot : ¬n < N := by simpa [Finset.mem_range] using hn
        rw [dyadicPrefix_apply, ite_eq_right hnot]; simp
    linarith
  have hsummable : Summable (fun n : ℕ ↦ ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2) :=
    summable_of_sum_range_le (fun _ ↦ sq_nonneg _) hsum_le
  let xStar : DyadicL2Group :=
    ⟨⟨fun n ↦ (g n : ℝ) / (2 : ℝ) ^ n, by
      change Memℓp _ 2
      rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)]
      have hcast : ((2 : ENNReal).toReal) = (2 : ℝ) := by norm_num
      have hfn : (fun n : ℕ ↦ ‖(g n : ℝ) / (2 : ℝ) ^ n‖ ^ ((2 : ENNReal).toReal)) =
          fun n : ℕ ↦ ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2 := by
        funext n; rw [hcast, Real.rpow_two, Real.norm_eq_abs, sq_abs]
      rw [hfn]
      exact hsummable⟩,
      fun n ↦ ⟨g n, rfl⟩⟩
  have hconv : Filter.Tendsto (fun N ↦ dyadicPrefix g N) Filter.atTop (𝓝 xStar) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    have hsub0 : (∑' n : ℕ, ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2) -
        (∑' n : ℕ, ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2) = 0 := sub_self _
    have htend : Filter.Tendsto (fun N : ℕ ↦
        (∑' n : ℕ, ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2) -
          ∑ n ∈ Finset.range N, ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2) Filter.atTop (𝓝 0) := by
      rw [← hsub0]
      exact tendsto_const_nhds.sub hsummable.hasSum.tendsto_sum_nat
    obtain ⟨N₀, hN₀⟩ := (Metric.tendsto_atTop.1 htend) (ε ^ 2) (sq_pos_of_pos hε)
    refine ⟨N₀, fun N hN ↦ ?_⟩
    rw [Subtype.dist_eq, dist_eq_norm]
    have hsq : ‖(dyadicPrefix g N).val - xStar.val‖ ^ 2 < ε ^ 2 := by
      rw [dyadicL2_norm_sq_eq]
      have hterm : (fun n : ℕ ↦
          (((dyadicPrefix g N).val - xStar.val : lp (fun _ : ℕ ↦ ℝ) 2) n) ^ 2) =
          fun n ↦ if n < N then 0 else ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2 := by
        funext n
        change ((dyadicPrefix g N).val n - xStar.val n) ^ 2 = _
        rw [dyadicPrefix_apply]
        by_cases h : n < N <;> simp [xStar, h]
      rw [hterm]
      have hsum_ite : Summable (fun n : ℕ ↦ if n < N then 0 else ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2) :=
        hsummable.of_nonneg_of_le (fun n ↦ by split_ifs <;> positivity)
          (fun n ↦ by split_ifs <;> simp [sq_nonneg])
      have heq_tail : (∑' n : ℕ, if n < N then 0 else ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2) =
          (∑' n : ℕ, ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2) -
            ∑ n ∈ Finset.range N, ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2 := by
        have h1 := hsum_ite.sum_add_tsum_nat_add N
        have h2 := hsummable.sum_add_tsum_nat_add N
        have hz : (∑ i ∈ Finset.range N,
            if i < N then (0 : ℝ) else ((g i : ℝ) / (2 : ℝ) ^ i) ^ 2) = 0 :=
          Finset.sum_eq_zero fun i hi ↦ by simp [Finset.mem_range.1 hi]
        rw [hz, zero_add] at h1
        have htail_eq : (∑' k : ℕ,
            if k + N < N then (0 : ℝ) else ((g (k + N) : ℝ) / (2 : ℝ) ^ (k + N)) ^ 2) =
            ∑' k : ℕ, ((g (k + N) : ℝ) / (2 : ℝ) ^ (k + N)) ^ 2 := by
          congr 1; funext k; rw [ite_eq_right (by omega)]
        rw [htail_eq] at h1
        linarith
      rw [heq_tail]
      have hlt := hN₀ N hN
      have hnn : 0 ≤ (∑' n : ℕ, ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2) -
          ∑ n ∈ Finset.range N, ((g n : ℝ) / (2 : ℝ) ^ n) ^ 2 := by
        have h2 := hsummable.sum_add_tsum_nat_add N
        have h3 : 0 ≤ ∑' k : ℕ, ((g (k + N) : ℝ) / (2 : ℝ) ^ (k + N)) ^ 2 :=
          tsum_nonneg fun _ ↦ sq_nonneg _
        linarith
      rwa [Real.dist_eq, sub_zero, abs_of_nonneg hnn] at hlt
    nlinarith [norm_nonneg ((dyadicPrefix g N).val - xStar.val)]
  let ySeq : ℕ → DyadicL2Group := fun N ↦
    dyadicPrefix (Function.update (recState N).val N
      ((dyadicL2_step hUball N (recState N).val (recState N).property).choose + 1)) (N + 1)
  have hy_notU : ∀ N, ySeq N ∉ U := fun N ↦
    (dyadicL2_step hUball N (recState N).val (recState N).property).choose_spec.2
  have hy_dist : ∀ N, dist (ySeq N) (dyadicPrefix g (N + 1)) = 1 / (2 : ℝ) ^ N := fun N ↦ by
    rw [Subtype.dist_eq, dist_eq_norm]
    have hsq : ‖(ySeq N).val - (dyadicPrefix g (N + 1)).val‖ ^ 2 = (1 / (2 : ℝ) ^ N) ^ 2 := by
      rw [dyadicL2_norm_sq_eq, tsum_eq_single N]
      · change ((ySeq N).val N - (dyadicPrefix g (N + 1)).val N) ^ 2 = _
        have hgN : g N =
            (dyadicL2_step hUball N (recState N).val (recState N).property).choose := by
          simp [g, recState]
        dsimp only [ySeq]
        rw [dyadicPrefix_apply, dyadicPrefix_apply, ite_eq_left (Nat.lt_succ_self N),
          ite_eq_left (Nat.lt_succ_self N), Function.update_self, hgN]
        push_cast
        ring
      · intro n hn
        change ((ySeq N).val n - (dyadicPrefix g (N + 1)).val n) ^ 2 = 0
        dsimp only [ySeq]
        rw [dyadicPrefix_apply, dyadicPrefix_apply]
        by_cases hlt : n < N + 1
        · have hltN : n < N := by omega
          have hgn : g n = (recState N).val n :=
            (hrec_stable (n + 1) N n (Nat.lt_succ_self n) hltN).symm
          rw [ite_eq_left hlt, ite_eq_left hlt, Function.update_of_ne hn, hgn, sub_self]
          ring
        · rw [ite_eq_right hlt, ite_eq_right hlt, sub_self]; ring
    have hnn : 0 ≤ ‖(ySeq N).val - (dyadicPrefix g (N + 1)).val‖ := norm_nonneg _
    have hpos : (0 : ℝ) ≤ 1 / (2 : ℝ) ^ N := by positivity
    nlinarith
  have hy_conv : Filter.Tendsto ySeq Filter.atTop (𝓝 xStar) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    have hshift : Filter.Tendsto (fun N ↦ dyadicPrefix g (N + 1)) Filter.atTop (𝓝 xStar) :=
      hconv.comp (Filter.tendsto_add_atTop_nat 1)
    obtain ⟨N₁, hN₁⟩ := (Metric.tendsto_atTop.1 hshift) (ε / 2) (half_pos hε)
    have ht2 : Filter.Tendsto (fun N : ℕ ↦ (1 / (2 : ℝ)) ^ N) Filter.atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
    obtain ⟨N₂, hN₂⟩ := (Metric.tendsto_atTop.1 ht2) (ε / 2) (half_pos hε)
    refine ⟨max N₁ N₂, fun N hN ↦ ?_⟩
    have h1 := hN₁ N ((le_max_left _ _).trans hN)
    have h2 : 1 / (2 : ℝ) ^ N < ε / 2 := by
      have := hN₂ N ((le_max_right _ _).trans hN)
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity), one_div_pow] at this
      exact this
    calc dist (ySeq N) xStar ≤ dist (ySeq N) (dyadicPrefix g (N + 1)) +
          dist (dyadicPrefix g (N + 1)) xStar := dist_triangle _ _ _
      _ < ε / 2 + ε / 2 := by rw [hy_dist N]; linarith
      _ = ε := add_halves ε
  have hxU : xStar ∈ U :=
    hUclopen.isClosed.mem_of_tendsto hconv (Filter.Eventually.of_forall hpref_U)
  have hxUc : xStar ∈ Uᶜ :=
    hUclopen.isOpen.isClosed_compl.mem_of_tendsto hy_conv (Filter.Eventually.of_forall hy_notU)
  exact hxUc hxU

/-! ### 19. `RigidAttachment` helpers and witnesses (rows 5403, 5428, 5429) -/

/-- `RigidAttachment K d` is σ-compact whenever `K` is `T₂` and σ-compact. -/
theorem rigidAttachment_sigmaCompact {K : Type*} [TopologicalSpace K] [T2Space K]
    [SigmaCompactSpace K] {d : ℕ → K} : SigmaCompactSpace (RigidAttachment K d) := by
  have hbase : IsCompact (univ : Set (ℕ → I)) := isCompact_univ
  let S : ℕ → Set (RigidAttachment K d) := fun n ↦ {x | x.val.1 = d n}
  have hS_comp : ∀ n, IsCompact (S n) := fun n ↦ by
    have hclosed_in : IsClosed (Subtype.val '' S n : Set (K × (ℕ → I))) := by
      have heq : Subtype.val '' S n =
          {p : K × (ℕ → I) | RigidAttachmentsConstruction.IsRigidAttachmentPoint d p} ∩
            ({d n} ×ˢ univ) := by
        ext p
        simp only [S, mem_image, mem_ofPred_eq, mem_inter_iff, mem_prod, mem_singleton_iff,
          mem_univ, and_true]
        constructor
        · rintro ⟨x, hx, rfl⟩; exact ⟨x.property, hx⟩
        · rintro ⟨hp, hp1⟩; exact ⟨⟨p, hp⟩, hp1, rfl⟩
      rw [heq]
      exact RigidAttachment.isClosed_isRigidAttachmentPoint.inter
        (isClosed_singleton.prod isClosed_univ)
    have hsub : Subtype.val '' S n ⊆ {d n} ×ˢ (univ : Set (ℕ → I)) := by
      rintro _ ⟨x, hx, rfl⟩; exact ⟨hx, trivial⟩
    have hcomp_img : IsCompact (Subtype.val '' S n) :=
      (isCompact_singleton.prod hbase).of_isClosed_subset hclosed_in hsub
    exact (Topology.IsEmbedding.subtypeVal.isCompact_iff).2 hcomp_img
  let C : ℕ → Set (RigidAttachment K d) := fun m ↦
    if m % 2 = 0 then RigidAttachment.baseIncl '' compactCovering K (m / 2) else S (m / 2)
  refine ⟨⟨C, fun m ↦ ?_, ?_⟩⟩
  · by_cases hm : m % 2 = 0
    · simp only [C, hm, ↓reduceIte]
      exact (isCompact_compactCovering K (m / 2)).image
        (RigidAttachment.isClosedEmbedding_baseIncl).continuous
    · simp only [C, hm, ↓reduceIte]
      exact hS_comp (m / 2)
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    rcases x.property with hx0 | ⟨n, hxn, _⟩
    · have : x.val.1 ∈ ⋃ j, compactCovering K j := iUnion_compactCovering K ▸ mem_univ _
      obtain ⟨j, hj⟩ := mem_iUnion.1 this
      refine ⟨2 * j, ?_⟩
      have h0 : (2 * j) % 2 = 0 := by omega
      have hd : (2 * j) / 2 = j := by omega
      simp only [C, h0, hd, ↓reduceIte]
      refine ⟨x.val.1, hj, Subtype.ext (Prod.ext rfl hx0.symm)⟩
    · refine ⟨2 * n + 1, ?_⟩
      have h1 : (2 * n + 1) % 2 ≠ 0 := by omega
      have hd : (2 * n + 1) / 2 = n := by omega
      simp only [C, h1, hd, ↓reduceIte, S, mem_ofPred_eq]
      exact hxn

/-- `RigidAttachment K d` is countable-dimensional whenever `K` is countable-dimensional and `d`
is injective. -/
theorem rigidAttachment_countableDimensional {K : Type*} [TopologicalSpace K]
    [CountableDimensionalSpace K] {d : ℕ → K} (hd : Injective d) :
    CountableDimensionalSpace (RigidAttachment K d) := by
  let S : ℕ → Set (RigidAttachment K d) := fun m ↦
    match m with
    | 0 => range (RigidAttachment.baseIncl (d := d))
    | n + 1 => {x | x.val.1 = d n}
  refine countableDimensional_of_countable_union (S := S) ?_ fun m ↦ ?_
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    rcases x.property with hx0 | ⟨n, hxn, _⟩
    · exact ⟨0, x.val.1, Subtype.ext (Prod.ext rfl hx0.symm)⟩
    · exact ⟨n + 1, hxn⟩
  · cases m with
    | zero =>
      exact Homeomorph.countableDimensionalSpace_of_homeomorph
        (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).isEmbedding.toHomeomorph
    | succ n =>
      have _ : CountableDimensionalSpace RigidSquare := RigidSquare.countableDimensionalSpace
      let emb : S (n + 1) → RigidSquare := fun x ↦
        ⟨(RigidAttachmentsConstruction.squareDenseSeq n, x.val.val.2), by
          rcases x.val.property with hx0 | ⟨m, hxm, hsub⟩
          · exact Or.inl hx0
          · have hmn : m = n := hd (hxm.symm.trans x.property)
            subst hmn
            exact Or.inr ⟨m, rfl, hsub⟩⟩
      have hemb : Topology.IsEmbedding emb := by
        have hcomp : Topology.IsEmbedding (Subtype.val ∘ emb) := by
          have heq : (Subtype.val ∘ emb) =
              fun x : S (n + 1) ↦ (RigidAttachmentsConstruction.squareDenseSeq n, x.val.val.2) :=
            rfl
          rw [heq]
          refine Topology.IsEmbedding.mk (Topology.IsInducing.mk ?_) fun x y hxy ↦ ?_
          · have hval : (fun x : S (n + 1) ↦ x.val.val) =
                (fun z : ℕ → I ↦ (d n, z)) ∘ (fun x : S (n + 1) ↦ x.val.val.2) := by
              funext x; exact Prod.ext x.property rfl
            have h1 : Topology.IsInducing (Subtype.val ∘ Subtype.val : S (n + 1) → K × (ℕ → I)) :=
              (Topology.IsInducing.mk (f := (Subtype.val : RigidAttachment K d → K × (ℕ → I)))
                rfl).comp
                (Topology.IsInducing.mk (f := (Subtype.val : S (n + 1) → RigidAttachment K d)) rfl)
            have h3 : Topology.IsInducing (fun x : S (n + 1) ↦ x.val.val.2) :=
              Topology.IsInducing.of_comp (continuous_snd.comp (continuous_subtypeVal.comp
                continuous_subtypeVal)) ((continuous_const (y := d n)).prodMk continuous_id)
                (by simpa [Function.comp_def, hval] using h1)
            have h4 : Topology.IsInducing
                (fun z : ℕ → I ↦ (RigidAttachmentsConstruction.squareDenseSeq n, z)) :=
              (Function.LeftInverse.isClosedEmbedding
                (show LeftInverse Prod.snd
                  (fun z : ℕ → I ↦ (RigidAttachmentsConstruction.squareDenseSeq n, z))
                  from fun _ ↦ rfl)
                continuous_snd (continuous_const.prodMk continuous_id)).isInducing
            exact (h4.comp h3).eq_induced
          · apply Subtype.ext; apply Subtype.ext
            exact Prod.ext (x.property.trans y.property.symm)
              (congrArg (fun p : (I × I) × (ℕ → I) ↦ p.2) hxy)
        exact Topology.IsEmbedding.of_comp (g := Subtype.val)
          ((continuous_const.prodMk (continuous_snd.comp (continuous_subtypeVal.comp
            continuous_subtypeVal))).subtype_mk _) continuous_subtypeVal hcomp
      exact countableDimensionalSpace_of_isEmbedding hemb

/-- `RigidAttachment K d` is path-preconnected whenever `K` is path-preconnected. -/
theorem rigidAttachment_pathPreconnected {K : Type*} [TopologicalSpace K]
    [PathPreconnectedSpace K] {d : ℕ → K} :
    PathPreconnectedSpace (RigidAttachment K d) := by
  have hjoin_base : ∀ x : RigidAttachment K d, Joined (RigidAttachment.baseIncl x.val.1) x := by
    intro x
    rcases x.property with hx0 | ⟨n, hxn, hsub⟩
    · have : RigidAttachment.baseIncl (d := d) x.val.1 = x := Subtype.ext (Prod.ext rfl hx0.symm)
      rw [this]
    · by_cases hx0 : x.val.2 = 0
      · have : RigidAttachment.baseIncl (d := d) x.val.1 = x := Subtype.ext (Prod.ext rfl hx0.symm)
        rw [this]
      · let d₀ : ℕ → I := fun k ↦
          ⟨1 / (k + 2 : ℝ), by positivity,
            div_le_one_of_le₀ (by linarith : (1 : ℝ) ≤ k + 2) (by positivity)⟩
        have hd₀_inj : Injective d₀ := fun i j hij ↦ by
          have h := congrArg Subtype.val hij
          dsimp [d₀] at h
          have h1 : (i + 2 : ℝ) = j + 2 := inv_injective (by simpa [one_div] using h)
          exact_mod_cast (by linarith : (i : ℝ) = j)
        have _ : ContractibleSpace I := unitInterval_contractible
        have _ : PathPreconnectedSpace (RigidAttachment I d₀) :=
          RigidAttachment.pathPreconnectedSpace
        let y₀ : RigidAttachment I d₀ := RigidAttachment.baseIncl (d₀ n)
        let y₁ : RigidAttachment I d₀ := ⟨(d₀ n, x.val.2), Or.inr ⟨n, rfl, hsub⟩⟩
        obtain ⟨γ⟩ := PathPreconnectedSpace.joined y₀ y₁
        let Z : Set I := {t : I | (γ t).val.2 = 0}
        have hZcl : IsClosed Z :=
          isClosed_eq (continuous_snd.comp (continuous_subtypeVal.comp γ.continuous))
            continuous_const
        have h0Z : (0 : I) ∈ Z := by
          change (γ 0).val.2 = 0; rw [γ.source]; rfl
        obtain ⟨t₀, ht₀Z, ht₀max⟩ := hZcl.isCompact.exists_isGreatest ⟨0, h0Z⟩
        have ht₀_lt : (t₀ : ℝ) < 1 := lt_of_le_of_ne t₀.property.2 fun h1 ↦ by
          have ht1 : t₀ = 1 := Subtype.ext h1
          rw [ht1] at ht₀Z
          have : (γ 1).val.2 = 0 := ht₀Z
          rw [γ.target] at this
          exact hx0 this
        have hnz : ∀ t : I, (t₀ : ℝ) < (t : ℝ) → (γ t).val.2 ≠ 0 := fun t ht h0 ↦
          not_le_of_gt ht (ht₀max h0)
        have hconst : ∀ t : I, (t₀ : ℝ) < (t : ℝ) → (γ t).val.1 = d₀ n := by
          let S : Set I := {t : I | (t₀ : ℝ) < (t : ℝ)}
          have hSconn : IsPreconnected S := by
            let f : ℝ → I := projIcc 0 1 zero_le_one
            have heq : f '' Ioc (t₀ : ℝ) 1 = S := by
              ext t
              simp only [S, mem_image, mem_Ioc, mem_ofPred_eq]
              constructor
              · rintro ⟨r, ⟨hr1, hr2⟩, rfl⟩
                change (t₀ : ℝ) < max 0 (min 1 r)
                rw [min_eq_right hr2, max_eq_right (t₀.property.1.trans hr1.le)]
                exact hr1
              · intro ht
                refine ⟨t.val, ⟨ht, t.property.2⟩, Subtype.ext ?_⟩
                change max 0 (min 1 t.val) = t.val
                rw [min_eq_right t.property.2, max_eq_right t.property.1]
            rw [← heq]
            exact isPreconnected_Ioc.image f continuous_projIcc.continuousOn
          let g : I → ℝ := fun t ↦ ((γ t).val.1 : ℝ)
          have hg_cont : Continuous g :=
            continuous_subtypeVal.comp (continuous_fst.comp
              (continuous_subtypeVal.comp γ.continuous))
          have hg_sub : g '' S ⊆ range (fun k : ℕ ↦ (d₀ k : ℝ)) := by
            rintro _ ⟨t, ht, rfl⟩
            rcases (γ t).property with h0 | ⟨k, hk, _⟩
            · exact (hnz t ht h0).elim
            · exact ⟨k, by dsimp [g]; rw [hk]⟩
          have hg_ord : (g '' S).OrdConnected := (hSconn.image g hg_cont.continuousOn).ordConnected
          intro t ht
          apply Subtype.ext
          by_contra hne
          have h1mem : (d₀ n : ℝ) ∈ g '' S := ⟨1, ht₀_lt, by simp [g, y₁]⟩
          have htmem : g t ∈ g '' S := ⟨t, ht, rfl⟩
          have hne' : min (g t) (d₀ n : ℝ) < max (g t) (d₀ n : ℝ) :=
            min_lt_max.2 (by rcases lt_or_gt_of_ne hne with h | h <;> tauto)
          obtain ⟨r, ⟨hr1, hr2⟩, hrirr⟩ := dense_irrational.inter_open_nonempty
            (Ioo (min (g t) (d₀ n : ℝ)) (max (g t) (d₀ n : ℝ))) isOpen_Ioo
            ⟨(min (g t) (d₀ n : ℝ) + max (g t) (d₀ n : ℝ)) / 2, by linarith, by linarith⟩
          have hrmem : r ∈ g '' S := by
            rcases le_total (g t) (d₀ n : ℝ) with hle | hle
            · rw [min_eq_left hle] at hr1
              rw [max_eq_right hle] at hr2
              exact hg_ord.out htmem h1mem ⟨hr1.le, hr2.le⟩
            · rw [min_eq_right hle] at hr1
              rw [max_eq_left hle] at hr2
              exact hg_ord.out h1mem htmem ⟨hr1.le, hr2.le⟩
          obtain ⟨k, hk⟩ := hg_sub hrmem
          refine hrirr ⟨1 / ((k : ℚ) + 2), ?_⟩
          push_cast
          exact hk
        let φ : I → I := fun s ↦
          ⟨(t₀ : ℝ) + (s : ℝ) * (1 - (t₀ : ℝ)),
            by nlinarith [t₀.property.1, t₀.property.2, s.property.1, s.property.2],
            by nlinarith [t₀.property.1, t₀.property.2, s.property.1, s.property.2]⟩
        have hφ_cont : Continuous φ := Continuous.subtype_mk (by fun_prop) _
        let ψ : I → RigidAttachment K d := fun s ↦
          ⟨(d n, (γ (φ s)).val.2), by
            by_cases hs0 : (s : ℝ) = 0
            · have hφ0 : φ s = t₀ := Subtype.ext (by simp [φ, hs0])
              rw [hφ0]; exact Or.inl ht₀Z
            · have hspos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
              have hφgt : (t₀ : ℝ) < (φ s : ℝ) := by
                change (t₀ : ℝ) < (t₀ : ℝ) + (s : ℝ) * (1 - (t₀ : ℝ))
                nlinarith
              rcases (γ (φ s)).property with h0 | ⟨m, hm, hmsub⟩
              · exact Or.inl h0
              · have hmn : m = n := hd₀_inj (hm.symm.trans (hconst (φ s) hφgt))
                subst hmn
                exact Or.inr ⟨m, rfl, hmsub⟩⟩
        have hψ_cont : Continuous ψ :=
          (continuous_const.prodMk (continuous_snd.comp
            (continuous_subtypeVal.comp (γ.continuous.comp hφ_cont)))).subtype_mk _
        have hψ0 : ψ 0 = RigidAttachment.baseIncl x.val.1 := by
          apply Subtype.ext
          have hφ0 : φ 0 = t₀ := Subtype.ext (by simp [φ])
          refine Prod.ext hxn.symm ?_
          change (γ (φ 0)).val.2 = 0
          rw [hφ0]
          exact ht₀Z
        have hψ1 : ψ 1 = x := by
          apply Subtype.ext
          have hφ1 : φ 1 = 1 := Subtype.ext (by simp [φ])
          exact Prod.ext hxn.symm (by simp [ψ, hφ1, y₁])
        exact ⟨⟨⟨ψ, hψ_cont⟩, hψ0, hψ1⟩⟩
  refine ⟨fun x y ↦ ?_⟩
  have h1 : Joined (RigidAttachment.baseIncl (d := d) x.val.1) x := hjoin_base x
  have h2 : Joined (RigidAttachment.baseIncl (d := d) y.val.1) y := hjoin_base y
  have hbase : Joined (RigidAttachment.baseIncl (d := d) x.val.1)
      (RigidAttachment.baseIncl (d := d) y.val.1) :=
    (PathPreconnectedSpace.joined x.val.1 y.val.1).map
      (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).continuous
  exact h1.symm.trans (hbase.trans h2)

/-- Every separable `T₂` preconnected nontrivial space admits a dense injective sequence. -/
theorem exists_inj_dense_of_connected {K : Type*} [TopologicalSpace K] [T2Space K]
    [SecondCountableTopology K] [PreconnectedSpace K] [Nontrivial K] :
    ∃ d : ℕ → K, Injective d ∧ Dense (range d) := by
  refine exists_injective_dense_seq fun hiso ↦ ?_
  have _ := hiso
  have _ : Subsingleton K := connected_t1_hasIsolatedPoint_subsingleton
  exact false_of_nontrivial_of_subsingleton K

/-- `CountableMetricHedgehog.Hedgehog` is preconnected. -/
theorem hedgehog_preconnected : PreconnectedSpace Spaces.CountableMetricHedgehog.Hedgehog :=
  have := hedgehog_pathPreconnected; inferInstance

/-- `CountableMetricHedgehog.Hedgehog` is nontrivial. -/
theorem hedgehog_nontrivial : Nontrivial Spaces.CountableMetricHedgehog.Hedgehog := by
  by_contra h
  rw [not_nontrivial_iff_subsingleton] at h
  exact Spaces.CountableMetricHedgehog.not_compact inferInstance

/-- `Circle` is nontrivial. -/
theorem circle_nontrivial : Nontrivial Circle :=
  ⟨⟨1, -1, fun h ↦ by have := congrArg (fun z : Circle ↦ (z : ℂ)) h; norm_num at this⟩⟩

/-- `UniformCone CompactCubes` is nontrivial. -/
theorem coneCubes_nontrivial : Nontrivial (UniformCone CompactCubes) := by
  by_contra h
  rw [not_nontrivial_iff_subsingleton] at h
  exact coneCubes_not_finiteDimensional finiteDimensional_of_subsingleton

/-- Attachment sequence for `CountableMetricHedgehog.Hedgehog × I`. -/
def hedgehogIDenseSeq : ℕ → Spaces.CountableMetricHedgehog.Hedgehog × I :=
  have _ : SeparableSpace Spaces.CountableMetricHedgehog.Hedgehog :=
    Spaces.CountableMetricHedgehog.separable
  have _ : SecondCountableTopology Spaces.CountableMetricHedgehog.Hedgehog :=
    UniformSpace.secondCountable_of_separable _
  have _ := hedgehog_preconnected
  have _ := hedgehog_nontrivial
  (exists_inj_dense_of_connected (K := Spaces.CountableMetricHedgehog.Hedgehog × I)).choose

private theorem hedgehogIDenseSeq_spec :
    Injective hedgehogIDenseSeq ∧ Dense (range hedgehogIDenseSeq) := by
  have _ : SeparableSpace Spaces.CountableMetricHedgehog.Hedgehog :=
    Spaces.CountableMetricHedgehog.separable
  have _ : SecondCountableTopology Spaces.CountableMetricHedgehog.Hedgehog :=
    UniformSpace.secondCountable_of_separable _
  have _ := hedgehog_preconnected
  have _ := hedgehog_nontrivial
  exact (exists_inj_dense_of_connected
    (K := Spaces.CountableMetricHedgehog.Hedgehog × I)).choose_spec

/-- Rigid attachment space over `Hedgehog × I` (row 5403). -/
abbrev RigidHedgehogI : Type :=
  RigidAttachment (Spaces.CountableMetricHedgehog.Hedgehog × I) hedgehogIDenseSeq

/-- `RigidHedgehogI` is completely metrizable. -/
theorem rigidHedgehogI_completelyMetrizable : IsCompletelyMetrizableSpace RigidHedgehogI := by
  have _ : IsCompletelyMetrizableSpace Spaces.CountableMetricHedgehog.Hedgehog :=
    Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace
  exact RigidAttachment.isCompletelyMetrizableSpace

/-- `RigidHedgehogI` is separable. -/
theorem rigidHedgehogI_separable : SeparableSpace RigidHedgehogI := by
  have _ : SeparableSpace Spaces.CountableMetricHedgehog.Hedgehog :=
    Spaces.CountableMetricHedgehog.separable
  have _ : SecondCountableTopology Spaces.CountableMetricHedgehog.Hedgehog :=
    UniformSpace.secondCountable_of_separable _
  exact RigidAttachment.separableSpace

/-- `RigidHedgehogI` is not locally compact. -/
theorem rigidHedgehogI_not_locallyCompact : ¬LocallyCompactSpace RigidHedgehogI := fun _ ↦ by
  have _ : LocallyCompactSpace (Spaces.CountableMetricHedgehog.Hedgehog × I) :=
    (RigidAttachment.isClosedEmbedding_baseIncl (d := hedgehogIDenseSeq)).locallyCompactSpace
  have hemb : Topology.IsClosedEmbedding
      (fun x : Spaces.CountableMetricHedgehog.Hedgehog ↦ (x, (0 : I))) :=
    Function.LeftInverse.isClosedEmbedding
      (show LeftInverse Prod.fst (fun x : Spaces.CountableMetricHedgehog.Hedgehog ↦ (x, (0 : I)))
        from fun _ ↦ rfl)
      continuous_fst (continuous_id.prodMk continuous_const)
  exact hedgehog_not_locallyCompact hemb.locallyCompactSpace

/-- `RigidHedgehogI` is rigid. -/
theorem rigidHedgehogI_rigid : RigidSpace RigidHedgehogI := by
  have _ := hedgehog_preconnected
  have _ := hedgehog_nontrivial
  exact RigidAttachment.rigidSpace prod_compl_singleton_preconnected
    hedgehogIDenseSeq_spec.1 hedgehogIDenseSeq_spec.2

/-- `RigidHedgehogI` is σ-compact. -/
theorem rigidHedgehogI_sigmaCompact : SigmaCompactSpace RigidHedgehogI := by
  have _ : SigmaCompactSpace Spaces.CountableMetricHedgehog.Hedgehog :=
    Spaces.CountableMetricHedgehog.sigmaCompactSpace
  exact rigidAttachment_sigmaCompact

/-- Attachment sequence for `Circle × Circle`. -/
def torusDenseSeq : ℕ → Circle × Circle :=
  have _ := circle_nontrivial
  (exists_inj_dense_of_connected (K := Circle × Circle)).choose

private theorem torusDenseSeq_spec : Injective torusDenseSeq ∧ Dense (range torusDenseSeq) :=
  have _ := circle_nontrivial
  (exists_inj_dense_of_connected (K := Circle × Circle)).choose_spec

/-- Rigid attachment space over `Circle × Circle` (row 5428). -/
abbrev RigidTorus : Type := RigidAttachment (Circle × Circle) torusDenseSeq

/-- `RigidTorus` is completely metrizable. -/
theorem rigidTorus_completelyMetrizable : IsCompletelyMetrizableSpace RigidTorus :=
  RigidAttachment.isCompletelyMetrizableSpace

/-- `RigidTorus` is separable. -/
theorem rigidTorus_separable : SeparableSpace RigidTorus :=
  RigidAttachment.separableSpace

/-- `RigidTorus` is rigid. -/
theorem rigidTorus_rigid : RigidSpace RigidTorus := by
  have _ := circle_nontrivial
  exact RigidAttachment.rigidSpace prod_compl_singleton_preconnected
    torusDenseSeq_spec.1 torusDenseSeq_spec.2

/-- `RigidTorus` is path-preconnected. -/
theorem rigidTorus_pathPreconnected : PathPreconnectedSpace RigidTorus :=
  rigidAttachment_pathPreconnected

/-- `RigidTorus` is not contractible (it retracts onto `Circle × Circle`). -/
theorem rigidTorus_not_contractible : ¬ContractibleSpace RigidTorus :=
  not_contractible_of_retract
    (RigidAttachment.isClosedEmbedding_baseIncl (d := torusDenseSeq)).continuous
    RigidAttachment.baseRetract.continuous
    RigidAttachment.baseRetract_baseIncl
    torus_not_contractible

/-- `RigidTorus` is not biconnected (it contains the nondegenerate continuum `Circle × Circle`,
hence is not punctiform). -/
theorem rigidTorus_not_biconnected : ¬BiconnectedSpace RigidTorus := fun _ ↦ by
  have _ : T2Space RigidTorus := RigidAttachment.t2Space
  have _ := circle_nontrivial
  have hP : PunctiformSpace RigidTorus := biconnected_t2_punctiform
  have hsub := hP.out (range (RigidAttachment.baseIncl (d := torusDenseSeq)))
    (isCompact_range (RigidAttachment.isClosedEmbedding_baseIncl (d := torusDenseSeq)).continuous)
    (isPreconnected_range
      (RigidAttachment.isClosedEmbedding_baseIncl (d := torusDenseSeq)).continuous)
  obtain ⟨a, b, hab⟩ := (inferInstance : Nontrivial (Circle × Circle))
  exact hab ((RigidAttachment.isClosedEmbedding_baseIncl (d := torusDenseSeq)).injective
    (hsub ⟨a, rfl⟩ ⟨b, rfl⟩))

/-- Attachment sequence for `UniformCone CompactCubes × I`. -/
def coneCubesIDenseSeq : ℕ → UniformCone CompactCubes × I :=
  have _ : SecondCountableTopology CompactCubes := CompactCubes.secondCountableTopology
  have _ : SecondCountableTopology (UniformCone CompactCubes) :=
    UniformCone.secondCountableTopology
  have _ : T2Space (UniformCone CompactCubes) :=
    have := coneCubes_completelyMetrizable; inferInstance
  have _ : PreconnectedSpace (UniformCone CompactCubes) := coneCubes_preconnected
  have _ := coneCubes_nontrivial
  (exists_inj_dense_of_connected (K := UniformCone CompactCubes × I)).choose

private theorem coneCubesIDenseSeq_spec :
    Injective coneCubesIDenseSeq ∧ Dense (range coneCubesIDenseSeq) := by
  have _ : SecondCountableTopology CompactCubes := CompactCubes.secondCountableTopology
  have _ : SecondCountableTopology (UniformCone CompactCubes) :=
    UniformCone.secondCountableTopology
  have _ : T2Space (UniformCone CompactCubes) :=
    have := coneCubes_completelyMetrizable; inferInstance
  have _ : PreconnectedSpace (UniformCone CompactCubes) := coneCubes_preconnected
  have _ := coneCubes_nontrivial
  exact (exists_inj_dense_of_connected (K := UniformCone CompactCubes × I)).choose_spec

/-- Rigid attachment space over `UniformCone CompactCubes × I` (row 5429). -/
abbrev RigidConeCubesI : Type :=
  RigidAttachment (UniformCone CompactCubes × I) coneCubesIDenseSeq

/-- `RigidConeCubesI` is completely metrizable. -/
theorem rigidConeCubesI_completelyMetrizable : IsCompletelyMetrizableSpace RigidConeCubesI := by
  have _ : IsCompletelyMetrizableSpace (UniformCone CompactCubes) := coneCubes_completelyMetrizable
  exact RigidAttachment.isCompletelyMetrizableSpace

/-- `RigidConeCubesI` is separable. -/
theorem rigidConeCubesI_separable : SeparableSpace RigidConeCubesI := by
  have _ : SecondCountableTopology CompactCubes := CompactCubes.secondCountableTopology
  have _ : SecondCountableTopology (UniformCone CompactCubes) :=
    UniformCone.secondCountableTopology
  exact RigidAttachment.separableSpace

/-- `RigidConeCubesI` is rigid. -/
theorem rigidConeCubesI_rigid : RigidSpace RigidConeCubesI := by
  have _ : T2Space (UniformCone CompactCubes) :=
    have := coneCubes_completelyMetrizable; inferInstance
  have _ : PreconnectedSpace (UniformCone CompactCubes) := coneCubes_preconnected
  have _ := coneCubes_nontrivial
  exact RigidAttachment.rigidSpace prod_compl_singleton_preconnected
    coneCubesIDenseSeq_spec.1 coneCubesIDenseSeq_spec.2

/-- `RigidConeCubesI` is not finite-dimensional (it contains a closed copy of
`UniformCone CompactCubes`). -/
theorem rigidConeCubesI_not_finiteDimensional : ¬FiniteDimensionalSpace RigidConeCubesI :=
  fun _ ↦ by
    have _ : T2Space (UniformCone CompactCubes) :=
      have := coneCubes_completelyMetrizable; inferInstance
    have h1 : FiniteDimensionalSpace (UniformCone CompactCubes × I) :=
      finiteDimensionalSpace_of_isClosedEmbedding
        (RigidAttachment.isClosedEmbedding_baseIncl (d := coneCubesIDenseSeq))
    have hemb : Topology.IsClosedEmbedding (fun x : UniformCone CompactCubes ↦ (x, (0 : I))) :=
      Function.LeftInverse.isClosedEmbedding
        (show LeftInverse Prod.fst (fun x : UniformCone CompactCubes ↦ (x, (0 : I)))
          from fun _ ↦ rfl)
        continuous_fst (continuous_id.prodMk continuous_const)
    exact coneCubes_not_finiteDimensional (finiteDimensionalSpace_of_isClosedEmbedding hemb)

/-- `RigidConeCubesI` is weakly infinite-dimensional (it is countable-dimensional and Polish). -/
theorem rigidConeCubesI_weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace RigidConeCubesI := by
  have _ : IsCompletelyMetrizableSpace RigidConeCubesI := rigidConeCubesI_completelyMetrizable
  have _ : SeparableSpace RigidConeCubesI := rigidConeCubesI_separable
  have _ : CountableDimensionalSpace (UniformCone CompactCubes) := coneCubes_countableDimensional
  have _ : CountableDimensionalSpace I :=
    have _ : DimAtMostOneSpace I := unitInterval_dimAtMostOne
    dimAtMostOne_secondCountable_regular_countableDimensional
  have _ : CountableDimensionalSpace (UniformCone CompactCubes × I) := prod_countableDimensional
  have _ : CountableDimensionalSpace RigidConeCubesI :=
    rigidAttachment_countableDimensional coneCubesIDenseSeq_spec.1
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-! ### 20. `PseudoArcDouble`: two pseudo-arcs glued at swapped endpoints (row 5398) -/

/-- Endpoint `(0, 0)` of the constructed pseudo-arc. -/
def paA : PA := ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩

/-- Endpoint `(1, 0)` of the constructed pseudo-arc. -/
def paB : PA := ⟨(1, 0), PseudoArcConstruction.one_mem_carrier⟩

/-- Nonnegative weight vanishing precisely at the two endpoints `paA`, `paB`. -/
def paWeight (p : PA) : ℝ := dist p paA * dist p paB

private theorem continuous_paWeight : Continuous paWeight :=
  (continuous_id.dist continuous_const).mul (continuous_id.dist continuous_const)

private theorem paWeight_nonneg (p : PA) : 0 ≤ paWeight p :=
  mul_nonneg dist_nonneg dist_nonneg

private theorem paWeight_eq_zero_iff (p : PA) : paWeight p = 0 ↔ p = paA ∨ p = paB := by
  simp [paWeight, mul_eq_zero, dist_eq_zero]

/-- Upper embedding of the pseudo-arc into `ℝ³`. -/
def paEmb0 (p : PA) : (ℝ × ℝ) × ℝ := (p.val, paWeight p)

/-- Lower (endpoint-swapped) embedding of the pseudo-arc into `ℝ³`. -/
def paEmb1 (p : PA) : (ℝ × ℝ) × ℝ := ((1 - p.val.1, -p.val.2), -paWeight p)

private theorem isClosedEmbedding_paEmb0 : Topology.IsClosedEmbedding paEmb0 := by
  have hc : Continuous paEmb0 := continuous_subtypeVal.prodMk continuous_paWeight
  exact hc.isClosedEmbedding fun p q h ↦ Subtype.ext (congrArg Prod.fst h)

private theorem isClosedEmbedding_paEmb1 : Topology.IsClosedEmbedding paEmb1 := by
  have hc : Continuous paEmb1 :=
    ((continuous_const.sub (continuous_fst.comp continuous_subtypeVal)).prodMk
      ((continuous_snd.comp continuous_subtypeVal).neg)).prodMk continuous_paWeight.neg
  exact hc.isClosedEmbedding fun p q h ↦ by
    have h1 := congrArg (fun z : (ℝ × ℝ) × ℝ ↦ z.1.1) h
    have h2 := congrArg (fun z : (ℝ × ℝ) × ℝ ↦ z.1.2) h
    dsimp [paEmb1] at h1 h2
    exact Subtype.ext (Prod.ext (by linarith) (by linarith))

/-- Two copies of the pseudo-arc embedded in `ℝ³` and glued with endpoints `(0, 0)` and `(1, 0)`
swapped, so the affine involution `((x, y), z) ↦ ((1 - x, -y), -z)` acts freely. -/
abbrev PseudoArcDouble : Type := (range paEmb0 ∪ range paEmb1 : Set ((ℝ × ℝ) × ℝ))

/-- `PseudoArcDouble` is completely metrizable (a compact subset of `ℝ³`). -/
theorem paDouble_completelyMetrizable : IsCompletelyMetrizableSpace PseudoArcDouble := by
  have hcl : IsClosed (range paEmb0 ∪ range paEmb1) :=
    isClosedEmbedding_paEmb0.isClosed_range.union isClosedEmbedding_paEmb1.isClosed_range
  exact hcl.isCompletelyMetrizableSpace

/-- `PseudoArcDouble` is separable. -/
theorem paDouble_separable : SeparableSpace PseudoArcDouble := inferInstance

/-- `PseudoArcDouble` is preconnected. -/
theorem paDouble_preconnected : PreconnectedSpace PseudoArcDouble := by
  rw [preconnectedSpace_iff_univ]
  have heq : (univ : Set PseudoArcDouble) =
      (Subtype.val ⁻¹' range paEmb0) ∪ (Subtype.val ⁻¹' range paEmb1) := by
    ext x; exact ⟨fun _ ↦ x.property, fun _ ↦ trivial⟩
  rw [heq]
  have h0 : IsPreconnected (Subtype.val ⁻¹' range paEmb0 : Set PseudoArcDouble) := by
    let f : PA → PseudoArcDouble := fun p ↦ ⟨paEmb0 p, Or.inl ⟨p, rfl⟩⟩
    have hf : Continuous f := isClosedEmbedding_paEmb0.continuous.subtype_mk _
    have hr : range f = Subtype.val ⁻¹' range paEmb0 := by
      ext x; simp [f, Subtype.ext_iff]
    rw [← hr]; exact isPreconnected_range hf
  have h1 : IsPreconnected (Subtype.val ⁻¹' range paEmb1 : Set PseudoArcDouble) := by
    let f : PA → PseudoArcDouble := fun p ↦ ⟨paEmb1 p, Or.inr ⟨p, rfl⟩⟩
    have hf : Continuous f := isClosedEmbedding_paEmb1.continuous.subtype_mk _
    have hr : range f = Subtype.val ⁻¹' range paEmb1 := by
      ext x; simp [f, Subtype.ext_iff]
    rw [← hr]; exact isPreconnected_range hf
  have hmeet : paEmb0 paA = paEmb1 paB := by
    simp [paEmb0, paEmb1, paA, paB, paWeight]
  exact h0.union ⟨paEmb0 paA, Or.inl ⟨paA, rfl⟩⟩ ⟨paA, rfl⟩ ⟨paB, hmeet.symm⟩ h1

/-- `PseudoArcDouble` does not have the fixed-point property (the affine swap involution has no
fixed point). -/
theorem paDouble_not_fpp : ¬FixedPointProperty PseudoArcDouble := fun hfpp ↦ by
  let swapMap : PseudoArcDouble → PseudoArcDouble := fun z ↦
    ⟨((1 - z.val.1.1, -z.val.1.2), -z.val.2), by
      rcases z.property with ⟨p, hp⟩ | ⟨p, hp⟩
      · right; refine ⟨p, ?_⟩; rw [← hp]; rfl
      · left; refine ⟨p, ?_⟩; rw [← hp]; simp [paEmb0, paEmb1]⟩
  have hswap : Continuous swapMap :=
    (((continuous_const.sub
      (continuous_fst.comp (continuous_fst.comp continuous_subtypeVal))).prodMk
      ((continuous_snd.comp (continuous_fst.comp continuous_subtypeVal)).neg)).prodMk
      ((continuous_snd.comp continuous_subtypeVal).neg)).subtype_mk _
  obtain ⟨z, hz⟩ := hfpp.out swapMap hswap
  have hx : 1 - z.val.1.1 = z.val.1.1 := congrArg (fun u : PseudoArcDouble ↦ u.val.1.1) hz
  have hz3 : -z.val.2 = z.val.2 := congrArg (fun u : PseudoArcDouble ↦ u.val.2) hz
  have hz0 : z.val.2 = 0 := by linarith
  rcases z.property with ⟨p, hp⟩ | ⟨p, hp⟩
  · have hwp : paWeight p = 0 := by simpa [paEmb0, hz0] using congrArg Prod.snd hp
    rcases (paWeight_eq_zero_iff p).1 hwp with rfl | rfl
    · have : z.val.1.1 = 0 := by simpa [paEmb0, paA] using congrArg (fun u ↦ u.1.1) hp.symm
      linarith
    · have : z.val.1.1 = 1 := by simpa [paEmb0, paB] using congrArg (fun u ↦ u.1.1) hp.symm
      linarith
  · have hwp : paWeight p = 0 := by
      have : -paWeight p = 0 := by simpa [paEmb1, hz0] using congrArg Prod.snd hp
      linarith
    rcases (paWeight_eq_zero_iff p).1 hwp with rfl | rfl
    · have : z.val.1.1 = 1 := by simpa [paEmb1, paA] using congrArg (fun u ↦ u.1.1) hp.symm
      linarith
    · have : z.val.1.1 = 0 := by simpa [paEmb1, paB] using congrArg (fun u ↦ u.1.1) hp.symm
      linarith

private theorem paDouble_const_in_branch (γ : C(I, PseudoArcDouble)) (a b : I)
    (hbr : (∀ t : I, a ≤ t → t ≤ b → (γ t).val ∈ range paEmb0) ∨
      (∀ t : I, a ≤ t → t ≤ b → (γ t).val ∈ range paEmb1))
    (t : I) (hta : a ≤ t) (htb : t ≤ b) : γ t = γ a := by
  have _ : TotallyPathDisconnectedSpace PA := PseudoArcConstruction.totallyPathDisconnectedSpace
  let seg : I → I := fun s ↦
    ⟨(a : ℝ) + (s : ℝ) * ((t : ℝ) - (a : ℝ)),
      by nlinarith [a.property.1, a.property.2, t.property.1, t.property.2,
        s.property.1, s.property.2, show (a : ℝ) ≤ t from hta],
      by nlinarith [a.property.1, a.property.2, t.property.1, t.property.2,
        s.property.1, s.property.2, show (a : ℝ) ≤ t from hta]⟩
  have hseg_cont : Continuous seg := Continuous.subtype_mk (by fun_prop) _
  have hseg_range : ∀ s : I, a ≤ seg s ∧ seg s ≤ b := fun s ↦ by
    have h1 : (a : ℝ) ≤ (t : ℝ) := hta
    have h2 : (t : ℝ) ≤ (b : ℝ) := htb
    exact ⟨by change (a : ℝ) ≤ (a : ℝ) + (s : ℝ) * ((t : ℝ) - (a : ℝ)); nlinarith [s.property.1],
      by change (a : ℝ) + (s : ℝ) * ((t : ℝ) - (a : ℝ)) ≤ (b : ℝ); nlinarith [s.property.2]⟩
  rcases hbr with h0 | h1
  · let q : I → PA := fun s ↦ (h0 (seg s) (hseg_range s).1 (hseg_range s).2).choose
    have hq_eq : ∀ s, paEmb0 (q s) = (γ (seg s)).val := fun s ↦
      (h0 (seg s) (hseg_range s).1 (hseg_range s).2).choose_spec
    have hq_cont : Continuous q :=
      isClosedEmbedding_paEmb0.isInducing.continuous_iff.2
        (by simpa [Function.comp_def, hq_eq] using
          continuous_subtypeVal.comp (γ.continuous.comp hseg_cont))
    have heq : q 0 = q 1 :=
      TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨⟨⟨q, hq_cont⟩, rfl, rfl⟩⟩
    have hval := congrArg paEmb0 heq
    rw [hq_eq 0, hq_eq 1] at hval
    have hseg0 : seg 0 = a := Subtype.ext (by simp [seg])
    have hseg1 : seg 1 = t := Subtype.ext (by simp [seg])
    rw [hseg0, hseg1] at hval
    exact Subtype.ext hval.symm
  · let q : I → PA := fun s ↦ (h1 (seg s) (hseg_range s).1 (hseg_range s).2).choose
    have hq_eq : ∀ s, paEmb1 (q s) = (γ (seg s)).val := fun s ↦
      (h1 (seg s) (hseg_range s).1 (hseg_range s).2).choose_spec
    have hq_cont : Continuous q :=
      isClosedEmbedding_paEmb1.isInducing.continuous_iff.2
        (by simpa [Function.comp_def, hq_eq] using
          continuous_subtypeVal.comp (γ.continuous.comp hseg_cont))
    have heq : q 0 = q 1 :=
      TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨⟨⟨q, hq_cont⟩, rfl, rfl⟩⟩
    have hval := congrArg paEmb1 heq
    rw [hq_eq 0, hq_eq 1] at hval
    have hseg0 : seg 0 = a := Subtype.ext (by simp [seg])
    have hseg1 : seg 1 = t := Subtype.ext (by simp [seg])
    rw [hseg0, hseg1] at hval
    exact Subtype.ext hval.symm

private theorem paDouble_mem_branch_of_sign {w : PseudoArcDouble} :
    (0 < w.val.2 → w.val ∈ range paEmb0) ∧ (w.val.2 < 0 → w.val ∈ range paEmb1) := by
  constructor
  · intro hpos
    rcases w.property with h0 | ⟨q, hq⟩
    · exact h0
    · have : w.val.2 = -paWeight q := congrArg Prod.snd hq.symm
      linarith [paWeight_nonneg q]
  · intro hneg
    rcases w.property with ⟨q, hq⟩ | h1
    · have : w.val.2 = paWeight q := congrArg Prod.snd hq.symm
      linarith [paWeight_nonneg q]
    · exact h1

private theorem paDouble_no_zero_crossing (γ : C(I, PseudoArcDouble)) {t₀ : I}
    (ht₀ : (γ t₀).val.2 ≠ 0) : ∀ z₀ : I, (γ z₀).val.2 ≠ 0 := by
  intro z₀ hz₀
  let zf : I → ℝ := fun t ↦ (γ t).val.2
  have hzf : Continuous zf := continuous_snd.comp (continuous_subtypeVal.comp γ.continuous)
  have hZcl : IsClosed {t : I | zf t = 0} := isClosed_eq hzf continuous_const
  have hconst_half : ∀ (a b : I) (hlt : a < b),
      (∀ t : I, a < t → t < b → zf t ≠ 0) →
      (∀ t : I, a < t → t < b →
        (0 < zf t → (γ t).val ∈ range paEmb0) ∧ (zf t < 0 → (γ t).val ∈ range paEmb1)) →
      γ a = γ b := fun a b hlt hnz _ ↦ by
    let m : I := ⟨((a : ℝ) + (b : ℝ)) / 2,
      by linarith [a.property.1, b.property.1], by linarith [a.property.2, b.property.2]⟩
    have ham : a < m := by
      change (a : ℝ) < ((a : ℝ) + (b : ℝ)) / 2; linarith [show (a : ℝ) < b from hlt]
    have hmb : m < b := by
      change ((a : ℝ) + (b : ℝ)) / 2 < (b : ℝ); linarith [show (a : ℝ) < b from hlt]
    have hm_nz : zf m ≠ 0 := hnz m ham hmb
    have hord := ((isPreconnected_Ioo (a := a) (b := b)).image zf hzf.continuousOn).ordConnected
    have hsame : ∀ t : I, a < t → t < b →
        (0 < zf m → 0 < zf t) ∧ (zf m < 0 → zf t < 0) := fun t hat htb ↦ by
      constructor
      · intro hpos; by_contra hle; push Not at hle
        have hlt0 : zf t < 0 := lt_of_le_of_ne hle (hnz t hat htb)
        obtain ⟨s, hs, hsz⟩ := hord.out ⟨t, ⟨hat, htb⟩, rfl⟩ ⟨m, ⟨ham, hmb⟩, rfl⟩ ⟨hlt0.le, hpos.le⟩
        exact hnz s hs.1 hs.2 hsz
      · intro hneg; by_contra hge; push Not at hge
        have hgt0 : 0 < zf t := lt_of_le_of_ne hge (hnz t hat htb).symm
        obtain ⟨s, hs, hsz⟩ := hord.out ⟨m, ⟨ham, hmb⟩, rfl⟩ ⟨t, ⟨hat, htb⟩, rfl⟩ ⟨hneg.le, hgt0.le⟩
        exact hnz s hs.1 hs.2 hsz
    have hbr : (∀ t : I, a ≤ t → t ≤ b → (γ t).val ∈ range paEmb0) ∨
        (∀ t : I, a ≤ t → t ≤ b → (γ t).val ∈ range paEmb1) := by
      have hopen : ∀ (S : Set ((ℝ × ℝ) × ℝ)), IsClosed S →
          (∀ t : I, a < t → t < b → (γ t).val ∈ S) →
          ∀ t : I, a ≤ t → t ≤ b → (γ t).val ∈ S := fun S hScl hSin t hat htb ↦ by
        by_cases hta : t = a
        · rw [hta]
          have hlim : Filter.Tendsto (fun k : ℕ ↦
              (⟨(a : ℝ) + ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ),
                by
                  have h1 : (a : ℝ) < (b : ℝ) := hlt
                  have : 0 < ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ) := by positivity
                  linarith [a.property.1],
                by
                  have h1 : (a : ℝ) < (b : ℝ) := hlt
                  have : ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ) < (b : ℝ) - (a : ℝ) :=
                    div_lt_self (by linarith) (by linarith)
                  linarith [b.property.2]⟩ : I)) Filter.atTop (𝓝 a) := by
            rw [tendsto_subtype_rng]
            have h0 : Filter.Tendsto (fun k : ℕ ↦ ((b : ℝ) - (a : ℝ)) * (1 / ((k + 1 : ℕ) + 1 : ℝ)))
                Filter.atTop (𝓝 (((b : ℝ) - (a : ℝ)) * 0)) :=
              tendsto_const_nhds.mul ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
                (Filter.tendsto_add_atTop_nat 1))
            have h1 : Filter.Tendsto (fun k : ℕ ↦ (a : ℝ) + ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ))
                Filter.atTop (𝓝 (a : ℝ)) := by
              have := (tendsto_const_nhds (x := (a : ℝ))).add h0
              simp only [mul_zero, add_zero] at this
              refine this.congr fun k ↦ ?_
              push_cast; ring
            exact h1
          refine hScl.mem_of_tendsto
            ((continuous_subtypeVal.comp γ.continuous).continuousAt.tendsto.comp hlim)
            (Filter.Eventually.of_forall fun k ↦ hSin _ ?_ ?_)
          · change (a : ℝ) < (a : ℝ) + ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ)
            have h1 : (a : ℝ) < (b : ℝ) := hlt
            have : 0 < ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ) := by positivity
            linarith
          · change (a : ℝ) + ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ) < (b : ℝ)
            have h1 : (a : ℝ) < (b : ℝ) := hlt
            have : ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ) < (b : ℝ) - (a : ℝ) :=
              div_lt_self (by linarith) (by linarith)
            linarith
        · by_cases htb' : t = b
          · rw [htb']
            have hlim : Filter.Tendsto (fun k : ℕ ↦
                (⟨(b : ℝ) - ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ),
                  by
                    have h1 : (a : ℝ) < (b : ℝ) := hlt
                    have : ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ) < (b : ℝ) - (a : ℝ) :=
                      div_lt_self (by linarith) (by linarith)
                    linarith [a.property.1],
                  by
                    have h1 : (a : ℝ) < (b : ℝ) := hlt
                    have : 0 < ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ) := by positivity
                    linarith [b.property.2]⟩ : I)) Filter.atTop (𝓝 b) := by
              rw [tendsto_subtype_rng]
              have h0 : Filter.Tendsto
                  (fun k : ℕ ↦ ((b : ℝ) - (a : ℝ)) * (1 / ((k + 1 : ℕ) + 1 : ℝ)))
                  Filter.atTop (𝓝 (((b : ℝ) - (a : ℝ)) * 0)) :=
                tendsto_const_nhds.mul ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
                  (Filter.tendsto_add_atTop_nat 1))
              have h1 : Filter.Tendsto (fun k : ℕ ↦ (b : ℝ) - ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ))
                  Filter.atTop (𝓝 (b : ℝ)) := by
                have := (tendsto_const_nhds (x := (b : ℝ))).sub h0
                simp only [mul_zero, sub_zero] at this
                refine this.congr fun k ↦ ?_
                push_cast; ring
              exact h1
            refine hScl.mem_of_tendsto
              ((continuous_subtypeVal.comp γ.continuous).continuousAt.tendsto.comp hlim)
              (Filter.Eventually.of_forall fun k ↦ hSin _ ?_ ?_)
            · change (a : ℝ) < (b : ℝ) - ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ)
              have h1 : (a : ℝ) < (b : ℝ) := hlt
              have : ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ) < (b : ℝ) - (a : ℝ) :=
                div_lt_self (by linarith) (by linarith)
              linarith
            · change (b : ℝ) - ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ) < (b : ℝ)
              have h1 : (a : ℝ) < (b : ℝ) := hlt
              have : 0 < ((b : ℝ) - (a : ℝ)) / (k + 2 : ℝ) := by positivity
              linarith
          · exact hSin t (lt_of_le_of_ne hat (Ne.symm hta)) (lt_of_le_of_ne htb htb')
      rcases lt_or_gt_of_ne hm_nz with hneg | hpos
      · exact Or.inr (hopen _ isClosedEmbedding_paEmb1.isClosed_range fun t hat htb ↦
          paDouble_mem_branch_of_sign.2 ((hsame t hat htb).2 hneg))
      · exact Or.inl (hopen _ isClosedEmbedding_paEmb0.isClosed_range fun t hat htb ↦
          paDouble_mem_branch_of_sign.1 ((hsame t hat htb).1 hpos))
    exact (paDouble_const_in_branch γ a b hbr b hlt.le le_rfl).symm
  rcases lt_or_gt_of_ne (show z₀ ≠ t₀ from fun h ↦ ht₀ (h ▸ hz₀)) with hlt | hgt
  · obtain ⟨a, ⟨haZ, hat₀⟩, hamax⟩ := (hZcl.inter isClosed_Iic).isCompact.exists_isGreatest
      ⟨z₀, hz₀, hlt.le⟩
    have hlt' : a < t₀ := lt_of_le_of_ne hat₀ fun h ↦ ht₀ (h ▸ haZ)
    have hEq := hconst_half a t₀ hlt' (fun t hat htt₀ hz ↦ not_le_of_gt hat (hamax ⟨hz, htt₀.le⟩))
      (fun t _ _ ↦ paDouble_mem_branch_of_sign)
    exact ht₀ (by simpa [zf, ← hEq] using haZ)
  · obtain ⟨b, ⟨hbZ, ht₀b⟩, hbmin⟩ := (hZcl.inter isClosed_Ici).isCompact.exists_isLeast
      ⟨z₀, hz₀, hgt.le⟩
    have hlt' : t₀ < b := lt_of_le_of_ne ht₀b fun h ↦ ht₀ (h.symm ▸ hbZ)
    have hEq := hconst_half t₀ b hlt' (fun t ht₀t htb hz ↦ not_le_of_gt htb (hbmin ⟨hz, ht₀t.le⟩))
      (fun t _ _ ↦ paDouble_mem_branch_of_sign)
    exact ht₀ (by simpa [zf, hEq] using hbZ)

/-- `PseudoArcDouble` is totally path-disconnected. -/
theorem paDouble_totallyPathDisconnected : TotallyPathDisconnectedSpace PseudoArcDouble := by
  refine ⟨fun u v ⟨p⟩ ↦ ?_⟩
  let zf : I → ℝ := fun t ↦ (p t).val.2
  have hzf : Continuous zf := continuous_snd.comp (continuous_subtypeVal.comp p.continuous)
  by_cases hall : ∀ t : I, zf t = 0
  · have hpt_of_z0 : ∀ w : PseudoArcDouble, w.val.2 = 0 →
        w.val = ((0, 0), 0) ∨ w.val = ((1, 0), 0) := fun w hw0 ↦ by
      rcases w.property with ⟨q, hq⟩ | ⟨q, hq⟩
      · have hwp : paWeight q = 0 := by simpa [paEmb0, hw0] using congrArg Prod.snd hq
        rcases (paWeight_eq_zero_iff q).1 hwp with rfl | rfl
        · left; simpa [paEmb0, paA, paWeight] using hq.symm
        · right; simpa [paEmb0, paB, paWeight] using hq.symm
      · have hwp : paWeight q = 0 := by
          have : -paWeight q = 0 := by simpa [paEmb1, hw0] using congrArg Prod.snd hq
          linarith
        rcases (paWeight_eq_zero_iff q).1 hwp with rfl | rfl
        · right; simpa [paEmb1, paA, paWeight] using hq.symm
        · left; simpa [paEmb1, paB, paWeight] using hq.symm
    have hrange : range (fun t : I ↦ (p t).val.1.1) ⊆ ({0, 1} : Set ℝ) := by
      rintro _ ⟨t, rfl⟩
      rcases hpt_of_z0 (p t) (hall t) with h | h <;> simp [h]
    have hconn : IsPreconnected (range (fun t : I ↦ (p t).val.1.1)) :=
      isPreconnected_range (continuous_fst.comp (continuous_fst.comp
        (continuous_subtypeVal.comp p.continuous)))
    have hx_eq : u.val.1.1 = v.val.1.1 := by
      by_contra hne
      have hu : u.val.1.1 ∈ range (fun t : I ↦ (p t).val.1.1) := ⟨0, by simp⟩
      have hv : v.val.1.1 ∈ range (fun t : I ↦ (p t).val.1.1) := ⟨1, by simp⟩
      have h12 : (1 / 2 : ℝ) ∈ range (fun t : I ↦ (p t).val.1.1) := by
        have hu' : u.val.1.1 = 0 ∨ u.val.1.1 = 1 := by simpa using hrange hu
        have hv' : v.val.1.1 = 0 ∨ v.val.1.1 = 1 := by simpa using hrange hv
        rcases hu' with hu0 | hu1 <;> rcases hv' with hv0 | hv1
        · exact (hne (hu0.trans hv0.symm)).elim
        · exact hconn.ordConnected.out hu hv ⟨by linarith, by linarith⟩
        · exact hconn.ordConnected.out hv hu ⟨by linarith, by linarith⟩
        · exact (hne (hu1.trans hv1.symm)).elim
      rcases hrange h12 with h | h <;> norm_num at h
    have hu0 : u.val.2 = 0 := by have := hall 0; simpa [zf] using this
    have hv0 : v.val.2 = 0 := by have := hall 1; simpa [zf] using this
    rcases hpt_of_z0 u hu0 with hu' | hu' <;>
      rcases hpt_of_z0 v hv0 with hv' | hv'
    · exact Subtype.ext (hu'.trans hv'.symm)
    · rw [hu', hv'] at hx_eq; norm_num at hx_eq
    · rw [hu', hv'] at hx_eq; norm_num at hx_eq
    · exact Subtype.ext (hu'.trans hv'.symm)
  · push Not at hall
    obtain ⟨t₀, ht₀⟩ := hall
    have hnz : ∀ t : I, zf t ≠ 0 := paDouble_no_zero_crossing p.toContinuousMap ht₀
    have hord := (isPreconnected_range hzf).ordConnected
    have hbr_all : (∀ t : I, (0 : I) ≤ t → t ≤ 1 → (p t).val ∈ range paEmb0) ∨
        (∀ t : I, (0 : I) ≤ t → t ≤ 1 → (p t).val ∈ range paEmb1) := by
      rcases lt_or_gt_of_ne (hnz 0) with hneg | hpos
      · refine Or.inr fun t _ _ ↦ paDouble_mem_branch_of_sign.2 ?_
        by_contra hge; push Not at hge
        obtain ⟨s, hs⟩ := hord.out ⟨0, rfl⟩ ⟨t, rfl⟩
          ⟨hneg.le, (lt_of_le_of_ne hge (hnz t).symm).le⟩
        exact hnz s hs
      · refine Or.inl fun t _ _ ↦ paDouble_mem_branch_of_sign.1 ?_
        by_contra hle; push Not at hle
        obtain ⟨s, hs⟩ := hord.out ⟨t, rfl⟩ ⟨0, rfl⟩
          ⟨(lt_of_le_of_ne hle (hnz t)).le, hpos.le⟩
        exact hnz s hs
    have hEq := paDouble_const_in_branch p.toContinuousMap 0 1 hbr_all 1 bot_le le_rfl
    simpa using hEq.symm

/-- `PseudoArcDouble` is not path-preconnected. -/
theorem paDouble_not_pathPreconnected : ¬PathPreconnectedSpace PseudoArcDouble := fun hp ↦ by
  have _ : TotallyPathDisconnectedSpace PseudoArcDouble := paDouble_totallyPathDisconnected
  let x₀ : PseudoArcDouble := ⟨paEmb0 paA, Or.inl ⟨paA, rfl⟩⟩
  let x₁ : PseudoArcDouble := ⟨paEmb0 paB, Or.inl ⟨paB, rfl⟩⟩
  have heq := TotallyPathDisconnectedSpace.eq_of_joined x₀ x₁ (hp.joined x₀ x₁)
  have h1 := congrArg (fun u : PseudoArcDouble ↦ u.val.1.1) heq
  norm_num [x₀, x₁, paEmb0, paA, paB] at h1

/-! ### 21. `PolNoIso`: Pol's compactum with shrinking intervals at a dense sequence (row 5379) -/

/-- `PolCompactum` is nonempty. -/
theorem polCompactum_nonempty : Nonempty PolCompactum :=
  ⟨polCompactum_hasIsolatedPoint.exists_isOpen_singleton.choose⟩

/-- A fixed countable dense sequence in `PolCompactum`. -/
def polDense : ℕ → PolCompactum :=
  have _ := polCompactum_nonempty
  (exists_dense_seq PolCompactum).choose

private theorem dense_range_polDense : Dense (range polDense) :=
  have _ := polCompactum_nonempty
  (exists_dense_seq PolCompactum).choose_spec

/-- Pol's compactum with a vertical interval `[0, 1 / (n + 1)]` attached at the `n`-th point of a
dense sequence, eliminating all isolated points while staying compact and weakly
infinite-dimensional. -/
abbrev PolNoIso : Type :=
  {p : PolCompactum × I // p.2 = 0 ∨ ∃ n : ℕ, p.1 = polDense n ∧ (p.2 : ℝ) ≤ 1 / (n + 1 : ℝ)}

private theorem isClosed_polNoIso :
    IsClosed {p : PolCompactum × I |
      p.2 = 0 ∨ ∃ n : ℕ, p.1 = polDense n ∧ (p.2 : ℝ) ≤ 1 / (n + 1 : ℝ)} := by
  rw [← closure_subset_iff_isClosed]
  intro p hp
  by_cases hp0 : p.2 = 0
  · exact Or.inl hp0
  · have hpos : 0 < (p.2 : ℝ) := lt_of_le_of_ne p.2.property.1 (fun h ↦ hp0 (Subtype.ext h.symm))
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hpos)
    let U : Set (PolCompactum × I) := {q | (p.2 : ℝ) / 2 < (q.2 : ℝ)}
    have hUo : IsOpen U :=
      isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)
    have hpU : p ∈ U := by change (p.2 : ℝ) / 2 < (p.2 : ℝ); linarith
    let F : Set (PolCompactum × I) :=
      ⋃ n ∈ Finset.range N, {q | q.1 = polDense n ∧ (q.2 : ℝ) ≤ 1 / (n + 1 : ℝ)}
    have hFcl : IsClosed F := isClosed_biUnion_finset fun n _ ↦
      (isClosed_eq continuous_fst continuous_const).inter
        (isClosed_le (continuous_subtypeVal.comp continuous_snd) continuous_const)
    have hpF : p ∈ F := by
      rw [← hFcl.closure_eq, _root_.mem_closure_iff]
      intro V hVo hpV
      obtain ⟨q, ⟨hqV, hqU⟩, hqS⟩ :=
        _root_.mem_closure_iff.1 hp (V ∩ U) (hVo.inter hUo) ⟨hpV, hpU⟩
      refine ⟨q, hqV, ?_⟩
      rcases hqS with hq0 | ⟨n, hqn, hqle⟩
      · have : (p.2 : ℝ) / 2 < 0 := by simpa [U, hq0] using hqU
        linarith
      · have hnN : n < N := by
          by_contra hge
          push Not at hge
          have h1 : 1 / (n + 1 : ℝ) ≤ 1 / (N + 1 : ℝ) :=
            one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hge 1)
          have h2 : (p.2 : ℝ) / 2 < (q.2 : ℝ) := hqU
          linarith
        exact mem_iUnion₂.2 ⟨n, Finset.mem_range.2 hnN, hqn, hqle⟩
    obtain ⟨n, _, hpn, hple⟩ := mem_iUnion₂.1 hpF
    exact Or.inr ⟨n, hpn, hple⟩

/-- `PolNoIso` is completely metrizable (compact and metrizable). -/
theorem polNoIso_completelyMetrizable : IsCompletelyMetrizableSpace PolNoIso := by
  have _ : IsCompletelyMetrizableSpace PolCompactum := polCompactum_completelyMetrizable
  exact isClosed_polNoIso.isCompletelyMetrizableSpace

/-- `PolNoIso` is separable. -/
theorem polNoIso_separable : SeparableSpace PolNoIso := by
  have _ : SeparableSpace PolCompactum := polCompactum_separable
  have _ : IsCompletelyMetrizableSpace PolCompactum := polCompactum_completelyMetrizable
  have _ : PolishSpace PolCompactum := inferInstance
  have _ : SecondCountableTopology PolCompactum := inferInstance
  have _ : SecondCountableTopology (PolCompactum × I) := inferInstance
  have _ : SecondCountableTopology PolNoIso :=
    Topology.IsEmbedding.subtypeVal.secondCountableTopology
  exact inferInstance

/-- `PolNoIso` is not countable-dimensional (it contains a closed copy of `PolCompactum`). -/
theorem polNoIso_not_countableDimensional : ¬CountableDimensionalSpace PolNoIso := fun _ ↦ by
  let f : PolCompactum → PolNoIso := fun x ↦ ⟨(x, 0), Or.inl rfl⟩
  have hf : Topology.IsEmbedding f := by
    have hcomp : Topology.IsEmbedding (Subtype.val ∘ f) :=
      (Function.LeftInverse.isClosedEmbedding
        (show LeftInverse Prod.fst (fun x : PolCompactum ↦ (x, (0 : I))) from fun _ ↦ rfl)
        continuous_fst (continuous_id.prodMk continuous_const)).isEmbedding
    exact Topology.IsEmbedding.of_comp (g := Subtype.val)
      ((continuous_id.prodMk continuous_const).subtype_mk _) continuous_subtypeVal hcomp
  exact polCompactum_not_countableDimensional (countableDimensionalSpace_of_isEmbedding hf)

/-- `PolNoIso` has no isolated points. -/
theorem polNoIso_not_hasIsolatedPoint : ¬HasIsolatedPoint PolNoIso := by
  rintro ⟨⟨x, hx⟩⟩
  obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hx
  have hxW : x.val ∈ W := by
    have : x ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ rfl
    exact this
  obtain ⟨U, V, hUo, hVo, hxU, hxV, hUV⟩ := isOpen_prod_iff.1 hWo x.val.1 x.val.2 hxW
  obtain ⟨ε, hε, hVball⟩ := Metric.isOpen_iff.1 hVo x.val.2 hxV
  rcases x.property with hx0 | ⟨n, hxn, hxle⟩
  · by_cases hmem : ∃ n : ℕ, x.val.1 = polDense n
    · obtain ⟨n, hn⟩ := hmem
      let δ : ℝ := min (ε / 2) (1 / (n + 1 : ℝ))
      have hδpos : 0 < δ := lt_min (half_pos hε) (by positivity)
      have hδle1 : δ ≤ 1 := (min_le_right _ _).trans
        (div_le_one_of_le₀ (by linarith : (1 : ℝ) ≤ n + 1) (by positivity))
      let y : PolNoIso :=
        ⟨(x.val.1, ⟨δ, hδpos.le, hδle1⟩), Or.inr ⟨n, hn, min_le_right _ _⟩⟩
      have hyW : y.val ∈ W := hUV ⟨hxU, hVball <| by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx0, Set.Icc.coe_zero, sub_zero,
          abs_of_pos hδpos]
        exact (min_le_left _ _).trans_lt (half_lt_self hε)⟩
      have hyx : y = x := by
        have : y ∈ ({x} : Set PolNoIso) := hWpre ▸ hyW
        exact this
      have := congrArg (fun u : PolNoIso ↦ (u.val.2 : ℝ)) hyx
      rw [hx0, Set.Icc.coe_zero] at this
      linarith
    · push Not at hmem
      obtain ⟨z, hzU, n, rfl⟩ := dense_range_polDense.inter_open_nonempty U hUo ⟨x.val.1, hxU⟩
      let y : PolNoIso := ⟨(polDense n, 0), Or.inl rfl⟩
      have hyW : y.val ∈ W := hUV ⟨hzU, by change (0 : I) ∈ V; rwa [← hx0]⟩
      have hyx : y = x := by
        have : y ∈ ({x} : Set PolNoIso) := hWpre ▸ hyW
        exact this
      exact hmem n (congrArg (fun u : PolNoIso ↦ u.val.1) hyx).symm
  · by_cases hx0 : (x.val.2 : ℝ) = 0
    · let δ : ℝ := min (ε / 2) (1 / (n + 1 : ℝ))
      have hδpos : 0 < δ := lt_min (half_pos hε) (by positivity)
      have hδle1 : δ ≤ 1 := (min_le_right _ _).trans
        (div_le_one_of_le₀ (by linarith : (1 : ℝ) ≤ n + 1) (by positivity))
      let y : PolNoIso :=
        ⟨(x.val.1, ⟨δ, hδpos.le, hδle1⟩), Or.inr ⟨n, hxn, min_le_right _ _⟩⟩
      have hyW : y.val ∈ W := hUV ⟨hxU, hVball <| by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx0, sub_zero, abs_of_pos hδpos]
        exact (min_le_left _ _).trans_lt (half_lt_self hε)⟩
      have hyx : y = x := by
        have : y ∈ ({x} : Set PolNoIso) := hWpre ▸ hyW
        exact this
      have := congrArg (fun u : PolNoIso ↦ (u.val.2 : ℝ)) hyx
      linarith
    · have hxpos : 0 < (x.val.2 : ℝ) := lt_of_le_of_ne x.val.2.property.1 (Ne.symm hx0)
      let δ : ℝ := min (ε / 2) ((x.val.2 : ℝ) / 2)
      have hδpos : 0 < δ := lt_min (half_pos hε) (half_pos hxpos)
      let y : PolNoIso :=
        ⟨(x.val.1, ⟨(x.val.2 : ℝ) - δ, by linarith [min_le_right (ε / 2) ((x.val.2 : ℝ) / 2)],
          by linarith [x.val.2.property.2]⟩), Or.inr ⟨n, hxn, by linarith⟩⟩
      have hyW : y.val ∈ W := hUV ⟨hxU, hVball <| by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        change |((x.val.2 : ℝ) - δ) - (x.val.2 : ℝ)| < ε
        have hsub : (x.val.2 : ℝ) - δ - (x.val.2 : ℝ) = -δ := by ring
        rw [hsub, abs_neg, abs_of_pos hδpos]
        exact (min_le_left _ _).trans_lt (half_lt_self hε)⟩
      have hyx : y = x := by
        have : y ∈ ({x} : Set PolNoIso) := hWpre ▸ hyW
        exact this
      have := congrArg (fun u : PolNoIso ↦ (u.val.2 : ℝ)) hyx
      change (x.val.2 : ℝ) - δ = (x.val.2 : ℝ) at this
      linarith

/-- `PolNoIso` is weakly infinite-dimensional (a countable union of closed weakly
infinite-dimensional subspaces: `PolCompactum × {0}` and the countably many vertical segments). -/
theorem polNoIso_weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace PolNoIso := by
  have _ : IsCompletelyMetrizableSpace PolNoIso := polNoIso_completelyMetrizable
  have _ : SeparableSpace PolNoIso := polNoIso_separable
  have _ : SecondCountableTopology PolNoIso := inferInstance
  let S : ℕ → Set PolNoIso := fun m ↦
    match m with
    | 0 => {x | x.val.2 = 0}
    | n + 1 => {x | x.val.1 = polDense n}
  refine weaklyInfiniteDimensional_of_countable_isClosed_union (F := S) (fun m ↦ ?_) ?_ fun m ↦ ?_
  · cases m with
    | zero => exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
    | succ n =>
      have _ : T2Space PolCompactum := have := polCompactum_completelyMetrizable; inferInstance
      exact isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    rcases x.property with hx0 | ⟨n, hxn, _⟩
    · exact ⟨0, hx0⟩
    · exact ⟨n + 1, hxn⟩
  · cases m with
    | zero =>
      let e : S 0 ≃ₜ PolCompactum :=
        { toFun := fun x ↦ x.val.val.1
          invFun := fun y ↦ ⟨⟨(y, 0), Or.inl rfl⟩, rfl⟩
          left_inv := fun x ↦ Subtype.ext (Subtype.ext (Prod.ext rfl x.property.symm))
          right_inv := fun _ ↦ rfl
          continuous_toFun := continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)
          continuous_invFun :=
            ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _ }
      have _ : WeaklyInfiniteDimensionalSpace PolCompactum :=
        polCompactum_weaklyInfiniteDimensional
      exact Homeomorph.weaklyInfiniteDimensionalSpace_of_homeomorph e.symm
    | succ n =>
      have hemb : Topology.IsEmbedding (fun x : S (n + 1) ↦ x.val.val.2) := by
        have hcomp : Topology.IsEmbedding (fun x : S (n + 1) ↦ x.val.val) :=
          Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
        have heq : (fun x : S (n + 1) ↦ x.val.val) =
            (fun t : I ↦ (polDense n, t)) ∘ (fun x : S (n + 1) ↦ x.val.val.2) := by
          funext x; exact Prod.ext x.property rfl
        have hind : Topology.IsInducing (fun x : S (n + 1) ↦ x.val.val.2) :=
          Topology.IsInducing.of_comp (continuous_snd.comp (continuous_subtypeVal.comp
            continuous_subtypeVal)) (continuous_const.prodMk continuous_id) (heq ▸ hcomp.isInducing)
        refine ⟨hind, fun x y hxy ↦ Subtype.ext (Subtype.ext (Prod.ext
          (x.property.trans y.property.symm) hxy))⟩
      have _ : CountableDimensionalSpace I :=
        have _ : DimAtMostOneSpace I := unitInterval_dimAtMostOne
        dimAtMostOne_secondCountable_regular_countableDimensional
      have _ : CountableDimensionalSpace (S (n + 1)) :=
        countableDimensionalSpace_of_isEmbedding hemb
      have _ : SecondCountableTopology (S (n + 1)) := inferInstance
      have _ : CompletelyNormalSpace (S (n + 1)) :=
        have _ : MetrizableSpace (S (n + 1)) := inferInstance
        inferInstance
      exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-! ### 22. `CompleteQBranchingTree` (`BranchingTree.Space`) (row 5360) -/

private theorem qTree_active_at_depth (x : BranchingTree.Space) (j : BranchingTree.Word)
    (hj : x.val j ≠ 0) (n : ℕ) (hn : n ≤ j.length) :
    ∃ w : BranchingTree.Word, w.length = n ∧ x.val w ≠ 0 := by
  induction j with
  | nil => exact ⟨[], Nat.le_antisymm (Nat.zero_le _) hn, hj⟩
  | cons k u ih =>
    by_cases he : (k :: u).length = n
    · exact ⟨_, he, hj⟩
    have hu : x.val u ≠ 0 :=
      (BranchingTree.parent_eq x hj).trans_ne
        (mul_pos (BranchingTree.scale_pos _) (BranchingTree.attach_pos _)).ne'
    exact ih hu (by simp at hn he; omega)

private theorem qTree_exists_child {x : BranchingTree.Space} {w : BranchingTree.Word}
    (hw : x.val w ≠ 0)
    (h : x ≠ BranchingTree.point w ⟨x.val w / BranchingTree.scale w,
      div_nonneg (BranchingTree.bounds x w).1 (BranchingTree.scale_pos _).le,
      (div_le_one (BranchingTree.scale_pos _)).2 (BranchingTree.bounds x w).2⟩) :
    ∃ k : BranchingTree.Label,
      x.val (k :: w) ≠ 0 ∧ BranchingTree.attach k = x.val w / BranchingTree.scale w := by
  have hact : ∃ j : BranchingTree.Word, w.length < j.length ∧ x.val j ≠ 0 := by
    by_contra! hn
    apply h; apply Subtype.ext; ext j
    by_cases hl : j.length ≤ w.length
    · exact BranchingTree.low_match x hw hl
    · exact (hn j (by omega)).trans
        (BranchingTree.edge_coord_zero _ (by omega) (by rintro rfl; simp at hl)).symm
  obtain ⟨j, hj, hxj⟩ := hact
  obtain ⟨v, hv, hxv⟩ := qTree_active_at_depth x j hxj (w.length + 1) hj
  cases v with
  | nil => simp at hv
  | cons k u =>
    have hl : u.length = w.length := by simpa using hv
    have heu : u = w := by
      by_contra hne
      have he := BranchingTree.low_match (j := u) x hw hl.le
      rw [BranchingTree.edge_coord_zero _ hl.ge hne, BranchingTree.parent_eq x hxv] at he
      exact (mul_pos (BranchingTree.scale_pos _) (BranchingTree.attach_pos _)).ne' he
    subst u
    refine ⟨k, hxv, ?_⟩
    rw [BranchingTree.parent_eq x hxv, mul_div_cancel_left₀ _ (BranchingTree.scale_pos _).ne']

/-- `CompleteQBranchingTree` has a countable dispersion set: removing the rational points along
every finite edge leaves a totally separated (hence totally disconnected) subspace. -/
theorem qTree_hasCountableDispersionSet :
    HasCountableDispersionSet OpenProblemFrontierSpaces.CompleteQBranchingTree := by
  let Q01 := {r : ℚ // (0 : ℚ) ≤ r ∧ r ≤ 1}
  let qPt (w : BranchingTree.Word) (q : Q01) : BranchingTree.Space :=
    BranchingTree.point w ⟨(q.val : ℝ), by exact_mod_cast q.property.1,
      by exact_mod_cast q.property.2⟩
  let D : Set BranchingTree.Space := ⋃ w : BranchingTree.Word, ⋃ q : Q01, {qPt w q}
  have hDc : D.Countable :=
    countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ countable_singleton _
  refine ⟨D, hDc, ?_⟩
  intro s hsD hsconn x hx y hy
  by_contra hne
  have hdiff : ∃ w : BranchingTree.Word, x.val w ≠ y.val w := by
    by_contra hall
    push Not at hall
    exact hne (Subtype.ext (lp.ext (funext hall)))
  obtain ⟨w, hwne⟩ := hdiff
  have hsep : ∀ (a b : BranchingTree.Space), a ∈ s → b ∈ s → a.val w < b.val w → False := by
    intro a b ha hb hlt
    have hspos : 0 < BranchingTree.scale w := BranchingTree.scale_pos w
    have hdiv : a.val w / BranchingTree.scale w < b.val w / BranchingTree.scale w :=
      div_lt_div_of_pos_right hlt hspos
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hdiv
    have hq0 : (0 : ℝ) < (q : ℝ) :=
      lt_of_le_of_lt (div_nonneg (BranchingTree.bounds a w).1 hspos.le) hq1
    have hq1_lt : (q : ℝ) < 1 :=
      lt_of_lt_of_le hq2 ((div_le_one hspos).2 (BranchingTree.bounds b w).2)
    have hqQ : (0 : ℚ) ≤ q ∧ q ≤ 1 := ⟨by exact_mod_cast hq0.le, by exact_mod_cast hq1_lt.le⟩
    let c : ℝ := BranchingTree.scale w * (q : ℝ)
    let U : Set BranchingTree.Space := {u | u.val w < c}
    let V : Set BranchingTree.Space :=
      {u | c < u.val w} ∪ ⋃ (k : BranchingTree.Label) (_ : BranchingTree.attach k = (q : ℝ)),
        {u | u.val (k :: w) ≠ 0}
    have hUo : IsOpen U :=
      isOpen_lt ((BranchingTree.coordinate_continuous w).comp continuous_subtypeVal)
        continuous_const
    have hVo : IsOpen V :=
      (isOpen_lt continuous_const ((BranchingTree.coordinate_continuous w).comp
        continuous_subtypeVal)).union
        (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
          isOpen_ne_fun ((BranchingTree.coordinate_continuous (k :: w)).comp
            continuous_subtypeVal) continuous_const)
    have hcov : s ⊆ U ∪ V := fun u hu ↦ by
      rcases lt_trichotomy (u.val w) c with h1 | h2 | h3
      · exact Or.inl h1
      · right; right
        have huw_ne : u.val w ≠ 0 := by rw [h2]; exact (mul_pos hspos hq0).ne'
        have hu_ne : u ≠ BranchingTree.point w ⟨u.val w / BranchingTree.scale w,
            div_nonneg (BranchingTree.bounds u w).1 hspos.le,
            (div_le_one hspos).2 (BranchingTree.bounds u w).2⟩ := by
          intro heq
          apply hsD hu
          refine mem_iUnion.2 ⟨w, mem_iUnion.2 ⟨⟨q, hqQ⟩, ?_⟩⟩
          rw [mem_singleton_iff, heq]
          congr 1; apply Subtype.ext
          change u.val w / BranchingTree.scale w = (q : ℝ)
          rw [h2, mul_div_cancel_left₀ _ hspos.ne']
        obtain ⟨k, hkw, hkatt⟩ := qTree_exists_child huw_ne hu_ne
        refine mem_iUnion.2 ⟨k, mem_iUnion.2 ⟨?_, hkw⟩⟩
        rw [hkatt, h2, mul_div_cancel_left₀ _ hspos.ne']
      · exact Or.inr (Or.inl h3)
    have haU : a ∈ s ∩ U := ⟨ha, (div_lt_iff₀' hspos).1 hq1⟩
    have hbV : b ∈ s ∩ V := ⟨hb, Or.inl ((lt_div_iff₀' hspos).1 hq2)⟩
    obtain ⟨u, _, huU, huV⟩ := hsconn U V hUo hVo hcov ⟨a, haU⟩ ⟨b, hbV⟩
    rcases huV with hgt | hbr
    · linarith [show u.val w < c from huU, show c < u.val w from hgt]
    · obtain ⟨k, hkq, hkw⟩ := by
        simpa only [mem_iUnion, exists_prop] using hbr
      have heq := BranchingTree.parent_eq u hkw
      rw [hkq] at heq
      linarith [show u.val w < c from huU]
  rcases lt_or_gt_of_ne hwne with hlt | hgt
  · exact hsep x y hx hy hlt
  · exact hsep y x hy hx hgt

/-- `CompleteQBranchingTree` is not punctiform (it contains the root edge `[0, 1]`). -/
theorem qTree_not_punctiform :
    ¬PunctiformSpace OpenProblemFrontierSpaces.CompleteQBranchingTree := fun hp ↦ by
  have hsub := hp.out (range (BranchingTree.point []))
    (isCompact_range (BranchingTree.continuous_point []))
    (isPreconnected_range (BranchingTree.continuous_point []))
  have heq := hsub ⟨0, rfl⟩ ⟨1, rfl⟩
  have hd := congrArg (fun z : BranchingTree.Space ↦ dist z (BranchingTree.point [] 1)) heq
  rw [dist_self] at hd
  have h1 : dist (BranchingTree.point [] 0) (BranchingTree.point [] 1) = 1 := by
    change dist (BranchingTree.edge [] 0) (BranchingTree.edge [] 1) = 1
    rw [BranchingTree.edge_dist, BranchingTree.scale]; norm_num
  linarith

/-! ### 23. `SigmaEuclid := Σ n : ℕ, (Fin (n + 1) → ℝ)` (rows 5377, 5396) -/

/-- The disjoint union `⨆ n : ℕ, ℝ^{n + 1}` of all positive-dimensional Euclidean spaces. -/
abbrev SigmaEuclid : Type := Σ n : ℕ, (Fin (n + 1) → ℝ)

/-- `SigmaEuclid` is completely metrizable. -/
theorem sigmaEuclid_completelyMetrizable : IsCompletelyMetrizableSpace SigmaEuclid := inferInstance

/-- `SigmaEuclid` is separable. -/
theorem sigmaEuclid_separable : SeparableSpace SigmaEuclid := inferInstance

/-- `SigmaEuclid` is countable dense homogeneous. -/
theorem sigmaEuclid_cdh : CountableDenseHomogeneousSpace SigmaEuclid := by
  have _ : ∀ n : ℕ, CountableDenseHomogeneousSpace (Fin (n + 1) → ℝ) :=
    fun n ↦ cdh_of_complete_normedSpace (Fin (n + 1) → ℝ)
  exact sigma_cdh

/-- `SigmaEuclid` is countable-dimensional. -/
theorem sigmaEuclid_countableDimensional : CountableDimensionalSpace SigmaEuclid := by
  have _ : EmbeddableInRealLine ℝ := ⟨id, Topology.IsEmbedding.id⟩
  have _ : DimAtMostOneSpace ℝ := embeddableInRealLine_dimAtMostOne
  have _ : CountableDimensionalSpace ℝ := dimAtMostOne_secondCountable_regular_countableDimensional
  refine countableDimensional_of_countable_union
    (S := fun n : ℕ ↦ range (Sigma.mk (β := fun k : ℕ ↦ (Fin (k + 1) → ℝ)) n)) ?_ fun n ↦ ?_
  · ext z
    rcases z with ⟨n, x⟩
    simp only [mem_iUnion, mem_univ, iff_true]
    exact ⟨n, x, rfl⟩
  · have _ : CountableDimensionalSpace (Fin (n + 1) → ℝ) := fin_countableDimensional (n + 1)
    have he : Topology.IsOpenEmbedding (Sigma.mk (β := fun k : ℕ ↦ (Fin (k + 1) → ℝ)) n) :=
      Topology.IsOpenEmbedding.sigmaMk
    exact Homeomorph.countableDimensionalSpace_of_homeomorph he.isEmbedding.toHomeomorph

/-- `SigmaEuclid` is weakly infinite-dimensional. -/
theorem sigmaEuclid_weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace SigmaEuclid := by
  have _ : CountableDimensionalSpace SigmaEuclid := sigmaEuclid_countableDimensional
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- `SigmaEuclid` is not finite-dimensional (the `n`-th component contains `[0, 1]^{n + 1}`). -/
theorem sigmaEuclid_not_finiteDimensional : ¬FiniteDimensionalSpace SigmaEuclid :=
  fun ⟨⟨n, hn⟩⟩ ↦ by
  let f : (Fin (n + 1) → I) → SigmaEuclid := fun x ↦ ⟨n, fun i ↦ (x i : ℝ)⟩
  have hf_cont : Continuous f :=
    continuous_sigmaMk.comp (continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i))
  have hf_inj : Injective f := fun x y h ↦ funext fun i ↦ by
    have h2 : (fun j : Fin (n + 1) ↦ (x j : ℝ)) = fun j ↦ (y j : ℝ) := eq_of_heq (Sigma.mk.inj h).2
    exact Subtype.ext (congrFun h2 i)
  exact not_coveringDimLe_fin_unitInterval n
    (coveringDimLe_of_isClosedEmbedding (hf_cont.isClosedEmbedding hf_inj) hn)

/-! ### 24. Finite powers of the pseudo-arc (rows 5357, 5359, 5418, 5434) -/

private theorem pa_intervalQuotient {ε : ℝ} (hε : 0 < ε) :
    ∃ f : C(PA, I), Function.Surjective f ∧ f paA = 0 ∧ f paB = 1 ∧
      ∀ x y, f x = f y → dist x y < ε := by
  obtain ⟨n, hn⟩ := PseudoArcConstruction.exists_metricCrooked hε
  let s := PseudoArcConstruction.stage n
  refine ⟨s.intervalMap, s.surjective_intervalMap, s.intervalMap_zero, s.intervalMap_one, ?_⟩
  intro x y hxy
  obtain ⟨i, hx, hy⟩ := s.intervalMap_fiber_link (iInter_subset _ n) hxy
  exact hn.hasMesh i _ hx _ hy

private theorem cube_upper_triangular_all_mem {n : ℕ}
    (W : Fin (n + 2) → Set (Fin (n + 1) → I))
    (hWo : ∀ k, IsOpen (W k))
    (hWcov : ∀ y, ∃ k, y ∈ W k)
    (hW_zero : ∀ (i : Fin (n + 1)) (y : Fin (n + 1) → I), y i = 0 → y ∉ W i.castSucc)
    (hW_one : ∀ (i : Fin (n + 1)) (k : Fin (n + 2)) (y : Fin (n + 1) → I),
      i.castSucc < k → y i = 1 → y ∉ W k) :
    ∃ y : Fin (n + 1) → I, ∀ k, y ∈ W k := by
  classical
  let d := n + 1
  have hW_compl_ne : ∀ k : Fin (d + 1), (W k)ᶜ.Nonempty := fun k ↦
    Fin.lastCases (motive := fun k ↦ (W k)ᶜ.Nonempty)
      ⟨fun _ ↦ 1, hW_one ⟨0, Nat.succ_pos n⟩ (Fin.last d) (fun _ ↦ 1) (Fin.castSucc_lt_last _) rfl⟩
      (fun i ↦ ⟨fun _ ↦ 0, hW_zero i (fun _ ↦ 0) rfl⟩) k
  let g : Fin (d + 1) → (Fin d → I) → ℝ := fun k y ↦ Metric.infDist y (W k)ᶜ
  have hg_cont : ∀ k, Continuous (g k) := fun k ↦ Metric.continuous_infDist_pt (W k)ᶜ
  have hg_pos_iff : ∀ k y, 0 < g k y ↔ y ∈ W k := fun k y ↦ by
    have := (hWo k).isClosed_compl.notMem_iff_infDist_pos (x := y) (hW_compl_ne k)
    simpa [g] using this.symm
  let Δ : Fin d → (Fin d → I) → ℝ := fun i y ↦
    (∑ k : Fin (d + 1), if i.castSucc < k then g k y else 0) - g i.castSucc y
  have hΔ_cont : ∀ i, Continuous (Δ i) := fun i ↦ by
    have hsum_cont : ∀ s : Finset (Fin (d + 1)),
        Continuous (fun y : Fin d → I ↦ ∑ k ∈ s, if i.castSucc < k then g k y else 0) := fun s ↦ by
      induction s using Finset.cons_induction with
      | empty => simpa using continuous_const
      | cons k s hks ih =>
        have heq : (fun y : Fin d → I ↦ ∑ j ∈ Finset.cons k s hks,
            if i.castSucc < j then g j y else 0) =
            fun y ↦ (if i.castSucc < k then g k y else 0) +
              ∑ j ∈ s, if i.castSucc < j then g j y else 0 := by
          funext y; exact Finset.sum_cons hks
        rw [heq]
        refine Continuous.add ?_ ih
        split_ifs
        · exact hg_cont k
        · exact continuous_const
    exact (hsum_cont Finset.univ).sub (hg_cont i.castSucc)
  let F : (Fin d → I) → (Fin d → I) :=
    fun y i ↦ projIcc (0 : ℝ) 1 zero_le_one ((y i : ℝ) + Δ i y)
  have hF_cont : Continuous F :=
    continuous_pi fun i ↦ continuous_projIcc.comp
      ((continuous_subtypeVal.comp (continuous_apply i)).add (hΔ_cont i))
  obtain ⟨y, hy⟩ := (fixedPointProperty_fin_unitInterval d).out F hF_cont
  have hΔ0 : ∀ i : Fin d, Δ i y = 0 := fun i ↦ by
    have hFi : (F y i : ℝ) = (y i : ℝ) := congrArg (fun z : Fin d → I ↦ (z i : ℝ)) hy
    by_cases h0 : y i = 0
    · have hgi0 : g i.castSucc y = 0 :=
        le_antisymm (not_lt.1 fun h ↦ hW_zero i y h0 ((hg_pos_iff _ _).1 h)) infDist_nonneg
      have hge : 0 ≤ Δ i y := by
        simp only [Δ, hgi0, sub_zero]
        exact Finset.sum_nonneg fun k _ ↦ by split_ifs <;> [exact infDist_nonneg; exact le_rfl]
      by_contra hne
      have hpos : 0 < Δ i y := lt_of_le_of_ne hge (Ne.symm hne)
      simp only [F, coe_projIcc, h0, Set.Icc.coe_zero, zero_add] at hFi
      have : 0 < max 0 (min 1 (Δ i y)) := lt_max_of_lt_right (lt_min zero_lt_one hpos)
      linarith
    · by_cases h1 : y i = 1
      · have hgk0 : ∀ k : Fin (d + 1), i.castSucc < k → g k y = 0 := fun k hik ↦
          le_antisymm (not_lt.1 fun h ↦ hW_one i k y hik h1 ((hg_pos_iff _ _).1 h)) infDist_nonneg
        have hle : Δ i y ≤ 0 := by
          have hsum0 : (∑ k : Fin (d + 1), if i.castSucc < k then g k y else 0) = 0 :=
            Finset.sum_eq_zero fun k _ ↦ by split_ifs with h <;> [exact hgk0 k h; rfl]
          simp only [Δ, hsum0, zero_sub]
          linarith [infDist_nonneg (x := y) (s := (W i.castSucc)ᶜ)]
        by_contra hne
        have hneg : Δ i y < 0 := lt_of_le_of_ne hle hne
        simp only [F, coe_projIcc, h1, Set.Icc.coe_one] at hFi
        have : max 0 (min 1 (1 + Δ i y)) < 1 :=
          max_lt zero_lt_one (min_lt_of_right_lt (by linarith))
        linarith
      · have hypos : 0 < (y i : ℝ) :=
          lt_of_le_of_ne (y i).property.1 (fun h ↦ h0 (Subtype.ext h.symm))
        have hylt1 : (y i : ℝ) < 1 := lt_of_le_of_ne (y i).property.2 (fun h ↦ h1 (Subtype.ext h))
        by_contra hne
        simp only [F, coe_projIcc] at hFi
        rcases lt_or_gt_of_ne hne with hneg | hpos
        · have : max 0 (min 1 ((y i : ℝ) + Δ i y)) < (y i : ℝ) :=
            max_lt hypos (min_lt_of_right_lt (by linarith))
          linarith
        · have : (y i : ℝ) < max 0 (min 1 ((y i : ℝ) + Δ i y)) :=
            lt_max_of_lt_right (lt_min hylt1 (by linarith))
          linarith
  have hlast_pos : 0 < g (Fin.last d) y := by
    by_contra hle
    have hl0 : g (Fin.last d) y = 0 := le_antisymm (not_lt.1 hle) infDist_nonneg
    have hall0 : ∀ m : ℕ, ∀ k : Fin (d + 1), d - k.val ≤ m → g k y = 0 := by
      intro m
      induction m with
      | zero =>
        intro k hk
        have hkeq : k = Fin.last d := Fin.ext (by have := k.isLt; simp only [Fin.val_last]; omega)
        rw [hkeq]; exact hl0
      | succ m ih =>
        intro k hk
        by_cases hlast : k = Fin.last d
        · rw [hlast]; exact hl0
        · have hklt : k.val < d := lt_of_le_of_ne (Nat.le_of_lt_succ k.isLt)
            (fun h ↦ hlast (Fin.ext h))
          let i : Fin d := ⟨k.val, hklt⟩
          have hki : i.castSucc = k := Fin.ext rfl
          have hsum := hΔ0 i
          dsimp only [Δ] at hsum
          have hs0 : (∑ j : Fin (d + 1), if i.castSucc < j then g j y else 0) = 0 :=
            Finset.sum_eq_zero fun j _ ↦ by
              split_ifs with hlt
              · exact ih j (by have : k.val < j.val := hki ▸ hlt; omega)
              · rfl
          rw [← hki]; linarith
    obtain ⟨k, hk⟩ := hWcov y
    have hpos := (hg_pos_iff k y).2 hk
    have := hall0 d k (Nat.sub_le d k.val)
    linarith
  refine ⟨y, fun k ↦ ?_⟩
  rw [← hg_pos_iff]
  refine Fin.lastCases hlast_pos (fun i ↦ ?_) k
  have hsum := hΔ0 i
  dsimp only [Δ] at hsum
  have hle : g (Fin.last d) y ≤ ∑ j : Fin (d + 1), if i.castSucc < j then g j y else 0 := by
    have hterm := Finset.single_le_sum (f := fun j : Fin (d + 1) ↦
        if i.castSucc < j then g j y else 0)
      (fun j _ ↦ by split_ifs <;> [exact infDist_nonneg; exact le_rfl])
      (Finset.mem_univ (Fin.last d))
    have hlt : i.castSucc < Fin.last d := Fin.castSucc_lt_last i
    simpa [hlt] using hterm
  linarith

/-- No `(n + 1)`-fold power of the pseudo-arc has covering dimension `≤ n`: pushing an order-`≤ d`
refinement of the boundary cover forward via an `ε`-map `P^d → I^d` yields an open cover of `I^d`
refining the Sperner cover with empty total intersection, contradicting Brouwer's fixed-point
theorem via an upper-triangular displacement field. -/
theorem not_coveringDimLe_fin_pa (n : ℕ) :
    ¬TopologyByExample.CoveringDimLe (Fin (n + 1) → PA) n := by
  classical
  intro hdim
  let d := n + 1
  have hab : paA ≠ paB := fun h ↦ by
    have := congrArg (fun p : PA ↦ p.val.1) h; norm_num [paA, paB] at this
  let U : Fin (d + 1) → Set (Fin d → PA) :=
    Fin.lastCases {x | ∀ j : Fin d, x j ≠ paB}
      (fun i ↦ {x | x i ≠ paA ∧ ∀ j : Fin d, j < i → x j ≠ paB})
  have hUo : ∀ k, IsOpen (U k) := fun k ↦ Fin.lastCases (by
    simp only [U, Fin.lastCases_last]
    have heq : {x : Fin d → PA | ∀ j : Fin d, x j ≠ paB} =
        ⋂ j : Fin d, {x : Fin d → PA | x j ≠ paB} := by ext x; simp
    rw [heq]
    exact isOpen_iInter_of_finite fun j ↦ isOpen_ne_fun (continuous_apply j) continuous_const)
    (fun i ↦ by
      simp only [U, Fin.lastCases_castSucc]
      have h1 : IsOpen {x : Fin d → PA | x i ≠ paA} :=
        isOpen_ne_fun (continuous_apply i) continuous_const
      have h2 : IsOpen {x : Fin d → PA | ∀ j : Fin d, j < i → x j ≠ paB} := by
        have heq : {x : Fin d → PA | ∀ j : Fin d, j < i → x j ≠ paB} =
            ⋂ j : {j : Fin d // j < i}, {x : Fin d → PA | x j.val ≠ paB} := by ext x; simp
        rw [heq]
        exact isOpen_iInter_of_finite fun j ↦
          isOpen_ne_fun (continuous_apply j.val) continuous_const
      exact h1.inter h2) k
  have hUcov : (⋃ k, U k) = univ := eq_univ_of_forall fun x ↦ by
    let bs : Finset (Fin d) := Finset.univ.filter fun j : Fin d ↦ x j = paB
    by_cases hne : bs.Nonempty
    · let i := bs.min' hne
      refine mem_iUnion.2 ⟨i.castSucc, ?_⟩
      simp only [U, Fin.lastCases_castSucc, mem_ofPred_eq]
      have hiB : x i = paB := (Finset.mem_filter.1 (Finset.min'_mem bs hne)).2
      refine ⟨hiB.symm ▸ hab.symm, fun j hji hjB ↦
        not_lt_of_ge (Finset.min'_le bs j (Finset.mem_filter.2 ⟨Finset.mem_univ j, hjB⟩)) hji⟩
    · refine mem_iUnion.2 ⟨Fin.last d, ?_⟩
      simp only [U, Fin.lastCases_last, mem_ofPred_eq]
      exact fun j hjB ↦ hne ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ j, hjB⟩⟩
  obtain ⟨V, hVo, hVU, hVcov, hVord⟩ := hdim (d + 1) U hUo hUcov
  obtain ⟨δ, hδpos, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hVo
    (fun x _ ↦ hVcov ▸ mem_univ x)
  obtain ⟨f, hf_surj, hfa, hfb, hsmall⟩ := pa_intervalQuotient hδpos
  let q : (Fin d → PA) → (Fin d → I) := fun x i ↦ f (x i)
  have hq_cont : Continuous q := continuous_pi fun i ↦ f.continuous.comp (continuous_apply i)
  have hq_surj : Surjective q := fun y ↦
    ⟨fun i ↦ (hf_surj (y i)).choose, funext fun i ↦ (hf_surj (y i)).choose_spec⟩
  let W : Fin (d + 1) → Set (Fin d → I) := fun k ↦ {y | ∀ x, q x = y → x ∈ V k}
  have hWo : ∀ k, IsOpen (W k) := fun k ↦ by
    have heq : W k = (q '' (V k)ᶜ)ᶜ := by
      ext y
      simp only [W, mem_ofPred_eq, mem_compl_iff, mem_image]
      constructor
      · rintro hy ⟨x, hxV, hxy⟩; exact hxV (hy x hxy)
      · intro hy x hxy; by_contra hxV; exact hy ⟨x, hxV, hxy⟩
    rw [heq]
    exact ((hVo k).isClosed_compl.isCompact.image hq_cont).isClosed.isOpen_compl
  have hWcov : ∀ y : Fin d → I, ∃ k, y ∈ W k := fun y ↦ by
    obtain ⟨x, rfl⟩ := hq_surj y
    obtain ⟨k, hk⟩ := hleb x (mem_univ x)
    exact ⟨k, fun z hz ↦ hk (Metric.mem_ball.2 ((dist_pi_lt_iff hδpos).2
      fun i ↦ hsmall _ _ (congrFun hz i)))⟩
  have hW_zero : ∀ (i : Fin d) (y : Fin d → I), y i = 0 → y ∉ W i.castSucc := fun i y hy0 hyW ↦ by
    obtain ⟨x, hx⟩ := hq_surj y
    let x' : Fin d → PA := Function.update x i paA
    have hqx' : q x' = y := funext fun j ↦ by
      by_cases h : j = i
      · subst h; simp [q, x', hfa, hy0]
      · simp [q, x', h, ← congrFun hx j]
    have hU := hVU i.castSucc (hyW x' hqx')
    simp only [U, Fin.lastCases_castSucc, x'] at hU
    exact hU.1 (by simp)
  have hW_one : ∀ (i : Fin d) (k : Fin (d + 1)) (y : Fin d → I),
      i.castSucc < k → y i = 1 → y ∉ W k := fun i k y hik hy1 hyW ↦ by
    obtain ⟨x, hx⟩ := hq_surj y
    let x' : Fin d → PA := Function.update x i paB
    have hqx' : q x' = y := funext fun j ↦ by
      by_cases h : j = i
      · subst h; simp [q, x', hfb, hy1]
      · simp [q, x', h, ← congrFun hx j]
    have hU := hVU k (hyW x' hqx')
    refine Fin.lastCases (fun hU' _ ↦ ?_) (fun j hU' hlt ↦ ?_) k hU hik
    · simp only [U, Fin.lastCases_last, x'] at hU'
      exact hU' i (by simp)
    · simp only [U, Fin.lastCases_castSucc, x'] at hU'
      exact hU'.2 i (Fin.castSucc_lt_castSucc_iff.1 hlt) (by simp)
  obtain ⟨y, hallW⟩ := cube_upper_triangular_all_mem W hWo hWcov hW_zero hW_one
  obtain ⟨x, rfl⟩ := hq_surj y
  have hxV : {k : Fin (d + 1) | x ∈ V k} = univ := eq_univ_of_forall fun k ↦ hallW k x rfl
  have hcard : {k : Fin (d + 1) | x ∈ V k}.ncard = d + 1 := by
    rw [hxV, Set.ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin]
  have hle := hVord x
  rw [hcard] at hle
  omega

/-- `PA × PA` does not have covering dimension at most `1`. -/
theorem paSq_not_dimAtMostOne : ¬DimAtMostOneSpace (PA × PA) := fun h ↦ by
  let e : (Fin 2 → PA) ≃ₜ (PA × PA) :=
    { toFun := fun f ↦ (f 0, f 1)
      invFun := fun p i ↦ Fin.cases p.1 (fun _ ↦ p.2) i
      left_inv := fun f ↦ funext fun i ↦ by fin_cases i <;> rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl
      continuous_toFun := (continuous_apply 0).prodMk (continuous_apply 1)
      continuous_invFun := continuous_pi fun i ↦ by
        fin_cases i
        · exact continuous_fst
        · exact continuous_snd }
  exact not_coveringDimLe_fin_pa 1 (coveringDimLe_of_isClosedEmbedding e.isClosedEmbedding h.out)

/-- `PA × PA` is totally path-disconnected. -/
theorem paSq_totallyPathDisconnected : TotallyPathDisconnectedSpace (PA × PA) := by
  have _ : TotallyPathDisconnectedSpace PA := PseudoArcConstruction.totallyPathDisconnectedSpace
  exact prod_totallyPathDisconnected

/-- `PA × PA` is countable-dimensional. -/
theorem paSq_countableDimensional : CountableDimensionalSpace (PA × PA) := by
  have _ : DimAtMostOneSpace PA := pseudoArc_dimAtMostOne
  have _ : CountableDimensionalSpace PA :=
    dimAtMostOne_secondCountable_regular_countableDimensional
  exact prod_countableDimensional

/-- `PA × PA` is weakly infinite-dimensional. -/
theorem paSq_weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace (PA × PA) := by
  have _ : CountableDimensionalSpace (PA × PA) := paSq_countableDimensional
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- `(PA × PA) ⊕ Bool` is not preconnected. -/
theorem paSqBool_not_preconnected : ¬PreconnectedSpace ((PA × PA) ⊕ Bool) := fun h ↦ by
  have hcl : IsClopen (range (Sum.inl : PA × PA → (PA × PA) ⊕ Bool)) := isClopen_range_inl
  rcases isClopen_iff.1 hcl with h0 | h1
  · exact Set.range_nonempty _ |>.ne_empty h0
  · have : Sum.inr false ∈ range (Sum.inl : PA × PA → (PA × PA) ⊕ Bool) := h1.symm ▸ trivial
    obtain ⟨_, hc⟩ := this
    exact Sum.inl_ne_inr hc

/-- `(PA × PA) ⊕ Bool` does not have covering dimension at most `1`. -/
theorem paSqBool_not_dimAtMostOne : ¬DimAtMostOneSpace ((PA × PA) ⊕ Bool) := fun _ ↦
  paSq_not_dimAtMostOne (dimAtMostOneSpace_of_isClosedEmbedding
    (Topology.IsClosedEmbedding.inl (X := PA × PA) (Y := Bool)))

/-- `(PA × PA) ⊕ Bool` is locally compact. -/
theorem paSqBool_locallyCompact : LocallyCompactSpace ((PA × PA) ⊕ Bool) := sum_locallyCompact

/-- `(PA × PA) ⊕ Bool` is totally path-disconnected. -/
theorem paSqBool_totallyPathDisconnected : TotallyPathDisconnectedSpace ((PA × PA) ⊕ Bool) := by
  have _ : TotallyPathDisconnectedSpace (PA × PA) := paSq_totallyPathDisconnected
  exact sum_totallyPathDisconnected

/-- The disjoint union `⨆ n : ℕ, P^{n + 1}` of all positive finite powers of the pseudo-arc. -/
abbrev SigmaPA : Type := Σ n : ℕ, (Fin (n + 1) → PA)

/-- `SigmaPA` is completely metrizable. -/
theorem sigmaPA_completelyMetrizable : IsCompletelyMetrizableSpace SigmaPA := inferInstance

/-- `SigmaPA` is separable. -/
theorem sigmaPA_separable : SeparableSpace SigmaPA := inferInstance

/-- `SigmaPA` is totally path-disconnected. -/
theorem sigmaPA_totallyPathDisconnected : TotallyPathDisconnectedSpace SigmaPA := by
  have _ : TotallyPathDisconnectedSpace PA := PseudoArcConstruction.totallyPathDisconnectedSpace
  have _ : ∀ n : ℕ, TotallyPathDisconnectedSpace (Fin (n + 1) → PA) := fun n ↦
    ⟨fun x y h ↦ funext fun i ↦
      TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map (continuous_apply i))⟩
  exact sigma_totallyPathDisconnected

/-- `SigmaPA` is weakly infinite-dimensional (countable-dimensional and Polish). -/
theorem sigmaPA_weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace SigmaPA := by
  have _ : DimAtMostOneSpace PA := pseudoArc_dimAtMostOne
  have _ : CountableDimensionalSpace PA :=
    dimAtMostOne_secondCountable_regular_countableDimensional
  have _ : CountableDimensionalSpace SigmaPA := by
    refine countableDimensional_of_countable_union
      (S := fun n : ℕ ↦ range (Sigma.mk (β := fun k : ℕ ↦ (Fin (k + 1) → PA)) n)) ?_ fun n ↦ ?_
    · ext z
      rcases z with ⟨n, x⟩
      simp only [mem_iUnion, mem_univ, iff_true]
      exact ⟨n, x, rfl⟩
    · have _ : CountableDimensionalSpace (Fin (n + 1) → PA) := fin_countableDimensional (n + 1)
      have he : Topology.IsOpenEmbedding (Sigma.mk (β := fun k : ℕ ↦ (Fin (k + 1) → PA)) n) :=
        Topology.IsOpenEmbedding.sigmaMk
      exact Homeomorph.countableDimensionalSpace_of_homeomorph he.isEmbedding.toHomeomorph
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- `SigmaPA` is not finite-dimensional (`not_coveringDimLe_fin_pa` on the `n`-th component). -/
theorem sigmaPA_not_finiteDimensional : ¬FiniteDimensionalSpace SigmaPA := fun ⟨⟨n, hn⟩⟩ ↦
  not_coveringDimLe_fin_pa n (coveringDimLe_of_isClosedEmbedding
    (continuous_sigmaMk.isClosedEmbedding sigma_mk_injective) hn)

/-! ### 25. `IrrationalCoordinatePlane`: `dim ≤ 1` and CDH (row 5390) -/

private theorem zeroDim_of_embedding_plane {X : Type*} [TopologicalSpace X]
    {f : X → ℝ × ℝ} {A B : Set ℝ} (hf : Topology.IsEmbedding f) (hA : Dense Aᶜ) (hB : Dense Bᶜ)
    (hsub : range f ⊆ A ×ˢ B) : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s (hs : IsClopen s) ↦ hs.isOpen)
    fun x U hxU hUo ↦ ?_
  obtain ⟨W, hWo, hWpre⟩ := hf.isInducing.isOpen_iff.1 hUo
  have hfxW : f x ∈ W := by
    have : x ∈ f ⁻¹' W := hWpre.symm ▸ hxU
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo (f x) hfxW
  obtain ⟨a₁, ha₁_int, ha₁_c⟩ := hA.inter_open_nonempty (Ioo ((f x).1 - ε) (f x).1) isOpen_Ioo
    ⟨(f x).1 - ε / 2, by linarith, by linarith⟩
  obtain ⟨b₁, hb₁_int, hb₁_c⟩ := hA.inter_open_nonempty (Ioo (f x).1 ((f x).1 + ε)) isOpen_Ioo
    ⟨(f x).1 + ε / 2, by linarith, by linarith⟩
  obtain ⟨a₂, ha₂_int, ha₂_c⟩ := hB.inter_open_nonempty (Ioo ((f x).2 - ε) (f x).2) isOpen_Ioo
    ⟨(f x).2 - ε / 2, by linarith, by linarith⟩
  obtain ⟨b₂, hb₂_int, hb₂_c⟩ := hB.inter_open_nonempty (Ioo (f x).2 ((f x).2 + ε)) isOpen_Ioo
    ⟨(f x).2 + ε / 2, by linarith, by linarith⟩
  refine ⟨f ⁻¹' (Ioo a₁ b₁ ×ˢ Ioo a₂ b₂), ⟨?_, (isOpen_Ioo.prod isOpen_Ioo).preimage hf.continuous⟩,
    ⟨⟨ha₁_int.2, hb₁_int.1⟩, ⟨ha₂_int.2, hb₂_int.1⟩⟩, ?_⟩
  · have heq : f ⁻¹' (Ioo a₁ b₁ ×ˢ Ioo a₂ b₂) = f ⁻¹' (Icc a₁ b₁ ×ˢ Icc a₂ b₂) := by
      ext z
      have hzAB : f z ∈ A ×ˢ B := hsub ⟨z, rfl⟩
      simp only [mem_preimage, mem_prod, mem_Ioo, mem_Icc]
      refine ⟨fun ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩ ↦ ⟨⟨h1.le, h2.le⟩, ⟨h3.le, h4.le⟩⟩,
        fun ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩ ↦ ⟨⟨lt_of_le_of_ne h1 fun h ↦ ha₁_c (h ▸ hzAB.1),
          lt_of_le_of_ne h2 fun h ↦ hb₁_c (h.symm ▸ hzAB.1)⟩,
          ⟨lt_of_le_of_ne h3 fun h ↦ ha₂_c (h ▸ hzAB.2),
          lt_of_le_of_ne h4 fun h ↦ hb₂_c (h.symm ▸ hzAB.2)⟩⟩⟩
    rw [heq]
    exact (isClosed_Icc.prod isClosed_Icc).preimage hf.continuous
  · intro z hz
    rw [← hWpre]
    apply hball
    rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, max_lt_iff, abs_lt, abs_lt]
    exact ⟨⟨by linarith [ha₁_int.1, hz.1.1], by linarith [hb₁_int.2, hz.1.2]⟩,
      ⟨by linarith [ha₂_int.1, hz.2.1], by linarith [hb₂_int.2, hz.2.2]⟩⟩

/-- `IrrationalCoordinatePlane` has covering dimension at most `1` (union of the zero-dimensional
set of doubly irrational points and the countable closed union of singly rational lines).
(Duplicates a helper lemma from pull request #358, same contributor.) -/
theorem irrPlane_dimAtMostOne : DimAtMostOneSpace IrrationalCoordinatePlane := by
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  have hQ : Dense Q := Rat.denseRange_cast
  let S₁ : Set IrrationalCoordinatePlane := {p | p.val.1 ∉ Q ∧ p.val.2 ∉ Q}
  let S₂ : Set IrrationalCoordinatePlane :=
    {p | (p.val.1 ∈ Q ∧ p.val.2 ∉ Q) ∨ (p.val.1 ∉ Q ∧ p.val.2 ∈ Q)}
  have _ : ZeroDimensionalSpace S₁ :=
    zeroDim_of_embedding_plane (A := Qᶜ) (B := Qᶜ)
      (Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal)
      (by simpa using hQ) (by simpa using hQ) (by rintro _ ⟨x, rfl⟩; exact x.property)
  let piece (n : ℕ) : Set S₂ :=
    if n % 2 = 0 then {p | p.val.val.1 = ((Denumerable.eqv ℚ).symm (n / 2) : ℝ)}
    else {p | p.val.val.2 = ((Denumerable.eqv ℚ).symm (n / 2) : ℝ)}
  have hpc : ∀ n, IsClosed (piece n) := fun n ↦ by
    dsimp only [piece]
    split_ifs
    · exact isClosed_eq (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))
        continuous_const
    · exact isClosed_eq (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
        continuous_const
  have hpcov : (⋃ n, piece n) = univ := eq_univ_of_forall fun p ↦ by
    rcases p.property with ⟨⟨q, hq⟩, _⟩ | ⟨_, ⟨q, hq⟩⟩
    · refine mem_iUnion.2 ⟨2 * Denumerable.eqv ℚ q, ?_⟩
      have h1 : 2 * Denumerable.eqv ℚ q % 2 = 0 := by omega
      have h2 : 2 * Denumerable.eqv ℚ q / 2 = Denumerable.eqv ℚ q := by omega
      simp only [piece, h1, h2, ite_true, mem_ofPred_eq]
      rw [Equiv.symm_apply_apply]; exact hq.symm
    · refine mem_iUnion.2 ⟨2 * Denumerable.eqv ℚ q + 1, ?_⟩
      have h1 : (2 * Denumerable.eqv ℚ q + 1) % 2 ≠ 0 := by omega
      have h2 : (2 * Denumerable.eqv ℚ q + 1) / 2 = Denumerable.eqv ℚ q := by omega
      simp only [piece, h1, h2, ite_false, mem_ofPred_eq]
      rw [Equiv.symm_apply_apply]; exact hq.symm
  have hpzd : ∀ n, ZeroDimensionalSpace (piece n) := fun n ↦ by
    let r : ℝ := ((Denumerable.eqv ℚ).symm (n / 2) : ℝ)
    have hrQ : r ∈ Q := ⟨_, rfl⟩
    have hemb : Topology.IsEmbedding (fun p : piece n ↦ p.val.val.val) :=
      Topology.IsEmbedding.subtypeVal.comp
        (Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal)
    by_cases hn : n % 2 = 0
    · refine zeroDim_of_embedding_plane (A := {r}) (B := Qᶜ) hemb
        (dense_compl_singleton r) (by simpa using hQ) ?_
      rintro _ ⟨p, rfl⟩
      have hp : p.val.val.val.1 = r := by
        simpa only [piece, hn, ite_true, mem_ofPred_eq] using p.property
      refine ⟨hp, ?_⟩
      rcases p.val.property with ⟨_, h⟩ | ⟨h, _⟩
      · exact h
      · exact absurd (hp ▸ hrQ) h
    · refine zeroDim_of_embedding_plane (A := Qᶜ) (B := {r}) hemb
        (by simpa using hQ) (dense_compl_singleton r) ?_
      rintro _ ⟨p, rfl⟩
      have hp : p.val.val.val.2 = r := by
        simpa only [piece, hn, ite_false, mem_ofPred_eq] using p.property
      refine ⟨?_, hp⟩
      rcases p.val.property with ⟨_, h⟩ | ⟨h, _⟩
      · exact absurd (hp ▸ hrQ) h
      · exact h
  have _ : ZeroDimensionalSpace S₂ :=
    zeroDimensionalSpace_of_countable_isClosed_union piece hpc hpcov hpzd
  refine dimAtMostOne_of_union_two_zeroDimensional S₁ S₂ ?_
  ext p
  simp only [S₁, S₂, mem_union, mem_ofPred_eq, mem_univ, iff_true]
  have hp := p.property
  have h1 : Irrational p.val.1 ↔ p.val.1 ∉ Q := Iff.rfl
  have h2 : Irrational p.val.2 ↔ p.val.2 ∉ Q := Iff.rfl
  rcases hp with h | h <;> by_cases hq1 : p.val.1 ∈ Q <;> by_cases hq2 : p.val.2 ∈ Q <;>
    simp_all

/-- `IrrationalCoordinatePlane` is countable dense homogeneous (by two-color back-and-forth on
`ℝ × ℝ` preserving `ℚ × ℚ` while mapping any countable dense set onto any other). -/
theorem irrPlane_cdh : CountableDenseHomogeneousSpace IrrationalCoordinatePlane := by
  refine ⟨fun D₁ D₂ hD₁c hD₁d hD₂c hD₂d ↦ ?_⟩
  let Q : Set (ℝ × ℝ) := range fun q : ℚ × ℚ ↦ ((q.1 : ℝ), (q.2 : ℝ))
  have hQc : Q.Countable := countable_range _
  have hQd : Dense Q := by
    have heq : Q = range ((↑) : ℚ → ℝ) ×ˢ range ((↑) : ℚ → ℝ) := by
      ext ⟨x, y⟩; simp [Q, Prod.ext_iff]
    rw [heq]
    exact Rat.denseRange_cast.prod Rat.denseRange_cast
  have hmem_compl : ∀ p : ℝ × ℝ, p ∈ irrationalCoordinateSet ↔ p ∉ Q := fun ⟨x, y⟩ ↦ by
    constructor
    · rintro (hx | hy) ⟨⟨q₁, q₂⟩, hq⟩
      · exact hx ⟨q₁, congrArg Prod.fst hq⟩
      · exact hy ⟨q₂, congrArg Prod.snd hq⟩
    · intro h
      by_cases hx : ∃ q₁ : ℚ, (q₁ : ℝ) = x
      · obtain ⟨q₁, rfl⟩ := hx
        exact Or.inr fun ⟨q₂, hq₂⟩ ↦ h ⟨(q₁, q₂), Prod.ext rfl hq₂⟩
      · exact Or.inl hx
  have hdense_amb : ∀ {D : Set IrrationalCoordinatePlane}, Dense D →
      Dense (Subtype.val '' D : Set (ℝ × ℝ)) := fun {D} hD ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨p, hpU⟩
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hUo p hpU
    obtain ⟨a, ha1, ha2⟩ := exists_irrational_btwn (show p.1 - r / 2 < p.1 + r / 2 by linarith)
    let p' : IrrationalCoordinatePlane := ⟨(a, p.2), Or.inl ha1⟩
    have hp'U : p' ∈ Subtype.val ⁻¹' U := hball <| by
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_self, abs_zero,
        max_lt_iff, abs_lt]
      exact ⟨⟨by linarith [ha2.1], by linarith [ha2.2]⟩, hr⟩
    obtain ⟨z, hzU, hzD⟩ := hD.inter_open_nonempty (Subtype.val ⁻¹' U)
      (hUo.preimage continuous_subtypeVal) ⟨p', hp'U⟩
    exact ⟨z.val, hzU, z, hzD, rfl⟩
  have hdisj : ∀ D : Set IrrationalCoordinatePlane, Disjoint (Subtype.val '' D) Q := fun D ↦
    Set.disjoint_left.2 fun _ ⟨z, _, hz⟩ hzQ ↦ (hmem_compl z.val).1 z.property (hz ▸ hzQ)
  obtain ⟨H, hHD, hHQ⟩ := twoColor_cdh_of_complete_normedSpace
    (hD₁c.image Subtype.val) (hdense_amb hD₁d) (hD₂c.image Subtype.val) (hdense_amb hD₂d)
    hQc hQd (hdisj D₁) (hdisj D₂)
  have hH_mem : ∀ p : ℝ × ℝ, p ∈ irrationalCoordinateSet → H p ∈ irrationalCoordinateSet :=
    fun p hp ↦ (hmem_compl (H p)).2 fun hq ↦ by
      rw [← hHQ] at hq
      obtain ⟨p', hp'Q, hp'eq⟩ := hq
      exact (hmem_compl p).1 hp (H.injective hp'eq ▸ hp'Q)
  have hHsymm_mem : ∀ p : ℝ × ℝ, p ∈ irrationalCoordinateSet → H.symm p ∈ irrationalCoordinateSet :=
    fun p hp ↦ (hmem_compl (H.symm p)).2 fun hq ↦
      (hmem_compl p).1 hp (hHQ ▸ ⟨H.symm p, hq, H.apply_symm_apply p⟩)
  let hSub : IrrationalCoordinatePlane ≃ₜ IrrationalCoordinatePlane :=
    { toFun := fun x ↦ ⟨H x.val, hH_mem x.val x.property⟩
      invFun := fun y ↦ ⟨H.symm y.val, hHsymm_mem y.val y.property⟩
      left_inv := fun x ↦ Subtype.ext (H.symm_apply_apply x.val)
      right_inv := fun y ↦ Subtype.ext (H.apply_symm_apply y.val)
      continuous_toFun := (H.continuous.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (H.symm.continuous.comp continuous_subtypeVal).subtype_mk _ }
  refine ⟨hSub, ?_⟩
  ext y
  constructor
  · rintro ⟨x, hxD₁, rfl⟩
    have : H x.val ∈ Subtype.val '' D₂ := hHD ▸ ⟨x.val, ⟨x, hxD₁, rfl⟩, rfl⟩
    obtain ⟨y', hy'D₂, hy'eq⟩ := this
    have heq' : y' = ⟨H x.val, hH_mem x.val x.property⟩ := Subtype.ext hy'eq
    change ⟨H x.val, hH_mem x.val x.property⟩ ∈ D₂
    rw [← heq']
    exact hy'D₂
  · intro hyD₂
    have : y.val ∈ H '' (Subtype.val '' D₁) := hHD.symm ▸ ⟨y, hyD₂, rfl⟩
    obtain ⟨p, ⟨x, hxD₁, rfl⟩, hpeq⟩ := this
    exact ⟨x, hxD₁, Subtype.ext hpeq⟩

end TopologyByExample.OpenProblems.Solutions.Sweep30F1Witnesses

end
end _Consolidated_002
