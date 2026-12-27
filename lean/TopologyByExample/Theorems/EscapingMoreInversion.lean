/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreCompensation
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import Mathlib.Topology.Sets.Compacts

/-!
# Compact-open inversion and dense isolated points

If every infinite set of isolated points contains an injective sequence
converging in the space, noncompactness obstructs continuous inversion
whenever isolated points are dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set Topology TopologicalSpace Filter Function

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] {D : Set Y}

theorem discontinuous_inversion (hd : Dense D) (ho : ∀ x ∈ D, IsOpen {x})
    (hs : HasConvergingSequences D) (hc : ¬ CompactSpace Y) :
    let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
    ¬Continuous (fun h : Y ≃ₜ Y ↦ h.symm) := by
  intro inst hinv
  obtain ⟨a, p, U, hi, ha, ht, hu, hU, hf⟩ := sheltered_sequence hd hc hs
  choose H shiftH escapesH fixesH using fun t : ℕ × Compacts Y ↦
    compensated_shift hs ho ht hi ha hU (hf t.2 t.2.isCompact) t.1
  have hlim : Tendsto H atTop (𝓝 (Homeomorph.refl Y)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro C hC V hv hV
    have key : ∀ᶠ k in atTop, a k ∈ C → a (k + 1) ∈ V := by
      by_cases hp : p ∈ V
      · exact ((ht.comp (tendsto_add_atTop_nat 1)).eventually
          (hv.mem_nhds hp)).mono fun _ e _ ↦ e
      have hn : p ∈ Cᶜ := fun he ↦ hp (hV he)
      exact (ht.eventually (hC.isClosed.isOpen_compl.mem_nhds hn)).mono fun _ e h ↦ (e h).elim
    obtain ⟨N, hN⟩ := eventually_atTop.mp key
    filter_upwards [eventually_ge_atTop (N, (⟨C, hC⟩ : Compacts Y))] with t he y hy
    change H t y ∈ V
    by_cases h : y ∈ range (fun n ↦ a (n + t.1))
    · obtain ⟨k, rfl⟩ := h
      rw [shiftH, Nat.add_right_comm]
      exact hN _ (he.1.trans (Nat.le_add_left _ _)) hy
    rw [fixesH t y (he.2 hy) h]
    exact hV hy
  have hl := (hinv.tendsto (Homeomorph.refl Y)).comp hlim
  change Tendsto _ _ (𝓝 (Homeomorph.refl Y)) at hl
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hl
  obtain ⟨t, h⟩ := (hl _ ht.isCompact_insert_range U hu hU).exists
  exact escapesH t (h (mem_insert_of_mem _ (mem_range_self t.1)))

theorem compact_open_iff (hd : Dense D) (ho : ∀ x ∈ D, IsOpen {x})
    (hs : HasConvergingSequences D) : CompactOpenHomeoGroup Y ↔ CompactSpace Y := by
  constructor
  · intro h
    exact of_not_not fun hc ↦ discontinuous_inversion hd ho hs hc h.continuous_symm
  intro h
  exact HomeoGroups.compact_t2_compactOpenHomeoGroup

end TopologyByExample.IsolatedSequences
