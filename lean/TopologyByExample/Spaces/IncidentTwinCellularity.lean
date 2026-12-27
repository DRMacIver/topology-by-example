/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinActive

/-!
# Isolated points preclude countable cellularity

An uncountable supply of old isolated points survives, unless
there are already uncountably many new isolated vertices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Topology Cardinal TwinPatches Space

variable (G : Graph)

theorem isolation (h : G.base.ManyIsolated) :
    ¬{x : G.Space | IsOpen ({x} : Set G.Space)}.Countable := by
  intro hc
  have he : Countable G.Edge := by
    let S := {x : G.Space | IsOpen ({x} : Set G.Space)}
    have : Countable S := hc.to_subtype
    let f := fun e : G.Edge ↦ (⟨node e false, G.node_open e false⟩ : S)
    have hi : Function.Injective f := fun _ _ h ↦ (node.inj (congrArg Subtype.val h)).1
    exact hi.countable
  have ha : G.active.Countable := by
    let f := fun q : G.Edge × Bool ↦ G.anchor q.1.val.1 q.2
    let g := fun q : G.Edge × Bool ↦ G.anchor q.1.val.2 q.2
    apply ((countable_range f).union (countable_range g)).mono
    rintro _ ⟨a, i, rfl, hu⟩
    obtain ⟨e, hi, _⟩ := hu 0
    rcases hi with rfl | rfl
    · exact Or.inl ⟨(e, i), rfl⟩
    exact Or.inr ⟨(e, i), rfl⟩
  obtain ⟨f, hi, ho⟩ := h
  have hr : (range f).Countable := by
    apply (ha.union (hc.preimage G.old_embedding.injective)).mono
    rintro _ ⟨a, rfl⟩
    by_cases h : f a ∈ G.active
    · exact Or.inl h
    right
    have hh := G.inactive_open (ho a) (singleton_subset_iff.mpr h)
    rw [image_singleton] at hh
    exact hh
  exact aleph0_lt_continuum.not_ge ((mk_range_eq _ hi |>.trans code_size).symm.trans_le
    hr.le_aleph0)

theorem not_ccc (h : G.base.ManyIsolated) :
    ¬∀ S : Set (Set G.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro hc
  refine G.isolation h (countable_of_injective_of_countable_image singleton_injective.injOn
    (hc _ ?_ ?_))
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx, singleton_nonempty _⟩
  rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ h
  exact disjoint_singleton.mpr (fun e ↦ h (congrArg _ e))

end TopologyByExample.IncidentTwins.Graph
