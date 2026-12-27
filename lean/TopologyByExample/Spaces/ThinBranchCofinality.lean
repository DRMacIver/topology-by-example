/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchNodes

/-!
# Cofinal countable tests of nodes

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

variable {I : Type}

/-- A family cofinal among all countable sets of nodes. -/
def Tests (C : Set (Set (Node I))) : Prop :=
  (∀ K ∈ C, K.Countable) ∧ ∀ K : Set (Node I), K.Countable → ∃ L ∈ C, K ⊆ L

/-- The least number of countable tests required to dominate all countable tests. -/
def width (I : Type) : Cardinal.{0} :=
  sInf {κ | ∃ C : Set (Set (Node I)), Tests C ∧ #C = κ}

theorem Tests.le {C : Set (Set (Node I))} (hc : Tests C) : width I ≤ #C :=
  csInf_le (OrderBot.bddBelow _) ⟨C, hc, rfl⟩

theorem tests (I : Type) : ∃ C : Set (Set (Node I)), Tests C ∧ #C = width I := by
  let C := {K : Set (Node I) | K.Countable}
  have h : Tests C := ⟨fun _ hk ↦ hk, fun K hk ↦ ⟨K, hk, Subset.rfl⟩⟩
  exact csInf_mem (s := {κ | ∃ D : Set (Set (Node I)), Tests D ∧ #D = κ})
    ⟨#C, C, h, rfl⟩

theorem width_lower (I : Type) [Uncountable I] : #I ≤ width I := by
  obtain ⟨C, hc, he⟩ := tests I
  have h : Set.univ ⊆ ⋃ c : C, c.val := by
    intro t _
    obtain ⟨L, hl, hs⟩ := hc.2 _ (countable_singleton t)
    exact mem_iUnion.mpr ⟨⟨L, hl⟩, hs (mem_singleton t)⟩
  have hm : #I ≤ max (width I) ℵ₀ := by
    rw [← node_size I, ← mk_univ]
    apply (mk_le_mk_of_subset h).trans
    exact (mk_iUnion_le _).trans (mul_le_of_le (le_max_right _ _)
      (he.le.trans (le_max_left _ _)) (ciSup_le' fun c : C ↦
      (hc.1 _ c.property).le_aleph0.trans (le_max_right _ _)))
  exact (le_max_iff.mp hm).resolve_right aleph0_lt_mk.not_ge

theorem Thin.le_width [Uncountable I] {B : Set (ℕ → I)} (hb : Thin B) :
    #B ≤ width I := by
  obtain ⟨C, hc, he⟩ := tests I
  let F (c : C) := ⋃ t ∈ c.val, range t.2
  let A (c : C) := {x ∈ B | range x ⊆ F c}
  have h : B ⊆ ⋃ c, A c := by
    intro x hx
    obtain ⟨L, hl, hs⟩ := hc.2 _ (path_countable x)
    refine mem_iUnion.mpr ⟨⟨L, hl⟩, hx, ?_⟩
    rintro _ ⟨i, rfl⟩
    exact mem_iUnion₂.mpr ⟨seg x (i + 1), hs (mem_range_self _), ⟨i, i.lt_succ_self⟩, rfl⟩
  apply (mk_le_mk_of_subset h).trans
  apply (mk_iUnion_le _).trans
  have hi := (aleph0_le_mk I).trans (width_lower I)
  exact mul_le_of_le hi he.le (ciSup_le' fun c : C ↦
    (hb (F c) ((hc.1 _ c.property).biUnion fun _ _ ↦ countable_range _)).le_aleph0.trans hi)

end TopologyByExample.ThinBranch
