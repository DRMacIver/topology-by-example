/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerNeighbourhoods
public import TopologyByExample.Theorems.EscapeExpand
public import TopologyByExample.Theorems.FiniteClosedSpecialisations
public import TopologyByExample.Theorems.MetaLindelofPoints
import all TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.Theorems.StarFiniteGame
import TopologyByExample.Theorems.CoverPairs
import TopologyByExample.Theorems.SparseTwin047
import Mathlib.Tactic.TypeStar

/-!
# Finite dimension and open sets with compact closure

Suppose the closure of each nonempty open set contains an escaping sequence.
With countable tightness and countable π-character we can close a countable
family of open sets under refinements at the points of those sequences.
Eventual compact selections then give disjoint closed sets whose open
expansions always meet, contradicting finite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CoverGames.EventualCompactSelection

open SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- In a Lindelöf space a noncompact closed set contains a countable subset
which is not relatively compact. -/
private theorem witnesses [LindelofSpace X] {C : Set X} (hc : IsClosed C) (hn : ¬ IsCompact C) :
    ∃ D ⊆ C, D.Countable ∧ ¬ WayBelowOpen D univ := by
  have he : ¬ IsCountablyCompact C := fun h ↦ hn (hc.isLindelof.isCompact h)
  rw [isCountablyCompact_iff_seq_clusterPt] at he
  push Not at he
  obtain ⟨f, hf, hno⟩ := he
  refine ⟨range f ∩ C, inter_subset_right, (countable_range _).mono inter_subset_left, ?_⟩
  intro h
  obtain ⟨x, -, hx⟩ := h.exists_mapClusterPt (s := f)
    (hf.mono fun i hi ↦ ⟨mem_range_self i, hi⟩)
  exact hno x (hc.mem_of_mapClusterPt hx hf) hx

