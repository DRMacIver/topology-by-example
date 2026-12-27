/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Rigidity
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# The fourth power of each homeomorphism is the identity

The square of an automorphism fixes the four-level order. Its restriction to any
of the pairs of leaves is a permutation of a two-element set. The leaves determine
the rest of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FiniteSubsetOrder.LeafPairs

open Function Node Topology

variable {I : Type} [LinearOrder I]

/-- A homeomorphism determines an order automorphism. -/
def orderIso (h : Node I ≃ₜ Node I) : Node I ≃o Node I where
  toEquiv := h.toEquiv
  map_rel_iff' {x y} := by
    change h x ≤ h y ↔ x ≤ y
    rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
    exact h.isInducing.specializes_iff

/-- An order automorphism is a homeomorphism. -/
def homeo (e : Node I ≃o Node I) : Node I ≃ₜ Node I where
  toEquiv := e.toEquiv
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp e.monotone
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.mp e.symm.monotone

variable [Uncountable I] [WellFoundedLT I]

private theorem fix_core (e : Node I ≃o Node I) (p : Point I) :
    e (e (core p)) = core p := by
  rw [restrict_apply, restrict_apply]
  obtain ⟨g, hg⟩ := Point.eq_translate (restrict e)
  rw [hg]
  exact congrArg core (Point.ext (by simp) rfl)

private theorem fix_pair (e : Node I ≃o Node I) (p : Point I) (b : Bool) :
    ∃ c, e (e (leaf p b)) = leaf p c := by
  obtain ⟨c, hc⟩ := map_leaf e p b
  obtain ⟨d, hd⟩ := map_leaf e (restrict e p) c
  have h := fix_core e p
  rw [restrict_apply, restrict_apply] at h
  exact ⟨d, by rw [hc, hd, Node.core.inj h]⟩

private theorem fix_leaf (e : Node I ≃o Node I) (p : Point I) (b : Bool) :
    e (e (e (e (leaf p b)))) = leaf p b := by
  obtain ⟨c, hc⟩ := fix_pair e p b
  by_cases hbc : b = c
  · subst c
    rw [hc, hc]
  obtain ⟨d, hd⟩ := fix_pair e p c
  have hcd : c ≠ d := by
    rintro rfl
    exact hbc (Node.leaf.inj (e.injective (e.injective (hc.trans hd.symm)))).2
  have : d = b := by cases b <;> cases c <;> cases d <;> simp_all
  rw [hc, hd, this]

/-- The homeomorphism group has exponent dividing four. -/
theorem fourth_power (h : Node I ≃ₜ Node I) : (h : Node I → Node I)^[4] = id := by
  let e := orderIso h
  have hfix (x : Node I) (p : Point I) (b : Bool) :
      e (e (e (e x))) ≤ leaf p b ↔ x ≤ leaf p b := by
    conv_lhs => rhs; rw [← fix_leaf e p b]
    simp only [e.le_iff_le]
  funext x
  change e (e (e (e x))) = x
  exact le_antisymm (le_of_leaves fun p b ↦ (hfix x p b).mpr)
    (le_of_leaves fun p b ↦ (hfix x p b).mp)

/-- In particular the homeomorphism group is torsion. -/
theorem torsion : TorsionHomeomorphismGroup (Node I) :=
  ⟨fun h ↦ ⟨4, by decide, fourth_power h⟩⟩

end TopologyByExample.FiniteSubsetOrder.LeafPairs
