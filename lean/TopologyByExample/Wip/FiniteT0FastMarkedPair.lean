/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0Concrete
import TopologyByExample.Wip.FiniteT0FastRationalEuler
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Distinguishing summands by their fundamental groups

A connected summand carried into the other by a homeomorphism is a retract
of that other summand. Commutativity and torsion freedom of the fundamental
groups pass to retracts. Either obstruction ensures the summand is invariant,
regardless of how many points the two witnesses have.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.FastSum

open FiniteT0 CWComplexes

theorem injective_retract {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (h : Function.LeftInverse r i) (x : X) :
    Function.Injective (FundamentalGroup.map i x) := by
  apply Function.LeftInverse.injective (g := FundamentalGroup.mapOfEq r (h x))
  rintro ⟨p⟩
  refine Quotient.inductionOn p (fun γ ↦ ?_)
  rw [FundamentalGroup.mapOfEq_apply]
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast
    (by apply Path.ext; funext t; exact (h (γ t)).symm) rfl⟩

theorem distinct_agrees {w v t : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [Finite X] [Finite Y] [T0Space X] [T0Space Y]
    (hx : ∀ i, (coordinate i).holds X ↔ wordRow32 w i = true)
    (hy : ∀ i, (coordinate i).holds Y ↔ wordRow32 v i = true)
    (hc : w.testBit 0 = false ∧ v.testBit 0 = false ∧ w.testBit 13 = true ∧
      ((w.testBit 24 = false ∧ v.testBit 24 = true) ∨
        (w.testBit 26 = false ∧ v.testBit 26 = true)) ∧
      ((w.testBit 31 = true ∧ v.testBit 31 = true ∧ t.testBit 31 = true) ∨
        (w.testBit 28 = true ∧ v.testBit 28 = true ∧ t.testBit 31 = false)))
    (ht : ∀ i, pairRow (wordRow32 w) (wordRow32 v) (t.testBit 31) i = wordRow32 t i) :
    ∀ i, (coordinate i).holds (X ⊕ Y) ↔ wordRow32 t i = true := by
  rw [← funext ht]
  let : PartialOrder X := specializationOrder X
  let : PartialOrder Y := specializationOrder Y
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : Topology.IsUpperSet Y := FiniteT0.isUpperSet_specializationOrder Y
  obtain ⟨dx, dy, cx, groups, eu⟩ := hc
  have : PreconnectedSpace X := (hx 13).mpr cx
  refine pair_agrees (r := wordRow32 w) (s := wordRow32 v) hx hy ⟨dx, dy⟩ (.inl ?_) ?_
  · apply invariant_of_no_retract
    intro i r hr
    rcases groups with ⟨na, ab⟩ | ⟨nt, tf⟩
    · have a : AbelianFundamentalGroupSpace Y := (hy 24).mpr ab
      refine Bool.false_ne_true (na.symm.trans ((hx 24).mp ?_))
      refine ⟨fun x g l ↦ injective_retract i r hr x ?_⟩
      rw [map_mul, map_mul, a.out]
    · have a : TorsionFreeFundamentalGroupSpace Y := (hy 26).mpr tf
      refine Bool.false_ne_true (nt.symm.trans ((hx 26).mp ?_))
      refine ⟨fun x g n hn hg ↦ injective_retract i r hr x ?_⟩
      rw [map_one]
      exact a.out _ _ n hn (by rw [← map_pow, hg, map_one])
  · rcases eu with ⟨a, b, c⟩ | ⟨a, b, c⟩
    · rw [(eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero X).mp ((hx 31).mpr a),
        (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero Y).mp ((hy 31).mpr b), c]
      simp
    · rw [DoubleCylinder.JoinRows.rational_euler ((hx 28).mpr a),
        DoubleCylinder.JoinRows.rational_euler ((hy 28).mpr b), c]
      decide

theorem distinct_pair {w v t : ℕ}
    (h : wordRow32 w ∈ realisedRows) (k : wordRow32 v ∈ realisedRows)
    (hc : w.testBit 0 = false ∧ v.testBit 0 = false ∧ w.testBit 13 = true ∧
      ((w.testBit 24 = false ∧ v.testBit 24 = true) ∨
        (w.testBit 26 = false ∧ v.testBit 26 = true)) ∧
      ((w.testBit 31 = true ∧ v.testBit 31 = true ∧ t.testBit 31 = true) ∨
        (w.testBit 28 = true ∧ v.testBit 28 = true ∧ t.testBit 31 = false)))
    (ht : ∀ i, pairRow (wordRow32 w) (wordRow32 v) (t.testBit 31) i = wordRow32 t i) :
    wordRow32 t ∈ realisedRows := by
  obtain ⟨X, _, _, _, hx⟩ := h
  obtain ⟨Y, _, _, _, hy⟩ := k
  exact ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, distinct_agrees hx hy hc ht⟩

/-- Form a sum of models whose groups distinguish the two summands. -/
@[expose] def distinctSum {w v t : ℕ} (x : Certified w) (y : Certified v)
    (hc : w.testBit 0 = false ∧ v.testBit 0 = false ∧ w.testBit 13 = true ∧
      ((w.testBit 24 = false ∧ v.testBit 24 = true) ∨
        (w.testBit 26 = false ∧ v.testBit 26 = true)) ∧
      ((w.testBit 31 = true ∧ v.testBit 31 = true ∧ t.testBit 31 = true) ∨
        (w.testBit 28 = true ∧ v.testBit 28 = true ∧ t.testBit 31 = false)))
    (ht : ∀ i, pairRow (wordRow32 w) (wordRow32 v) (t.testBit 31) i = wordRow32 t i) :
    Certified t :=
  ⟨x.model.sum y.model, distinct_agrees x.correct y.correct hc ht⟩

assert_standard_axioms distinct_pair

end TopologyByExample.FinitePoset.FastSum
