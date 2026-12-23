/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Alternate
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.GluingStage

/-!
# Reflecting stages of mixed iterations

The results of
`TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.GluingStage` for a
countable support iteration of length `ω₂` which uses one iterand at the stages in a set `T` in the
ground model, containing all stages of uncountable cofinality, and another iterand at the other
stages. Only the first iterand has to be separable.

* `exists_inducesMap_mix`: the restriction to a reflecting stage is induced, if this holds locally.
* `exists_inducesMap_cohen`: the case of Cohen forcing at the stages in `T`, in which only the other
  iterand has to satisfy hypotheses.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
open Forcing.TrivialInPowerRows Forcing.MillerReflect Forcing.ProperIteration
open TrivialAutomorphisms (ReflectsTo below)

variable {M : CTM.{u}} {A B : CSIterSpec M (aleph2In M.carrier)} {T Φ β₀ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The restriction of `Φ` to the model `W` is induced by relations in `W` with finite rows on the
subsets of densely many infinite sets. -/
@[expose] def LocallyInduced (W : Set ZFSet.{u}) [TransitiveModel W] (Φ : ZFSet.{u}) : Prop :=
  ∀ c : Set ℕ, Real W c → c.Infinite → ∃ b g, Real W b ∧ b ⊆ c ∧ b.Infinite ∧ Real W g ∧
    (∀ l, {j | (l, j) ∈ g}.Finite) ∧ ∀ d, Real W d → d ⊆ b → image g d =* mapOf (below W Φ) d

/-- **Reflecting stages of mixed iterations.** Let `Φ` in the last model lift an automorphism. Then
`Φ` reflects to arbitrarily large stages of uncountable cofinality with the following property: if
the restriction to the stage is locally induced there, then it is induced there by one relation with
finite rows. -/
theorem exists_inducesMap_mix (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAk : Supplies A fun N Q ↦ KeepsEscape N.carrier Q) (hAs : Supplies A Separable)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : Supplies B fun N Q ↦ KeepsEscape N.carrier Q) (hT : T ∈ M.carrier)
    (hG : IsGeneric (last (mix A B hT)) G)
    (hTb : ∀ ξ ∈ aleph2In M.carrier, CountablyBounded (M.extend _ hG).carrier ξ → ξ ∈ T)
    (hΦ : Φ ∈ (M.extend _ hG).carrier)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) Φ)
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega Φ)
    (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ ξ, ∃ hξ : ξ ∈ aleph2In M.carrier, β₀ ∈ ξ ∧ CountablyBounded (M.extend _ hG).carrier ξ ∧
      ReflectsTo (At hξ hG).carrier Φ ∧ (LocallyInduced (At hξ hG).carrier Φ →
        ∃ E ∈ (At hξ hG).carrier, E ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
          InducesMap (powersetIn (At hξ hG).carrier ZFSet.omega) ZFSet.omega
            (below (At hξ hG).carrier Φ) E) := by
  refine exists_inducesMap_stage (allPic_mix hT hA hB) hCH (fun γ hγ K hK ↦ ?_) hG
    (fun ξ hξ hb ↦ mix_of_mem hT hAs hξ (hTb ξ hξ hb) _) hΦ hF hL hβ₀
  by_cases h : γ ∈ T
  exacts [mix_of_mem hT hAk hγ h hK, mix_of_notMem hT hBk hγ h hK]

/-- The preceding theorem with Cohen forcing at the stages in `T`. -/
theorem exists_inducesMap_cohen (hCH : CHIn M.carrier)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : Supplies B fun N Q ↦ KeepsEscape N.carrier Q) (hT : T ∈ M.carrier)
    (hG : IsGeneric (last (mix (cohenSpec M aleph2In_mem isOrdinal_aleph2In) B hT)) G)
    (hTb : ∀ ξ ∈ aleph2In M.carrier, CountablyBounded (M.extend _ hG).carrier ξ → ξ ∈ T)
    (hΦ : Φ ∈ (M.extend _ hG).carrier)
    (hF : ZFSet.IsFunc (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) Φ)
    (hL : LiftsAut (powersetIn (M.extend _ hG).carrier ZFSet.omega) ZFSet.omega Φ)
    (hβ₀ : β₀ ∈ aleph2In M.carrier) :
    ∃ ξ, ∃ hξ : ξ ∈ aleph2In M.carrier, β₀ ∈ ξ ∧ CountablyBounded (M.extend _ hG).carrier ξ ∧
      ReflectsTo (At hξ hG).carrier Φ ∧ (LocallyInduced (At hξ hG).carrier Φ →
        ∃ E ∈ (At hξ hG).carrier, E ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
          InducesMap (powersetIn (At hξ hG).carrier ZFSet.omega) ZFSet.omega
            (below (At hξ hG).carrier Φ) E) :=
  exists_inducesMap_mix hCH (supplies_cohen_isPicIn M _ _)
    ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ h.keepsEscape)
    (supplies_cohen_separable M _ _) hB hBk hT hG hTb hΦ hF hL hβ₀

end TopologyByExample.TrivialGluing
