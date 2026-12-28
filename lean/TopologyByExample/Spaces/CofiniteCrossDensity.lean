/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteCrossCompact
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Topology.Baire.Lemmas

/-!
# Open sets in a cofinite cross topology

Every nonempty open set meets cofinitely many rows and contains cofinitely
many points on each row it meets. This gives hyperconnectedness, separability
and failure of local compactness. The space is Baire when both sets of labels
are uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.CofiniteCross

open CrossTopology

variable {A B : Type}

/-- The rows missed entirely by a nonempty open set form a finite set. -/
theorem empty_rows {U : Set (Grid A B)} (hu : IsOpen U) (hn : U.Nonempty) :
    {y | ¬(row y ⁻¹' U).Nonempty}.Finite := by
  obtain ⟨p, hp⟩ := hn
  have hf := _root_.CofiniteTopology.isOpen_iff.mp ((isOpen_iff.mp hu).1 p.fst) ⟨p.snd, hp⟩
  exact hf.subset fun y hy h ↦ hy ⟨p.fst, h⟩

/-- Infinite subsets of the two factors give a dense grid. -/
theorem dense {a : Set (Label A)} {b : Set (Label B)} (ha : a.Infinite) (hb : b.Infinite) :
    Dense {p : Grid A B | p.fst ∈ a ∧ p.snd ∈ b} := by
  apply dense_iff_inter_open.mpr
  intro U hu hn
  obtain ⟨y, hy, ht⟩ := (hb.sdiff (empty_rows hu hn)).nonempty
  have hf := _root_.CofiniteTopology.isOpen_iff.mp ((isOpen_iff.mp hu).2 y) (not_not.mp ht)
  obtain ⟨x, hx, hp⟩ := (ha.sdiff hf).nonempty
  exact ⟨row y x, not_not.mp hp, hx, hy⟩

variable [Infinite A] [Infinite B]

/-- Matching a countable dense grid against nonempty opens gives separability. -/
theorem separable : SeparableSpace (Grid A B) := by
  let u := Infinite.natEmbedding (Label A)
  let v := Infinite.natEmbedding (Label B)
  have h := dense (infinite_range_of_injective u.injective)
    (infinite_range_of_injective v.injective)
  refine ⟨_, ?_, h⟩
  apply ((countable_range u).prod (countable_range v)).image
    (fun p : Label A × Label B ↦ col p.1 p.2) |>.mono
  exact fun p hp ↦ ⟨(p.fst, p.snd), hp, rfl⟩

/-- Two nonempty open sets meet on a common nonempty row. -/
theorem hyperconnected : PreirreducibleSpace (Grid A B) := by
  refine ⟨fun U V hu hv hU hV ↦ ?_⟩
  obtain ⟨y, hy⟩ := ((empty_rows hu (hU.mono inter_subset_right)).union
    (empty_rows hv (hV.mono inter_subset_right))).exists_notMem
  obtain ⟨x, hx, hx'⟩ := CofiniteTopology.nonempty_inter
    ((isOpen_iff.mp hu).2 y) ((isOpen_iff.mp hv).2 y)
    (not_not.mp fun h ↦ hy (.inl h)) (not_not.mp fun h ↦ hy (.inr h))
  exact ⟨row y x, trivial, hx, hx'⟩

/-- Every nonempty open set remains connected with the subspace topology. -/
theorem open_connected {U : Set (Grid A B)} (hu : IsOpen U) (hn : U.Nonempty) :
    IsConnected U := by
  have := hyperconnected (A := A) (B := B)
  refine ⟨hn, fun V W hv hw _ hv' hw' ↦ ?_⟩
  obtain ⟨p, ⟨hp, hp'⟩, _, hq⟩ := nonempty_preirreducible_inter (hu.inter hv) (hu.inter hw)
    hv' hw'
  exact ⟨p, hp, hp', hq⟩

/-- Removing finitely many points leaves a connected set. -/
theorem delete_finite {K : Set (Grid A B)} (hk : K.Finite) : IsConnected Kᶜ := by
  apply open_connected hk.isClosed.isOpen_compl
  obtain ⟨x, hx⟩ := (hk.image Space.fst).exists_notMem
  obtain ⟨y⟩ : Nonempty (Label B) := inferInstance
  exact ⟨col x y, fun h ↦ hx ⟨_, h, rfl⟩⟩

/-- No point disconnects the grid. -/
theorem not_hasCutPoint : ¬HasCutPoint (Grid A B) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (delete_finite (finite_singleton p)).isPreconnected

/-- A nonempty open set cannot be supported on finitely many lines. -/
theorem nowhereLocallyCompact : NowhereLocallyCompactSpace (Grid A B) := by
  constructor
  intro K hk
  obtain ⟨a, b, ha, hb, hs⟩ := compact_iff.mp hk
  apply not_nonempty_iff_eq_empty.mp
  intro hn
  obtain ⟨p, hp, hx, hy⟩ := dense_iff_inter_open.mp
    (dense ha.infinite_compl hb.infinite_compl) _ isOpen_interior hn
  exact (hs (interior_subset hp)).elim hx hy

omit [Infinite A] [Infinite B] in
/-- For uncountably many rows and columns, every countable intersection of nonempty
open sets meets each nonempty open set. -/
theorem baire [Uncountable A] [Uncountable B] : BaireSpace (Grid A B) := by
  have : Uncountable (Label A) := _root_.CofiniteTopology.of.injective.uncountable
  have : Uncountable (Label B) := _root_.CofiniteTopology.of.injective.uncountable
  have avoid {X : Type} [Uncountable X] {s : Set X} (h : s.Countable) : ∃ x, x ∉ s := by
    by_contra! h'
    exact not_countable_univ (α := X) (h.mono fun x _ ↦ h' x)
  constructor
  intro U hu hd
  apply dense_iff_inter_open.mpr
  intro V hv hn
  let T n := V ∩ U n
  have ht (n : ℕ) : IsOpen (T n) := hv.inter (hu n)
  have hh (n : ℕ) : (T n).Nonempty := dense_iff_inter_open.mp (hd n) _ hv hn
  obtain ⟨y, hy⟩ := avoid (countable_iUnion fun n ↦ (empty_rows (ht n) (hh n)).countable)
  have hf (n : ℕ) : (row y ⁻¹' T n)ᶜ.Finite :=
    _root_.CofiniteTopology.isOpen_iff.mp ((isOpen_iff.mp (ht n)).2 y)
      (not_not.mp fun h ↦ hy (mem_iUnion.mpr ⟨n, h⟩))
  obtain ⟨x, hx⟩ := avoid (countable_iUnion fun n ↦ (hf n).countable)
  have h (n : ℕ) : row y x ∈ T n := not_not.mp fun h ↦ hx (mem_iUnion.mpr ⟨n, h⟩)
  exact ⟨row y x, (h 0).1, mem_iInter.mpr fun n ↦ (h n).2⟩

end TopologyByExample.CofiniteCross
