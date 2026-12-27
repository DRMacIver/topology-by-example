/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionTopology
public import Mathlib.Topology.Order.IsLUB

/-!
# The two directions of sequential convergence

Every point can be approached by an ordinary decreasing sequence
on the right. In the opposite direction the sequence itself is an
allowed deletion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

variable {I : Rule} {x : Line I}

/-- Right-hand approach sequences exist at every point. -/
theorem from_right (x : Line I) :
    ∃ u : ℕ → Line I, (∀ n, x.val < (u n).val) ∧ Tendsto u atTop (𝓝 x) := by
  obtain ⟨a, -, ha, ht⟩ := exists_seq_strictAnti_tendsto x.val
  refine ⟨fun n ↦ ⟨a n⟩, ha, tendsto_def.mpr ?_⟩
  intro U hu
  obtain ⟨b, hb, hs⟩ := right hu
  exact mem_of_superset (ht.eventually (gt_mem_nhds hb))
    (fun i hi ↦ hs ⟨(ha i).le, hi⟩)

/-- The range of any ordinary sequence converging from the left is
an allowed deletion at its limit. -/
theorem sequence_hole (I : Rule) {a : ℝ} {u : ℕ → ℝ}
    (hu : ∀ n, u n < a) (ht : Tendsto u atTop (𝓝 a)) : Hole I a (range u) :=
  ⟨I.countable (countable_range _), range_subset_iff.mpr hu, ht.isCompact_insert_range.isClosed⟩

/-- No sequence from the left converges to its endpoint. -/
theorem not_from_left {u : ℕ → Line I} (hu : ∀ n, (u n).val < x.val) :
    ¬Tendsto u atTop (𝓝 x) := by
  intro ht
  have hf := sequence_hole I hu ((continuous_val.tendsto x).comp ht)
  have ho := basic isOpen_univ hf
  obtain ⟨n, hn⟩ := (ht.eventually_mem (ho.mem_nhds
    (show x ∈ val ⁻¹' (univ \ range (val ∘ u)) from ⟨mem_univ _, hf.avoids⟩))).exists
  exact hn.2 (mem_range_self n)

end Line

end TopologyByExample.LeftDeletion
