/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinPatterns

/-!
# Reducing covers of powers to countably many tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

variable {I J M ι : Type} {N : Set (Set M)}

/-- The portion tested by a row pattern over a network member. -/
def region (d : N × Finset J) (T L : Set (J × I)) : Set (M × Power I J) :=
  {z | z.1 ∈ d.1.val ∧ Agree (pattern z.2 d.2) T L}

theorem region_window (d : N × Finset J) (x : Power I J) (A : Set I) :
    region d (pattern x d.2) (↑d.2 ×ˢ A) ⊆ d.1.val ×ˢ window x d.2 A := by
  rintro ⟨m, y⟩ ⟨hm, hy⟩
  refine ⟨hm, fun j hj i hi ↦ ?_⟩
  have h := hy (j, i) ⟨hj, hi⟩
  exact ⟨fun hv ↦ (h.mp ⟨hj, hv⟩).2, fun hv ↦ (h.mpr ⟨hj, hv⟩).2⟩

theorem region_mask (d : N × Finset J) (x : Power I J) (m : M) (hm : m ∈ d.1.val)
    {L S : Set (J × I)} (hl : L ⊆ S) :
    (m, x) ∈ region d (pattern (mask S x) d.2) L := by
  refine ⟨hm, fun p hp ↦ ?_⟩
  exact ⟨fun h ↦ ⟨h.1, h.2, hl hp⟩, fun h ↦ ⟨h.1, h.2.1⟩⟩

/-- A request is viable if some countable set of tests on those rows
places it inside a single member of the cover. -/
def viable (U : ι → Set (M × Power I J)) (d : N × Finset J) (T : Set (J × I)) : Prop :=
  ∃ (i : ι) (L : Set (J × I)), L.Countable ∧ region d T L ⊆ U i

/-- Choose a common countable set of cells large enough to handle all
viable finite requests within those cells. -/
theorem handle [Countable J] [Nonempty ι] (hn : N.Countable) (U : ι → Set (M × Power I J)) :
    ∃ (S : Set (J × I)) (E : Set ι), S.Countable ∧ E.Countable ∧
      ∀ (d : N × Finset J) (x : Power I J) (m : M), m ∈ d.1.val →
        viable U d (pattern (mask S x) d.2) → ∃ i ∈ E, (m, x) ∈ U i := by
  have : Countable N := hn.to_subtype
  have h (d : N × Finset J) (T : Set (J × I)) :
      ∃ (i : ι) (L : Set (J × I)), L.Countable ∧ (viable U d T → region d T L ⊆ U i) := by
    by_cases hv : viable U d T
    · obtain ⟨i, L, hl, hs⟩ := hv
      exact ⟨i, L, hl, fun _ ↦ hs⟩
    exact ⟨Classical.arbitrary ι, ∅, countable_empty, fun hc ↦ (hv hc).elim⟩
  choose idx L hl hs using h
  obtain ⟨S, hc, ht⟩ := close L hl
  let P := {t : Set (J × I) | t.Finite ∧ t ⊆ S}
  have : Countable P := (countable_ofPred_finite_subset hc).to_subtype
  let code (v : (N × Finset J) × P) := idx v.1 v.2.val
  refine ⟨S, range code, hc, countable_range _, fun d x m hm hv ↦ ?_⟩
  let T := pattern (mask S x) d.2
  have hT : T ⊆ S := fun _ h ↦ h.2.2
  have hf : T.Finite := pattern_finite _ _
  exact ⟨idx d T, mem_range_self (f := code) (d, ⟨T, hf, hT⟩),
    hs d T hv (region_mask d x m hm (ht d T hf hT))⟩

end TopologyByExample.Leptin
