/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinCrossAffine
public import TopologyByExample.Spaces.BernsteinGroupRational

/-!
# Pairwise incomparable Bernstein subgroups of the plane

Use the simultaneously splitting antichain in the real plane. Between
different factors there are only constant continuous maps. On a single
factor all continuous maps have rational scalar slope.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.BernsteinCross

open BernsteinGroup CDHBernstein

/-- Ambient real plane. -/
abbrev Plane := ℝ × ℝ

/-- Choose the same splitting family for all the factors. -/
def group : Index → AddSubgroup Plane := (exists_groups Plane).choose

/-- The factor carries its subspace topology. -/
abbrev Space (i : Index) := ↥(group i)

theorem rank : 1 < Module.rank ℝ Plane := higher_plane

theorem simultaneous : SplitsTogether group := (exists_groups Plane).choose_spec.1

theorem across (i j : Index) : SplitsAcross (group i : Set Plane) (group j : Set Plane) :=
  simultaneous.across i j

theorem bernstein (i : Index) : Bernstein (group i : Set Plane) :=
  simultaneous.bernstein i

theorem splits (i : Index) : Splits (group i : Set Plane) := across i i

theorem rational (i : Index) : RationalClosed (group i : Set Plane) :=
  (exists_groups Plane).choose_spec.2.1 i

theorem additive (i : Index) : BernsteinGroup.Additive (group i : Set Plane) := ⟨group i, rfl⟩

theorem incomparable {i j : Index} (hne : i ≠ j) : ¬ group i ≤ group j :=
  (exists_groups Plane).choose_spec.2.2 i j hne

theorem injective_group : Injective group := by
  intro i j h
  by_contra hne
  exact incomparable hne h.le

theorem uncountable (i : Index) : Uncountable (Space i) := (bernstein i).uncountable

theorem affine {i j : Index} {f : Space i → Space j} (hf : Continuous f) :
    ∃ q : ℚ, ∃ b ∈ group j, ∀ x, (f x).val = (q : ℝ) • x.val + b :=
  subgroup_affine (bernstein i) (across i j) rank hf

theorem constant_of_ne {i j : Index} (hne : i ≠ j) {f : Space i → Space j} (hf : Continuous f)
    (x y : Space i) : f x = f y :=
  subgroup_constant (bernstein i) (across i j) rank (rational j) (incomparable hne) hf x y

/-- The continuous self-maps are precisely all rational scalar-affine
maps with translation in the subgroup. -/
theorem classification (i : Index) (f : Space i → Plane) :
    (∃ g : Space i → Space i, Continuous g ∧ ∀ x, f x = (g x).val) ↔
      ∃ q : ℚ, ∃ b ∈ group i, ∀ x, f x = (q : ℝ) • x.val + b := by
  constructor
  · rintro ⟨g, hg, he⟩
    obtain ⟨q, b, hb, he'⟩ := affine hg
    exact ⟨q, b, hb, fun x ↦ (he x).trans (he' x)⟩
  rintro ⟨q, b, hb, he⟩
  refine ⟨fun x ↦ ⟨(q : ℝ) • x.val + b, (group i).add_mem (rational i q _ x.property) hb⟩,
    ?_, he⟩
  have hv : Continuous (fun x : Space i ↦ x.val) := continuous_subtypeVal
  have hc : Continuous (fun x : Space i ↦ (q : ℝ) • x.val + b) :=
    (hv.const_smul (q : ℝ)).add (continuous_const (y := b))
  exact hc.subtype_mk _

end TopologyByExample.BernsteinCross
