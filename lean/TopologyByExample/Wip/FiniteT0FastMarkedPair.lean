/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import TopologyByExample.Wip.FiniteT0FastRationalEuler
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Distinguishing summands by fundamental groups and homology

A connected summand carried into the other by a homeomorphism is a retract
of that other summand. The induced injections on fundamental groups and
integral homology give five obstructions to such a retraction. The two Euler
numbers determine whether their sum vanishes whenever one vanishes or both
spaces are rationally acyclic.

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

open CategoryTheory in
theorem injective_homology_retract {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (h : Function.LeftInverse r i) (n : ℕ) :
    Function.Injective (singularHomologyMap ℤ i n) := by
  have comp : r.comp i = ContinuousMap.id X := ContinuousMap.ext h
  apply Function.LeftInverse.injective (g := singularHomologyMap ℤ r n)
  intro x
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, comp,
    singularHomologyMap_id, ConcreteCategory.id_apply]

theorem torsionFreeHomology_retract {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (h : Function.LeftInverse r i)
    (ty : TorsionFreeHomologySpace Y) : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ injective_homology_retract i r h n ?_⟩
  rw [map_zero]
  exact ty.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- The first summand is connected and cannot retract from the second.
Either one Euler number vanishes or both are one. -/
abbrev CanSum (w v : ℕ) : Prop :=
  w.testBit 0 = false ∧ v.testBit 0 = false ∧ w.testBit 13 = true ∧
    ((w.testBit 24 = false ∧ v.testBit 24 = true) ∨
     (w.testBit 25 = false ∧ v.testBit 25 = true) ∨
     (w.testBit 26 = false ∧ v.testBit 26 = true) ∨
     (w.testBit 29 = false ∧ v.testBit 29 = true) ∨
     (w.testBit 30 = false ∧ v.testBit 30 = true)) ∧
    (w.testBit 31 = true ∨ v.testBit 31 = true ∨
      (w.testBit 28 = true ∧ v.testBit 28 = true))

/-- Bit masks for the conjunctive and disjunctive coordinates of this sum. -/
@[expose] def sumWord (w v : ℕ) : ℕ :=
  (3883933632 &&& (w &&& v)) ||| (3145728 &&& (w ||| v))

theorem sumWord_eq (w v : ℕ) :
    pairRow (wordRow32 w) (wordRow32 v) (w.testBit 31 && v.testBit 31) =
      wordRow32 (sumWord w v) := by
  funext i
  unfold wordRow32 sumWord
  simp only [Nat.testBit_or, Nat.testBit_and]
  fin_cases i <;> first | rfl | exact (Bool.or_false _).symm

theorem distinct_agrees {w v t : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [Finite X] [Finite Y] [T0Space X] [T0Space Y]
    (hx : ∀ i, (coordinate i).holds X ↔ wordRow32 w i = true)
    (hy : ∀ i, (coordinate i).holds Y ↔ wordRow32 v i = true)
    (hc : CanSum w v) (ht : sumWord w v = t) :
    ∀ i, (coordinate i).holds (X ⊕ Y) ↔ wordRow32 t i = true := by
  rw [← ht, ← sumWord_eq]
  let : PartialOrder X := specializationOrder X
  let : PartialOrder Y := specializationOrder Y
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let : Topology.IsUpperSet Y := FiniteT0.isUpperSet_specializationOrder Y
  obtain ⟨dx, dy, cx, groups, eu⟩ := hc
  have : PreconnectedSpace X := (hx 13).mpr cx
  refine pair_agrees (r := wordRow32 w) (s := wordRow32 v) hx hy ⟨dx, dy⟩ (.inl ?_) ?_
  · apply invariant_of_no_retract
    intro i r hr
    rcases groups with ⟨na, ab⟩ | ⟨ni, fi⟩ | ⟨nt, tf⟩ | ⟨nh, th⟩ | ⟨nz, z⟩
    · have a : AbelianFundamentalGroupSpace Y := (hy 24).mpr ab
      refine Bool.false_ne_true (na.symm.trans ((hx 24).mp ?_))
      refine ⟨fun x g l ↦ injective_retract i r hr x ?_⟩
      rw [map_mul, map_mul, a.out]
    · have a : FiniteFundamentalGroupSpace Y := (hy 25).mpr fi
      refine Bool.false_ne_true (ni.symm.trans ((hx 25).mp ⟨fun x ↦ ?_⟩))
      have := a.out (i x)
      exact Finite.of_injective _ (injective_retract i r hr x)
    · have a : TorsionFreeFundamentalGroupSpace Y := (hy 26).mpr tf
      refine Bool.false_ne_true (nt.symm.trans ((hx 26).mp ?_))
      refine ⟨fun x g n hn hg ↦ injective_retract i r hr x ?_⟩
      rw [map_one]
      exact a.out _ _ n hn (by rw [← map_pow, hg, map_one])
    · exact Bool.false_ne_true (nh.symm.trans ((hx 29).mp
        (torsionFreeHomology_retract i r hr ((hy 29).mpr th))))
    · have := (show TrivialFirstHomologySpace Y from (hy 30).mpr z).out
      exact Bool.false_ne_true (nz.symm.trans ((hx 30).mp
        ⟨(injective_homology_retract i r hr 1).subsingleton⟩))
  · have ex : eulerNumber X = 0 ↔ w.testBit 31 = true :=
      (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero X).symm.trans (hx 31)
    have ey : eulerNumber Y = 0 ↔ v.testBit 31 = true :=
      (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero Y).symm.trans (hy 31)
    rw [Bool.and_eq_true, ← ex, ← ey]
    rcases eu with a | b | ⟨a, b⟩
    · simp [ex.mpr a]
    · simp [ey.mpr b]
    · rw [DoubleCylinder.JoinRows.rational_euler ((hx 28).mpr a),
        DoubleCylinder.JoinRows.rational_euler ((hy 28).mpr b)]
      decide

theorem distinct_pair {w v t : ℕ}
    (h : wordRow32 w ∈ realisedRows) (k : wordRow32 v ∈ realisedRows)
    (hc : CanSum w v) (ht : sumWord w v = t) :
    wordRow32 t ∈ realisedRows := by
  obtain ⟨X, _, _, _, hx⟩ := h
  obtain ⟨Y, _, _, _, hy⟩ := k
  exact ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, distinct_agrees hx hy hc ht⟩

/-- Share the decision procedure for the summand conditions across catalogue entries. -/
@[expose] def checkSum (w v t : ℕ) : Bool :=
  decide (CanSum w v ∧ sumWord w v = t)

/-- Form a sum of models distinguished by a retraction obstruction. -/
@[expose] def distinctSum {w v t : ℕ} (x : Certified w) (y : Certified v)
    (h : checkSum w v t = true) : Certified t :=
  let ok : CanSum w v ∧ sumWord w v = t := of_decide_eq_true h
  ⟨x.model.sum y.model, distinct_agrees x.correct y.correct ok.1 ok.2⟩

assert_standard_axioms distinct_pair

end TopologyByExample.FinitePoset.FastSum
