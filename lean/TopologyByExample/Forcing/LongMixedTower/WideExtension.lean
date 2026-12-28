/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongMixedTower.WideQSet
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.CompactnessFails.ShortHechler

/-!
# The common extension theorem for wide mixed schedules

A cofinal list of small proposals ensures an uncountable Q-set, weak separation and filters
on the accepted orders. Each schedule adds dominating and Cohen reals at the empty proposals.
The parameter `X` allows us to retain a further conclusion from the same generic filter.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LongMixedTower

open TransitiveModel Hechler HechlerSouslin CompactnessFails
open _root_.TopologyByExample.Forcing.FSFrame

/-- Filters for the posets whose copies on `ω₁` pass the test. -/
@[expose] def MeetsAdmission (J : Admission.{u}) (N : Set ZFSet.{u}) [TransitiveModel N]
    (t : ZFSet.{u}) : Prop :=
  ∀ Q : ForcingPoset N, HasInjectionIn N Q.P (aleph1In N) →
    (∀ π ∈ N, ∀ l : ZFSet.{u}, ZFSet.IsFunc (aleph1In N) Q.P π → apply π ∅ = Q.one →
      (∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p) →
      (∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
        ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) →
      J.accepts N t (aleph1In N) l) → HasFiltersFor N Q (aleph1In N)

/-- The name with constant value `∅` is small. -/
theorem empty_smallName {N : Set ZFSet.{u}} [TransitiveModel N] :
    ZFSet.prod (ZFSet.prod (wide N).W (wide N).W) {∅} ∈ smallNames N :=
  ZFSet.mem_sep.mpr ⟨(wide N).empty_nice, fun _ hz _ ↦
    ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩⟩

/-- The final model of a cofinal mixed iteration, retaining the conclusion `X` from this
schedule and the product chain condition for the given poset. -/
theorem exists_long_mixed_for (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hs : EventuallySplits M.carrier A (aleph1In M.carrier)) (T : ForcingPoset M.carrier)
    (hT : HasCCC M.carrier T)
    (hTc : ∀ s ∈ T.P, ∀ s' ∈ T.P, (∃ r ∈ T.P, s ⊆ r ∧ s' ⊆ r) → T.Compat s s')
    (J : Admission.{u}) (X : ∀ N : Set ZFSet.{u}, [TransitiveModel N] → Prop)
    {x i B raw : ZFSet.{u}} (hB : Avoid.Codes M.carrier x i B)
    (hr : raw ∈ M.carrier) (hrf : ZFSet.IsFunc (aleph2In M.carrier) (smallNames M.carrier) raw)
    (hhit : ∀ F ∈ smallNames M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply raw α = F)
    (hmore : ∀ book, ∀ (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book),
      IsMixed hb hbf raw B T.P J →
      (∀ β, ∀ hβ : β ∈ (wide M.carrier).L,
        apply raw β = ZFSet.prod (ZFSet.prod (wide M.carrier).W (wide M.carrier).W) {∅} →
        (wide M.carrier).AddsDominatingAndCohen hb hbf hβ) ∧
      ∀ G, ∀ hG : IsGeneric ((wide M.carrier).poset book hb hbf (wide M.carrier).L
        (ZFSet.mem_insert _ _)) G, X (M.extend _ hG).carrier) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasCCC M.carrier (prodPoset P T) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      ExistsQSetIn (M.extend P hG).carrier ∧
      WeakSeparationIn (M.extend P hG).carrier ∧ X (M.extend P hG).carrier ∧
      MeetsAdmission J (M.extend P hG).carrier T.P := by
  let I := wide M.carrier
  have hLi := ZFSet.mem_insert I.L I.L
  have hpow := hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2
  have hrf' : ZFSet.IsFunc I.L I.names raw :=
    isFunc_mono_right hrf fun _ hF ↦ (ZFSet.mem_sep.mp hF).1
  obtain ⟨book, hb, hbf, h⟩ := exists_mixed_book_for J hpow hr hrf' hB.B_mem (T := T) rfl hTc
  have hccc := h.ccc hrf' hB.B_mem rfl hTc hT _ hLi
  obtain ⟨G, hG, -⟩ := exists_generic M (I.poset book hb hbf I.L hLi) (ForcingPoset.one_mem_P _)
  obtain ⟨hcG, hpG⟩ := continuum_of_ccc M _ hccc (hasInjectionIn_conds_wide hLi) hc hp hG
  obtain ⟨hreal, hX⟩ := hmore book hb hbf h
  obtain ⟨hbo, hco⟩ := not_bounding_and_not_meagreCovering_of_reals rfl hccc (fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, he⟩ := hhit _ empty_smallName α hα
    exact ⟨β, hβ, hαβ, hreal β hβ he⟩) hG
  have hS := h.eventuallySplits hrf' hB.B_mem rfl hTc hT hA hs _ hLi G hG
  rw [← ccc_aleph1In_eq M _ hccc hG] at hS
  exact ⟨_, G, hG, hccc, h.prod_ccc hrf' hB.B_mem rfl hTc hT _ hLi, hcG, hpG,
    hS.splittingNumberEqAleph1In (subset_genericExtension _ hG.one_mem hA), hbo, hco,
    h.existsQSetIn hrf' rfl hTc hT hhit hG hB, h.weakSeparationIn hrf' hB.B_mem rfl hTc hT hhit hG,
    hX G hG, fun Q hQ hadm 𝒟 h𝒟 h𝒟i h𝒟d ↦
      h.exists_filter hrf' hB.B_mem rfl hTc hT hhit hG hQ hadm h𝒟 h𝒟i h𝒟d⟩

end TopologyByExample.Forcing.LongMixedTower
