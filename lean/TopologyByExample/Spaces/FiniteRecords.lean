/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.BasisMultiplicity
public import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Dedup
import Mathlib.Data.Set.Finite.List

/-!
# Superconnected space of finite records

Each point specifies finitely many required and allowed points of lower
rank. A common limit of finitely many basic open sets can allow all
their required points without requiring any of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FiniteRecords

/-- Independent labels ensure large discrete levels. -/
abbrev Label := Set (Set ℝ)

/-- The two lists record required points and additional allowed points. -/
inductive Point
  /-- A rank, a label and two finite lists. Only entries of strictly lower rank matter. -/
  | node (n : ℕ) (i : Label) (required extra : List Point)

open Point

/-- Numerical rank of a point. -/
def rank : Point → ℕ
  | node n _ _ _ => n

/-- The free label. -/
def label : Point → Label
  | node _ i _ _ => i

/-- Every point requires itself and the lower points of its first list. -/
def required : Point → Set Point
  | node n i R S => insert (node n i R S) {y | y ∈ R ∧ rank y < n}

/-- The second list gives additional allowed lower points. -/
def allowed : Point → Set Point
  | node n i R S => required (node n i R S) ∪ {y | y ∈ S ∧ rank y < n}

theorem self_required (x : Point) : x ∈ required x := by cases x; exact .inl rfl

theorem required_allowed (x : Point) : required x ⊆ allowed x := by cases x; exact subset_union_left

theorem required_finite (x : Point) : (required x).Finite := by
  cases x with
  | node n i R S =>
    have h : {y | y ∈ R ∧ rank y < n}.Finite := (List.finite_toSet R).subset fun _ hy ↦ hy.1
    exact h.insert _

theorem allowed_finite (x : Point) : (allowed x).Finite := by
  cases x with
  | node n i R S => exact (required_finite _).union ((List.finite_toSet S).subset fun _ hy ↦ hy.1)

theorem rank_lt {x y : Point} (h : y ∈ allowed x) (he : y ≠ x) : rank y < rank x := by
  cases x
  rcases h with (h | h) | h
  · exact (he h).elim
  · exact h.2
  exact h.2

/-- A basic neighbourhood keeps the required points and limits low-rank permissions. -/
def basic (x : Point) (n : ℕ) : Set Point :=
  {y | required x ⊆ required y ∧ ∀ z ∈ allowed y, rank z ≤ n → z ∈ allowed x}

theorem self_basic (x : Point) (n : ℕ) : x ∈ basic x n := ⟨subset_rfl, fun _ h _ ↦ h⟩

theorem basic_anti (x : Point) : Antitone (basic x) :=
  fun _ _ h _ hy ↦ ⟨hy.1, fun _ hz he ↦ hy.2 _ hz (he.trans h)⟩

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ n, basic x n ⊆ U
  isOpen_univ x _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨a, ha⟩ := hu x hx.1
    obtain ⟨b, hb⟩ := hv x hx.2
    exact ⟨max a b, subset_inter ((basic_anti x (le_max_left _ _)).trans ha)
      ((basic_anti x (le_max_right _ _)).trans hb)⟩
  isOpen_sUnion S hs := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨n, hn⟩ := hs U hu x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem basic_open (x : Point) (n : ℕ) : IsOpen (basic x n) :=
  fun _ hy ↦ ⟨n, fun _ hz ↦
    ⟨hy.1.trans hz.1, fun z hm hr ↦ hy.2 z (hz.2 z hm hr) hr⟩⟩

theorem basic_nhds (x : Point) (n : ℕ) : basic x n ∈ 𝓝 x :=
  (basic_open x n).mem_nhds (self_basic x n)

theorem allowed_of_inter {x y : Point} {n m : ℕ}
    (h : (basic x n ∩ basic y m).Nonempty) (hr : rank x ≤ m) : x ∈ allowed y := by
  obtain ⟨z, hz, hz'⟩ := h
  exact hz'.2 _ (required_allowed z (hz.1 (self_required x))) hr

theorem equal_of_inter {x y : Point} {n : ℕ} (hx : rank x ≤ n) (hy : rank y ≤ n)
    (h : (basic x n ∩ basic y n).Nonempty) : x = y := by
  by_contra he
  exact (rank_lt (allowed_of_inter h hx) he).not_ge
    (rank_lt (allowed_of_inter (by rwa [inter_comm]) hy) (Ne.symm he)).le

theorem equal_of_basic {x y : Point} {n : ℕ} (h : y ∈ basic x n) (hr : rank y ≤ n) :
    y = x := by
  by_contra he
  exact (rank_lt (h.2 y (required_allowed _ (self_required y)) hr) he).not_ge
    (rank_lt (required_allowed _ (h.1 (self_required x))) (Ne.symm he)).le

instance : Nontrivial Point := ⟨node 0 ∅ [] [], node 1 ∅ [] [], by simp⟩

instance : T2Space Point where
  t2 x y h := by
    let n := max (rank x) (rank y)
    exact ⟨_, _, basic_open x n, basic_open y n, self_basic _ _, self_basic _ _,
      disjoint_left.mpr fun z hz hz' ↦ h (equal_of_inter (le_max_left _ _)
        (le_max_right _ _) ⟨z, hz, hz'⟩)⟩

private def layer (n : ℕ) := (fun x ↦ basic x n) '' {x | rank x ≤ n}

