/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceCover
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SeparationMore

/-!
# Scattered fans with discrete fibres

All sites are isolated, and adding all sites above a given level
to a set makes it open. Every subset is therefore a Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space

variable {X F : Type} [TopologicalSpace F] [DiscreteTopology F] (M : Data X F)

theorem all_gdelta (A : Set M.Space) : IsGδ A := by
  let U (n : ℕ) := {p | p ∈ A ∨ ∃ u a, p = site u a ∧ n ≤ u.2}
  have ho (n : ℕ) : IsOpen (U n) := by
    refine isOpen_iff.mpr ⟨fun _ ↦ isOpen_discrete _, fun x h ↦ ⟨n, ?_⟩, fun d h ↦ ⟨n, ?_⟩⟩
    · rintro (y | e | ⟨u, a⟩) hp
      · exact (tip_row.mp hp).symm ▸ h
      · exact (limit_row hp).elim
      exact Or.inr ⟨u, a, rfl, hp.2⟩
    rintro (y | e | ⟨u, a⟩) hp
    · exact (tip_ray hp).elim
    · exact (limit_ray.mp hp).symm ▸ h
    exact Or.inr ⟨u, a, rfl, hp.2.1⟩
  refine isGδ_iff_eq_iInter_nat.mpr ⟨U, ho, Subset.antisymm
    (fun _ hp ↦ mem_iInter.mpr fun _ ↦ Or.inl hp) ?_⟩
  intro p hp
  rcases mem_iInter.mp hp 0 with ha | ⟨u, a, rfl, _⟩
  · exact ha
  rcases mem_iInter.mp hp (u.2 + 1) with ha | ⟨v, b, he, hn⟩
  · exact ha
  cases he
  exact (Nat.not_succ_le_self _ hn).elim

theorem gdelta : GDeltaSpace M.Space := ⟨fun {_} _ ↦ M.all_gdelta _⟩

theorem scattered : ScatteredSpace M.Space := by
  constructor
  intro D hd
  have hs : D ⊆ M.special := by
    rintro (x | d | ⟨u, a⟩) hp
    · exact M.tip_special _
    · exact M.limit_special _
    obtain ⟨_, ⟨h, _⟩, hne⟩ := preperfect_iff_nhds.mp hd _ hp _
      ((M.singleton_open u a).mem_nhds rfl)
    exact (hne h).elim
  refine eq_empty_of_forall_notMem fun p hp ↦ ?_
  obtain ⟨V, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp M.special_discrete p (hs hp)
  have hv : p ∈ V := (show p ∈ V ∩ M.special from he.symm ▸ mem_singleton p).1
  obtain ⟨q, ⟨hq, hq'⟩, hne⟩ := preperfect_iff_nhds.mp hd _ hp _ (ho.mem_nhds hv)
  exact hne (mem_singleton_iff.mp (he ▸ (show q ∈ V ∩ M.special from ⟨hq, hs hq'⟩)))

end TopologyByExample.SplitSequences.Data
