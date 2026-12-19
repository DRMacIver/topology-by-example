/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact pieces with countably many exceptions

A compact family cofinal under finite unions gives a single-choice strategy
if neighbourhoods of a fixed compact set include all but countably many
pieces. The cross fan has such a family, but no countable cofinal subfamily.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace CoverGames

variable {X I : Type*} [TopologicalSpace X]

private def labels [DecidableEq I] (step : Finset I → Set (Set X) → ℕ → I)
    (U : ℕ → Set (Set X)) : ℕ → Finset I
  | 0 => ∅
  | n + 1 =>
    let F := labels step U n.unpair.1
    insert (step F (U n.unpair.1) n.unpair.2) F
termination_by n => n
decreasing_by exact Nat.lt_succ_of_le (Nat.unpair_left_le _)

omit [TopologicalSpace X] in
private theorem labels_eq [DecidableEq I] (step : Finset I → Set (Set X) → ℕ → I)
    (U V : ℕ → Set (Set X)) (n : ℕ) (he : ∀ i < n, U i = V i) :
    labels step U n = labels step V n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero => simp only [labels]
    | succ n =>
      have ht := Nat.lt_succ_of_le (Nat.unpair_left_le n)
      rw [labels, labels, ih _ ht (fun i hi ↦ he i (hi.trans ht)), he _ ht]

