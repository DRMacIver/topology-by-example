/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.OpenProblems.Resolved.Galvin.Histories
import TopologyByExample.OpenProblems.Resolved.Galvin.Codes

/-!
# Uniform and unrestricted forms of Galvin's conjecture

For a fixed size of π-base there is a set of possible spaces of realized
membership patterns. For each such space choose one box power witnessing
failure of Baireness, if one exists. The disjoint union of the chosen index
sets suffices for all spaces with the prescribed π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Galvin

open Opit2Ch01To17 EncyclopediaAndHandbook

private theorem baire_iff (X : Type) [TopologicalSpace X] : IsBaireSpace X ↔ BaireSpace X :=
  ⟨fun h ↦ ⟨fun f ho hd ↦ h f fun n ↦ ⟨ho n, hd n⟩⟩,
    fun h U hu ↦ h.baire_property U (fun n ↦ (hu n).1) (fun n ↦ (hu n).2)⟩

private theorem test_power (X : Type) [TopologicalSpace X] :
    ∃ I : Type, BoxBaire I X → ∀ J : Type, BoxBaire J X := by
  by_cases h : ∀ J : Type, BoxBaire J X
  · exact ⟨Unit, fun _ ↦ h⟩
  obtain ⟨I, hi⟩ := not_forall.mp h
  exact ⟨I, fun h ↦ (hi h).elim⟩

private theorem bounded (h : GalvinConjectureBanachMazurBoxPowers) (A : Type)
    (ha : ℵ₀ ≤ #A) : ∃ κ : Type, ∀ (X : Type) [TopologicalSpace X], topPiWeight X = #A →
      (TwoWinsBM X ↔ BoxBaire κ X) := by
  have tests (R : Set (Set A)) :
      ∃ I : Type, @BoxBaire I R (codeTopology R) → ∀ J : Type, @BoxBaire J R (codeTopology R) :=
    @test_power R (codeTopology R)
  choose I hI using tests
  refine ⟨Σ R, I R, fun X _ he ↦ ⟨fun hw ↦ all_box_powers hw _, fun hb ↦ ?_⟩⟩
  obtain ⟨hn, R, hf⟩ := code_map ha he
  let _ := codeTopology R
  obtain ⟨f, hc, hs, hr⟩ := hf
  have hi : BoxBaire (I R) R :=
    factor_baire (e := Sigma.mk R) sigma_mk_injective hc hs hr hb
  apply lift_winning hc hs hr
  refine winning_iff.mpr (h R fun J ↦ ?_)
  exact (@baire_iff (J → R) (boxPowerTopology J R)).mp (hI R hi J)

/-- Galvin's fixed π-weight conjecture and the formulation using every
box power of the given space are equivalent. -/
public theorem uniform_iff_all_powers :
    GalvinBanachMazurBoxPowerBaireConjecture ↔ GalvinConjectureBanachMazurBoxPowers := by
  constructor
  · intro h X t hX
    apply winning_iff.mp
    rcases lt_or_ge (topPiWeight X) ℵ₀ with hf | hi
    · exact finite_winning hf
    obtain ⟨κ, hk⟩ := h _ hi
    exact (hk X rfl).mpr ((@baire_iff (κ → X) (boxPowerTopology κ X)).mpr (hX κ))
  intro h μ hμ
  have hh := bounded h μ.out (by rwa [mk_out])
  rw [mk_out] at hh
  exact hh

end TopologyByExample.OpenProblems.Resolved.Galvin
