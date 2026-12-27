/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceEmbedding

/-!
# First countability

Lift a countable local base at each old point and take all cutoffs.
At a limit point the integer tails already form a countable local base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology Filter TopologicalSpace

variable {X : Type} [TopologicalSpace X] (M : Data X)

instance [FirstCountableTopology X] : FirstCountableTopology M.Space := by
  constructor
  rintro (x | n | a)
  · obtain ⟨B, hb, h⟩ := (M.core.basis.nhds_hasBasis (a := x)).exists_antitone_subbasis
    let i : ℕ → M.core.base := fun m ↦ ⟨B m, (hb m).1⟩
    refine HasBasis.isCountablyGenerated (p := fun _ : ℕ × ℕ ↦ True)
      (s := fun a ↦ M.patch (i a.1) a.2) ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
    · obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hu
      obtain ⟨j, k, hj, ht⟩ := patch_of_open ho hx
      obtain ⟨m, _, hm⟩ := h.toHasBasis.mem_iff.mp (M.core.basis.mem_nhds j.property hj)
      obtain ⟨l, hl⟩ := patch_inside (M := M) (i := i m) (j := j) hm k
      exact ⟨(m, l), trivial, hl.trans (ht.trans hs)⟩
    rintro ⟨⟨m, k⟩, _, ht⟩
    exact mem_of_superset ((M.patch_open (i m) k).mem_nhds (old_patch.mpr (hb m).2)) ht
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (M.singleton_open n)]
    infer_instance
  refine HasBasis.isCountablyGenerated (p := fun _ : ℕ ↦ True)
    (s := M.tail a) ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨k, hk⟩ := tail_of_open ho hx
    exact ⟨k, trivial, hk.trans hs⟩
  rintro ⟨k, _, ht⟩
  exact mem_of_superset ((M.tail_open a k).mem_nhds (limit_tail.mpr rfl)) ht

theorem first_iff : FirstCountableTopology M.Space ↔ FirstCountableTopology X :=
  ⟨fun _ ↦ M.embedding.isEmbedding.firstCountableTopology, fun _ ↦ inferInstance⟩

end TopologyByExample.EscapingTraces.Data
