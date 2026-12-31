/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Bijection

/-!
# Restricting slides to subspaces containing the positive part

A horizontal slide fixes each axis point and preserves height.
It therefore induces a homeomorphism on every intermediate space
between the open positive part and the whole resolution.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

/-- A subspace of the resolution containing all positive heights,
presented by an embedding. -/
structure Model (E : Set ℝ) (Y : Type*) [TopologicalSpace Y] where
  /-- The embedding into the resolution. -/
  map : Y → Space E
  embed : IsEmbedding map
  covers : ∀ p, 0 < v p → p ∈ range map

/-- The whole prism is the basic example. -/
def full (E : Set ℝ) : Model E (Space E) :=
  ⟨id, IsEmbedding.id, fun p _ ↦ mem_range_self p⟩

namespace Model

variable {E : Set ℝ} {Y : Type*} [TopologicalSpace Y] (A : Model E Y)
variable {r : ℝ} (hr : |r| ≤ 1)

/-- Every slide preserves the range of the model. -/
theorem invariant (p : Space E) : p ∈ range A.map ↔ motion hr E p ∈ range A.map := by
  by_cases h : 0 < v p
  · exact iff_of_true (A.covers _ h) (A.covers _ (by rw [v_motion]; exact h))
  change p ∈ range A.map ↔ slide hr p ∈ range A.map
  rw [slide, ite_eq_right h]

/-- The slide induced on the embedded subspace. -/
noncomputable def act : Y ≃ₜ Y :=
  A.embed.toHomeomorph.trans (((motion hr E).subtype (A.invariant hr)).trans
    A.embed.toHomeomorph.symm)

/-- The action is intertwined with the original motion. -/
theorem action (p : Y) : A.map (A.act hr p) = motion hr E (A.map p) :=
  congrArg Subtype.val (A.embed.toHomeomorph.apply_symm_apply
    (((motion hr E).subtype (A.invariant hr)) (A.embed.toHomeomorph p)))

/-- At the top face there is a point above each horizontal position. -/
theorem top (b : ℝ) (hb : |b| ≤ 1) : ∃ p, t (A.map p) = b ∧ v (A.map p) = 1 := by
  obtain ⟨p, hp⟩ := A.covers (up E (b, 0, 1) ⟨hb, by simp⟩) zero_lt_one
  exact ⟨p, by rw [hp]; rfl, by rw [hp]; rfl⟩

/-- The height is preserved. -/
theorem height (p : Y) : v (A.map (A.act hr p)) = v (A.map p) := by
  rw [A.action, v_motion]

/-- The position changes by the corresponding interval shift. -/
theorem position (p : Y) (hp : v (A.map p) = 1) :
    t (A.map (A.act hr p)) = shift (r / 2) (t (A.map p)) := by
  rw [A.action, t_motion hr _ hp]

end Model

end TopologyByExample.LuzinResolution
