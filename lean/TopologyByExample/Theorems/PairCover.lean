/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HilbertPairs
public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Data.ZMod.Basic

/-!
# The double covering of unordered pairs

Swapping the two coordinates generates an action of the group of order two.
Disjoint open neighbourhoods of the two points distinguish the orderings
locally and give a covering of the orbit space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.HilbertPairs

/-- Reverse the order of a configuration. -/
def opposite (x : Total) : Total := ⟨x.val.swap, x.property.symm⟩

theorem continuous_opposite : Continuous opposite :=
  (continuous_subtypeVal.snd.prodMk continuous_subtypeVal.fst).subtype_mk _

@[simp] theorem opposite_opposite (x : Total) : opposite (opposite x) = x := rfl

private theorem swap_cases (g : Multiplicative (ZMod 2)) :
    g = 1 ∨ g = Multiplicative.ofAdd (1 : ZMod 2) := by
  have h : ∀ z : ZMod 2, z = 0 ∨ z = 1 := by decide
  exact (h g.toAdd).imp (fun hg ↦ Multiplicative.toAdd.injective hg)
    (fun hg ↦ Multiplicative.toAdd.injective hg)

/-- The nonidentity element reverses the order. -/
scoped instance swapAction : MulAction (Multiplicative (ZMod 2)) Total where
  smul g x := if g.toAdd = 0 then x else opposite x
  one_smul x := ite_eq_left rfl
  mul_smul g h x := by
    change (if (g * h).toAdd = 0 then x else opposite x) =
      (if g.toAdd = 0 then (if h.toAdd = 0 then x else opposite x)
        else opposite (if h.toAdd = 0 then x else opposite x))
    rcases swap_cases g with rfl | rfl <;> rcases swap_cases h with rfl | rfl <;>
      simp [show (1 : ZMod 2) + 1 = 0 by decide]

/-- Unordered pairs of distinct points of the Hilbert cube. -/
abbrev Space := Quotient (MulAction.orbitRel (Multiplicative (ZMod 2)) Total)

/-- Forget the order of an ordered pair. -/
def project : Total → Space := Quotient.mk _

/-- Two configurations have the same image precisely when they coincide up to order. -/
theorem project_eq_iff {x y : Total} :
    project x = project y ↔ x = y ∨ x = opposite y := by
  unfold project
  rw [Quotient.eq'']
  change x ∈ MulAction.orbit (Multiplicative (ZMod 2)) y ↔ _
  constructor
  · rintro ⟨g, hg⟩
    rcases swap_cases g with rfl | rfl
    · exact Or.inl (hg.symm.trans (one_smul _ _))
    · exact Or.inr (hg.symm.trans (ite_eq_right one_ne_zero))
  · rintro (rfl | rfl)
    · exact ⟨1, one_smul _ _⟩
    · exact ⟨Multiplicative.ofAdd (1 : ZMod 2), ite_eq_right one_ne_zero⟩

/-- Disjoint neighbourhoods of the two points separate the two orders. -/
theorem quotient_covering : IsQuotientCoveringMap project (Multiplicative (ZMod 2)) where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    rcases swap_cases g with rfl | rfl
    · simp only [one_smul]
      exact continuous_id
    · change Continuous (fun v ↦ if (1 : ZMod 2) = 0 then v else opposite v)
      simpa using continuous_opposite
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint e := by
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation e.property
    have ho : IsOpen (Subtype.val ⁻¹' (U ×ˢ V) : Set Total) :=
      (hu.prod hv).preimage continuous_subtypeVal
    refine ⟨_, ho.mem_nhds ⟨hx, hy⟩, fun g h ↦ ?_⟩
    rcases swap_cases g with rfl | rfl
    · rfl
    · obtain ⟨_, ⟨x, hx, rfl⟩, hy⟩ := h
      change (if (1 : ZMod 2) = 0 then x else opposite x).val ∈ U ×ˢ V at hy
      rw [ite_eq_right one_ne_zero] at hy
      exact (disjoint_left.mp hd hx.1 hy.2).elim

end TopologyByExample.HilbertPairs
