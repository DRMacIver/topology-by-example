/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SubOstaszewski.Preserve
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Preserve

/-!
# Dense systems of neighbourhoods in finite support iterations: the steps

Suppose that a system of neighbourhoods is not dense in the extension by a stage of a finite support
iteration of ccc posets, and take the sequence of conditions of `exists_isBad`. For some generic
filter of an earlier stage, uncountably many of the conditions have their restriction in the filter
(`exists_generic_uncountable`). At a successor we describe which of these conditions are compatible.
At a limit the Δ-system lemma gives uncountably many pairwise compatible conditions. So the system
is dense in the extension by a limit stage if it is dense in the extensions by the earlier stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel

/-- Some generic filter of a ccc poset contains uncountably many terms of a sequence of `ω₁`
conditions, with indices in a given uncountable set. -/
theorem exists_generic_uncountable (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hP : HasCCC M.carrier P) {W g : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hWs : W ⊆ aleph1In M.carrier) (hWc : ¬ IsCountableIn M.carrier W) (hg : g ∈ M.carrier)
    (hgf : ZFSet.IsFunc (aleph1In M.carrier) P.P g) :
    ∃ (G : Set ZFSet.{u}) (hG : IsGeneric P G), ∃ A ∈ (M.extend P hG).carrier, A ⊆ W ∧
      ¬ IsCountableIn (M.extend P hG).carrier A ∧ ∀ c ∈ A, apply g c ∈ G := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hWu := unbounded_of_uncountable_aleph1 hW hWs hWc
  have hgp {c : ZFSet.{u}} (hc : c ∈ W) : ZFSet.pair c (apply g c) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hWs hc)
  by_contra! hno
  refine b3_fsIter_prod_succ_contra M P hP
    (f := ZFSet.sep (fun z ↦ ∃ c ∈ W, ∃ ξ ∈ aleph1In M.carrier,
      ∃ y ∈ P.P, z = ZFSet.pair ξ y ∧ ξ ∈ c ∧ ZFSet.pair c y ∈ g)
      (ZFSet.prod (aleph1In M.carrier) P.P)) ?_ (fun ξ hξ ↦ ?_) fun G hG ↦ ?_
  · have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.isPair 1 0 3).and ((PureDelta0.mem 1 2).and (PureDelta0.pair_mem 2 0 7)))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier)
      [W, aleph1In M.carrier, P.P, g] (by simp [hW, h1, P.P_mem, hg])).of_iff
        fun _ _ ↦ Iff.rfl) (prod_mem h1 P.P_mem)
  · obtain ⟨c, hc, hξc⟩ := hWu ξ hξ
    have hy := apply_mem_codomain hgf (hWs hc)
    exact ⟨_, hy, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩, c, hc, ξ, hξ, _, hy, rfl,
      hξc, hgp hc⟩⟩
  · have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
    have hκ := ccc_aleph1In_eq M P hP hG
    let A := ZFSet.sep (fun c ↦ ∃ y ∈ genericSet P G, ZFSet.pair c y ∈ g) W
    have hA : A ∈ (M.extend P hG).carrier :=
      sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.pair_mem 1 0 3)).toDefinable1
        (M := (M.extend P hG).carrier) [genericSet P G, g] fun z hz ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          exacts [genericSet_mem_genericExtension P hG.toIsFilter, hsub hg]).of_iff
            fun _ _ ↦ Iff.rfl) (hsub hW)
    have hAG (c : ZFSet.{u}) (hc : c ∈ A) : apply g c ∈ G := by
      obtain ⟨-, y, hy, hcy⟩ := ZFSet.mem_sep.mp hc
      rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hcy]
      exact (mem_genericSet hG.subset).mp hy
    have hAc : IsCountableIn (M.extend P hG).carrier A := by
      by_contra hAc
      obtain ⟨c, hc, h⟩ := hno G hG A hA ZFSet.sep_subset hAc
      exact h (hAG c hc)
    obtain ⟨b, hb, hAb⟩ := exists_bound_of_isCountableIn_aleph1 hA
      (hκ.symm ▸ ZFSet.sep_subset.trans hWs) hAc
    refine ⟨b, hκ ▸ hb, fun ξ _ hbξ y _ hy hyG ↦ ?_⟩
    obtain ⟨-, c, hc, ξ', -, y', -, he, hξc, hcy⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hcb := hAb c (ZFSet.mem_sep.mpr ⟨hc, y, (mem_genericSet hG.subset).mpr hyG, hcy⟩)
    exact ZFSet.mem_asymm hbξ ((isOrdinal_aleph1In.mem hb).isTransitive.mem_trans hξc hcb)

