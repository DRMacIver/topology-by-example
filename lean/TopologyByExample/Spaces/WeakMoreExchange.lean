/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreLiveTopology
public import TopologyByExample.Spaces.WeakMoreOnClopen
public import TopologyByExample.Theorems.TinyBundle043

/-!
# Changing the active pattern while preserving the tail

A homeomorphism between two powers acts between their corresponding
clopen patterns. On equal patterns it acts directly. On disjoint ones
it can be extended by swapping the two clopen sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

namespace LiveBlock

variable {I G : Type} [One G] [TopologicalSpace G] {L S A B : Set I}

/-- Replacing one finite list of active coordinates by another. -/
def change (hs : S.Finite) (e : (A → G) ≃ₜ (B → G)) (x : Mixed G L) : Mixed G L :=
  write hs (e (read A x)) x

theorem change_continuous (hs : S.Finite) (e : (A → G) ≃ₜ (B → G)) :
    Continuous (change (L := L) hs e) :=
  continuous_write _ (e.continuous.comp continuous_read) continuous_id

theorem change_back (hs : S.Finite) (hb : B ⊆ S) (e : (A → G) ≃ₜ (B → G))
    (x : Mixed G L) (hx : x ∈ pattern G L S A) : change hs e.symm (change hs e x) = x := by
  rw [change, change, read_write hs hb, e.symm_apply_apply]
  exact write_read hs hx fun _ hi ↦ write_off hs _ _ hi

theorem extend_change (hs : S.Finite) (ha : A ⊆ S) (hb : B ⊆ S)
    (e : (A → G) ≃ₜ (B → G)) :
    ∃ f : Mixed G L ≃ₜ Mixed G L, ∀ x ∈ pattern G L S A, f x = change hs e x := by
  have hf : MapsTo (change hs e) (pattern G L S A) (pattern G L S B) :=
    fun _ _ ↦ write_mem _ _ _
  have hg : MapsTo (change hs e.symm) (pattern G L S B) (pattern G L S A) :=
    fun _ _ ↦ write_mem _ _ _
  by_cases h : A = B
  · subst B
    exact ⟨actOnClopen (pattern_clopen hs) (change_continuous _ _) (change_continuous _ _)
      hf hg (change_back hs ha e) (change_back hs ha e.symm), fun _ hx ↦ onSet_mem hx⟩
  exact HomeoGroups.exists_homeomorph_swap (pattern_clopen hs) (pattern_clopen hs)
    (pattern_disjoint ha hb h) (change_continuous _ _).continuousOn
    (change_continuous _ _).continuousOn hf hg (change_back hs hb e) (change_back hs ha e.symm)

end LiveBlock

end TopologyByExample.WeakProduct.Switch
