/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceSeparation
public import TopologyByExample.Spaces.MooreTraceStar

/-!
# Lifting developability through integer traces

The trimmed covers have small stars at original points. Once
the stage exceeds an integer, its star is a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem developable [Develop.Developable X] : Develop.Developable M.Space := by
  obtain ⟨D⟩ := M.levels
  choose i hi hp using D.cover
  let V (n : ℕ) : M.Space → Set M.Space
    | old x => M.patch (i n x) (D.cut n (i n x))
    | added l => {added l}
  refine ⟨V, fun n p ↦ ?_, fun p U hu ↦ ?_⟩
  · cases p with
    | old x => exact ⟨M.patch_open _ _, old_patch.mpr (hp n x)⟩
    | added l => exact ⟨M.singleton_open l, rfl⟩
  cases p with
  | old x =>
    obtain ⟨W, hs, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨j, k, hj, ht⟩ := patch_of_open ho hx
    obtain ⟨n, hn⟩ := D.star hj k
    refine ⟨n, ?_⟩
    rintro (y | l) h
    · exact (hn _ (hi n y) (old_patch.mp h)).trans (ht.trans hs)
    cases mem_singleton_iff.mp h
  | added l =>
    refine ⟨l + 1, ?_⟩
    rintro (y | m) h
    · exact (Nat.not_succ_le_self l ((D.late _ _).trans (added_patch.mp h).2)).elim
    exact singleton_subset_iff.mpr ((mem_singleton_iff.mp h) ▸ mem_of_mem_nhds hu)

theorem developable_iff : Develop.Developable M.Space ↔ Develop.Developable X :=
  ⟨fun _ ↦ Develop.embedding M.embedding.isEmbedding, fun _ ↦ M.developable⟩

theorem moore [Develop.Moore X] : Develop.Moore M.Space := by
  obtain ⟨⟨hr, ht⟩, hd⟩ := Develop.Moore.out (X := X)
  exact ⟨⟨inferInstance, inferInstance⟩, M.developable⟩

end TopologyByExample.MooreTraces.Data
