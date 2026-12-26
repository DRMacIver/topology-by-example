/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Model
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# The critical point of the embedding

The embedding `j` into the ultrapower fixes every ordinal below `κ` and every element of `V_κ`, and
`j κ` is larger than `λ`. The class of the identity function collapses to the image of `λ` under
`j`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Elementary embeddings preserve `∈`, `=`, `⊆`, pairs, ordinals, and cardinals. -/
theorem ultrapowerEmb_mem_iff {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) :
    ultrapowerEmb M hκM hWκ hlamM hU x ∈ ultrapowerEmb M hκM hWκ hlamM hU y ↔ x ∈ y := by
  let ρ : ℕ → ZFSet.{u} := fun | 0 => x | _ => y
  have hρ : ∀ i, ρ i ∈ M := fun | 0 => hx | _ + 1 => hy
  exact (ultrapowerEmb_elementary hκM hWκ hlamM hU (.mem 0 1) ρ hρ).symm

theorem ultrapowerEmb_inj {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M)
    (heq : ultrapowerEmb M hκM hWκ hlamM hU x = ultrapowerEmb M hκM hWκ hlamM hU y) : x = y := by
  let ρ : ℕ → ZFSet.{u} := fun | 0 => x | _ => y
  have hρ : ∀ i, ρ i ∈ M := fun | 0 => hx | _ + 1 => hy
  exact (ultrapowerEmb_elementary hκM hWκ hlamM hU (.eq 0 1) ρ hρ).mpr heq

