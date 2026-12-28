/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CompactTests
public import Mathlib.Data.Set.FiniteExhaustion

/-!
# Compact sets in the cross topology of two cofinite spaces

The compact sets are exactly the sets supported by finitely many lines.
For infinite factors this description distinguishes σ-compactness,
which requires one countable factor, from hemicompactness, which requires both.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.CofiniteCross

open CrossTopology CompactTests

/-- The label set of one family of parallel lines with its cofinite topology. -/
abbrev Label (A : Type) := _root_.CofiniteTopology A

/-- The cross topology on two cofinite spaces. -/
abbrev Grid (A B : Type) := Space (Label A) (Label B)

variable {A B : Type}

/-- A subset is compact precisely when finitely many lines cover it. -/
theorem compact_iff {K : Set (Grid A B)} : IsCompact K ↔ Bounded K :=
  ⟨bounded_of_isCompact, fun h ↦ h.isCompact (fun _ ↦ CofiniteTopology.isCompact _)
    fun _ ↦ CofiniteTopology.isCompact _⟩

/-- A finite union of coordinate lines is compact. -/
theorem compact_lines {a : Set (Label A)} {b : Set (Label B)} (ha : a.Finite) (hb : b.Finite) :
    IsCompact (lines a b) :=
  compact_iff.mpr ⟨a, b, ha, hb, Subset.rfl⟩

/-- A set of labels in a finite exhaustion is eventually included in every stage. -/
theorem eventually_in {I : Type} (E : (univ : Set I).FiniteExhaustion) {i : I} :
    ∀ᶠ n in atTop, i ∈ E n := by
  obtain ⟨k, hk⟩ := mem_iUnion.mp (E.iUnion_eq.ge (mem_univ i))
  exact (eventually_ge_atTop k).mono fun _ h ↦ E.mono h hk

/-- With both factors countable the finite unions of lines have a countable cofinal sequence. -/
theorem hemicompact [Countable A] [Countable B] : Hemicompact (Grid A B) := by
  let E := (countable_univ (α := Label A)).finiteExhaustion
  let F := (countable_univ (α := Label B)).finiteExhaustion
  refine ⟨fun n ↦ lines (E n) (F n), fun n ↦ compact_lines (E.finite _) (F.finite _), ?_⟩
  intro K hk
  obtain ⟨a, b, ha, hb, hs⟩ := compact_iff.mp hk
  have h₁ : ∀ᶠ n in atTop, ∀ x ∈ a, x ∈ E n :=
    ha.eventually_all.mpr fun x _ ↦ eventually_in (i := x) E
  have h₂ : ∀ᶠ n in atTop, ∀ y ∈ b, y ∈ F n :=
    hb.eventually_all.mpr fun y _ ↦ eventually_in (i := y) F
  obtain ⟨n, hn, hn'⟩ := (h₁.and h₂).exists
  exact ⟨n, fun p hp ↦ (hs hp).imp (hn p.fst) (hn' p.snd)⟩

/-- Every subset is a countable union of compact horizontal sections. -/
theorem rows [Countable B] (U : Set (Grid A B)) :
    ∃ K : ℕ → Set (Grid A B), (∀ n, IsCompact (K n)) ∧ ⋃ n, K n = U := by
  let F := (countable_univ (α := Label B)).finiteExhaustion
  refine ⟨fun n ↦ U ∩ lines ∅ (F n), fun n ↦ compact_iff.mpr
    ⟨_, _, finite_empty, F.finite n, inter_subset_right⟩, ?_⟩
  ext p
  rw [mem_iUnion]
  refine ⟨fun ⟨_, h⟩ ↦ h.1, fun hp ↦ ?_⟩
  obtain ⟨n, hn⟩ := (eventually_in (i := p.snd) F).exists
  exact ⟨n, hp, .inr hn⟩

/-- Countably many rows suffice for σ-compactness. -/
theorem sigmaCompact [Countable B] : SigmaCompactSpace (Grid A B) :=
  ⟨rows univ⟩

/-- All subspaces are Lindelöf when there are countably many rows. -/
theorem hereditarilyLindelof [Countable B] : HereditarilyLindelofSpace (Grid A B) := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro U _
  obtain ⟨K, hK, he⟩ := rows U
  rw [← he]
  exact isLindelof_iUnion fun n ↦ (hK n).isLindelof

/-- Uncountably many rows and columns support an uncountable closed discrete matching. -/
theorem not_lindelof [Uncountable A] [Uncountable B] : ¬LindelofSpace (Grid A B) := by
  intro h
  have aux {I : Type} [Uncountable I] (u : I → Grid A B)
      (hf : Injective (Space.fst ∘ u)) (hs : Injective (Space.snd ∘ u)) : False := by
    obtain ⟨hc, hd⟩ := matching hf hs
    have hu := hc.isLindelof.countable_of_isDiscrete hd
    exact not_countable_univ (α := I) (countable_of_injective_of_countable_image
      hf.of_comp.injOn (by rw [image_univ]; exact hu))
  rcases le_total (#A) (#B) with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
  · exact aux (fun x : A ↦ ⟨_root_.CofiniteTopology.of x, _root_.CofiniteTopology.of (e x)⟩)
      _root_.CofiniteTopology.of.injective (_root_.CofiniteTopology.of.injective.comp e.injective)
  exact aux (fun y : B ↦ ⟨_root_.CofiniteTopology.of (e y), _root_.CofiniteTopology.of y⟩)
    (_root_.CofiniteTopology.of.injective.comp e.injective) _root_.CofiniteTopology.of.injective

/-- When rows are infinite in number, an exhaustion must explicitly cover every column. -/
theorem not_hemicompact [Uncountable A] [Infinite B] : ¬Hemicompact (Grid A B) := by
  intro h
  obtain ⟨K, hk, hc⟩ := h.out
  choose a b ha hb hs using fun n ↦ compact_iff.mp (hk n)
  have : Uncountable (Label A) := _root_.CofiniteTopology.of.injective.uncountable
  apply not_countable_univ (α := Label A)
  apply (countable_iUnion fun n ↦ (ha n).countable).mono
  intro x _
  obtain ⟨n, hn⟩ := hc _ (compact_lines (finite_singleton x) (finite_empty (α := Label B)))
  obtain ⟨y, hy⟩ := (hb n).exists_notMem
  have hp : col x y ∈ K n := hn (.inl rfl)
  exact mem_iUnion.mpr ⟨n, (hs n hp).resolve_right hy⟩

/-- The T₁ property forces any compact testing sequence to be cofinal. -/
theorem not_kOmega [Uncountable A] [Infinite B] : ¬KOmega false (Grid A B) :=
  fun h ↦ not_hemicompact (omega_hemi h)

end TopologyByExample.CofiniteCross
