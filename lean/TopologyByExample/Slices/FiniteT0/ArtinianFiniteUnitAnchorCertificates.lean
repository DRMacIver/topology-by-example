/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitAnchorGeometry

/-!
# Packed tests with a contractible component replaced

Keep a finite list of geometric and algebraic predicates on the
quotient. The isolated point of the new component can be chosen
before the cardinal is specified.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Anchor

open MarkedFibres FrameOrder

/-- Geometric and algebraic tests preserved by the replacement. -/
def Prepared (r : Slices.Row 32) (a : Bool) :=
  ∃ (T : Type) (_ : TopologicalSpace T) (_ : Finite T) (_ : T0Space T),
    ¬NormalSpace T ∧ ¬ExtremallyDisconnected T ∧ ¬PreconnectedSpace T ∧
    AdmitsHSpaceStructure T ∧
    (SemiregularSpace T ↔ r 10 = true) ∧ (DimAtMostOneSpace T ↔ r 12 = true) ∧
    (AsphericalSpace T ↔ r 23 = true) ∧ (AbelianFundamentalGroupSpace T ↔ r 24 = true) ∧
    (FiniteFundamentalGroupSpace T ↔ r 25 = true) ∧
    (TorsionFreeFundamentalGroupSpace T ↔ r 26 = true) ∧
    (TorsionFreeHomologySpace T ↔ r 29 = true) ∧ (TrivialFirstHomologySpace T ↔ r 30 = true) ∧
    (EulerCharacteristicZeroSpace T ↔ r 31 = true) ∧ Nonempty (UnitSites T (a = true))

/-- Take a rigid framed source with a disconnected H-space structure. -/
theorem word {w : ℕ} {a p : Bool} (f : Framed (wordRow32 w) false p)
    (h : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 13 = false ∧
      w.testBit 21 = true) : Prepared (wordRow32 w) a := by
  obtain ⟨X, _, _, _, _, g, -, -, -, ⟨d⟩⟩ := f
  obtain ⟨hn, he, hc, hu⟩ := h
  have : AdmitsHSpaceStructure X := (g 21).mpr hu
  rw [show (false = true) = False from propext (iff_false_intro Bool.false_ne_true)] at d
  obtain ⟨T, _, _, _, i, e⟩ := replace d (fun k ↦ Bool.false_ne_true (hn.symm.trans ((g 8).mp k)))
    (fun k ↦ Bool.false_ne_true (he.symm.trans ((g 11).mp k)))
    (fun k ↦ Bool.false_ne_true (hc.symm.trans ((g 13).mp k))) (a = true)
  obtain ⟨_, v, z⟩ := i.agrees
  exact ⟨T, inferInstance, inferInstance, inferInstance, i.normal, i.extremal,
    i.disconnected, i.unit, i.semi.trans (g 10), i.dim.trans (g 12),
    v.aspherical.trans (z.aspherical.symm.trans (g 23)),
    v.abelianFundamentalGroup.trans (z.abelianFundamentalGroup.symm.trans (g 24)),
    v.finiteFundamentalGroup.trans (z.finiteFundamentalGroup.symm.trans (g 25)),
    v.torsionFreeFundamentalGroup.trans (z.torsionFreeFundamentalGroup.symm.trans (g 26)),
    v.torsionFreeHomology.trans (z.torsionFreeHomology.symm.trans (g 29)),
    v.trivialFirstHomology.trans (z.trivialFirstHomology.symm.trans (g 30)),
    i.euler.trans (g 31), e⟩

end TopologyByExample.FinitePoset.Extended.Anchor
