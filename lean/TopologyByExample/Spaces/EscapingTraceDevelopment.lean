/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceLevels
public import TopologyByExample.Spaces.EscapingTraceNecessary
public import TopologyByExample.Spaces.EscapingTraceSeparation
public import TopologyByExample.Spaces.MooreTraceStar

/-!
# The exact development condition

A star at an extra point eventually sees only its own tail.
At an old point the cutoffs give the same control as in the
ordinary integer extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem developable [Develop.Developable X] (h : M.Avoidance) :
    Develop.Developable M.Space := by
  obtain ⟨D, ha⟩ := levels h
  choose i hi hp using D.cover
  let V (n : ℕ) : M.Space → Set M.Space
    | old x => M.patch (i n x) (D.cut n (i n x))
    | added l => {added l}
    | limit a => M.tail a n
  refine ⟨V, fun n p ↦ ?_, fun p U hu ↦ ?_⟩
  · cases p with
    | old x => exact ⟨M.patch_open _ _, old_patch.mpr (hp n x)⟩
    | added l => exact ⟨M.singleton_open l, rfl⟩
    | limit a => exact ⟨M.tail_open a n, limit_tail.mpr rfl⟩
  cases p with
  | old x =>
    obtain ⟨W, hs, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨j, k, hj, ht⟩ := patch_of_open ho hx
    obtain ⟨n, hn⟩ := D.star hj k
    refine ⟨n, ?_⟩
    rintro (y | l | a) hv
    · exact (patch_of_core (hn _ (hi n y) (old_patch.mp hv))).trans (ht.trans hs)
    · cases mem_singleton_iff.mp hv
    exact (old_tail hv).elim
  | added l =>
    refine ⟨l + 1, ?_⟩
    rintro (y | m | a) hv
    · exact (Nat.not_succ_le_self l ((D.late _ _).trans (added_patch.mp hv).2)).elim
    · exact singleton_subset_iff.mpr ((mem_singleton_iff.mp hv) ▸ mem_of_mem_nhds hu)
    exact (Nat.not_succ_le_self l (added_tail.mp hv).2).elim
  | limit a =>
    obtain ⟨W, hs, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨k, hk⟩ := tail_of_open ho hx
    obtain ⟨r, hr⟩ := ha a
    refine ⟨max k r, ?_⟩
    rintro (y | l | b) hv
    · exact (hr _ (le_max_right _ _) _ (hi _ y) (limit_patch.mp hv)).elim
    · cases mem_singleton_iff.mp hv
    obtain rfl := limit_tail.mp hv
    exact (tail_mono (le_max_left _ _)).trans (hk.trans hs)

theorem developable_iff :
    Develop.Developable M.Space ↔ Develop.Developable X ∧ M.Avoidance :=
  ⟨fun _ ↦ ⟨Develop.embedding M.embedding.isEmbedding, M.avoidance_of_developable⟩,
    fun ⟨_, h⟩ ↦ M.developable h⟩

theorem moore [RegularSpace X] [T1Space X] {G : ℕ → Set (Set X)}
    (h : IsCompleteDevelopment G) : Develop.Moore M.Space :=
  ⟨⟨inferInstance, inferInstance⟩, M.developable_iff.mpr ⟨h.developable, M.avoids_of_complete h⟩⟩

end TopologyByExample.EscapingTraces.Data
