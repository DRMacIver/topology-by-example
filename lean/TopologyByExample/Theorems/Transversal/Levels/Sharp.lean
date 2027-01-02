/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Levels.Examples
public import TopologyByExample.Theorems.Transversal.Levels.Bounds
import TopologyByExample.Cardinals.Inequalities

/-!
# Attaining the lower bounds on compact spaces

An unbounded family of at most 𝔟 functions with eventually different
selections gives a compact witness of the least possible size and rank.
The bounds on the nonisolated points and their pseudocharacter are attained
in every open neighbourhood of the point of failure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.TransversalLevels

open Cardinals CardinalCharacteristics

/-- The whole space is a compact set with a one-element outer base. -/
private theorem compact_type {X : Type*} [TopologicalSpace X] [CompactSpace X] :
    PointwiseCountableType X :=
  fun x ↦ ⟨univ, mem_univ x, isCompact_univ, by rw [nhdsSet_univ]; infer_instance⟩

variable {X : Type} [TopologicalSpace X]

/-- The global lower bounds apply in particular to compact Hausdorff spaces. -/
theorem compact_bounds [CompactSpace X] [T2Space X] (hn : ¬FullTransversalDichotomy X) :
    boundingNumber ≤ pseudocharacter ↥(cbDerivedSet (univ : Set X)) ∧
    boundingNumber ≤ #(cbDerivedSet (univ : Set X)) ∧
    boundingNumber ≤ #X ∧ (cbDerivedSetIter 2 (univ : Set X)).Nonempty := by
  simpa only [Cardinal.lift_id] using derived_bounds_of_failure compact_type hn

/-- The full dichotomy fails precisely on the second derivative. -/
theorem CompactWitness.failure_locus {κ : Cardinal.{0}} (h : CompactWitness κ X) :
    {x : X | ¬FullAt x} = cbDerivedSetIter 2 univ := by
  obtain ⟨hc, ht, -, -, -, -, -, -, -, -, -, -, -, x, he, hn, -⟩ := h
  refine Subset.antisymm (fun y hy ↦ mem_second hy (mem_univ y) isCompact_univ ?_) ?_
  · rw [nhdsSet_univ]
    infer_instance
  rw [he]
  exact singleton_subset_iff.mpr hn

/-- Equality holds on every open neighbourhood of the bad point. -/
theorem CompactWitness.exact_at_failure (h : CompactWitness boundingNumber X)
    {x : X} (hn : ¬FullAt x) {U : Set X} (hu : IsOpen U) (hxu : x ∈ U) :
    pseudocharacter ↥(U ∩ cbDerivedSet univ) = boundingNumber ∧
    #(U ∩ cbDerivedSet univ : Set X) = boundingNumber := by
  obtain ⟨hc, ht, -, -, -, hd, -⟩ := h
  have he := local_bounds hn (mem_univ x) isCompact_univ
    (by rw [nhdsSet_univ]; infer_instance) hu hxu
  rw [Set.univ_inter, Cardinal.lift_id] at he
  have hb : #(U ∩ cbDerivedSet univ : Set X) ≤ boundingNumber :=
    (mk_le_mk_of_subset inter_subset_right).trans_eq hd
  exact ⟨((pseudocharacter_le_card _).trans (max_le aleph0_lt_boundingNumber.le hb)).antisymm
    he.1, hb.antisymm he.2⟩

/-- The first derivative has pseudocharacter and character exactly 𝔟. -/
theorem CompactWitness.exact_derived (h : CompactWitness boundingNumber X) :
    pseudocharacter ↥(cbDerivedSet (univ : Set X)) = boundingNumber ∧
    character ↥(cbDerivedSet (univ : Set X)) = boundingNumber := by
  obtain ⟨hc, ht, -, -, -, hd, -, -, -, -, -, -, hn, -⟩ := h
  have hp := le_antisymm
    ((pseudocharacter_le_card _).trans (max_le aleph0_lt_boundingNumber.le hd.le))
    (compact_bounds hn).1
  exact ⟨hp, (derived_character compact_type).1.trans hp⟩

variable {S : Set (ℕ → ℕ)} (hs : #S ≤ boundingNumber) (hm : ∀ f ∈ S, StrictMono f)
    (hu : ∀ g : ℕ → ℕ, ∃ f ∈ S, ¬ (∀ᶠ n in atTop, f n ≤ g n))
    (hd : ∀ M : ℕ → Set ℕ, (∀ n, (M n).Infinite) →
      ∃ m : ℕ → ℕ, (∀ n, m n ∈ M n) ∧ ∀ f ∈ S, ∀ᶠ n in atTop, m n ≠ f n)

include hs hu in
/-- The assumed cardinal bound on the family is necessarily attained. -/
theorem family_size : #S = boundingNumber :=
  hs.antisymm ((unbounded hu).boundingNumber_le.trans mk_range_le)

include hs hm hu hd in
/-- The compact space realizes all lower bounds simultaneously. -/
theorem exists_sharp :
    ∃ (Y : Type) (_ : TopologicalSpace Y), CompactWitness boundingNumber Y ∧
      pseudocharacter ↥(cbDerivedSet (univ : Set Y)) = boundingNumber ∧
      character ↥(cbDerivedSet (univ : Set Y)) = boundingNumber := by
  obtain ⟨Y, t, hY⟩ := exists_compact hm hu hd
  rw [family_size hs hu] at hY
  exact ⟨Y, t, hY, hY.exact_derived⟩

end TopologyByExample.Alpha.TransversalLevels
