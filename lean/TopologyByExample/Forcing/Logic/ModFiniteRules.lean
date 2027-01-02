/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingPrinciples
public import TopologyByExample.Forcing.Logic.ForcedLaws
public import TopologyByExample.Forcing.Logic.FunctionSets

/-!
# Applying Tr and finding a nontrivial automorphism

Keep the total relation representing the automorphism. Replacing
that relation by a function on representatives would introduce a
choice problem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable {M : MembershipModel.{u}} {w R f : M.Domain}

/-- A relation inducing a mod-finite order automorphism with no trivializing map. -/
def Tr.Counterexample (M : MembershipModel.{u}) (w R f : M.Domain) : Prop :=
  Total M R f ∧ LiftsOrderAut M w R f ∧ ¬ ∃ g, M.Maps w w g ∧ GivenByMap M w R f g

theorem Tr.onRelation [M.Has .extensionality] (h : Tr M) (hw : M.Naturals w)
    (hR : Power M w R) (ht : Total M R f) (ha : LiftsOrderAut M w R f) :
    ∃ g, M.Maps w w g ∧ GivenByMap M w R f g := by
  obtain ⟨a, ha', b, hb, law⟩ := h
  rw [ha'.unique hw] at hb law
  rw [hb.unique hR] at law
  exact law f ht ha

theorem Tr.counterexample (h : ¬ Tr M) (hw : M.Naturals w) (hR : Power M w R) :
    ∃ f, Tr.Counterexample M w R f := by
  apply Classical.byContradiction
  intro none
  apply h
  refine ⟨w, hw, R, hR, fun f ht ha => ?_⟩
  exact Classical.byContradiction fun fail => none ⟨f, ht, ha, fail⟩

theorem Tr.Counterexample.refute [M.Has .extensionality] (h : Tr.Counterexample M w R f)
    (hw : M.Naturals w) (hR : Power M w R) : ¬ Tr M :=
  fun law => h.2.2 (law.onRelation hw hR h.1 h.2.1)

theorem Tr.witnessAt [M.Has .powerset] (h : ¬ Tr M) (hw : M.Naturals w) :
    ∃ R f, Power M w R ∧ Tr.Counterexample M w R f := by
  obtain ⟨f, bad⟩ := Tr.counterexample h hw (power_spec w)
  exact ⟨_, f, power_spec w, bad⟩

theorem Tr.witness [M.Has .extensionality] [M.Has .powerset] [M.Has .separation]
    [M.Has .infinity] (h : ¬ Tr M) :
    ∃ w R f, M.Naturals w ∧ Power M w R ∧ Tr.Counterexample M w R f := by
  obtain ⟨w, hw⟩ := exists_naturals (M := M)
  obtain ⟨R, f, hR, bad⟩ := Tr.witnessAt h hw
  exact ⟨w, R, f, hw, hR, bad⟩

theorem Tr.failure_iff [M.Has .extensionality]
    (hw : M.Naturals w) (hR : Power M w R) :
    ¬ Tr M ↔ ∃ f, Tr.Counterexample M w R f :=
  ⟨fun h => Tr.counterexample h hw hR,
    fun ⟨_, h⟩ => h.refute hw hR⟩

derive_membership Tr.Counterexample
derive_forcing Tr.Counterexample
derive_law Tr.onRelation
derive_law Tr.counterexample
derive_law Tr.Counterexample.refute
derive_law Tr.witnessAt
derive_law Tr.witness
derive_forcing_law Tr.onRelation as Tr.forcing.onRelation
derive_forcing_law Tr.counterexample as Tr.forcing.find
derive_forcing_law Tr.Counterexample.refute as Tr.Counterexample.forcing.refute
derive_forcing_law Tr.witnessAt as Tr.forcing.witnessAt
derive_forcing_law Tr.witness as Tr.forcing.witness

theorem Tr.forcing.failure_iff {P : ForcingOrder} {S : NameModel P} {p : P.Condition}
    {w R : S.Name} (hw : Naturals.forcing S p w) (hR : Power.forcing S p w R)
    (he : S.ForcesTheory p (AxiomSystem.named Tr.Counterexample.refute.assumptions).theory) :
    S.Forces p Tr.formula.not ↔ P.DenseBelow p
      (fun q => ∃ f, Tr.Counterexample.forcing S q w R f) :=
  ⟨fun h => Tr.forcing.find h hw hR, fun h => NameModel.Forces.of_dense
    (h.map fun _ hq ⟨_, k⟩ => k.refute (hw.mono hq) (hR.mono hq) (he.mono hq))⟩

end Topology

end TopologyByExample.Forcing.MembershipModel