theorem ultrapowerEmb_isOrdinal {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    ZFSet.IsOrdinal (ultrapowerEmb M hκM hWκ hlamM hU α) := by
  have h := (ultrapowerEmb_elementary hκM hWκ hlamM hU (isOrdinal 0)
    (fun _ => α) (fun _ => hαM)).mp ((realize_isOrdinal TransitiveModel.trans hαM).mpr hαOrd)
  exact (realize_isOrdinal (isTransitiveClass_ultrapowerCarrier hκM hWκ hlamM hU)
    (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hαM)).mp h

/-- For every ordinal `α ∈ M`, `α ⊆ j_U α` (and hence `α ∈ N_U`). -/
theorem ord_subset_ultrapowerEmb {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    α ⊆ ultrapowerEmb M hκM hWκ hlamM hU α := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro β hβα
    have hβM := TransitiveModel.trans hαM hβα
    have hβOrd := hαOrd.mem hβα
    have hβSub : β ⊆ ultrapowerEmb M hκM hWκ hlamM hU β := ih β hβα hβM hβOrd
    have hjlt : ultrapowerEmb M hκM hWκ hlamM hU β ∈ ultrapowerEmb M hκM hWκ hlamM hU α :=
      (ultrapowerEmb_mem_iff hκM hWκ hlamM hU hβM hαM).mpr hβα
    have hjαOrd := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hαM hαOrd
    have hjβOrd := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hβM hβOrd
    rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hjβOrd with hlt | heq | hgt
    · exact hjαOrd.isTransitive.mem_trans hlt hjlt
    · exact heq ▸ hjlt
    · exact (ZFSet.mem_irrefl _ (hβSub hgt)).elim

theorem ord_mem_ultrapowerCarrier {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {α : ZFSet.{u}} (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) :
    α ∈ ultrapowerCarrier M hκM hWκ hlamM hU := by
  have hjαOrd := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hαM hαOrd
  have hsub := ord_subset_ultrapowerEmb hκM hWκ hlamM hU hαM hαOrd
  rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hjαOrd with hlt | heq | hgt
  · exact isTransitiveClass_ultrapowerCarrier hκM hWκ hlamM hU
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hαM) hlt
  · exact heq ▸ ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hαM
  · exact (ZFSet.mem_irrefl _ (hsub hgt)).elim

/-- **`j_U α = α` for every `α ∈ κ`**. -/
theorem j_U_eq_self_of_lt_kappa {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hlamM : lam ∈ M) (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {α : ZFSet.{u}} (hακ : α ∈ κ) :
    ultrapowerEmb M hκM hWκ hlamM hU α = α := by
  induction α using ZFSet.inductionOn with
  | h α ih =>
    have hαM := TransitiveModel.trans hκM hακ
    have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
    ext w
    constructor
    · intro hw
      rw [ultrapowerEmb_eq hκM hWκ hlamM hU hαM, mem_ultCollapse] at hw
      obtain ⟨z, hz, rfl⟩ := hw
      induction z using Quotient.inductionOn with
      | _ g =>
        have hAU : ultMemSet M κ lam g.val (constUltFun hκM hlamM hαM).val ∈ U := hz
        -- Partition `A = { x ∈ P | apply g x ∈ α }` into `α`-many fibers `F(β) = { x | g(x) = β }`.
        let P := pKappaLambdaIn M κ lam
        let Q := TransitiveModel.powersetIn M P
        have hQM := TransitiveModel.powersetIn_mem hPM
        let F := ZFSet.sep (fun p => ∃ β ∈ α, ∃ B ∈ Q, p = ZFSet.pair β B ∧
            ∀ x ∈ P, x ∈ B ↔ apply g.val x = β) (ZFSet.prod α Q)
        have hFM : F ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              -- `0=p, 1=α, 2=Q, 3=P, 4=g`
              ∃ β ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair β B ∧
                ∀ x ∈ ρ 3, x ∈ B ↔ ZFSet.pair x β ∈ ρ 4) :=
            PureDelta0.bex 1 (PureDelta0.bex 3
              ((PureDelta0.isPair 1 0 2).and
                (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff (PureDelta0.pair_mem 0 2 7)))))
          have hD1 := hRaw.toDefinable1 (M := M) [α, Q, P, g.val] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl
            · exact hαM
            · exact hQM
            · exact hPM
            · exact g.property.1)
          refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
            (TransitiveModel.prod_mem hαM hQM)
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]
          refine exists_congr fun β => and_congr_right fun _ =>
            exists_congr fun B => and_congr_right fun _ => and_congr_right fun _ =>
            forall_congr' fun x => imp_congr_right fun hxP => iff_congr Iff.rfl ?_
          exact ⟨fun hp => apply_eq_of_mem g.property.2.1 hp,
            fun happ => happ ▸ pair_apply_mem g.property.2.1 (by rw [g.property.2.2]; exact hxP)⟩
        have hFFunc : ZFSet.IsFunc α Q F := by
          refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
          have hβM := TransitiveModel.trans hαM hβ
          let B := ultEqSet M κ lam g.val (constUltFun hκM hlamM hβM).val
          have hBM : B ∈ M := ultEqSet_mem hκM hlamM g.property.1 g.property.2.1 g.property.2.2
            (constUltFun hκM hlamM hβM).property.1 (constUltFun hκM hlamM hβM).property.2.1
            (constUltFun hκM hlamM hβM).property.2.2
          have hBQ : B ∈ Q := (TransitiveModel.mem_powersetIn hPM).mpr ⟨hBM, ZFSet.sep_subset⟩
          refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hBQ⟩,
            β, hβ, B, hBQ, rfl, fun x hxP => by
              change x ∈ ultEqSet M κ lam g.val (constUltFun hκM hlamM hβM).val ↔ _
              rw [ultEqSet, constUltFun, ZFSet.mem_sep, and_iff_right hxP,
                apply_mkConstFunc hxP]⟩, fun B' hB' => ?_⟩
          obtain ⟨_, _, _, B'', hB''Q, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          have hBsub := ((TransitiveModel.mem_powersetIn hPM).mp hB''Q).2
          ext x; simp only [B, ultEqSet, constUltFun, ZFSet.mem_sep]
          exact ⟨fun hx => ⟨hBsub hx, by
              rw [apply_mkConstFunc (hBsub hx)]; exact (hiff x (hBsub hx)).mp hx⟩,
            fun ⟨hxP, happ⟩ => (hiff x hxP).mpr (by rwa [apply_mkConstFunc hxP] at happ)⟩
        have hCovEq : ZFSet.sep (fun x => ∃ β ∈ α, x ∈ apply F β) P =
            ultMemSet M κ lam g.val (constUltFun hκM hlamM hαM).val := by
          ext x; simp only [ultMemSet, constUltFun, ZFSet.mem_sep]
          refine and_congr_right fun hxP => ?_
          rw [apply_mkConstFunc hxP]
          constructor
          · rintro ⟨β, hβα, hxF⟩
            have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
              ((dom_eq_of_isFunc hFFunc).symm ▸ hβα)
            obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            rw [(hiff x hxP).mp hxF]; exact hβα
          · intro hgx
            refine ⟨apply g.val x, hgx, ?_⟩
            have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
              ((dom_eq_of_isFunc hFFunc).symm ▸ hgx)
            obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            exact (hiff x hxP).mpr rfl
        obtain ⟨β, hβα, hBU⟩ :=
          hU.exists_mem_of_sUnion_mem hκM hlamM hακ hFM hFFunc (hCovEq.symm ▸ hAU)
        have hβM := TransitiveModel.trans hαM hβα
        have hBEq : apply F β = ultEqSet M κ lam g.val (constUltFun hκM hlamM hβM).val := by
          have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
            ((dom_eq_of_isFunc hFFunc).symm ▸ hβα)
          obtain ⟨_, _, _, B'', hB''Q, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          have hBsub := ((TransitiveModel.mem_powersetIn hPM).mp hB''Q).2
          ext x; simp only [ultEqSet, constUltFun, ZFSet.mem_sep]
          exact ⟨fun hx => ⟨hBsub hx, by
              rw [apply_mkConstFunc (hBsub hx)]; exact (hiff x (hBsub hx)).mp hx⟩,
            fun ⟨hxP, happ⟩ => (hiff x hxP).mpr (by rwa [apply_mkConstFunc hxP] at happ)⟩
        have hQuotEq : Quotient.mk (ultSetoid M hκM hlamM hU) g =
            Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hβM) :=
          Quotient.sound (by change ultEqSet M κ lam g.val _ ∈ U; rwa [← hBEq])
        rw [hQuotEq, ← ultrapowerEmb_eq hκM hWκ hlamM hU hβM,
          ih β hβα (hκOrd.isTransitive.mem_trans hβα hακ)]
        exact hβα
    · intro hwα
      have hwκ := hκOrd.isTransitive.mem_trans hwα hακ
      have hwM := TransitiveModel.trans hκM hwκ
      rw [← ih w hwα hwκ]
      exact (ultrapowerEmb_mem_iff hκM hWκ hlamM hU hwM hαM).mpr hwα

