/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.HomotopyMore
import Mathlib.Tactic.TypeStar

/-!
# Local contractibility in large cofinite spaces

Each nonempty open subspace is homeomorphic to the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.CofiniteTopology

/-- Every nonempty open in a cofinite space of at least continuum cardinality is
contractible, giving a basis of contractible opens. -/
theorem locallyContractible {X : Type*} (hX : 𝔠 ≤ #X) :
    LocalHomotopy.LocalContractible (_root_.CofiniteTopology X) := by
  have hc : 𝔠 ≤ #(_root_.CofiniteTopology X) :=
    hX.trans (mk_congr (_root_.CofiniteTopology.of (X := X))).le
  have : Infinite (_root_.CofiniteTopology X) := infinite_iff.mpr (aleph0_le_continuum.trans hc)
  have := HasCofiniteTopology.canonical (A := X)
  intro x u hu
  obtain ⟨s, hsu, hs, hx⟩ := mem_nhds_iff.mp hu
  refine ⟨s, hs.mem_nhds hx, hs, hsu, ?_⟩
  have hf := _root_.CofiniteTopology.isOpen_iff.mp hs ⟨x, hx⟩
  have he : #s = #(_root_.CofiniteTopology X) := by
    simpa only [compl_compl] using
      mk_compl_of_infinite sᶜ (hf.lt_aleph0.trans_le (aleph0_le_continuum.trans hc))
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have : HasCofiniteTopology s := HasCofiniteTopology.of_embedding IsEmbedding.subtypeVal
  exact (HasCofiniteTopology.homeomorph e).contractibleSpace_iff.mpr (HomotopyMore.cofinite hX)

end TopologyByExample.CofiniteTopology
