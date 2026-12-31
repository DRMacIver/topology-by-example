/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.EnvelopeSeparation
public import TopologyByExample.Theorems.Independence.EnvelopeChainCondition
public import Mathlib.Topology.GDelta.Basic

/-!
# Meagreness and a closed embedding theorem

Each point belongs to finitely many extra clopen sets, yet every
nonempty open set meets all but finitely many of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace CccEnvelope

variable {Y : Type} [TopologicalSpace Y] [UltranormalSpace Y] [Uncountable Y]

/-- The clopen recorded by a numerical tag. -/
def tag (n : ℕ) : Set (Space Y) := side (.inr n)

theorem clopen_tag (n : ℕ) : IsClopen (tag (Y := Y) n) := by
  refine clopen_side (add_small ?_ (few_of_countable ?_) (few_of_countable ?_)) <;>
    simp [Valid, pos, neg]

theorem finite_tags (x : Space Y) : {n | x ∈ tag n}.Finite := by
  cases x with
  | inl y =>
    change {n | base y ∈ side (.inr n)}.Finite
    simp [base_side, trace]
  | inr d =>
    refine d.2.2.2.finite_toSet.subset fun n h ↦ ?_
    change extra d ∈ side (.inr n) at h
    simpa [extra_side, pos, neg, label] using h

theorem cofinite_hit {U : Set (Space Y)} (hu : IsOpen U) (hn : U.Nonempty) :
    {n | ¬ (U ∩ tag n).Nonempty}.Finite := by
  classical
  obtain ⟨s, p, H, hh, he⟩ := pattern_inside hu hn
  refine (s.finite_toSet.preimage (f := Sum.inr) Sum.inr_injective.injOn).subset ?_
  intro n hs
  by_contra hi
  change Sum.inr n ∉ s at hi
  let q (i : Column Y) := if i = .inr n then true else p i
  obtain ⟨d, hd, hm⟩ := realize (insert (.inr n) s) q hh
  refine hs ⟨extra d, he d hd (fun i h ↦ ?_), ?_⟩
  · have hne : i ≠ .inr n := fun e ↦ hi (e ▸ h)
    simpa [q, hne] using hm i (Finset.mem_insert_of_mem h)
  exact (extra_side _ _).mpr (Or.inr ⟨notMem_empty _, by
    simpa [q] using hm (.inr n) (Finset.mem_insert_self _ _)⟩)

theorem meagre : IsMeagre (univ : Set (Space Y)) := by
  let U (n : ℕ) := ⋃ m > n, tag (Y := Y) m
  have ho (n : ℕ) : IsOpen (U n) :=
    isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ (clopen_tag m).isOpen
  have hd (n : ℕ) : Dense (U n) := by
    refine dense_iff_inter_open.mpr fun W hw hn ↦ ?_
    obtain ⟨b, hb⟩ := (cofinite_hit hw hn).bddAbove
    let m := n + b + 1
    have hm : (W ∩ tag m).Nonempty := by
      by_contra h
      have : m ≤ b := hb h
      omega
    obtain ⟨x, hx, hx'⟩ := hm
    exact ⟨x, hx, mem_iUnion₂.mpr ⟨m, by omega, hx'⟩⟩
  refine (isMeagre_iUnion (fun n ↦
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho n, hd n⟩).2.isMeagre)).mono ?_
  intro x _
  obtain ⟨n, hn⟩ := (finite_tags x).bddAbove
  refine mem_iUnion.mpr ⟨n, fun h ↦ ?_⟩
  obtain ⟨m, hm, hx⟩ := mem_iUnion₂.mp h
  exact hm.not_ge (hn hx)

/-- The enlargement contains the original space as a closed subspace,
has the same size and keeps both separation properties. It is meagre
and satisfies the countable chain condition. -/
theorem spec [CountableSetsClosed Y] :
    IsClosedEmbedding (base (Y := Y)) ∧ #(Space Y) = #Y ∧ UltranormalSpace (Space Y) ∧
      CountableSetsClosed (Space Y) ∧ IsMeagre (univ : Set (Space Y)) ∧
      ∀ S : Set (Set (Space Y)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
        S.PairwiseDisjoint id → S.Countable :=
  ⟨closed_embedding, cardinality, ultranormal, countable_closed, meagre, ccc⟩

/-- Every uncountable ultranormal space with countable sets closed
embeds as a closed subspace of a meagre ccc space of its own size
with both separation properties preserved. -/
theorem enlargement (Y : Type) [TopologicalSpace Y] [UltranormalSpace Y] [Uncountable Y]
    [CountableSetsClosed Y] :
    ∃ (X : Type) (_ : TopologicalSpace X) (e : Y → X),
      IsClosedEmbedding e ∧ #X = #Y ∧ UltranormalSpace X ∧ CountableSetsClosed X ∧
      IsMeagre (univ : Set X) ∧ ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
        S.PairwiseDisjoint id → S.Countable :=
  ⟨Space Y, inferInstance, base, closed_embedding, cardinality, ultranormal,
    countable_closed, meagre, ccc⟩

end CccEnvelope

end TopologyByExample.Independence
