/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Bounds
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Collapse
import TopologyByExample.Forcing.UniverseSpectrum.Rows.PowerBase

/-!
# Tree preservation and the two powers

A tree-preserving recipe over each model of CH can be run on a model with a tree
and many subsets of `ω₁`. Keeping the alephs and forcing `𝔠 = ℵ₂` then gives the
large-power row. The collapse supplies the companion row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- A recipe preserving the alephs and all ground-model binary Souslin trees. -/
@[expose] def Preserving (x : Pattern) : Prop :=
  ∀ M : CTM.{u}, CHIn M.carrier → ∃ P : ForcingPoset M.carrier,
    ∀ G (hG : IsGeneric P G),
      (∀ n, alephNatIn (M.extend P hG).carrier n = alephNatIn M.carrier n) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      (∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend P hG).carrier T) ∧
      x.Fits (M.extend P hG).carrier

variable {x : Pattern}

/-- Use the recipe over a ground with a tree and `2^ℵ₁ > ℵ₂`. -/
theorem Preserving.raised (h : x.Preserving.{u}) : x.Raised.{u} false := by
  apply CTM.Builds.step builds_powerBase
  rintro M ⟨hCH, hD, hp⟩
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨P, hx⟩ := h M hCH
  refine Raised.of_ch M P hCH ?_
  intro G hG
  obtain ⟨ha, hc, ht, hfit⟩ := hx G hG
  have hS : ExistsBinarySouslinTreeIn (M.extend P hG).carrier :=
    ⟨T, subset_genericExtension _ hG.one_mem hT, ht T hT hTS⟩
  exact ⟨hc, not_powerAleph1EqContinuumIn_of_extension M P hG ha hc.2 hp,
    iff_of_false Bool.false_ne_true (not_not_intro hS), hfit⟩

/-- Realise this pattern with a tree for either value of the power coordinate. -/
theorem Preserving.both (h : x.Preserving.{u}) (power : Bool) :
    UniformlyPresented.{u} (x.ordinary power false) :=
  h.raised.both power

end TopologyByExample.Forcing.UniverseProfile.Pattern
