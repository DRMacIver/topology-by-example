/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Definability.CountableChoice

/-!
# Choice on a finite set

The relation need not be definable. Any finite family of ordered pairs of
members of the model is a set in the model. This is where using an ambient
selector is legitimate, in contrast to even a countably infinite domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- An external specification on a finite domain yields an internal choice function. -/
theorem exists_selector_of_finite {M : Set ZFSet.{u}} [TransitiveZF M]
    {I X : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop} (hi : I ∈ M)
    (hf : {i | i ∈ I}.Finite) (hx : X ∈ M) (h : ∀ i ∈ I, ∃ x ∈ X, P i x) :
    ∃ f ∈ M, ZFSet.IsFunc I X f ∧ ∀ i ∈ I, P i (apply f i) := by
  classical
  let g (i : ZFSet.{u}) := if h' : i ∈ I then (h i h').choose else ∅
  have hg (i : ZFSet.{u}) (hi : i ∈ I) : g i ∈ X ∧ P i (g i) := by
    simpa only [g, dite_eq_left hi] using (h i hi).choose_spec
  obtain ⟨f, hfm, -, hmem⟩ := exists_isFiniteIn_of_finite
    (hf.image fun i ↦ ZFSet.pair i (g i)) (M := M) (by
      rintro _ ⟨i, hi', rfl⟩
      exact pair_mem (trans hi hi') (trans hx (hg i hi').1))
  have he (i : ZFSet.{u}) (hi : i ∈ I) : ZFSet.pair i (g i) ∈ f :=
    (hmem _).mpr ⟨i, hi, rfl⟩
  have hfn : ZFSet.IsFunc I X f := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ⟨g i, he i hi, fun y hy ↦ ?_⟩⟩
    · obtain ⟨i, hi, rfl⟩ := (hmem _).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, (hg i hi).1⟩
    obtain ⟨j, _, h⟩ := (hmem _).mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rfl
  refine ⟨f, hfm, hfn, fun i hi ↦ ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hfn) (he i hi)]
  exact (hg i hi).2

/-- Finite choice is a theorem of ZF, with no constraint on the target. -/
theorem IsFiniteIn.choiceOn {M : Set ZFSet.{u}} [TransitiveZF M] {I X : ZFSet.{u}}
    (h : IsFiniteIn M I) (hi : I ∈ M) (hx : X ∈ M) : ChoiceOn M I X :=
  fun R _ ↦ exists_selector_of_finite hi h.finite hx (P := fun i x ↦ ZFSet.pair i x ∈ R)

end TopologyByExample.Forcing
