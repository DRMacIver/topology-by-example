/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferTable
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Forced decisions

Suppose that a universally Baire set of the final model agrees on the reals of the intermediate
model with a set `A` of the intermediate model. Then a relation of the intermediate model consists
of conditions of the inner order that force decisions for membership in `A`, and it has a decision
for every condition of `Q`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book Elementary UniversalBaire

variable {V W : CTM.{u}} {B : Book V} {C α γ e : ZFSet.{u}} {F G : Set ZFSet.{u}}
  {Q : ForcingPoset W.carrier} {δ : ZFSet.{u}} {L L₁ : ZFSet.{u} → ForcingPoset W.carrier}
  {k₁ T A A' : ZFSet.{u}}

private theorem universal_congr {S T : Set ZFSet.{u}} [TransitiveModel S] [TransitiveModel T]
    (h : S = T) (hU : UniversalIn S A) : UniversalIn T A := by
  subst h
  exact hU

private theorem omegaFuns_sub {S T : Set ZFSet.{u}} [TransitiveModel S] [TransitiveModel T]
    (h : S ⊆ T) {r : ZFSet.{u}} (hr : r ∈ omegaFunsIn S) : r ∈ omegaFunsIn T := by
  obtain ⟨h1, h2⟩ := mem_omegaFunsIn.mp hr
  exact mem_omegaFunsIn.mpr ⟨h h1, h2⟩

/-- **Forced decisions.** The relation `E` consists of a condition of the inner order and a triple
for which the condition forces a decision. It has a triple for every condition of `Q`. -/
theorem Frame.exists_decisions (h : Frame B C α γ e W.carrier F δ) (hL : Layers Q δ L)
    (hL₁ : Layers (ForcingPoset.onePoint Q.one Q.one_mem) δ L₁) [TransitiveModel (B.ext α G)]
    (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) (hT : DigitTable (L δ) T)
    (hU : UniversalIn (B.ext α G) A') (hA : A ∈ W.carrier)
    (ha : ∀ r ∈ omegaFunsIn W.carrier, r ∈ A' ↔ r ∈ A) :
    ∃ ζ ∈ W.carrier, IsName (L₁ δ).P ζ ∧ ∃ E ∈ W.carrier,
      (∀ r w, ZFSet.pair r w ∈ E → ∀ K, ∀ hK : IsGeneric (L₁ δ) K, r ∈ K →
        DecidesAt (W.extend (L₁ δ) hK).carrier w (genericSet (L₁ δ) K) (val K ζ)
          (h.embedding hL hL₁).reductions (L δ).P (L δ).le T (omegaFunsIn W.carrier) A) ∧
      ∀ s ∈ Q.P, ∃ r ∈ (L₁ δ).P, ∃ x ∈ (L δ).P, ∃ σ ∈ ({∅, {∅}} : ZFSet.{u}),
        ZFSet.pair r (ZFSet.pair x (ZFSet.pair (base s) σ)) ∈ E ∧
          ∃ y ∈ (L δ).P, (L δ).Le y x ∧ (L δ).Le y r ∧ (L δ).Le y (base s) := by
  obtain ⟨k₁, -, hk₁⟩ := h.exists_innerTrue hL₁ hG hF
  have hg := h.innerTrue_generic hL₁ hG hF hk₁
  have hE := (W.extend (L₁ δ) hg).model
  have hU' : UniversalIn (W.extend (L₁ δ) hg).carrier A' :=
    universal_congr (h.extend_innerTrue hL₁ hG hF hk₁ hg).symm hU
  have hWE : W.carrier ⊆ (W.extend (L₁ δ) hg).carrier :=
    subset_genericExtension _ hg.one_mem
  let i := h.embedding hL hL₁
  obtain ⟨z, ⟨ζ, hζ, hζn, rfl⟩, hz⟩ := hU'.decisions (table_quotient i hg hT)
  obtain ⟨φ, hφ⟩ := uniform_decidesAt.{u}
  let Z := ZFSet.prod (L δ).P (ZFSet.prod (L δ).P {∅, {∅}})
  have h0 : (∅ : ZFSet.{u}) ∈ W.carrier := empty_mem _
  have hP := (L δ).P_mem
  have hZ : Z ∈ W.carrier := prod_mem hP (prod_mem hP (upair_mem h0 (singleton_mem h0)))
  have hD : omegaFunsIn W.carrier ∈ W.carrier := omegaFunsIn_mem
  let l := [i.reductions, (L δ).P, (L δ).le, T, omegaFunsIn W.carrier, A]
  have hl : ∀ c ∈ l, c ∈ W.carrier := by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨i.reductions_mem, hP, (L δ).le_mem, hT.mem, hD, hA⟩
  obtain ⟨E, hEW, hE1, hE2⟩ := exists_forcing_relation W (L₁ δ)
    (T := fun V ρ ↦ Realize V φ ρ) (names := [ζ]) (consts := l)
    ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩ hZ (by simpa using ⟨hζ, hζn⟩) hl
  have key (K) (hK : IsGeneric (L₁ δ) K) (w) (hw : w ∈ Z) :
      Realize (W.extend (L₁ δ) hK).carrier φ (genericEnv (L₁ δ).P K w [ζ] l) ↔
        DecidesAt (W.extend (L₁ δ) hK).carrier w (genericSet (L₁ δ) K) (val K ζ)
          i.reductions (L δ).P (L δ).le T (omegaFunsIn W.carrier) A := by
    have hm := (W.extend (L₁ δ) hK).model
    have hsub : W.carrier ⊆ (W.extend (L₁ δ) hK).carrier :=
      subset_genericExtension _ hK.one_mem
    refine hφ _ _ fun j ↦ ?_
    match j with
    | 0 => exact hsub (trans hZ hw)
    | 1 => exact genericSet_mem_genericExtension (L₁ δ) hK.toIsFilter
    | 2 => exact ⟨ζ, hζ, hζn, rfl⟩
    | 3 => exact hsub i.reductions_mem
    | 4 => exact hsub hP
    | 5 => exact hsub (L δ).le_mem
    | 6 => exact hsub hT.mem
    | 7 => exact hsub hD
    | 8 => exact hsub hA
    | _ + 9 => exact empty_mem _
  refine ⟨ζ, hζ, hζn, E, hEW, fun r w hr K hK hrK ↦ ?_, fun s hs ↦ ?_⟩
  · obtain ⟨-, hw, hf⟩ := (hE1 r w).mp hr
    exact (key K hK w hw).mp (hf K hK hrK)
  obtain ⟨x, hx, hxs, side, hside⟩ := hz (base s) (h.base_mem_quotient hL hL₁ hg hs)
  obtain ⟨hxP, hxc⟩ := (h.mem_quotient hL hL₁ hg).mp hx
  classical
  obtain ⟨σ, hσ, hσs⟩ : ∃ σ ∈ ({∅, {∅}} : ZFSet.{u}), ∅ ∈ σ ↔ side := by
    by_cases hs : side
    · exact ⟨{∅}, by simp, by simp [hs]⟩
    · exact ⟨∅, by simp, by simp [hs]⟩
  have hbP := hL.base_mem (ZFSet.mem_insert δ δ) hs
  have hw : ZFSet.pair x (ZFSet.pair (base s) σ) ∈ Z :=
    ZFSet.pair_mem_prod.mpr ⟨hxP, ZFSet.pair_mem_prod.mpr ⟨hbP, hσ⟩⟩
  have hdec : DecidesAt (W.extend (L₁ δ) hg).carrier (ZFSet.pair x (ZFSet.pair (base s) σ))
      (genericSet (L₁ δ) {x | x ∈ k₁}) (val {x | x ∈ k₁} ζ) i.reductions (L δ).P (L δ).le T
        (omegaFunsIn W.carrier) A := by
    intro x' _ p _ σ' _ he N hN K _ ⟨h1, h2, h3, h4⟩ hzN hpN hm hxK r hr hread
    obtain ⟨hx', he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hp', hσ'⟩ := ZFSet.pair_inj.mp he'
    subst hx' hp' hσ'
    rw [hσs, ← ha r hr]
    refine hside {y | y ∈ N} {y | y ∈ K} ⟨fun _ h ↦ h1 _ h, fun _ _ h h' ↦ h2 _ h _ h',
      fun x y hxy ↦ ?_, fun _ _ h h' ↦ h4 _ h _ h'⟩ hzN hpN
      ((quotientMeets_iff i hg fun x ↦ mem_genericSet hg.subset).mp hm) hxK r (omegaFuns_sub hWE hr)
      hread
    have := of_pair_mem (trans hN hxy)
    exact h3 _ this.1 _ this.2 hxy
  obtain ⟨r, hr, hrE⟩ := (hE2 _ hg _ hw).mp ((key _ hg _ hw).mpr hdec)
  obtain ⟨y, hy, hyr, hyx⟩ := hxc r hr
  exact ⟨r, hg.subset hr, x, hxP, σ, hσ, hrE, y, hy, hyx, hyr,
    (L δ).le_trans hyx ((i.quotient_le_iff hg).mp hxs).2⟩

end TopologyByExample.Forcing.Hechler
