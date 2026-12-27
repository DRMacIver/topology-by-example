/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.CountablyClosed
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Countably closed forcing

A countably closed forcing adds no new functions from `ω` to a set of the ground model. So it
preserves `ω₁`, the subsets of `ω`, and CH.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section CountablyClosedForcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A forcing poset `poset` in `M` is countably closed if every descending `ω`-sequence in
`poset.P` belonging to `M` has a lower bound in `poset.P`. -/
def IsCountablyClosedIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ f ∈ TransitiveModel.funsIn M ZFSet.omega poset.P,
    (∀ n ∈ ZFSet.omega, poset.Le (apply f (insert n n)) (apply f n)) →
    ∃ q ∈ poset.P, ∀ n ∈ ZFSet.omega, poset.Le q (apply f n)

/-- `IsCountablyClosedIn` is equivalent to `IsSigmaClosed`, where the descending sequence is indexed
by natural numbers. -/
theorem isCountablyClosedIn_iff_isSigmaClosed (poset : ForcingPoset M) :
    IsCountablyClosedIn M poset ↔ IsSigmaClosed M poset := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  constructor
  · intro hC f hfM hfFunc hDesc
    obtain ⟨q, hqP, hqLe⟩ := hC f ((TransitiveModel.mem_funsIn hW poset.P_mem).mpr ⟨hfM, hfFunc⟩)
      fun n hnW => by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW; exact hDesc k
    exact ⟨q, hqP, fun k => hqLe (zfNat k) (zfNat_mem_omega k)⟩
  · intro hS f hfFuns hDesc
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW poset.P_mem).mp hfFuns
    obtain ⟨q, hqP, hqLe⟩ := hS f hfM hfFunc (fun k => hDesc (zfNat k) (zfNat_mem_omega k))
    refine ⟨q, hqP, fun n hnW => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW; exact hqLe k

/-- Countably closed forcing adds no new functions `f : ω → a` for any ground-model set `a ∈ M`.
-/
theorem countablyClosed_no_new_funs_omega (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a : ZFSet.{u}} (haM : a ∈ M.carrier) :
    ∀ f ∈ TransitiveModel.funsIn (M.extend poset hG).carrier ZFSet.omega a, f ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have haMG : a ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem haM
  intro f hf
  obtain ⟨hfMG, hfFunc⟩ := (TransitiveModel.mem_funsIn TransitiveModel.omega_mem haMG).mp hf
  exact sigmaClosed_no_new_omega_seq M poset
    ((isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed) hG haM hfMG hfFunc

/-- Countably closed forcing adds no new subsets of `ω`: `𝒫^{M[G]}(ω) = 𝒫^M(ω)`. -/
theorem countablyClosed_powersetIn_omega_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    TransitiveModel.powersetIn (M.extend poset hG).carrier ZFSet.omega =
      TransitiveModel.powersetIn M.carrier ZFSet.omega :=
  sigmaClosed_powersetIn_omega_eq M poset
    ((isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed) hG

/-- Countably closed forcing preserves `ω₁`: `ω₁^{M[G]} = ω₁^M`. -/
theorem countablyClosed_aleph1In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier :=
  sigmaClosed_aleph1In_eq M poset
    ((isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed) hG

/-- Countably closed forcing preserves `CH`. -/
theorem countablyClosed_preserves_chIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hCH : CHIn M.carrier) :
    CHIn (M.extend poset hG).carrier := by
  obtain ⟨f, hfM, hfInj⟩ := hCH
  refine ⟨f, subset_genericExtension poset hG.one_mem hfM, ?_⟩
  rw [countablyClosed_powersetIn_omega_eq M poset hClosed hG,
    countablyClosed_aleph1In_eq M poset hClosed hG]
  exact hfInj

end CountablyClosedForcing

end TopologyByExample.Forcing
