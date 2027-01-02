/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Statement
public import TopologyByExample.Forcing.Logic.DependentChoice
public import TopologyByExample.Forcing.Logic.WellOrdering

/-!
# Choice statements over transitive ZF models

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- The axiom and the topology proofs use the same closed formula. -/
def CountableChoiceIn.statement : Statement.{u} (fun M _ ↦ CountableChoiceIn M) :=
  ⟨countableChoice, rfl, fun _ _ ↦ satisfies_countableChoice_iff⟩

/-- A single literal sentence in all universes. -/
def RealChoiceIn.statement : Statement.{u} (fun M _ ↦ RealChoiceIn M) :=
  ⟨countableRealChoice, rfl, fun _ _ ↦ satisfies_countableRealChoice_iff⟩

/-- Dependent choice from every prescribed starting point. -/
def DependentChoiceIn.statement : Statement.{u} (fun M _ ↦ DependentChoiceIn M) :=
  ⟨dependentChoice, rfl, fun _ _ ↦ satisfies_dependentChoice_iff⟩

/-- Choice functions on families of nonempty sets. -/
def ChoiceFunctionsIn.statement : Statement.{u} (fun M _ ↦ ChoiceFunctionsIn M) :=
  ⟨choiceFunctions, rfl, fun _ _ ↦ satisfies_choiceFunctions_iff⟩

/-- Well-orderability of all sets. -/
def ChoiceIn.statement : Statement.{u} (fun M _ ↦ ChoiceIn M) :=
  ⟨zfcChoice, rfl, fun _ _ ↦ satisfies_zfcChoice_iff TransitiveZF.trans⟩

theorem AxiomSystem.zfDCNotChoice_iff (M : Set ZFSet.{u}) [TransitiveZF M] :
    zfDCNotChoice.TrueIn M ↔ DependentChoiceIn M ∧ ¬ ChoiceIn M :=
  (ChoiceFunctionsIn.statement.not.trueIn zfDC).trans
    (and_congr (zfDC_iff M) (not_congr choiceFunctions_iff_choice))

end TopologyByExample.Forcing
