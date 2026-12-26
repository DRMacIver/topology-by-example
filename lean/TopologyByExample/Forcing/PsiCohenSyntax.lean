/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
public import TopologyByExample.Forcing.PsiCohenStatement
import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# A sentence for failure of countable separation

Bind ω and its first two cardinal successors before quantifying over
matrices. Thus the same sentence expresses the obstruction in every
transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PsiCohen

open PureDelta0 TransitiveModel

private def SuccessorAt (T : Set ZFSet.{u}) (a b : ZFSet.{u}) : Prop :=
  b.IsOrdinal ∧ ¬HasInjectionIn T b a ∧ ∀ i ∈ b, HasInjectionIn T i a

private theorem successor_def (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ SuccessorAt T (ρ a) (ρ b)) :=
  (isOrdinal b).toPureFormula.and ((PureFormula.hasInjectionIn b a).not.and
    (PureFormula.ball b (PureFormula.hasInjectionIn 0 (a + 1))))

private theorem successor_iff {T : Set ZFSet.{u}} [TransitiveModel T]
    {a b : ZFSet.{u}} (ha : a ∈ T) : SuccessorAt T a b ↔ b = cardSuccIn T a := by
  constructor
  · rintro ⟨ho, hno, hi⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous ho (isOrdinal_cardSuccIn ha) with h | he | h
    · exact (hno (hasInjectionIn_of_mem_cardSuccIn ha h)).elim
    · exact he
    exact (not_hasInjectionIn_cardSuccIn ha (hi _ h)).elim
  rintro rfl
  exact ⟨isOrdinal_cardSuccIn ha, not_hasInjectionIn_cardSuccIn ha,
    fun _ h ↦ hasInjectionIn_of_mem_cardSuccIn ha h⟩

private theorem many_def (w X Z i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Many (ρ w) (ρ X) (ρ Z) (ρ i)) :=
  ball w (bex (w + 1) ((mem 1 0).and
    ((mem 0 (Z + 2)).and (pair_mem (i + 2) 0 (X + 2)))))

private theorem obstruction_def (w I : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ NoPartitionAt T (ρ w) (ρ I)) :=
  PureFormula.all (PureFormula.ex ((subset 0 (I + 2)).toPureFormula.and
    ((PureFormula.hasInjectionIn 0 (w + 2)).and
      (PureFormula.all (((ball 1 (many_def (w + 4) 3 1 0)).imp
        (bex (I + 3) ((mem 0 2).not.and (many_def (w + 4) 3 1 0)))).toPureFormula)))))

private def Expanded (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ a ∈ T, SuccessorAt T w a ∧
    ∃ b ∈ T, SuccessorAt T a b ∧ NoPartitionAt T w b

private theorem expanded_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ Expanded T) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex
    ((successor_def 1 0).and (PureFormula.ex
      ((successor_def 1 0).and (obstruction_def 2 0))))))

private theorem expanded_iff (T : Set ZFSet.{u}) [TransitiveModel T] :
    Expanded T ↔ NoPartitionIn T := by
  constructor
  · rintro ⟨_, hw, rfl, a, ha, hsa, b, _, hsb, h⟩
    rw [(successor_iff ha).mp hsb, (successor_iff hw).mp hsa] at h
    exact h
  exact fun h ↦ ⟨_, omega_mem, rfl, _, aleph1In_mem, (successor_iff omega_mem).mpr rfl,
    _, aleph2In_mem, (successor_iff aleph1In_mem).mpr rfl, h⟩

/-- Uniform interpretation of the obstruction by one closed sentence. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], (Satisfies T φ ↔ NoPartitionIn T) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun T _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := T)) φ.freeBound φ (Expanded T)
    (hφ T trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem T)).trans (expanded_iff T)

end TopologyByExample.Forcing.PsiCohen