private theorem refinements [CountablePiCharacter X] [CountablyTightSpace X]
    {U D : Set X} (ho : IsOpen U) (hs : D ⊆ closure U) (hd : D.Countable) :
    ∃ B : Set (Set X), B.Countable ∧
      (∀ W ∈ B, IsOpen W ∧ W.Nonempty ∧ W ⊆ U) ∧
      ∀ y ∈ D, ∀ V : Set X, IsOpen V → y ∈ V → ∃ W ∈ B, W ⊆ U ∩ V := by
  choose! A ha hc hh using fun y hy ↦ CountablyTightSpace.out _ _ (hs (a := y) hy)
  choose P hp hcp using fun x : X ↦ CountablePiCharacter.out x
  let B := ⋃ y ∈ D, ⋃ x ∈ A y, {W ∈ P x | W ⊆ U}
  refine ⟨B, hd.biUnion fun y hy ↦ (hc y hy).biUnion fun x _ ↦
    (hcp x).mono (sep_subset _ _), ?_, ?_⟩
  · intro W hw
    obtain ⟨y, -, x, -, hw', hu⟩ := by
      simpa only [B, mem_iUnion, exists_prop, mem_ofPred_eq] using hw
    exact ⟨(hp x).1 _ hw' |>.1, (hp x).1 _ hw' |>.2, hu⟩
  intro y hy V hv hyV
  obtain ⟨x, hxV, hx⟩ := mem_closure_iff.mp (hh y hy) V hv hyV
  obtain ⟨W, hw, hw'⟩ := (hp x).2 _ (ho.inter hv) ⟨ha y hy hx, hxV⟩
  exact ⟨_, mem_biUnion hy (mem_biUnion hx ⟨hw, hw'.trans inter_subset_left⟩), hw'⟩

/-- Enumerate a countable family containing all the needed refinements. -/
private theorem family [LindelofSpace X] [CountablePiCharacter X] [CountablyTightSpace X]
    {O : Set X} (ho : IsOpen O) (hne : O.Nonempty)
    (hn : ∀ U : Set X, IsOpen U → U.Nonempty → U ⊆ O → ¬ IsCompact (closure U)) :
    ∃ (B D : ℕ → Set X), (∀ n, (B n).Nonempty ∧ ¬ WayBelowOpen (D n) univ) ∧
      ∀ n, ∀ y ∈ D n, ∀ V : Set X, IsOpen V → y ∈ V → ∃ m, B m ⊆ B n ∩ V := by
  let A := {U : Set X | IsOpen U ∧ U.Nonempty ∧ U ⊆ O}
  choose! D hs hd hw using fun U (hu : U ∈ A) ↦
    witnesses isClosed_closure (hn U hu.1 hu.2.1 hu.2.2)
  choose! P hc hp hr using fun U (hu : U ∈ A) ↦ refinements hu.1 (hs U hu) (hd U hu)
  let step (C : Set (Set X)) := ⋃ U ∈ C, P U
  let S (n : ℕ) := step^[n] {O}
  have hstep (n : ℕ) : S (n + 1) = step (S n) := Function.iterate_succ_apply' _ _ _
  have good (n : ℕ) : S n ⊆ A ∧ (S n).Countable := by
    induction n with
    | zero => exact ⟨singleton_subset_iff.mpr ⟨ho, hne, Subset.rfl⟩, countable_singleton _⟩
    | succ n ih =>
      rw [hstep]
      refine ⟨iUnion₂_subset fun U hu W hw' ↦ ?_, ih.2.biUnion fun U hu ↦ hc U (ih.1 hu)⟩
      obtain ⟨hW, he, hsub⟩ := hp U (ih.1 hu) W hw'
      exact ⟨hW, he, hsub.trans (ih.1 hu).2.2⟩
  obtain ⟨B, hB⟩ := (countable_iUnion fun n ↦ (good n).2).exists_eq_range
    ⟨O, mem_iUnion.mpr ⟨0, rfl⟩⟩
  have mem (i : ℕ) : B i ∈ ⋃ n, S n := hB.symm ▸ mem_range_self i
  have hA (i : ℕ) : B i ∈ A := (iUnion_subset fun n ↦ (good n).1) (mem i)
  refine ⟨B, D ∘ B, fun i ↦ ⟨(hA i).2.1, hw _ (hA i)⟩, ?_⟩
  intro n y hy V hv hyV
  obtain ⟨W, hw', hs'⟩ := hr _ (hA n) y hy V hv hyV
  obtain ⟨i, hi⟩ := mem_iUnion.mp (mem n)
  have hm : W ∈ range B := by
    rw [← hB]
    exact mem_iUnion.mpr ⟨i + 1, hstep i ▸ mem_biUnion hi hw'⟩
  obtain ⟨m, rfl⟩ := hm
  exact ⟨m, hs'⟩

/-- Repeat the requirements before making the selections. We can then thin the
result until even the point closures are pairwise disjoint. -/
private theorem separated (h : EventualCompactSelection X)
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (D : ℕ → Set X) (hn : ∀ n, ¬ WayBelowOpen (D n) univ) :
    ∃ f : ℕ → X, (∀ n, f n ∈ D n) ∧
      Pairwise (fun i j ↦ Disjoint (closure {f i}) (closure {f j})) ∧
      ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, K ⊆ (closure {f n})ᶜ := by
  obtain ⟨g, hg, he⟩ := h.escape (fun n ↦ D n.unpair.1) fun _ ↦ hn _
  have late (K : Set X) (hk : IsCompact K) :
      ∀ᶠ n in atTop, K ⊆ (closure {g n})ᶜ := by
    filter_upwards [he _ (IsCompact.saturation hk)] with n hng
    exact fun x hx hx' ↦ hng (mem_saturation_iff.mpr ⟨x, hx, hx'⟩)
  have step (n : ℕ) (a : Iio n → ℕ) :
      ∃ m ≥ n, m.unpair.1 = n ∧
        ∀ i, closure {g (a i)} ⊆ (closure {g m})ᶜ := by
    have hl := eventually_all.mpr (fun i ↦ late _ (hp (g (a i))))
    obtain ⟨k, hk⟩ := eventually_atTop.mp hl
    exact ⟨Nat.pair n k, Nat.left_le_pair _ _, by simp, hk _ (Nat.right_le_pair ..)⟩
  choose next hge hfst hdis using step
  let v : ℕ → ℕ := wellFounded_lt.fix fun i old ↦ next i (fun j ↦ old j j.property)
  have hv (n : ℕ) : v n = next n (fun j ↦ v j) := WellFounded.fix_eq _ _ _
  have hvge (n : ℕ) : n ≤ v n := (hv n).symm ▸ hge _ _
  have hvfst (n : ℕ) : (v n).unpair.1 = n := by rw [hv]; exact hfst _ _
  have hd {i j : ℕ} (hij : i < j) : Disjoint (closure {g (v i)}) (closure {g (v j)}) := by
    rw [hv j]
    exact disjoint_left.mpr fun _ hx ↦ hdis j (fun m ↦ v m) ⟨i, hij⟩ hx
  refine ⟨g ∘ v, fun n ↦ by simpa [hvfst] using hg (v n), ?_, fun K hk ↦ ?_⟩
  · intro i j hij
    exact hij.lt_or_gt.elim hd fun hj ↦ (hd hj).symm
  obtain ⟨m, hm⟩ := eventually_atTop.mp (late K hk)
  exact eventually_atTop.mpr ⟨m, fun i hi ↦ hm _ (hi.trans (hvge i))⟩

