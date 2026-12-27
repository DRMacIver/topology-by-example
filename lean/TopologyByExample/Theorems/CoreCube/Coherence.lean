/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Rows
public import TopologyByExample.Theorems.CoreCube.Detection
public import Mathlib.Topology.Bases

/-!
# Compact coherence with either tail rule

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

variable [FirstCountableTopology A.B]

/-- If a trace-open set failed the tail condition, one escaping point
from each of a sequence of successively later rows would detect it. -/
theorem tested_tails {U : Set (Space A S T)} (h : Tested U) : Tails U := by
  classical
  intro b hb
  obtain ⟨V, hv, hm⟩ := (𝓝 b).exists_antitone_basis
  by_contra hn
  push Not at hn
  have bad (n : ℕ) := hn (interior (V n)) isOpen_interior
    (mem_interior_iff_mem_nhds.mpr (hv.mem_of_mem trivial)) n
  choose d ha hd he j hj i hi using bad
  let u (n : ℕ) := (row (d n, j n) (i n) : Space A S T)
  have hc : Tendsto u atTop (𝓝 (base b)) := by
    refine tendsto_nhds.mpr fun W hw hbw ↦ ?_
    obtain ⟨R, hr, hbr, m, ht⟩ := (open_iff.mp hw).tails _ hbw
    obtain ⟨k, _, hsub⟩ := hv.mem_iff.mp (hr.mem_nhds hbr)
    filter_upwards [eventually_ge_atTop k, eventually_ge_atTop m] with n hnk hnm
    exact ht _ (ha n) (hsub (hm hnk (interior_subset (hd n)))) (he n) _
      (hnm.trans (hj n)) _
  obtain ⟨n, hmem⟩ := (h.sequence hc hb).exists
  exact hi n hmem

theorem coherent [CompactlyCoherentSpace S] [CompactlyCoherentSpace T] :
    CompactlyCoherentSpace (Space A S T) := by
  refine CompactlyCoherentSpace.of_isOpen fun U hu ↦ ?_
  change Tested U at hu
  exact open_iff.mpr ⟨hu.pullback continuous_base, hu.pullback continuous_left,
    hu.pullback continuous_right, fun x ↦ hu.below (foot_specializes x),
    fun _ _ _ h ↦ hu.below (row_specializes.mpr h), tested_tails hu⟩

end Space

end TopologyByExample.CoreCube
