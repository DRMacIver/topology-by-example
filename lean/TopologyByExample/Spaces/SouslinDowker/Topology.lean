/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Construction
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Local properties of the Dowker space

The chosen basic sets form compact clopen neighbourhood bases. Compactness follows
by induction on the tree height and the rank. An ultrafilter containing a basic set
either concentrates on one of its compact blocks or converges to its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

open Filter Topology TopologicalSpace

namespace Point

variable {T : Tree}

/-- A basic neighbourhood in the chosen system. -/
noncomputable abbrev basic (p : Point T) := tail p (blocks T p)

instance : TopologicalSpace (Point T) where
  IsOpen u := ∀ p ∈ u, ∃ n, basic p n ⊆ u
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv p hp := by
    obtain ⟨n, hn⟩ := hu p hp.1
    obtain ⟨m, hm⟩ := hv p hp.2
    exact ⟨max n m, subset_inter ((tail_mono _ _ (le_max_left _ _)).trans hn)
      ((tail_mono _ _ (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion _ h := by
    rintro p ⟨u, hu, hp⟩
    obtain ⟨n, hn⟩ := h u hu p hp
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

/-- The chosen neighbourhoods are clopen. -/
theorem clopen_basic (p : Point T) (n : ℕ) : IsClopen (basic p n) := by
  constructor
  · apply isOpen_compl_iff.mp
    intro q hq
    obtain ⟨k, hk⟩ := (built T).avoid (mem_univ q) (mem_univ p) (m := n) hq
    exact ⟨k, disjoint_left.mp hk⟩
  · intro q hq
    rcases (built T).decides (mem_univ q) (mem_univ p) n with h | ⟨k, hk⟩
    · exact h
    · exact (disjoint_left.mp hk (mem_tail _ _ _) hq).elim

/-- Membership in a neighbourhood is tested by one basic set. -/
theorem basic_mem (p : Point T) (n : ℕ) : basic p n ∈ 𝓝 p :=
  (clopen_basic p n).isOpen.mem_nhds (mem_tail _ _ _)

/-- A countable neighbourhood basis at each point. -/
theorem basis (p : Point T) : (𝓝 p).HasBasis (fun _ : ℕ ↦ True) (basic p) := by
  rw [hasBasis_iff]
  intro s
  constructor
  · intro hs
    obtain ⟨u, hu, ho, hp⟩ := mem_nhds_iff.mp hs
    obtain ⟨n, hn⟩ := ho p hp
    exact ⟨n, trivial, hn.trans hu⟩
  · rintro ⟨n, _, hn⟩
    exact mem_of_superset (basic_mem p n) hn

instance : FirstCountableTopology (Point T) where
  nhds_generated_countable p := (basis p).isCountablyGenerated

instance : ZeroDimensionalSpace (Point T) := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro p
  rw [hasBasis_iff]
  intro s
  constructor
  · intro hs
    obtain ⟨n, _, hn⟩ := (basis p).mem_iff.mp hs
    exact ⟨_, ⟨clopen_basic p n, mem_tail _ _ _⟩, hn⟩
  · rintro ⟨u, ⟨hu, hp⟩, h⟩
    exact mem_of_superset (hu.isOpen.mem_nhds hp) h

instance : T2Space (Point T) where
  t2 p q h := by
    obtain ⟨n, m, hd⟩ := (built T).separate (mem_univ p) (mem_univ q) h
    exact ⟨_, _, (clopen_basic p n).isOpen, (clopen_basic q m).isOpen,
      mem_tail _ _ _, mem_tail _ _ _, hd⟩

/-- Every basic set is compact. -/
theorem compact_basic (p : Point T) (n : ℕ) : IsCompact (basic p n) := by
  induction p using before_wf.induction generalizing n with
  | h p ih =>
    have hc (i) : IsCompact (blocks T p i) := by
      have aux (s) (hs : Piece (blocks T) p s) : IsCompact s := by
        induction hs with
        | empty => exact isCompact_empty
        | @single q hq m => exact ih q hq m
        | union _ _ hu hv => exact hu.union hv
      exact aux _ ((valid p).piece i)
    refine isCompact_iff_ultrafilter_le_nhds'.mpr fun F hF ↦ ?_
    by_cases hm : ∃ i ≥ n, blocks T p i ∈ F
    · obtain ⟨i, hi, h⟩ := hm
      obtain ⟨q, hq, hqF⟩ := (hc i).ultrafilter_le_nhds' F h
      exact ⟨q, Or.inr ⟨i, hi, hq⟩, hqF⟩
    have hb (i : ℕ) (hi : n ≤ i) : basic p i ∈ F := by
      induction i, hi using Nat.le_induction with
      | base => exact hF
      | succ i hi ih =>
        rw [basic, tail_eq] at ih
        exact (Ultrafilter.union_mem_iff.mp ih).resolve_left fun h ↦ hm ⟨i, hi, h⟩
    refine ⟨p, mem_tail _ _ _, fun s hs ↦ ?_⟩
    obtain ⟨k, _, hk⟩ := (basis p).mem_iff.mp hs
    exact mem_of_superset (hb (max k n) (le_max_right _ _))
      ((tail_mono _ _ (le_max_left _ _)).trans hk)

instance : WeaklyLocallyCompactSpace (Point T) :=
  ⟨fun p ↦ ⟨_, compact_basic p 0, basic_mem p 0⟩⟩

/-- Each point has a countable open neighbourhood. -/
theorem locally_countable (p : Point T) :
    ∃ u : Set (Point T), IsOpen u ∧ p ∈ u ∧ u.Countable :=
  ⟨basic p 0, (clopen_basic p 0).isOpen, mem_tail _ _ _,
    (countable_initial p.ht).mono fun _ h ↦ (valid p).ht_le h⟩

/-- All strict cones are open. -/
theorem open_cone (s : T.Node) : IsOpen (cone s) :=
  fun p hp ↦ (valid p).narrow _ hp

/-- The initial segments through whole levels are clopen. -/
theorem clopen_initial (T : Tree) (a : OmegaOne) :
    IsClopen {p : Point T | p.ht ≤ a} := by
  constructor
  · apply isOpen_compl_iff.mp
    intro p hp
    have hlt : a < p.ht := lt_of_not_ge hp
    obtain ⟨s, hs, hsp⟩ := T.initial p.node a hlt.le
    obtain ⟨n, hn⟩ := (valid p).narrow s ⟨hsp, hs.trans_lt hlt⟩
    exact ⟨n, fun _ h ↦ (hs.symm.trans_lt (hn h).2).not_ge⟩
  · exact fun p hp ↦ ⟨0, fun _ h ↦ ((valid p).ht_le h).trans hp⟩

/-- Cones rooted at distinct points of one level are disjoint. -/
theorem disjoint_cones {x y : T.Node} (he : T.height x = T.height y) (hn : x ≠ y) :
    Disjoint (cone x) (cone y) :=
  disjoint_left.mpr fun _ hx hy ↦ hn (T.unique hx.1 hy.1 he)

/-- Strict cones are also closed. -/
theorem clopen_cone (s : T.Node) : IsClopen (cone s) := by
  refine ⟨isOpen_compl_iff.mp ?_, open_cone s⟩
  intro p hp
  by_cases hl : p.ht ≤ T.height s
  · exact ⟨0, fun _ h h' ↦ h'.2.not_ge (((valid p).ht_le h).trans hl)⟩
  have hlt := lt_of_not_ge hl
  obtain ⟨y, hy, hyp⟩ := T.initial p.node _ hlt.le
  have hne : y ≠ s := fun e ↦ hp ⟨e ▸ hyp, hlt⟩
  obtain ⟨n, hn⟩ := (valid p).narrow y ⟨hyp, hy.trans_lt hlt⟩
  exact ⟨n, fun _ h ↦ disjoint_left.mp (disjoint_cones hy hne) (hn h)⟩

end Point

end TopologyByExample.SouslinDowker