/-- The second player can cover compact targets one member at a time when finite unions
of compact pieces are cofinal and each neighbourhood of a fixed compact set contains
all but countably many pieces. -/
theorem strategicK_of_compactPieces [Nonempty I] {P : Set X} (hp : IsCompact P)
    (K : I → Set X) (hk : ∀ i, IsCompact (K i))
    (hcof : ∀ A : Set X, IsCompact A → ∃ T : Finset I, A ⊆ P ∪ ⋃ i ∈ T, K i)
    (hmiss : ∀ V : Set X, IsOpen V → P ⊆ V → {i | ¬ K i ⊆ V}.Countable) :
    Wins .compact .one .history X := by
  classical
  have pick (F : Finset I) (W : Set (Set X)) (hw : Legal .compact W) :
      ∃ V ∈ W, P ∪ ⋃ i ∈ F, K i ⊆ V :=
    hw.2.2.2 _ (hp.union (F.isCompact_biUnion fun i _ ↦ hk i))
  choose! f hf hsel using pick
  have enum (F : Finset I) (W : Set (Set X)) (hw : Legal .compact W) :
      ∃ e : ℕ → I, {i | ¬ K i ⊆ f F W} ⊆ range e :=
    countable_iff_exists_subset_range.mp (hmiss _ (hw.2.1 _ (hf F W hw))
      (subset_union_left.trans (hsel F W hw)))
  choose! step hs using enum
  refine ⟨fun U n ↦ {f (labels step U n) (U n)}, ?_, ?_⟩
  · intro U V n he
    dsimp only
    rw [labels_eq step U V n (fun i hi ↦ he i hi.le), he n le_rfl]
  intro U hu
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf _ _ (hu n)), _, rfl⟩, ?_⟩
  intro A ha
  obtain ⟨T, ht⟩ := hcof A ha
  let remaining (n : ℕ) := T \ labels step U n
  have hex : ∃ k, ∃ n, (remaining n).card = k := ⟨_, 0, rfl⟩
  obtain ⟨n, hn⟩ := Nat.find_spec hex
  have hmin (m : ℕ) : (remaining n).card ≤ (remaining m).card :=
    hn.le.trans (Nat.find_min' hex ⟨m, rfl⟩)
  refine ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, ht.trans (union_subset
    (subset_union_left.trans (hsel _ _ (hu n))) ?_)⟩
  refine iUnion₂_subset fun i hi ↦ ?_
  by_contra h
  have hout : i ∉ labels step U n :=
    fun hmem ↦ h ((subset_iUnion₂_of_subset i hmem Subset.rfl).trans
      (subset_union_right.trans (hsel _ _ (hu n))))
  obtain ⟨j, hj⟩ := hs _ _ (hu n) h
  let m := Nat.pair n j + 1
  have hm : labels step U m = insert i (labels step U n) := by
    dsimp only [m]
    rw [labels, Nat.unpair_pair]
    exact congrArg (fun a ↦ insert a (labels step U n)) hj
  have hlt : remaining m ⊂ remaining n := by
    simp only [remaining, hm]
    exact ⟨Finset.sdiff_subset_sdiff (Finset.Subset.refl _) (Finset.subset_insert _ _),
      fun he ↦ (Finset.mem_sdiff.mp (he (Finset.mem_sdiff.mpr ⟨hi, hout⟩))).2
        (Finset.mem_insert_self _ _)⟩
  exact (Finset.card_lt_card hlt).not_ge (hmin m)

end CoverGames

namespace CrossFan

private def piece : ℕ ⊕ (ℕ → ℕ) → Set CrossFan
  | .inl i => insert p (range (pt i))
  | .inr j => insert q (range (fun i ↦ pt i j))

private theorem piece_compact (a : ℕ ⊕ (ℕ → ℕ)) : IsCompact (piece a) := by
  cases a with
  | inl i =>
    have ht : Tendsto (pt i) cofinite (𝓝 p) := by
      intro U hu
      obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
      exact mem_of_superset ((isOpen_iff.mp ho).1 hp i) (preimage_mono hv)
    exact ht.isCompact_insert_range_of_cofinite
  | inr j =>
    have ht : Tendsto (fun i ↦ pt i j) cofinite (𝓝 q) := by
      intro U hu
      obtain ⟨V, hv, ho, hq⟩ := mem_nhds_iff.mp hu
      exact mem_of_superset ((isOpen_iff.mp ho).2 hq j) (preimage_mono hv)
    exact ht.isCompact_insert_range_of_cofinite

private theorem cofinal (A : Set CrossFan) (ha : IsCompact A) :
    ∃ F : Finset (ℕ ⊕ (ℕ → ℕ)), A ⊆ {p, q} ∪ ⋃ i ∈ F, piece i := by
  classical
  obtain ⟨R, C, hr, hc, h⟩ := exists_finite_cover ha.isCountablyCompact
  refine ⟨hr.toFinset.image Sum.inl ∪ hc.toFinset.image Sum.inr, ?_⟩
  intro x hx
  cases x with
  | p => exact Or.inl (by simp)
  | q => exact Or.inl (by simp)
  | pt i j =>
    right
    rcases h i j hx with hi | hj
    · exact mem_iUnion₂.mpr ⟨.inl i, Finset.mem_union_left _
        (Finset.mem_image_of_mem _ (hr.mem_toFinset.mpr hi)), Or.inr (mem_range_self j)⟩
    · exact mem_iUnion₂.mpr ⟨.inr j, Finset.mem_union_right _
        (Finset.mem_image_of_mem _ (hc.mem_toFinset.mpr hj)), Or.inr (mem_range_self i)⟩

/-- Only countably many pieces can be missed by a neighbourhood of both endpoints. -/
private theorem exceptions (V : Set CrossFan) (ho : IsOpen V) (hpq : {p, q} ⊆ V) :
    {a | ¬ piece a ⊆ V}.Countable := by
  have hr : (⋃ i, {j | pt i j ∉ V}).Countable :=
    countable_iUnion fun i ↦ ((isOpen_iff.mp ho).1 (hpq (by simp)) i).countable
  refine ((countable_range (Sum.inl : ℕ → ℕ ⊕ (ℕ → ℕ))).union
    (hr.image Sum.inr)).mono ?_
  rintro (i | j) h
  · exact Or.inl (mem_range_self _)
  · refine Or.inr (mem_image_of_mem _ ?_)
    by_contra he
    apply h
    rintro x (rfl | ⟨i, rfl⟩)
    · exact hpq (by simp)
    · exact by_contra fun hi ↦ he (mem_iUnion.mpr ⟨i, hi⟩)

/-- The cross fan satisfies strategic k-Rothberger selection. -/
theorem strategicKRothberger : CoverGames.Wins .compact .one .history CrossFan :=
  CoverGames.strategicK_of_compactPieces ((isCompact_singleton (x := q)).insert p)
    piece piece_compact cofinal exceptions

/-- A column outside the countably many finite lists defeats any proposed compact exhaustion. -/
theorem not_hemicompact : ¬ CompactTests.Hemicompact CrossFan := by
  rintro ⟨K, hk, hcof⟩
  choose R C hr hc h using fun n ↦ exists_finite_cover (hk n).isCountablyCompact
  choose j hj using fun n ↦ ((hc n).image (fun f ↦ f n)).exists_notMem
  obtain ⟨n, hn⟩ := hcof _ (piece_compact (.inr j))
  obtain ⟨i, hi⟩ := (hr n).exists_notMem
  have hm : pt i j ∈ K n := hn (Or.inr (mem_range_self i))
  exact hj n ⟨j, (h n i j hm).resolve_left hi, rfl⟩

end CrossFan

end TopologyByExample
