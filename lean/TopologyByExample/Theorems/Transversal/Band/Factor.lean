/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Topology
public import TopologyByExample.Theorems.Transversal.Band.Full
public import TopologyByExample.Theorems.Transversal.Band.Partial
public import TopologyByExample.Theorems.Transversal.Product.Unrestricted
public import TopologyByExample.Theorems.Transversal.Submatrix
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Both dichotomies in the space defined by the scale

No disjointness hypothesis is needed in the full dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

variable {f : BoundingIndex → ℕ → ℕ}

/-- In the scale topology, full selection across all thinnings gives
a single converging set containing almost all of every row. -/
theorem all_rows (hf : Fast f) {s : ℕ → Set D}
    (hs : @Rows D (top f) origin s) (ht : @HasFull D (top f) origin s) :
    ∃ B, @Converges D (top f) origin B ∧ ∀ n, (s n \ B).Finite := by
  let := top f
  have hh : ∀ j : ℕ → ℕ, Injective j → ∀ t : ℕ → Set D,
      (∀ n, t n ⊆ s (j n) ∧ (t n).Infinite) →
      ∃ A, Good f A ∧ ∀ n, (t n ∩ A).Nonempty := by
    intro j hj t ht'
    have hu : HasFull origin (s ∘ j) := ht.reindex hs hj fun _ ↦ Subset.rfl
    obtain ⟨A, ha, hm⟩ := hu t (fun i ↦ (ht' i).1) (fun i ↦ (ht' i).2)
    exact ⟨A, converges_iff.mp ha, fun n ↦ hm n (mem_univ _)⟩
  obtain ⟨B, hb, he⟩ := full_of_fast hf (fun r ↦ converges_iff.mp (hs r).2.2) hh
  exact ⟨B, hb.converges, he⟩

theorem unrestricted (hf : Fast f) : @UnrestrictedFullTransversalDichotomy D (top f) := by
  let := top f
  constructor
  intro x s hs ht
  by_cases hx : x = origin
  · subst x
    obtain ⟨A, ha, he⟩ := all_rows hf hs ht
    exact ⟨A, ha, infinite_univ.mono fun i _ ↦ he i⟩
  exact ((hs 0).2.1 (((hs 0).2.2 _ ((isolated f x hx).mem_nhds rfl)).of_sdiff
    (finite_singleton x))).elim

theorem partialDichotomy (hf : Fast f) : @PartialTransversalDichotomy D (top f) := by
  let := top f
  apply (partial_iff_at (isolated f)).mpr
  intro s hs _ ht
  have he : ∀ t : ℕ → Set D, (∀ i, t i ⊆ s i ∧ (t i).Infinite) →
      ∃ A, Good f A ∧ {i | (t i ∩ A).Nonempty}.Infinite := by
    intro t h
    obtain ⟨A, ha, hm⟩ := ht _ (fun i ↦ (h i).1) (fun i ↦ (h i).2)
    exact ⟨A, converges_iff.mp ha, hm⟩
  obtain ⟨A, ha, hm⟩ := partial_of_fast hf s (fun i ↦ (hs i).2.1)
    (fun i ↦ converges_iff.mp (hs i).2.2) he
  exact ⟨A, ha.converges, hm⟩

end TopologyByExample.Alpha.Transversal.Band