/-- If every `V_α^M` (`α ∈ κ`) has size `< κ`, then `j_U x = x` for every `x ∈ V_κ^M`. -/
theorem j_U_eq_self_of_mem_vStageIn {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκOrd : ZFSet.IsOrdinal κ)
    (hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M (vStageIn M α) γ)
    (hlamM : lam ∈ M) (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U)
    {x : ZFSet.{u}} (hxV : x ∈ vStageIn M κ) :
    ultrapowerEmb M hκM hWκ hlamM hU x = x := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    obtain ⟨hxM, hxrk⟩ := (mem_vStageIn_iff hκM hκOrd).mp hxV
    have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
    ext w
    constructor
    · intro hw
      rw [ultrapowerEmb_eq hκM hWκ hlamM hU hxM, mem_ultCollapse] at hw
      obtain ⟨z, hz, rfl⟩ := hw
      induction z using Quotient.inductionOn with
      | _ g =>
        have hAU : ultMemSet M κ lam g.val (constUltFun hκM hlamM hxM).val ∈ U := hz
        rcases ZFSet.eq_empty_or_nonempty x with rfl | ⟨y₀, hy₀⟩
        · exfalso
          have hEmpty : ultMemSet M κ lam g.val (constUltFun hκM hlamM hxM).val = ∅ := by
            ext t; simp only [ultMemSet, constUltFun, ZFSet.mem_sep, ZFSet.notMem_empty,
              iff_false, not_and]
            intro htP hmem; rw [apply_mkConstFunc htP] at hmem; exact ZFSet.notMem_empty _ hmem
          exact hU.empty_notMem (hEmpty ▸ hAU)
        · -- `x ⊆ V_{x.rank}^M` and `x.rank.toZFSet ∈ κ`, so `x` is the image of some `γ ∈ κ`!
          let α := x.rank.toZFSet
          have hακ : α ∈ κ := by
            rw [← hκOrd.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hxrk, rfl⟩
          have hαM := TransitiveModel.trans hκM hακ
          have hxSubVα : x ⊆ vStageIn M α := fun y hyx =>
            (mem_vStageIn_iff hαM (hκOrd.mem hακ)).mpr
              ⟨TransitiveModel.trans hxM hyx, by
                rw [Ordinal.rank_toZFSet]; exact ZFSet.rank_lt_of_mem hyx⟩
          obtain ⟨γ, hγκ, hVαγ⟩ := hSmallV α hακ
          have hγM := TransitiveModel.trans hκM hγκ
          have hxγ : HasInjectionIn M x γ :=
            hasInjectionIn_trans hxM (vStageIn_mem hαM) hγM
              (hasInjectionIn_of_subset hxM hxSubVα) hVαγ
          obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hxM hγM hy₀ hxγ
          let P := pKappaLambdaIn M κ lam
          let Q := TransitiveModel.powersetIn M P
          have hQM := TransitiveModel.powersetIn_mem hPM
          let F := ZFSet.sep (fun p => ∃ ξ ∈ γ, ∃ B ∈ Q, p = ZFSet.pair ξ B ∧
              ∀ t ∈ P, t ∈ B ↔ apply g.val t = apply e ξ) (ZFSet.prod γ Q)
          have hFM : F ∈ M := by
            have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
                -- `0=p, 1=γ, 2=Q, 3=P, 4=g, 5=e`
                ∃ ξ ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair ξ B ∧
                  ∀ t ∈ ρ 3, t ∈ B ↔ ∃ y ∈ ran (ρ 5),
                    ZFSet.pair ξ y ∈ ρ 5 ∧ ZFSet.pair t y ∈ ρ 4) :=
              PureDelta0.bex 1 (PureDelta0.bex 3
                ((PureDelta0.isPair 1 0 2).and
                  (PureDelta0.ball 5
                    ((PureDelta0.mem 0 1).iff
                      (PureDelta0.bex_ran 8
                        ((PureDelta0.pair_mem 3 0 9).and (PureDelta0.pair_mem 1 0 8)))))))
            have hD1 := hRaw.toDefinable1 (M := M) [γ, Q, P, g.val, e] (fun z hz => by
              simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl | rfl | rfl
              · exact hγM
              · exact hQM
              · exact hPM
              · exact g.property.1
              · exact heM)
            refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
              (TransitiveModel.prod_mem hγM hQM)
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ]
            refine exists_congr fun ξ => and_congr_right fun hξ =>
              exists_congr fun B => and_congr_right fun _ => and_congr_right fun _ =>
              forall_congr' fun t => imp_congr_right fun htP => iff_congr Iff.rfl ?_
            have heFn := isFunction_of_isFunc heFunc
            have heDom := dom_eq_of_isFunc heFunc
            constructor
            · rintro ⟨y, _, hξy, hty⟩
              rw [apply_eq_of_mem g.property.2.1 hty, apply_eq_of_mem heFn hξy]
            · intro happ
              have hp := pair_apply_mem heFn (heDom.symm ▸ hξ)
              exact ⟨apply e ξ, mem_ran.mpr ⟨ξ, hp⟩, hp,
                happ ▸ pair_apply_mem g.property.2.1 (by rw [g.property.2.2]; exact htP)⟩
          have hFFunc : ZFSet.IsFunc γ Q F := by
            refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
            have hyM := TransitiveModel.trans hxM (apply_mem_codomain heFunc hξ)
            let B := ultEqSet M κ lam g.val (constUltFun hκM hlamM hyM).val
            have hBM := ultEqSet_mem hκM hlamM g.property.1 g.property.2.1 g.property.2.2
              (constUltFun hκM hlamM hyM).property.1 (constUltFun hκM hlamM hyM).property.2.1
              (constUltFun hκM hlamM hyM).property.2.2
            have hBQ : B ∈ Q := (TransitiveModel.mem_powersetIn hPM).mpr ⟨hBM, ZFSet.sep_subset⟩
            refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hBQ⟩,
              ξ, hξ, B, hBQ, rfl, fun t htP => by
                change t ∈ ultEqSet M κ lam g.val (constUltFun hκM hlamM hyM).val ↔ _
                rw [ultEqSet, constUltFun, ZFSet.mem_sep, and_iff_right htP,
                  apply_mkConstFunc htP]⟩, fun B' hB' => ?_⟩
            obtain ⟨_, _, _, B'', hB''Q, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            have hBsub := ((TransitiveModel.mem_powersetIn hPM).mp hB''Q).2
            ext t; simp only [B, ultEqSet, constUltFun, ZFSet.mem_sep]
            exact ⟨fun ht => ⟨hBsub ht, by
                rw [apply_mkConstFunc (hBsub ht)]; exact (hiff t (hBsub ht)).mp ht⟩,
              fun ⟨htP, happ⟩ => (hiff t htP).mpr (by rwa [apply_mkConstFunc htP] at happ)⟩
          have hCovEq : ZFSet.sep (fun t => ∃ ξ ∈ γ, t ∈ apply F ξ) P =
              ultMemSet M κ lam g.val (constUltFun hκM hlamM hxM).val := by
            ext t; simp only [ultMemSet, constUltFun, ZFSet.mem_sep]
            refine and_congr_right fun htP => ?_
            rw [apply_mkConstFunc htP]
            constructor
            · rintro ⟨ξ, hξγ, htF⟩
              have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
                ((dom_eq_of_isFunc hFFunc).symm ▸ hξγ)
              obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              rw [(hiff t htP).mp htF]; exact apply_mem_codomain heFunc hξγ
            · intro hgx
              obtain ⟨ξ, hξγ, hξy⟩ := heSurj (apply g.val t) hgx
              refine ⟨ξ, hξγ, ?_⟩
              have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
                ((dom_eq_of_isFunc hFFunc).symm ▸ hξγ)
              obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              exact (hiff t htP).mpr (apply_eq_of_mem (isFunction_of_isFunc heFunc) hξy).symm
          obtain ⟨ξ, hξγ, hBU⟩ :=
            hU.exists_mem_of_sUnion_mem hκM hlamM hγκ hFM hFFunc (hCovEq.symm ▸ hAU)
          let y := apply e ξ
          have hyx : y ∈ x := apply_mem_codomain heFunc hξγ
          have hyM := TransitiveModel.trans hxM hyx
          have hBEq : apply F ξ = ultEqSet M κ lam g.val (constUltFun hκM hlamM hyM).val := by
            have hpf := pair_apply_mem (isFunction_of_isFunc hFFunc)
              ((dom_eq_of_isFunc hFFunc).symm ▸ hξγ)
            obtain ⟨_, _, _, B'', hB''Q, hp, hiff⟩ := ZFSet.mem_sep.mp hpf
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            have hBsub := ((TransitiveModel.mem_powersetIn hPM).mp hB''Q).2
            ext t; simp only [ultEqSet, constUltFun, ZFSet.mem_sep]
            exact ⟨fun ht => ⟨hBsub ht, by
                rw [apply_mkConstFunc (hBsub ht)]; exact (hiff t (hBsub ht)).mp ht⟩,
              fun ⟨htP, happ⟩ => (hiff t htP).mpr (by rwa [apply_mkConstFunc htP] at happ)⟩
          have hQuotEq : Quotient.mk (ultSetoid M hκM hlamM hU) g =
              Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hyM) :=
            Quotient.sound (by change ultEqSet M κ lam g.val _ ∈ U; rwa [← hBEq])
          rw [hQuotEq, ← ultrapowerEmb_eq hκM hWκ hlamM hU hyM,
            ih y hyx ((mem_vStageIn_iff hκM hκOrd).mpr
              ⟨hyM, (ZFSet.rank_lt_of_mem hyx).trans hxrk⟩)]
          exact hyx
    · intro hwx
      have hwM := TransitiveModel.trans hxM hwx
      have hwV : w ∈ vStageIn M κ :=
        (mem_vStageIn_iff hκM hκOrd).mpr ⟨hwM, (ZFSet.rank_lt_of_mem hwx).trans hxrk⟩
      rw [← ih w hwx hwV]
      exact (ultrapowerEmb_mem_iff hκM hWκ hlamM hU hwM hxM).mpr hwx

