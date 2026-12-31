/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactSplitting
public import TopologyByExample.Axioms.TowerNumber
import Mathlib.Data.Nat.Nth
import all TopologyByExample.Theorems.CompactSplitting

/-!
# Refining closed carriers of subsequences

A fixed infinite set of indices is kept at every stage. Reindexing before
applying the compact splitting lemma allows both children to keep subsets
of those indices. This matters at limit stages in long trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CompactSplitting

variable {X : Type*} [TopologicalSpace X]

/-- A closed carrier of an infinite subsequence, together with its indices. -/
structure Carrier (x : ℕ → X) where
  /-- The carrier. -/
  F : Set X
  /-- The indices. -/
  A : Set ℕ
  closed : IsClosed F
  inf : A.Infinite
  carry : ∀ U, IsOpen U → F ⊆ U → {n | n ∈ A ∧ x n ∉ U}.Finite

namespace Carrier

variable {x : ℕ → X}

instance : Nonempty (Carrier x) :=
  ⟨⟨univ, univ, isClosed_univ, infinite_univ,
    fun _ _ h ↦ finite_empty.subset fun _ hn ↦ (hn.2 (h (mem_univ _))).elim⟩⟩

/-- Decreasing carriers on strictly almost decreasing sets of indices. -/
@[expose] def Below (s t : Carrier x) : Prop :=
  s.F ⊆ t.F ∧ s.A ⊆* t.A ∧ (t.A \ s.A).Infinite

/-- A carrier is nonempty even when the sequence misses it altogether. -/
theorem nonempty (s : Carrier x) : s.F.Nonempty :=
  Large.nonempty (x := x) ⟨_, s.inf, s.carry⟩


/-- Two incompatible refinements of the same carrier. -/
theorem fork [CompactSpace X]
    (h : ∀ y, ∀ φ : ℕ → ℕ, StrictMono φ → ¬ Tendsto (x ∘ φ) atTop (𝓝 y))
    (s : Carrier x) : ∃ b : Bool → Carrier x, (∀ i, (b i).F ⊆ s.F ∧ (b i).A ⊆ s.A) ∧
      Disjoint (b false).F (b true).F := by
  classical
  let e : ℕ → ℕ := Nat.nth (· ∈ s.A)
  have he : StrictMono e := Nat.nth_strictMono s.inf
  have hem : ∀ n, e n ∈ s.A := Nat.nth_mem_of_infinite s.inf
  have hi : Large (x ∘ e) s.F :=
    ⟨univ, infinite_univ, fun U ho hu ↦
      ((s.carry U ho hu).preimage he.injective.injOn).subset fun n hn ↦ ⟨hem n, hn.2⟩⟩
  have hx (y : X) (φ : ℕ → ℕ) (hp : StrictMono φ) :
      ¬ Tendsto ((x ∘ e) ∘ φ) atTop (𝓝 y) := h y (e ∘ φ) (he.comp hp)
  have lift (G : Set X) (hc : IsClosed G) (hg : Large (x ∘ e) G) :
      ∃ t : Carrier x, t.F = G ∧ t.A ⊆ s.A := by
    obtain ⟨B, hb, hbc⟩ := hg
    refine ⟨⟨G, e '' B, hc, hb.image he.injective.injOn, ?_⟩, rfl, ?_⟩
    · intro U ho hu
      refine ((hbc U ho hu).image e).subset ?_
      rintro _ ⟨⟨n, hn, rfl⟩, hnu⟩
      exact ⟨n, ⟨hn, hnu⟩, rfl⟩
    · rintro _ ⟨n, _, rfl⟩
      exact hem n
  obtain ⟨G, hg, hgc, hgl, H, hh, hhc, hhl, hd⟩ := split hx s.closed hi
  obtain ⟨s₀, rfl, hs⟩ := lift G hgc hgl
  obtain ⟨s₁, rfl, ht⟩ := lift H hhc hhl
  refine ⟨fun i ↦ if i then s₁ else s₀, ?_, hd⟩
  rintro (_ | _)
  · exact ⟨hg, hs⟩
  · exact ⟨hh, ht⟩

/-- A decreasing system of carriers has a common point. -/
theorem intersection [CompactSpace X] {I : Type*} [LinearOrder I] [Nonempty I]
    (t : I → Carrier x) (ht : ∀ i j, i < j → Below (t j) (t i)) :
    (⋂ i, (t i).F).Nonempty := by
  refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_
    (fun i ↦ (t i).nonempty) (fun i ↦ (t i).closed.isCompact) (fun i ↦ (t i).closed)
  intro i j
  rcases lt_trichotomy i j with h | rfl | h
  · exact ⟨j, (ht i j h).1, subset_rfl⟩
  · exact ⟨i, subset_rfl, subset_rfl⟩
  · exact ⟨i, subset_rfl, (ht j i h).1⟩

end Carrier

end TopologyByExample.CompactSplitting
