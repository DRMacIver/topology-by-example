/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTracePatches

/-!
# Avoiding tails and lifted neighbourhoods

The nonconvergence condition separates each extra point from every
old point. Distinct tails separate by almost disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Filter Space

variable {X : Type} [TopologicalSpace X] {M : Data X}
  {i j : M.core.base} {a b : Subtype M.Escapes} {k l n : ℕ}

theorem misses (a : Subtype M.Escapes) (x : X) :
    ∃ i : M.core.base, x ∈ i.val ∧ i.val ∉ M.point a.val := by
  by_contra! hn
  refine a.property.2 ⟨x, ?_⟩
  intro U hu
  obtain ⟨V, hv, hx, hs⟩ := M.core.basis.mem_nhds_iff.mp hu
  exact mem_of_superset (hn ⟨V, hv⟩ hx) hs

theorem patch_apart (h : Disjoint i.val j.val) :
    ∃ m, Disjoint (M.patch i m) (M.patch j 0) := by
  obtain ⟨l, hl⟩ := eventually_atTop.mp (M.core.valid.apart (i := i) (j := j) h)
  refine ⟨l, disjoint_left.mpr ?_⟩
  rintro (x | n | a) hp hq
  · exact disjoint_left.mp h (old_patch.mp hp) (old_patch.mp hq)
  · exact hl _ hp.2 hp.1 hq.1
  have hmem : i.val ∩ j.val ∈ (M.point a.val : Filter X) :=
    inter_mem (limit_patch.mp hp) (limit_patch.mp hq)
  obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem hmem
  exact disjoint_left.mp h hx hy

theorem tail_apart (h : a ≠ b) : ∃ k, Disjoint (M.tail a k) (M.tail b 0) := by
  have hn : a.val ≠ b.val := fun he ↦ h (Subtype.ext he)
  obtain ⟨k, hk⟩ := eventually_atTop.mp (M.almost _ _ hn)
  refine ⟨k, disjoint_left.mpr ?_⟩
  rintro (x | n | c) hp hq
  · exact old_tail hp
  · exact hk _ hp.2 hp.1 hq.1
  exact h ((limit_tail.mp hp).symm.trans (limit_tail.mp hq))

theorem tail_patch_apart (h : i.val ∉ M.point a.val) :
    ∃ k, Disjoint (M.patch i k) (M.tail a 0) ∧ Disjoint (M.tail a k) (M.patch i 0) := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp (M.decides a.val i)
  refine ⟨k, disjoint_left.mpr ?_, disjoint_left.mpr ?_⟩
  · rintro (x | n | b) hp hq
    · exact old_tail hq
    · exact h ((hk _ hp.2 hq.1).mp hp.1)
    exact h ((limit_tail.mp hq) ▸ limit_patch.mp hp)
  rintro (x | n | b) hp hq
  · exact old_tail hp
  · exact h ((hk _ hp.2 hp.1).mp hq.1)
  exact h ((limit_tail.mp hp) ▸ limit_patch.mp hq)

end TopologyByExample.EscapingTraces.Data