/-- Identity element `x ↦ x` in `UltFun M κ lam`. -/
def idUltFun {κ lam : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M) : UltFun M κ lam :=
  ⟨idFunc (pKappaLambdaIn M κ lam), idFunc_mem (pKappaLambdaIn_mem hκM hlamM),
   isFunction_of_isFunc (isBijection_idFunc _).1.1, dom_eq_of_isFunc (isBijection_idFunc _).1.1⟩

theorem apply_idUltFun {κ lam x : ZFSet.{u}} (hκM : κ ∈ M) (hlamM : lam ∈ M)
    (hx : x ∈ pKappaLambdaIn M κ lam) :
    apply (idUltFun (M := M) hκM hlamM).val x = x :=
  apply_eq_of_mem (idUltFun (M := M) hκM hlamM).property.2.1 (pair_mem_idFunc.mpr ⟨hx, rfl⟩)

/-- The collapse of `[id]_U` is `j_U '' λ`: `w ∈ ultCollapse ⟦id⟧ ↔ ∃ α ∈ λ, w = j_U α`. -/
theorem mem_ultCollapse_idUltFun {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hlamM : lam ∈ M)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) {w : ZFSet.{u}} :
    w ∈ ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (idUltFun hκM hlamM)) ↔
      ∃ α ∈ lam, w = ultrapowerEmb M hκM hWκ hlamM hU α := by
  rw [mem_ultCollapse]
  constructor
  · rintro ⟨z, hz, rfl⟩
    induction z using Quotient.inductionOn with
    | _ g =>
      have hAU : ultMemSet M κ lam g.val (idUltFun hκM hlamM).val ∈ U := hz
      let A := ultMemSet M κ lam g.val (idUltFun hκM hlamM).val
      have hAM := (hU.mem_subset_pKappaLambda hκM hlamM hAU).1
      let g' := restrict g.val A
      have hg'M : g' ∈ M := restrict_mem g.property.1 hAM
      have hg'Func : ZFSet.IsFunc A lam g' := by
        refine ⟨fun p hp => ?_, fun x hxA => ?_⟩
        · obtain ⟨hpg, x, hxA, y, rfl⟩ := mem_restrict.mp hp
          have hxP : x ∈ pKappaLambdaIn M κ lam := (ZFSet.mem_sep.mp hxA).1
          have hyx : y ∈ x := by
            have h1 := (ZFSet.mem_sep.mp hxA).2
            rw [apply_idUltFun hκM hlamM hxP, apply_eq_of_mem g.property.2.1 hpg] at h1
            exact h1
          exact ZFSet.pair_mem_prod.mpr ⟨hxA, ((mem_pKappaLambdaIn hlamM).mp hxP).2.1 hyx⟩
        · have hxP : x ∈ pKappaLambdaIn M κ lam := (ZFSet.mem_sep.mp hxA).1
          refine ⟨apply g.val x, pair_mem_restrict.mpr
            ⟨pair_apply_mem g.property.2.1 (by rw [g.property.2.2]; exact hxP), hxA⟩,
            fun y hy => (apply_eq_of_mem g.property.2.1 (pair_mem_restrict.mp hy).1).symm⟩
      have hreg : ∀ x ∈ A, apply g' x ∈ x := fun x hxA => by
        have hxP : x ∈ pKappaLambdaIn M κ lam := (ZFSet.mem_sep.mp hxA).1
        rw [apply_restrict g.property.2.1 (by rw [g.property.2.2]; exact hxP) hxA]
        have h1 := (ZFSet.mem_sep.mp hxA).2
        rwa [apply_idUltFun hκM hlamM hxP] at h1
      obtain ⟨α, hαlam, hCU⟩ := hU.normal A hAU g' hg'M hg'Func hreg
      have hαM := TransitiveModel.trans hlamM hαlam
      have hEqU : ultEqSet M κ lam g.val (constUltFun hκM hlamM hαM).val ∈ U := by
        refine hU.mem_of_superset hκM hlamM hCU
          (ultEqSet_mem hκM hlamM g.property.1 g.property.2.1 g.property.2.2
            (constUltFun hκM hlamM hαM).property.1 (constUltFun hκM hlamM hαM).property.2.1
            (constUltFun hκM hlamM hαM).property.2.2) ZFSet.sep_subset fun x hxC => ?_
        obtain ⟨hxA, happ⟩ := ZFSet.mem_sep.mp hxC
        have hxP : x ∈ pKappaLambdaIn M κ lam := (ZFSet.mem_sep.mp hxA).1
        refine ZFSet.mem_sep.mpr ⟨hxP, ?_⟩
        rw [constUltFun, apply_mkConstFunc hxP, ← happ,
          apply_restrict g.property.2.1 (by rw [g.property.2.2]; exact hxP) hxA]
      have hQEq : Quotient.mk (ultSetoid M hκM hlamM hU) g =
          Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hαM) :=
        Quotient.sound hEqU
      exact ⟨α, hαlam, by rw [hQEq, ultrapowerEmb_eq hκM hWκ hlamM hU hαM]⟩
  · rintro ⟨α, hαlam, rfl⟩
    have hαM := TransitiveModel.trans hlamM hαlam
    refine ⟨Quotient.mk (ultSetoid M hκM hlamM hU) (constUltFun hκM hlamM hαM), ?_,
      (ultrapowerEmb_eq hκM hWκ hlamM hU hαM).symm⟩
    have hEq : ultMemSet M κ lam (constUltFun hκM hlamM hαM).val (idUltFun hκM hlamM).val =
        ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M κ lam) := by
      ext x; simp only [ultMemSet, constUltFun, ZFSet.mem_sep]
      refine and_congr_right fun hxP => ?_
      rw [apply_mkConstFunc hxP, apply_idUltFun hκM hlamM hxP]
    change ultMemSet M κ lam (constUltFun hκM hlamM hαM).val (idUltFun hκM hlamM).val ∈ U
    rw [hEq]
    exact hU.fine α hαlam

