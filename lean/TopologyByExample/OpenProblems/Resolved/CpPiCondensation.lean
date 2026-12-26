/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpPiCylinders
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A nonseparable discrete space whose function space condenses onto a space of countable π-weight

TBE-OP-2302 asks whether such a condensation forces the original
space to be separable. Take one point and a copy of the reals, all
discrete. Use the exponential of the value at the first point as
the parameter of the interpolated cubes. Separability of the product
of continuum many lines gives the countable dense family of samples.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpPi

open TkachukCpOpenProblems

private abbrev X := WithDiscreteTopology (Unit ⊕ ℝ)

private def e : X ≃ (Unit ⊕ ℝ) := WithTopology.equiv _ ⊥

private noncomputable def param (g : CpSpace X) : Source :=
  (⟨Real.exp (g.val (e.symm (.inl ()))), Real.exp_pos _⟩, fun x ↦ g.val (e.symm (.inr x)))

private theorem continuous_param : Continuous param := by
  have ev (x : X) : Continuous (fun g : CpSpace X ↦ g.val x) :=
    (continuous_apply x).comp continuous_subtypeVal
  exact ((Real.continuous_exp.comp (ev (e.symm (.inl ())))).subtype_mk _).prodMk
    (continuous_pi fun x ↦ ev (e.symm (.inr x)))

private theorem bijective_param : Bijective param := by
  constructor
  · intro g h he
    apply Subtype.ext
    funext x
    obtain ⟨u, rfl⟩ := e.symm.surjective x
    rcases u with ⟨⟩ | y
    · exact Real.exp_injective (congrArg (fun a : Source ↦ a.1.val) he)
    · exact congrArg (fun a : Source ↦ a.2 y) he
  · intro a
    let f := Sum.elim (fun _ : Unit ↦ Real.log a.1.val) a.2
    refine ⟨⟨fun x ↦ f (e x), continuous_of_discreteTopology⟩, Prod.ext (Subtype.ext ?_) ?_⟩
    · change Real.exp (f (e (e.symm (.inl ())))) = a.1.val
      rw [e.apply_symm_apply]
      exact Real.exp_log a.1.property
    · funext x
      change f (e (e.symm (.inr x))) = a.2 x
      rw [e.apply_symm_apply]
      rfl

private theorem condensation (d : Data) : CondensesOnto (CpSpace X) (range (code d)) := by
  let f (g : CpSpace X) : range (code d) := ⟨code d (param g), mem_range_self _⟩
  refine ⟨f, ((continuous_code d).comp continuous_param).subtype_mk _, ?_, ?_⟩
  · intro g h he
    exact bijective_param.1 (injective_code d (congrArg Subtype.val he))
  · rintro ⟨_, a, rfl⟩
    obtain ⟨g, rfl⟩ := bijective_param.2 a
    exact ⟨g, rfl⟩

/-- TBE-OP-2302, negative in ZFC. -/
public theorem op2302 : ¬ CpCondensesOntoCountablePiWeightImpliesSeparable := by
  intro h
  have hcard : #ℝ ≤ #(ℕ → Bool) := by
    simp only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0, mk_real, le_refl]
  obtain ⟨i⟩ := (le_def _ _).mp hcard
  have : SeparableSpace (ℝ → ℝ) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective i i.injective
  obtain ⟨d, hd⟩ := exists_dense_seq Sample
  have hsep := h X (range (code d)) inferInstance inferInstance (small d hd) (condensation d)
  have hunc : Uncountable X :=
    (e.symm.injective.comp (Sum.inr_injective (α := Unit) (β := ℝ))).uncountable
  exact hunc.not_countable (separableSpace_iff_countable.mp hsep)

end TopologyByExample.OpenProblems.Resolved.CpPi
