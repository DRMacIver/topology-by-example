/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxSplitting
public import TopologyByExample.Spaces.BranchBoxDecision

/-!
# Disjoint tests for the rows of a fan in a branch power

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open PiNat

/-- In every neighbourhood of a branch one may take a complete word class. -/
theorem inside {a : Branch} {U : Set Branch} (h : U ∈ 𝓝 a) (k : ℕ) :
    ∃ n ≥ k, ∀ b, word b n = word a n → b ∈ U := by
  obtain ⟨m, hm⟩ := contains_cylinder h
  obtain ⟨M, hM⟩ := ((finite_Iio m).image a).bddAbove
  refine ⟨max k (max m (M + 1)), le_max_left _ _, fun b hb ↦ hm ?_⟩
  refine mem_cylinder_iff.mpr fun i hi ↦ ?_
  have hi' : a i ≤ M := hM (mem_image_of_mem _ hi)
  have e := DFunLike.congr_fun hb i
  rw [value, value] at e
  split_ifs at e <;> omega

/-- The first true bit in row m occurs at position k. -/
def first (m k : ℕ) (t : Bits) : Prop := ∀ j ≤ k, t (Nat.pair m j) = decide (j = k)

theorem first_open (m k : ℕ) : IsOpen {t | first m k t} := by
  have he : {t | first m k t} =
      ⋂ j ∈ Finset.range (k + 1), {t : Bits | t (Nat.pair m j) = decide (j = k)} := by
    ext t
    simp [first]
  rw [he]
  refine isOpen_biInter_finset fun j _ ↦ ?_
  have hc : Continuous (fun t : Bits ↦ t (Nat.pair m j)) := continuous_apply _
  exact (isOpen_discrete ({decide (j = k)} : Set Bool)).preimage hc

theorem first_unique {m k l : ℕ} {t : Bits} (hk : first m k t) (hl : first m l t) :
    k = l := by
  rcases lt_trichotomy k l with h | h | h
  · have e := (hk k le_rfl).symm.trans (hl k h.le)
    simp [h.ne] at e
  · exact h
  have e := (hl l le_rfl).symm.trans (hk l h.le)
  simp [h.ne] at e

theorem first_all (d : ℕ → ℕ) : ∃ t : Bits, ∀ m, first m (d m) t := by
  refine ⟨fun n ↦ decide (n.unpair.2 = d n.unpair.1), fun m j _ ↦ ?_⟩
  simp

namespace Copy

variable (E : Copy)

/-- Nonempty word classes on the Cantor copy contained in a given cell. -/
def cell (m k n : ℕ) (w : Word) :=
  k ≤ n ∧ (∃ t, word (E.code t) n = w) ∧ ∀ t, word (E.code t) n = w → first m k t

theorem find_cell {t : Bits} {m k : ℕ} (ht : first m k t) :
    ∃ n, E.cell m k n (word (E.code t) n) := by
  have hh := (first_open m k).mem_nhds ht
  rw [(E.cont.isClosedEmbedding E.inj).isEmbedding.isInducing.nhds_eq_comap] at hh
  obtain ⟨U, hu, hs⟩ := mem_comap.mp hh
  obtain ⟨n, hn, h⟩ := inside hu k
  exact ⟨n, hn, ⟨t, rfl⟩, fun u he ↦ hs (h (E.code u) he)⟩

theorem misses (a : Branch) (m : ℕ) :
    ∀ᶠ k in atTop, ∀ n, ¬E.cell m k n (word a n) := by
  by_cases ha : a ∈ range E.code
  · obtain ⟨t, rfl⟩ := ha
    by_cases h : ∃ k, first m k t
    · obtain ⟨j, hj⟩ := h
      filter_upwards [eventually_gt_atTop j] with k hk n hn
      exact hk.ne (first_unique hj (hn.2.2 t rfl))
    exact Eventually.of_forall fun k n hn ↦ h ⟨k, hn.2.2 t rfl⟩
  obtain ⟨M, _, h⟩ := inside ((isCompact_range E.cont).isClosed.isOpen_compl.mem_nhds ha) 0
  filter_upwards [eventually_ge_atTop M] with k hk n hn
  obtain ⟨t, ht⟩ := hn.2.1
  exact h _ (earlier (hk.trans hn.1) ht) (mem_range_self _)

end Copy

end TopologyByExample.BranchBox
