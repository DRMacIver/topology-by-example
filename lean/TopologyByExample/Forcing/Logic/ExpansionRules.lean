/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingPrinciples
public import TopologyByExample.Forcing.Logic.ForcedLaws
public import TopologyByExample.Forcing.Logic.Hartogs

/-!
# Applying F and finding closed discrete counterexamples

The ordinal parameter is Hartogs' ordinal of the natural numbers.
Applying F with an existing ordinal needs only its uniqueness.
Constructing this ordinal in the first place uses Replacement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable {M : MembershipModel.{u}} {w κ X τ D : M.Domain}

/-- A closed discrete set with no disjoint open expansion. -/
def F.Counterexample (M : MembershipModel.{u}) (w κ X τ D : M.Domain) : Prop :=
  IsTopology M X τ ∧ Normal M X τ ∧ T1 M X τ ∧ FirstCountable M w X τ ∧
    D ⊆ X ∧ Closed M X τ D ∧ DiscreteIn M τ D ∧ M.BoundedBy D κ ∧
    ¬ DisjointExpansion M X τ D

theorem F.onSpace [M.Has .extensionality] [M.Has .separation] (h : F M)
    (hw : M.Naturals w) (hκ : M.Hartogs w κ) (ht : IsTopology M X τ)
    (hn : Normal M X τ) (ht₁ : T1 M X τ) (hf : FirstCountable M w X τ)
    (hd : D ⊆ X) (hc : Closed M X τ D) (hi : DiscreteIn M τ D) (hs : M.BoundedBy D κ) :
    DisjointExpansion M X τ D := by
  obtain ⟨a, ha, b, hb, law⟩ := h
  rw [ha.unique hw] at hb law
  rw [hb.unique hκ] at law
  exact law X τ ht hn ht₁ hf D hd hc hi hs

theorem F.counterexample (hn : ¬ F M) (hw : M.Naturals w) (hκ : M.Hartogs w κ) :
    ∃ X τ D, F.Counterexample M w κ X τ D := by
  apply Classical.byContradiction
  intro none
  apply hn
  refine ⟨w, hw, κ, hκ, fun X τ ht h ht₁ hf D hd hc hi hs => ?_⟩
  exact Classical.byContradiction fun fail =>
    none ⟨X, τ, D, ht, h, ht₁, hf, hd, hc, hi, hs, fail⟩

theorem F.Counterexample.refute [M.Has .extensionality] [M.Has .separation]
    (h : F.Counterexample M w κ X τ D) (hw : M.Naturals w) (hκ : M.Hartogs w κ) :
    ¬ F M := by
  obtain ⟨ht, hn, ht₁, hf, hd, hc, hi, hs, fail⟩ := h
  exact fun law => fail (law.onSpace hw hκ ht hn ht₁ hf hd hc hi hs)

theorem F.witnessAt [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
    [M.Has .separation] [M.Has .replacement]
    (h : ¬ F M) (hw : M.Naturals w) :
    ∃ κ X τ D, M.Hartogs w κ ∧ F.Counterexample M w κ X τ D := by
  obtain ⟨κ, hκ⟩ := exists_hartogs w
  obtain ⟨X, τ, D, bad⟩ := F.counterexample h hw hκ
  exact ⟨κ, X, τ, D, hκ, bad⟩

theorem F.witness [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
    [M.Has .separation] [M.Has .infinity] [M.Has .replacement] (h : ¬ F M) :
    ∃ w κ X τ D, M.Naturals w ∧ M.Hartogs w κ ∧ F.Counterexample M w κ X τ D := by
  obtain ⟨w, hw⟩ := exists_naturals (M := M)
  obtain ⟨κ, X, τ, D, hκ, bad⟩ := F.witnessAt h hw
  exact ⟨w, κ, X, τ, D, hw, hκ, bad⟩

theorem F.failure_iff [M.Has .extensionality] [M.Has .separation]
    (hw : M.Naturals w) (hκ : M.Hartogs w κ) :
    ¬ F M ↔ ∃ X τ D, F.Counterexample M w κ X τ D :=
  ⟨fun h => F.counterexample h hw hκ,
    fun ⟨_, _, _, h⟩ => h.refute hw hκ⟩

derive_membership F.Counterexample
derive_forcing F.Counterexample
derive_law F.onSpace
derive_law F.counterexample
derive_law F.Counterexample.refute
derive_law F.witnessAt
derive_law F.witness
derive_forcing_law F.onSpace as F.forcing.onSpace
derive_forcing_law F.counterexample as F.forcing.find
derive_forcing_law F.Counterexample.refute as F.Counterexample.forcing.refute
derive_forcing_law F.witnessAt as F.forcing.witnessAt
derive_forcing_law F.witness as F.forcing.witness

theorem F.forcing.failure_iff {P : ForcingOrder} {S : NameModel P} {p : P.Condition}
    {w κ : S.Name} (hw : Naturals.forcing S p w) (hκ : Hartogs.forcing S p w κ)
    (he : S.ForcesTheory p (AxiomSystem.named F.Counterexample.refute.assumptions).theory) :
    S.Forces p F.formula.not ↔ P.DenseBelow p
      (fun q => ∃ X τ D, F.Counterexample.forcing S q w κ X τ D) :=
  ⟨fun h => F.forcing.find h hw hκ, fun h => NameModel.Forces.of_dense
    (h.map fun _ hq ⟨_, _, _, k⟩ => k.refute (hw.mono hq) (hκ.mono hq) (he.mono hq))⟩

end Topology

end TopologyByExample.Forcing.MembershipModel
