/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Constructible
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Axioms.Independence.Constructibility

/-!
# Reed's question on Moore spaces with a weakly uniform base

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.WeaklyUniformBase

open Set Topology TopologicalSpace Forcing

/-- The stars in a development are a countable neighbourhood base. -/
theorem first_countable {X : Type} [TopologicalSpace X] (h : IsMooreSpace X) :
    FirstCountableTopology X := by
  obtain ⟨_, _, G, hg, hs⟩ := h
  refine ⟨fun x ↦ ?_⟩
  have hb : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ starPoint x (G n)) := by
    refine Filter.hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
    · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := hs x V ho hx
      exact ⟨n, trivial, hn.trans hv⟩
    rintro ⟨n, _, hn⟩
    have hcov : x ∈ ⋃₀ G n := by rw [(hg n).2]; exact mem_univ _
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hcov
    exact Filter.mem_of_superset (((hg n).1 V hv).mem_nhds hx)
      ((subset_sUnion_of_mem (show V ∈ {W ∈ G n | x ∈ W} from ⟨hv, hx⟩)).trans hn)
  exact hb.isCountablyGenerated

/-- The positive consistency direction of TBE-OP-2964. -/
theorem op2964 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    Opit1SetTheoretic.ReedMooreWeaklyUniformBaseImpliesPointCountableBase := by
  rintro X t h ⟨B, hb, hw⟩
  have := h.2.1
  have := first_countable h
  exact PointCountable.of_firstCountable hL hb hw

end TopologyByExample.OpenProblems.Solutions.WeaklyUniformBase
