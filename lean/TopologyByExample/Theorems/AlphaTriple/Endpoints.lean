/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Tails
public import TopologyByExample.Theorems.AlphaTriple.Hits
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Optimality for the matrix and the two end cases

A matrix constructed with the three bounds attains all compatible
rules. A non-tall hit ideal makes every rule requiring infinitely
many successes impossible. The full triple is attained if a single
converging set contains the entire space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Triple

open Choice Timing PowerMatrices

variable {X : Type*} [TopologicalSpace X] {x : X} {B H T : Set (Set ℕ)}

/-- The constructed matrix realizes every compatible rule. -/
theorem Built.optimal {m : Data} {p : Ultrafilter ℕ} (h : Built m p B H T) :
    Optimal (corner m) B H T :=
  ⟨h.displays, fun _ ↦ h.four.out _, h.tails, h.infiniteHits⟩

/-- A non-tall hit ideal leaves only rules admitting finite sets of
successful indices. This makes every realization optimal. -/
theorem Displays.optimal_of_not_tall (hd : Displays x B H T) (ht : ¬ Tall T) :
    Optimal x B H T := by
  have hc := hd.nested
  have hn : ¬ Tall H := by
    intro h
    apply ht
    intro A ha
    obtain ⟨L, hl, hi, hm⟩ := h _ ha
    exact ⟨L, hl, hi, hc.second hm⟩
  refine ⟨hd, fun h ↦ (ht h).elim, fun P hp ↦ ?_, fun P hp ↦ ?_⟩
  · rcases hp with ⟨E, he, hf⟩ | ⟨he, -⟩
    · exact tails_finite he hf
    exact (hn fun A ha ↦ ⟨A, Subset.rfl, ha, he.symm ▸ mem_univ _⟩).elim
  · by_cases he : ∃ E, P E ∧ E.Finite
    · obtain ⟨E, he, hf⟩ := he
      exact infinite_finite he hf
    exfalso
    apply hn
    refine ((mixed_infinite hc.infinite hc.hit).mp ?_).1
    intro g b hb
    obtain ⟨M, hm, L, hl, E, hE, hw⟩ := hp g b hb
    exact ⟨M, hm, L, hl, E, fun hf ↦ he ⟨E, hE, hf⟩, hw⟩

/-- When every subset converges, every nonempty rule can be met.
The existence of a disjoint array then gives the full triple. -/
theorem full_optimal (hu : Converges x univ) {s : ℕ → Set X} (hs : Rows x s)
    (hd : Pairwise (Disjoint on s)) : Optimal x univ univ univ := by
  have he (q : Portion) {t} (ht : Rows x t) : rowIdeal q x t = univ := by
    apply rowIdeal.full_iff_takes.mpr
    exact ⟨univ, hu, fun n ↦ (q.takes_self (ht n).2.1).mono (subset_univ _)⟩
  refine ⟨⟨s, hs, hd, he _ hs, he _ hs, he _ hs⟩, fun _ ↦ ?_,
    fun P hp ↦ ?_, fun P hp t ht ↦ ?_⟩
  · apply four_iff_tall.mpr
    intro t ht _
    rw [he _ ht]
    exact fun A ha ↦ ⟨A, Subset.rfl, ha, mem_univ _⟩
  · refine staticTails_iff.mpr fun t ht _ ↦ ?_
    rw [he _ ht]
    rcases hp with ⟨E, hE, -⟩ | ⟨-, hp⟩
    · exact ⟨E, mem_univ _, hE⟩
    obtain ⟨E, hE, -⟩ := hp (fun _ ↦ ∅) (fun _ ↦ mem_univ _)
      (fun _ _ _ ↦ disjoint_empty _)
    exact ⟨E, mem_univ _, hE⟩
  · obtain ⟨-, -, -, -, E, hE, -⟩ := hp (fun _ ↦ 0) (fun _ ↦ ∅) fun _ ↦ mem_univ _
    rw [he _ ht]
    exact ⟨E, mem_univ _, hE⟩

end TopologyByExample.Alpha.Triple
