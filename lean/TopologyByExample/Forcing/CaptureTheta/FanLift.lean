/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanDecomp
public import TopologyByExample.Forcing.CaptureTheta.TupleTower

/-!
# Lifting names and generic Cantor tuples through `fanProdPoset` and `roPoset`

We construct the canonical generic Cantor tuple names on
`roPoset (fanProdPoset P U_name hUn hfam)` directly from `TupleTower`:

1. `roName P τ`: pushes any `P`-name `τ` to a `roPoset P`-name via
   `(σ, p) ↦ (roName P σ, roCone P p)`.
2. `roName_mem`, `isName_roName`, `val_roName`: full valuation agreement
   `val (roFilter P G) (roName P τ) = val G τ` (and hence with
   `roPreFilter P H` for any `roPoset P`-generic `H` by `roPreFilter_generic`).
3. `fanFstGraph P U_name`: internal graph of the first-coordinate projection
   `(p, s, τ) ↦ p` from `fanProdPoset P U_name` to `P`.
4. `hasProjection_fanFst`, `projImage_fanFst_eq_fanFst`: exact projection
   compatibility with `fanFst`.
5. `fanTupleName`: the canonical `roPoset (FP n)`-name for the generic
   Cantor `n`-tuple from cut `0`, satisfying `fanTupleName_isName`,
   `fanTupleName_mem_tuples`, and `fanTupleName_dropLast`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureIteration CaptureFan

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {U_name U_P U_Q X τ p q s t : ZFSet.{u}} {n k : ℕ}

/-! ### Pushing `P`-names to `roPoset P`-names -/

/-- Push a `P`-name `τ` to a `roPoset P`-name by replacing each condition `p`
with its principal regular-open cone `roCone P p`. -/
def roName (P : ForcingPoset M.carrier) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun z : ZFSet.sep (fun w ↦ ∃ σ ∈ dom τ, ∃ p ∈ P.P,
      ZFSet.pair σ p ∈ τ ∧ w = ZFSet.pair σ p) (ZFSet.prod (dom τ) P.P) ↦
    ZFSet.pair (roName P (pairFst z.val)) (roCone P (pairSnd z.val))
termination_by τ.rank
decreasing_by
  obtain ⟨σ, hσ, p, -, heq⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp z.property).1
  rw [heq, pairFst_pair]
  exact rank_lt_of_mem_dom hσ

/-- Exact membership characterization of `roName P τ`. -/
theorem mem_roName (P : ForcingPoset M.carrier) {τ z : ZFSet.{u}} :
    z ∈ roName P τ ↔
      ∃ σ p, ZFSet.pair σ p ∈ τ ∧ p ∈ P.P ∧ z = ZFSet.pair (roName P σ) (roCone P p) := by
  conv_lhs => unfold roName
  rw [ZFSet.mem_range]
  constructor
  · rintro ⟨⟨w, hw⟩, rfl⟩
    obtain ⟨-, σ, -, p, hp, hsp, rfl⟩ := ZFSet.mem_sep.mp hw
    rw [pairFst_pair, pairSnd_pair]
    exact ⟨σ, p, hsp, hp, rfl⟩
  · rintro ⟨σ, p, hsp, hp, rfl⟩
    have hdom : σ ∈ dom τ := mem_dom.mpr ⟨p, hsp⟩
    refine ⟨⟨ZFSet.pair σ p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hdom, hp⟩, σ, hdom, p, hp, hsp, rfl⟩⟩, ?_⟩
    rw [pairFst_pair, pairSnd_pair]

/-- `roName P τ` is a valid `(roPoset P).P`-name whenever `τ` is a `P.P`-name. -/
theorem isName_roName (P : ForcingPoset M.carrier) {τ : ZFSet.{u}} (hτ : IsName P.P τ) :
    IsName (roPoset P).P (roName P τ) := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    rw [isName_iff]
    intro z hz
    obtain ⟨σ, p, hsp, hp, rfl⟩ := (mem_roName P).mp hz
    obtain ⟨σ', p', heq, -, hσN⟩ := isName_iff.mp hτ (ZFSet.pair σ p) hsp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hsp⟩)
    exact ⟨roName P σ, roCone P p, rfl, roCone_mem_ro hp, ih σ.rank hlt hσN rfl⟩

