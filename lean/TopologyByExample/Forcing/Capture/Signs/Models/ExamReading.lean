/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.ChangeBasis
public import TopologyByExample.Forcing.Capture.Signs.Small.SelectedProjection
import TopologyByExample.Forcing.Boolean.Language
import TopologyByExample.Forcing.Boolean.Expressions

/-!
# Reading exams on a named basis

The selection formulas give a name for each selected variable and a
Boolean value for each rational comparison with a coefficient. These
are the readings needed by the projection theorem. The same formulas
work for every forcing and every configuration parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace Language Walsh Program Germ TreePoset ForcingPoset

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {k t W S B X : ZFSet.{u}}
  {a : Selection.{u}}

namespace Program.Selection

/-- The indicated variable, specified on the actual configuration space. -/
def variableAt (a : Selection.{u}) (k e t i n v z : ZFSet.{u}) :=
  ∃ j ∈ ZFSet.omega, a.atIndex k e t i n j ∧ z = atLetter v t j

theorem variable_iff (h : a.Computes k chooseHeavy) (e t v z : ZFSet.{u}) (i n : ℕ) :
    a.variableAt k e t (zfNat i) (zfNat n) v z ↔
      z = seq v t (selectVar id (matrix (exam e t) i) n) := by
  constructor
  · rintro ⟨j, hj, he, rfl⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact congrArg (seq v t) ((h.index ∅ e t i n j).mp he).symm
  exact fun he ↦ ⟨_, zfNat_mem_omega _, (h.index ∅ e t i n _).mpr rfl, he⟩

/-- The variable formula accepts arbitrary indices in a formula environment. -/
theorem uniform_variable (a : Selection.{u}) (k e t i n v z : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ a.variableAt (ρ k) (ρ e) (ρ t) (ρ i) (ρ n) (ρ v) (ρ z) := by
  unfold variableAt atIndex input atLetter
  uform [Program.left, CaptureFormula.Term.value, a.position.use]

/-- The coefficient formula on one coded argument. -/
theorem uniform_cut (a : Selection.{u}) (k e t z : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ a.cut (unpack (ρ k)).2 (input (ρ e) (ρ t) ∅ (ρ t) ∅) (ρ z) := by
  unfold input
  uform [Program.right, a.coefficient.use]

variable (h : a.Computes k chooseHeavy) (hk : k ∈ M.carrier) (ht : t ∈ M.carrier)
include h hk ht

/-- One name for a variable, even when its position varies with the generic. -/
theorem read_variable (v e : Q.Name) (i n : ℕ) (hw : W ∈ M.carrier)
    (hv : ∀ y : Q.Generics, ∀ j, seq (v.eval y.property) t j ∈ W) :
    ∃ b : Q.ElementName W, ∀ y, b.eval y =
      seq (v.eval y.property) t (selectVar id (matrix (exam (e.eval y.property) t) i) n) := by
  have hm (m) := trans (omega_mem (M := M.carrier)) (zfNat_mem_omega m)
  let ρ := Name.env [Q.checkName hk, e, Q.checkName ht, Q.checkName (hm i), Q.checkName (hm n), v]
  let P (_ : Set ZFSet.{u}) (z : ZFSet.{u}) (r : ℕ → ZFSet.{u}) :=
    a.variableAt (r 0) (r 1) (r 2) (r 3) (r 4) (r 5) z
  have hp : Uniform fun V _ r ↦ P V (r 0) (fun i ↦ r (i + 1)) :=
    a.uniform_variable 1 2 3 4 5 6 0
  have he (y : Q.Generics) z :
      P (M.extend _ y.property).carrier z (fun j ↦ (ρ j).eval y.property) ↔
        z = seq (v.eval y.property) t
          (selectVar id (matrix (exam (e.eval y.property) t) i) n) := by
    simp only [P, ρ, Name.env_zero, Name.env_succ, Name.eval_checkName]
    exact variable_iff h _ _ _ _ _ _
  obtain ⟨τ, hτ⟩ := Q.witness ρ (fun V _ ↦ P V) hp fun G hg ↦
    ⟨_, subset_genericExtension _ hg.one_mem (trans hw (hv ⟨G, hg⟩ _)), (he ⟨G, hg⟩ _).mpr rfl⟩
  have hs (y : Q.Generics) := (he y _).mp (hτ y.val y.property)
  exact ⟨⟨τ, fun y ↦ (hs y).symm ▸ hv y _⟩, hs⟩

/-- Boolean values for the selected coefficient comparisons. -/
theorem read_cut (e : Q.Name) (i n : ℕ) (s : Finset ℕ) :
    HasCuts fun y : Q.Generics ↦
      let F := matrix (exam (e.eval y.property) t) i
      F n (s.image (selectVar id F)) := by
  intro q
  have hm (m) := trans (omega_mem (M := M.carrier)) (zfNat_mem_omega m)
  have hc : entry (i, n, s) q ∈ M.carrier :=
    pair_mem (pair_mem (hm _) (pair_mem (hm _) (pack_in (fun _ _ ↦ hm _))))
      (pair_mem (hm _) (pair_mem (hm _) (hm _)))
  let ρ := Name.env [Q.checkName hk, e, Q.checkName ht, Q.checkName hc]
  refine ⟨Q.boolean ρ _ (a.uniform_cut 0 1 2 3), fun y ↦ ?_⟩
  rw [point_boolean]
  simp only [ρ, Name.env_zero, Name.env_succ, Name.eval_checkName]
  exact h.compare ∅ _ _ _ _ _ _

end Program.Selection

/-- Reading the variables and the full coefficient array of one exam row. -/
theorem Walsh.Readings.of_exam (h : a.Computes k chooseHeavy) (hk : k ∈ M.carrier)
    (ht : t ∈ M.carrier)
    (v e : Q.Name) (i : ℕ) (hw : W ∈ M.carrier)
    (hv : ∀ y : Q.Generics, ∀ n, seq (v.eval y.property) t n ∈ W)
    (hi : ∀ y : Q.Generics, Function.Injective (seq (v.eval y.property) t)) :
    Readings W (Q := Q) (fun y ↦ ⟨_, hi y⟩) (fun y ↦ matrix (exam (e.eval y.property) t) i) :=
  ⟨fun n ↦ Selection.read_variable h hk ht v e i n hw hv,
    fun n s ↦ Selection.read_cut h hk ht e i n s⟩

end TopologyByExample.Forcing.CaptureSmall
