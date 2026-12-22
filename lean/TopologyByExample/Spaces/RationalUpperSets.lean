/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableChainSpaces
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Algebra.Order.Group.OrderIso
import Mathlib.Tactic.Linarith

/-!
# The rational numbers with the topology of upper sets

The rational numbers, with every upward closed set open, form a countable homogeneous `T₀`
Alexandrov space whose open sets form a chain. No point has an immediate predecessor, so the space
does not carry the Scott topology, and its homeomorphism group is not abelian.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

/-- The rational numbers with the topology whose open sets are the upper sets. -/
def RationalUpperSets : Type := ℚ

namespace RationalUpperSets

instance : LinearOrder RationalUpperSets := inferInstanceAs (LinearOrder ℚ)

instance : TopologicalSpace RationalUpperSets := Topology.upperSet RationalUpperSets

instance : Countable RationalUpperSets := inferInstanceAs (Countable ℚ)

instance : Nontrivial RationalUpperSets := inferInstanceAs (Nontrivial ℚ)

theorem isOpen_iff (s : Set RationalUpperSets) : IsOpen s ↔ IsUpperSet s := Iff.rfl

instance : HereditarilyConnectedSpace RationalUpperSets :=
  ChainSpace.hereditarilyConnected isOpen_iff

instance : T0Space RationalUpperSets := ChainSpace.t0Space isOpen_iff

instance : AlexandrovDiscrete RationalUpperSets := ChainSpace.alexandrovDiscrete isOpen_iff

/-- An order automorphism of the rational numbers is a homeomorphism. -/
theorem exists_homeo (g : ℚ ≃o ℚ) : ∃ h : RationalUpperSets ≃ₜ RationalUpperSets,
    ∀ x : ℚ, h (show RationalUpperSets from x) = (show RationalUpperSets from g x) :=
  ChainSpace.exists_homeo (X := RationalUpperSets) isOpen_iff g

theorem homogeneousSpace : HomogeneousSpace RationalUpperSets := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨h, hh⟩ := exists_homeo (OrderIso.addRight ((show ℚ from y) - (show ℚ from x)))
  refine ⟨h, (hh x).trans ?_⟩
  exact add_sub_cancel (show ℚ from x) (show ℚ from y)

theorem not_compactSpace : ¬CompactSpace RationalUpperSets := fun _ ↦ by
  obtain ⟨m, hm⟩ := ChainSpace.exists_isBot (X := RationalUpperSets) isOpen_iff
  exact (sub_one_lt (show ℚ from m)).not_ge (hm (show ℚ from (show ℚ from m) - 1))

theorem not_hasGenericPoint : ¬HasGenericPoint RationalUpperSets := fun h ↦ by
  obtain ⟨m, hm⟩ := (ChainSpace.hasGenericPoint_iff isOpen_iff).1 h
  exact (lt_add_one (show ℚ from m)).not_ge (hm (show ℚ from (show ℚ from m) + 1))

theorem not_scottTopologySpace : ¬ScottTopologySpace RationalUpperSets := fun h ↦ by
  obtain ⟨p, hp⟩ := (ChainSpace.scottTopologySpace_iff isOpen_iff).1 h (show ℚ from 0)
    (not_isMin_iff.2 ⟨show ℚ from -1, show (-1 : ℚ) < 0 by norm_num⟩)
  have key (q : ℚ) (hq : q < 0) : q < q / 2 ∧ q / 2 < 0 := by constructor <;> linarith
  exact hp.2 (c := show ℚ from (show ℚ from p) / 2) (key p hp.lt).1 (key p hp.lt).2

theorem not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup RationalUpperSets := fun h ↦ by
  obtain ⟨f, hf⟩ := exists_homeo (OrderIso.addRight (1 : ℚ))
  obtain ⟨g, hg⟩ := exists_homeo (OrderIso.mulRight₀ (2 : ℚ) two_pos)
  have h₁ : g (f (show ℚ from 0)) = f (g (show ℚ from 0)) := DFunLike.congr_fun (h.out f g) _
  rw [hf, hg, hg, hf] at h₁
  have h' : ((0 : ℚ) + 1) * 2 = 0 * 2 + 1 := h₁
  norm_num at h'

end RationalUpperSets

end TopologyByExample
