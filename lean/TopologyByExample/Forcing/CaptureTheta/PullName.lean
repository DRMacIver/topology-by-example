/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ExtraModel

/-!
# Pulling names back along a forcing projection

Given a forcing projection `hπ : HasProjection P₀ P g₀` in `M.carrier`, we
define the exact analogue of `Layer016.mapName` pulling any `P₀`-name `τ`
back to a `P`-name `pullName P P₀ g₀ τ`:

`(pullName P P₀ g₀ τ)` equals
`{ (pullName P P₀ g₀ σ, p) | p ∈ P.P, ∃ q ∈ P₀.P, (σ, q) ∈ τ ∧ apply g₀ p ≤ q }`.

We prove:
1. `mem_pullName`: exact membership characterization.
2. `isName_pullName`: preserves `IsName`.
3. `val_pullName`: `val G (pullName P P₀ g₀ τ) = val (projImage P₀ g₀ G) τ`.
4. `pullName_mem`: `τ ∈ M.carrier → pullName P P₀ g₀ τ ∈ M.carrier`.
5. `projImage_ext_sub`: `(M.extend P₀ (projImage_generic hπ hG)).carrier ⊆ (M.extend P hG).carrier`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {P P₀ : ForcingPoset M.carrier} {g₀ : ZFSet.{u}}

/-- Extract the first coordinate of a Kuratowski pair (total helper). -/
def pairFst (z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun a ↦ ∃ b ∈ ZFSet.sUnion z, z = ZFSet.pair a b) (ZFSet.sUnion z))

/-- Extract the second coordinate of a Kuratowski pair (total helper). -/
def pairSnd (z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun b ↦ ∃ a ∈ ZFSet.sUnion z, z = ZFSet.pair a b) (ZFSet.sUnion z))

/-- `pairFst (ZFSet.pair a b) = a`. -/
theorem pairFst_pair (a b : ZFSet.{u}) : pairFst (ZFSet.pair a b) = a := by
  have ha : a ∈ ZFSet.sUnion (ZFSet.pair a b) :=
    ZFSet.mem_sUnion.mpr ⟨{a}, by unfold ZFSet.pair; exact ZFSet.mem_insert _ _,
      ZFSet.mem_singleton.mpr rfl⟩
  have hb : b ∈ ZFSet.sUnion (ZFSet.pair a b) :=
    ZFSet.mem_sUnion.mpr ⟨{a, b},
      by unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩
  have hsep : ZFSet.sep (fun x ↦ ∃ y ∈ ZFSet.sUnion (ZFSet.pair a b),
      ZFSet.pair a b = ZFSet.pair x y) (ZFSet.sUnion (ZFSet.pair a b)) = {a} := by
    ext x; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, _, _, he⟩ ↦ (ZFSet.pair_inj.mp he).1.symm,
      fun h ↦ by subst h; exact ⟨ha, b, hb, rfl⟩⟩
  rw [pairFst, hsep, ZFSet.sUnion_singleton]

/-- `pairSnd (ZFSet.pair a b) = b`. -/
theorem pairSnd_pair (a b : ZFSet.{u}) : pairSnd (ZFSet.pair a b) = b := by
  have ha : a ∈ ZFSet.sUnion (ZFSet.pair a b) :=
    ZFSet.mem_sUnion.mpr ⟨{a}, by unfold ZFSet.pair; exact ZFSet.mem_insert _ _,
      ZFSet.mem_singleton.mpr rfl⟩
  have hb : b ∈ ZFSet.sUnion (ZFSet.pair a b) :=
    ZFSet.mem_sUnion.mpr ⟨{a, b},
      by unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩
  have hsep : ZFSet.sep (fun y ↦ ∃ x ∈ ZFSet.sUnion (ZFSet.pair a b),
      ZFSet.pair a b = ZFSet.pair x y) (ZFSet.sUnion (ZFSet.pair a b)) = {b} := by
    ext y; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, _, _, he⟩ ↦ (ZFSet.pair_inj.mp he).2.symm,
      fun h ↦ by subst h; exact ⟨hb, a, ha, rfl⟩⟩
  rw [pairSnd, hsep, ZFSet.sUnion_singleton]