/-- Definability of the graph `r ↦ roCone P r` inside `M.carrier`. -/
private theorem def_eq_roCone_lift (P : ForcingPoset M.carrier) :
    Definable2 M.carrier fun r A ↦ A = roCone P r := by
  have hPm := P.P_mem; have hlm := P.le_mem
  have h : Definable2 M.carrier fun r A ↦ ∀ x ∈ M.carrier,
      x ∈ A ↔ x ∈ P.P ∧ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' r := by
    zfdef [CapturePatterns.le_def P, compat_def P]
  refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun x ↦ ?_, fun he x _ ↦ ?_⟩
  · by_cases hx : x ∈ M.carrier
    · refine (hall x hx).trans ?_
      unfold roCone; rw [mem_roClose]
      exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
        ⟨fun hc ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, hc⟩,
          fun ⟨y, hy, hc⟩ ↦ (ZFSet.mem_singleton.mp hy) ▸ hc⟩
    · exact ⟨fun h1 ↦ (hx (TransitiveModel.trans (hρ 1) h1)).elim,
        fun h1 ↦ (hx (TransitiveModel.trans P.P_mem (roClose_sub h1))).elim⟩
  · rw [show ρ 1 = roCone P (ρ 0) from he, roCone, mem_roClose]
    exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
      ⟨fun ⟨y, hy, hc⟩ ↦ (ZFSet.mem_singleton.mp hy) ▸ hc,
        fun hc ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, hc⟩⟩

/-- Finite-closure approximation of `roName P` (mirroring `PullName.IsPullApprox`). -/
private def IsRoApprox (P : ForcingPoset M.carrier) (F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
  (∀ x ∈ dom F, ∀ z, z ∈ apply F x ↔
    ∃ σ ∈ dom x, ∃ p ∈ P.P, ZFSet.pair σ p ∈ x ∧ z = ZFSet.pair (apply F σ) (roCone P p))

/-- `IsRoApprox P` is first-order definable in `M.carrier`. -/
private theorem def_isRoApprox (P : ForcingPoset M.carrier) :
    Definable1 M.carrier (IsRoApprox P) := by
  have hPm := P.P_mem
  have hcone := def_eq_roCone_lift P
  have hdom : Definable2 M.carrier fun y x ↦ y ∈ dom x := by
    zfdef [def_dom]
  have h1 : Definable1 M.carrier IsFunction := by
    have h : Definable1 M.carrier fun F ↦
        (∀ z ∈ F, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, z = ZFSet.pair a b) ∧
        (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
          ZFSet.pair a b₁ ∈ F → ZFSet.pair a b₂ ∈ F → b₁ = b₂) := by zfdef
    refine h.of_iff fun ρ hρ ↦ ?_
    have hTM := TransitiveModel.trans (M := M.carrier)
    have hlr : ∀ {a b : ZFSet.{u}}, ZFSet.pair a b ∈ M.carrier → a ∈ M.carrier ∧ b ∈ M.carrier := by
      intro a b hab
      exact ⟨hTM (hTM hab (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
        hTM (hTM hab (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))⟩
    exact ⟨fun ⟨hpair, huniq⟩ ↦
      ⟨fun z hz ↦ by
        obtain ⟨a, _, b, _, rfl⟩ := hpair z hz
        exact ⟨a, b, rfl⟩,
       fun a b₁ b₂ h1 h2 ↦
        huniq a (hlr (hTM (hρ 0) h1)).1
          b₁ (hlr (hTM (hρ 0) h1)).2
          b₂ (hlr (hTM (hρ 0) h2)).2 h1 h2⟩,
      fun ⟨hpair, huniq⟩ ↦
      ⟨fun z hz ↦ by
        obtain ⟨a, b, rfl⟩ := hpair z hz
        exact ⟨a, (hlr (hTM (hρ 0) hz)).1, b, (hlr (hTM (hρ 0) hz)).2, rfl⟩,
       fun a _ b₁ _ b₂ _ h1 h2 ↦ huniq a b₁ b₂ h1 h2⟩⟩
  have h2 : Definable1 M.carrier fun F ↦ ∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F := by
    zfdef [def_dom, hdom]
  have h3 : Definable1 M.carrier fun F ↦ ∀ x ∈ dom F, ∀ z ∈ M.carrier, z ∈ apply F x ↔
      ∃ σ ∈ dom x, ∃ p ∈ P.P, ZFSet.pair σ p ∈ x ∧
        ∃ y ∈ M.carrier, ZFSet.pair σ y ∈ F ∧
        ∃ A ∈ M.carrier, A = roCone P p ∧ z = ZFSet.pair y A := by
    zfdef [def_dom, hdom, CaptureVertices.def_app, CaptureVertices.app_mem, hcone]
  exact (h1.and (h2.and h3)).of_iff fun ρ hρ ↦ by
    refine and_congr_right fun hfn ↦ and_congr_right fun hcl ↦ ?_
    refine forall₂_congr fun x hx ↦ ?_
    have hTM := TransitiveModel.trans (M := M.carrier)
    have hfxm := apply_mem (hρ 0) (hTM (dom_mem (hρ 0)) hx)
    have hiff_body : ∀ z, (∃ σ ∈ dom x, ∃ p ∈ P.P, ZFSet.pair σ p ∈ x ∧
        ∃ y ∈ M.carrier, ZFSet.pair σ y ∈ ρ 0 ∧
        ∃ A ∈ M.carrier, A = roCone P p ∧ z = ZFSet.pair y A) ↔
      (∃ σ ∈ dom x, ∃ p ∈ P.P, ZFSet.pair σ p ∈ x ∧
        z = ZFSet.pair (apply (ρ 0) σ) (roCone P p)) := by
      intro z
      refine exists_congr fun σ ↦ and_congr_right fun hσ ↦
        exists_congr fun p ↦ and_congr_right fun hp ↦ and_congr_right fun _ ↦ ?_
      have hσF := hcl x hx σ hσ
      constructor
      · rintro ⟨y, -, hσy, A, -, rfl, rfl⟩
        rw [apply_eq_of_mem hfn hσy]
      · rintro rfl
        exact ⟨apply (ρ 0) σ, apply_mem (hρ 0) (hTM (dom_mem (hρ 0)) hσF),
          pair_apply_mem hfn hσF, roCone P p,
          hTM (roPoset P).P_mem (roCone_mem_ro hp), rfl, rfl⟩
    constructor
    · intro h z
      by_cases hz : z ∈ M.carrier
      · exact (h z hz).trans (hiff_body z)
      · refine ⟨fun hmem ↦ (hz (hTM hfxm hmem)).elim, ?_⟩
        rintro ⟨σ, hσ, p, hp, _, rfl⟩
        exact (hz (pair_mem (apply_mem (hρ 0) (hTM (dom_mem (hρ 0)) (hcl x hx σ hσ)))
          (hTM (roPoset P).P_mem (roCone_mem_ro hp)))).elim
    · intro h z _; exact (h z).trans (hiff_body z).symm

/-- Every `IsRoApprox P` agrees with `roName P` on its domain. -/
private theorem roApprox_agree {F : ZFSet.{u}} (hF : IsRoApprox P F)
    {x : ZFSet.{u}} (hx : x ∈ dom F) : apply F x = roName P x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    ext z
    rw [hF.2.2 x hx, mem_roName P]
    constructor
    · rintro ⟨σ, hσ, p, hp, hsp, rfl⟩
      rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) (hF.2.1 x hx σ hσ) rfl]
      exact ⟨σ, p, hsp, hp, rfl⟩
    · rintro ⟨σ, p, hsp, hp, rfl⟩
      have hσ : σ ∈ dom x := mem_dom.mpr ⟨p, hsp⟩
      rw [← ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) (hF.2.1 x hx σ hσ) rfl]
      exact ⟨σ, hσ, p, hp, hsp, rfl⟩

