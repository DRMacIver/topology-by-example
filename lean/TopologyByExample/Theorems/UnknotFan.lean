/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotJoin
public import TopologyByExample.Theorems.UnknotAccumulation

/-!
# Connecting a sequence of deleted cubes

Choose disjoint deleted cubes approximating a fixed segment. One small
connecting set joins a point of each to the initial endpoint of the segment.
Their union has the segment as its only possible source of further limit points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology unitInterval

namespace TopologyByExample.VanMillCubes

open TopologyByExample.Unknot

/-- A compact connecting set meeting precisely a chosen family of blocks. -/
structure Fan (i : Index) where
  /-- The further blocks joined to the initial block. -/
  next : ℕ → Index
  /-- The union of the connecting paths. -/
  core : Set Cube
  /-- The core is compact. -/
  compact : IsCompact core
  /-- The core is connected. -/
  conn : IsPreconnected core
  /-- It misses points with all coordinates positive. -/
  outside : ∀ x ∈ core, x ∉ positive
  /-- It contains the initial root. -/
  first : root i ∈ core
  /-- It contains all further roots. -/
  more : ∀ n, root (next n) ∈ core
  /-- It misses all other blocks. -/
  meets : ∀ j, (core ∩ block j).Nonempty → j = i ∨ j ∈ range next

namespace Fan

variable {i : Index}

/-- The indices connected by a fan. -/
def indices (a : Fan i) := insert i (range a.next)

/-- Enlarge the core by all the blocks it meets. -/
def piece (a : Fan i) : Set Cube := a.core ∪ ⋃ j ∈ a.indices, block j

theorem contains (a : Fan i) : a.core ⊆ a.piece := subset_union_left

theorem contains_block (a : Fan i) {j} (hj : j ∈ a.indices) : block j ⊆ a.piece :=
  fun _ hx ↦ Or.inr (mem_iUnion₂.mpr ⟨j, hj, hx⟩)

theorem touches (a : Fan i) {j} (hj : j ∈ a.indices) : root j ∈ a.core := by
  rcases hj with rfl | ⟨n, rfl⟩
  · exact a.first
  exact a.more n

