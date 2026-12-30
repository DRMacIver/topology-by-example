/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.LargeCovers
public import TopologyByExample.Spaces.BranchHedgehog.BinaryExits
public import TopologyByExample.Spaces.BranchHedgehog.Character
import all TopologyByExample.Theorems.CoverGames

/-!
# A k-cover with no smaller k-subcover than the continuum

For each binary branch use the sequence of first departures.
They converge to the root. Every compact set has an open
neighbourhood which contains just finitely many whole sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open Cardinal CoverGames

namespace Binary

/-- The tips of the arms indexed by the first departures from `r`. -/
def exits (r : Code) (n : ℕ) := tip (departure r n)

theorem exits_converge (r : Code) : Tendsto (exits r) atTop (𝓝 root) := by
  apply tendsto_root
  · intro v
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop v.length] with n hn
    have h : v ≠ departure r n := fun e ↦ (Nat.lt_succ_of_le hn).ne
      (by simpa using congrArg List.length e)
    simp [exits, tip, h]
  intro h
  apply tendsto_const_nhds.congr'
  filter_upwards [misses r h] with k hk
  exact (along_off h hk _).symm

/-- The root together with the tips at the first departures from `r`. -/
def witnesses (r : Code) : Set Space := insert root (range (exits r))

theorem contact (h : Code) (n : ℕ) :
    ∀ᶠ r in 𝓝 h, r ≠ h → ∃ m ≥ n, row (digits h) m ∈ witnesses r := by
  filter_upwards [nearby h n] with r hr hn
  obtain ⟨m, hm, k, he⟩ := hr hn
  exact ⟨m, hm, mem_insert_of_mem _ ⟨k, by simp [row, exits, he]⟩⟩

theorem cover_size :
    ∃ A : Set (Set Space), Legal .compact A ∧
      ∀ B ⊆ A, Covers .compact B → #B = 𝔠 := by
  have hc : #Code = 𝔠 := by
    rw [show #Code = _ from mk_arrow ℕ Bool, lift_id, lift_id, mk_bool, mk_nat]
    rfl
  obtain ⟨A, ha, hs⟩ := large_k_cover (fun i ↦ escape (digits i))
    contact (aleph0_lt_continuum.trans_eq hc.symm)
    (fun i ↦ (exits_converge i).isCompact_insert_range)
  refine ⟨A, ha, fun B hb ht ↦ le_antisymm ?_ (hc.symm.trans_le (hs B hb ht))⟩
  exact (mk_le_mk_of_subset (show B ⊆ {U | IsOpen U} from
    fun U hu ↦ ha.2.1 U (hb hu))).trans open_bound

theorem not_k_lindelof : ¬ CountableSubcover .compact Space := by
  intro h
  obtain ⟨A, ha, hs⟩ := cover_size
  obtain ⟨B, hb, hc, ht⟩ := h.out A ha
  exact aleph0_lt_continuum.not_ge
    ((hs B hb ht).symm.trans_le (le_aleph0_iff_set_countable.mpr hc))

end Binary

end TopologyByExample.BranchHedgehog
