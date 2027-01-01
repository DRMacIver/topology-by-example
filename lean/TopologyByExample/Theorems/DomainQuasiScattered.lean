/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs
public import TopologyByExample.Theorems.Disconnectedness
import all TopologyByExample.Theorems.NormalParacompactScattered

/-!
# Convergent play in scattered spaces

A rank argument forces the marks to stabilise. Refining by the successive
members of a local base makes the neighbourhoods converge to the final mark.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every first countable scattered space is convergently strongly Choquet. -/
theorem ConvergentlyStronglyChoquetSpace.of_scattered [FirstCountableTopology X]
    [ScatteredSpace X] : ConvergentlyStronglyChoquetSpace X := by
  obtain ⟨α, hα⟩ := iteratedDerivedSet_mem_fixedPoints (univ : Set X)
  have hp : Preperfect (iteratedDerivedSet (univ : Set X) α) :=
    preperfect_iff_eq_relDerivedSet.mpr (Function.mem_fixedPoints_iff.mp hα).symm
  have he := ScatteredSpace.eq_empty_of_preperfect _ hp
  choose r _ hmem W hw hx hi using exists_stage_open_isolating he
  choose B hb using fun x : X ↦ (𝓝 x).exists_antitone_basis
  refine ⟨fun n _ p ↦ p.2 ∩ W p.1 ∩ B p.1 n, fun n _ p hp ↦
    ⟨inter_mem (inter_mem hp ((hw _).mem_nhds (hx _))) ((hb _).mem n),
      inter_subset_left.trans inter_subset_left⟩, ?_⟩
  intro p hp hnext
  have ha : Antitone fun n ↦ (p n).2 :=
    antitone_nat_of_succ_le fun n ↦ (hnext n).trans (inter_subset_left.trans inter_subset_left)
  let x (n : ℕ) := (p n).1
  obtain ⟨_, ⟨k, rfl⟩, hmin⟩ := Ordinal.lt_wf.has_min (range (r ∘ x)) (range_nonempty _)
  have hfix (m : ℕ) (hm : k < m) : (p m).1 = (p k).1 := by
    have hm' := (hnext k (ha hm (mem_of_mem_nhds (hp m)))).1.2
    have hle : r (x k) ≤ r (x m) := not_lt.mp (hmin _ (mem_range_self m))
    exact (hi (x k)).subset ⟨hm', iteratedDerivedSet_antitone _ hle (hmem _)⟩
  refine ⟨(p k).1, fun n ↦ ?_, fun U hU ↦ ?_⟩
  · rcases le_or_gt n k with hn | hn
    · exact ha hn (mem_of_mem_nhds (hp k))
    · exact hfix n hn ▸ mem_of_mem_nhds (hp n)
  · obtain ⟨n, hn⟩ := (hb _).mem_iff.mp hU
    let m := max (k + 1) n
    have hsub : (p (m + 1)).2 ⊆ B (p m).1 m := (hnext m).trans inter_subset_right
    rw [hfix m (Nat.lt_of_succ_le (le_max_left _ _))] at hsub
    exact ⟨m + 1, hsub.trans (((hb _).antitone (le_max_right _ _)).trans hn)⟩

end TopologyByExample