private theorem basis : IsTopologicalBasis (⋃ n, layer n) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro U hu
    obtain ⟨n, x, _, rfl⟩ := mem_iUnion.mp hu
    exact basic_open _ _
  intro x U hx hu
  obtain ⟨n, hn⟩ := hu x hx
  exact ⟨_, mem_iUnion.mpr ⟨max n (rank x), x, le_max_right n (rank x), rfl⟩,
    self_basic _ _, (basic_anti _ (le_max_left _ _)).trans hn⟩

/-- Each layer is pairwise disjoint. -/
theorem sigmaDisjoint : HasSigmaDisjointBase Point := by
  refine ⟨layer, fun n ↦ ?_, basis⟩
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ h
  refine disjoint_left.mpr fun z hz hz' ↦ ?_
  exact h (congrArg (fun t ↦ basic t n) (equal_of_inter hx hy ⟨z, hz, hz'⟩))

instance : SigmaLocallyFiniteBase Point where
  exists_basis := by
    refine ⟨layer, basis, fun n x ↦ ⟨_, basic_nhds x n, ?_⟩⟩
    apply Set.Finite.of_finite_image _ Subtype.val_injective.injOn
    apply ((allowed_finite x).image (fun y ↦ basic y n)).subset
    rintro _ ⟨⟨_, y, hy, rfl⟩, h, rfl⟩
    exact ⟨y, allowed_of_inter h hy, rfl⟩

/-- Prescribe both finite sets of lower points at a common higher rank, with arbitrary label. -/
theorem realize {R S : Set Point} (h : R ⊆ S) (hs : S.Finite) (n : ℕ) :
    ∃ k > n, ∀ i : Label, ∃ x : Point, rank x = k ∧ label x = i ∧
      required x = insert x R ∧ allowed x = insert x S := by
  classical
  obtain ⟨a, ha⟩ := (hs.image rank).bddAbove
  let k := max n a + 1
  have hl : ∀ y ∈ S, rank y < k := fun y hy ↦ Nat.lt_succ_of_le
    ((ha (mem_image_of_mem rank hy)).trans (le_max_right _ _))
  refine ⟨k, Nat.lt_succ_of_le (le_max_left _ _), fun i ↦ ?_⟩
  let x := node k i (hs.subset h).toFinset.toList hs.toFinset.toList
  have hr : required x = insert x R := by
    ext y
    simp only [x, required, mem_insert_iff, mem_ofPred_eq, Finset.mem_toList,
      Set.Finite.mem_toFinset]
    exact or_congr_right (and_iff_left_of_imp fun hy ↦ hl y (h hy))
  refine ⟨x, rfl, rfl, hr, ?_⟩
  change required x ∪ {y | y ∈ hs.toFinset.toList ∧ rank y < k} = insert x S
  rw [hr]
  ext y
  simp only [mem_union, mem_insert_iff, mem_ofPred_eq, Finset.mem_toList, Set.Finite.mem_toFinset]
  exact ⟨fun hy ↦ hy.elim (fun hz ↦ hz.imp_right (fun hr ↦ h hr)) (fun hz ↦ Or.inr hz.1),
    fun hy ↦ hy.elim (fun he ↦ Or.inl (Or.inl he)) fun hz ↦ Or.inr ⟨hz, hl _ hz⟩⟩

private theorem common_limit {x w : Point} {n : ℕ} (hr : n < rank w)
    (hw : required w = {w}) (hs : required x ⊆ allowed w) : w ∈ closure (basic x n) := by
  refine mem_closure_iff.mpr fun V hv hm ↦ ?_
  obtain ⟨m, hsub⟩ := hv w hm
  obtain ⟨_, hk, h⟩ := realize subset_rfl ((required_finite x).insert w) (max n m)
  obtain ⟨z, hz, _, h₁, h₂⟩ := h ∅
  rw [← hz] at hk
  refine ⟨z, hsub ⟨?_, ?_⟩, ?_, ?_⟩
  · rw [hw, h₁]
    exact singleton_subset_iff.mpr (.inr (.inl rfl))
  · intro y hy hle
    rw [h₂] at hy
    rcases hy with rfl | rfl | hy
    · exact ((le_max_right _ _).trans_lt hk).not_ge hle |>.elim
    · exact required_allowed _ (self_required _)
    exact hs hy
  · rw [h₁]
    exact (subset_insert _ _).trans (subset_insert _ _)
  intro y hy hle
  rw [h₂] at hy
  rcases hy with rfl | rfl | hy
  · exact ((le_max_left _ _).trans_lt hk).not_ge hle |>.elim
  · exact (hr.not_ge hle).elim
  exact required_allowed _ hy

instance : SuperconnectedSpace Point where
  meet S hf _ ho := by
    classical
    choose! x hx using fun U hu ↦ (ho U hu).2
    choose! n hn using fun U hu ↦ (ho U hu).1 _ (hx U hu)
    obtain ⟨a, ha⟩ := (hf.image n).bddAbove
    have h : (⋃ U ∈ S, required (x U)).Finite := hf.biUnion fun _ _ ↦ required_finite _
    obtain ⟨k, hk, he⟩ := realize (empty_subset _) h a
    obtain ⟨w, hw, _, hr, hs⟩ := he ∅
    refine ⟨w, fun U hu ↦ closure_mono (hn _ hu) (common_limit ?_ (by simpa using hr) ?_)⟩
    · exact (ha (mem_image_of_mem _ hu)).trans_lt (hw.symm ▸ hk)
    rw [hs]
    exact fun _ hy ↦ Or.inr (mem_iUnion₂.mpr ⟨U, hu, hy⟩)

end TopologyByExample.FiniteRecords