section Iteration

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- The restrictions of a sequence of conditions to an earlier stage form a sequence of the
model. -/
private theorem exists_restrict {α β ρ : ZFSet.{u}} (hα : α ∈ M.carrier) (hβ : β ∈ M.carrier)
    (hβα : β ⊆ α) (hρ : ρ ∈ M.carrier)
    (hρf : ZFSet.IsFunc (aleph1In M.carrier) (fsDomain M.carrier α) ρ) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (fsDomain M.carrier β) g ∧
      ∀ c ∈ aleph1In M.carrier, apply g c = restrict (apply ρ c) β := by
  have hp {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) : ZFSet.pair c (apply ρ c) ∈ ρ :=
    pair_apply_mem (isFunction_of_isFunc hρf) ((dom_eq_of_isFunc hρf).symm ▸ hc)
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun c q ↦ ∃ p ∈ ran ρ, ZFSet.pair c p ∈ ρ ∧
      (q ⊆ p ∧ ∀ z ∈ p, z ∈ q ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β))
    aleph1In_mem (fsDomain_mem hβ) (((PureDelta0.bex_ran.{u} 2 ((PureDelta0.pair_mem 1 0 3).and
      (Hechler.delta0_isRestrict 2 0 4))).toDefinable2 (M := M.carrier) [ρ, β] (by
        simp [hρ, hβ])).of_iff fun _ _ ↦ Iff.rfl) fun c hc ↦
      ⟨_, restrict_mem_fsDomain hα hβ hβα (apply_mem_codomain hρf hc), _,
        mem_ran.mpr ⟨c, hp hc⟩, hp hc, Hechler.isRestrict_iff.mpr rfl⟩
  refine ⟨g, hg, hgf, fun c hc ↦ ?_⟩
  obtain ⟨p, -, hcp, h⟩ := hgs c hc
  rw [apply_eq_of_mem (isFunction_of_isFunc hρf) hcp]
  exact Hechler.isRestrict_iff.mp h

/-- Two conditions of a successor stage are compatible if their restrictions belong to one generic
filter in whose extension the last coordinates have a common lower bound. -/
private theorem compat_succ {β p₁ p₂ ζ : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hδ : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    (hp₁ : p₁ ∈ fsDomain M.carrier (insert β β)) (hp₂ : p₂ ∈ fsDomain M.carrier (insert β β))
    (h₁ : restrict p₁ β ∈ K) (h₂ : restrict p₂ β ∈ K) (hζ : ζ ∈ aleph1In M.carrier)
    (h : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) →
      (β ∈ dom p₁ → ∃ t ∈ apply (apply book β) (ZFSet.pair ζ (apply p₁ β)), t ∈ K) ∧
      (β ∈ dom p₂ → ∃ t ∈ apply (apply book β) (ZFSet.pair ζ (apply p₂ β)), t ∈ K)) :
    (fsIterPoset M.carrier book hb hbf (insert β β) hδ).Compat p₁ p₂ := by
  let P := fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)
  have ht {q : ZFSet.{u}} {Q : Prop} (hQ : Q → ∃ t ∈ q, t ∈ K) : ∃ t ∈ K, Q → t ∈ q := by
    by_cases h : Q
    · obtain ⟨t, ht, htK⟩ := hQ h
      exact ⟨t, htK, fun _ ↦ ht⟩
    · exact ⟨_, hK.one_mem, fun h' ↦ (h h').elim⟩
  obtain ⟨t₁, ht₁, hq₁⟩ := ht (Q := FSStageGood M.carrier β (fsIterLe M.carrier book β)
    (apply book β) ∧ β ∈ dom p₁) fun hQ ↦ (h hQ.1).1 hQ.2
  obtain ⟨t₂, ht₂, hq₂⟩ := ht (Q := FSStageGood M.carrier β (fsIterLe M.carrier book β)
    (apply book β) ∧ β ∈ dom p₂) fun hQ ↦ (h hQ.1).2 hQ.2
  obtain ⟨u₁, hu₁, h11, h12⟩ := hK.directed h₁ h₂
  obtain ⟨u₂, hu₂, h21, h22⟩ := hK.directed ht₁ ht₂
  obtain ⟨u, hu, hl₁, hl₂⟩ := hK.directed hu₁ hu₂
  have hname {t F ξ : ZFSet.{u}} (ht : t ∈ K) (hut : P.Le u t) (hF : t ∈ apply F (ZFSet.pair ζ ξ)) :
      FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier book β) F u ζ ξ := fun q hq hqu ↦
    ⟨q, hq, P.le_refl q hq, t, hF, hK.subset ht, P.le_trans hqu hut⟩
  exact b3_fsIter_succ_amalgamate hb hbf hβ hδ hp₁ hp₂ (hK.subset hu) (P.le_trans hl₁ h11)
    (P.le_trans hl₁ h12) hζ fun hgood ↦
      ⟨fun hd ↦ hname ht₁ (P.le_trans hl₂ h21) (hq₁ ⟨hgood, hd⟩),
        fun hd ↦ hname ht₂ (P.le_trans hl₂ h22) (hq₂ ⟨hgood, hd⟩)⟩

