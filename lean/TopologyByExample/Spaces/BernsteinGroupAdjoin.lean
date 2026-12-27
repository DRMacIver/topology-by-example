/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupClosure

/-!
# Adding a point without introducing a forbidden value

An analytic term in one variable with constants from an invariant
subgroup evaluates inside the subgroup on every old input. Thus the
terms rule out only countably many new inputs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

variable {X Y : Set ℝ} {G : Set (ℝ → ℝ)}

/-- The countable collection of exceptional inputs for all one-variable
terms with coefficients from a countable subgroup. -/
theorem Stable.exceptions (h : Stable X G) (hd : Disjoint X Y) (hx : X.Countable)
    (hg : G.Countable) (hy : Y.Countable) :
    ∃ B : Set ℝ, B.Countable ∧
      ∀ z ∉ B, ∃ Z : Set ℝ, X ⊆ Z ∧ z ∈ Z ∧ Z.Countable ∧ Stable Z G ∧ Disjoint Z Y := by
  have : Countable X := hx.to_subtype
  have : Countable G := hg.to_subtype
  let B := ⋃ t : Term X G, ⋃ y ∈ Y, {z | t.eval z = y}
  have hc : B.Countable := countable_iUnion fun t ↦ hy.biUnion fun y hy ↦
    countable_fiber (t.analytic h) (fun he : t.eval 0 = y ↦
      disjoint_left.mp hd (he ▸ t.preserves h h.zero) hy)
  refine ⟨B, hc, fun z hz ↦ ?_⟩
  let Z := range fun t : Term X G ↦ t.eval z
  have hi : X ⊆ Z := fun x hx ↦ ⟨.const ⟨x, hx⟩, rfl⟩
  refine ⟨Z, hi, ⟨.arg, rfl⟩, countable_range _, ⟨hi h.zero, ?_, h.analytic, ?_⟩, ?_⟩
  · rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩
    exact ⟨.sub u v, rfl⟩
  · rintro g hg _ ⟨u, rfl⟩
    exact ⟨.act ⟨g, hg⟩ u, rfl⟩
  · refine disjoint_left.mpr ?_
    rintro _ ⟨u, rfl⟩ hu
    exact hz (mem_iUnion.mpr ⟨u, mem_iUnion₂.mpr ⟨_, hu, rfl⟩⟩)

/-- Every uncountable set supplies an admissible new element. -/
theorem Stable.adjoin (h : Stable X G) (hd : Disjoint X Y) (hx : X.Countable)
    (hg : G.Countable) (hy : Y.Countable) {U : Set ℝ} (hu : ¬U.Countable) :
    ∃ z ∈ U, z ∉ X ∧ ∃ Z : Set ℝ,
      X ⊆ Z ∧ z ∈ Z ∧ Z.Countable ∧ Stable Z G ∧ Disjoint Z Y := by
  obtain ⟨B, hb, ha⟩ := h.exceptions hd hx hg hy
  have hn : ¬ U ⊆ B ∪ X := fun he ↦ hu ((hb.union hx).mono he)
  obtain ⟨z, hz, hn⟩ := not_subset.mp hn
  exact ⟨z, hz, fun he ↦ hn (Or.inr he), ha z (fun he ↦ hn (Or.inl he))⟩

end TopologyByExample.BernsteinGroup
