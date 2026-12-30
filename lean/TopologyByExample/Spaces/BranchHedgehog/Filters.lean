/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.Bisequential
public import TopologyByExample.Spaces.BranchHedgehog.Branches

/-!
# The branch hedgehog is bisequential

Along an ultrafilter at the root retain countably many tests
on the arm coordinates and prefix cylinders. Only one extra
branch coordinate can be necessary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped Filter

private theorem root_filter (u : Ultrafilter Space) (hu : (u : Filter Space) ≤ 𝓝 root) :
    ∃ F : Filter Space, F.IsCountablyGenerated ∧ (u : Filter Space) ≤ F ∧ F ≤ 𝓝 root := by
  obtain ⟨h, hh⟩ := guide u
  let W := {w : Word // outside w ∈ u}
  let F : Filter Space := (⨅ w : Word, comap (coord w) (𝓝 0)) ⊓
    comap (watch h) (𝓝 0) ⊓ (⨅ w : W, 𝓟 (outside w.val))
  refine ⟨F, inferInstance, ?_, ?_⟩
  · refine le_inf (le_inf (le_iInf fun w ↦ map_le_iff_le_comap.mp ?_)
      (map_le_iff_le_comap.mp ?_)) (le_iInf fun w ↦ le_principal_iff.mpr w.property)
    · have hc := ((continuous_coord w).tendsto root).mono_left hu
      rwa [coord_root] at hc
    have hc := ((continuous_watch h).tendsto root).mono_left hu
    rwa [watch_root] at hc
  have hp (w : Word) : Tendsto (coord w) F (𝓝 0) :=
    map_le_iff_le_comap.mpr (inf_le_left.trans (inf_le_left.trans (iInf_le _ w)))
  have hq (g : Branch) : Tendsto (watch g) F (𝓝 0) := by
    by_cases he : h = g
    · subst g
      exact map_le_iff_le_comap.mpr (inf_le_left.trans inf_le_right)
    obtain ⟨n, hn⟩ := hh _ he
    exact tendsto_watch hp (le_principal_iff.mp
      (show F ≤ 𝓟 (outside (cut g n)) from
        inf_le_right.trans (iInf_le _ (⟨_, hn⟩ : W))))
  exact (tendsto_id'.mp (tendsto_root (u := id) hp hq))

theorem bisequential : Bisequential Space := by
  intro x u hu
  by_cases hx : x = root
  · subst x
    exact root_filter _ hu
  obtain ⟨w, hw⟩ := away hx
  let F := comap (height w) (𝓝 (height w x)) ⊓ 𝓟 {y | coord w y ≠ 0}
  refine ⟨F, inferInstance, le_inf (map_le_iff_le_comap.mp
    (((continuous_height w).tendsto x).mono_left hu))
      (le_principal_iff.mpr (hu ((continuous_coord _).continuousAt.eventually_ne hw))), ?_⟩
  have ht : Tendsto (height w) F (𝓝 (height w x)) :=
    map_le_iff_le_comap.mpr inf_le_left
  have he := ((continuous_arm w).tendsto _).comp ht
  rw [on_arm hw] at he
  apply tendsto_id'.mp
  refine he.congr' ?_
  filter_upwards [le_principal_iff.mp (show F ≤ 𝓟 {y | coord w y ≠ 0} from inf_le_right)]
    with y hy
  exact on_arm hy

end TopologyByExample.BranchHedgehog
