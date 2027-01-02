/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferDecided
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsGeneric
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Decisions for all forcings of a generic extension

Suppose that all decisions of a transitive model `W` about the reals of a generic extension `V` are
correct for a set `A` of `V`. For every order `Q` of `W` and every table on `Q` in `V`, the set `A`
is then decided by the filters on `Q` that are generic over small submodels of `V`. The proof uses
the approximations of `W` for the product of the forcing with `Q`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel Elementary

variable {W : CTM.{u}} {P Q : ForcingPoset W.carrier} {G V : Set ZFSet.{u}} [TransitiveModel V]
  {A A₀ T T₀ : ZFSet.{u}}

/-- A filter on `Q` that is generic over a submodel `N` of the extension gives a filter on the
product that meets the dense sets of the ground model in `N`. -/
private theorem meetsBelow_product {Q' : ForcingPoset V} (hG : IsGeneric P G)
    (hWV : W.carrier ⊆ V) (hQP : Q'.P = Q.P) (hQl : Q'.le = Q.le)
    {θ N : ZFSet.{u}} (hN : ElemModel V θ N) (hgN : genericSet P G ∈ N) (hQN : Q.P ∈ N)
    (hlN : Q.le ∈ N) {Y : Set ZFSet.{u}} (hY : IsElemGeneric Q' N Y) :
    MeetsBelow (prodPoset P Q) {w | w ∈ N ∧ w ∈ W.carrier}
      {w | ∃ p ∈ G, p ∈ N ∧ ∃ s ∈ Y, w = ZFSet.pair p s} := by
  have hle {t s : ZFSet.{u}} : Q'.Le t s ↔ Q.Le t s := by
    change _ ∈ Q'.le ↔ _
    rw [hQl]
    rfl
  have hYP {s : ZFSet.{u}} (hs : s ∈ Y) : s ∈ Q.P := hQP ▸ (hY.subset s hs).1
  constructor
  · rintro _ q ⟨p, hp, -, s, hs, rfl⟩ ⟨hqN, -⟩ hle'
    obtain ⟨p', hp', s', hs', rfl⟩ := ZFSet.mem_prod.mp hle'.mem_right
    obtain ⟨h1, h2⟩ := prodPoset_le_iff.mp hle'
    obtain ⟨hpN, hsN⟩ := hN.unpair hqN
    exact ⟨p', hG.upward hp hp' h1, hpN, s', hY.upward hs (hQP ▸ hs') hsN (hle.mpr h2), rfl⟩
  rintro _ E ⟨p, hp, hpN, s, hs, rfl⟩ - ⟨hEN, hEW⟩ hd
  have hP := P.P_mem
  have hl := P.le_mem
  have hQ := Q.P_mem
  have hQl' := Q.le_mem
  have hEV := hWV hEW
  have hQV := hWV hQ
  let E' := ZFSet.sep (fun t ↦ ∃ q ∈ genericSet P G, ∃ w ∈ E, w = ZFSet.pair q t) Q.P
  have hE' : E' ∈ N := hN.sep (R := fun ρ ↦ ∃ q ∈ ρ 1, ∃ w ∈ ρ 2, w = ZFSet.pair q (ρ 0))
    (by pure_delta0) [genericSet P G, E] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hgN, hEN⟩) hQN fun _ _ ↦ Iff.rfl
  have hd' : Q'.IsDenseBelow s E' := by
    intro s₁ hs₁ hle₁
    have hs₁' : s₁ ∈ Q.P := hQP ▸ hs₁
    have hsW := trans hQ hs₁'
    let D := ZFSet.sep (fun q ↦ ∃ t ∈ Q.P, ZFSet.pair t s₁ ∈ Q.le ∧ ZFSet.pair q t ∈ E) P.P
    have hD : D ∈ W.carrier := sep_mem_of_definable (by zfdef) hP
    obtain ⟨q, hq, hqD, -⟩ := hG.meets_denseBelow hp hD fun p₁ hp₁ hle₂ ↦ by
      obtain ⟨w, hw, hwle⟩ := hd _ (ZFSet.pair_mem_prod.mpr ⟨hp₁, hs₁'⟩)
        (prodPoset_le_iff.mpr ⟨hle₂, hle.mp hle₁⟩)
      obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp hwle.mem_left
      obtain ⟨h1, h2⟩ := prodPoset_le_iff.mp hwle
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, t, ht, h2, hw⟩, h1⟩
    obtain ⟨-, t, ht, hts, hqt⟩ := ZFSet.mem_sep.mp hqD
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, q, (mem_genericSet hG.subset).mpr hq, _, hqt, rfl⟩,
      hle.mpr hts⟩
  obtain ⟨t, ht, htN, htE⟩ := (MeetsBelow.of_elem_generic hN (hQP ▸ hQN) (hQl ▸ hlN) hY).meets hs
    (hY.subset s hs).2 hE' hd'
  obtain ⟨-, q, hq, w, hw, rfl⟩ := ZFSet.mem_sep.mp htE
  obtain ⟨q', hqN, hq', w', hw', rfl⟩ := hN.find (R := fun ρ ↦ ρ 0 ∈ ρ 1 ∧ ∃ w ∈ ρ 2,
      w = ZFSet.pair (ρ 0) (ρ 3)) (by pure_delta0) [genericSet P G, E, t] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hgN, hEN, htN⟩)
    (P := fun q ↦ q ∈ genericSet P G ∧ ∃ w ∈ E, w = ZFSet.pair q t) (fun _ _ ↦ Iff.rfl)
    ⟨q, hN.down (hN.member hgN) hq, hq, _, hw, rfl⟩
  exact ⟨_, ⟨q', (mem_genericSet hG.subset).mp hq', hqN, t, ht, rfl⟩,
    ⟨hN.pair hqN htN, trans hEW hw'⟩, hw'⟩

