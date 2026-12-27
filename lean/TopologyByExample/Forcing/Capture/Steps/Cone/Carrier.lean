/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Node
public import TopologyByExample.Forcing.Capture.Frame.Traces.Positive
public import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Names for the conditions on a positive cone

The operations forming powers, cylinders, Borel families and positivity
are uniform over transitive models. Thus names for a cone base and its
arity determine a name for the carrier of its forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureVertices CaptureTraces TreePoset

namespace CaptureFormula

variable {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- The power of a set is a uniform expression in the set and the arity. -/
@[zf_term]
theorem Term.tuples (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ CaptureTraces.tuples V (t V ρ) (s V ρ) :=
  FormulaMeta.term_funsIn hs ht

/-- The elementary cylinders are uniform in the set and the arity. -/
@[zf_term]
theorem Term.cylinders (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ CaptureTraces.cylinders V (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = CaptureTraces.cylinders V (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun V _ ↦ CaptureTraces.cylinders V)
      (fun _ _ ↦ cylinders_mem) ?_
    have hc : Uniform.{u} fun V _ ρ ↦ ρ 0 ⊆ CaptureTraces.tuples V (ρ 1) (ρ 2) ∧
        ∃ i ∈ ρ 2, ∃ j ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
          Cylinder (CaptureTraces.tuples V (ρ 1) (ρ 2)) (ρ 0) i j k := by
      unfold Cylinder
      uform_auto
    exact hc.of_iff fun _ _ _ hρ ↦ (and_iff_right (hρ 0)).symm.trans
      (mem_cylinders (hρ 1) (hρ 2)).symm
  exact ⟨fun V _ ρ h ↦ cylinders_mem _ (ht.mem V ρ h) _ (hs.mem V ρ h),
    app₃ (R := fun V _ y x z ↦ y = CaptureTraces.cylinders V x z) h (.var 0) ht.shift hs.shift⟩

/-- The family of Borel subsets of an internal power is a uniform expression. -/
@[zf_term]
theorem Term.borel (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ CaptureTraces.borel V (t V ρ) (s V ρ) :=
  (ht.tuples hs).generated (ht.cylinders hs)

/-- Positivity has a single formula for all powers in all extensions. -/
@[zf_formula]
theorem positive : Uniform.{u} fun V _ ρ ↦ CaptureTraces.Positive V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Positive Distinct CaptureVertices.Avoids
  uform_auto [FormulaMeta.u_isCountableIn]

end CaptureFormula

namespace PositiveCone

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X : ZFSet.{u}}

end PositiveCone

end TopologyByExample.Forcing
