/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval
public import TopologyByExample.Theorems.BiconnectedBridgeTreeBasic
public import TopologyByExample.Theorems.HewittBaseCondensation
public import TopologyByExample.Theorems.HewittTPDCondensation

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