/-- **Decisions in the extension.** Suppose that all decisions of `W` about reals of the extension
`V` are correct for `A`. Then every table of `V` on an order of `W` has dense decisions for all
filters that are generic over submodels containing one parameter. -/
theorem extension_decisions {Q' : ForcingPoset V} (hG : IsGeneric P G)
    (hV : (W.extend P hG).carrier = V) (hQP : Q'.P = Q.P) (hQl : Q'.le = Q.le)
    (hU : UniversalIn W.carrier A₀)
    (hcor : ∀ r ∈ omegaFunsIn V, ∀ side, Decided W.carrier A₀ r side → (r ∈ A ↔ side))
    (hT₀ : DigitTable Q' T₀) :
    ∃ z ∈ V, ∀ s ∈ Q'.P, ∃ t ∈ Q'.P, Q'.Le t s ∧ ∃ side : Prop, ∀ θ N,
      CountableElemModel V θ N → z ∈ N → s ∈ N → ∀ Y, IsElemGeneric Q' N Y → t ∈ Y →
        ∀ r ∈ omegaFunsIn V, Reads T₀ Y r → (r ∈ A ↔ side) := by
  have hWV : W.carrier ⊆ V := hV ▸ subset_genericExtension _ hG.one_mem
  have hgV : genericSet P G ∈ V := hV ▸ genericSet_mem_genericExtension P hG.toIsFilter
  obtain ⟨T, hT, hTT⟩ := exists_product_table (Q := Q) (S := T₀) hG
    (hV.symm ▸ hT₀.mem) (hQP ▸ hQl ▸ hT₀.isTable)
  obtain ⟨g, f, O, D, ha⟩ := hU.advice hT
  obtain ⟨U, S, ht⟩ := ha.refinements
  obtain ⟨E, hE, hEm⟩ := ha.decisionSet
  have hXW := inputs_mem (prodPoset P Q)
  have hg := ((mem_funsIn hXW hXW).mp ha.paths).1
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hQle := Q.le_mem
  have hw : ZFSet.omega.{u} ∈ W.carrier := omega_mem
  have hXV := hWV hXW
  have hgV' := hWV hg
  have hQV := hWV hQ
  have hQlV := hWV hQle
  have hEV := hWV hE
  let R (s a : ZFSet.{u}) : Prop := ∃ x ∈ inputs (prodPoset P Q), ∃ n ∈ ZFSet.omega.{u},
    a = ZFSet.pair x n ∧ a ∈ E ∧ ∃ p ∈ genericSet P G, ∃ t ∈ Q.P, ZFSet.pair t s ∈ Q.le ∧
      apply (apply g x) n = ZFSet.pair p t
  have hwV : ZFSet.omega.{u} ∈ V := omega_mem
  have hR : Definable2 V R := by unfold R; zfdef
  obtain ⟨h, hh, -, hhR⟩ := exists_selector_of_definable hQV (prod_mem hXV hwV) hR fun s hs ↦ by
    have hsW := trans hQ hs
    let F := ZFSet.sep (fun p ↦ ∃ x ∈ inputs (prodPoset P Q), ∃ n ∈ ZFSet.omega.{u},
      ZFSet.pair x n ∈ E ∧ ∃ t ∈ Q.P, ZFSet.pair t s ∈ Q.le ∧
        apply (apply g x) n = ZFSet.pair p t) P.P
    have hF : F ∈ W.carrier := sep_mem_of_definable (by zfdef) hP
    obtain ⟨p, hp, hpF⟩ := hG.meets_dense F hF fun p hp ↦ by
      obtain ⟨x, hx, n, hn, hle, side, hd⟩ :=
        ha.decisions_dense (ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩)
      obtain ⟨p', hp', t, ht, he⟩ := ZFSet.mem_prod.mp (ha.pos hx hn)
      obtain ⟨h1, h2⟩ := prodPoset_le_iff.mp (he ▸ hle)
      exact ⟨p', ZFSet.mem_sep.mpr ⟨hp', x, hx, n, hn, (hEm x n).mpr ⟨hx, hn, side, hd⟩, t, ht,
        h2, he⟩, h1⟩
    obtain ⟨-, x, hx, n, hn, hxE, t, ht, hts, he⟩ := ZFSet.mem_sep.mp hpF
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩, x, hx, n, hn, rfl, hxE, p,
      (mem_genericSet hG.subset).mpr hp, t, ht, hts, he⟩
  refine ⟨_, pair_mem hh <| pair_mem hgV' <| pair_mem (hWV ht.sets) <| pair_mem (hWV ht.choices) <|
    pair_mem hgV <| pair_mem hQV hQlV, fun s hs ↦ ?_⟩
  obtain ⟨x, hx, n, hn, he, hxE, p, hp, t, htQ, hts, hpos⟩ := hhR s (hQP ▸ hs)
  rw [he] at hxE
  obtain ⟨-, -, side, hd⟩ := (hEm x n).mp hxE
  refine ⟨t, hQP ▸ htQ, ?_, side, fun θ N hN hzN hsN Y hY htY r hr hread ↦ ?_⟩
  · change _ ∈ Q'.le
    rw [hQl]
    exact hts
  obtain ⟨h1, hzN⟩ := hN.unpair hzN
  obtain ⟨h2, hzN⟩ := hN.unpair hzN
  obtain ⟨h3, hzN⟩ := hN.unpair hzN
  obtain ⟨h4, hzN⟩ := hN.unpair hzN
  obtain ⟨h5, hzN⟩ := hN.unpair hzN
  obtain ⟨h6, h7⟩ := hN.unpair hzN
  have hxN : x ∈ N := (hN.unpair (he ▸ hN.lookup h1 hsN)).1
  have hpN : p ∈ N := (hN.unpair (hpos ▸ hN.lookup (hN.lookup h2 hxN) (hN.omega_sub hn))).1
  have hm := meetsBelow_product hG hWV hQP hQl hN.toElemModel h5 h6 h7 hY
  have hcN := ClosedUnderLookup.elem hN.toElemModel
  have hcW := ClosedUnderLookup.model W.carrier
  have hc : ClosedUnderLookup {w | w ∈ N ∧ w ∈ W.carrier} :=
    ⟨fun _ hi ↦ ⟨hcN.nat hi, hcW.nat hi⟩, fun _ _ h h' ↦ ⟨hcN.pair h.1 h'.1, hcW.pair h.2 h'.2⟩,
      fun _ _ h ↦ ⟨⟨(hcN.unpair h.1).1, (hcW.unpair h.2).1⟩, (hcN.unpair h.1).2,
        (hcW.unpair h.2).2⟩,
      fun _ _ h h' ↦ ⟨hcN.lookup h.1 h'.1, hcW.lookup h.2 h'.2⟩⟩
  refine hcor r hr side ⟨prodPoset P Q, T, g, f, O, D, x, n, ha, hd, ht.witness ha.toReading hc hm
    ?_ ⟨h2, hg⟩ ⟨h3, ht.sets⟩ ⟨h4, ht.choices⟩ hx ⟨hxN, trans hXW hx⟩ hn
      ⟨p, (mem_genericSet hG.subset).mp hp, hpN, t, htY, hpos⟩⟩
  rintro _ ⟨p', hp', -, s', hs', rfl⟩ i hi d hd' hiT
  exact hread s' hs' i hi d hd' (hTT p' hp' s' i d hiT)

assert_standard_axioms extension_decisions

end TopologyByExample.Forcing.UniversalBaire
