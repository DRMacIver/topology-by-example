/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Symmetric
public import TopologyByExample.Theorems.CofinalitySpectrum.Assignment
public import TopologyByExample.Axioms.PseudoIntersectionTower.Colouring

/-!
# The unequal-cofinality argument

Label each vertex by the index of a left endpoint strictly above its assigned value.
The unbounded pair colouring yields an edge on which both assignments are too small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

namespace Tree

variable {B X : Type u} [LinearOrder B] [BoundedOrder B] [LinearOrder X]
  {T : Tree B X} {κ μ : Cardinal.{u}}

/-- Interpolate a cut whose upper side has the larger cofinality. -/
theorem asymmetric (hT : T.Treetops κ) (hB : Below B κ) (hμ : ℵ₀ ≤ μ) (hlt : μ < κ)
    (a : Stage μ → X) (b : Stage κ → X) (ha : Monotone a) (hb : StrictAnti b)
    (h : ∀ i j, a i ≤ b j) : ∃ x, (∀ i, a i ≤ x) ∧ ∀ i, x ≤ b i := by
  obtain ⟨c, hc⟩ := CardinalCharacteristics.TowerArgument.pair_colours
    hμ (hlt.trans_eq (stage_size κ).symm)
  obtain ⟨v, hv, hs⟩ := assignment hT hB (hμ.trans hlt.le) b hb
    (fun i j ↦ a (c i j)) (fun i j k ↦ h (c i j) k)
  by_contra hn
  have hex (i) : ∃ k, v i < a k := by
    by_contra! hle
    exact hn ⟨v i, hle, hv i⟩
  choose f hf using hex
  obtain ⟨i, j, _, he, hle⟩ := hc f
  rcases hs i j with hvi | hvj
  · exact (hf i).not_ge ((ha hle).trans hvi)
  exact (hf j).not_ge ((ha (he.symm.trans_le hle)).trans hvj)

/-- Interpolation in the orientation in which the right side has maximal cofinality. -/
theorem directed (hT : T.Treetops κ) (hB : Below B κ) (hμ : ℵ₀ ≤ μ) (hle : μ ≤ κ)
    (a : Stage μ → X) (b : Stage κ → X) (ha : Monotone a) (hb : StrictAnti b)
    (h : ∀ i j, a i ≤ b j) : ∃ x, (∀ i, a i ≤ x) ∧ ∀ i, x ≤ b i := by
  rcases hle.eq_or_lt with rfl | hlt
  · exact symmetric hT hB hμ a b ha hb.antitone h
  exact asymmetric hT hB hμ hlt a b ha hb h

end Tree

end TopologyByExample.CofinalitySpectrum
