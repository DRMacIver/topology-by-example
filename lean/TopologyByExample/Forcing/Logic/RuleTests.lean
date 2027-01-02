/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.RowWitnesses

/-!
# Using the generated topology rules

Keep the public calls and the shape of the returned witnesses
under test. The surrounding models need not satisfy Choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

open Topology AxiomSystem Internal

variable {w X τ : S.Name}

example : T.counterexample.assumptions = [] := rfl
example : T.onSpace.assumptions = [.extensionality] := rfl
example : F.onSpace.assumptions = [.extensionality, .separation] := rfl
example : SetAxiom.replacement ∈ F.witness.assumptions := by decide
example : SetAxiom.replacement ∉ Mp.witness.assumptions := by decide

example (h : S.ForcesTheory p zf.theory) (ht : T.forcing S p)
    (hw : Naturals.forcing S p w) (hs : IsTopology.forcing S p X τ)
    (hc : Compact.forcing S p w X τ) (hh : Hausdorff.forcing S p X τ)
    (hx : Small.forcing S p w X) : SeqCompact.forcing S p w X τ :=
  ht.onSpace hw hs hc hh hx h.named

example (h : S.ForcesTheory p zf.theory) (hn : S.Forces p T.formula.not) :
    P.DenseBelow p fun q => ∃ w X τ,
      Naturals.forcing S q w ∧ T.Counterexample.forcing S q w X τ :=
  T.forcing.witness hn h.from_zf

example (h : S.ForcesTheory p zermeloWithoutFoundation.theory) (hn : S.Forces p Mp.formula.not) :
    P.DenseBelow p fun q => ∃ w b R X τ Y σ, Naturals.forcing S q w ∧
      Two.forcing S q b ∧ FunctionSpace.forcing S q w b R ∧
      Mp.Counterexample.forcing S q w b R X τ Y σ :=
  Mp.forcing.witness hn h.named

example (h : S.ForcesTheory p zfWithoutFoundation.theory)
    (hn : S.Forces p (Row.formula [.yes .A, .no .F, .no .Tr]))
    (hw : Naturals.forcing S p w) :
    P.DenseBelow p fun q => ∃ κ X τ D R f,
      A.forcing S q ∧ Hartogs.forcing S q w κ ∧ F.Counterexample.forcing S q w κ X τ D ∧
      Power.forcing S q w R ∧ Tr.Counterexample.forcing S q w R f := by
  apply (hn.showRowAt hw h.canFind).map
  intro q _ seen
  obtain ⟨κ, X, τ, D, hκ, hF⟩ := seen.no .F
  obtain ⟨R, f, hR, hTr⟩ := seen.no .Tr
  exact ⟨κ, X, τ, D, R, f, (A.forced _ _).mp (seen.yes .A), hκ, hF, hR, hTr⟩

end NameModel

end TopologyByExample.Forcing
