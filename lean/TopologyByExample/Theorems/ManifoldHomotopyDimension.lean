/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldHomologyRank

/-!
# Homotopy domination bounds the dimension of a closed manifold

A map with a homotopy left inverse preserves a nonzero mod-two top
class. This gives a lower bound on the dimension of any manifold
dominating a nonempty closed manifold of dimension at least two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.LocalModels

open Fundamental

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y]
  [CompactSpace X] [Nonempty X] {d k : ℕ}
  (hd : 1 ≤ d) (hk : 1 ≤ k) (hx : ∀ x : X, At x (Fin (d + 1) → ℝ))
  (hy : ∀ y : Y, At y (Fin (k + 1) → ℝ))

include hd hk hx hy

/-- The dimension of the closed manifold cannot exceed the dimension
of a manifold dominating it. -/
theorem dimension_le_of_dominated (f : C(X, Y)) (g : C(Y, X))
    (h : (g.comp f).Homotopic (ContinuousMap.id X)) : d + 1 ≤ k + 1 := by
  by_contra! hlt
  have := modTwo_top hd hx
  have hs := above_dimension (ZMod 2) hk hy hlt
  obtain ⟨z, hz⟩ := exists_ne (0 : SingularHomology (ZMod 2) X (d + 1))
  have he := singularHomologyMap_congr_homotopic (ZMod 2) h (d + 1)
  rw [singularHomologyMap_comp, singularHomologyMap_id] at he
  have h' := congrArg (fun m ↦ m.hom z) he
  change singularHomologyMap (ZMod 2) g (d + 1)
    (singularHomologyMap (ZMod 2) f (d + 1) z) = z at h'
  rw [hs.elim (singularHomologyMap (ZMod 2) f (d + 1) z) 0, map_zero] at h'
  exact hz h'.symm

/-- Homotopy equivalent nonempty closed manifolds of dimensions at least
two have equal dimensions. -/
theorem dimension_eq_of_homotopyEquiv [CompactSpace Y] (e : ContinuousMap.HomotopyEquiv X Y) :
    d + 1 = k + 1 := by
  have : Nonempty Y := Nonempty.map e ‹Nonempty X›
  exact le_antisymm (dimension_le_of_dominated hd hk hx hy _ _ e.left_inv)
    (dimension_le_of_dominated hk hd hy hx _ _ e.right_inv)

end TopologyByExample.LocalModels