variable {T : ZFSet.{u}} (hT : T ∈ M.carrier)

include hT in
/-- The limit step. -/
private theorem isDenseIn_limit {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (hne : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α)
    (ih : ∀ β ∈ α, ∀ (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      (K : Set ZFSet.{u}) (hK : IsGeneric (fsIterPoset M.carrier book hb hbf β hβ) K),
      IsDenseIn (M.extend _ hK).carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    IsDenseIn (M.extend _ hG).carrier T := by
  by_contra hd
  have hαM : α ∈ M.carrier := FSCond.stage_mem hα
  have hαo : ZFSet.IsOrdinal α := FSCond.ordinal hα
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨ρ, hρ, υ, hυ, hρf, hbad⟩ := exists_isBad M _ (fsIter_hasCCC M hb hbf _ hα) hG hT hd
  have hρP {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) : apply ρ c ∈ fsDomain M.carrier α :=
    apply_mem_codomain hρf hc
  have hρp {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) : ZFSet.pair c (apply ρ c) ∈ ρ :=
    pair_apply_mem (isFunction_of_isFunc hρf) ((dom_eq_of_isFunc hρf).symm ▸ hc)
  -- the domains
  obtain ⟨D, hD, hDf, hDs⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun c d ↦ ∃ p ∈ ran ρ, ZFSet.pair c p ∈ ρ ∧ (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d)
    h1 (nsvFinSubsetsIn_mem hαM) (((PureDelta0.bex_ran.{u} 2 ((PureDelta0.pair_mem 1 0 3).and
      ((PureDelta0.ball 2 (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0
        (PureDelta0.mem 0 3))))).toDefinable2 (M := M.carrier) [ρ] (by simp [hρ])).of_iff
          fun _ _ ↦ Iff.rfl) fun c hc ↦ by
      obtain ⟨hp, hps, -, hpfin⟩ := (mem_fsDomain hαM).mp (hρP hc)
      exact ⟨dom (apply ρ c), (mem_nsvFinSubsetsIn hαM).mpr ⟨dom_mem hp, fun γ hγ ↦
        (ZFSet.pair_mem_prod.mp (hps (mem_dom.mp hγ).choose_spec)).1, hpfin⟩, _,
          mem_ran.mpr ⟨c, hρp hc⟩, hρp hc, fun _ h ↦ h, fun _ h ↦ h⟩
  have hDd {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) : apply D c = dom (apply ρ c) := by
    obtain ⟨p, -, hcp, h, h'⟩ := hDs c hc
    rw [apply_eq_of_mem (isFunction_of_isFunc hρf) hcp]
    exact ZFSet.ext fun γ ↦ ⟨h γ, h' γ⟩
  obtain ⟨W, hW, hWs, hWc, R, hR, hRfin, hRs, hΔ⟩ :=
    exists_uncountable_delta_subset h1 hαM hD not_isCountableIn_aleph1In hDf
  obtain ⟨β, hβα, hRβ⟩ := b3_exists_bound_fin_limit hαo hne hlim hR hRs hRfin
  have hβ := ZFSet.mem_insert_of_mem (aleph2In M.carrier) (FSCond.stage_sub hα hβα)
  have hβM : β ∈ M.carrier := trans hαM hβα
  have hβs : β ⊆ α := hαo.isTransitive _ hβα
  obtain ⟨g, hg, hgf, hgr⟩ := exists_restrict M hαM hβM hβs hρ hρf
  have hccc := fsIter_hasCCC M hb hbf β hβ
  obtain ⟨K, hK, A, hA, hAs, hAc, hAK⟩ := exists_generic_uncountable M _ hccc hW hWs hWc hg hgf
  have hκ := ccc_aleph1In_eq M _ hccc hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  refine IsBad.false (hκ.symm ▸ hbad) (ih β hβα hβ K hK) (hsub hυ) hA
    (hκ.symm ▸ hAs.trans hWs) hAc fun c hc c' hc' ↦ ?_
  have hc1 := hWs (hAs hc)
  have hc1' := hWs (hAs hc')
  obtain rfl | hcc := eq_or_ne c c'
  · exact ⟨_, hρP hc1, ForcingPoset.le_refl _ _ (hρP hc1), ForcingPoset.le_refl _ _ (hρP hc1)⟩
  obtain ⟨u, hu, hu₁, hu₂⟩ := hK.directed (hAK c hc) (hAK c' hc')
  rw [hgr c hc1] at hu₁
  rw [hgr c' hc1'] at hu₂
  refine b3_fsIter_limit_amalgamate hb hbf hα hβα (hρP hc1) (hρP hc1') ?_ (hK.subset hu) hβ hu₁ hu₂
  rw [← hDd hc1, ← hDd hc1', hΔ c (hAs hc) c' (hAs hc') hcc]
  exact hRβ

end Iteration

end TopologyByExample.Forcing.SubOstaszewski
