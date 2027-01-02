/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Tower
public import TopologyByExample.Theorems.TsabanSelection.TowerScale
import TopologyByExample.Theorems.Transversal.Apex
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.SparseTwin009

/-!
# The space of next-element graphs

Take a decreasing tower modulo finite sets with unbounded increasing enumerations.
For each member, mark in each row `n` the distance to its least element at least `n`.
The convergent sets at one extra point are precisely those meeting every set of
marks finitely. The finite diagonals of the grid give α₂ by tower amalgamation.
The next-element functions are nondecreasing and unbounded, so even cofinite
capture on infinitely many rows is impossible.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.NextGraphs

open CardinalCharacteristics Alpha.Orthogonal Alpha.Transversal

/-- Equality of the tower and bounding numbers under the stated hypothesis. -/
theorem tower_eq (hb : boundingNumber = ℵ₁) : towerNumber = boundingNumber :=
  towerNumber_le_boundingNumber.antisymm (hb.trans_le aleph_one_le_towerNumber)

/-- Fix the increasing enumerations once, with the identity as a default. -/
def enumeration : BoundingIndex → ℕ → ℕ :=
  if hb : boundingNumber = ℵ₁ then
    (ScaleSets.exists_unbounded_tower (tower_eq hb)).choose
  else fun _ ↦ id

/-- The chosen sets decrease strictly modulo finite sets and their increasing
enumerations have no common eventual upper bound. -/
theorem tower (hb : boundingNumber = ℵ₁) :
    (∀ i, StrictMono (enumeration i)) ∧ IsUnbounded (range enumeration) ∧
      ∀ i j, i < j → range (enumeration j) ⊆* range (enumeration i) ∧
        (range (enumeration i) \ range (enumeration j)).Infinite := by
  rw [enumeration, dite_eq_left hb]
  exact (ScaleSets.exists_unbounded_tower (tower_eq hb)).choose_spec

/-- The least member of the tower set at or above `n`. -/
def nextElement (i : BoundingIndex) (n : ℕ) : ℕ := sInf (range (enumeration i) ∩ Ici n)

/-- Each next element belongs to its tower set and is at least the given argument. -/
theorem next_mem (hb : boundingNumber = ℵ₁) (i : BoundingIndex) (n : ℕ) :
    nextElement i n ∈ range (enumeration i) ∩ Ici n :=
  Nat.sInf_mem ⟨enumeration i n, mem_range_self _, ((tower hb).1 i).id_le n⟩

/-- Increasing the argument can only increase the next element. -/
theorem next_mono (hb : boundingNumber = ℵ₁) (i : BoundingIndex) :
    Monotone (nextElement i) :=
  fun _ n h ↦ Nat.sInf_le ⟨(next_mem hb i n).1, h.trans (next_mem hb i n).2⟩

/-- Arbitrarily late gaps in some tower member defeat each proposed bound. -/
theorem next_unbounded (hb : boundingNumber = ℵ₁) : IsUnbounded (range nextElement) := by
  rintro ⟨g, hg⟩
  obtain ⟨i, hi⟩ := ScaleSets.exists_frequent_gaps (tower hb).1 (tower hb).2.1
    (fun n ↦ g n + 1)
  obtain ⟨n, hgap, hn⟩ := (hi.and_eventually (hg _ (mem_range_self i))).exists
  exact hgap _ (next_mem hb i n).1 (next_mem hb i n).2 (Nat.lt_succ_of_le hn)

/-- Positive integers code the grid, leaving zero for the extra point. -/
def point (n k : ℕ) : ℕ := Nat.pair n k + 1

/-- A grid code determines both coordinates. -/
private theorem point_inj {n k m l : ℕ} (h : point n k = point m l) :
    n = m ∧ k = l :=
  Prod.mk.inj (Nat.pairEquiv.injective (Nat.succ.inj h))

/-- The mark in row `n` of graph `i`. -/
def mark (i : BoundingIndex) (n : ℕ) : ℕ := point n (nextElement i n - n)

/-- The graph consisting of one mark in each row. -/
def graph (i : BoundingIndex) : Set ℕ := range (mark i)

/-- The vertical row of grid points with first coordinate `n`. -/
def row (n : ℕ) : Set ℕ := range (point n)

/-- Every row is infinite. -/
private theorem row_infinite (n : ℕ) : (row n).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (point_inj h).2

/-- The only point a row can share with a graph is its mark in that row. -/
private theorem row_avoids (n : ℕ) : Avoids (range graph) (row n) := by
  rintro _ ⟨i, rfl⟩
  refine (finite_singleton (mark i n)).subset ?_
  rintro _ ⟨⟨k, rfl⟩, ⟨m, hm⟩⟩
  obtain rfl := (point_inj hm).1
  exact hm.symm

/-- The grid with the point at zero. -/
def Space := ℕ

instance : TopologicalSpace Space := topology (range graph)

instance : Nontrivial Space := inferInstanceAs (Nontrivial ℕ)

/-- The extra point. -/
def origin : Space := (0 : ℕ)

