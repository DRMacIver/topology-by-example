/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedSupports
public import TopologyByExample.Theorems.PolarizedSufficient
public import TopologyByExample.Theorems.EventualGroupable
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Winning strategies give polarized partitions

The finite-history argument for compact covers also applies to ω-covers.
We use it to get a splitting of any given sequence of finite blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A winning strategy for finite responses to ω-covers gives selections
that catch each finite set at every sufficiently late inning. -/
theorem eventuallyCatches (h : Wins .omega .fin .history X) : EventuallyCatches X := by
  classical
  intro U hu
  obtain ⟨F, he, hw⟩ := h.out
  let I (n) := Fin (n + 1)
  let play (n : ℕ) (i : I n) (a : I n → I n) (j : ℕ) :=
    if h : j < i.val then U (a ⟨j, h.trans i.isLt⟩).val else U n
  let V (n : ℕ) := ⋃ i : I n, ⋃ a : I n → I n, F (play n i a) i.val
  have hs (n : ℕ) (i : I n) (a : I n → I n) :
      F (play n i a) i.val ⊆ U n ∧ (F (play n i a) i.val).Finite := by
    have hl (j : ℕ) : Legal .omega (play n i a j) := by
      unfold play
      split <;> exact hu _
    obtain ⟨hsub, hf⟩ := (hw _ hl).1 i.val
    exact ⟨by simpa [play] using hsub, hf⟩
  refine ⟨V, fun n ↦ ⟨iUnion_subset fun i ↦ iUnion_subset fun a ↦ (hs n i a).1,
    finite_iUnion fun i ↦ finite_iUnion fun a ↦ (hs n i a).2⟩, fun K hk ↦ ?_⟩
  by_contra hn
  obtain ⟨φ, hφ, hmiss⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
  obtain ⟨W, hv, hkw⟩ := (hw (U ∘ φ) fun _ ↦ hu _).2 K hk
  obtain ⟨m, hm⟩ := mem_iUnion.mp hv
  let i : I (φ m) := ⟨m, Nat.lt_succ_of_le (hφ.id_le m)⟩
  let a : I (φ m) → I (φ m) := fun j ↦
    ⟨min (φ j.val) (φ m), Nat.lt_succ_of_le (min_le_right ..)⟩
  have eq : F (U ∘ φ) m = F (play (φ m) i a) m := by
    apply he
    intro j hj
    rcases (show j ≤ m from hj).eq_or_lt with rfl | hj
    · simp [play, i]
    simp [play, i, hj, a, min_eq_left (hφ.monotone hj.le)]
  exact hmiss m ⟨W, mem_iUnion₂.mpr ⟨i, a, eq ▸ hm⟩, hkw⟩

/-- Eventual finite selections imply the polarized partition relation. -/
theorem EventuallyCatches.polarized (h : EventuallyCatches X) : Polarized X := by
  refine sufficient (omega_menger_of ?_) h.splits
  intro U hu
  obtain ⟨V, hv, hc⟩ := h U hu
  refine ⟨V, hv, fun F hF ↦ ?_⟩
  obtain ⟨n, u, hu', hs⟩ := (hc F hF).exists
  exact ⟨u, mem_iUnion.mpr ⟨n, hu'⟩, hs⟩

/-- A winning strategy for finite responses to ω-covers suffices. -/
theorem strategic (h : Wins .omega .fin .history X) : Polarized X :=
  (eventuallyCatches h).polarized

/-- A winning strategy for finite responses to compact covers suffices. -/
theorem strategic_compact (h : Wins .compact .fin .history X) : Polarized X := by
  apply EventuallyCatches.polarized
  intro U hu
  obtain ⟨V, hv, hc⟩ := (EventualCompactSelection.of_strategy h).omega_selection U hu
  exact ⟨V, hv, fun F hF ↦ by simpa only [hF.coe_toFinset] using hc hF.toFinset⟩

end TopologyByExample.PolarizedCovers
