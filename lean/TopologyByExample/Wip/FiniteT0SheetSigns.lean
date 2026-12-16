/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Alternating signs on a simply connected cover

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory

namespace TopologyByExample.FinitePoset

open EdgePath

variable {P G : Type*} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
  [SimplyConnectedSpace P] [Group G]

/-- Integrate edge labels from a chosen starting point. -/
theorem integrate_labels (L : Edge P → G) (hL : IsCocycle L) (o : P) :
    ∃ q : P → G, q o = 1 ∧ ∀ (x y : P) (h : x < y), q y = q x * L ⟨(x,y), h⟩ := by
  let r (x : P) := FundamentalGroupoid.fromPath
    (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath o x))
  refine ⟨fun x ↦ ((holonomy hL).map (r x) : G)⁻¹, ?_, ?_⟩
  · have eq : r o = 𝟙 _ := Subsingleton.elim (α := Path.Homotopic.Quotient o o) _ _
    dsimp only
    rw [eq, CategoryTheory.Functor.map_id]
    exact inv_one
  intro x y h
  have e : r y = r x ≫ chartArrow x le_rfl h.le :=
    Subsingleton.elim (α := Path.Homotopic.Quotient o y) _ _
  have m : ((holonomy hL).map (r y) : G) =
      (show G from (holonomy hL).map (chartArrow x le_rfl h.le)) *
        (show G from (holonomy hL).map (r x)) := by
    rw [e, Functor.map_comp]
    rfl
  dsimp only
  rw [m, holonomy_map_chartArrow, eps_self, eps_of_lt L h]
  simp

/-- Weight just the sheets on the chosen infinite cyclic orbit. -/
theorem alternating_orbit (g : G) (hg : ¬ IsOfFinOrder g) :
    ∃ w : G → ℤ, w 1 = 1 ∧ ∀ x, w (x * g) = -w x := by
  classical
  let f := fun x : G ↦ if h : ∃ n : ℤ, g ^ n = x then ↑((-1 : ℤˣ) ^ h.choose) else (0 : ℤ)
  have val (n : ℤ) : f (g ^ n) = ↑((-1 : ℤˣ) ^ n) := by
    have h : ∃ m : ℤ, g ^ m = g ^ n := ⟨n, rfl⟩
    have e : h.choose = n := injective_zpow_iff_not_isOfFinOrder.mpr hg h.choose_spec
    simp [f, h, e]
  refine ⟨f, by simpa using val 0, ?_⟩
  intro x
  by_cases h : ∃ n : ℤ, g ^ n = x
  · obtain ⟨n, rfl⟩ := h
    rw [← zpow_add_one, val, val, zpow_add_one]
    simp
  have hn : ¬ ∃ n : ℤ, g ^ n = x * g := by
    rintro ⟨n, hn⟩
    exact h ⟨n-1, by rw [zpow_sub_one, hn, mul_inv_cancel_right]⟩
  simp [f, h, hn]

assert_standard_axioms integrate_labels
assert_standard_axioms alternating_orbit

end TopologyByExample.FinitePoset
