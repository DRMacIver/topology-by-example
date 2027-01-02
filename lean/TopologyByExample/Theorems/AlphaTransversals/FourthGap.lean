/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Spectrum
public import TopologyByExample.Theorems.AlphaTransversals.Tree
public import TopologyByExample.Theorems.AlphaTiming.Cube
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Exactly the weak P rules at a fourth-gap example

The square of Fin can be the least hit ideal on a countable space.
Every weak P timing rule then succeeds, including all P⁺ ideals and
the nowhere dense ideal. The grid rule fails, giving the fourth gap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal TallIdeal

namespace TopologyByExample.Alpha.Timing

open Choice CardinalCharacteristics

/-- The weak P-ideals are precisely the rules that can hold in a
fourth-gap space. One example realizes them simultaneously. -/
theorem weakP_example (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Model x ∧ Space .four X ∧ ¬ Space .three X ∧
      LeastHit x (fubini fin) ∧
      ∀ J, Law J → ((∀ y : X, Static y (· ∉ J)) ↔ WeakP J) := by
  obtain ⟨X, t, x, hx, h₄, he, hs⟩ :=
    stable_spectrum h (law_fubini law_fin) tall_square (stable_fubini law_fin)
  refine ⟨X, t, x, hx, h₄, fun h₃ ↦ he.joint.failure ?_, he,
    fun J hj ↦ (hs J hj).trans (weakP_iff hj).symm⟩
  exact static_one.mpr (h₃.out x)

/-- Already in ZFC, every successful timing rule in the fourth gap
must be weak P. -/
theorem weakP_of_not_three {X : Type*} [TopologicalSpace X] {x : X} {J : Set (Set ℕ)}
    (hj : Law J) (h : Static x (· ∉ J)) (hn : ¬ Selects .three x) : WeakP J :=
  (weakP_iff hj).mpr fun he ↦ hn (static_one.mp (static_of_below (law_stage 1) hj he h))

/-- At this point the tree rule and every Fσ ideal succeed even though
the ordinary grid condition fails. -/
theorem tree_not_grid (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧ Space .four X ∧
      ¬ Selects .three x ∧ (∀ e, Static x (· ∉ nwd e)) ∧
      ∀ J, Law J → IsSigmaCompact (codes J) → Static x (· ∉ J) := by
  obtain ⟨X, t, x, hx, h₄, hn, -, hs⟩ := weakP_example h
  exact ⟨X, t, x, hx, h₄, fun he ↦ hn ((space_iff_at hx.isolated _).mpr he),
    fun e ↦ (hs _ (law_nwd e)).mpr (weakP_nwd e) x,
    fun J hj hc ↦ (hs J hj).mpr ((pPlus_of_sigmaCompact hj hc).weakP hj) x⟩

/-- A family of arbitrary size can force α₃ only through a single
ideal failing the weak P property. -/
theorem implies_three_iff {ι : Type*} {F : ι → Set (Set ℕ)}
    (h : pseudoIntersectionNumber = 𝔠) (hf : ∀ i, Law (F i)) :
    (∀ (X : Type) (_ : TopologicalSpace X),
      (∀ i, ∀ x : X, Static x (· ∉ F i)) → Space .three X) ↔
      ∃ i, ¬ WeakP (F i) := by
  constructor
  · intro he
    by_contra! hn
    obtain ⟨X, t, -, -, -, h₃, -, hs⟩ := weakP_example h
    exact h₃ (he X t fun i ↦ (hs _ (hf i)).mpr (hn i))
  rintro ⟨i, hi⟩ X t hs
  exact ⟨fun x ↦ by_contra fun hn ↦ hi (weakP_of_not_three (hf i) (hs i x) hn)⟩

end TopologyByExample.Alpha.Timing
