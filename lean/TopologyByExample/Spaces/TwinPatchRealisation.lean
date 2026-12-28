/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchAssignment
public import TopologyByExample.Spaces.TwinPatchCompact

/-!
# Fulfilling every request

Each child belongs to the patch of its parent and lies over a
block shrinking to the central code. This is exactly the convergence
needed to fulfil the corresponding request.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Filter Topology

theorem Forest.fulfil (T : Forest) {a : Code} {q : Branch} (h : T.branch a = some q)
    {r : Request} (hr : q.Realises r) : T.system.Matches r a := by
  obtain ⟨t, ht⟩ := hr
  refine ⟨t, fun b ↦ ?_⟩
  obtain ⟨k, i, hk, hi, he, -⟩ := ht b
  refine ⟨k, i, hk, ?_, ?_, he⟩
  · intro n
    rw [hi n]
    exact fun e ↦ (T.valid h).avoid (b, n) (e ▸ q.inside _)
  apply T.system.tendsto
  · intro n
    rw [hi n]
    exact mem_image_of_mem T.system.point (T.child_mem (x := (a, b)) h n)
  intro U hu
  rw [Filter.mem_map]
  filter_upwards [(T.valid h).shrink b U hu] with n hn
  change (r (k n) (i n)).1.1 ∈ U
  rw [hi n]
  exact hn (q.inside _)

/-- Scheduling all requests gives a rich coherent system. -/
theorem scheduled_rich : scheduled.system.Rich := by
  intro r hr
  obtain ⟨d, rfl⟩ := listing.surjective r
  obtain ⟨q, hq, he⟩ := assign_realises hr
  exact ⟨apex d, scheduled.fulfil hq he⟩

end TopologyByExample.TwinPatches
