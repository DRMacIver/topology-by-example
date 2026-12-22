/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle057
public import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Tactic.TypeStar

/-!
# Complete normality and extremal disconnectedness in products

Complete normality rules out two factors having strict specializations.
A hyperconnected factor preserves extremal disconnectedness by projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ProductSeparation

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two strict specializations give incomparable points with a common generalization. -/
theorem one_r0 [CompletelyNormalSpace (X × Y)] : R0Space X ∨ R0Space Y := by
  by_cases h : ∀ x x' : X, x ⤳ x' → x' ⤳ x
  · exact Or.inl ⟨⟨h⟩⟩
  push Not at h
  obtain ⟨x, x', hx, hn⟩ := h
  refine Or.inr ⟨⟨fun y y' hy ↦ ?_⟩⟩
  have h₁ : (x, y) ⤳ (x', y) := specializes_prod.mpr ⟨hx, specializes_rfl⟩
  have h₂ : (x, y) ⤳ (x, y') := specializes_prod.mpr ⟨specializes_rfl, hy⟩
  rcases SatQ.specializes_total h₁ h₂ with h | h
  · exact False.elim (hn (specializes_prod.mp h).1)
  · exact (specializes_prod.mp h).2

/-- In a product with a hyperconnected second factor the closure of an open set
is the inverse image of the closure of its projection. -/
theorem closure_eq [PreirreducibleSpace Y] {U : Set (X × Y)} (ho : IsOpen U) :
    closure U = Prod.fst ⁻¹' closure (Prod.fst '' U) := by
  rw [isOpenMap_fst.preimage_closure_eq_closure_preimage continuous_fst]
  refine le_antisymm (closure_mono (subset_preimage_image _ _))
    (closure_minimal ?_ isClosed_closure)
  rintro ⟨x, y⟩ ⟨⟨a, b⟩, hb, ha⟩
  change a = x at ha
  subst a
  rw [mem_closure_iff]
  intro V hv hvy
  have hc : Continuous (fun t : Y ↦ (x, t)) := continuous_const.prodMk continuous_id
  obtain ⟨z, hz⟩ := nonempty_preirreducible_inter (hv.preimage hc) (ho.preimage hc)
    ⟨y, hvy⟩ ⟨b, hb⟩
  exact ⟨(x, z), hz⟩

/-- A hyperconnected second factor preserves extremal disconnectedness. -/
theorem extremallyDisconnected [ExtremallyDisconnected X] [PreirreducibleSpace Y] :
    ExtremallyDisconnected (X × Y) := by
  constructor
  intro U ho
  rw [closure_eq ho]
  exact (ExtremallyDisconnected.open_closure _ (isOpenMap_fst _ ho)).preimage continuous_fst

end TopologyByExample.ProductSeparation
