/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.SmallFamilies

/-!
# Catching small families in countable-support iterations

A family of at most `ℵ₁` subsets of a small ground-model set in the final model of a proper
countable-support iteration of length `ω₂` over CH belongs to an earlier model.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A family of at most `ℵ₁` subsets of a ground-model set of size at most `ℵ₁` belongs to an
intermediate model. -/
theorem csIter_catch_aleph1_set {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hp : CSIterAllProper M spec) (hi : CSIterStageIsoFixed M spec)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)
    {B F : ZFSet.{u}} (hB : B ∈ M.carrier) (hB1 : HasInjectionIn M.carrier B (aleph1In M.carrier))
    (hF : F ∈ (M.extend _ hG).carrier) (hFB : ∀ f ∈ F, f ⊆ B)
    (hF1 : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      F ∈ (M.extend _ (csIter_generic_restrict spec (ZFSet.mem_insert_of_mem _ hα)
        (ZFSet.mem_insert _ _) (csIter_subset_kappa spec (ZFSet.mem_insert_of_mem _ hα))
          hG)).carrier := by
  let P := csIterPoset M spec (ZFSet.mem_insert _ _)
  let MG := (M.extend P hG).carrier
  have hsG : M.carrier ⊆ MG := subset_genericExtension P hG.one_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hD := prod_mem h1M hB
  rcases ZFSet.eq_empty_or_nonempty F with rfl | ⟨f₀, hf₀⟩
  · exact ⟨_, aleph1In_mem_aleph2In, empty_mem _⟩
  have h1 : aleph1In MG = aleph1In M.carrier := csIter_alephNatIn_eq spec hCH hp hi hG 1
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hF (hsG h1M) hf₀ (h1 ▸ hF1)
  have hei := isFunction_of_isFunc hef
  let E := ZFSet.sep (fun z ↦ ∃ i ∈ aleph1In M.carrier, ∃ x ∈ B, z = ZFSet.pair i x ∧
    ∃ f ∈ F, ZFSet.pair i f ∈ e ∧ x ∈ f) (ZFSet.prod (aleph1In M.carrier) B)
  have hE : E ∈ MG := by
    have hr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair i x ∧
        ∃ f ∈ ρ 3, ZFSet.pair i f ∈ ρ 4 ∧ x ∈ f) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))
    refine sep_mem_of_definable ((hr.toDefinable1 (M := MG) [aleph1In M.carrier, B, F, e] ?_).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hsG hD)
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [hsG h1M, hsG hB, hF, he]
  obtain ⟨σ, hσ, hσn, hσE⟩ := hE
  obtain ⟨A, hA, -, hAv⟩ := ccc_nice_antichain_map M P hD hσ hσn
  obtain ⟨hAM, hAf⟩ := (mem_funsIn hD (antichainsIn_mem P)).mp hA
  have hcc : HasAleph2CC M.carrier P :=
    (hasKappaCC_aleph2In_iff _).mp (csIter_hasAleph2CC_of_ch spec hCH hp hi)
  let C := ZFSet.sUnion (ran A)
  have hD1 := hasInjectionIn_trans hD (prod_mem h1M h1M) h1M
    (hasInjectionIn_prod_map h1M hB h1M h1M (hasInjectionIn_refl h1M) hB1)
    (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hC1 : HasInjectionIn M.carrier C (aleph1In M.carrier) :=
    hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      hD hD1 hAM (isFunction_of_isFunc hAf) (dom_eq_of_isFunc hAf) fun z hz ↦
        let ⟨h, h'⟩ := (mem_antichainsIn P).mp (apply_mem_codomain hAf hz)
        hcc _ h h'
  have hCP : C ⊆ P.P := fun p hp ↦ by
    obtain ⟨K, hK, hpK⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨z, hz⟩ := mem_ran.mp hK
    exact ((mem_antichainsIn P).mp (ZFSet.pair_mem_prod.mp (hAf.1 hz)).2).2.1 hpK
  obtain ⟨α, hα, hCα⟩ := csIter_exists_stage_containing spec (sUnion_mem (ran_mem hAM)) hCP hC1
  have hαI := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hK := csIter_generic_restrict spec hαI (ZFSet.mem_insert _ _)
    (csIter_subset_kappa spec hαI) hG
  let N := (M.extend _ hK).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hEN : E ∈ N := by
    apply mem_of_nice_support (hs hD) (hs hAM) hAf
      (genericSet_mem_genericExtension (csIterPoset M spec hαI) hK.toIsFilter) (G := G) (X := E)
      ZFSet.sep_subset
    · intro z hz
      rw [← hσE]
      exact hAv z hz G hG
    intro p hp
    rw [mem_genericSet hK.subset]
    exact ⟨fun h ↦ ⟨hCα hp, h⟩, fun h ↦ h.2⟩
  have hEq {i f} (hi : i ∈ aleph1In M.carrier) (hf : f ∈ F) (hif : ZFSet.pair i f ∈ e) :
      ∀ x ∈ B, x ∈ f ↔ ZFSet.pair i x ∈ E := by
    intro x hx
    refine ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩, i, hi, x, hx,
      rfl, f, hf, hif, h⟩, fun h ↦ ?_⟩
    obtain ⟨_, _, _, _, _, he, g, _, hg, hxg⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hei.2 i g f hg hif ▸ hxg
  refine ⟨α, hα, family_mem_of_sections (hs h1M) (hs hB) hEN fun f ↦ ⟨fun hf ↦ ?_, ?_⟩⟩
  · obtain ⟨i, hi, hif⟩ := hes f hf
    exact ⟨hFB f hf, i, hi, hEq hi hf hif⟩
  rintro ⟨hf, i, hi, hfx⟩
  obtain ⟨g, hg, -⟩ := hef.2 i hi
  have hgF := (ZFSet.pair_mem_prod.mp (hef.1 hg)).2
  have hgf : g = f := by
    ext x
    exact ⟨fun hx ↦ (hfx x (hFB g hgF hx)).mpr ((hEq hi hgF hg x (hFB g hgF hx)).mp hx),
      fun hx ↦ (hEq hi hgF hg x (hf hx)).mpr ((hfx x (hf hx)).mp hx)⟩
  exact hgf ▸ hgF

end TopologyByExample.Forcing