/-- `roName P` preserves membership in `M.carrier`. -/
theorem roName_mem (P : ForcingPoset M.carrier) {τ : ZFSet.{u}} (hτM : τ ∈ M.carrier) :
    roName P τ ∈ M.carrier := by
  have hTM := TransitiveModel.trans (M := M.carrier)
  have hdef := def_isRoApprox P
  have hPm := P.P_mem
  have hcone := def_eq_roCone_lift P
  suffices hEx : ∀ x ∈ M.carrier, ∃ F ∈ M.carrier, IsRoApprox P F ∧ x ∈ dom F by
    obtain ⟨F, hFM, hF, hdom⟩ := hEx τ hτM
    rw [← roApprox_agree hF hdom]
    exact apply_mem hFM (hTM (dom_mem hFM) hdom)
  intro x hxM
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    have hdxm : dom x ∈ M.carrier := dom_mem hxM
    have hsel_def : Definable2 M.carrier fun σ F ↦ IsRoApprox P F ∧ σ ∈ dom F := by
      zfdef [hdef, def_dom]
    have htot : ∀ σ ∈ dom x, ∃ F ∈ M.carrier, IsRoApprox P F ∧ σ ∈ dom F :=
      fun σ hσ ↦ ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) σ (hTM hdxm hσ) rfl
    obtain ⟨U, hUM, hUcov⟩ := TransitiveModel.collection_of_definable hsel_def hdxm htot
    let G₀ := ZFSet.sUnion (ZFSet.sep (IsRoApprox P) U)
    have hG₀m : G₀ ∈ M.carrier := sUnion_mem (sep_mem_of_definable hdef hUM)
    have hG₀_approx : IsRoApprox P G₀ := by
      have hfn : IsFunction G₀ := by
        refine ⟨fun z hz ↦ ?_, fun a b₁ b₂ h1 h2 ↦ ?_⟩
        · obtain ⟨F, hF, hzF⟩ := ZFSet.mem_sUnion.mp hz
          exact (ZFSet.mem_sep.mp hF).2.1.1 z hzF
        · obtain ⟨F₁, hF₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
          obtain ⟨F₂, hF₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
          have hA₁ := (ZFSet.mem_sep.mp hF₁).2
          have hA₂ := (ZFSet.mem_sep.mp hF₂).2
          rw [← apply_eq_of_mem hA₁.1 h1', ← apply_eq_of_mem hA₂.1 h2']
          exact (roApprox_agree hA₁ (mem_dom.mpr ⟨b₁, h1'⟩)).trans
            (roApprox_agree hA₂ (mem_dom.mpr ⟨b₂, h2'⟩)).symm
      have hsub_app : ∀ F ∈ ZFSet.sep (IsRoApprox P) U, ∀ a ∈ dom F,
          a ∈ dom G₀ ∧ apply G₀ a = apply F a := fun F hF a ha ↦ by
        have hp : ZFSet.pair a (apply F a) ∈ G₀ :=
          ZFSet.mem_sUnion.mpr ⟨F, hF, pair_apply_mem (ZFSet.mem_sep.mp hF).2.1 ha⟩
        exact ⟨mem_dom.mpr ⟨_, hp⟩, apply_eq_of_mem hfn hp⟩
      refine ⟨hfn, fun a ha σ hσ ↦ ?_, fun a ha z ↦ ?_⟩
      · obtain ⟨b, hb⟩ := mem_dom.mp ha
        obtain ⟨F, hF, hbF⟩ := ZFSet.mem_sUnion.mp hb
        exact (hsub_app F hF σ ((ZFSet.mem_sep.mp hF).2.2.1 a (mem_dom.mpr ⟨b, hbF⟩) σ hσ)).1
      · obtain ⟨b, hb⟩ := mem_dom.mp ha
        obtain ⟨F, hF, hbF⟩ := ZFSet.mem_sUnion.mp hb
        have hA := (ZFSet.mem_sep.mp hF).2
        have haF : a ∈ dom F := mem_dom.mpr ⟨b, hbF⟩
        rw [(hsub_app F hF a haF).2, hA.2.2 a haF z]
        refine exists_congr fun σ ↦ and_congr_right fun hσ ↦ ?_
        rw [(hsub_app F hF σ (hA.2.1 a haF σ hσ)).2]
    let valx := ZFSet.sep (fun z ↦ ∃ σ ∈ dom x, ∃ p ∈ P.P,
      ZFSet.pair σ p ∈ x ∧ z = ZFSet.pair (apply G₀ σ) (roCone P p))
      (ZFSet.prod (ran G₀) (roPoset P).P)
    have hvalx_m : valx ∈ M.carrier := by
      have hroPm := (roPoset P).P_mem
      have hrm := ran_mem hG₀m
      have hdef_v : Definable1 M.carrier fun z ↦
          ∃ σ ∈ dom x, ∃ p ∈ P.P, ZFSet.pair σ p ∈ x ∧
            ∃ y ∈ ran G₀, ZFSet.pair σ y ∈ G₀ ∧
            ∃ A ∈ (roPoset P).P, A = roCone P p ∧ z = ZFSet.pair y A := by
        zfdef [hcone]
      have heq : valx = ZFSet.sep (fun z ↦
          ∃ σ ∈ dom x, ∃ p ∈ P.P, ZFSet.pair σ p ∈ x ∧
            ∃ y ∈ ran G₀, ZFSet.pair σ y ∈ G₀ ∧
            ∃ A ∈ (roPoset P).P, A = roCone P p ∧ z = ZFSet.pair y A)
          (ZFSet.prod (ran G₀) (roPoset P).P) := by
        ext z; simp only [valx, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun σ ↦ and_congr_right fun hσ ↦
          exists_congr fun p ↦ and_congr_right fun hp ↦ and_congr_right fun _ ↦ ?_
        obtain ⟨F, hFU, hFA, hσF⟩ := hUcov σ hσ
        have hσG : σ ∈ dom G₀ := by
          have hp' := pair_apply_mem hFA.1 hσF
          exact mem_dom.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨F, ZFSet.mem_sep.mpr ⟨hFU, hFA⟩, hp'⟩⟩
        constructor
        · rintro rfl
          exact ⟨apply G₀ σ, mem_ran.mpr ⟨σ, pair_apply_mem hG₀_approx.1 hσG⟩,
            pair_apply_mem hG₀_approx.1 hσG, roCone P p, roCone_mem_ro hp, rfl, rfl⟩
        · rintro ⟨y, -, hσy, A, -, rfl, rfl⟩
          rw [apply_eq_of_mem hG₀_approx.1 hσy]
      rw [heq]
      exact sep_mem_of_definable hdef_v (prod_mem hrm hroPm)
    let F' := insert (ZFSet.pair x valx) G₀
    have hF'm : F' ∈ M.carrier := insert_mem (pair_mem hxM hvalx_m) hG₀m
    have hdom_x : ∀ σ ∈ dom x, σ ∈ dom G₀ := fun σ hσ ↦ by
      obtain ⟨F, hFU, hFA, hσF⟩ := hUcov σ hσ
      exact mem_dom.mpr ⟨_, ZFSet.mem_sUnion.mpr
        ⟨F, ZFSet.mem_sep.mpr ⟨hFU, hFA⟩, pair_apply_mem hFA.1 hσF⟩⟩
    have hF'_fn : IsFunction F' := by
      refine ⟨fun z hz ↦ ?_, fun a b₁ b₂ h1 h2 ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzG
        · exact ⟨x, valx, rfl⟩
        · exact hG₀_approx.1.1 z hzG
      · rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1G <;>
        rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2G
        · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
          have hxG : a ∈ dom G₀ := mem_dom.mpr ⟨b₂, h2G⟩
          rw [← apply_eq_of_mem hG₀_approx.1 h2G]
          ext z
          rw [ZFSet.mem_sep, hG₀_approx.2.2 a hxG z]
          constructor
          · rintro ⟨-, σ, hσ, p, hp, hsp, rfl⟩; exact ⟨σ, hσ, p, hp, hsp, rfl⟩
          · rintro ⟨σ, hσ, p, hp, hsp, rfl⟩
            exact ⟨ZFSet.pair_mem_prod.mpr
              ⟨mem_ran.mpr ⟨σ, pair_apply_mem hG₀_approx.1 (hdom_x σ hσ)⟩, roCone_mem_ro hp⟩,
              σ, hσ, p, hp, hsp, rfl⟩
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
          have hxG : a ∈ dom G₀ := mem_dom.mpr ⟨b₁, h1G⟩
          rw [← apply_eq_of_mem hG₀_approx.1 h1G]
          ext z
          rw [ZFSet.mem_sep, hG₀_approx.2.2 a hxG z]
          constructor
          · rintro ⟨σ, hσ, p, hp, hsp, rfl⟩
            exact ⟨ZFSet.pair_mem_prod.mpr
              ⟨mem_ran.mpr ⟨σ, pair_apply_mem hG₀_approx.1 (hdom_x σ hσ)⟩, roCone_mem_ro hp⟩,
              σ, hσ, p, hp, hsp, rfl⟩
          · rintro ⟨-, σ, hσ, p, hp, hsp, rfl⟩; exact ⟨σ, hσ, p, hp, hsp, rfl⟩
        · exact hG₀_approx.1.2 a b₁ b₂ h1G h2G
    have happ_sub : ∀ a ∈ dom G₀, apply F' a = apply G₀ a := fun a ha ↦
      apply_eq_of_mem hF'_fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hG₀_approx.1 ha))
    refine ⟨F', hF'm, ⟨hF'_fn, fun a ha σ hσ ↦ ?_, fun a ha z ↦ ?_⟩,
      mem_dom.mpr ⟨valx, ZFSet.mem_insert _ _⟩⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp ha
      rcases ZFSet.mem_insert_iff.mp hb with he | hbG
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨y, hy⟩ := mem_dom.mp (hdom_x σ hσ)
        exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ hy⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp (hG₀_approx.2.1 a (mem_dom.mpr ⟨b, hbG⟩) σ hσ)
        exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ hy⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp ha
      rcases ZFSet.mem_insert_iff.mp hb with he | hbG
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [apply_eq_of_mem hF'_fn (ZFSet.mem_insert _ _), ZFSet.mem_sep]
        constructor
        · rintro ⟨-, σ, hσ, p, hp, hsp, rfl⟩
          exact ⟨σ, hσ, p, hp, hsp, by rw [happ_sub σ (hdom_x σ hσ)]⟩
        · rintro ⟨σ, hσ, p, hp, hsp, rfl⟩
          rw [happ_sub σ (hdom_x σ hσ)]
          exact ⟨ZFSet.pair_mem_prod.mpr
            ⟨mem_ran.mpr ⟨σ, pair_apply_mem hG₀_approx.1 (hdom_x σ hσ)⟩, roCone_mem_ro hp⟩,
            σ, hσ, p, hp, hsp, rfl⟩
      · have haG : a ∈ dom G₀ := mem_dom.mpr ⟨b, hbG⟩
        rw [happ_sub a haG, hG₀_approx.2.2 a haG z]
        refine exists_congr fun σ ↦ and_congr_right fun hσ ↦ ?_
        rw [happ_sub σ (hG₀_approx.2.1 a haG σ hσ)]

/-- Exact valuation agreement: `val (roFilter P G) (roName P τ) = val G τ`. -/
theorem val_roName (P : ForcingPoset M.carrier) (hG : IsGeneric P G)
    {τ : ZFSet.{u}} (hτ : IsName P.P τ) :
    val (roFilter P G) (roName P τ) = val G τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext z
    rw [mem_val, mem_val]
    constructor
    · rintro ⟨σ', A, hmem, hAG, rfl⟩
      obtain ⟨σ, p, hsp, hp, hpair⟩ := (mem_roName P).mp hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      obtain ⟨σ', p', heq, -, hσN⟩ := isName_iff.mp hτ (ZFSet.pair σ p) hsp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hsp⟩)
      obtain ⟨-, q, hqG, hq_cone⟩ := hAG
      have hpG : p ∈ G := by
        have hdef : Definable1 M.carrier fun r ↦ P.Le r p ∨ ¬ P.Compat r p := by
          have hPm := P.P_mem; have hlm := P.le_mem
          have hpm := TransitiveModel.trans P.P_mem hp
          zfdef [CapturePatterns.le_def P, compat_def P]
        have hd : P.IsDense (ZFSet.sep (fun r ↦ P.Le r p ∨ ¬ P.Compat r p) P.P) := by
          intro r hr
          by_cases hc : P.Compat r p
          · obtain ⟨w, hw, hwr, hwp⟩ := hc
            exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwp⟩, hwr⟩
          · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
        obtain ⟨r, hrG, hdec⟩ := hG.meets_dense _ (sep_mem_of_definable hdef P.P_mem) hd
        rcases (ZFSet.mem_sep.mp hdec).2 with hrp | hinc
        · exact hG.upward hrG hp hrp
        · exfalso
          obtain ⟨w, hwG, hwr, hwq⟩ := hG.directed hrG hqG
          have hw_cone : w ∈ roCone P p :=
            (mem_roCarrier.mp (roCone_mem_ro hp)).2.2.2.down hq_cone (hG.subset hwG) hwq
          obtain ⟨y, hy, r', hr', hr'w, hr'y⟩ :=
            (mem_roClose.mp hw_cone).2 w (hG.subset hwG) (P.le_refl w (hG.subset hwG))
          rw [ZFSet.mem_singleton] at hy
          exact hinc ⟨r', hr', hr'w.trans hwr, hy ▸ hr'y⟩
      exact ⟨σ, p, hsp, hpG, (ih σ.rank hlt hσN rfl).symm⟩
    · rintro ⟨σ, p, hsp, hpG, rfl⟩
      have hp := hG.subset hpG
      obtain ⟨σ', p', heq, -, hσN⟩ := isName_iff.mp hτ (ZFSet.pair σ p) hsp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      have hlt : σ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hsp⟩)
      exact ⟨roName P σ, roCone P p,
        (mem_roName P).mpr ⟨σ, p, hsp, hp, rfl⟩,
        ⟨roCone_mem_ro hp, p, hpG, mem_roClose_of_mem hp (ZFSet.mem_singleton.mpr rfl)⟩,
        ih σ.rank hlt hσN rfl⟩

/-! ### First-coordinate projection `fanProdPoset P U_name → P` -/

/-- Internal graph of the first-coordinate projection `(p, s, τ) ↦ p` from
`fanProdPoset P U_name` to `P`. -/
def fanFstGraph (P : ForcingPoset M.carrier) (U_name : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun c p ↦ ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
    c = ZFSet.pair p (ZFSet.pair s τ)) (fanCarrier P U_name) P.P

/-- Evaluation of `fanFstGraph` on a condition `(p, s, τ)`. -/
theorem apply_fanFstGraph (P : ForcingPoset M.carrier) (U_name : ZFSet.{u})
    (hfunc : ZFSet.IsFunc (fanCarrier P U_name) P.P (fanFstGraph P U_name))
    {p s τ : ZFSet.{u}} (hc : ZFSet.pair p (ZFSet.pair s τ) ∈ fanCarrier P U_name) :
    apply (fanFstGraph P U_name) (ZFSet.pair p (ZFSet.pair s τ)) = p := by
  obtain ⟨p', hp', s', hs', τ', hτ', heq, -⟩ := mem_fanCarrier.mp hc
  obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
  exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
    (Filling.pair_mem_pairSep.mpr ⟨hc, hp', s, hs', τ, hτ', rfl⟩)

/-- The first-coordinate projection `(p, s, τ) ↦ p` is a forcing projection
from `fanProdPoset P U_name` to `P`. -/
theorem hasProjection_fanFst (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name)) :
    HasProjection P (fanProdPoset P U_name hUn hfam) (fanFstGraph P U_name) := by
  let FP := fanProdPoset P U_name hUn hfam
  have hPm := P.P_mem
  have hFm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hNm : nicePool P ∈ M.carrier := nicePool_mem P
  have hmem : fanFstGraph P U_name ∈ M.carrier :=
    pairSep_mem (by zfdef) FP.P_mem P.P_mem
  have hfunc : ZFSet.IsFunc FP.P P.P (fanFstGraph P U_name) := by
    refine ⟨Filling.pairSep_subset, fun c hc ↦ ?_⟩
    obtain ⟨p, hp, s, hs, τ, hτ, rfl, -⟩ := mem_fanCarrier.mp hc
    refine ⟨p, Filling.pair_mem_pairSep.mpr ⟨hc, hp, s, hs, τ, hτ, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨s', -, τ', -, heq⟩ := (Filling.pair_mem_pairSep.mp hy).2.2
    exact (ZFSet.pair_inj.mp heq).1.symm
  refine ⟨hmem, hfunc, ?_, ?_, ?_, ?_⟩
  · -- `map_one`
    exact apply_fanFstGraph P U_name hfunc FP.one_mem_P
  · -- `mono`
    intro c₁ hc₁ c₂ hc₂ hle
    obtain ⟨-, -, p₁, hp₁, s₁, hs₁, τ₁, hτ₁, p₂, hp₂, s₂, hs₂, τ₂, hτ₂, he₁, he₂,
      hple, -, -⟩ := fanProd_le_iff.mp hle
    subst he₁; subst he₂
    rw [apply_fanFstGraph P U_name hfunc hc₁, apply_fanFstGraph P U_name hfunc hc₂]
    exact hple
  · -- `onto`
    intro p hp
    have hc : ZFSet.pair p (ZFSet.pair ∅ (fullTreeName P)) ∈ FP.P :=
      mem_fanCarrier.mpr ⟨p, hp, ∅, empty_mem_finSeqs_omega, fullTreeName P, fullTreeName_mem P,
        rfl, forced_fanCond (hUn := hUn) (hp := hp) (hs := empty_mem_finSeqs_omega)
          (hτ := fullTreeName_mem P) fun G hG _ ↦
            ⟨hfam G hG,
              by rw [val_fullTreeName hG]
                 exact (familySystem (hUn.value hG) (hfam G hG)).poset.one_mem_P,
              by rw [val_fullTreeName hG]
                 exact (familySystem (hUn.value hG) (hfam G hG)).stem_full⟩⟩
    exact ⟨_, hc, apply_fanFstGraph P U_name hfunc hc⟩
  · -- `lift`
    intro c hc r hr hle
    obtain ⟨p, hp, s, hs, τ, hτ, rfl, hfor⟩ := mem_fanCarrier.mp hc
    rw [apply_fanFstGraph P U_name hfunc hc] at hle
    have hfor' := forced_fanCond (hUn := hUn) (hp := hr) (hs := hs) (hτ := hτ)
      fun G hG hrG ↦ fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ) hfor hG
        (hG.upward hrG hp hle)
    have hc' : ZFSet.pair r (ZFSet.pair s τ) ∈ FP.P :=
      mem_fanCarrier.mpr ⟨r, hr, s, hs, τ, hτ, rfl, hfor'⟩
    refine ⟨ZFSet.pair r (ZFSet.pair s τ), hc', fanProd_strengthen_fst hc hr hle, ?_⟩
    rw [apply_fanFstGraph P U_name hfunc hc']
    exact P.le_refl r hr

/-- `projImage` along `fanFstGraph` equals `fanFst`. -/
theorem projImage_fanFst_eq_fanFst (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    (hH : IsGeneric (fanProdPoset P U_name hUn hfam) H) :
    projImage P (fanFstGraph P U_name) H = fanFst P H := by
  let hπ := hasProjection_fanFst hUn hfam
  ext p
  constructor
  · rintro ⟨hpP, c, hcH, hle⟩
    obtain ⟨q, hq, s, hs, τ, hτ, rfl, -⟩ := mem_fanCarrier.mp (hH.subset hcH)
    rw [apply_fanFstGraph P U_name hπ.func (hH.subset hcH)] at hle
    have hone : ZFSet.pair p (ZFSet.pair ∅ (fullTreeName P)) ∈ fanCarrier P U_name :=
      mem_fanCarrier.mpr ⟨p, hpP, ∅, empty_mem_finSeqs_omega, fullTreeName P, fullTreeName_mem P,
        rfl, forced_fanCond (hUn := hUn) (hp := hpP) (hs := empty_mem_finSeqs_omega)
          (hτ := fullTreeName_mem P) fun G hG _ ↦
            ⟨hfam G hG,
              by rw [val_fullTreeName hG]
                 exact (familySystem (hUn.value hG) (hfam G hG)).poset.one_mem_P,
              by rw [val_fullTreeName hG]
                 exact (familySystem (hUn.value hG) (hfam G hG)).stem_full⟩⟩
    have hle' : (fanProdPoset P U_name hUn hfam).Le
        (ZFSet.pair q (ZFSet.pair s τ))
        (ZFSet.pair p (ZFSet.pair ∅ (fullTreeName P))) :=
      fanProd_le_iff.mpr ⟨hH.subset hcH, hone, q, hq, s, hs, τ, hτ,
        p, hpP, ∅, empty_mem_finSeqs_omega, fullTreeName P, fullTreeName_mem P,
        rfl, rfl, hle, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        (forced_fanSub_iff (hq := hq) (hσ := hτ) (hτ := fullTreeName_mem P)).mpr fun _ hG _ ↦ by
          rw [val_fullTreeName hG]; exact val_nicePool_sub hG hτ⟩
    exact ⟨hpP, ∅, empty_mem_finSeqs_omega, fullTreeName P, fullTreeName_mem P,
      hH.upward hcH hone hle'⟩
  · rintro ⟨hpP, s, -, τ, -, hcH⟩
    exact ⟨hpP, ZFSet.pair p (ZFSet.pair s τ), hcH, by
      rw [apply_fanFstGraph P U_name hπ.func (hH.subset hcH)]; exact P.le_refl p hpP⟩

/-! ### Canonical `roPoset (fanProdPoset P U_name)`-name for the base tuple -/

/-- Canonical `roPoset (fanProdPoset P U_name)`-name pulling a `P`-name `τ`
along `roPreFilter` followed by `fanFst`. -/
def fanLiftName (P : ForcingPoset M.carrier) (U_name : ZFSet.{u})
    (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    (τ : ZFSet.{u}) : ZFSet.{u} :=
  roName (fanProdPoset P U_name hUn hfam)
    (pullName (fanProdPoset P U_name hUn hfam) P (fanFstGraph P U_name) τ)

/-- `fanLiftName` yields a valid `Name` on `roPoset (fanProdPoset P U_name)`. -/
theorem fanLiftName_isName (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    (hτ : Name P τ) :
    Name (roPoset (fanProdPoset P U_name hUn hfam)) (fanLiftName P U_name hUn hfam τ) :=
  ⟨roName_mem _ (pullName_mem (hasProjection_fanFst hUn hfam) hτ.mem),
   isName_roName _ (isName_pullName _ _ _ hτ.isName)⟩

/-- Exact valuation of `fanLiftName` at any `roPoset (fanProdPoset P U_name)`-generic `H`. -/
theorem val_fanLiftName (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    (hH : IsGeneric (roPoset (fanProdPoset P U_name hUn hfam)) H)
    (hτ : IsName P.P τ) :
    val H (fanLiftName P U_name hUn hfam τ) =
      val (fanFst P (roPreFilter (fanProdPoset P U_name hUn hfam) H)) τ := by
  obtain ⟨hG, hro, -⟩ := roPreFilter_generic hH
  calc val H (fanLiftName P U_name hUn hfam τ)
      = val (roFilter (fanProdPoset P U_name hUn hfam) (roPreFilter _ H))
          (roName _ (pullName _ P (fanFstGraph P U_name) τ)) := by rw [hro]; rfl
    _ = val (roPreFilter _ H) (pullName _ P (fanFstGraph P U_name) τ) :=
        val_roName _ hG (isName_pullName _ _ _ hτ)
    _ = val (projImage P (fanFstGraph P U_name) (roPreFilter _ H)) τ :=
        val_pullName hG hτ
    _ = val (fanFst P (roPreFilter _ H)) τ := by
        rw [projImage_fanFst_eq_fanFst hUn hfam hG]

end TopologyByExample.Forcing.CaptureTheta