private theorem isBijection_invFunc {A B f : ZFSet.{u}} (hf : IsBijection A B f) :
    IsBijection B A (invFunc A B f) ∧
    (∀ a ∈ A, apply (invFunc A B f) (apply f a) = a) := by
  have hfFn := isFunction_of_isFunc hf.1.1
  have hfDom := dom_eq_of_isFunc hf.1.1
  have hInvFunc : ZFSet.IsFunc B A (invFunc A B f) := by
    refine ⟨ZFSet.sep_subset, fun b hb => ?_⟩
    obtain ⟨a, haA, hab⟩ := hf.2.2 b hb
    refine ⟨a, pair_mem_invFunc.mpr ⟨haA, hb, hab⟩, fun a' ha' => ?_⟩
    obtain ⟨ha'A, _, ha'b⟩ := pair_mem_invFunc.mp ha'
    exact hf.1.2 a' ha'A a haA b hb ha'b hab
  refine ⟨⟨⟨hInvFunc, fun b₁ _ b₂ _ a _ h1 h2 =>
      hfFn.2 a b₁ b₂ (pair_mem_invFunc.mp h1).2.2 (pair_mem_invFunc.mp h2).2.2⟩,
    hInvFunc, fun a haA => ⟨apply f a, apply_mem_codomain hf.1.1 haA,
      pair_mem_invFunc.mpr ⟨haA, apply_mem_codomain hf.1.1 haA,
        pair_apply_mem hfFn (hfDom.symm ▸ haA)⟩⟩⟩, fun a haA => ?_⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hInvFunc)
    (pair_mem_invFunc.mpr ⟨haA, apply_mem_codomain hf.1.1 haA,
      pair_apply_mem hfFn (hfDom.symm ▸ haA)⟩)

