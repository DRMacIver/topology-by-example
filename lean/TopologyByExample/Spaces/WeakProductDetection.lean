/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductLines
public import Mathlib.Topology.Bases

/-!
# A map to a first countable space tests only countably many axes at the centre

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

variable {I G : Type} [One G] {L : Set I} [TopologicalSpace G]
variable {Y : Type} [TopologicalSpace Y] [T1Space Y] [FirstCountableTopology Y]

theorem pair_tests {V : Set (Mixed G L × Mixed G L)}
    (hv : V ∈ 𝓝 (centre G L, centre G L)) :
    ∃ S : Set I, S.Finite ∧ ∀ i ∉ S, ∀ t u : G, (line L i t, line L i u) ∈ V := by
  obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp hv
  obtain ⟨F, hf, he⟩ := line_near ha
  obtain ⟨H, hh, hm⟩ := line_near hb
  exact ⟨_, hf.union hh, fun i hi t u ↦ hs
    ⟨he i (fun h ↦ hi (Or.inl h)) t, hm i (fun h ↦ hi (Or.inr h)) u⟩⟩

theorem detect {f : Mixed G L × Mixed G L → Y} (h : Continuous f) :
    ∃ S : Set I, S.Countable ∧ ∀ i ∉ S, ∀ t u : G,
      f (line L i t, line L i u) = f (centre G L, centre G L) := by
  let z := (centre G L, centre G L)
  obtain ⟨V, hv⟩ := (𝓝 (f z)).exists_antitone_basis
  choose F hf he using fun n ↦ pair_tests (show f ⁻¹' V n ∈ 𝓝 z from
    h.continuousAt.preimage_mem_nhds (hv.mem n))
  refine ⟨_, countable_iUnion fun n ↦ (hf n).countable, ?_⟩
  intro i hi t u
  by_contra hn
  obtain ⟨n, hn'⟩ := hv.mem_iff.mp
    (isClosed_singleton.isOpen_compl.mem_nhds (show f z ∉ {f (line L i t, line L i u)}
      from Ne.symm hn))
  exact hn' (he n i (fun hm ↦ hi (mem_iUnion.mpr ⟨n, hm⟩)) t u) rfl

end Switch

end TopologyByExample.WeakProduct