/-- Pull a `P₀`-name `τ` back to a `P`-name along the forcing projection `g₀ : P → P₀`. -/
def pullName (P P₀ : ForcingPoset M.carrier) (g₀ τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun z : ZFSet.sep
      (fun w ↦ ∃ σ ∈ dom τ, ∃ p ∈ P.P, ∃ q ∈ P₀.P,
        ZFSet.pair σ q ∈ τ ∧ P₀.Le (apply g₀ p) q ∧ w = ZFSet.pair σ p)
      (ZFSet.prod (dom τ) P.P) ↦
    ZFSet.pair (pullName P P₀ g₀ (pairFst z.val)) (pairSnd z.val)
termination_by τ.rank
decreasing_by
  obtain ⟨-, σ, hσ, p, -, -, -, -, -, hweq⟩ := ZFSet.mem_sep.mp z.property
  rw [hweq, pairFst_pair]
  exact rank_lt_of_mem_dom hσ

/-- Exact membership characterization of `pullName`. -/
theorem mem_pullName (P P₀ : ForcingPoset M.carrier) (g₀ : ZFSet.{u}) {τ z : ZFSet.{u}} :
    z ∈ pullName P P₀ g₀ τ ↔
      ∃ σ p q, ZFSet.pair σ q ∈ τ ∧ q ∈ P₀.P ∧ p ∈ P.P ∧ P₀.Le (apply g₀ p) q ∧
        z = ZFSet.pair (pullName P P₀ g₀ σ) p := by
  rw [pullName, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨w, hw⟩, rfl⟩
    obtain ⟨-, σ, -, p, hp, q, hq, hσq, hle, hweq⟩ := ZFSet.mem_sep.mp hw
    refine ⟨σ, p, q, hσq, hq, hp, hle, ?_⟩
    dsimp only
    rw [hweq, pairFst_pair, pairSnd_pair]
  · rintro ⟨σ, p, q, hσq, hq, hp, hle, rfl⟩
    have hσd : σ ∈ dom τ := mem_dom.mpr ⟨q, hσq⟩
    have hmem : ZFSet.pair σ p ∈ ZFSet.sep
        (fun w ↦ ∃ σ' ∈ dom τ, ∃ p' ∈ P.P, ∃ q' ∈ P₀.P,
          ZFSet.pair σ' q' ∈ τ ∧ P₀.Le (apply g₀ p') q' ∧ w = ZFSet.pair σ' p')
        (ZFSet.prod (dom τ) P.P) :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσd, hp⟩,
        σ, hσd, p, hp, q, hq, hσq, hle, rfl⟩
    exact ⟨⟨ZFSet.pair σ p, hmem⟩, by rw [pairFst_pair, pairSnd_pair]⟩

/-- `pullName` sends `P₀`-names to `P`-names. -/
theorem isName_pullName (P P₀ : ForcingPoset M.carrier) (g₀ : ZFSet.{u})
    {τ : ZFSet.{u}} (hτ : IsName P₀.P τ) :
    IsName P.P (pullName P P₀ g₀ τ) := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    rw [isName_iff]
    intro z hz
    obtain ⟨σ, p, q, hσq, -, hp, -, rfl⟩ := (mem_pullName P P₀ g₀).mp hz
    exact ⟨pullName P P₀ g₀ σ, p, rfl, hp,
      ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨q, hσq⟩)) (hτ.of_pair_mem hσq).1 rfl⟩

/-- Evaluating `pullName P P₀ g₀ τ` at a `P`-generic `G` agrees with evaluating
`τ` at `projImage P₀ g₀ G`. -/
theorem val_pullName {P P₀ : ForcingPoset M.carrier} {g₀ : ZFSet.{u}}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {τ : ZFSet.{u}} (hτ : IsName P₀.P τ) :
    val G (pullName P P₀ g₀ τ) = val (projImage P₀ g₀ G) τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext z
    rw [Forcing.mem_val, Forcing.mem_val]
    constructor
    · rintro ⟨σ', p, hσ'p, hpG, rfl⟩
      obtain ⟨σ, p', q, hσq, hq, -, hle, hpair⟩ := (mem_pullName P P₀ g₀).mp hσ'p
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨q, hσq⟩))
        (hτ.of_pair_mem hσq).1 rfl
      exact ⟨σ, q, hσq, ⟨hq, p, hpG, hle⟩, hih.symm⟩
    · rintro ⟨σ, q, hσq, ⟨hq, p, hpG, hle⟩, rfl⟩
      have hih := ih σ.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨q, hσq⟩))
        (hτ.of_pair_mem hσq).1 rfl
      exact ⟨pullName P P₀ g₀ σ, p,
        (mem_pullName P P₀ g₀).mpr ⟨σ, p, q, hσq, hq, hG.subset hpG, hle, rfl⟩,
        hpG, hih⟩

