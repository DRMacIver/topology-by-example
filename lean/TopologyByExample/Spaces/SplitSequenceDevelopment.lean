/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceSeparation
public import TopologyByExample.Theorems.Develop

/-!
# Lifting a development through split sequences

At each level use all row and ray tails. Delay the development
of a cell until the special neighbourhoods miss the entire cell.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space Topology TopologicalSpace

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

/-- The chosen open set at stage k, for the given fibre development. -/
def level (V : ℕ → F → Set F) (k : ℕ) : M.Space → Set M.Space
  | tip x => M.row x k
  | limit d => M.ray d k
  | site u a => site u '' V (k - (u.2 + 1)) a

theorem level_open {V : ℕ → F → Set F}
    (ho : ∀ n x, IsOpen (V n x) ∧ x ∈ V n x) (k : ℕ) (p : M.Space) :
    IsOpen (M.level V k p) ∧ p ∈ M.level V k p := by
  cases p with
  | tip x => exact ⟨(M.row_clopen x k).2, rfl⟩
  | limit d => exact ⟨(M.ray_clopen d k).2, rfl⟩
  | site u a =>
    exact ⟨M.site_open u _ (ho _ a).1, mem_image_of_mem _ (ho _ a).2⟩

theorem developable [Develop.Developable F] : Develop.Developable M.Space := by
  obtain ⟨V, ho, hs⟩ := Develop.Developable.out (X := F)
  refine ⟨M.level V, M.level_open ho, fun p U hu ↦ ?_⟩
  obtain ⟨W, hw, hw', hp⟩ := mem_nhds_iff.mp hu
  cases p with
  | tip x =>
    obtain ⟨k, hk⟩ := row_of_open hw' hp
    refine ⟨k, ?_⟩
    rintro (y | e | ⟨u, a⟩) h
    · obtain rfl := tip_row.mp h
      exact hk.trans hw
    · exact (tip_ray h).elim
    obtain ⟨_, _, he⟩ := h
    cases he
  | limit d =>
    obtain ⟨k, hk⟩ := ray_of_open hw' hp
    refine ⟨k, ?_⟩
    rintro (y | e | ⟨u, a⟩) h
    · exact (limit_row h).elim
    · obtain rfl := limit_ray.mp h
      exact hk.trans hw
    obtain ⟨_, _, he⟩ := h
    cases he
  | site u a =>
    have hpre := hw'.preimage (M.site_continuous u)
    obtain ⟨i, hi⟩ := hs a _ (hpre.mem_nhds hp)
    refine ⟨i + (u.2 + 1), ?_⟩
    have hlt : u.2 < i + (u.2 + 1) := by omega
    rintro (y | e | ⟨v, b⟩) h
    · exact (hlt.not_ge (site_row.mp h).2).elim
    · exact (hlt.not_ge (site_ray.mp h).2.1).elim
    obtain ⟨c, hc, he⟩ := h
    obtain ⟨rfl, rfl⟩ := Space.site.inj he
    simp only [level, Nat.add_sub_cancel] at hc ⊢
    exact (image_subset_iff.mpr (hi b hc)).trans hw

theorem first [Develop.Developable F] : FirstCountableTopology M.Space := by
  have := M.developable
  exact Develop.first

theorem moore [T1Space F] [ZeroDimensionalSpace F] [Develop.Developable F] :
    Develop.Moore M.Space :=
  ⟨⟨inferInstance, inferInstance⟩, M.developable⟩

end TopologyByExample.SplitSequences.Data
