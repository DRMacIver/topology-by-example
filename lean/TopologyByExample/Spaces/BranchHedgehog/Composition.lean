/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Cycles
public import TopologyByExample.Theorems.BranchHedgehog.CompositionFamilies

/-!
# Joint discontinuity of compact-open composition

Both exchange families consist of involutions converging to
the identity. Their composites and the squares of the three-arm
cycles move points of a convergent sequence outside a fixed
neighbourhood of its compact closure. It follows that neither
the group nor the full space of self-maps is compactly generated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

/-- The compact-open topology on the homeomorphism group of the hedgehog. -/
local instance compositionTopology : TopologicalSpace (Space ≃ₜ Space) :=
  compactOpenHomeoTopology Space

open Exchanges

private def from_tip (i : ℕ) := tip [i + 1]

private theorem from_misses (i : ℕ) : watch id (from_tip i) = 0 := by
  rw [from_tip, tip, watch_arm]
  apply along_off
  rintro ⟨n, hn⟩
  have hn' : n = 1 := by simpa using congrArg List.length hn
  subst n
  simp [cut] at hn

private theorem obstruction {r : Indices → C(Space, Space)}
    (hr : ∀ᶠ j in F, r j (tip (source j)) = tip (target j)) :
    ¬ Tendsto r F (𝓝 (ContinuousMap.id Space)) := by
  intro h
  rw [ContinuousMap.tendsto_nhds_compactOpen] at h
  let K := insert root (range from_tip)
  let U := {x : Space | watch id x < 1}
  have hk : IsCompact K :=
    ((children_converge []).comp (tendsto_add_atTop_nat 1)).isCompact_insert_range
  have hu : IsOpen U := isOpen_lt (continuous_watch _) continuous_const
  have hs : K ⊆ U := by
    rintro _ (rfl | ⟨i, rfl⟩)
    · simp [U]
    simp [U, from_misses]
  have ht := hr.and (h K hk U hu (fun _ hx ↦ hs hx))
  simp only [F, eventually_curry_iff] at ht
  obtain ⟨i, hi⟩ := ht.exists
  obtain ⟨k, hk'⟩ := hi.exists
  obtain ⟨n, hn⟩ := hk'.exists
  let j : Indices := (i, k, n)
  have he := hn.2 (show tip (source j) ∈ K from mem_insert_of_mem _ (mem_range_self i))
  rw [hn.1] at he
  exact (watch_tip id n).not_lt he

theorem composition_fails :
    ¬ ContinuousAt (fun p : (Space ≃ₜ Space) × (Space ≃ₜ Space) ↦ p.1.trans p.2)
      (Homeomorph.refl Space, Homeomorph.refl Space) := by
  intro hc
  have h : Tendsto (fun j ↦ (first j).trans (second j)) F (𝓝 (Homeomorph.refl Space)) :=
    hc.tendsto.comp (first_limit.prodMk_nhds second_limit)
  rw [nhds_induced, tendsto_comap_iff] at h
  exact obstruction (r := fun j ↦ ((first j).trans (second j)).toContinuousMap)
    (Eventually.of_forall final_tip) h

theorem square_failure :
    ¬ ContinuousAt (fun e : Space ≃ₜ Space ↦ e.trans e) (Homeomorph.refl Space) := by
  intro hc
  have h := hc.tendsto.comp cycle_limit
  rw [nhds_induced, tendsto_comap_iff] at h
  exact obstruction (r := fun j ↦ ((cycle j).trans (cycle j)).toContinuousMap) twice h

theorem not_generated :
    ¬ CompactlyGeneratedSpace (Space ≃ₜ Space) ∧ ¬ CompactlyGeneratedSpace C(Space, Space) := by
  have hf : Continuous (fun e : Space ≃ₜ Space ↦ e.toContinuousMap) := continuous_induced_dom
  constructor
  · intro hg
    apply square_failure
    suffices Continuous (fun e : Space ≃ₜ Space ↦ e.trans e) from this.continuousAt
    rw [continuous_induced_rng]
    exact composition_families hf hf
  intro hg
  have hc : Continuous (fun f : C(Space, Space) ↦ f.comp f) :=
    composition_families continuous_id continuous_id
  apply square_failure
  suffices Continuous (fun e : Space ≃ₜ Space ↦ e.trans e) from this.continuousAt
  rw [continuous_induced_rng]
  exact hc.comp hf

end TopologyByExample.BranchHedgehog
