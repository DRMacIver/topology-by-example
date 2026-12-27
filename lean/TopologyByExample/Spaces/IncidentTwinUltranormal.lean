/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinAdjust

/-!
# Separating closed sets by clopen lifts

A selective old subspace bounds the common projected limits
for every clopen partition. Lift a partition which separates
the old traces of the prescribed disjoint closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology Space

variable (G : Graph)

theorem common_countable (h : G.base.Selective) {T : Set G.base.Space}
    (ht : IsClopen T) : (G.common T).Countable := by
  let F := fun n : ℕ ↦ if n = 0 then T else Tᶜ
  have hf (n) : IsClosed (F n) := by
    unfold F
    split
    · exact ht.1
    exact ht.2.isClosed_compl
  have he : ⋂ n, F n = ∅ := eq_empty_of_forall_notMem fun _ hx ↦
    (show _ ∉ T from mem_iInter.mp hx 1) (mem_iInter.mp hx 0)
  apply (G.base.common h hf he).mono
  refine subset_iInter fun n x hx ↦ ?_
  by_cases hn : n = 0
  · rw [show F n = T from ite_eq_left hn]
    exact hx.1
  rw [show F n = Tᶜ from ite_eq_right hn]
  exact hx.2

theorem ultranormal (h : G.base.Selective) : UltranormalSpace G.Space := by
  constructor
  intro A B ha hb hd
  have := G.base.ultranormal h
  obtain ⟨T, ht, h₁, h₂⟩ := UltranormalSpace.out _ _ (ha.preimage G.continuous_old)
    (hb.preimage G.continuous_old) (hd.preimage _)
  obtain ⟨V, hv, -, hv₁, hv₂⟩ := G.constrained ht (G.common_countable h ht) ha hb hd h₁ h₂
  exact ⟨V, hv, hv₁, hv₂⟩

end TopologyByExample.IncidentTwins.Graph
