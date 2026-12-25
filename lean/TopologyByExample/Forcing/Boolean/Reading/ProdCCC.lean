/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChainCondition
public import TopologyByExample.Forcing.Boolean.Reading.NameReading
public import TopologyByExample.Forcing.FormulaMeta.HTheta
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.Layer028

/-!
# Product-ccc dichotomy

Native, zero-`Tools/` API built on `NameReading.lean`, `HasCCC.of_relation`,
and `FormulaMeta.u_hasCCCRel`:

- `b3ProdPoset_le_iff` and `b3ProdPoset_ccc_symm`.
- `pieces_of_ccc` and `possible_of_ccc`.
- `b3ProdPoset_ccc_of_all_generic`, `exists_cond_forcing_not_ccc`, and
  `exists_cond_forcing_not_ccc_of_prod`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.Reading

open TransitiveModel FormulaMeta
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- Lift a forcing poset into any transitive supermodel `W ⊇ M`. -/
def posetLift {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (Q : ForcingPoset M) (hMW : M ⊆ W) : ForcingPoset W where
  P := Q.P; le := Q.le; one := Q.one
  P_mem := hMW Q.P_mem; le_mem := hMW Q.le_mem; one_mem := hMW Q.one_mem
  one_mem_P := Q.one_mem_P; le_subset := Q.le_subset
  le_refl := Q.le_refl; le_trans := Q.le_trans; le_one := Q.le_one

/-- Exact unfolding of the ordering relation on `b3ProdPoset P Q`. -/
theorem b3ProdPoset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (b3ProdPoset P Q).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      p₁ ∈ P.P ∧ q₁ ∈ Q.P ∧ p₂ ∈ P.P ∧ q₂ ∈ Q.P ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈ (b3ProdPoset P Q).le ↔ _
  rw [b3ProdPoset, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, _, ha₁, _, hb₁, _, ha₂, _, hb₂, heq, h1, h2⟩
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ⟨ha₁, hb₁, ha₂, hb₂, h1, h2⟩
  · rintro ⟨h1, h2, h3, h4, hl1, hl2⟩
    exact ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, ZFSet.pair_mem_prod.mpr ⟨h3, h4⟩⟩,
      p₁, h1, q₁, h2, p₂, h3, q₂, h4, rfl, hl1, hl2⟩

/-- Symmetry of `HasCCC` for `b3ProdPoset`, via `HasCCC.of_relation`. -/
theorem b3ProdPoset_ccc_symm {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} (h : HasCCC M (b3ProdPoset Q P)) :
    HasCCC M (b3ProdPoset P Q) := by
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∃ p ∈ ρ 2, ∃ q ∈ ρ 3, ρ 0 = ZFSet.pair p q ∧ ρ 1 = ZFSet.pair q p := by uform_auto
  have hR : Definable2 M fun a b ↦
      ∃ p ∈ P.P, ∃ q ∈ Q.P, a = ZFSet.pair p q ∧ b = ZFSet.pair q p :=
    ((((uniform_toDefinablePred hu M).reindex fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0).spec
      Q.P_mem).spec P.P_mem).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
  refine h.of_relation hR
    (fun _ ha ↦ by
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp ha
      exact ⟨ZFSet.pair q p, ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩, p, hp, q, hq, rfl, rfl⟩) ?_
  rintro _ _ _ _ _ _ _ _ ⟨p₁, hp₁, q₁, hq₁, rfl, rfl⟩ ⟨p₂, hp₂, q₂, hq₂, rfl, rfl⟩ ⟨r, hr, h1, h2⟩
  obtain ⟨q, hq, p, hp, rfl⟩ := ZFSet.mem_prod.mp hr
  obtain ⟨-, -, -, -, hqq₁, hpp₁⟩ := b3ProdPoset_le_iff.mp h1
  obtain ⟨-, -, -, -, hqq₂, hpp₂⟩ := b3ProdPoset_le_iff.mp h2
  exact ⟨ZFSet.pair p q, ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩,
    b3ProdPoset_le_iff.mpr ⟨hp, hq, hp₁, hq₁, hpp₁, hqq₁⟩,
    b3ProdPoset_le_iff.mpr ⟨hp, hq, hp₂, hq₂, hpp₂, hqq₂⟩⟩

/-- Thin a dense family of downward-closed witnesses in a ccc forcing to a
countable antichain in the ground model. -/
theorem pieces_of_ccc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {R : ZFSet.{u} → Prop} (hc : HasCCC M.carrier P) (hd : Definable1 M.carrier R)
    (hdown : ∀ p q, P.Le q p → R p → R q)
    (h : ∀ G, IsGeneric P G → ∃ p ∈ G, R p) :
    ∃ D ∈ M.carrier, D ⊆ P.P ∧ IsCountableIn M.carrier D ∧
      (∀ p ∈ D, R p) ∧ ∀ G, IsGeneric P G → ∃ p ∈ D, p ∈ G := by
  obtain ⟨D, hdD, hs, hh⟩ := exists_max_antichain_in_subset P
    (sep_mem_of_definable hd P.P_mem) ZFSet.sep_subset
  obtain ⟨hdv, ha⟩ := (mem_antichainsIn P).mp hdD
  refine ⟨D, hdv, ha.1, hc _ hdv ha, fun _ hp ↦ (ZFSet.mem_sep.mp (hs hp)).2, fun G hG ↦ ?_⟩
  have he : Definable1 M.carrier fun q ↦ ∃ p ∈ D, P.Le q p :=
    (Delta0Pred.bex_const TransitiveModel.trans hdv (P.delta0_le 1 0)).toDefinable
  obtain ⟨q, hq, ⟨p, hp, hqp⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem he fun u hu _ ↦ by
    obtain ⟨H, hH, hu'⟩ := exists_generic M P hu
    obtain ⟨v, hvG, hr⟩ := h H hH
    obtain ⟨w, hw, hwu, hwv⟩ := hH.directed hu' hvG
    obtain ⟨d, hd', r, hrP, hrw, hrd⟩ := hh w (ZFSet.mem_sep.mpr ⟨hH.subset hw, hdown _ _ hwv hr⟩)
    exact ⟨r, hrP, hrw.trans hwu, d, hd', hrd⟩
  exact ⟨p, hp, hG.upward hq (ha.1 hp) hqp⟩

/-- Under `HasCCC M.carrier P`, if a downward-closed definable relation `R ⊆ P.P × X`
is covered by a countable set in every `P`-generic, all `x ∈ X` possibly satisfying `R`
form a countable set in `M`. -/
theorem possible_of_ccc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hc : HasCCC M.carrier P) {X : ZFSet.{u}} (hX : X ∈ M.carrier)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (hd : ∀ p q, P.Le q p → ∀ x, R p x → R q x)
    (hcnt : ∀ G, ∀ hG : IsGeneric P G,
      ∃ A ∈ (M.extend P hG).carrier, A ⊆ X ∧
        IsCountableIn (M.extend P hG).carrier A ∧
        ∀ p ∈ G, ∀ x ∈ X, R p x → x ∈ A) :
    ∃ E ∈ M.carrier, E ⊆ X ∧ IsCountableIn M.carrier E ∧
      ∀ p ∈ P.P, ∀ x ∈ X, R p x → x ∈ E := by
  have hT := TransitiveModel.trans (M := M.carrier)
  let Bound (p B : ZFSet.{u}) := ∀ q ∈ P.P, P.Le q p → ∀ x ∈ X, R q x → x ∈ B
  have hBm := ctbl_mem hX
  have hD : Definable2 M.carrier Bound :=
    (DefinablePred.ball_const hT P.P_mem ((P.delta0_le 0 1).toDefinable.imp
      (DefinablePred.ball_const hT hX ((hR.reindex fun | 0 => 1 | _ => 0).imp
        (Delta0Pred.mem TransitiveModel.nonempty 0 3).toDefinable)))).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ, Bound]
  obtain ⟨D, hDm, -, hDc, hs, hh⟩ :=
    pieces_of_ccc (R := fun p ↦ ∃ B ∈ ctbl M.carrier X, Bound p B) hc
    ((DefinablePred.bex_const hT hBm (hD.reindex fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ])
    (fun _ _ h ⟨B, hB, ht⟩ ↦ ⟨B, hB, fun r hr hl ↦ ht r hr (hl.trans h)⟩)
    (fun G hG ↦ by
      obtain ⟨A, hAm, hAX, hAc, he⟩ := hcnt G hG
      obtain ⟨B, hBm', hAB⟩ := read_countable_subset hc hG hX hAm hAX hAc
      have hRB : Definable1 M.carrier fun p ↦ ∀ x ∈ X, R p x → x ∈ B :=
        DefinablePred.ball_const hT hX
          ((hR.reindex fun | 0 => 1 | _ => 0).imp
            (Delta0Pred.mem_const (hT hBm hBm') 0).toDefinable)
      have hdef : Definable1 M.carrier fun q ↦
          (∀ r ∈ P.P, P.Le r q → ∀ x ∈ X, R r x → x ∈ B) ∨ ¬ ∀ x ∈ X, R q x → x ∈ B :=
        (DefinablePred.ball_const hT P.P_mem
          ((P.delta0_le 0 1).toDefinable.imp (hRB.reindex fun _ ↦ 0))).or hRB.not
      obtain ⟨p, hp, hcase, -⟩ := hG.meets_definable_denseBelow hG.one_mem hdef fun u hu _ ↦ by
        by_cases hall : ∀ r ∈ P.P, P.Le r u → ∀ x ∈ X, R r x → x ∈ B
        · exact ⟨u, hu, P.le_refl u hu, .inl hall⟩
        · push Not at hall; obtain ⟨r, hr, hru, x, hx, hrx, hnx⟩ := hall
          exact ⟨r, hr, hru, .inr fun h ↦ hnx (h x hx hrx)⟩
      exact ⟨p, hp, B, hBm',
        hcase.resolve_right (not_not.mpr fun x hx hr ↦ hAB (he p hp x hx hr))⟩)
  obtain ⟨f, hfm, hff, he⟩ := exists_selector_of_definable hDm hBm hD hs
  have hm {B : ZFSet.{u}} (hB : B ∈ ran f) : B ∈ ctbl M.carrier X :=
    (ZFSet.pair_mem_prod.mp (hff.1 (mem_ran.mp hB).choose_spec)).2
  have hrc : IsCountableIn M.carrier (ran f) := by
    have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 1 ∈ ρ 2 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 3 := by
      uform_auto
    have hdef : Definable2 M.carrier fun B p ↦ p ∈ D ∧ ZFSet.pair p B ∈ f :=
      ((((uniform_toDefinablePred hu M.carrier).reindex
        fun | 0 => 2 | 1 => 3 | 2 => 0 | _ => 1).spec hDm).spec hfm).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
    obtain ⟨s, hsm, hsf, hsR⟩ := exists_selector_of_definable (ran_mem hfm) hDm hdef
      fun B hB ↦ let ⟨p, hp⟩ := mem_ran.mp hB
        ⟨p, (ZFSet.pair_mem_prod.mp (hff.1 hp)).1, (ZFSet.pair_mem_prod.mp (hff.1 hp)).1, hp⟩
    exact hasInjectionIn_trans (ran_mem hfm) hDm omega_mem ⟨s, hsm,
      isInjection_of_apply_inj hsf fun B₁ hB₁ B₂ hB₂ heq ↦ by
        have h1 : ZFSet.pair (apply s B₁) B₁ ∈ f := (hsR B₁ hB₁).2
        rw [heq] at h1
        exact (apply_eq_of_mem (isFunction_of_isFunc hff) h1).symm.trans
          (apply_eq_of_mem (isFunction_of_isFunc hff) (hsR B₂ hB₂).2)⟩ hDc
  refine ⟨ZFSet.sUnion (ran f), sUnion_mem (ran_mem hfm),
    fun _ hx ↦ let ⟨_, hB, hxB⟩ := ZFSet.mem_sUnion.mp hx; ((mem_ctbl hX).mp (hm hB)).2.1 hxB,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hfm) hrc
      fun _ hB ↦ ((mem_ctbl hX).mp (hm hB)).2.2,
    fun p hp x hx hr ↦ ?_⟩
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
  obtain ⟨q, hqD, hqG⟩ := hh G hG
  obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
  exact ZFSet.mem_sUnion.mpr ⟨apply f q, mem_ran.mpr ⟨q,
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hqD)⟩,
    he q hqD r (hG.subset hrG) hrq x hx (hd p r hrp x hr)⟩

/-- If every `P`-generic preserves `HasCCC` of `Q`, then `b3ProdPoset P Q` is ccc. -/
theorem b3ProdPoset_ccc_of_all_generic {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (hP : HasCCC M.carrier P)
    (hall : ∀ G, ∀ hG : IsGeneric P G,
      HasCCC (M.extend P hG).carrier (posetLift Q (subset_genericExtension P hG.one_mem))) :
    HasCCC M.carrier (b3ProdPoset P Q) := by
  intro A hA hanti
  have hT := TransitiveModel.trans (M := M.carrier)
  have hN := TransitiveModel.nonempty (M := M.carrier)
  let R (p q : ZFSet.{u}) := ∃ a ∈ P.P, ZFSet.pair a q ∈ A ∧ P.Le p a
  have hR_def : Definable2 M.carrier R :=
    (Delta0Pred.bex_const hT P.P_mem
      ((Delta0Pred.pair_mem_const hT hN hA 0 2).and (P.delta0_le 1 0))).toDefinable
  obtain ⟨E, hEm, hEQ, hEc, hEsub⟩ := possible_of_ccc hP Q.P_mem hR_def
    (fun _ _ hqp _ ⟨a, ha, hax, hpa⟩ ↦ ⟨a, ha, hax, hqp.trans hpa⟩) fun G hG ↦ by
      let := transitiveModel_genericExtension hG
      have hMW := subset_genericExtension P hG.one_mem
      have hGm := genericSet_mem_genericExtension P hG.toIsFilter
      let AG := ZFSet.sep (fun q ↦ ∃ a ∈ genericSet P G, ZFSet.pair a q ∈ A) Q.P
      have hAGm : AG ∈ (M.extend P hG).carrier :=
        sep_mem_of_definable (M := (M.extend P hG).carrier)
        ((Delta0Pred.bex_const TransitiveModel.trans hGm
          (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
            (hMW hA) 0 1)).toDefinable.of_iff fun _ _ ↦ by
              simp only [envCons_zero, envCons_succ]) (hMW Q.P_mem)
      have hAG_anti : (posetLift Q hMW).IsAntichain AG :=
        ⟨ZFSet.sep_subset, fun _ hq₁ _ hq₂ hne ⟨r, hr, h1, h2⟩ ↦ by
        obtain ⟨hq₁Q, a₁, ha₁, ha₁A⟩ := ZFSet.mem_sep.mp hq₁
        obtain ⟨hq₂Q, a₂, ha₂, ha₂A⟩ := ZFSet.mem_sep.mp hq₂
        have ha₁G := (mem_genericSet hG.subset).mp ha₁
        have ha₂G := (mem_genericSet hG.subset).mp ha₂
        obtain ⟨a, ha, ha₁', ha₂'⟩ := hG.directed ha₁G ha₂G
        exact hanti.2 _ ha₁A _ ha₂A (fun h ↦ hne (ZFSet.pair_inj.mp h).2)
          ⟨ZFSet.pair a r, ZFSet.pair_mem_prod.mpr ⟨hG.subset ha, hr⟩,
            b3ProdPoset_le_iff.mpr ⟨hG.subset ha, hr, hG.subset ha₁G, hq₁Q, ha₁', h1⟩,
            b3ProdPoset_le_iff.mpr ⟨hG.subset ha, hr, hG.subset ha₂G, hq₂Q, ha₂', h2⟩⟩⟩
      exact ⟨AG, hAGm, ZFSet.sep_subset, hall G hG AG hAGm hAG_anti,
        fun _ hp _ hq ⟨a, ha, hax, hpa⟩ ↦ ZFSet.mem_sep.mpr
          ⟨hq, a, (mem_genericSet hG.subset).mpr (hG.upward hp ha hpa), hax⟩⟩
  have hfib_m (q : ZFSet.{u}) (hq : q ∈ M.carrier) :
      ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P ∈ M.carrier :=
    sep_mem_of_definable
      (def1_spec3 (Q := fun _ _ a q' A' ↦ ZFSet.pair a q' ∈ A') (by uform_auto) hq hA) P.P_mem
  have huS : TreePoset.Uniform.{u} fun _ _ ρ ↦
      (∀ z ∈ ρ 0, ∃ a ∈ ρ 2, ZFSet.pair a (ρ 1) ∈ ρ 3 ∧ z = ZFSet.pair a (ρ 1)) ∧
      (∀ a ∈ ρ 2, ZFSet.pair a (ρ 1) ∈ ρ 3 → ZFSet.pair a (ρ 1) ∈ ρ 0) := by uform_auto
  have hS_def : Definable2 M.carrier fun T q ↦
      ∀ z, z ∈ T ↔ ∃ a ∈ P.P, ZFSet.pair a q ∈ A ∧ z = ZFSet.pair a q :=
    (((uniform_toDefinablePred huS M.carrier).reindex fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0).spec
      hA).spec P.P_mem |>.of_iff fun ρ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩ z; exact ⟨h1 z, fun ⟨a, ha, hA', hz⟩ ↦ hz ▸ h2 a ha hA'⟩
      · intro h; exact ⟨fun z hz ↦ (h z).mp hz, fun a ha hA' ↦ (h _).mpr ⟨a, ha, hA', rfl⟩⟩
  let S := ZFSet.sep (fun T ↦ ∃ q ∈ E,
    ∀ z, z ∈ T ↔ ∃ a ∈ P.P, ZFSet.pair a q ∈ A ∧ z = ZFSet.pair a q) (powersetIn M.carrier A)
  have hSM : S ∈ M.carrier := sep_mem_of_definable
    ((DefinablePred.bex_const hT hEm (hS_def.reindex fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ])
    (powersetIn_mem hA)
  have heq_prod {T q : ZFSet.{u}}
      (h : ∀ z, z ∈ T ↔ ∃ a ∈ P.P, ZFSet.pair a q ∈ A ∧ z = ZFSet.pair a q) :
      T = ZFSet.prod (ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ A) P.P) {q} := ZFSet.ext fun z ↦ by
    rw [h, ZFSet.mem_prod]
    exact ⟨fun ⟨a, ha, hA', he⟩ ↦ ⟨a, ZFSet.mem_sep.mpr ⟨ha, hA'⟩, q,
        ZFSet.mem_singleton.mpr rfl, he⟩,
      fun ⟨a, ha, _, hy, he⟩ ↦ ⟨a, (ZFSet.mem_sep.mp ha).1, (ZFSet.mem_sep.mp ha).2,
        (ZFSet.mem_singleton.mp hy) ▸ he⟩⟩
  have hSc : IsCountableIn M.carrier S := by
    obtain ⟨f, hfm, hff, hfR⟩ := exists_selector_of_definable hSM hEm hS_def
      fun _ hT' ↦ (ZFSet.mem_sep.mp hT').2
    exact hasInjectionIn_trans hSM hEm omega_mem ⟨f, hfm,
      isInjection_of_apply_inj hff fun T₁ hT₁ T₂ hT₂ heq ↦
        ZFSet.ext fun z ↦ by rw [hfR T₁ hT₁ z, heq, hfR T₂ hT₂ z]⟩ hEc
  refine isCountableIn_of_subset hA (sUnion_mem hSM) (fun z hz ↦ ?_)
    (isCountableIn_sUnion_of_isCountableIn hSM hSc fun T hT' ↦ by
      obtain ⟨-, q, hqE, hTq⟩ := ZFSet.mem_sep.mp hT'
      have hqQ := hEQ hqE; have hqM := hT Q.P_mem hqQ
      rw [heq_prod hTq]
      exact isCountableIn_prod (hfib_m q hqM) (singleton_mem hqM)
        (hP _ (hfib_m q hqM) ⟨ZFSet.sep_subset, fun _ ha₁ _ ha₂ hne ⟨r, hr, h1, h2⟩ ↦
          hanti.2 _ (ZFSet.mem_sep.mp ha₁).2 _ (ZFSet.mem_sep.mp ha₂).2
            (fun h ↦ hne (ZFSet.pair_inj.mp h).1)
            ⟨ZFSet.pair r q, ZFSet.pair_mem_prod.mpr ⟨hr, hqQ⟩,
              b3ProdPoset_le_iff.mpr
                ⟨hr, hqQ, (ZFSet.mem_sep.mp ha₁).1, hqQ, h1, Q.le_refl q hqQ⟩,
              b3ProdPoset_le_iff.mpr
                ⟨hr, hqQ, (ZFSet.mem_sep.mp ha₂).1, hqQ, h2, Q.le_refl q hqQ⟩⟩⟩)
        (isCountableIn_singleton hqM))
  obtain ⟨a, ha, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hz)
  have hqM := hT Q.P_mem hq
  refine ZFSet.mem_sUnion.mpr ⟨ZFSet.prod (ZFSet.sep (fun x ↦ ZFSet.pair x q ∈ A) P.P) {q},
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hA).mpr ⟨prod_mem (hfib_m q hqM) (singleton_mem hqM),
      fun _ hw ↦ let ⟨_, hx, _, hy, he⟩ := ZFSet.mem_prod.mp hw
        he ▸ (ZFSet.mem_singleton.mp hy) ▸ (ZFSet.mem_sep.mp hx).2⟩,
      q, hEsub a ha q hq ⟨a, ha, hz, P.le_refl a ha⟩, fun _ ↦ by
        rw [ZFSet.mem_prod]
        exact ⟨fun ⟨x, hx, _, hy, he⟩ ↦ ⟨x, (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2,
            (ZFSet.mem_singleton.mp hy) ▸ he⟩,
          fun ⟨x, hx, hA', he⟩ ↦ ⟨x, ZFSet.mem_sep.mpr ⟨hx, hA'⟩, q,
            ZFSet.mem_singleton.mpr rfl, he⟩⟩⟩,
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨ha, hz⟩, ZFSet.mem_singleton.mpr rfl⟩⟩

/-- If `P` is ccc and `b3ProdPoset P Q` fails ccc, some `B ∈ P.P` forces `¬ HasCCC` of `Q`. -/
theorem exists_cond_forcing_not_ccc {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (hP : HasCCC M.carrier P) (hnot : ¬ HasCCC M.carrier (b3ProdPoset P Q)) :
    ∃ B ∈ P.P, ∀ G, ∀ hG : IsGeneric P G, B ∈ G →
      ¬ HasCCC (M.extend P hG).carrier (posetLift Q (subset_genericExtension P hG.one_mem)) := by
  have ⟨G, hG, hbad⟩ : ∃ G, ∃ hG : IsGeneric P G,
      ¬ HasCCC (M.extend P hG).carrier (posetLift Q (subset_genericExtension P hG.one_mem)) := by
    by_contra! hall; exact hnot (b3ProdPoset_ccc_of_all_generic hP hall)
  let ρ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then check P.one Q.P else check P.one Q.le
  have hv (i) : ρ i ∈ M.carrier := by
    unfold ρ; split <;> exact check_mem P.one_mem (by first | exact Q.P_mem | exact Q.le_mem)
  have hn (i) : IsName P.P (ρ i) := by unfold ρ; split <;> exact isName_check P.one_mem_P _
  obtain ⟨φ, hφ⟩ := FormulaMeta.u_hasCCCRel.{u}
  have hr {H} (hH : IsGeneric P H) :
      Realize (genericExtension M.carrier P.P H) φ (val H ∘ ρ) ↔
        HasCCC (M.extend P hH).carrier (posetLift Q (subset_genericExtension P hH.one_mem)) := by
    let := transitiveModel_genericExtension hH
    refine (hφ (M.extend P hH).carrier _ fun i ↦ ⟨_, hv i, hn i, rfl⟩).trans ?_
    simp only [ρ, ite_true, Nat.one_ne_zero, ite_false, val_check hH.one_mem]
    exact FormulaMeta.hasCCCRel_iff_hasCCC (posetLift Q (subset_genericExtension P hH.one_mem))
  obtain ⟨B, hBG, hBforce⟩ := (truth_lemma hG (ZFFormula.not φ) hv hn).mp (mt (hr hG).mp hbad)
  exact ⟨B, hG.subset hBG, fun H hH hBH hccc ↦
    ((truth_lemma hH (ZFFormula.not φ) hv hn).mpr ⟨B, hBH, hBforce⟩) ((hr hH).mpr hccc)⟩

/-- Symmetric product-ccc dichotomy. -/
theorem exists_cond_forcing_not_ccc_of_prod {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (hQ : HasCCC M.carrier Q) (hnot : ¬ HasCCC M.carrier (b3ProdPoset P Q)) :
    ∃ B ∈ Q.P, ∀ G, ∀ hG : IsGeneric Q G, B ∈ G →
      ¬ HasCCC (M.extend Q hG).carrier (posetLift P (subset_genericExtension Q hG.one_mem)) :=
  exists_cond_forcing_not_ccc hQ (mt b3ProdPoset_ccc_symm hnot)

end TopologyByExample.Forcing.Boolean.Reading