/-- **`ordCollapse (ultCollapse ⟦id⟧)` sends `j_U α` to `α` for all `α ∈ λ`**, so `ordType S = λ`,
the graph `{(α, j_U α) | α ∈ λ}` belongs to `N_U`, and **`λ ∈ j_U κ`**! -/
theorem ultrapower_idCollapse_and_j_kappa_gt_lambda {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    let N := ultrapowerCarrier M hκM hWκ hlamM hU
    let j := ultrapowerEmb M hκM hWκ hlamM hU
    let S := ultCollapse hκM hWκ hlamM hU
      (Quotient.mk (ultSetoid M hκM hlamM hU) (idUltFun hκM hlamM))
    (∀ α ∈ lam, ordCollapse S (j α) = α) ∧
    ordType S = lam ∧
    (∃ e ∈ N, IsBijection lam S e ∧ ∀ α ∈ lam, apply e α = j α) ∧
    lam ∈ j κ := by
  intro N j S
  let _ : TransitiveModel N := transitiveModel_ultrapowerCarrier hκM hWκ hlamM hU
  have hSN : S ∈ N := ⟨_, rfl⟩
  have hSOrd : ∀ w ∈ S, ZFSet.IsOrdinal w := fun w hw => by
    obtain ⟨α, hα, rfl⟩ := (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mp hw
    exact ultrapowerEmb_isOrdinal hκM hWκ hlamM hU (TransitiveModel.trans hlamM hα) (hlamOrd.mem hα)
  have hCol : ∀ α ∈ lam, ordCollapse S (j α) = α := by
    intro α hα
    induction α using ZFSet.inductionOn with
    | h α ih =>
      have hαM := TransitiveModel.trans hlamM hα
      ext z
      rw [mem_ordCollapse]
      constructor
      · rintro ⟨y, hyj, hyS, rfl⟩
        obtain ⟨β, hβlam, rfl⟩ := (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mp hyS
        have hβα : β ∈ α :=
          (ultrapowerEmb_mem_iff hκM hWκ hlamM hU (TransitiveModel.trans hlamM hβlam) hαM).mp hyj
        rw [ih β hβα hβlam]
        exact hβα
      · intro hzα
        have hzlam := hlamOrd.isTransitive.mem_trans hzα hα
        have hzM := TransitiveModel.trans hlamM hzlam
        refine ⟨j z, (ultrapowerEmb_mem_iff hκM hWκ hlamM hU hzM hαM).mpr hzα,
          (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mpr ⟨z, hzlam, rfl⟩, ih z hzα hzlam⟩
  have hOTEq : ordType S = lam := by
    ext α; rw [mem_ordType]
    constructor
    · rintro ⟨w, hwS, rfl⟩
      obtain ⟨β, hβlam, rfl⟩ := (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mp hwS
      rwa [hCol β hβlam]
    · intro hα
      exact ⟨j α, (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mpr ⟨α, hα, rfl⟩, hCol α hα⟩
  obtain ⟨hOTN, c, hcN, hcBij, hcApp⟩ := ordCollapse_graph_mem (M := N) hSN hSOrd
  rw [hOTEq] at hOTN hcBij
  let e := invFunc S lam c
  have heN : e ∈ N := invFunc_mem (M := N) hSN hOTN hcN
  obtain ⟨heBij, heInv⟩ := isBijection_invFunc hcBij
  have heApp : ∀ α ∈ lam, apply e α = j α := fun α hα => by
    have hjaS : j α ∈ S := (mem_ultCollapse_idUltFun hκM hWκ hlamM hU).mpr ⟨α, hα, rfl⟩
    have h1 := heInv (j α) hjaS
    rwa [hcApp (j α) hjaS, hCol α hα] at h1
  -- Finally prove `lam ∈ j κ`!
  -- By Łoś on `idUltFun` and `constUltFun κ`, `∃ γ ∈ j κ, HasInjectionIn N S γ`.
  have hSInjN : ∃ γ ∈ j κ, HasInjectionIn N S γ := by
    let φ : ZFFormula := bex 1 (hasInjectionF 1 0)
    let ρ : ℕ → UltFun M κ lam := fun | 0 => idUltFun hκM hlamM | _ => constUltFun hκM hlamM hκM
    have hAll : ZFSet.sep (fun x => Realize M φ (fun i => apply (ρ i).val x))
        (pKappaLambdaIn M κ lam) = pKappaLambdaIn M κ lam := by
      ext x; rw [ZFSet.mem_sep, and_iff_left_iff_imp]
      intro hxP
      have hMT := TransitiveModel.trans (M := M)
      rw [realize_bex_of_transitive hMT (by simp only [constUltFun, apply_mkConstFunc hxP, hκM, ρ])]
      simp only [ρ, constUltFun, apply_mkConstFunc hxP]
      obtain ⟨hxM, _, γ, hγκ, hxγ⟩ := (mem_pKappaLambdaIn hlamM).mp hxP
      refine ⟨γ, hγκ, ?_⟩
      rw [realize_hasInjectionF hMT
        (by simpa only [envCons_succ, apply_idUltFun hκM hlamM hxP] using hxM) (hMT hκM hγκ)]
      simpa only [envCons_succ, apply_idUltFun hκM hlamM hxP, envCons_zero] using hxγ
    have hN := (realize_ultrapowerCarrier_iff_los hκM hWκ hlamM hU φ ρ).mpr
      (by rw [hAll]; exact hU.top_mem)
    have hNT := TransitiveModel.trans (M := N)
    rw [realize_bex_of_transitive hNT (by
      simpa [ρ, ultrapowerEmb_eq hκM hWκ hlamM hU hκM] using
        ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM)] at hN
    obtain ⟨γ, hγjκ, hInj⟩ := hN
    have hγjκ' : γ ∈ j κ := by simpa [ρ, j, ultrapowerEmb_eq hκM hWκ hlamM hU hκM] using hγjκ
    rw [realize_hasInjectionF hNT (by simpa [ρ, S] using hSN)
      (hNT (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM) hγjκ')] at hInj
    exact ⟨γ, hγjκ', hInj⟩
  obtain ⟨γ, hγjκ, hSγ⟩ := hSInjN
  have hjκN : j κ ∈ N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hγN : γ ∈ N := TransitiveModel.trans hjκN hγjκ
  have hlamγ : HasInjectionIn N lam γ :=
    hasInjectionIn_trans (M := N) hOTN hSN hγN ⟨e, heN, heBij.1⟩ hSγ
  have hjκCard : IsCardinalIn N (j κ) := by
    have hMCard : Realize M (.and (isOrdinal 0) (ball 0 (.not (hasInjectionF 1 0))))
        (fun _ => κ) := by
      rw [realize_and, realize_isOrdinal TransitiveModel.trans hκM,
        realize_ball_of_transitive TransitiveModel.trans hκM]
      refine ⟨hκCard.1, fun α hα => ?_⟩
      rw [realize_not, realize_hasInjectionF TransitiveModel.trans (by simpa using hκM)
        (TransitiveModel.trans hκM hα)]
      exact hκCard.2 α hα
    have hNCard := (ultrapowerEmb_elementary hκM hWκ hlamM hU _ _ (fun _ => hκM)).mp hMCard
    rw [realize_and, realize_isOrdinal TransitiveModel.trans hjκN,
      realize_ball_of_transitive TransitiveModel.trans hjκN] at hNCard
    refine ⟨hNCard.1, fun α hα => ?_⟩
    have h := hNCard.2 α hα
    rw [realize_not, realize_hasInjectionF TransitiveModel.trans (by simpa using hjκN)
      (TransitiveModel.trans hjκN hα)] at h
    exact h
  have hlamLt : lam ∈ j κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hlamOrd hjκCard.1 with hlt | heq | hgt
    · exact hlt
    · exact (hjκCard.2 γ hγjκ (heq ▸ hlamγ)).elim
    · exact (hjκCard.2 γ hγjκ (hasInjectionIn_trans (M := N) hjκN hOTN hγN
        (hasInjectionIn_of_subset (M := N) hjκN (hlamOrd.isTransitive _ hgt)) hlamγ)).elim
  exact ⟨hCol, hOTEq, ⟨e, heN, heBij, heApp⟩, hlamLt⟩

theorem j_U_kappa_gt_lambda {κ lam U : ZFSet.{u}}
    (hκM : κ ∈ M) (hWκ : ZFSet.omega.{u} ∈ κ) (hκCard : IsCardinalIn M κ)
    (hlamM : lam ∈ M) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M κ lam U) :
    lam ∈ ultrapowerEmb M hκM hWκ hlamM hU κ :=
  (ultrapower_idCollapse_and_j_kappa_gt_lambda hκM hWκ hκCard hlamM hlamOrd hU).2.2.2

end TopologyByExample.Forcing
