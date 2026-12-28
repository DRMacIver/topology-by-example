/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Basic
public import TopologyByExample.Forcing.UnseparatedSteps.StepFamily
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.DiamondModels.Iteration
import TopologyByExample.Forcing.TightnessKept.Continuum

/-!
# Steps of towers in countable support iterations

Consider a countable support iteration of length `ω₂` over a model of CH, in which every iterand
satisfies the isomorphism condition and preserves the sets which meet all suitable sets of codes in
a countable elementary submodel. In the last model every increasing `ω₁`-tower has two classes of
steps with disjoint intervals which no set separates. For the tower belongs to the model of an
earlier stage, where CH holds. In that model the tower has inseparable steps, which give two classes
and a family of sets of codes. The rest of the iteration keeps the family.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel RowHitting ProperIteration StageReflect MillerReflect

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}

/-- **Two classes of steps in countable support iterations.** If each iterand satisfies the
isomorphism condition and preserves the rows of a coding of the ground model, then in the last model
over a model of CH every increasing `ω₁`-tower has two classes of steps with disjoint intervals
which no set separates. -/
theorem unseparatedStepsIn_finalModel (hAll : AllPic S) (hCH : CHIn M.carrier) {p : ZFSet.{u}}
    (hpM : p ∈ M.carrier) (hp : IsCoding p)
    (hrow : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      RowPreservingFor (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) (pairRows p))
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) :
    UnseparatedStepsIn (finalModel hG).carrier := by
  intro A hA hT
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  rw [h1] at hT ⊢
  -- the relevant part of the tower belongs to an earlier stage
  let A' := A ∩ ZFSet.prod (aleph1In M.carrier) ZFSet.omega
  have hA' : A' ∈ (finalModel hG).carrier :=
    inter_mem hA (ground_subset hG (prod_mem hO hω))
  have hAi {α n : ZFSet.{u}} (hα : α ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair α n ∈ A' ↔ ZFSet.pair α n ∈ A :=
    ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))
  have hinj : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
      (aleph1In M.carrier) :=
    hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In omega_subset_aleph1In hO hω
      (hasInjectionIn_of_subset hO fun _ h ↦ h) (hasInjectionIn_of_subset hω omega_subset_aleph1In)
  obtain ⟨β, hβ, hAβ⟩ := DiamondModels.exists_stage_of_small hG hAll hCH (prod_mem hO hω) hinj
    hA' fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have h1' : aleph1In (stage hG hβ).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hβ))
      (generic_upTo hG hβ)
  have hT' : IsIncreasingTowerOn (aleph1In (stage hG hβ).carrier) A' := by
    rw [h1']
    refine ⟨fun α hα k hk ↦ ?_, fun β hβ α hα ↦ ?_⟩
    · obtain ⟨n, hn, hkn, h⟩ := hT.1 α hα k hk
      exact ⟨n, hn, hkn, (hAi hα hn).mpr h⟩
    · have hα' := isOrdinal_aleph1In.isTransitive.mem_trans hα hβ
      obtain ⟨⟨k, hk, h⟩, h'⟩ := hT.2 β hβ α hα
      refine ⟨⟨k, hk, fun n hn hkn hαn ↦ (hAi hβ hn).mpr (h n hn hkn ((hAi hα' hn).mp hαn))⟩,
        fun k hk ↦ ?_⟩
      obtain ⟨n, hn, hkn, h1, h2⟩ := h' k hk
      exact ⟨n, hn, hkn, (hAi hβ hn).mpr h1, fun h ↦ h2 ((hAi hα' hn).mp h)⟩
  have hsub : (stage hG hβ).carrier ⊆ (finalModel hG).carrier := stage_subset hG hβ
  have hCHβ : CHIn (stage hG hβ).carrier :=
    ProperIteration.csIter_ch S hCH hAll hβ (generic_upTo hG hβ)
  have hpβ : p ∈ (stage hG hβ).carrier :=
    subset_genericExtension _ (generic_upTo hG hβ).one_mem hpM
  obtain ⟨S', hS', T', hT'', F, hF, hcl, hfam, hcatch⟩ :=
    exists_stepFamily (inseparableStepsIn_of_chIn hCHβ) hAβ hT' hpβ
  rw [h1'] at hcl hfam
  have hkeep := CatchesRows.preserved hAll.proper isLimitOrdinal_aleph2In.2.2 (pairRows_mem hpM)
    (nonemptyRows_pairRows hp) hrow (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert _ _)
    (isOrdinal_aleph2In.isTransitive _ hβ) hG hF hcatch
  refine ⟨S', hsub hS', T', hsub hT'', hcl, fun W hW h ↦ ?_⟩
  refine not_separatesSteps (ground_subset hG hpM) hp hfam hkeep hW
    ⟨fun α hα β hβ hS ↦ ?_, fun α hα β hβ hT ↦ ?_⟩
  · obtain ⟨k, hk, h⟩ := h.1 α hα β hβ hS
    exact ⟨k, hk, fun n hn hkn hn' ↦ h n hn hkn
      ⟨(hAi hβ hn).mp hn'.1, fun h ↦ hn'.2 ((hAi hα hn).mpr h)⟩⟩
  · obtain ⟨k, hk, h⟩ := h.2 α hα β hβ hT
    exact ⟨k, hk, fun n hn hkn hn' ↦ h n hn hkn
      ⟨(hAi hβ hn).mp hn'.1, fun h ↦ hn'.2 ((hAi hα hn).mpr h)⟩⟩

/-- The preservation hypothesis only needs to hold at actual stages. -/
theorem unseparatedStepsIn_of_escapeStages {M : CTM.{u}}
    {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S) (hCH : CHIn M.carrier)
    (h : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      TrivialInPowerRows.KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) :
    UnseparatedStepsIn (finalModel hG).carrier := by
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  obtain ⟨c₀, -, c₁, -, hd, he⟩ := hp.exists_digits hpM
  refine unseparatedStepsIn_finalModel hAll hCH hpM hp ?_ hG
  rw [he]
  exact fun γ hγ K hK ↦ h γ hγ K hK c₀ c₁ hd

/-- Inseparable steps in an iteration preserving escaping pairs. -/
theorem unseparatedStepsIn_of_keepsEscape {M : CTM.{u}}
    {S : CSIterSpec M (aleph2In M.carrier)} (hAll : AllPic S) (hCH : CHIn M.carrier)
    (h : Supplies S fun N Q ↦ TrivialInPowerRows.KeepsEscape N.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) :
    UnseparatedStepsIn (finalModel hG).carrier :=
  unseparatedStepsIn_of_escapeStages hAll hCH h.stage hG

end TopologyByExample.Forcing.FarQSetRows
