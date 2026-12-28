/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointForks
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.CompactClosedRefinements
public import TopologyByExample.Theorems.CountableCompactSubsets
import TopologyByExample.Theorems.DeltaSetSpaceLocal

/-!
# Compact subsets in T₁ cut-point spaces

Compact-boundedness supplies one compact set meeting all the interiors
of a binary tree of nested bands. Their traces are nonempty closed sets
and each splits into two disjoint refinements. This rules out both the
Δ property and σ-discreteness on the compact subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.CutPointSpace

variable {X : Type*} [TopologicalSpace X] [T1Space X] [CutPointSpace X]

/-- Some compact subspace is neither a Δ-space nor σ-discrete. -/
theorem compact_obstruction (h : CompactBoundedSpace X) :
    ∃ K : Set X, IsCompact K ∧ ¬(DeltaSetSpace K ∨ SigmaDiscreteSpace K) := by
  obtain ⟨F, ⟨A, ha⟩, hf⟩ := closed_bands (X := X)
  have step (s : F) : ∃ p : Bool → F, (∀ i, (p i).val ⊆ s.val) ∧
      Disjoint (p false).val (p true).val := by
    obtain ⟨B, hb, C, hc, hs, ht, hd⟩ := (hf _ s.property).2.2
    refine ⟨Bool.rec ⟨B, hb⟩ ⟨C, hc⟩, fun i ↦ ?_, hd⟩
    cases i
    · exact hs
    exact ht
  choose b hb hd using step
  let T (w : List Bool) : F := w.foldr (fun i s ↦ b s i) ⟨A, ha⟩
  obtain ⟨f, hsur⟩ := exists_surjective_nat (List Bool)
  obtain ⟨K, hk, hm⟩ := h (fun n ↦ interior (T (f n)).val) (fun _ ↦ isOpen_interior)
    (fun n ↦ (hf _ (T (f n)).property).2.1)
  refine ⟨K, hk, fun he ↦ ?_⟩
  have := isCompact_iff_compactSpace.mp hk
  let C (w : List Bool) : Set K := Subtype.val ⁻¹' (T w).val
  refine CompactRefinements.no_family C he
    (fun w ↦ (hf _ (T w).property).1.preimage continuous_subtypeVal) ?_ ?_
  · intro w
    obtain ⟨n, rfl⟩ := hsur w
    obtain ⟨x, hx, hxK⟩ := hm n
    exact ⟨⟨x, hxK⟩, show x ∈ (T (f n)).val from interior_subset hx⟩
  intro w x
  have hs (i : Bool) : C (i :: w) ⊆ C w := preimage_mono (hb (T w) i)
  by_cases ht : x ∈ C (false :: w)
  · exact ⟨true :: w, hs true, fun hxt ↦ disjoint_left.mp (hd (T w)) ht hxt⟩
  exact ⟨false :: w, hs false, ht⟩

/-- Compact-bounded T₁ cut-point spaces cannot be Δ-spaces. -/
theorem not_delta_of_compactBounded (h : CompactBoundedSpace X) : ¬DeltaSetSpace X := by
  obtain ⟨K, -, hn⟩ := compact_obstruction h
  exact fun hd ↦ hn (.inl (hd.subtype K))

/-- Compact-bounded T₁ cut-point spaces cannot be σ-discrete. -/
theorem not_sigmaDiscrete_of_compactBounded (h : CompactBoundedSpace X) :
    ¬SigmaDiscreteSpace X := by
  obtain ⟨K, -, hn⟩ := compact_obstruction h
  intro hd
  exact hn (.inr (SigmaDiscreteSpace.of_injective
    (continuous_subtypeVal (p := (· ∈ K))) Subtype.val_injective))

/-- Compact-bounded T₁ cut-point spaces contain uncountable compact sets. -/
theorem uncountable_compact (h : CompactBoundedSpace X) : ¬CompactSetsCountable X := by
  obtain ⟨K, hk, hn⟩ := compact_obstruction h
  intro hc
  have : Countable K := (hc K hk).to_subtype
  exact hn (.inr SigmaDiscreteSpace.of_countable)

end TopologyByExample.CutPointSpace
