/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Character
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The root is fixed by every homeomorphism

Away from the root an open sector gives a countable local
base. The root has character continuum, so no homeomorphism
moves it. Countable dense sets can include or omit it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval
open Cardinal Cardinals

theorem small_character {x : Space} (hx : x ≠ root) : localCharacter Space x ≤ ℵ₀ := by
  obtain ⟨w, hw⟩ := away hx
  obtain ⟨B, hb, -, ht⟩ := exists_countable_basis I
  let D := {V ∈ B | height w x ∈ V}
  have hd : D.Countable := hb.mono (fun _ h ↦ h.1)
  let F (V : Set I) := sector w ∩ (height w ⁻¹' V)
  refine (localCharacter_le_of_basis (B := F '' D) ?_ ?_).trans
    (le_aleph0_iff_set_countable.mpr (hd.image F))
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨(open_sector _).inter ((ht.isOpen hv.1).preimage (continuous_height _)), hw, hv.2⟩
  intro U hu hm
  have h : height w x ∈ arm w ⁻¹' U := by
    change arm w (height w x) ∈ U
    rwa [on_arm hw]
  obtain ⟨V, hv, hm', hs⟩ :=
    ht.mem_nhds_iff.mp ((hu.preimage (continuous_arm w)).mem_nhds h)
  refine ⟨_, mem_image_of_mem F (show V ∈ D from ⟨hv, hm'⟩), fun y hy ↦ ?_⟩
  rw [← on_arm hy.1]
  exact hs hy.2

theorem fixed_root (e : Space ≃ₜ Space) : e root = root := by
  by_contra hn
  have h := small_character hn
  rw [← localCharacter_homeomorph e, root_character.1] at h
  exact aleph0_lt_continuum.not_ge h

theorem root_not_isolated : ¬ IsOpen ({root} : Set Space) := by
  intro h
  obtain ⟨n, hn⟩ := ((children_converge []).eventually (h.mem_nhds (mem_singleton _))).exists
  have he : arm [n] 1 = root := hn
  simpa using congrArg (coord [n]) he

theorem not_cdh : ¬ CountableDenseHomogeneousSpace Space := by
  intro h
  have : CountableNetwork Space := network
  have : SeparableSpace Space := density_eq_aleph0_iff.mp
    (le_antisymm ((density_le_networkWeight Space).trans CountableNetwork.weight)
      (aleph0_le_density _))
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Space
  let S := D \ {root} ∪ range (fun n : ℕ ↦ tip [n])
  have hs : S.Countable := ((show D.Countable from hc).mono sdiff_subset).union (countable_range _)
  have hr : root ∈ closure S := mem_closure_of_tendsto (children_converge [])
    (Eventually.of_forall fun n ↦ .inr (mem_range_self n))
  have hd' : Dense S := by
    refine fun x ↦ closure_minimal ?_ isClosed_closure (hd x)
    intro y hy
    by_cases he : y = root
    · exact he.symm ▸ hr
    exact subset_closure (.inl ⟨hy, he⟩)
  obtain ⟨e, he⟩ := h.out (insert root S) S (hs.insert _) (hd'.mono (subset_insert _ _)) hs hd'
  have hm : root ∈ S := he.subset ⟨root, mem_insert _ _, fixed_root e⟩
  rcases hm with hm | ⟨n, hn⟩
  · exact hm.2 rfl
  simpa [tip] using congrArg (coord [n]) hn

end TopologyByExample.BranchHedgehog
