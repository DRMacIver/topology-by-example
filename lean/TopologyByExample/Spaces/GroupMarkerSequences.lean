/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyGraph
public import TopologyByExample.Spaces.LeafBundle015
import all TopologyByExample.Spaces.LeafBundle015
import Mathlib.Topology.Sequences

/-!
# Sequentiality of spaces with prescribed homeomorphisms

On weak Cayley networks the compact edges detect closed sets. In the cyclic
example one also needs sequences approaching the hubs and the apex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- A weak Cayley network has the final topology for its metrizable edges. -/
theorem Cayley.weak_sequential (G : Type) (n : ℕ) (J : Type) [Group G]
    [Cayley.Fits G] [Cayley.Fits J] [Nontrivial G] [Infinite J] :
    SequentialSpace (Cayley.Space G n J true) := by
  let : MetrizableSpace RigidSquare := RigidSquare.metrizableSpace
  constructor
  intro s hs
  refine isOpen_compl_iff.mp (((Cayley.graph G n J true).weak_open rfl _).mpr fun e ↦ ?_)
  have h := (Cayley.graph G n J true).continuous_put e
  exact (hs.preimage h.seqContinuous).isClosed.isOpen_compl

namespace Spaces.T2CyclicTorsionNonCompactOpenSpace

/-- Branches are metrizable, and each extra neighbourhood condition at
a hub or the apex can be tested by sequences. -/
theorem sequential : SequentialSpace Point := by
  constructor
  intro s hs
  refine isOpen_compl_iff.mp ⟨fun j c m ↦ ?_, fun j c hc ↦ ⟨?_, ?_⟩, fun ha ↦ ?_⟩
  · exact (hs.preimage (continuous_branch j c m).seqContinuous).isClosed.isOpen_compl
  · by_contra! bad
    choose m x hlt hmem using fun k : ℕ ↦ bad (1 / ((k : ℝ) + 1)) (by positivity)
    apply hc
    refine hs (x := fun k ↦ Point.branch j c (m k) (x k)) (fun k ↦ ?_) ?_
    · simpa using hmem k
    refine tendsto_nhds.mpr fun u hu h ↦ ?_
    obtain ⟨δ, hδ, small⟩ := (hu.2.1 j c h).1
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hδ] with k hk
    exact small _ _ ((hlt k).trans hk)
  · by_contra! bad
    choose m hm x hlt hmem using bad
    apply hc
    refine hs (x := fun k ↦ Point.branch j (prev3 c) (m k) (x k)) (fun k ↦ ?_) ?_
    · simpa using hmem k
    refine tendsto_nhds.mpr fun u hu h ↦ ?_
    obtain ⟨N, large⟩ := (hu.2.1 j c h).2
    filter_upwards [eventually_ge_atTop N] with k hk
    exact large _ (hk.trans (hm k)) _ (hlt k)
  · by_contra! bad
    choose x hx hmem using fun n ↦ not_subset.mp (bad n)
    apply ha
    refine hs (x := x) (fun k ↦ ?_) ?_
    · simpa using hmem k
    refine tendsto_nhds.mpr fun u hu h ↦ ?_
    obtain ⟨N, sub⟩ := hu.2.2 h
    filter_upwards [eventually_ge_atTop N] with k hk
    exact sub (hood_anti hk (hx k))

end Spaces.T2CyclicTorsionNonCompactOpenSpace

end TopologyByExample