theorem meets_iff (a : Fan i) {j} : (a.piece ∩ block j).Nonempty ↔ j ∈ a.indices := by
  constructor
  · rintro ⟨x, hx, hj⟩
    rcases hx with h | h
    · exact a.meets j ⟨x, h, hj⟩
    obtain ⟨l, hl, hx⟩ := mem_iUnion₂.mp h
    by_cases h' : l = j
    · exact h' ▸ hl
    exact False.elim (disjoint_left.mp (pairwiseDisjoint_range_copy h') hx hj)
  · exact fun hj ↦ ⟨_, a.contains (a.touches hj), mem_block j⟩

theorem disjoint (a : Fan i) {j} (b : Fan j) (hd : Disjoint a.indices b.indices)
    (hk : Disjoint a.core b.core) : Disjoint a.piece b.piece := by
  apply disjoint_left.mpr
  intro x hx hy
  rcases hx with hx | hx
  · rcases hy with hy | hy
    · exact disjoint_left.mp hk hx hy
    obtain ⟨l, hl, hy⟩ := mem_iUnion₂.mp hy
    exact disjoint_left.mp hd (a.meets l ⟨x, hx, hy⟩) hl
  obtain ⟨l, hl, hx⟩ := mem_iUnion₂.mp hx
  exact disjoint_left.mp hd hl (b.meets_iff.mp ⟨x, hy, hx⟩)

private theorem joined_core (a : Fan i) {x} (hx : x ∈ a.piece) :
    ∃ C ⊆ a.piece, IsCompact C ∧ IsPreconnected C ∧ x ∈ C ∧ root i ∈ C := by
  rcases hx with h | h
  · exact ⟨_, a.contains, a.compact, a.conn, h, a.first⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp h
  exact ⟨a.core ∪ block j, union_subset a.contains (a.contains_block hj),
    a.compact.union (isCompact_range (copy j).continuous),
    a.conn.union (root j) (a.touches hj) (mem_block j) (isPreconnected_range (copy j).continuous),
    Or.inr hj', Or.inl a.first⟩

/-- Any two points of the enlarged piece lie in a common subcontinuum. -/
theorem joined (a : Fan i) {x y} (hx : x ∈ a.piece) (hy : y ∈ a.piece) :
    ∃ C ⊆ a.piece, IsCompact C ∧ IsPreconnected C ∧ x ∈ C ∧ y ∈ C := by
  obtain ⟨C, hs, hc, hk, h₁, h₂⟩ := a.joined_core hx
  obtain ⟨D, hs', hc', hk', h₁', h₂'⟩ := a.joined_core hy
  exact ⟨_, union_subset hs hs', hc.union hc', hk.union _ h₂ h₂' hk', Or.inl h₁, Or.inr h₁'⟩

private theorem closure_eq (a : Fan i) (x : Cube)
    (hc : ∀ n y, Close (Finset.range n) (gauge n) (copy (a.next n) y)
      (line (root i) x (y 0))) :
    closure a.piece = a.piece ∪ range (line (root i) x) := by
  let T := range (line (root i) x)
  have ht : IsCompact T := isCompact_range
    (continuous_line continuous_const continuous_const continuous_id)
  have hlim : IsCompact (T ∪ ⋃ n, block (a.next n)) := by
    refine compact_union_limit ht (fun n ↦ isCompact_range (copy _).continuous) ?_
    intro V ho hv
    obtain ⟨D, ε, hε, hd⟩ := separation ho.isClosed_compl ht (disjoint_compl_right.mono_left hv)
    rw [Nat.cofinite_eq_atTop]
    filter_upwards [close_eventually D hε] with n hn
    rintro _ ⟨y, rfl⟩
    exact not_not.mp (hd _ (mem_range_self (y 0)) _ (hn _ _ (hc n y)).symm)
  have ha : IsCompact (a.piece ∪ T) := by
    have he : a.piece ∪ T = (a.core ∪ block i) ∪ (T ∪ ⋃ n, block (a.next n)) := by
      simp only [piece, indices, biUnion_insert, biUnion_range]
      grind
    rw [he]
    exact (a.compact.union (isCompact_range (copy i).continuous)).union hlim
  refine subset_antisymm (closure_minimal subset_union_left ha.isClosed)
    (union_subset subset_closure ?_)
  rintro _ ⟨t, rfl⟩
  apply mem_closure_iff_nhds.mpr
  intro V hv
  obtain ⟨D, ε, hε, hd⟩ := exists_box hv
  obtain ⟨n, hn⟩ := (close_eventually D hε).exists
  exact ⟨_, hd _ (hn _ _ (hc n (fun _ ↦ t))),
    a.contains_block (Or.inr (mem_range_self n)) (mem_range_self _)⟩

/-- Attach a sequence of cubes converging to a prescribed segment. The connecting
set lies in an arbitrarily small neighbourhood of the initial root. -/
theorem exists_fan (i : Index) (x : Cube) (c : ℕ → ℕ) {V : Set Cube}
    (hv : V ∈ 𝓝 (root i)) :
    ∃ a : Fan i, a.core ⊆ V ∧ (∀ n, (a.next n).2 ≠ 0 ∧ code (a.next n) = c n) ∧
      closure a.piece = a.piece ∪ range (line (root i) x) := by
  obtain ⟨D, ε, hε, hD⟩ := exists_box hv
  let f : C(Cube, Cube) := ⟨fun y ↦ line (root i) x (y 0),
    continuous_line continuous_const continuous_const (continuous_apply 0)⟩
  let J (n) := D ∪ Finset.range n
  let r (n) := min ε (gauge n)
  have hr (n) : 0 < r n := lt_min hε (gauge_pos _)
  choose p hp₀ hp₁ hp using fun n ↦ choose_block (c n) f (J n) (hr n)
  have hp' (n) : Close (J n) (r n) (root (p n)) (root i) := by
    simpa only [root, f, ContinuousMap.coe_mk, line_zero] using hp n (fun _ ↦ 0)
  choose C hc hk hi hj hz using fun n ↦ join_roots (hr n) (hp' n)
  let K := {root i} ∪ ⋃ n, C n
  have hkc : IsCompact K := by
    refine compact_union_limit isCompact_singleton hc ?_
    intro U ho hu
    obtain ⟨E, δ, hδ, hE⟩ := exists_box (ho.mem_nhds (hu (mem_singleton _)))
    rw [Nat.cofinite_eq_atTop]
    filter_upwards [close_eventually E hδ] with n hn
    exact fun y hy ↦ hE _ (hn _ _
      ((hz n y hy).1.mono Finset.subset_union_right (min_le_right _ _)))
  have hkn : IsPreconnected K := by
    have he : K = ⋃ n, C n := union_eq_self_of_subset_left
      (singleton_subset_iff.mpr (mem_iUnion.mpr ⟨0, hi 0⟩))
    rw [he]
    exact isPreconnected_iUnion ⟨_, mem_iInter.mpr hi⟩ hk
  have hko : ∀ y ∈ K, y ∉ positive := by
    rintro y (hy | hy)
    · exact fun h ↦ block_missing (mem_block i) (mem_singleton_iff.mp hy ▸ positive_subset h)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact (hz n y hn).2.1
  have hkm (j) (hm : (K ∩ block j).Nonempty) : j = i ∨ j ∈ range p := by
    have hit {l} (h : root l ∈ block j) : j = l :=
      by_contra fun he ↦ disjoint_left.mp (pairwiseDisjoint_range_copy he) h (mem_block _)
    obtain ⟨y, hy, hy'⟩ := hm
    rcases hy with hy | hy
    · exact Or.inl (hit (mem_singleton_iff.mp hy ▸ hy'))
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    rcases (hz n y hn).2.2 with rfl | rfl | h
    · exact Or.inl (hit hy')
    · exact Or.inr ⟨n, (hit hy').symm⟩
    exact False.elim (block_missing hy' h)
  let a : Fan i := ⟨p, K, hkc, hkn, hko, Or.inl rfl,
    fun n ↦ Or.inr (mem_iUnion.mpr ⟨n, hj n⟩), hkm⟩
  refine ⟨a, ?_, fun n ↦ ⟨hp₀ n, hp₁ n⟩, a.closure_eq x fun n y ↦
    (hp n y).mono Finset.subset_union_right (min_le_right _ _)⟩
  rintro y (hy | hy)
  · exact (mem_singleton_iff.mp hy).symm ▸ mem_of_mem_nhds hv
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  exact hD _ ((hz n y hn).1.mono Finset.subset_union_left (min_le_left _ _))

end Fan

end TopologyByExample.VanMillCubes
