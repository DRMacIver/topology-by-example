/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingSets

/-!
# Applying Mp to two subspaces of Cantor space

Use the two actual topologies and literal open covers. Prefix
openness is a definable predicate on the powerset. Constructing the
topologies does not require choosing bases for the two spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable {M : MembershipModel.{u}} {w b R X τ Y σ : M.Domain}

theorem CantorOpens.unique [M.Has .extensionality]
    (h : CantorOpens M w b X τ) (k : CantorOpens M w b X σ) : τ = σ :=
  ext fun U => (h U).trans (k U).symm

theorem exists_cantor_opens [M.Has .powerset] [M.Has .separation] (w b X : M.Domain) :
    ∃ τ, CantorOpens M w b X τ :=
  ⟨M.cut (M.power X) fun U => PrefixOpen M w b X U, fun U =>
    mem_cut.trans (and_congr mem_power Iff.rfl)⟩

/-- Two Menger subspaces of Cantor space whose product fails to be Menger. -/
def Mp.Counterexample (M : MembershipModel.{u}) (w b R X τ Y σ : M.Domain) : Prop :=
  X ⊆ R ∧ Y ⊆ R ∧ CantorOpens M w b X τ ∧ CantorOpens M w b Y σ ∧
    MengerOpen M w X τ ∧ MengerOpen M w Y σ ∧ ¬ MengerProduct M w X τ Y σ

theorem Mp.onSubsets [M.Has .extensionality] (h : Mp M) (hw : M.Naturals w)
    (hb : M.Two b) (hR : M.FunctionSpace w b R)
    (hx : X ⊆ R) (hy : Y ⊆ R) (ht : CantorOpens M w b X τ) (hs : CantorOpens M w b Y σ)
    (hm : MengerOpen M w X τ) (hn : MengerOpen M w Y σ) : MengerProduct M w X τ Y σ := by
  obtain ⟨a, ha, c, hc, D, hd, law⟩ := h
  rw [ha.unique hw, hc.unique hb] at hd law
  rw [hd.unique hR] at law
  obtain ⟨t, ht', s, hs', h'⟩ := law X hx Y hy
  rw [ht'.unique ht, hs'.unique hs] at h'
  exact h' hm hn

theorem Mp.counterexample [M.Has .powerset] [M.Has .separation] (h : ¬ Mp M)
    (hw : M.Naturals w) (hb : M.Two b) (hR : M.FunctionSpace w b R) :
    ∃ X τ Y σ, Mp.Counterexample M w b R X τ Y σ := by
  apply Classical.byContradiction
  intro none
  apply h
  refine ⟨w, hw, b, hb, R, hR, fun X hx Y hy => ?_⟩
  obtain ⟨τ, ht⟩ := exists_cantor_opens w b X
  obtain ⟨σ, hs⟩ := exists_cantor_opens w b Y
  exact ⟨τ, ht, σ, hs, fun hm hn => Classical.byContradiction fun fail =>
    none ⟨X, τ, Y, σ, hx, hy, ht, hs, hm, hn, fail⟩⟩

theorem Mp.Counterexample.refute [M.Has .extensionality]
    (h : Mp.Counterexample M w b R X τ Y σ) (hw : M.Naturals w) (hb : M.Two b)
    (hR : M.FunctionSpace w b R) : ¬ Mp M := by
  obtain ⟨hx, hy, ht, hs, hm, hn, fail⟩ := h
  exact fun law => fail (law.onSubsets hw hb hR hx hy ht hs hm hn)

theorem Mp.witnessAt [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
    [M.Has .separation]
    (h : ¬ Mp M) (hw : M.Naturals w) :
    ∃ b R X τ Y σ, M.Two b ∧ M.FunctionSpace w b R ∧
      Mp.Counterexample M w b R X τ Y σ := by
  obtain ⟨X, τ, Y, σ, bad⟩ := Mp.counterexample h hw two_spec (functions_spec w M.two)
  exact ⟨_, _, X, τ, Y, σ, two_spec, functions_spec w M.two, bad⟩

theorem Mp.witness [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
    [M.Has .separation] [M.Has .infinity] (h : ¬ Mp M) :
    ∃ w b R X τ Y σ, M.Naturals w ∧ M.Two b ∧ M.FunctionSpace w b R ∧
      Mp.Counterexample M w b R X τ Y σ := by
  obtain ⟨w, hw⟩ := exists_naturals (M := M)
  obtain ⟨b, R, X, τ, Y, σ, hb, hR, bad⟩ := Mp.witnessAt h hw
  exact ⟨w, b, R, X, τ, Y, σ, hw, hb, hR, bad⟩

theorem Mp.failure_iff [M.Has .extensionality] [M.Has .powerset] [M.Has .separation]
    (hw : M.Naturals w) (hb : M.Two b) (hR : M.FunctionSpace w b R) :
    ¬ Mp M ↔ ∃ X τ Y σ, Mp.Counterexample M w b R X τ Y σ :=
  ⟨fun h => Mp.counterexample h hw hb hR,
    fun ⟨_, _, _, _, h⟩ => h.refute hw hb hR⟩

derive_law CantorOpens.unique
derive_law exists_cantor_opens
derive_forcing_law CantorOpens.unique as CantorOpens.forcing.unique
derive_forcing_law exists_cantor_opens as force_cantor_opens

derive_membership Mp.Counterexample
derive_forcing Mp.Counterexample
derive_law Mp.onSubsets
derive_law Mp.counterexample
derive_law Mp.Counterexample.refute
derive_law Mp.witnessAt
derive_law Mp.witness
derive_forcing_law Mp.onSubsets as Mp.forcing.onSubsets
derive_forcing_law Mp.counterexample as Mp.forcing.find
derive_forcing_law Mp.Counterexample.refute as Mp.Counterexample.forcing.refute
derive_forcing_law Mp.witnessAt as Mp.forcing.witnessAt
derive_forcing_law Mp.witness as Mp.forcing.witness

theorem Mp.forcing.failure_iff {P : ForcingOrder} {S : NameModel P} {p : P.Condition}
    {w b R : S.Name} (hw : Naturals.forcing S p w) (hb : Two.forcing S p b)
    (hR : FunctionSpace.forcing S p w b R)
    (he : S.ForcesTheory p (AxiomSystem.named Mp.Counterexample.refute.assumptions).theory)
    (hc : S.ForcesTheory p (AxiomSystem.named Mp.counterexample.assumptions).theory) :
    S.Forces p Mp.formula.not ↔ P.DenseBelow p
      (fun q => ∃ X τ Y σ, Mp.Counterexample.forcing S q w b R X τ Y σ) :=
  ⟨fun h => Mp.forcing.find h hw hb hR hc, fun h => NameModel.Forces.of_dense
    (h.map fun _ hq ⟨_, _, _, _, k⟩ =>
      k.refute (hw.mono hq) (hb.mono hq) (hR.mono hq) (he.mono hq))⟩

end Topology

end TopologyByExample.Forcing.MembershipModel
