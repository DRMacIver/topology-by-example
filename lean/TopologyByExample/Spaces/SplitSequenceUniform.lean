/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceBasis
public import TopologyByExample.Spaces.TransversalFanUniform

/-!
# Finitely many common members

Each site occurs only finitely often, and two distinct special
points cannot even share a single basic neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space TransversalFans

variable {X F : Type} [TopologicalSpace F] {M : Data X F}

theorem SeparatePatches.site_finite (h : M.SeparatePatches) (u : X × ℕ) (a : F) :
    {V ∈ M.layers | site u a ∈ V}.Finite := by
  refine ((finite_singleton {site u a}).union
    ((finite_Iic u.2).biUnion fun k _ ↦ h.stage (site u a) k)).subset ?_
  rintro V ⟨hv, hp⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp hv
  rcases le_or_gt k u.2 with hle | hgt
  · exact Or.inr (mem_iUnion₂.mpr ⟨k, hle, hk, hp⟩)
  exact Or.inl ((M.late u a hgt) ▸ (show V ∈ {W ∈ M.stage k | site u a ∈ W} from ⟨hk, hp⟩))

theorem special_unique {V : Set M.Space} (hv : V ∈ M.layers) :
    (M.special ∩ V).Subsingleton := by
  obtain ⟨_, (⟨x, rfl⟩ | ⟨d, rfl⟩) | ⟨p, _, rfl⟩⟩ := mem_iUnion.mp hv
  · refine (subsingleton_singleton (a := tip (M := M) x)).anti ?_
    rintro _ ⟨(⟨y, rfl⟩ | ⟨e, rfl⟩), h⟩
    · rw [tip_row.mp h]
      exact rfl
    exact (limit_row h).elim
  · refine (subsingleton_singleton (a := limit (M := M) d)).anti ?_
    rintro _ ⟨(⟨y, rfl⟩ | ⟨e, rfl⟩), h⟩
    · exact (tip_ray h).elim
    rw [limit_ray.mp h]
    exact rfl
  exact (subsingleton_singleton (a := p)).anti inter_subset_right

theorem SeparatePatches.weakly_uniform (h : M.SeparatePatches) : WeaklyUniform M.layers := by
  rw [weaklyUniform_iff]
  intro p q hne
  by_cases hp : p ∈ M.special
  · by_cases hq : q ∈ M.special
    · exact finite_empty.subset fun _ hv ↦
        (hne (special_unique hv.1 ⟨hp, hv.2.1⟩ ⟨hq, hv.2.2⟩)).elim
    cases q with
    | tip x => exact (hq (M.tip_special x)).elim
    | limit d => exact (hq (M.limit_special d)).elim
    | site u a => exact (h.site_finite u a).subset fun _ hv ↦ ⟨hv.1, hv.2.2⟩
  cases p with
  | tip x => exact (hp (M.tip_special x)).elim
  | limit d => exact (hp (M.limit_special d)).elim
  | site u a => exact (h.site_finite u a).subset fun _ hv ↦ ⟨hv.1, hv.2.1⟩

end TopologyByExample.SplitSequences.Data