/-- Prescribe one point of each colour for each member of the countable family. -/
private theorem expansions (h : EventualCompactSelection X)
    (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    {d : ℕ} (hd : CoveringDimLe X d)
    (D : ℕ → Set X) (hn : ∀ n, ¬ WayBelowOpen (D n) univ) :
    ∃ U : Fin (d + 2) → Set X, (∀ i, IsOpen (U i)) ∧
      (∀ i n, ∃ y ∈ D n, y ∈ U i) ∧ ∀ x, ¬ ∀ i, x ∈ U i := by
  obtain ⟨f, hf, hdis, he⟩ := h.separated hp (fun n ↦ D n.unpair.1) fun _ ↦ hn _
  let F (i : Fin (d + 2)) := ⋃ n, closure ({f (Nat.pair n i.val)} : Set X)
  have hc (i) : IsClosed (F i) := by
    apply closed_union_of_finite_trace ht _ (fun _ ↦ isClosed_closure)
    intro K hk
    obtain ⟨m, hm⟩ := eventually_atTop.mp (he K hk)
    exact eventually_atTop.mpr ⟨m, fun j hj ↦ hm _ (hj.trans (Nat.left_le_pair ..))⟩
  have hpw : Pairwise (fun i j ↦ Disjoint (F i) (F j)) := by
    intro i j hij
    refine disjoint_left.mpr fun x hx hx' ↦ ?_
    obtain ⟨n, hn'⟩ := mem_iUnion.mp hx
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hx'
    exact disjoint_left.mp (hdis (fun e ↦ hij (Fin.ext (Nat.pair_eq_pair.mp e).2))) hn' hm'
  obtain ⟨U, ho, hs, hu⟩ := Escape.expand hd F hc hpw
  refine ⟨U, ho, fun i n ↦ ⟨f (Nat.pair n i.val), ?_, hs i ?_⟩, hu⟩
  · simpa using hf (Nat.pair n i.val)
  · exact mem_iUnion.mpr ⟨n, subset_closure rfl⟩

private theorem compact_point [CountablyMetacompactSpace X]
    (h : Wins .compact .one .sequence X) (x : X) : IsCompact (closure ({x} : Set X)) := by
  have : LindelofSpace X := menger_lindelof h.finite.point_finite
  exact isClosed_closure.isLindelof.isCompact
    (isCountablyCompact_closure_singleton_of_countablyMetacompact x)

private theorem compact_of_d [FiniteDimensionalSpace X] (hd : VanDouwenDSpace X) (x : X) :
    IsCompact (closure ({x} : Set X)) := by
  obtain ⟨d, hdim⟩ := FiniteDimensionalSpace.out (X := X)
  exact TailDimension.compact_singleton_of_closed_specializations hdim
    (ForbiddenTriples.closed_specialization X hd) x

variable [CountablePiCharacter X] [CountablyTightSpace X] [FiniteDimensionalSpace X]

/-- Under eventual compact selections, finite dimension and compact point closures
force every nonempty open set to contain a nonempty open set with compact closure. -/
theorem compact_region (h : EventualCompactSelection X)
    (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    {O : Set X} (ho : IsOpen O) (hne : O.Nonempty) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ U ⊆ O ∧ IsCompact (closure U) := by
  have : LindelofSpace X := menger_lindelof h.kMenger.point_finite
  by_contra! hn
  obtain ⟨B, D, hb, hr⟩ := family ho hne hn
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  obtain ⟨U, hu, hmeet, hu'⟩ := h.expansions ht hp hd D fun n ↦ (hb n).2
  have step (s : Finset (Fin (d + 2))) : ∃ n, ∀ i ∈ s, B n ⊆ U i := by
    induction s using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | @insert i s _ ih =>
      obtain ⟨n, hs⟩ := ih
      obtain ⟨y, hy, hy'⟩ := hmeet i n
      obtain ⟨m, hm⟩ := hr n y hy _ (hu i) hy'
      refine ⟨m, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hjs
      · exact hm.trans inter_subset_right
      · exact hm.trans (inter_subset_left.trans (hs _ hjs))
  obtain ⟨n, hn⟩ := step Finset.univ
  obtain ⟨x, hx⟩ := (hb n).1
  exact hu' x fun i ↦ hn i (Finset.mem_univ _) hx

private theorem finite_dimensional (ht : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) (hne : ¬ IsEmpty X)
    (h : Wins .compact .one .sequence X) (hm : MillerPrinciples) :
    ¬ NowhereLocallyCompactSpace X := by
  have : Nonempty X := not_isEmpty_iff.mp hne
  obtain ⟨U, ho, hu, -, hc⟩ := (of_miller hm h).compact_region ht hp isOpen_univ univ_nonempty
  exact fun hn ↦ (hu.mono (interior_maximal subset_closure ho)).ne_empty (hn.out _ hc)

/-- A compact neighbourhood in the compactly coherent R₀ case. -/
theorem somewhere_kOne_r0 [CompactlyCoherentSpace X] [R0Space X] (hne : ¬ IsEmpty X)
    (h : Wins .compact .one .sequence X) (hm : MillerPrinciples) :
    ¬ NowhereLocallyCompactSpace X :=
  finite_dimensional (.inl inferInstance) (fun _ ↦ isCompact_closure_singleton) hne h hm

/-- A compact neighbourhood in the pseudoradial R₀ case. -/
theorem somewhere_pseudo_r0 [RadialMore.Pseudo X] [R0Space X] (hne : ¬ IsEmpty X)
    (h : Wins .compact .one .sequence X) (hm : MillerPrinciples) :
    ¬ NowhereLocallyCompactSpace X :=
  finite_dimensional (.inr inferInstance) (fun _ ↦ isCompact_closure_singleton) hne h hm

/-- A compact neighbourhood in the compactly coherent countably metacompact case. -/
theorem somewhere_kOne_meta [CompactlyCoherentSpace X] [CountablyMetacompactSpace X]
    (hne : ¬ IsEmpty X) (h : Wins .compact .one .sequence X) (hm : MillerPrinciples) :
    ¬ NowhereLocallyCompactSpace X :=
  finite_dimensional (.inl inferInstance) (compact_point h) hne h hm

/-- A compact neighbourhood in the pseudoradial countably metacompact case. -/
theorem somewhere_pseudo_meta [RadialMore.Pseudo X] [CountablyMetacompactSpace X]
    (hne : ¬ IsEmpty X) (h : Wins .compact .one .sequence X) (hm : MillerPrinciples) :
    ¬ NowhereLocallyCompactSpace X :=
  finite_dimensional (.inr inferInstance) (compact_point h) hne h hm

/-- A compact neighbourhood for compactly coherent D-spaces. -/
theorem somewhere_kOne_dSpace [CompactlyCoherentSpace X] (hd : VanDouwenDSpace X)
    (hne : ¬ IsEmpty X) (h : Wins .compact .one .sequence X) (hm : MillerPrinciples) :
    ¬ NowhereLocallyCompactSpace X :=
  finite_dimensional (.inl inferInstance) (compact_of_d hd) hne h hm

/-- A compact neighbourhood for pseudoradial D-spaces. -/
theorem somewhere_pseudo_dSpace [RadialMore.Pseudo X] (hd : VanDouwenDSpace X)
    (hne : ¬ IsEmpty X) (h : Wins .compact .one .sequence X) (hm : MillerPrinciples) :
    ¬ NowhereLocallyCompactSpace X :=
  finite_dimensional (.inr inferInstance) (compact_of_d hd) hne h hm

end TopologyByExample.CoverGames.EventualCompactSelection