/-- A partial approximation to `pullName P P₀ g₀` on a domain-closed subset of `M`. -/
private def IsPullApprox (P P₀ : ForcingPoset M.carrier) (g₀ F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
  ∀ x ∈ dom F, ∀ z, z ∈ apply F x ↔
    ∃ σ ∈ dom x, ∃ p ∈ P.P, ∃ q ∈ P₀.P,
      ZFSet.pair σ q ∈ x ∧ P₀.Le (apply g₀ p) q ∧ z = ZFSet.pair (apply F σ) p

/-- Definability of `IsPullApprox` in `M.carrier`. -/
private theorem def_isPullApprox (hπ : HasProjection P₀ P g₀) :
    Definable1 M.carrier (IsPullApprox P P₀ g₀) := by
  have hPm := P.P_mem; have hP₀m := P₀.P_mem
  have hgm := hπ.mem
  have hdom : ∀ x ∈ M.carrier, dom x ∈ M.carrier := fun _ hx ↦ dom_mem hx
  have h1 : Definable1 M.carrier IsFunction := (Delta0Pred.isFunction
    (TransitiveModel.trans (M := M.carrier))
    (TransitiveModel.nonempty (M := M.carrier)) 0).toDefinable
  have h2 : Definable1 M.carrier fun F ↦ ∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F := by
    zfdef [def_dom, hdom]
  have h3 : Definable1 M.carrier fun F ↦ ∀ x ∈ dom F, ∀ z ∈ M.carrier, z ∈ apply F x ↔
      ∃ σ ∈ dom x, ∃ p ∈ P.P, ∃ q ∈ P₀.P,
        ZFSet.pair σ q ∈ x ∧
        (∃ r ∈ P₀.P, ZFSet.pair p r ∈ g₀ ∧ ZFSet.pair r q ∈ P₀.le) ∧
        (∃ y ∈ M.carrier, ZFSet.pair σ y ∈ F ∧ z = ZFSet.pair y p) := by
    have hP₀lem := P₀.le_mem
    zfdef [def_dom, hdom, CaptureVertices.def_app, CaptureVertices.app_mem]
  exact (h1.and (h2.and h3)).of_iff fun ρ hρ ↦ by
    refine and_congr_right fun hfn ↦ and_congr_right fun hcl ↦ ?_
    refine forall₂_congr fun x hx ↦ ?_
    have hTM := TransitiveModel.trans (M := M.carrier)
    have hfxm := apply_mem (hρ 0) (hTM (dom_mem (hρ 0)) hx)
    have hiff_body : ∀ z, (∃ σ ∈ dom x, ∃ p ∈ P.P, ∃ q ∈ P₀.P,
        ZFSet.pair σ q ∈ x ∧
        (∃ r ∈ P₀.P, ZFSet.pair p r ∈ g₀ ∧ ZFSet.pair r q ∈ P₀.le) ∧
        (∃ y ∈ M.carrier, ZFSet.pair σ y ∈ ρ 0 ∧ z = ZFSet.pair y p)) ↔
      (∃ σ ∈ dom x, ∃ p ∈ P.P, ∃ q ∈ P₀.P,
        ZFSet.pair σ q ∈ x ∧ P₀.Le (apply g₀ p) q ∧ z = ZFSet.pair (apply (ρ 0) σ) p) := by
      intro z
      refine exists_congr fun σ ↦ and_congr_right fun hσ ↦
        exists_congr fun p ↦ and_congr_right fun hp ↦
        exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      have hσF := hcl x hx σ hσ
      constructor
      · rintro ⟨⟨r, -, hpr, hrq⟩, ⟨y, -, hσy, rfl⟩⟩
        have hr_eq : r = apply g₀ p := (apply_eq_of_mem (isFunction_of_isFunc hπ.func) hpr).symm
        have hy_eq : y = apply (ρ 0) σ := (apply_eq_of_mem hfn hσy).symm
        exact ⟨hr_eq ▸ hrq, by rw [← hy_eq]⟩
      · rintro ⟨hle, rfl⟩
        exact ⟨⟨apply g₀ p, apply_mem_codomain hπ.func hp, pair_apply_mem
            (isFunction_of_isFunc hπ.func) ((dom_eq_of_isFunc hπ.func).symm ▸ hp), hle⟩,
          ⟨apply (ρ 0) σ, apply_mem (hρ 0) (hTM (dom_mem (hρ 0)) hσF),
            pair_apply_mem hfn hσF, rfl⟩⟩
    constructor
    · intro h z
      by_cases hz : z ∈ M.carrier
      · exact (h z hz).trans (hiff_body z)
      · refine ⟨fun hmem ↦ (hz (hTM hfxm hmem)).elim, ?_⟩
        rintro ⟨σ, hσ, p, hp, q, hq, haq, hle, rfl⟩
        exact (hz (pair_mem (apply_mem (hρ 0) (hTM (dom_mem (hρ 0)) (hcl x hx σ hσ)))
          (hTM hPm hp))).elim
    · intro h z _; exact (h z).trans (hiff_body z).symm

/-- Helper: `IsPullApprox` agrees with `pullName` on its domain. -/
private theorem pullApprox_agree {F : ZFSet.{u}} (hF : IsPullApprox P P₀ g₀ F)
    {x : ZFSet.{u}} (hx : x ∈ dom F) : apply F x = pullName P P₀ g₀ x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    ext z
    rw [hF.2.2 x hx, mem_pullName P P₀ g₀]
    constructor
    · rintro ⟨σ, hσ, p, hp, q, hq, hσq, hle, rfl⟩
      rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) (hF.2.1 x hx σ hσ) rfl]
      exact ⟨σ, p, q, hσq, hq, hp, hle, rfl⟩
    · rintro ⟨σ, p, q, hσq, hq, hp, hle, rfl⟩
      have hσ : σ ∈ dom x := mem_dom.mpr ⟨q, hσq⟩
      rw [← ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) (hF.2.1 x hx σ hσ) rfl]
      exact ⟨σ, hσ, p, hp, q, hq, hσq, hle, rfl⟩

