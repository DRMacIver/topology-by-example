/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferDecide
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Reflection of universal Baireness to intermediate models

Let `W` be an intermediate model of a finite-support iteration of Hechler forcing, and let `A'` be
universally Baire in the final model. If `A'` agrees on the reals of `W` with a set of `W`, then
that set is universally Baire in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book Elementary UniversalBaire

variable {V W : CTM.{u}} {B : Book V} {C α γ e : ZFSet.{u}} {F G : Set ZFSet.{u}}
  {Q : ForcingPoset W.carrier} {δ : ZFSet.{u}} {L L₁ : ZFSet.{u} → ForcingPoset W.carrier}
  {T₀ T A A' : ZFSet.{u}}

/-- A choice of forced decisions as one element of the intermediate model. -/
private theorem exists_choice (hL : Layers Q δ L) (ho : ZFSet.IsOrdinal δ) {E : ZFSet.{u}}
    (hE : E ∈ W.carrier)
    (h : ∀ s ∈ Q.P, ∃ r ∈ (L₁ δ).P, ∃ x ∈ (L δ).P, ∃ σ ∈ ({∅, {∅}} : ZFSet.{u}),
      ZFSet.pair r (ZFSet.pair x (ZFSet.pair (base s) σ)) ∈ E ∧
        ∃ y ∈ (L δ).P, (L δ).Le y x ∧ (L δ).Le y r ∧ (L δ).Le y (base s)) :
    ∃ g ∈ W.carrier, ∀ s ∈ Q.P, ∃ t ∈ Q.P, Q.Le t s ∧ ∃ y ∈ (L δ).P, ∃ r ∈ (L₁ δ).P,
      ∃ x ∈ (L δ).P, ∃ σ ∈ ({∅, {∅}} : ZFSet.{u}),
        apply g s = ZFSet.pair t (ZFSet.pair y (ZFSet.pair r (ZFSet.pair x σ))) ∧
          Reduces L ∅ δ (base t) y ∧ (L δ).Le y x ∧ (L δ).Le y r ∧
            ZFSet.pair r (ZFSet.pair x (ZFSet.pair (base s) σ)) ∈ E := by
  have hP := (L δ).P_mem
  have hl := (L δ).le_mem
  have hP₀ := (L ∅).P_mem
  have hl₀ := (L ∅).le_mem
  have hP₁ := (L₁ δ).P_mem
  have hQ := Q.P_mem
  have hQl := Q.le_mem
  have h0 := zero_stage ho
  have hδ := ZFSet.mem_insert δ δ
  have he : (∅ : ZFSet.{u}) ∈ W.carrier := empty_mem _
  have hS : ({∅, {∅}} : ZFSet.{u}) ∈ W.carrier := upair_mem he (singleton_mem he)
  let R (s a : ZFSet.{u}) : Prop := ∃ t ∈ Q.P, ZFSet.pair t s ∈ Q.le ∧ ∃ y ∈ (L δ).P,
    ∃ r ∈ (L₁ δ).P, ∃ x ∈ (L δ).P, ∃ σ ∈ ({∅, {∅}} : ZFSet.{u}),
      a = ZFSet.pair t (ZFSet.pair y (ZFSet.pair r (ZFSet.pair x σ))) ∧
        (∀ c ∈ (L ∅).P, ZFSet.pair c (ZFSet.pair t ∅) ∈ (L ∅).le →
          ∃ d ∈ (L δ).P, ZFSet.pair d c ∈ (L δ).le ∧ ZFSet.pair d y ∈ (L δ).le) ∧
          ZFSet.pair y x ∈ (L δ).le ∧ ZFSet.pair y r ∈ (L δ).le ∧
            ZFSet.pair r (ZFSet.pair x (ZFSet.pair (ZFSet.pair s ∅) σ)) ∈ E
  have hR : Definable2 W.carrier R := by unfold R; zfdef
  obtain ⟨g, hg, -, hgR⟩ := exists_selector_of_definable hQ
    (prod_mem hQ (prod_mem hP (prod_mem hP₁ (prod_mem hP hS)))) hR fun s hs ↦ by
      obtain ⟨r, hr, x, hx, σ, hσ, hrE, y, hy, hyx, hyr, hys⟩ := h s hs
      obtain ⟨c, hc, hred, hmin⟩ := hL.exists_reduction ho h0 δ hδ (by
        by_cases h : δ = ∅
        · exact .inl h
        exact .inr (empty_mem_of_isOrdinal ho h)) y hy
      obtain ⟨t, ht, rfl⟩ := hL.of_zero ho hc
      obtain ⟨s', hs', he, hle⟩ := (hL.base_le_iff h0).mp (hmin _ (hL.base_mem h0 hs) hys)
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hy,
        ZFSet.pair_mem_prod.mpr ⟨hr, ZFSet.pair_mem_prod.mpr ⟨hx, hσ⟩⟩⟩⟩, t, ht,
        base_inj he ▸ hle, y, hy, r, hr, x, hx, σ, hσ, rfl, hred, hyx, hyr, hrE⟩
  exact ⟨g, hg, hgR⟩

/-- **Reflection of decisions.** One parameter `z` suffices to decide membership in `A` for all
reals that are read from the table by filters of `W` generic over submodels containing `z`. -/
theorem Frame.reflect_decisions (h : Frame B C α γ e W.carrier F δ)
    [TransitiveModel (B.ext α G)] (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F)
    (hT₀ : DigitTable Q T₀) (hU : UniversalIn (B.ext α G) A') (hA : A ∈ W.carrier)
    (ha : ∀ r ∈ omegaFunsIn W.carrier, r ∈ A' ↔ r ∈ A) :
    ∃ z ∈ W.carrier, ∀ s ∈ Q.P, ∃ t ∈ Q.P, Q.Le t s ∧ ∃ side : Prop,
      ∀ θ N, CountableElemModel W.carrier θ N → z ∈ N → s ∈ N → ∀ Y ∈ W.carrier,
        IsElemGeneric Q N {q | q ∈ Y} → t ∈ Y → ∀ r ∈ omegaFunsIn W.carrier,
          Reads T₀ {q | q ∈ Y} r → (r ∈ A ↔ side) := by
  have ho := h.ordinal
  obtain ⟨L, hL⟩ := exists_layers Q h.length ho
  obtain ⟨L₁, hL₁⟩ := exists_layers (ForcingPoset.onePoint Q.one Q.one_mem) h.length ho
  obtain ⟨T, hT, hTr⟩ := exists_lifted_table hL ho hT₀
  obtain ⟨ζ, hζ, hζn, E, hE, hEd, hEs⟩ := h.exists_decisions hL hL₁ hG hF hT hU hA ha
  obtain ⟨g, hg, hgs⟩ := exists_choice hL ho hE hEs
  obtain ⟨z, hz, hzN⟩ := h.exists_suits hL hL₁
  refine ⟨_, pair_mem hz <| pair_mem hg <| pair_mem hζ <| pair_mem hT₀.mem <|
    pair_mem Q.P_mem (empty_mem _), fun s hs ↦ ?_⟩
  obtain ⟨t, ht, hts, y, hy, r₁, hr₁, x, hx, σ, hσ, hgt, hred, hyx, hyr, hrE⟩ := hgs s hs
  refine ⟨t, ht, hts, ∅ ∈ σ, fun θ N hN hpN hsN Y hY hgen htY r hr hread ↦ ?_⟩
  obtain ⟨h1, hpN⟩ := hN.unpair hpN
  obtain ⟨hgN, hpN⟩ := hN.unpair hpN
  obtain ⟨hζN, hpN⟩ := hN.unpair hpN
  obtain ⟨hT₀N, hpN⟩ := hN.unpair hpN
  obtain ⟨hQN, -⟩ := hN.unpair hpN
  have hsu := hzN θ N hN h1
  have hsel := hN.lookup hgN hsN
  rw [hgt] at hsel
  obtain ⟨htN, hsel⟩ := hN.unpair hsel
  obtain ⟨hyN, hsel⟩ := hN.unpair hsel
  obtain ⟨hrN, hsel⟩ := hN.unpair hsel
  obtain ⟨hxN, hσN⟩ := hN.unpair hsel
  have he : (∅ : ZFSet.{u}) ∈ W.carrier := empty_mem _
  let k₀ := ZFSet.sep (fun x ↦ ∃ q ∈ Y, x = ZFSet.pair q ∅) (ZFSet.prod Y {∅})
  have hk₀ : k₀ ∈ W.carrier :=
    sep_mem_of_definable (by zfdef) (prod_mem hY (singleton_mem he))
  have hk₀m (x : ZFSet.{u}) : x ∈ k₀ ↔ ∃ q ∈ {q | q ∈ Y}, x = base q := by
    refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
    obtain ⟨q, hq, rfl⟩ := h
    exact ZFSet.pair_mem_prod.mpr ⟨hq, ZFSet.mem_singleton.mpr rfl⟩
  have hg₀ := genericIn_base hL ho hN.toElemModel hQN hgen hk₀m
  obtain ⟨G', hG', hF', k₁, hk₁, hg₁, k, hkW, hyk, -, hbk, hkk, hkg, hNE, hmeet⟩ :=
    hsu.transfer hk₀ hg₀ ((hk₀m _).mpr ⟨t, htY, rfl⟩) hy hyN hred
  have hE' := (W.extend (L₁ δ) hg₁).model
  have hrk : r₁ ∈ k₁ := hkk r₁ hr₁ (hkg.upward y hyk r₁ hrN hyr)
  have hxk : x ∈ k := hkg.upward y hyk x hxN hyx
  have hWE : W.carrier ⊆ (W.extend (L₁ δ) hg₁).carrier :=
    subset_genericExtension _ hg₁.one_mem
  have hNN {x} (hx : x ∈ N) : x ∈ genericSubmodel (L₁ δ) N {x | x ∈ k₁} :=
    ((hsu.ground_iff hg₁).mpr hx).1
  have hbN : base s ∈ N := hN.pair hsN hN.empty
  have hc := ClosedUnderLookup.elem hNE
  have hS := hWE (upair_mem he (singleton_mem he))
  refine hEd r₁ _ hrE _ hg₁ hrk x (hWE (trans (L δ).P_mem hx)) (base s)
    (hWE (hN.inside hbN)) σ (trans hS hσ) rfl _ hNE.internal k hkW
    ⟨hc.nat, fun _ h _ h' ↦ hc.pair h h', fun _ _ _ _ h ↦ hc.unpair h,
      fun _ h _ h' ↦ hc.lookup h h'⟩
    ((mem_genericSubmodel_iff _ hg₁.one_mem).mpr ⟨ζ, hζN, hζn, rfl⟩) (hNN hbN)
    ((quotientMeets_iff _ hg₁ fun _ ↦ mem_genericSet hg₁.subset).mpr hmeet) hxk r hr
    fun q hq i hi d hd hqT ↦ ?_
  -- a digit in the large table comes from a digit of the original table in the submodel
  obtain ⟨s₀, hs₀, hle, hsT⟩ := hTr q i d hqT
  have hqN := (hkg.sub q hq).2
  obtain ⟨s', hsN', hs', ⟨_, -, rfl, hle'⟩, hsT'⟩ := hN.find (R := fun ρ ↦ ρ 0 ∈ ρ 1 ∧
      (∃ b ∈ ρ 7, b = ZFSet.pair (ρ 0) (ρ 3) ∧ ZFSet.pair (ρ 2) b ∈ ρ 4) ∧
        ZFSet.pair (ρ 0) (ρ 5) ∈ ρ 6) (by pure_delta0)
    [Q.P, q, ∅, (L δ).le, ZFSet.pair i d, T₀, (L δ).P] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hQN, hqN, hN.empty, hsu.embedding.order', hN.pair (hN.omega_sub hi)
        (hN.omega_sub hd), hT₀N, hsu.embedding.points'⟩)
    (P := fun a ↦ a ∈ Q.P ∧ (∃ b ∈ (L δ).P, b = ZFSet.pair a ∅ ∧ ZFSet.pair q b ∈ (L δ).le) ∧
      ZFSet.pair a (ZFSet.pair i d) ∈ T₀) (fun _ _ ↦ Iff.rfl)
    ⟨s₀, hN.down (hN.member hQN) hs₀, hs₀, ⟨_, hle.mem_right, rfl, hle⟩, hsT⟩
  obtain ⟨q', hq', he⟩ := (hk₀m _).mp
    (hbk s' (hkg.upward q hq _ (hN.pair hsN' hN.empty) hle'))
  exact hread s' (base_inj he ▸ hq') i hi d hd hsT'

/-- **Reflection of universal Baireness.** Let `A'` be universally Baire in the final model. If it
agrees with a set `A` of the intermediate model on the reals of the intermediate model, then `A` is
universally Baire in the intermediate model. -/
theorem Frame.reflect_universal (h : Frame B C α γ e W.carrier F δ)
    [TransitiveModel (B.ext α G)] (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F)
    (hU : UniversalIn (B.ext α G) A') (hA : A ∈ W.carrier)
    (ha : ∀ r ∈ omegaFunsIn W.carrier, r ∈ A' ↔ r ∈ A) : UniversalIn W.carrier A := by
  intro I hI f hf hcont
  let Q := prefixPoset hI
  obtain ⟨T₀, hT₀, hread⟩ := hcont.digits hI hf
  obtain ⟨z, hz, hd⟩ := h.reflect_decisions hG hF hT₀ hU hA ha
  have hb : ({z} : ZFSet.{u}) ∈ W.carrier := singleton_mem hz
  obtain ⟨θ, ht, hr, hw, hθ⟩ := exists_regular_uncountable_cardinal_with (insert_mem hI hb)
  have hs : HThetaSize W.carrier θ := ⟨ht, hr, hw⟩
  have hi : I ∈ HThetaSpace W.carrier θ := hs.down hθ (ZFSet.mem_insert _ _)
  obtain ⟨hfv, hff⟩ := (mem_funsIn (branches_mem hI) omegaFunsIn_mem).mp hf
  refine baire_of_generic_decisions hs hi hb
    (fun _ h ↦ hs.down hθ (ZFSet.mem_insert_of_mem _ h)) (isCountableIn_singleton hz) hfv hA
    fun s hseq ↦ ?_
  obtain ⟨t, ht, hle, side, hside⟩ := hd s hseq
  refine ⟨t, ht, ((prefixPoset_le hI).mp hle).2.2, side, fun N hn hbN hs y hy hty hg ↦ ?_⟩
  have hsq := finSeqs_mem_of_mem hI
  have hyW := trans (branches_mem hI) hy
  let Y := ZFSet.sep (· ⊆ y) (finSeqs I)
  have hY : Y ∈ W.carrier := sep_mem_of_definable (by zfdef) hsq
  have hYm : {q | q ∈ Y} = prefixFilter I y := Set.ext fun q ↦ ZFSet.mem_sep
  exact hside θ N hn (hbN (ZFSet.mem_singleton.mpr rfl)) hs Y hY (hYm ▸ hg)
    (ZFSet.mem_sep.mpr ⟨ht, hty⟩) _ (apply_mem_codomain hff hy) (hYm ▸ hread y hy)

assert_standard_axioms Frame.reflect_universal

end TopologyByExample.Forcing.Hechler