/-- A set converges to the added point exactly when it meets every graph finitely. -/
theorem converges (A : Set ℕ) :
    Alpha.Converges origin A ↔ ∀ i, (A ∩ graph i).Finite :=
  (converges_iff _ _).trans forall_mem_range

/-- The space has as many points as the natural numbers. -/
theorem countably_infinite : #Space = ℵ₀ := mk_nat

/-- Clopen singletons separate each grid point from every other point. -/
theorem hausdorff : T2Space Space := Apex.hausdorff 0 (Avoids (range graph))

/-- The first row witnesses that the extra point is not isolated. -/
theorem almost_discrete : AlmostDiscreteSpace Space :=
  Apex.almost 0 (Avoids (range graph)) (row_avoids 0) (row_infinite 0)

/-- The neighbourhoods are defined by almost containment of converging sets. -/
theorem frechet : FrechetUrysohnSpace Space := Apex.frechet 0 (Avoids (range graph))

/-- The finite diagonal with coordinate sum `m`. -/
private def diagonal (m : ℕ) : Set ℕ := (fun n ↦ point n (m - n)) '' Iic m

/-- Each point lies in at most one diagonal. -/
private theorem finite_diagonals (z : ℕ) : {m | z ∈ diagonal m}.Finite := by
  apply Set.Subsingleton.finite
  rintro m ⟨a, ha, rfl⟩ n ⟨b, hb, h⟩
  obtain ⟨rfl, he⟩ := point_inj h
  change b ≤ m at ha
  change b ≤ n at hb
  lia

/-- The graph is supported on the finite diagonals indexed by its tower set. -/
private theorem supported (hb : boundingNumber = ℵ₁) (i : BoundingIndex) :
    graph i ⊆ ⋃ k ∈ range (enumeration i), diagonal k := by
  rintro _ ⟨n, rfl⟩
  exact mem_iUnion₂.mpr ⟨_, (next_mem hb i n).1, n, (next_mem hb i n).2, rfl⟩

/-- The tower amalgamation lemma keeps infinitely many points of every input set. -/
theorem alpha_two (hb : boundingNumber = ℵ₁) : Alpha.Space .two Space := by
  constructor
  intro x s hs _
  by_cases hx : x = origin
  · subst x
    obtain ⟨hf, hu, hd⟩ := tower hb
    obtain ⟨A, ha, hc, hi⟩ := amalgamate_of_tower hf hu (fun i j h ↦ (hd i j h).1)
      cardinal_initial_boundingIndex (fun m ↦ (finite_Iic m).image _) finite_diagonals
      (supported hb) (s := s) (fun n ↦ (hs n).2.1)
      (fun n ↦ (converges_iff _ _).mp (hs n).2.2)
    exact ⟨A, ha, to_countable A, (hi 0).mono inter_subset_right,
      (converges_iff _ _).mpr hc, hi⟩
  have ho : IsOpen ({x} : Set Space) := Apex.isolated 0 (Avoids (range graph)) x hx
  exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton x))).elim

/-- Capturing tails of infinitely many rows would bound every next-element function. -/
theorem not_alpha_half (hb : boundingNumber = ℵ₁) : ¬Alpha.Space .half Space := by
  intro h
  have hd : Pairwise (Disjoint on row) := by
    intro n m hnm
    apply disjoint_left.mpr
    rintro _ ⟨k, rfl⟩ ⟨l, hl⟩
    exact hnm (point_inj hl.symm).1
  obtain ⟨A, -, -, -, ha, hc⟩ := h.out origin row (fun n ↦
    ⟨countable_range _, row_infinite n, (converges_iff _ _).mpr (row_avoids n)⟩) (fun _ ↦ hd)
  change {n | (row n \ A).Finite}.Infinite at hc
  choose d hfin hgt using fun m ↦ hc.exists_gt m
  have missing (m : ℕ) : ∃ b, ∀ k, point (d m) k ∉ A → k ≤ b := by
    have hi : Injective (point (d m)) := fun _ _ e ↦ (point_inj e).2
    obtain ⟨b, hbound⟩ := ((hfin m).preimage hi.injOn).bddAbove
    exact ⟨b, fun k hk ↦ hbound ⟨mem_range_self k, hk⟩⟩
  choose b hbnd using missing
  apply next_unbounded hb
  refine ⟨fun m ↦ d m + b m, ?_⟩
  rintro _ ⟨i, rfl⟩
  have hi : Injective (mark i) := fun _ _ e ↦ (point_inj e).1
  obtain ⟨N, hN⟩ := (((converges A).mp ha i).preimage hi.injOn).bddAbove
  filter_upwards [eventually_ge_atTop N] with m hm
  have hout : mark i (d m) ∉ A :=
    fun hmem ↦ (hm.trans_lt (hgt m)).not_ge (hN ⟨hmem, mem_range_self _⟩)
  exact (next_mono hb i (hgt m).le).trans (by
    have := hbnd m _ hout
    lia)

end TopologyByExample.NextGraphs
