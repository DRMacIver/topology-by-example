/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeModel
public import TopologyByExample.Theorems.SmallDiagonalLimits

/-!
# Single-coordinate perturbations and the diagonal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.SparseCube

/-- One nonzero entry per coordinate gives an injective net converging to the
origin even for the cofinite filter, so a small diagonal forces countability. -/
theorem Model.not_small_diagonal {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [Zero Y] [Nontrivial Y] [Uncountable D] (M : Model X D Y) : ¬ SmallDiagonal X := by
  classical
  intro h
  obtain ⟨v, hv⟩ := exists_ne (0 : Y)
  obtain ⟨z, hz⟩ := M.origin
  let u (d : D) := update (0 : D → Y) d v
  have hu (d : D) : u d ∈ range M.f := by
    apply M.finite
    refine (finite_singleton d).subset fun i hi ↦ ?_
    by_contra hn
    exact hi (update_of_ne (show i ≠ d from hn) _ _)
  choose y hy using hu
  have ht : Tendsto y cocountable (𝓝 z) := by
    rw [M.embedding.isInducing.tendsto_nhds_iff, hz, show M.f ∘ y = u from funext hy]
    exact SmallDiagonal.tendsto_update (A := fun _ : D ↦ Y) injective_id 0 (fun _ ↦ v)
  have hi : Injective y := by
    intro i j e
    by_contra hn
    have h' : update (0 : D → Y) i v i = update (0 : D → Y) j v i :=
      congrFun ((hy i).symm.trans ((congrArg M.f e).trans (hy j))) i
    rw [update_self, update_of_ne hn] at h'
    exact hv h'
  exact not_countable (h.countable_of_tendsto ht hi)

end TopologyByExample.SparseCube
