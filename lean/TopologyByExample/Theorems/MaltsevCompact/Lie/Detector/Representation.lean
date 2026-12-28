/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Invariant
public import TopologyByExample.Theorems.SpecialTwo.General

/-!
# Conjugation representations on Lie ideals

A connected compact matrix group acts continuously by invertible
complex linear maps on each ideal of its complexification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

open SpecialTwo

namespace MatrixIdeal

variable {I : Submodule ℂ (Mat ι)} (h : MatrixIdeal S I) (hs : IsPreconnected S.carrier)

/-- Conjugation restricted to an ideal. -/
def conjugation (g : S.carrier) : Module.End ℂ I where
  toFun x := ⟨g.val * x.val * g.valᴴ, h.group_stable hs g.property x.property⟩
  map_add' x y := Subtype.ext (by
    change g.val * (x.val + y.val) * g.valᴴ = _
    rw [mul_add, add_mul]
    rfl)
  map_smul' z x := Subtype.ext (by
    change g.val * (z • x.val) * g.valᴴ = _
    rw [mul_smul_comm, smul_mul_assoc]
    rfl)

theorem conjugation_apply (g : S.carrier) (x : I) :
    (h.conjugation hs g x).val = g.val * x.val * g.valᴴ := rfl

theorem conjugation_injective (g : S.carrier) :
    Function.Injective (h.conjugation hs g) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro x hx
  have he := congrArg Subtype.val hx
  rw [conjugation_apply, Submodule.coe_zero] at he
  have he' := congrArg (fun Y ↦ g.valᴴ * Y * g.val) he
  simp only [← mul_assoc, S.left g.property, one_mul, mul_zero, zero_mul] at he'
  rw [mul_assoc, S.left g.property, mul_one] at he'
  exact Subtype.ext he'

/-- Continuous conjugation representation on an invariant ideal. -/
def representation : C(S.carrier, General I) where
  toFun g := General.ofLinear _ (h.conjugation_injective hs g)
  continuous_toFun := by
    refine General.continuous_iff.mpr fun x ↦ ?_
    have hg : Continuous (fun g : S.carrier ↦ g.val) := continuous_subtypeVal
    exact ((hg.mul continuous_const).mul hg.matrix_conjTranspose).subtype_mk _

theorem representation_apply (g : S.carrier) (x : I) :
    ((h.representation hs g).val x).val = g.val * x.val * g.valᴴ := rfl

end MatrixIdeal

end TopologyByExample.MaltsevCompact.Lie