/-- Helper: two `IsPullApprox` functions agree on the intersection of their domains. -/
private theorem pullApprox_compat {F₁ F₂ : ZFSet.{u}}
    (h₁ : IsPullApprox P P₀ g₀ F₁) (h₂ : IsPullApprox P P₀ g₀ F₂)
    {x : ZFSet.{u}} (hx₁ : x ∈ dom F₁) (hx₂ : x ∈ dom F₂) :
    apply F₁ x = apply F₂ x :=
  (pullApprox_agree h₁ hx₁).trans (pullApprox_agree h₂ hx₂).symm

/-- `pullName` preserves membership in the ground model `M.carrier`. -/
theorem pullName_mem (hπ : HasProjection P₀ P g₀) {τ : ZFSet.{u}} (hτM : τ ∈ M.carrier) :
    pullName P P₀ g₀ τ ∈ M.carrier := by
  have hTM := TransitiveModel.trans (M := M.carrier)
  have hdef := def_isPullApprox hπ
  have hPm := P.P_mem; have hP₀m := P₀.P_mem; have hgm := hπ.mem
  suffices hEx : ∀ x ∈ M.carrier, ∃ F ∈ M.carrier, IsPullApprox P P₀ g₀ F ∧ x ∈ dom F by
    obtain ⟨F, hFM, hF, hdom⟩ := hEx τ hτM
    rw [← pullApprox_agree hF hdom]
    exact apply_mem hFM (hTM (dom_mem hFM) hdom)
  intro x hxM
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    have hdxm : dom x ∈ M.carrier := dom_mem hxM
    have hsel_def : Definable2 M.carrier fun σ F ↦ IsPullApprox P P₀ g₀ F ∧ σ ∈ dom F := by
      zfdef [hdef, def_dom]
    have htot : ∀ σ ∈ dom x, ∃ F ∈ M.carrier, IsPullApprox P P₀ g₀ F ∧ σ ∈ dom F :=
      fun σ hσ ↦ ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) σ (hTM hdxm hσ) rfl
    have hU : ∃ U ∈ M.carrier, ∀ σ ∈ dom x,
        ∃ F ∈ U, IsPullApprox P P₀ g₀ F ∧ σ ∈ dom F :=
      TransitiveModel.collection_of_definable hsel_def hdxm htot
    obtain ⟨U, hUM, hUcov⟩ := hU
    let G₀ := ZFSet.sUnion (ZFSet.sep (IsPullApprox P P₀ g₀) U)
    have hG₀m : G₀ ∈ M.carrier := sUnion_mem (sep_mem_of_definable hdef hUM)
    have hG₀_approx : IsPullApprox P P₀ g₀ G₀ := by
      have hfn : IsFunction G₀ := by
        refine ⟨fun z hz ↦ ?_, fun a b₁ b₂ h1 h2 ↦ ?_⟩
        · obtain ⟨F, hF, hzF⟩ := ZFSet.mem_sUnion.mp hz
          exact (ZFSet.mem_sep.mp hF).2.1.1 z hzF
        · obtain ⟨F₁, hF₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
          obtain ⟨F₂, hF₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
          have hA₁ := (ZFSet.mem_sep.mp hF₁).2
          have hA₂ := (ZFSet.mem_sep.mp hF₂).2
          rw [← apply_eq_of_mem hA₁.1 h1', ← apply_eq_of_mem hA₂.1 h2']
          exact pullApprox_compat hA₁ hA₂ (mem_dom.mpr ⟨b₁, h1'⟩) (mem_dom.mpr ⟨b₂, h2'⟩)
      have hsub_app : ∀ F ∈ ZFSet.sep (IsPullApprox P P₀ g₀) U, ∀ a ∈ dom F,
          a ∈ dom G₀ ∧ apply G₀ a = apply F a := fun F hF a ha ↦ by
        have hp : ZFSet.pair a (apply F a) ∈ G₀ :=
          ZFSet.mem_sUnion.mpr ⟨F, hF, pair_apply_mem (ZFSet.mem_sep.mp hF).2.1 ha⟩
        exact ⟨mem_dom.mpr ⟨_, hp⟩, apply_eq_of_mem hfn hp⟩
      refine ⟨hfn, fun a ha σ hσ ↦ ?_, fun a ha z ↦ ?_⟩
      · obtain ⟨b, hb⟩ := mem_dom.mp ha
        obtain ⟨F, hF, hbF⟩ := ZFSet.mem_sUnion.mp hb
        have hσF := (ZFSet.mem_sep.mp hF).2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσ
        exact (hsub_app F hF σ hσF).1
      · obtain ⟨b, hb⟩ := mem_dom.mp ha
        obtain ⟨F, hF, hbF⟩ := ZFSet.mem_sUnion.mp hb
        have hA := (ZFSet.mem_sep.mp hF).2
        have haF : a ∈ dom F := mem_dom.mpr ⟨b, hbF⟩
        rw [(hsub_app F hF a haF).2, hA.2.2 a haF z]
        refine exists_congr fun σ ↦ and_congr_right fun hσ ↦ ?_
        rw [(hsub_app F hF σ (hA.2.1 a haF σ hσ)).2]
    let valx := ZFSet.sep (fun z ↦ ∃ σ ∈ dom x, ∃ p ∈ P.P, ∃ q ∈ P₀.P,
      ZFSet.pair σ q ∈ x ∧ P₀.Le (apply g₀ p) q ∧ z = ZFSet.pair (apply G₀ σ) p)
      (ZFSet.prod (ran G₀) P.P)
    have hvalx_m : valx ∈ M.carrier := by
      have hP₀lem := P₀.le_mem
      have hdxm := dom_mem hxM
      have hrm := ran_mem hG₀m
      have hdef_v : Definable1 M.carrier fun z ↦
          ∃ σ ∈ dom x, ∃ p ∈ P.P, ∃ q ∈ P₀.P, ZFSet.pair σ q ∈ x ∧
            (∃ r ∈ P₀.P, ZFSet.pair p r ∈ g₀ ∧ ZFSet.pair r q ∈ P₀.le) ∧
            (∃ y ∈ ran G₀, ZFSet.pair σ y ∈ G₀ ∧ z = ZFSet.pair y p) := by
        have hT := TransitiveModel.trans (M := M.carrier)
        have hN := TransitiveModel.nonempty (M := M.carrier)
        refine (DefinablePred.bex_const hT hdxm (DefinablePred.bex_const hT hPm
          (DefinablePred.bex_const hT hP₀m
            (((Delta0Pred.pair_mem_const hT hN hxM 2 0).toDefinable).and
              ((DefinablePred.bex_const hT hP₀m
                ((Delta0Pred.pair_mem_const hT hN hgm 2 0).and
                 (Delta0Pred.pair_mem_const hT hN hP₀lem 0 1)).toDefinable).and
               (DefinablePred.bex_const hT hrm
                ((Delta0Pred.pair_mem_const hT hN hG₀m 3 0).and
                 (Delta0Pred.isPair hT hN 0 2 4)).toDefinable)))))).of_iff
          fun _ _ ↦ Iff.rfl
      have heq_v : valx = ZFSet.sep (fun z ↦
          ∃ σ ∈ dom x, ∃ p ∈ P.P, ∃ q ∈ P₀.P, ZFSet.pair σ q ∈ x ∧
            (∃ r ∈ P₀.P, ZFSet.pair p r ∈ g₀ ∧ ZFSet.pair r q ∈ P₀.le) ∧
            (∃ y ∈ ran G₀, ZFSet.pair σ y ∈ G₀ ∧ z = ZFSet.pair y p))
          (ZFSet.prod (ran G₀) P.P) := by
        ext z; rw [ZFSet.mem_sep, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun σ ↦ and_congr_right fun hσ ↦
          exists_congr fun p ↦ and_congr_right fun hp ↦
          exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
        obtain ⟨F, hF, hAF, hσF⟩ := hUcov σ hσ
        have hσG₀ : σ ∈ dom G₀ := mem_dom.mpr ⟨_, ZFSet.mem_sUnion.mpr
          ⟨F, ZFSet.mem_sep.mpr ⟨hF, hAF⟩, pair_apply_mem hAF.1 hσF⟩⟩
        constructor
        · rintro ⟨hle, rfl⟩
          exact ⟨⟨apply g₀ p, apply_mem_codomain hπ.func hp,
              pair_apply_mem (isFunction_of_isFunc hπ.func)
                ((dom_eq_of_isFunc hπ.func).symm ▸ hp), hle⟩,
            ⟨apply G₀ σ, mem_ran.mpr ⟨σ, pair_apply_mem hG₀_approx.1 hσG₀⟩,
              pair_apply_mem hG₀_approx.1 hσG₀, rfl⟩⟩
        · rintro ⟨⟨r, -, hpr, hrq⟩, ⟨y, -, hσy, rfl⟩⟩
          exact ⟨(apply_eq_of_mem (isFunction_of_isFunc hπ.func) hpr).symm ▸ hrq,
            by rw [apply_eq_of_mem hG₀_approx.1 hσy]⟩
      rw [heq_v]
      exact sep_mem_of_definable hdef_v (prod_mem (ran_mem hG₀m) hPm)
    let G' := insert (ZFSet.pair x valx) G₀
    have hG'm : G' ∈ M.carrier := insert_mem (pair_mem hxM hvalx_m) hG₀m
    by_cases hxG₀ : x ∈ dom G₀
    · exact ⟨G₀, hG₀m, hG₀_approx, hxG₀⟩
    · refine ⟨G', hG'm, ?_, mem_dom.mpr ⟨valx, ZFSet.mem_insert _ _⟩⟩
      have hfn' : IsFunction G' := by
        refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
          (fun h ↦ h ▸ ⟨x, valx, rfl⟩) (hG₀_approx.1.1 z ·), fun a b₁ b₂ h1 h2 ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
        · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
        · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h1'
          exact (hxG₀ (mem_dom.mpr ⟨b₂, h2'⟩)).elim
        · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h2'
          exact (hxG₀ (mem_dom.mpr ⟨b₁, h1'⟩)).elim
        · exact hG₀_approx.1.2 a b₁ b₂ h1' h2'
      have hdom_G' : ∀ a ∈ dom G₀, a ∈ dom G' ∧ apply G' a = apply G₀ a := fun a ha ↦ by
        have hp : ZFSet.pair a (apply G₀ a) ∈ G' :=
          ZFSet.mem_insert_of_mem _ (pair_apply_mem hG₀_approx.1 ha)
        exact ⟨mem_dom.mpr ⟨_, hp⟩, apply_eq_of_mem hfn' hp⟩
      refine ⟨hfn', fun a ha σ hσ ↦ ?_, fun a ha z ↦ ?_⟩
      · obtain ⟨b, hb⟩ := mem_dom.mp ha
        rcases ZFSet.mem_insert_iff.mp hb with hpair | hb₀
        · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hpair
          obtain ⟨F, hF, hAF, hσF⟩ := hUcov σ hσ
          exact (hdom_G' σ (mem_dom.mpr ⟨_, ZFSet.mem_sUnion.mpr
            ⟨F, ZFSet.mem_sep.mpr ⟨hF, hAF⟩, pair_apply_mem hAF.1 hσF⟩⟩)).1
        · exact (hdom_G' σ (hG₀_approx.2.1 a (mem_dom.mpr ⟨b, hb₀⟩) σ hσ)).1
      · obtain ⟨b, hb⟩ := mem_dom.mp ha
        rcases ZFSet.mem_insert_iff.mp hb with hpair | hb₀
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
          rw [apply_eq_of_mem hfn' (ZFSet.mem_insert _ _), ZFSet.mem_sep]
          constructor
          · rintro ⟨-, σ, hσ, p, hp, q, hq, hσq, hle, rfl⟩
            obtain ⟨F, hF, hAF, hσF⟩ := hUcov σ hσ
            have hσG₀ : σ ∈ dom G₀ := mem_dom.mpr ⟨_, ZFSet.mem_sUnion.mpr
              ⟨F, ZFSet.mem_sep.mpr ⟨hF, hAF⟩, pair_apply_mem hAF.1 hσF⟩⟩
            exact ⟨σ, hσ, p, hp, q, hq, hσq, hle, by rw [(hdom_G' σ hσG₀).2]⟩
          · rintro ⟨σ, hσ, p, hp, q, hq, hσq, hle, rfl⟩
            obtain ⟨F, hF, hAF, hσF⟩ := hUcov σ hσ
            have hσG₀ : σ ∈ dom G₀ := mem_dom.mpr ⟨_, ZFSet.mem_sUnion.mpr
              ⟨F, ZFSet.mem_sep.mpr ⟨hF, hAF⟩, pair_apply_mem hAF.1 hσF⟩⟩
            have hran : apply G₀ σ ∈ ran G₀ :=
              mem_ran.mpr ⟨σ, pair_apply_mem hG₀_approx.1 hσG₀⟩
            exact ⟨ZFSet.pair_mem_prod.mpr ⟨by rw [(hdom_G' σ hσG₀).2]; exact hran, hp⟩,
              σ, hσ, p, hp, q, hq, hσq, hle, by rw [(hdom_G' σ hσG₀).2]⟩
        · have ha₀ : a ∈ dom G₀ := mem_dom.mpr ⟨b, hb₀⟩
          rw [(hdom_G' a ha₀).2, hG₀_approx.2.2 a ha₀ z]
          refine exists_congr fun σ ↦ and_congr_right fun hσ ↦ ?_
          rw [(hdom_G' σ (hG₀_approx.2.1 a ha₀ σ hσ)).2]

/-- `projImage_ext_sub`: `(M.extend P₀ (projImage_generic hπ hG)).carrier`
sits inside `(M.extend P hG).carrier`. -/
theorem projImage_ext_sub (hπ : HasProjection P₀ P g₀) (hG : IsGeneric P G) :
    (M.extend P₀ (projImage_generic hπ hG)).carrier ⊆ (M.extend P hG).carrier := by
  let hG₀ := projImage_generic hπ hG
  let W := (M.extend P hG).carrier
  have hsubMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  refine genericExtension_subset_of_mem _ hG₀.subset hsubMW ?_
  have heq : genericSet P₀ (projImage P₀ g₀ G) =
      ZFSet.sep (fun p₀ ↦ ∃ p ∈ genericSet P G,
        ∃ r ∈ P₀.P, ZFSet.pair p r ∈ g₀ ∧ ZFSet.pair r p₀ ∈ P₀.le) P₀.P := by
    ext p₀
    rw [mem_genericSet hG₀.subset, ZFSet.mem_sep]
    constructor
    · rintro ⟨hp₀, p, hpG, hle⟩
      exact ⟨hp₀, p, (mem_genericSet hG.subset).mpr hpG,
        apply g₀ p, apply_mem_codomain hπ.func (hG.subset hpG),
        pair_apply_mem (isFunction_of_isFunc hπ.func)
          ((dom_eq_of_isFunc hπ.func).symm ▸ hG.subset hpG),
        hle⟩
    · rintro ⟨hp₀, p, hpG, r, -, hpr, hrp₀⟩
      exact ⟨hp₀, p, (mem_genericSet hG.subset).mp hpG,
        (apply_eq_of_mem (isFunction_of_isFunc hπ.func) hpr).symm ▸ hrp₀⟩
  rw [heq]
  have hGm := genericSet_mem_genericExtension P hG.toIsFilter
  have hgm := hsubMW hπ.mem
  have hlem := hsubMW P₀.le_mem
  have hP₀m := hsubMW P₀.P_mem
  have hdef : Definable1 W fun p₀ ↦ ∃ p ∈ genericSet P G,
      ∃ r ∈ P₀.P, ZFSet.pair p r ∈ g₀ ∧ ZFSet.pair r p₀ ∈ P₀.le :=
    let hT := TransitiveModel.trans (M := W)
    let hN := TransitiveModel.nonempty (M := W)
    (DefinablePred.bex_const hT hGm (DefinablePred.bex_const hT hP₀m
      ((Delta0Pred.pair_mem_const hT hN hgm 1 0).and
       (Delta0Pred.pair_mem_const hT hN hlem 0 2)).toDefinable)).of_iff
      fun _ _ ↦ Iff.rfl
  exact sep_mem_of_definable (M := W) hdef hP₀m

end TopologyByExample.Forcing.CaptureTheta
