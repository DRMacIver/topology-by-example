/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideRecursion
public import TopologyByExample.Forcing.CaptureWideModels.WideModelShell
public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcreteSucc
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeRo
public import TopologyByExample.Forcing.CaptureWideModels.FanLiftStep
public import TopologyByExample.Forcing.CaptureWideModels.RemapStepFan
public import TopologyByExample.Forcing.CaptureWideModels.PairFuseRun
public import TopologyByExample.Forcing.CaptureWideModels.WideStageBorelUltra
public import TopologyByExample.Forcing.CaptureIteration.Size
public import TopologyByExample.Forcing.CaptureIteration.Formula
public import TopologyByExample.Forcing.Capture.FanLists
public import TopologyByExample.Forcing.CaptureFormula.Stage

/-!
# Core helpers for the concrete Laver-fan (`.fan`) step builder

Provides the reusable building blocks powering `WideFinalFan.lean`:

1. `roUnembedName` and `roToNormName`: exact inverse of
   `IndExtTreeRo.normToRoName`, translating any `roPoset P`-name to a
   `normPoset P`-name with identical generic evaluations.
2. `traceCCC_of_towerRO`: derives `TraceCCC` in every stage-0 extension
   directly from `TowerRO.toReadTableTower.toStrongThetaTower.traceCCC`.
3. `iter_size_aleph1In` and `prefix_chIn_of_stage`: bounds
   `|(S.iters n).poset.P| ≤ ℵ₁` and deduces `CHIn` in stage-0 extensions.
4. `pair_fan_ccc`: proves `HasCCC s.middle.carrier (iters' n).poset`
   unconditionally by partitioning antichains by stem index `idx ∈ ω`.
5. `answers_top_of_zero_or_limit`: discharges `hanswers_top` unconditionally
   at `δ = ∅` and all limit ordinals.
6. `graphStageReq` and `exists_base_ultra_name`: wraps
   `CaptureFormula.Stage CaptureFormula.graph` into a
   `CaptureIteration.Requirement` and uses ccc antichain mixing to turn
   `wide_serve_graph` into a single nice `roPoset`-name `U_ro0`.
7. `lift_ultra_family_of_base`: packages `FanLiftStep.exists_lifted_ultra_name`
   to expose `hUn`, `hfam`, `hLift`, `hLim`, `hext`, and `htr` simultaneously.
8. `packFanParams` and `hmp_prev_of_packFanParams`: packs all previous-stage
   and fan-step names into `params' ∈ s.middle.carrier`, discharging
   `FanStepArgs.hmp_prev` unconditionally.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep CaptureRank CaptureFrame CaptureFormula Capture.Trace
open TagPartition CreatureQSet

/-! ### 1. Exact inverse `roToNormName` of `normToRoName` -/

section RoUnembed

variable {M : CTM.{u}}

/-- Pull a `(roPoset P)`-name back to a `P`-name by replacing every regular-open
condition `A ∈ (roPoset P).P` with all `p ∈ A ∩ P.P`. -/
noncomputable def roUnembedName (P : ForcingPoset M.carrier) (σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.range fun z : σ ↦
    open Classical in
    if h : ∃ μ A, z.val = ZFSet.pair μ A ∧ A ∈ (roPoset P).P then
      ZFSet.range fun p : ZFSet.sep (fun p ↦ p ∈ h.choose_spec.choose) P.P ↦
        ZFSet.pair (roUnembedName P h.choose) p.val
    else ∅)
termination_by σ.rank
decreasing_by
  have h1 : ZFSet.pair h.choose h.choose_spec.choose ∈ σ :=
    h.choose_spec.choose_spec.1 ▸ z.property
  exact rank_lt_of_mem_dom (mem_dom.mpr ⟨h.choose_spec.choose, h1⟩)

/-- Exact membership characterization of `roUnembedName P σ`. -/
theorem mem_roUnembedName (P : ForcingPoset M.carrier) {σ w : ZFSet.{u}} :
    w ∈ roUnembedName P σ ↔
      ∃ μ A p, ZFSet.pair μ A ∈ σ ∧ A ∈ (roPoset P).P ∧ p ∈ P.P ∧ p ∈ A ∧
        w = ZFSet.pair (roUnembedName P μ) p := by
  classical
  rw [roUnembedName, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨S, hS, hwS⟩
    obtain ⟨z, rfl⟩ := ZFSet.mem_range.mp hS
    split_ifs at hwS with h
    · obtain ⟨⟨p, hp⟩, rfl⟩ := ZFSet.mem_range.mp hwS
      obtain ⟨hpP, hpA⟩ := ZFSet.mem_sep.mp hp
      exact ⟨h.choose, h.choose_spec.choose, p,
        h.choose_spec.choose_spec.1 ▸ z.property, h.choose_spec.choose_spec.2,
        hpP, hpA, rfl⟩
    · exact (ZFSet.notMem_empty w hwS).elim
  · rintro ⟨μ, A, p, hμA, hA, hpP, hpA, rfl⟩
    have h : ∃ μ' A', ZFSet.pair μ A = ZFSet.pair μ' A' ∧ A' ∈ (roPoset P).P :=
      ⟨μ, A, rfl, hA⟩
    refine ⟨ZFSet.range fun q : ZFSet.sep (fun q ↦ q ∈ h.choose_spec.choose) P.P ↦
        ZFSet.pair (roUnembedName P h.choose) q.val,
      ZFSet.mem_range.mpr ⟨⟨ZFSet.pair μ A, hμA⟩, by simp only [dite_eq_left h]⟩, ?_⟩
    obtain ⟨hμe, hAe⟩ := ZFSet.pair_inj.mp h.choose_spec.choose_spec.1
    refine ZFSet.mem_range.mpr ⟨⟨p, ZFSet.mem_sep.mpr ⟨hpP, hAe ▸ hpA⟩⟩, ?_⟩
    exact congrArg (fun x ↦ ZFSet.pair (roUnembedName P x) p) hμe.symm

/-- `roUnembedName P σ` is a valid `P.P`-name whenever `σ` is a `(roPoset P).P`-name. -/
theorem roUnembedName_isName (P : ForcingPoset M.carrier) {σ : ZFSet.{u}}
    (hσ : IsName (roPoset P).P σ) : IsName P.P (roUnembedName P σ) := by
  induction hr : σ.rank using WellFoundedLT.induction generalizing σ with
  | ind α ih =>
    refine isName_iff.mpr fun w hw ↦ ?_
    obtain ⟨μ, A, p, hμA, _, hpP, _, rfl⟩ := (mem_roUnembedName P).mp hw
    have hμn := (hσ.of_pair_mem hμA).1
    have hlt : μ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨A, hμA⟩)
    exact ⟨roUnembedName P μ, p, rfl, hpP, ih μ.rank hlt hμn rfl⟩

/-- `val G (roUnembedName P σ) = val (roFilter P G) σ` for every `P`-generic `G`. -/
theorem val_roUnembedName (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {σ : ZFSet.{u}} (hσ : IsName (roPoset P).P σ) :
    val G (roUnembedName P σ) = val (roFilter P G) σ := by
  induction hr : σ.rank using WellFoundedLT.induction generalizing σ with
  | ind α ih =>
    refine ZFSet.ext fun x ↦ ?_
    rw [mem_val, mem_val]
    constructor
    · rintro ⟨w, p, hwp, hpG, rfl⟩
      obtain ⟨μ, A, p', hμA, hA, _, hp'A, hpeq⟩ := (mem_roUnembedName P).mp hwp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
      have hμn := (hσ.of_pair_mem hμA).1
      have hlt : μ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨A, hμA⟩)
      exact ⟨μ, A, hμA, ⟨hA, p, hpG, hp'A⟩, (ih μ.rank hlt hμn rfl).symm⟩
    · rintro ⟨μ, A, hμA, hAF, rfl⟩
      obtain ⟨hA, p, hpG, hpA⟩ := hAF
      have hμn := (hσ.of_pair_mem hμA).1
      have hlt : μ.rank < α := hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨A, hμA⟩)
      exact ⟨roUnembedName P μ, p,
        (mem_roUnembedName P).mpr ⟨μ, A, p, hμA, hA, hG.subset hpG, hpA, rfl⟩,
        hpG, ih μ.rank hlt hμn rfl⟩

/-- Finite-depth approximation table for `roUnembedName P` inside `M.carrier`. -/
private def IsRoUnembedApprox (P : ForcingPoset M.carrier) (F : ZFSet.{u}) : Prop :=
  IsFunction F ∧ (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
    ∀ x ∈ dom F, ∀ w, w ∈ apply F x ↔
      ∃ σ ∈ dom x, ∃ A ∈ (roPoset P).P, ∃ p ∈ P.P,
        ZFSet.pair σ A ∈ x ∧ p ∈ A ∧ w = ZFSet.pair (apply F σ) p

private theorem definable1_isRoUnembedApprox (P : ForcingPoset M.carrier) :
    Definable1 M.carrier (IsRoUnembedApprox P) := by
  have _ := P.P_mem; have _ := (roPoset P).P_mem
  have h : Definable1 M.carrier fun F ↦
      (∀ z ∈ F, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, z = ZFSet.pair a b) ∧
      (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
        ZFSet.pair a b₁ ∈ F → ZFSet.pair a b₂ ∈ F → b₁ = b₂) ∧
      (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
      ∀ x ∈ dom F, ∀ w ∈ M.carrier, w ∈ apply F x ↔
        ∃ σ ∈ dom x, ∃ A ∈ (roPoset P).P, ∃ p ∈ P.P,
          ZFSet.pair σ A ∈ x ∧ p ∈ A ∧ w = ZFSet.pair (apply F σ) p := by
    zfdef [def_app, app_mem, def_dom_eq, dom_mem]
  exact h.of_iff fun ρ hρ ↦ by
    have hfn : ((∀ z ∈ ρ 0, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, z = ZFSet.pair a b) ∧
        (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
          ZFSet.pair a b₁ ∈ ρ 0 → ZFSet.pair a b₂ ∈ ρ 0 → b₁ = b₂)) ↔
        IsFunction (ρ 0) :=
      ⟨fun ⟨h1, h2⟩ ↦
        ⟨fun z hz ↦ let ⟨a, _, b, _, he⟩ := h1 z hz; ⟨a, b, he⟩,
         fun a b₁ b₂ h₁ h₂ ↦
          h2 a (TransitiveModel.trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨b₁, h₁⟩))
            b₁ (TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, h₁⟩))
            b₂ (TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, h₂⟩)) h₁ h₂⟩,
       fun ⟨h1, h2⟩ ↦
        ⟨fun z hz ↦ by
            obtain ⟨a, b, he⟩ := h1 z hz
            exact ⟨a, TransitiveModel.trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨b, he ▸ hz⟩),
              b, TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, he ▸ hz⟩), he⟩,
         fun a _ b₁ _ b₂ _ h₁ h₂ ↦ h2 a b₁ b₂ h₁ h₂⟩⟩
    dsimp only at hfn ⊢
    change (_ ∧ _ ∧ _) ↔ IsFunction (ρ 0) ∧ _
    refine and_assoc.symm.trans (and_congr hfn ?_)
    refine and_congr_right fun _ ↦ forall₂_congr fun x hx ↦ ?_
    have hxm := TransitiveModel.trans (dom_mem (hρ 0)) hx
    have haxm := apply_mem (hρ 0) hxm
    constructor
    · intro hall w
      by_cases hw : w ∈ M.carrier
      · exact hall w hw
      · refine ⟨fun h1 ↦ (hw (TransitiveModel.trans haxm h1)).elim, ?_⟩
        rintro ⟨σ, hσd, A, _, p, hp, -, -, rfl⟩
        exact (hw (pair_mem (apply_mem (hρ 0) (TransitiveModel.trans (dom_mem hxm) hσd))
          (TransitiveModel.trans P.P_mem hp))).elim
    · intro hall w _; exact hall w

/-- `roUnembedName P σ ∈ M.carrier` whenever `σ ∈ M.carrier`. -/
theorem roUnembedName_mem (P : ForcingPoset M.carrier) {σ : ZFSet.{u}} (hσM : σ ∈ M.carrier) :
    roUnembedName P σ ∈ M.carrier := by
  have hAgree : ∀ F, IsRoUnembedApprox P F → ∀ x ∈ dom F, apply F x = roUnembedName P x := by
    intro F hF x hx
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      refine ZFSet.ext fun w ↦ ?_
      rw [hF.2.2 x hx w, mem_roUnembedName P]
      constructor
      · rintro ⟨σ', hσd, A, hA, p, hp, hσA, hpA, rfl⟩
        rw [ih σ'.rank (hr ▸ rank_lt_of_mem_dom hσd) σ' (hF.2.1 x hx σ' hσd) rfl]
        exact ⟨σ', A, p, hσA, hA, hp, hpA, rfl⟩
      · rintro ⟨σ', A, p, hσA, hA, hp, hpA, rfl⟩
        have hσd : σ' ∈ dom x := mem_dom.mpr ⟨A, hσA⟩
        rw [← ih σ'.rank (hr ▸ rank_lt_of_mem_dom hσd) σ' (hF.2.1 x hx σ' hσd) rfl]
        exact ⟨σ', hσd, A, hA, p, hp, hσA, hpA, rfl⟩
  have hAD := definable1_isRoUnembedApprox P
  suffices hEx : ∀ x ∈ M.carrier, ∃ F ∈ M.carrier, IsRoUnembedApprox P F ∧ x ∈ dom F by
    obtain ⟨F, hFM, hF, hd⟩ := hEx σ hσM
    rw [← hAgree F hF σ hd]
    exact apply_mem hFM hσM
  intro x hxM
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    have hD : Definable2 M.carrier fun y F ↦ IsRoUnembedApprox P F ∧ y ∈ dom F := by
      zfdef [hAD, def_dom_eq, dom_mem]
    have hex_y : ∀ y ∈ dom x, ∃ F ∈ M.carrier, IsRoUnembedApprox P F ∧ y ∈ dom F := fun y hy ↦
      ih y.rank (hr ▸ rank_lt_of_mem_dom hy) y (TransitiveModel.trans (dom_mem hxM) hy) rfl
    obtain ⟨S₀, hS₀M, hS₀⟩ := collection_of_definable hD (dom_mem hxM) hex_y
    let S := ZFSet.sep (IsRoUnembedApprox P) S₀
    have hSM : S ∈ M.carrier := sep_mem_of_definable hAD hS₀M
    have hS : ∀ x₁ ∈ dom x, ∃ F ∈ S, IsRoUnembedApprox P F ∧ x₁ ∈ dom F := fun x₁ hx₁ ↦ by
      obtain ⟨F, hFS, hFA, hxd⟩ := hS₀ x₁ hx₁
      exact ⟨F, ZFSet.mem_sep.mpr ⟨hFS, hFA⟩, hFA, hxd⟩
    let F₀ := ZFSet.sUnion S
    have hF₀m : F₀ ∈ M.carrier := sUnion_mem hSM
    have hF₀_val : ∀ F ∈ S, IsRoUnembedApprox P F := fun F hFS ↦ (ZFSet.mem_sep.mp hFS).2
    have hF₀_agree : ∀ F₁ ∈ S, ∀ F₂ ∈ S, ∀ y ∈ dom F₁, y ∈ dom F₂ →
        apply F₁ y = apply F₂ y := fun F₁ h₁ F₂ h₂ y hy₁ hy₂ ↦
      (hAgree F₁ (hF₀_val F₁ h₁) y hy₁).trans (hAgree F₂ (hF₀_val F₂ h₂) y hy₂).symm
    have hF₀_fn : IsFunction F₀ := by
      refine ⟨fun z hz ↦ by
          obtain ⟨F, hFS, hzF⟩ := ZFSet.mem_sUnion.mp hz
          exact (hF₀_val F hFS).1.1 z hzF,
        fun a b₁ b₂ h₁ h₂ ↦ by
          obtain ⟨F₁, hF₁S, h1F⟩ := ZFSet.mem_sUnion.mp h₁
          obtain ⟨F₂, hF₂S, h2F⟩ := ZFSet.mem_sUnion.mp h₂
          have e1 := (apply_eq_of_mem (hF₀_val F₁ hF₁S).1 h1F).symm
          have e2 := (apply_eq_of_mem (hF₀_val F₂ hF₂S).1 h2F).symm
          rw [e1, e2]
          exact hF₀_agree F₁ hF₁S F₂ hF₂S a (mem_dom.mpr ⟨b₁, h1F⟩) (mem_dom.mpr ⟨b₂, h2F⟩)⟩
    have hdom_F₀ : ∀ F ∈ S, ∀ y ∈ dom F, y ∈ dom F₀ ∧ apply F₀ y = apply F y :=
      fun F hFS y hy ↦ by
        have hp := pair_apply_mem (hF₀_val F hFS).1 hy
        have hp₀ : ZFSet.pair y (apply F y) ∈ F₀ := ZFSet.mem_sUnion.mpr ⟨F, hFS, hp⟩
        exact ⟨mem_dom.mpr ⟨_, hp₀⟩, apply_eq_of_mem hF₀_fn hp₀⟩
    have hF₀_app : IsRoUnembedApprox P F₀ :=
      ⟨hF₀_fn, fun y hy σ' hσd ↦ by
          obtain ⟨w, hw⟩ := mem_dom.mp hy
          obtain ⟨F, hFS, hwF⟩ := ZFSet.mem_sUnion.mp hw
          exact (hdom_F₀ F hFS σ' ((hF₀_val F hFS).2.1 y (mem_dom.mpr ⟨w, hwF⟩) σ' hσd)).1,
       fun y hy w ↦ by
          obtain ⟨v, hv⟩ := mem_dom.mp hy
          obtain ⟨F, hFS, hvF⟩ := ZFSet.mem_sUnion.mp hv
          have hyF := mem_dom.mpr ⟨v, hvF⟩
          rw [(hdom_F₀ F hFS y hyF).2, (hF₀_val F hFS).2.2 y hyF w]
          refine exists_congr fun σ' ↦ and_congr_right fun hσd ↦
            exists_congr fun A ↦ and_congr_right fun _ ↦
            exists_congr fun p ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
          rw [(hdom_F₀ F hFS σ' ((hF₀_val F hFS).2.1 y hyF σ' hσd)).2]⟩
    by_cases hxd : x ∈ dom F₀
    · exact ⟨F₀, hF₀m, hF₀_app, hxd⟩
    · let val_x := ZFSet.sep (fun w ↦ ∃ σ' ∈ dom x, ∃ A ∈ (roPoset P).P, ∃ p ∈ P.P,
        ZFSet.pair σ' A ∈ x ∧ p ∈ A ∧ w = ZFSet.pair (apply F₀ σ') p)
        (ZFSet.prod (ran F₀) P.P)
      have hdom_x_sub : ∀ σ' ∈ dom x, σ' ∈ dom F₀ := fun σ' hσd ↦ by
        obtain ⟨F, hFS, _, hσF⟩ := hS σ' hσd
        exact (hdom_F₀ F hFS σ' hσF).1
      have hvx_m : val_x ∈ M.carrier := by
        have _ := hxM; have _ := hF₀m; have _ := P.P_mem; have _ := (roPoset P).P_mem
        exact sep_mem_of_definable (by zfdef [def_app, app_mem, def_dom_eq, dom_mem])
          (prod_mem (ran_mem hF₀m) P.P_mem)
      let F₁ := insert (ZFSet.pair x val_x) F₀
      have hF₁m : F₁ ∈ M.carrier := insert_mem (pair_mem hxM hvx_m) hF₀m
      have hF₁_fn : IsFunction F₁ :=
        ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
            (fun he ↦ ⟨x, val_x, he⟩) (hF₀_fn.1 z),
         fun a b₁ b₂ h₁ h₂ ↦ by
          rcases ZFSet.mem_insert_iff.mp h₁ with e1 | h1' <;>
          rcases ZFSet.mem_insert_iff.mp h₂ with e2 | h2'
          · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
          · exact (hxd ((ZFSet.pair_inj.mp e1).1 ▸ mem_dom.mpr ⟨b₂, h2'⟩)).elim
          · exact (hxd ((ZFSet.pair_inj.mp e2).1 ▸ mem_dom.mpr ⟨b₁, h1'⟩)).elim
          · exact hF₀_fn.2 a b₁ b₂ h1' h2'⟩
      have hdom_sub : ∀ y ∈ dom F₀, y ∈ dom F₁ ∧ apply F₁ y = apply F₀ y := fun y hy ↦ by
        have hp₀ := ZFSet.mem_insert_of_mem (x.pair val_x) (pair_apply_mem hF₀_fn hy)
        exact ⟨mem_dom.mpr ⟨_, hp₀⟩, apply_eq_of_mem hF₁_fn hp₀⟩
      have hF₁_app : IsRoUnembedApprox P F₁ :=
        ⟨hF₁_fn, fun y hy σ' hσd ↦ by
            obtain ⟨w, hw⟩ := mem_dom.mp hy
            rcases ZFSet.mem_insert_iff.mp hw with he | hw₀
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
              exact (hdom_sub σ' (hdom_x_sub σ' hσd)).1
            · exact (hdom_sub σ' (hF₀_app.2.1 y (mem_dom.mpr ⟨w, hw₀⟩) σ' hσd)).1,
         fun y hy w ↦ by
            obtain ⟨v, hv⟩ := mem_dom.mp hy
            rcases ZFSet.mem_insert_iff.mp hv with he | hv₀
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
              rw [apply_eq_of_mem hF₁_fn (ZFSet.mem_insert _ _)]
              simp only [val_x, ZFSet.mem_sep]
              constructor
              · rintro ⟨_, σ', hσd, A, hA, p, hp, hσA, hpA, rfl⟩
                exact ⟨σ', hσd, A, hA, p, hp, hσA, hpA,
                  by rw [(hdom_sub σ' (hdom_x_sub σ' hσd)).2]⟩
              · rintro ⟨σ', hσd, A, hA, p, hp, hσA, hpA, rfl⟩
                have hσ₀ := hdom_x_sub σ' hσd
                rw [(hdom_sub σ' hσ₀).2]
                exact ⟨ZFSet.pair_mem_prod.mpr
                  ⟨mem_ran.mpr ⟨σ', pair_apply_mem hF₀_fn hσ₀⟩, hp⟩,
                  σ', hσd, A, hA, p, hp, hσA, hpA, rfl⟩
            · have hy₀ := mem_dom.mpr ⟨v, hv₀⟩
              rw [(hdom_sub y hy₀).2, hF₀_app.2.2 y hy₀ w]
              refine exists_congr fun σ' ↦ and_congr_right fun hσd ↦
                exists_congr fun A ↦ and_congr_right fun _ ↦
                exists_congr fun p ↦ and_congr_right fun _ ↦
                and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
              rw [(hdom_sub σ' (hF₀_app.2.1 y hy₀ σ' hσd)).2]⟩
      exact ⟨F₁, hF₁m, hF₁_app, mem_dom.mpr ⟨val_x, ZFSet.mem_insert _ _⟩⟩

/-- Translate any `(roPoset P)`-name `τ` into an equivalent `(normPoset P)`-name
(exact inverse of `IndExtTreeRo.normToRoName`). -/
noncomputable def roToNormName (P : ForcingPoset M.carrier) (τ : ZFSet.{u}) : ZFSet.{u} :=
  roUnembedName (normPoset P) ((normToRoIso P).invEmb.mapName τ)

/-- `roToNormName P τ ∈ M.carrier` whenever `τ ∈ M.carrier`. -/
theorem roToNormName_mem (P : ForcingPoset M.carrier) {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier) :
    roToNormName P τ ∈ M.carrier :=
  roUnembedName_mem (normPoset P) ((normToRoIso P).invEmb.mapName_mem hτ)

/-- `roToNormName P τ` is a valid `(normPoset P).P`-name whenever `τ` is a
`(roPoset P).P`-name. -/
theorem roToNormName_isName (P : ForcingPoset M.carrier) {τ : ZFSet.{u}}
    (hτ : IsName (roPoset P).P τ) : IsName (normPoset P).P (roToNormName P τ) :=
  roUnembedName_isName (normPoset P) ((normToRoIso P).invEmb.isName_mapName hτ)

/-- `val (normFilter P G) (roToNormName P τ) = val (roFilter P G) τ`. -/
theorem val_roToNormName (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {τ : ZFSet.{u}} (hτ : IsName (roPoset P).P τ) :
    val (normFilter P G) (roToNormName P τ) = val (roFilter P G) τ := by
  have hpre : (normToRoIso P).invEmb.preimage (roFilter (normPoset P) (normFilter P G)) =
      roFilter P G := by
    ext B; constructor
    · rintro ⟨hB, hmem⟩
      have h1 := (normToRoIso P).toEmb.mono
      have hA : apply (normToRoIso P).invEmb.fn B ∈ (roPoset (normPoset P)).P :=
        (normToRoIso P).invEmb.apply_mem_P hB
      obtain ⟨_, x, ⟨p, hpG, rfl⟩, hxA⟩ := hmem
      have hleft : apply (normToRoIso P).toEmb.fn (apply (normToRoIso P).invEmb.fn B) = B :=
        (normToRoIso P).right_inv B hB
      have hpB : p ∈ B := by
        have hm := (mem_apply_normToRoIso P hA).mpr ⟨hG.subset hpG, hxA⟩
        rwa [hleft] at hm
      exact ⟨hB, p, hpG, hpB⟩
    · rintro ⟨hB, p, hpG, hpB⟩
      have hA : apply (normToRoIso P).invEmb.fn B ∈ (roPoset (normPoset P)).P :=
        (normToRoIso P).invEmb.apply_mem_P hB
      have hleft : apply (normToRoIso P).toEmb.fn (apply (normToRoIso P).invEmb.fn B) = B :=
        (normToRoIso P).right_inv B hB
      have hxA : normElem P.one p ∈ apply (normToRoIso P).invEmb.fn B :=
        ((mem_apply_normToRoIso P hA).mp (hleft.symm ▸ hpB)).2
      exact ⟨hB, hA, normElem P.one p, ⟨p, hpG, rfl⟩, hxA⟩
  rw [roToNormName, val_roUnembedName (normPoset P) (normFilter_generic hG)
      ((normToRoIso P).invEmb.isName_mapName hτ),
    (normToRoIso P).invEmb.val_mapName hτ, hpre]

end RoUnembed

/-! ### 2. `TraceCCC`, `|P_n| ≤ ℵ₁`, and prefix `CHIn` -/

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-- `TraceCCC` holds unconditionally in every stage-0 generic extension of any
stage carrying `R : TowerRO S`. -/
theorem traceCCC_of_towerRO {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) :
    TraceCCC (s.middle.extend (S.iters 0).poset hG₀).carrier c.X := by
  obtain ⟨hGr, hW_eq⟩ := Tools.ro_generic_of hG₀
  have htr := R.toReadTableTower.toStrongThetaTower.traceCCC (n := 0) hGr
  have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → TraceCCC W₁ c.X → TraceCCC W₂ c.X := by rintro _ _ _ _ rfl; exact id
  exact hcast hW_eq htr

/-- `(extraZeroLift s c n).P` has size at most `ℵ₁` in `s.middle.carrier`. -/
theorem extraZeroLift_size_aleph1In (s : WideSource.{u})
    (c : Construction s.ground.carrier) (n : ℕ) :
    HasInjectionIn s.middle.carrier (extraZeroLift s c n).P (aleph1In s.middle.carrier) := by
  have hCH := s.prepared.ch
  have hsub := subset_genericExtension _ s.generic.one_mem
  have hJ_sub : c.J ⊆ powersetIn s.middle.carrier rndBinSeqs.{u} := fun t ht ↦ by
    have hts := c.forest.sub ht
    have htm : t ∈ s.ground.carrier :=
      TransitiveModel.trans (M := s.ground.carrier) c.forest.mem ht
    exact (mem_powersetIn (M := s.middle.carrier) (rndBinSeqs_mem (M := s.middle.carrier))).mpr
      ⟨hsub htm, fun z hz ↦ (mem_sacksP.mp hts).2.1 hz⟩
  have hJ_pow : HasInjectionIn s.middle.carrier c.J
      (powersetIn s.middle.carrier rndBinSeqs.{u}) :=
    hasInjectionIn_of_subset (M := s.middle.carrier) (hsub c.forest.mem) hJ_sub
  have hrnd_cnt : HasInjectionIn s.middle.carrier rndBinSeqs.{u} ZFSet.omega.{u} := by
    obtain ⟨f, hfm, hinj⟩ := isCountableIn_finSeqs_omega (M := s.middle.carrier)
    exact hasInjectionIn_trans rndBinSeqs_mem
      (finSeqs_mem_of_mem (omega_mem (M := s.middle.carrier)))
      omega_mem (hasInjectionIn_of_subset rndBinSeqs_mem rndBinSeqs_subset_finSeqs)
      ⟨f, hfm, hinj⟩
  have hpow_le : HasInjectionIn s.middle.carrier
      (powersetIn s.middle.carrier rndBinSeqs.{u})
      (powersetIn s.middle.carrier ZFSet.omega.{u}) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn rndBinSeqs_mem omega_mem hrnd_cnt
  have hJ_size : HasInjectionIn s.middle.carrier c.J (aleph1In s.middle.carrier) :=
    hasInjectionIn_trans (hsub c.forest.mem) (powersetIn_mem rndBinSeqs_mem) aleph1In_mem
      hJ_pow (hasInjectionIn_trans (powersetIn_mem rndBinSeqs_mem)
        (powersetIn_mem omega_mem) aleph1In_mem hpow_le hCH)
  have hnm0 : zfNat.{u} n ∈ s.ground.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have hnm : zfNat.{u} n ∈ s.middle.carrier := hsub hnm0
  have hP_sub : (extraZeroLift s c n).P ⊆
      funsIn s.middle.carrier (zfNat n) c.J := fun a ha ↦
    (mem_funsIn hnm (hsub c.forest.mem)).mpr
      ⟨TransitiveModel.trans (extraZeroLift s c n).P_mem ha, c.forest.mem_power.mp ha⟩
  have hn_size : HasInjectionIn s.middle.carrier (zfNat n) ZFSet.omega.{u} :=
    hasInjectionIn_of_subset hnm fun _ h ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) h
  refine hasInjectionIn_trans (extraZeroLift s c n).P_mem
    (funsIn_mem hnm (hsub c.forest.mem))
    aleph1In_mem (hasInjectionIn_of_subset (extraZeroLift s c n).P_mem hP_sub) ?_
  have h1 := hasInjectionIn_funsIn_of_codomain hnm (hsub c.forest.mem) aleph1In_mem hJ_size
  have h2 := hasInjectionIn_funsIn_of_domain_inj hnm omega_mem aleph1In_mem
    (omega_subset_aleph1In (M := s.middle.carrier) (zfNat_mem_omega 0)) hn_size
  exact hasInjectionIn_trans (funsIn_mem hnm (hsub c.forest.mem))
    (funsIn_mem hnm aleph1In_mem) aleph1In_mem h1
    (hasInjectionIn_trans (funsIn_mem hnm aleph1In_mem)
      (funsIn_mem omega_mem aleph1In_mem) aleph1In_mem h2
      (hasInjectionIn_funsIn_omega_alephNat_of_ch hCH 0))

/-- Every `(S.iters n).poset.P` has size at most `ℵ₁` in `s.middle.carrier`. -/
theorem iter_size_aleph1In (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (n : ℕ) :
    HasInjectionIn s.middle.carrier (S.iters n).poset.P (aleph1In s.middle.carrier) :=
  CapturePatterns.size_product 1 (extraZeroLift s c n).P_mem
    (s.base.pool_mem (S.iters n).mem)
    (extraZeroLift_size_aleph1In s c n)
    (s.base.size_stage s.prepared.ch (s.length ▸ hδ))

/-- Every stage-0 extension preserves `CHIn` unconditionally. -/
theorem prefix_chIn_of_stage (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) :
    CHIn (s.middle.extend (S.iters 0).poset hG₀).carrier :=
  ccc_small_preserves_chIn (S.iters 0).poset (S.cccs 0)
    (iter_size_aleph1In S hδ 0) s.prepared.ch hG₀

/-! ### 3. Unconditional `pair_fan_ccc` for Laver-fan extensions -/

set_option linter.longDeclaration false in
/-- Extending a ccc `PairIter` by a `CaptureIteration.Table` row preserves `HasCCC`
unconditionally (by partitioning any antichain according to whether `δ ∈ dom u` and
its stem index `idx ∈ ω`, using `CaptureFan.Stem.inter` and `(L n).row_truth`). -/
theorem pair_fan_ccc {S : RemapStageData s c P_tag δ}
    (hδ : δ ∈ s.base.κ)
    {n : ℕ} {m U X y : ZFSet.{u}}
    (L : CaptureIteration.Table (normPoset (S.iters n).poset) m U X true)
    (htest_iff : ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le X true)
    (I' : PairIter s.base (extraZeroLift s c n)
      (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) (insert δ δ)) :
    HasCCC s.middle.carrier I'.poset := by
  have hres : restrict (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ =
      restrict (S.books n) δ := ZFSet.ext fun z ↦ by
    rw [mem_restrict]; constructor
    · rintro ⟨hz, l, hl, w, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hz with h | h
      · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp h).1 ▸ hl)).elim
      · exact h
    · intro hz
      obtain ⟨_, l, hl, w, rfl⟩ := mem_restrict.mp hz
      exact ⟨ZFSet.mem_insert_of_mem _ hz, l, hl, w, rfl⟩
  have hlt_eq : ∀ l ∈ δ,
      apply (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) l = apply (S.books n) l :=
    fun l hl ↦ by
      have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
      have h2 : ZFSet.pair l (apply (S.books n) l) ∈
          restrict (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ := by
        rw [hres]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
      exact apply_eq_of_mem I'.fn (mem_restrict.mp h2).1
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have hP0_m : (S.iters n).poset.P ∈ s.middle.carrier := (S.iters n).poset.P_mem
  have hdom_d := def_mem_dom_fan (W := s.middle.carrier) hδM
  have hres_d := def_restrict_eq_fan (W := s.middle.carrier) hδM
  intro 𝒜 h𝒜m h𝒜anti
  let 𝒜₀ := ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
    ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧ δ ∉ dom u) 𝒜
  have h𝒜₀m : 𝒜₀ ∈ s.middle.carrier := by
    have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem I'.mem
    exact sep_mem_of_definable (by zfdef [hdom_d]) h𝒜m
  have h𝒜₀_cnt : IsCountableIn s.middle.carrier 𝒜₀ :=
    S.cccs n 𝒜₀ h𝒜₀m ⟨fun p hp ↦ by
        obtain ⟨_, a, ha, u, hu, rfl, hnd⟩ := ZFSet.mem_sep.mp hp
        refine ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ⟨(mem_pool.mp hu).mem,
          (mem_pool.mp hu).sub, (mem_pool.mp hu).fn,
          fun _ hl ↦ (ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound hl)).resolve_left
            fun h ↦ hnd (h ▸ hl),
          (mem_pool.mp hu).pattern⟩⟩,
      fun p hp q hq hne ⟨r, hr, hrp, hrq⟩ ↦ by
        obtain ⟨hp𝒜, a, ha, u, hu, rfl, hndu⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨hq𝒜, b, hb, v, hv, rfl, hndv⟩ := ZFSet.mem_sep.mp hq
        obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hr
        have hsub : δ ⊆ insert δ δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
        have hw' : w ∈ s.base.pool (insert δ δ) := mem_pool.mpr ((mem_pool.mp hw).mono hsub)
        have hle_lift : ∀ {x z : ZFSet.{u}}, x ∈ (extraZeroLift s c n).P →
            z ∈ s.base.pool (insert δ δ) → δ ∉ dom z →
            (S.iters n).poset.Le (ZFSet.pair d w) (ZFSet.pair x z) →
            I'.poset.Le (ZFSet.pair d w) (ZFSet.pair x z) := fun hx hz hnd hle ↦ by
          have hl := (S.iters n).le_iff.mp hle
          exact I'.le_iff.mpr ⟨hd, hw', hx, hz, hl.2.2.2.2.1, hl.2.2.2.2.2.1,
            fun l hld ↦ (pairTest_congr (hlt_eq l
              ((ZFSet.mem_insert_iff.mp ((mem_pool.mp hz).bound hld)).resolve_left
                fun h ↦ hnd (h ▸ hld)))).mpr (hl.2.2.2.2.2.2 l hld)⟩
        exact h𝒜anti.2 _ hp𝒜 _ hq𝒜 hne ⟨ZFSet.pair d w,
          ZFSet.pair_mem_prod.mpr ⟨hd, hw'⟩,
          hle_lift ha hu hndu hrp, hle_lift hb hv hndv hrq⟩⟩
  let spiece (st : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
      ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧ δ ∈ dom u ∧
        ∃ idx ∈ letters s.middle.carrier true, ∃ ξ ∈ aleph1In s.middle.carrier,
          apply u δ = ZFSet.pair idx ξ ∧ apply m idx = st) 𝒜
  have hsp_m : ∀ st ∈ finSeqs ZFSet.omega.{u}, spiece st ∈ s.middle.carrier := fun st hst ↦ by
    have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem I'.mem
    have _ : letters s.middle.carrier true ∈ s.middle.carrier :=
      letters_mem (V := s.middle.carrier) (wide := true)
    have _ : aleph1In s.middle.carrier ∈ s.middle.carrier := aleph1In_mem
    have _ := L.numbering.mem
    have _ : st ∈ s.middle.carrier :=
      TransitiveModel.trans (finSeqs_mem_of_mem (omega_mem (M := s.middle.carrier))) hst
    exact sep_mem_of_definable (by zfdef [hdom_d, def_app, app_mem]) h𝒜m
  have hsp_cnt : ∀ st ∈ finSeqs ZFSet.omega.{u},
      IsCountableIn s.middle.carrier (spiece st) := fun st hst ↦ by
    have hstm : st ∈ s.middle.carrier :=
      TransitiveModel.trans (finSeqs_mem_of_mem (omega_mem (M := s.middle.carrier))) hst
    let resP := ZFSet.sep (fun r ↦ ∃ a ∈ (extraZeroLift s c n).P,
      ∃ u ∈ s.base.pool (insert δ δ), ZFSet.pair a u ∈ spiece st ∧
        ∃ ur ∈ s.middle.carrier, ur = restrict u δ ∧ r = ZFSet.pair a ur) (S.iters n).poset.P
    have hresP_m : resP ∈ s.middle.carrier := by
      have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem I'.mem
      have _ := hsp_m st hst
      exact sep_mem_of_definable (by zfdef [hres_d]) hP0_m
    have hcompat_abs : ∀ {p₁ p₂}, p₁ ∈ spiece st → p₂ ∈ spiece st →
        ∀ {a₁ u₁ a₂ u₂}, p₁ = ZFSet.pair a₁ u₁ → p₂ = ZFSet.pair a₂ u₂ →
        (S.iters n).poset.Compat (ZFSet.pair a₁ (restrict u₁ δ))
          (ZFSet.pair a₂ (restrict u₂ δ)) → p₁ = p₂ := by
      intro p₁ p₂ hp₁ hp₂ a₁ u₁ a₂ u₂ h1 h2 ⟨q₀, hq₀, hq₁, hq₂⟩
      subst h1 h2
      obtain ⟨hp₁𝒜, _, ha₁, _, hu₁, he₁_p, _, idx₁, hi₁, ξ₁, hξ₁, happ₁, hst₁⟩ :=
        ZFSet.mem_sep.mp hp₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁_p
      obtain ⟨hp₂𝒜, _, ha₂, _, hu₂, he₂_p, _, idx₂, hi₂, ξ₂, hξ₂, happ₂, hst₂⟩ :=
        ZFSet.mem_sep.mp hp₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂_p
      obtain ⟨G, hG, hq₀G⟩ := exists_generic s.middle (S.iters n).poset hq₀
      have hGn := normFilter_generic hG
      have hT1_st := L.tree hGn hi₁ hξ₁
      have hT2_st := L.tree hGn hi₂ hξ₂
      have hT2_st' : (L.fan.system hGn).Stem
          (val (normFilter (S.iters n).poset G) (apply X (ZFSet.pair idx₂ ξ₂)))
          (apply m idx₁) := by rw [hst₁, ← hst₂]; exact hT2_st.2
      have hT3_P := (hT1_st.2.inter hT1_st.1 hT2_st' hT2_st.1).1
      obtain ⟨e₃, he₃, he₃_val⟩ := L.entry hGn hT3_P
      have he₁' : ZFSet.pair idx₁ ξ₁ ∈ entries s.middle.carrier true :=
        ZFSet.pair_mem_prod.mpr ⟨hi₁, hξ₁⟩
      have he₂' : ZFSet.pair idx₂ ξ₂ ∈ entries s.middle.carrier true :=
        ZFSet.pair_mem_prod.mpr ⟨hi₂, hξ₂⟩
      obtain ⟨x₁, ⟨p₁', hp₁'G, rfl⟩, hxr₁⟩ := (L.row_truth hGn he₃ he₁').mp
        (by rw [he₃_val]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).1)
      obtain ⟨x₂, ⟨p₂', hp₂'G, rfl⟩, hxr₂⟩ := (L.row_truth hGn he₃ he₂').mp
        (by rw [he₃_val]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      obtain ⟨q₁, hq₁G, hq₁1, hq₁2⟩ := hG.directed hp₁'G hp₂'G
      obtain ⟨q₂, hq₂G, hq₂q, hq₂0⟩ := hG.directed hq₁G hq₀G
      obtain ⟨c₁, hc₁, w₁, hw₁, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq₂G)
      have hmono : ∀ (p eb : ZFSet.{u}), p ∈ (S.iters n).poset.P →
          (S.iters n).poset.Le (ZFSet.pair c₁ w₁) p →
          eb ∈ entries s.middle.carrier true →
          ZFSet.pair (normElem (S.iters n).poset.one p) (ZFSet.pair e₃ eb) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le X true →
          PairTest (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ c₁ w₁ e₃ eb :=
        fun p eb hp hle heb hr ↦ (htest_iff c₁ hc₁ w₁ hw₁ e₃ he₃ eb heb).mpr
          ((L.row_iff (mem_normDom.mpr ⟨_, hG.subset hq₂G, rfl⟩) he₃ heb).mpr fun G' hG' hm ↦
            (L.row_iff (mem_normDom.mpr ⟨_, hp, rfl⟩) he₃ heb).mp hr G' hG'
              (hG'.upward hm (mem_normDom.mpr ⟨_, hp, rfl⟩)
                ((normPoset_le (hG.subset hq₂G) hp).mpr hle)))
      have hle1 := le_insert_of_pairTest_iet (S.iters n) I' hδ (fun l hl ↦ hlt_eq l hl)
        hc₁ hw₁ ha₁ hu₁ he₃ (hq₂0.trans hq₁)
        (fun _ ↦ happ₁ ▸ hmono _ _ (hG.subset hp₁'G) (hq₂q.trans hq₁1) he₁' hxr₁)
      have hle2 := le_insert_of_pairTest_iet (S.iters n) I' hδ (fun l hl ↦ hlt_eq l hl)
        hc₁ hw₁ ha₂ hu₂ he₃ (hq₂0.trans hq₂)
        (fun _ ↦ happ₂ ▸ hmono _ _ (hG.subset hp₂'G) (hq₂q.trans hq₁2) he₂' hxr₂)
      by_contra hne
      exact h𝒜anti.2 _ hp₁𝒜 _ hp₂𝒜 hne
        ⟨ZFSet.pair c₁ (insert (ZFSet.pair δ e₃) w₁),
          ZFSet.pair_mem_prod.mpr ⟨hc₁, mem_pool.mpr
            (PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hw₁) he₃)⟩, hle1, hle2⟩
    have hres_anti : (S.iters n).poset.IsAntichain resP :=
      ⟨ZFSet.sep_subset, fun r₁ hr₁ r₂ hr₂ hne hc ↦ by
        obtain ⟨_, a₁, _, u₁, _, hp₁, _, _, rfl, rfl⟩ := ZFSet.mem_sep.mp hr₁
        obtain ⟨_, a₂, _, u₂, _, hp₂, _, _, rfl, rfl⟩ := ZFSet.mem_sep.mp hr₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hcompat_abs hp₁ hp₂ rfl rfl hc)
        exact hne rfl⟩
    have hres_cnt := S.cccs n resP hresP_m hres_anti
    let inj := ZFSet.pairSep (fun p r ↦ ∃ a ∈ s.middle.carrier, ∃ u ∈ s.middle.carrier,
      ∃ ur ∈ s.middle.carrier, p = ZFSet.pair a u ∧ ur = restrict u δ ∧
      r = ZFSet.pair a ur) (spiece st) resP
    have hinj_m : inj ∈ s.middle.carrier := by
      have _ := hsp_m st hst; have _ := hresP_m
      exact pairSep_mem (by zfdef [hres_d]) (hsp_m st hst) hresP_m
    have hinj : IsInjection (spiece st) resP inj :=
      ⟨⟨Filling.pairSep_subset, fun p hp ↦ by
          obtain ⟨_, a, ha, u, hu, rfl, _⟩ := ZFSet.mem_sep.mp hp
          have hur : restrict u δ ∈ s.base.pool δ :=
            mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
          have haM := TransitiveModel.trans (extraZeroLift s c n).P_mem ha
          have huM := TransitiveModel.trans (s.base.pool_mem I'.mem) hu
          have hurM := TransitiveModel.trans (s.base.pool_mem (S.iters n).mem) hur
          have hr_in : ZFSet.pair a (restrict u δ) ∈ resP := ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩, a, ha, u, hu, hp, _, hurM, rfl, rfl⟩
          exact ⟨ZFSet.pair a (restrict u δ),
            Filling.pair_mem_pairSep.mpr ⟨hp, hr_in, a, haM, u, huM, _, hurM, rfl, rfl, rfl⟩,
            fun _ hr' ↦ by
              obtain ⟨_, _, _, _, _, _, _, _, hpe, hure, rfl⟩ := Filling.pair_mem_pairSep.mp hr'
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
              rw [hure]⟩⟩,
       fun p₁ hp₁ p₂ hp₂ r hr h1 h2 ↦ by
          obtain ⟨_, _, a₁, _, u₁, _, _, _, hpe₁, hure₁, hr₁⟩ := Filling.pair_mem_pairSep.mp h1
          obtain ⟨_, _, a₂, _, u₂, _, _, _, hpe₂, hure₂, hr₂⟩ := Filling.pair_mem_pairSep.mp h2
          rw [hure₁] at hr₁; rw [hure₂] at hr₂
          have hre : ZFSet.pair a₁ (restrict u₁ δ) = ZFSet.pair a₂ (restrict u₂ δ) :=
            hr₁.symm.trans hr₂
          have hrP := (ZFSet.mem_sep.mp hr).1
          rw [hr₁] at hrP
          exact hcompat_abs hp₁ hp₂ hpe₁ hpe₂ ⟨_, hrP, (S.iters n).poset.le_refl _ hrP,
            hre ▸ (S.iters n).poset.le_refl _ hrP⟩⟩
    exact hasInjectionIn_trans (hsp_m st hst) hresP_m omega_mem ⟨inj, hinj_m, hinj⟩ hres_cnt
  have hcov : 𝒜 = 𝒜₀ ∪ ZFSet.sUnion (ZFSet.sep (fun S ↦
      ∃ st ∈ finSeqs ZFSet.omega.{u}, S = spiece st) (powersetIn s.middle.carrier 𝒜)) := by
    refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
    · obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (h𝒜anti.1 hp)
      by_cases hδu : δ ∈ dom u
      · have he := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
          (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
        obtain ⟨idx, hidx, ξ, hξ, happ⟩ := ZFSet.mem_prod.mp he
        let st := apply m idx
        have hst : st ∈ finSeqs ZFSet.omega.{u} := L.numbering.stem_at idx
        refine ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨spiece st,
          ZFSet.mem_sep.mpr ⟨(mem_powersetIn h𝒜m).mpr ⟨hsp_m st hst, ZFSet.sep_subset⟩,
            st, hst, rfl⟩,
          ZFSet.mem_sep.mpr ⟨hp, a, ha, u, hu, rfl, hδu, idx, hidx, ξ, hξ, happ, rfl⟩⟩))
      · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨hp, a, ha, u, hu, rfl, hδu⟩))
    · rcases ZFSet.mem_union.mp hp with h | h
      · exact (ZFSet.mem_sep.mp h).1
      · obtain ⟨S, hS, hpS⟩ := ZFSet.mem_sUnion.mp h
        exact ((mem_powersetIn h𝒜m).mp (ZFSet.mem_sep.mp hS).1).2 hpS
  have hfam_m : ZFSet.sep (fun S ↦ ∃ st ∈ finSeqs ZFSet.omega.{u}, S = spiece st)
      (powersetIn s.middle.carrier 𝒜) ∈ s.middle.carrier := by
    have hsp_def : Definable2 s.middle.carrier fun S st ↦ S = spiece st := by
      have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem I'.mem
      have _ : letters s.middle.carrier true ∈ s.middle.carrier :=
      letters_mem (V := s.middle.carrier) (wide := true)
      have _ : aleph1In s.middle.carrier ∈ s.middle.carrier := aleph1In_mem
      have _ := L.numbering.mem
      have _ := h𝒜m
      have h : Definable2 s.middle.carrier fun S st ↦ ∀ p ∈ s.middle.carrier,
          p ∈ S ↔ p ∈ 𝒜 ∧ ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
            p = ZFSet.pair a u ∧ δ ∈ dom u ∧
            ∃ idx ∈ letters s.middle.carrier true, ∃ ξ ∈ aleph1In s.middle.carrier,
              apply u δ = ZFSet.pair idx ξ ∧ apply m idx = st := by
        zfdef [hdom_d, def_app, app_mem]
      exact h.of_iff fun ρ hρ ↦ by
        have hsm : spiece (ρ 1) ∈ s.middle.carrier := by
          have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem I'.mem
          have _ : letters s.middle.carrier true ∈ s.middle.carrier :=
            letters_mem (V := s.middle.carrier) (wide := true)
          have _ : aleph1In s.middle.carrier ∈ s.middle.carrier := aleph1In_mem
          have _ := L.numbering.mem
          have _ : ρ 1 ∈ s.middle.carrier := hρ 1
          exact sep_mem_of_definable (by zfdef [hdom_d, def_app, app_mem]) h𝒜m
        constructor
        · intro hall; exact ZFSet.ext fun p ↦ by
            by_cases hp : p ∈ s.middle.carrier
            · refine (hall p hp).trans ?_
              rw [show spiece (ρ 1) = ZFSet.sep _ 𝒜 from rfl, ZFSet.mem_sep]
            · exact ⟨fun h1 ↦ (hp (TransitiveModel.trans (hρ 0) h1)).elim,
                fun h1 ↦ (hp (TransitiveModel.trans hsm h1)).elim⟩
        · intro he p _; rw [he, ZFSet.mem_sep]
    have _ := finSeqs_mem_of_mem (omega_mem (M := s.middle.carrier))
    exact sep_mem_of_definable (by zfdef [hsp_def]) (powersetIn_mem h𝒜m)
  have hfam_cnt : IsCountableIn s.middle.carrier
      (ZFSet.sep (fun S ↦ ∃ st ∈ finSeqs ZFSet.omega.{u}, S = spiece st)
        (powersetIn s.middle.carrier 𝒜)) := by
    have hsp_def : Definable2 s.middle.carrier fun S st ↦ S = spiece st := by
      have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem I'.mem
      have _ : letters s.middle.carrier true ∈ s.middle.carrier :=
      letters_mem (V := s.middle.carrier) (wide := true)
      have _ : aleph1In s.middle.carrier ∈ s.middle.carrier := aleph1In_mem
      have _ := L.numbering.mem
      have _ := h𝒜m
      have h : Definable2 s.middle.carrier fun S st ↦ ∀ p ∈ s.middle.carrier,
          p ∈ S ↔ p ∈ 𝒜 ∧ ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
            p = ZFSet.pair a u ∧ δ ∈ dom u ∧
            ∃ idx ∈ letters s.middle.carrier true, ∃ ξ ∈ aleph1In s.middle.carrier,
              apply u δ = ZFSet.pair idx ξ ∧ apply m idx = st := by
        zfdef [hdom_d, def_app, app_mem]
      exact h.of_iff fun ρ hρ ↦ by
        have hsm : spiece (ρ 1) ∈ s.middle.carrier := by
          have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem I'.mem
          have _ : letters s.middle.carrier true ∈ s.middle.carrier :=
            letters_mem (V := s.middle.carrier) (wide := true)
          have _ : aleph1In s.middle.carrier ∈ s.middle.carrier := aleph1In_mem
          have _ := L.numbering.mem
          have _ : ρ 1 ∈ s.middle.carrier := hρ 1
          exact sep_mem_of_definable (by zfdef [hdom_d, def_app, app_mem]) h𝒜m
        constructor
        · intro hall; exact ZFSet.ext fun p ↦ by
            by_cases hp : p ∈ s.middle.carrier
            · refine (hall p hp).trans ?_
              rw [show spiece (ρ 1) = ZFSet.sep _ 𝒜 from rfl, ZFSet.mem_sep]
            · exact ⟨fun h1 ↦ (hp (TransitiveModel.trans (hρ 0) h1)).elim,
                fun h1 ↦ (hp (TransitiveModel.trans hsm h1)).elim⟩
        · intro he p _; rw [he, ZFSet.mem_sep]
    have hsp_surj : HasSurjectionIn s.middle.carrier (finSeqs ZFSet.omega.{u})
        (ZFSet.sep (fun S ↦ ∃ st ∈ finSeqs ZFSet.omega.{u}, S = spiece st)
          (powersetIn s.middle.carrier 𝒜)) := by
      let f := ZFSet.pairSep (fun st S ↦ S = spiece st) (finSeqs ZFSet.omega.{u})
        (ZFSet.sep (fun S ↦ ∃ st ∈ finSeqs ZFSet.omega.{u}, S = spiece st)
          (powersetIn s.middle.carrier 𝒜))
      have hfm : f ∈ s.middle.carrier := by
        exact pairSep_mem
          ((hsp_def.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl)
          (finSeqs_mem_of_mem omega_mem) hfam_m
      have hf_f : ZFSet.IsFunc (finSeqs ZFSet.omega.{u})
          (ZFSet.sep (fun S ↦ ∃ st ∈ finSeqs ZFSet.omega.{u}, S = spiece st)
            (powersetIn s.middle.carrier 𝒜)) f :=
        ⟨Filling.pairSep_subset, fun st hst ↦
          ⟨spiece st, Filling.pair_mem_pairSep.mpr ⟨hst,
            ZFSet.mem_sep.mpr ⟨(mem_powersetIn h𝒜m).mpr ⟨hsp_m st hst, ZFSet.sep_subset⟩,
              st, hst, rfl⟩, rfl⟩,
            fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
      exact ⟨f, hfm, hf_f, fun S hS ↦ by
        obtain ⟨_, st, hst, rfl⟩ := ZFSet.mem_sep.mp hS
        exact ⟨st, hst, Filling.pair_mem_pairSep.mpr ⟨hst, hS, rfl⟩⟩⟩
    obtain ⟨f, hfm, hff, hfs⟩ := hsp_surj
    obtain ⟨g, hgm, hg⟩ := isCountableIn_finSeqs_omega (M := s.middle.carrier)
    exact hasInjectionIn_trans hfam_m (finSeqs_mem_of_mem omega_mem) omega_mem
      (hasInjectionIn_of_hasSurjectionIn hfam_m
        (finSeqs_mem_of_mem (omega_mem (M := s.middle.carrier)))
        ⟨f, hfm, hff, hfs⟩)
      ⟨g, hgm, hg⟩
  have hU_cnt : IsCountableIn s.middle.carrier
      (ZFSet.sUnion (ZFSet.sep (fun S ↦ ∃ st ∈ finSeqs ZFSet.omega.{u}, S = spiece st)
        (powersetIn s.middle.carrier 𝒜))) :=
    isCountableIn_sUnion_of_isCountableIn hfam_m hfam_cnt fun S hS ↦ by
      obtain ⟨_, st, hst, rfl⟩ := ZFSet.mem_sep.mp hS
      exact hsp_cnt st hst
  rw [hcov]
  exact isCountableIn_union h𝒜₀m (sUnion_mem hfam_m) h𝒜₀_cnt hU_cnt

/-! ### 4. `hanswers_top` at `δ = ∅` and limit ordinals -/

/-- Unconditional `hanswers_top` at `δ = ∅` and at every nonzero limit ordinal `δ`
carrying `hbook_δ`. -/
theorem answers_top_of_zero_or_limit (S : RemapStageData s c P_tag δ)
    (hδ0 : δ ∈ s.ground.carrier)
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    (hzl : δ = ∅ ∨ ∀ j ∈ δ, insert j j ∈ δ) :
    ∀ n, ∀ m', ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m',
      m' ⊆ δ → PairIter.Answers J (S.iters n) := by
  intro n m' J hmj
  have hSafeK : (S.iters n).Safe :=
    pair_safe_of_book_in_earlier (M₀ := s.ground) s.generic isOrdinal_aleph2In
      (hi := hδ0) (S.iters n).sub (S.iters n) (hbook_δ n) (S.cccs n)
  by_cases heq : m' = δ
  · subst heq
    have hJK : J.poset = (S.iters n).poset := rfl
    exact PairIter.answers_self (S.iters n) hSafeK
  · rcases hzl with rfl | hlim
    · exact (heq (ZFSet.ext fun x ↦
        ⟨fun hx ↦ hmj hx, fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩)).elim
    · have hmd : m' ∈ δ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous J.ord (S.iters n).ord with h | h | h
        · exact h
        · exact (heq h).elim
        · exact (ZFSet.mem_irrefl δ (hmj h)).elim
      have hSafe_ih : ∀ j, ∀ hj : j ∈ δ, ((S.iters n).stage j hj).Safe := fun j hj ↦ by
        have hjM : j ∈ s.middle.carrier :=
          TransitiveModel.trans s.base.sys.coords ((S.iters n).sub hj)
        have hj0 : j ∈ s.ground.carrier :=
          (isOrdinal_mem_genericExtension_iff s.generic ((S.iters n).ord.mem hj)).mp hjM
        exact pair_safe_of_book_in_earlier (M₀ := s.ground) s.generic isOrdinal_aleph2In
          (hi := hj0)
          (fun _ h ↦ (S.iters n).sub ((S.iters n).ord.isTransitive j hj h))
          ((S.iters n).stage j hj)
          (S.books_earlier n j hj hj0)
          (pairIter_stage_ccc_of_ccc (S.iters n) hj (S.cccs n))
      exact PairIter.PairMixing.limit_answers (S.mix n) hlim J hmd hSafeK hSafe_ih (S.answers n)

/-! ### 5. `graphStageReq`, nice-name mixing, and `exists_base_ultra_name` -/

/-- `CaptureFormula.Stage CaptureFormula.graph` wrapped as a
`CaptureIteration.Requirement` (so `forced_term` and `forced_iff` apply directly). -/
def graphStageReq : CaptureIteration.Requirement.{u} where
  test V _ U Z j W := CaptureFormula.Stage CaptureFormula.graph V U Z j W
  uniform := CaptureFormula.stage CaptureFormula.graph

section UltraNice

variable {M : CTM.{u}}

/-- Canonical set of nice `P`-names for subsets of `powersetIn M[G] ω` (ultrafilters on `ω`):
subsets of `niceSubNames P ω × P.P`. -/
def ultraNiceNames (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  powersetIn M.carrier (ZFSet.prod (niceSubNames P ZFSet.omega.{u}) P.P)

/-- `ultraNiceNames P ∈ M.carrier`. -/
theorem ultraNiceNames_mem (P : ForcingPoset M.carrier) : ultraNiceNames P ∈ M.carrier :=
  powersetIn_mem (prod_mem (niceSubNames_mem P omega_mem) P.P_mem)

/-- Every element of `ultraNiceNames P` is a valid `P`-name in `M.carrier`. -/
theorem isName_of_mem_ultraNiceNames {P : ForcingPoset M.carrier} {σ : ZFSet.{u}}
    (hσ : σ ∈ ultraNiceNames P) : σ ∈ M.carrier ∧ IsName P.P σ := by
  have hnn := niceSubNames_mem P (omega_mem (M := M.carrier))
  obtain ⟨hσm, hσs⟩ := (mem_powersetIn (prod_mem hnn P.P_mem)).mp hσ
  refine ⟨hσm, isName_iff.mpr fun z hz ↦ ?_⟩
  obtain ⟨τ, hτ, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hσs hz)
  exact ⟨τ, p, rfl, hp, (isName_of_mem_niceSubNames omega_mem hτ).2⟩

/-- Mix a family of `ultraNiceNames P` along a maximal antichain `A ⊆ P.P` into a
single nice name `τ ∈ ultraNiceNames P` agreeing with `σ_map p` whenever `p ∈ A ∩ G`. -/
theorem mix_ultraNiceNames (P : ForcingPoset M.carrier) {A : ZFSet.{u}}
    (hAm : A ∈ M.carrier) (hA_ac : P.IsAntichain A)
    {σ_map : ZFSet.{u}} (hσ_m : σ_map ∈ M.carrier)
    (hσ_f : ZFSet.IsFunc A (ultraNiceNames P) σ_map) :
    ∃ τ ∈ ultraNiceNames P, ∀ p ∈ A, ∀ G, ∀ _hG : IsGeneric P G,
      p ∈ G → val G τ = val G (apply σ_map p) := by
  have hnn := niceSubNames_mem P (omega_mem (M := M.carrier))
  let τ := ZFSet.sep (fun z ↦ ∃ c ∈ niceSubNames P ZFSet.omega.{u},
    ∃ r ∈ P.P, z = ZFSet.pair c r ∧
      ∃ p ∈ A, P.Le r p ∧ ∃ s ∈ P.P, ZFSet.pair c s ∈ apply σ_map p ∧ P.Le r s)
    (ZFSet.prod (niceSubNames P ZFSet.omega.{u}) P.P)
  have hτ_m : τ ∈ M.carrier := by
    have _ := hnn; have _ := P.P_mem; have _ := hAm; have _ := hσ_m
    have hle_d : Definable2 M.carrier P.Le := le_def P
    exact sep_mem_of_definable (by zfdef [hle_d, def_app, app_mem]) (prod_mem hnn P.P_mem)
  have hτ_in : τ ∈ ultraNiceNames P :=
    (mem_powersetIn (prod_mem hnn P.P_mem)).mpr ⟨hτ_m, ZFSet.sep_subset⟩
  refine ⟨τ, hτ_in, fun p hp G hG hpG ↦ ZFSet.ext fun x ↦ ?_⟩
  rw [mem_val, mem_val]
  constructor
  · rintro ⟨c, r, hcr, hrG, rfl⟩
    obtain ⟨_, _, _, _, _, he, p', hp'A, hrp', s', _, hcs, hrs'⟩ := ZFSet.mem_sep.mp hcr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have heq_p : p' = p := by
      by_contra hne
      obtain ⟨w, hwG, hwp, hwr⟩ := hG.directed hpG hrG
      exact hA_ac.2 p' hp'A p hp hne ⟨w, hG.subset hwG, hwr.trans hrp', hwp⟩
    subst heq_p
    exact ⟨c, s', hcs, hG.upward hrG hrs'.mem_right hrs', rfl⟩
  · rintro ⟨c, s', hcs, hs'G, rfl⟩
    have hσp := apply_mem_codomain hσ_f hp
    have hcs_sub := ((mem_powersetIn (prod_mem hnn P.P_mem)).mp hσp).2 hcs
    obtain ⟨hc_img, hs'P⟩ := ZFSet.pair_mem_prod.mp hcs_sub
    obtain ⟨r, hrG, hrp, hrs'⟩ := hG.directed hpG hs'G
    exact ⟨c, r, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hc_img, hG.subset hrG⟩,
       c, hc_img, r, hG.subset hrG, rfl, p, hp, hrp, s', hs'P, hcs, hrs'⟩,
      hrG, rfl⟩

end UltraNice

/-- Construct a single nice `(roPoset (st.stage.iters 0).poset)`-name `U_ro0`
forced by `1` to satisfy `Stage graph W₀ (val G₀ U_ro0) Z δ (val G₀ W_name)`
via `wide_serve_graph` and `mix_ultraNiceNames`. -/
theorem exists_base_ultra_name
    {S : RemapStageData s c P_tag δ} {S_cfg : ZFSet.{u}}
    (hb : CaptureFrame.Base s.middle.carrier c.X S_cfg)
    (D : CaptureFormula.Data s.middle.carrier S_cfg c.X
      (seeds s.middle.carrier c.X S_cfg))
    (P : CreatureQSet.Params s.middle.carrier)
    (hδ : δ ∈ s.base.κ)
    (hsec₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (hloc₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      CaptureTraces.Localizes s.middle.carrier (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (hloc_in₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S.iters 0).poset hG₀).carrier)
    {W_name : ZFSet.{u}} (hWn : Name (roPoset (S.iters 0).poset) W_name) :
    let P₀ := roPoset (S.iters 0).poset
    let Z := D.token (D.graphs P)
    ∃ U_ro0 ∈ ultraNiceNames P₀,
      Name P₀ U_ro0 ∧
      ∀ G₀, ∀ hG₀ : IsGeneric P₀ G₀,
        CaptureFormula.Stage CaptureFormula.graph (s.middle.extend P₀ hG₀).carrier
          (val G₀ U_ro0) Z δ (val G₀ W_name) := by
  intro P₀ Z
  have hωm : ZFSet.omega.{u} ∈ s.middle.carrier := omega_mem
  have hnn_ω : niceSubNames P₀ ZFSet.omega.{u} ∈ s.middle.carrier := niceSubNames_mem P₀ hωm
  have hnn_U : ultraNiceNames P₀ ∈ s.middle.carrier := ultraNiceNames_mem P₀
  have hZm : Z ∈ s.middle.carrier := D.token_mem (D.graphs_mem P)
  have hδm : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  let cZ := check P₀.one Z
  let cδ := check P₀.one δ
  have hcZn : Name P₀ cZ := ⟨check_mem P₀.one_mem hZm, isName_check P₀.one_mem_P Z⟩
  have hcδn : Name P₀ cδ := ⟨check_mem P₀.one_mem hδm, isName_check P₀.one_mem_P δ⟩
  let Q := ZFSet.sep (fun p ↦ ∃ σ ∈ ultraNiceNames P₀,
    graphStageReq.Forced s.middle.carrier P₀.P P₀.le p σ cZ cδ W_name) P₀.P
  have hQm : Q ∈ s.middle.carrier := by
    have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := hnn_U
    have _ := hcZn.mem; have _ := hcδn.mem; have _ := hWn.mem
    have hfd := (graphStageReq.forced_def (V := s.middle.carrier) 0 1 2 3 4 5 6).reindex
      (fun | 0 => 4 | 1 => 3 | 2 => 5 | 3 => 6 | 4 => 2 | 5 => 1 | _ => 0)
    have hfd' : DefinablePred s.middle.carrier fun ρ ↦
        graphStageReq.Forced s.middle.carrier (ρ (0 + 1 + 1 + 1 + 1)) (ρ (0 + 1 + 1 + 1))
          (ρ (0 + 1 + 1 + 1 + 1 + 1)) (ρ (1 + 1 + 1 + 1 + 1 + 1))
          (ρ (0 + 1 + 1)) (ρ (0 + 1)) (ρ 0) :=
      hfd.of_iff fun _ _ ↦ Iff.rfl
    have hspec : Definable2 s.middle.carrier fun p σ ↦
        graphStageReq.Forced s.middle.carrier P₀.P P₀.le p σ cZ cδ W_name := by
      have h : Definable2 s.middle.carrier fun p σ ↦
          ∃ P' ∈ s.middle.carrier, P' = P₀.P ∧
          ∃ le' ∈ s.middle.carrier, le' = P₀.le ∧
          ∃ cZ' ∈ s.middle.carrier, cZ' = cZ ∧
          ∃ cδ' ∈ s.middle.carrier, cδ' = cδ ∧
          ∃ W' ∈ s.middle.carrier, W' = W_name ∧
          graphStageReq.Forced s.middle.carrier P' le' p σ cZ' cδ' W' := by
        zfdef [hfd']
      exact h.of_iff fun ρ _ ↦
        ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, _, _, h5, hf⟩ ↦ by
            rw [h1, h2, h3, h4, h5] at hf; exact hf,
         fun hf ↦ ⟨_, P₀.P_mem, rfl, _, P₀.le_mem, rfl, _, hcZn.mem, rfl,
           _, hcδn.mem, rfl, _, hWn.mem, rfl, hf⟩⟩
    exact sep_mem_of_definable (by zfdef [hspec]) P₀.P_mem
  have hQ_dense : P₀.IsDense Q := fun p hp ↦ by
    obtain ⟨G₀, hG₀, hpG₀⟩ := exists_generic s.middle P₀ hp
    obtain ⟨hG_raw, -, hW_eq⟩ := Tools.roPreFilter_generic hG₀
    have hsub : s.middle.carrier ⊆ (s.middle.extend P₀ hG₀).carrier :=
      subset_genericExtension P₀ hG₀.one_mem
    have hccc_ro : HasCCC s.middle.carrier P₀ := Tools.ro_ccc (S.cccs 0)
    have h1 : aleph1In (s.middle.extend P₀ hG₀).carrier = aleph1In s.middle.carrier :=
      ccc_aleph1In_eq s.middle P₀ hccc_ro hG₀
    have hCH : CHIn (s.middle.extend P₀ hG₀).carrier := by
      have hch := prefix_chIn_of_stage S hδ hG_raw
      have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → CHIn W₁ → CHIn W₂ := by rintro _ _ _ _ rfl; exact id
      exact hcast hW_eq.symm hch
    have hsec : CaptureTraces.Sections (s.middle.extend P₀ hG₀).carrier c.X := by
      have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → CaptureTraces.Sections W₁ c.X → CaptureTraces.Sections W₂ c.X := by
        rintro _ _ _ _ rfl; exact id
      exact hcast hW_eq.symm (hsec₀ _ hG_raw)
    have hloc_c :
        CaptureTraces.Localizes s.middle.carrier (s.middle.extend P₀ hG₀).carrier c.X := by
      have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → CaptureTraces.Localizes s.middle.carrier W₁ c.X →
          CaptureTraces.Localizes s.middle.carrier W₂ c.X := by rintro _ _ _ _ rfl; exact id
      exact hcast hW_eq.symm (hloc₀ _ hG_raw)
    have hloc : LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
        s.middle.carrier (s.middle.extend P₀ hG₀).carrier := by
      have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
            s.middle.carrier W₁ →
          LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
            s.middle.carrier W₂ := by rintro _ _ _ _ rfl; exact id
      exact hcast hW_eq.symm (hloc_in₀ _ hG_raw)
    have hb' := hb.lift hsub
    have hgen := CaptureModels.generated hb hsub hsec
    have hcfg := hb'.localizes hsub hloc_c
    obtain ⟨U, hUm, hUu, hst⟩ :=
      D.serve_graph (j := δ) hsub h1 hgen (hgen ▸ hb'.frame hsec) (hgen ▸ hb'.stored hCH) hcfg
        (hWn.value hG₀) (CaptureIteration.Plan.valid P hsub h1 hloc)
    obtain ⟨σ₀, hσ₀m, hσ₀n, hσ₀val⟩ := hUm
    let σ' := ZFSet.sep (fun z ↦ ∃ τ ∈ niceSubNames P₀ ZFSet.omega.{u}, ∃ q ∈ P₀.P,
      z = ZFSet.pair τ q ∧ ForcesMem P₀ q τ σ₀) (ZFSet.prod (niceSubNames P₀ ZFSet.omega.{u}) P₀.P)
    have hσ'm : σ' ∈ s.middle.carrier := by
      have _ := hnn_ω; have _ := P₀.P_mem; have _ := hσ₀m
      have hfm := definable3_forcesMem P₀
      exact sep_mem_of_definable (by zfdef [hfm]) (prod_mem hnn_ω P₀.P_mem)
    have hσ'_in : σ' ∈ ultraNiceNames P₀ :=
      (mem_powersetIn (prod_mem hnn_ω P₀.P_mem)).mpr ⟨hσ'm, ZFSet.sep_subset⟩
    have hσ'_n : Name P₀ σ' :=
      ⟨(isName_of_mem_ultraNiceNames hσ'_in).1, (isName_of_mem_ultraNiceNames hσ'_in).2⟩
    have hσ'_val : val G₀ σ' = U := ZFSet.ext fun A ↦ by
      rw [mem_val]
      constructor
      · rintro ⟨τ, q, hτq, hqG, rfl⟩
        obtain ⟨_, τ', hτ', q', _, he, hf⟩ := ZFSet.mem_sep.mp hτq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨hτm, hτn⟩ := isName_of_mem_niceSubNames hωm hτ'
        rw [← hσ₀val]
        exact (truth_mem hG₀ hτm hσ₀m hτn hσ₀n).mpr ⟨q, hqG, hf⟩
      · intro hAU
        have hAp : A ∈ powersetIn (s.middle.extend P₀ hG₀).carrier ZFSet.omega.{u} :=
          hUu.sub hAU
        obtain ⟨τ, hτ, rfl⟩ := exists_niceSubName hG₀ hωm hAp
        obtain ⟨hτm, hτn⟩ := isName_of_mem_niceSubNames hωm hτ
        rw [← hσ₀val] at hAU
        obtain ⟨q, hqG, hf⟩ := (truth_mem hG₀ hτm hσ₀m hτn hσ₀n).mp hAU
        exact ⟨τ, q, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hτ, hG₀.subset hqG⟩, τ, hτ, q, hG₀.subset hqG, rfl, hf⟩,
          hqG, rfl⟩
    have hst' : graphStageReq.test (s.middle.extend P₀ hG₀).carrier
        (val G₀ σ') (val G₀ cZ) (val G₀ cδ) (val G₀ W_name) := by
      dsimp only [graphStageReq]
      rwa [hσ'_val, val_check hG₀.one_mem, val_check hG₀.one_mem]
    obtain ⟨q₁, hq₁G, hf⟩ := (graphStageReq.truth hσ'_n hcZn hcδn hWn hG₀).mp hst'
    obtain ⟨r, hrG, hrp, hrq₁⟩ := hG₀.directed hpG₀ hq₁G
    have hf' : graphStageReq.Forced s.middle.carrier P₀.P P₀.le r σ' cZ cδ W_name :=
      (graphStageReq.forced_iff hσ'_n hcZn hcδn hWn (hG₀.subset hrG)).mpr fun G₁ hG₁ hrG₁ ↦
        (graphStageReq.forced_iff hσ'_n hcZn hcδn hWn (hG₀.subset hq₁G)).mp hf G₁ hG₁
          (hG₁.upward hrG₁ (hG₀.subset hq₁G) hrq₁)
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hG₀.subset hrG, σ', hσ'_in, hf'⟩, hrp⟩
  obtain ⟨A, hA_anti, hA_sub, hA_max⟩ := exists_max_antichain_in_subset P₀ hQm ZFSet.sep_subset
  obtain ⟨hAm, hAac⟩ := (mem_antichainsIn P₀).mp hA_anti
  have hA_max' : ∀ q ∈ P₀.P, ∃ p ∈ A, P₀.Compat q p := fun q hq ↦ by
    obtain ⟨r, hrQ, hrq⟩ := hQ_dense q hq
    obtain ⟨p, hpA, w, hw, hwr, hwp⟩ := hA_max r hrQ
    exact ⟨p, hpA, w, hw, hwr.trans hrq, hwp⟩
  have hsel_d : Definable2 s.middle.carrier fun p σ ↦
      σ ∈ ultraNiceNames P₀ ∧
        graphStageReq.Forced s.middle.carrier P₀.P P₀.le p σ cZ cδ W_name := by
    have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := hnn_U
    have _ := hcZn.mem; have _ := hcδn.mem; have _ := hWn.mem
    have hfd := (graphStageReq.forced_def (V := s.middle.carrier) 0 1 2 3 4 5 6).reindex
      (fun | 0 => 4 | 1 => 3 | 2 => 5 | 3 => 6 | 4 => 2 | 5 => 1 | _ => 0)
    have hfd' : DefinablePred s.middle.carrier fun ρ ↦
        graphStageReq.Forced s.middle.carrier (ρ (0 + 1 + 1 + 1 + 1)) (ρ (0 + 1 + 1 + 1))
          (ρ (0 + 1 + 1 + 1 + 1 + 1)) (ρ (1 + 1 + 1 + 1 + 1 + 1))
          (ρ (0 + 1 + 1)) (ρ (0 + 1)) (ρ 0) :=
      hfd.of_iff fun _ _ ↦ Iff.rfl
    have h : Definable2 s.middle.carrier fun p σ ↦
        σ ∈ ultraNiceNames P₀ ∧
        ∃ P' ∈ s.middle.carrier, P' = P₀.P ∧
        ∃ le' ∈ s.middle.carrier, le' = P₀.le ∧
        ∃ cZ' ∈ s.middle.carrier, cZ' = cZ ∧
        ∃ cδ' ∈ s.middle.carrier, cδ' = cδ ∧
        ∃ W' ∈ s.middle.carrier, W' = W_name ∧
        graphStageReq.Forced s.middle.carrier P' le' p σ cZ' cδ' W' := by
      zfdef [hfd']
    exact h.of_iff fun ρ _ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, _, _, h5, hf⟩ ↦ by
          rw [h1, h2, h3, h4, h5] at hf; exact hf,
       fun hf ↦ ⟨_, P₀.P_mem, rfl, _, P₀.le_mem, rfl, _, hcZn.mem, rfl,
         _, hcδn.mem, rfl, _, hWn.mem, rfl, hf⟩⟩
  obtain ⟨σ_map, hσm_m, hσm_f, hσm_prop⟩ :=
    exists_selector_of_definable hAm hnn_U hsel_d fun p hp ↦
      let ⟨_, σ, hσ, hf⟩ := ZFSet.mem_sep.mp (hA_sub hp); ⟨σ, hσ, hσ, hf⟩
  obtain ⟨U_ro0, hU_in, hU_eq⟩ := mix_ultraNiceNames P₀ hAm hAac hσm_m hσm_f
  have hU_n : Name P₀ U_ro0 :=
    ⟨(isName_of_mem_ultraNiceNames hU_in).1, (isName_of_mem_ultraNiceNames hU_in).2⟩
  refine ⟨U_ro0, hU_in, hU_n, fun G₀ hG₀ ↦ ?_⟩
  have hD_A : P₀.IsDense (ZFSet.sep (fun q ↦ ∃ p ∈ A, P₀.Le q p) P₀.P) := fun q hq ↦ by
    obtain ⟨p, hpA, w, hw, hwq, hwp⟩ := hA_max' q hq
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, p, hpA, hwp⟩, hwq⟩
  have hDA_m : ZFSet.sep (fun q ↦ ∃ p ∈ A, P₀.Le q p) P₀.P ∈ s.middle.carrier := by
    have _ := hAm; have _ := P₀.P_mem; have hle_d : Definable2 s.middle.carrier P₀.Le := le_def P₀
    exact sep_mem_of_definable (by zfdef [hle_d]) P₀.P_mem
  obtain ⟨q, hqG, hqD⟩ := hG₀.meets_dense _ hDA_m hD_A
  obtain ⟨_, p, hpA, hqp⟩ := ZFSet.mem_sep.mp hqD
  have hpG : p ∈ G₀ := hG₀.upward hqG (hAac.1 hpA) hqp
  have hval_eq := hU_eq p hpA G₀ hG₀ hpG
  have hσp_n : Name P₀ (apply σ_map p) :=
    ⟨(isName_of_mem_ultraNiceNames (apply_mem_codomain hσm_f hpA)).1,
     (isName_of_mem_ultraNiceNames (apply_mem_codomain hσm_f hpA)).2⟩
  have hres := (graphStageReq.forced_iff hσp_n hcZn hcδn hWn (hAac.1 hpA)).mp
    (hσm_prop p hpA).2 G₀ hG₀ hpG
  dsimp only [graphStageReq] at hres
  rwa [← hval_eq, val_check hG₀.one_mem, val_check hG₀.one_mem] at hres

/-! ### 5b. Lifting `U_ro0` to the full coherent tower `U_ro : ℕ → ZFSet` -/

set_option linter.longDeclaration false in
/-- Lift a base stage-0 `roPoset`-ultrafilter name `U₀` into the complete coherent
family `U_ro : ℕ → ZFSet` satisfying `hUn`, `hfam`, `hLift`, `hLim`, `hext`, and
`htr` as required by `FanStepArgs` (exposing `hLift` explicitly!). -/
theorem lift_ultra_family_of_base
    {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {S_cfg : ZFSet.{u}} {U₀ : ZFSet.{u}}
    (hU₀n : Name (roPoset (S.iters 0).poset) U₀)
    (hU₀_ultra : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      Narrow.IsUltra (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier (val G₀ U₀))
    (hBase₀ : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      CaptureFrame.Base (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X S_cfg)
    (hMeas₀ : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      Measurable S_cfg
        (tests (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X S_cfg)
        (val G₀ U₀))
    (hsec₀ : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      CaptureTraces.Sections (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X) :
    ∃ (U_ro : ℕ → ZFSet.{u})
      (hUn : ∀ j, Name (roPoset (S.iters j).poset) (U_ro j))
      (hfam : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G,
        IsFamily (s.middle.extend (roPoset (S.iters j).poset) hG).carrier (val G (U_ro j))),
      U_ro 0 = U₀ ∧
      (∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G, ∀ k : ℕ,
        CaptureRank.Limits (familySystem ((hUn j).value hG) (hfam j G hG)) c.X (zfNat k)) ∧
      (∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (S.iters j).poset G₁,
        let G₀ := (S.emb 0 j).preimage G₁
        let hG₀ : IsGeneric (S.iters 0).poset G₀ := (S.emb 0 j).preimage_isGeneric
          (by simpa [Nat.zero_add] using hG₁)
        val (roFilter (S.iters j).poset G₁) (U_ro j) =
          familyLift (s.middle.extend (S.iters j).poset hG₁).carrier
            (val (roFilter (S.iters j).poset G₁) (iterZName S j))
            (pairOfUltraFam (s.middle.extend (S.iters 0).poset hG₀).carrier
              c.X (val (roFilter (S.iters 0).poset G₀) (U_ro 0)) j) j) ∧
      (∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
        ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
          projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
          let y := dropFirst n k (val G₁ (iterZName S (n + k)))
          LargeTransfer (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier
            (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier
            (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
            (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
            c.X y k) ∧
      (∀ n k, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters (n + k)).poset) G,
        ∀ t ∈ finSeqs ZFSet.omega.{u},
        ∀ A ∈ powersetIn
          (s.middle.extend (roPoset (S.iters n).poset)
            ((roCompleteEmbed (S.emb n k)).preimage_isGeneric hG)).carrier
          ZFSet.omega.{u},
          A ∈ fanAt (val ((roCompleteEmbed (S.emb n k)).preimage G) (U_ro n)) t ↔
          A ∈ fanAt (val G (U_ro (n + k))) t) := by
  classical
  let T := R.toReadTableTower
  let mkName (m : ℕ) := Classical.choose (exists_lifted_ultra_name T U₀ hU₀n hU₀_ultra m)
  have mkName_name (m : ℕ) : Name (T.order m) (mkName m) :=
    (Classical.choose_spec (exists_lifted_ultra_name T U₀ hU₀n hU₀_ultra m)).1
  have mkName_val (m : ℕ) (G : Set ZFSet.{u}) (hG : IsGeneric (T.order m) G) :
      val G (mkName m) =
        familyLift (s.middle.extend (T.order m) hG).carrier (val G (T.z_name m))
          (pairOfUltraFam
            (s.middle.extend (T.order 0)
              (projImage_generic (by simpa [Nat.zero_add] using T.proj 0 m) hG)).carrier
            c.X (val (projImage (T.order 0) (T.forget 0 m) G) U₀) m) m :=
    (Classical.choose_spec (exists_lifted_ultra_name T U₀ hU₀n hU₀_ultra m)).2 G hG
  let U_ro : ℕ → ZFSet.{u} := fun | 0 => U₀ | m + 1 => mkName (m + 1)
  have hUn : ∀ n, Name (T.order n) (U_ro n) := fun | 0 => hU₀n | m + 1 => mkName_name (m + 1)
  have hU_pos : ∀ n, 0 < n → ∀ G, ∀ hG : IsGeneric (T.order n) G,
      val G (U_ro n) =
        familyLift (s.middle.extend (T.order n) hG).carrier (val G (T.z_name n))
          (pairOfUltraFam
            (s.middle.extend (T.order 0)
              (projImage_generic (g := T.forget 0 n) (by simpa [Nat.zero_add] using T.proj 0 n)
                hG)).carrier
            c.X (val (projImage (T.order 0) (T.forget 0 n) G) U₀) n) n := by
    intro n hn G hG
    cases n with
    | zero => omega
    | succ m => exact mkName_val (m + 1) G hG
  have hnonpos_0n : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      let hπ : HasProjection (T.order 0) (T.order n) (T.forget 0 n) :=
        by simpa [Nat.zero_add] using T.proj 0 n
      let G₀ := projImage (T.order 0) (T.forget 0 n) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
      ∀ C D, C ∈ (s.middle.extend (T.order 0) hG₀).carrier →
        HasEval (s.middle.extend (T.order 0) hG₀).carrier c.X (zfNat n) C D →
        ¬ Positive (s.middle.extend (T.order 0) hG₀).carrier c.X (zfNat n) D →
        ¬ evalCodeOn (s.middle.extend (T.order n) hG).carrier n C (val G (T.z_name n)) := by
    intro n G hG hπ G₀ hG₀ C D hCm hCD hnp
    have hG_0n : IsGeneric (T.order (0 + n)) G := by simpa [Nat.zero_add] using hG
    have h := T.code_nonpos_false 0 n G₀ hG₀ C D hCm hCD hnp G hG_0n rfl
    have hdrop : dropFirst 0 n (val G (T.z_name (0 + n))) = val G (T.z_name n) := by
      have hz := T.z_mem_tuples (0 + n) G hG_0n
      have hz' : val G (T.z_name (0 + n)) ∈
          tuples (s.middle.extend (T.order (0 + n)) hG_0n).carrier
            (cantorRealsIn (s.middle.extend (T.order (0 + n)) hG_0n).carrier) (zfNat n) :=
        by simpa [Nat.zero_add] using hz
      exact (dropFirst_zero_eq_fls cantorRealsIn_mem hz').trans (by simp)
    rw [hdrop] at h
    have hce : (s.middle.extend (T.order (0 + n)) hG_0n).carrier =
        (s.middle.extend (T.order n) hG).carrier := by
      have aux : ∀ {a b : ℕ} (hab : a = b) (hg1 : IsGeneric (T.order a) G)
          (hg2 : IsGeneric (T.order b) G),
          (s.middle.extend (T.order a) hg1).carrier =
          (s.middle.extend (T.order b) hg2).carrier := by
        intro a b hab _ _; subst hab; rfl
      exact aux (Nat.zero_add n) hG_0n hG
    exact fun hev ↦ h ((evalCodeOn_cast_fls hce).mpr hev)
  have hcov_0n : ∀ n, 0 < n → ∀ G, ∀ hG : IsGeneric (T.order n) G,
      let hπ : HasProjection (T.order 0) (T.order n) (T.forget 0 n) :=
        by simpa [Nat.zero_add] using T.proj 0 n
      let G₀ := projImage (T.order 0) (T.forget 0 n) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
      ∀ A ∈ powersetIn (s.middle.extend (T.order n) hG).carrier ZFSet.omega.{u},
        ∃ R ∈ funsIn (s.middle.extend (T.order 0) hG₀).carrier ZFSet.omega.{u}
            (borel (s.middle.extend (T.order 0) hG₀).carrier c.X (zfNat n)),
          ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
            ∃ C ∈ (s.middle.extend (T.order 0) hG₀).carrier,
            ∃ B ∈ (s.middle.extend (T.order 0) hG₀).carrier,
              HasEval (s.middle.extend (T.order 0) hG₀).carrier
                (cantorRealsIn (s.middle.extend (T.order 0) hG₀).carrier) (zfNat n) C B ∧
              B ∩ tuples (s.middle.extend (T.order 0) hG₀).carrier c.X (zfNat n) = apply R m ∧
              evalCodeOn (s.middle.extend (T.order n) hG).carrier n C (val G (T.z_name n)) := by
    intro n hn G hG hπ G₀ hG₀
    obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T.read_tab n hn G₀ hG₀
    have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
    have hX₀ : c.X ∈ (s.middle.extend (T.order 0) hG₀).carrier := hMG₀ T.X_mem
    have hXsub₀ : c.X ⊆ cantorRealsIn (s.middle.extend (T.order 0) hG₀).carrier :=
      T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
    let _ : TransitiveModel (s.middle.extend (T.order 0) hG₀).carrier :=
      (s.middle.extend (T.order 0) hG₀).model
    exact cov_of_read_table_of_nonpos (W₀ := (s.middle.extend (T.order 0) hG₀).carrier)
      (T.ccc n) hMG₀ hX₀ hXsub₀ hn hG (projImage_ext_sub hπ hG) hfM hfF hfEv (hfRead G hG rfl)
      (T.z_mem_tuples n G hG) (hnonpos_0n n G hG)
  have hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (s.middle.extend (T.order n) hG).carrier (val G (U_ro n)) := by
    intro n G hG
    cases n with
    | zero => exact IsFamily.const (hU₀_ultra G hG)
    | succ m =>
      have hπ : HasProjection (T.order 0) (T.order (m + 1)) (T.forget 0 (m + 1)) :=
        by simpa [Nat.zero_add] using T.proj 0 (m + 1)
      let G₀ := projImage (T.order 0) (T.forget 0 (m + 1)) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
      have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
      have hXsub₀ : c.X ⊆ cantorRealsIn (s.middle.extend (T.order 0) hG₀).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
      rw [mkName_val (m + 1) G hG]
      exact familyLift_isFamily (projImage_ext_sub hπ hG) (hBase₀ G₀ hG₀) hXsub₀
        (hsec₀ G₀ hG₀) (hU₀n.value hG₀) (IsFamily.const (hU₀_ultra G₀ hG₀))
        (fun t _ ↦ by rw [fanAt_const (hU₀_ultra G₀ hG₀)]; exact hMeas₀ G₀ hG₀)
        (Nat.succ_pos m) (T.z_mem_tuples (m + 1) G hG)
        (hnonpos_0n (m + 1) G hG) (hcov_0n (m + 1) (Nat.succ_pos m) G hG)
  have hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (s.middle.extend (T.order n)
          ((roCompleteEmbed (S.emb n k)).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((roCompleteEmbed (S.emb n k)).preimage G) (U_ro n)) t ↔
        A ∈ fanAt (val G (U_ro (n + k))) t := by
    intro n k G hG t ht A hA
    have hpre_eq : (roCompleteEmbed (S.emb n k)).preimage G =
        projImage (T.order n) (T.forget n k) G :=
      roCompleteEmbed_preimage_eq (S.emb n k) hG
    let G_n := projImage (T.order n) (T.forget n k) G
    have hGn : IsGeneric (T.order n) G_n := projImage_generic (T.proj n k) hG
    have hA_n : A ∈ powersetIn (s.middle.extend (T.order n) hGn).carrier ZFSet.omega.{u} :=
      cast_powersetIn_fls (cast_ext_eq_fls hpre_eq _ hGn) hA
    rw [congrArg (fun H ↦ val H (U_ro n)) hpre_eq]
    by_cases hk0 : k = 0
    · subst hk0
      have hG_eq : G_n = G := by
        ext x; constructor
        · rintro ⟨hxP, q, hqG, hqle⟩
          rw [T.forget_add_zero n q (hG.subset hqG)] at hqle
          exact hG.upward hqG hxP hqle
        · intro hx
          exact ⟨hG.subset hx, x, hx, by
            rw [T.forget_add_zero n x (hG.subset hx)]; exact (T.order n).le_refl x (hG.subset hx)⟩
      exact Iff.of_eq (congrArg (fun H ↦ A ∈ fanAt (val H (U_ro n)) t) hG_eq)
    have hk_pos : 0 < k := Nat.pos_of_ne_zero hk0
    have hnk_pos : 0 < n + k := by omega
    cases n with
    | zero =>
      have hπ : HasProjection (T.order 0) (T.order (0 + k)) (T.forget 0 (0 + k)) :=
        by simpa [Nat.zero_add] using T.proj 0 (0 + k)
      let G₀ := projImage (T.order 0) (T.forget 0 (0 + k)) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
      have hG₀_eq : G_n = G₀ := by simp [G_n, G₀]
      rw [hU_pos (0 + k) hnk_pos G hG,
        show val G_n (U_ro 0) = val G₀ U₀ from congrArg (fun H ↦ val H U₀) hG₀_eq,
        fanAt_const (hU₀_ultra G₀ hG₀)]
      have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
      have hXsub₀ : c.X ⊆ cantorRealsIn (s.middle.extend (T.order 0) hG₀).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
      have hA₀ : A ∈ powersetIn (s.middle.extend (T.order 0) hG₀).carrier ZFSet.omega.{u} :=
        cast_powersetIn_fls (cast_ext_eq_fls hG₀_eq hGn hG₀) hA_n
      have h_ext := familyLift_extends (projImage_ext_sub hπ hG) (hBase₀ G₀ hG₀) hXsub₀
        (hsec₀ G₀ hG₀) (hU₀n.value hG₀) (IsFamily.const (hU₀_ultra G₀ hG₀))
        (fun s' _ ↦ by rw [fanAt_const (hU₀_ultra G₀ hG₀)]; exact hMeas₀ G₀ hG₀)
        hnk_pos (T.z_mem_tuples (0 + k) G hG)
        (hnonpos_0n (0 + k) G hG) (hcov_0n (0 + k) hnk_pos G hG) ht hA₀
      rw [fanAt_const (hU₀_ultra G₀ hG₀)] at h_ext
      exact h_ext.symm
    | succ m =>
      have hπ_n : HasProjection (T.order 0) (T.order (m + 1)) (T.forget 0 (m + 1)) :=
        by simpa [Nat.zero_add] using T.proj 0 (m + 1)
      have hπ_nk : HasProjection (T.order 0) (T.order (m + 1 + k)) (T.forget 0 (m + 1 + k)) :=
        by simpa [Nat.zero_add] using T.proj 0 (m + 1 + k)
      let G₀ := projImage (T.order 0) (T.forget 0 (m + 1 + k)) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ_nk hG
      have hG₀_eq : projImage (T.order 0) (T.forget 0 (m + 1)) G_n = G₀ :=
        (proj_forget_comp_fls T (m + 1) k hG).symm
      have hval_n := mkName_val (m + 1) G_n hGn
      have hval_nk := hU_pos (m + 1 + k) hnk_pos G hG
      have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
      have hX₀ : c.X ∈ (s.middle.extend (T.order 0) hG₀).carrier := hMG₀ T.X_mem
      have hXsub₀ : c.X ⊆ cantorRealsIn (s.middle.extend (T.order 0) hG₀).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
      have hpair_eq : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
          (h₁ : IsGeneric (T.order 0) H₁) (h₂ : IsGeneric (T.order 0) H₂),
          pairOfUltraFam (s.middle.extend (T.order 0) h₁).carrier c.X (val H₁ U₀) (m + 1) =
          pairOfUltraFam (s.middle.extend (T.order 0) h₂).carrier c.X (val H₂ U₀) (m + 1) := by
        intro H₁ H₂ he _ _; subst he; rfl
      have hval_n' : val G_n (U_ro (m + 1)) =
          familyLift (s.middle.extend (T.order (m + 1)) hGn).carrier (val G_n (T.z_name (m + 1)))
            (pairOfUltraFam (s.middle.extend (T.order 0) hG₀).carrier c.X (val G₀ U₀) (m + 1))
            (m + 1) := by
        change val G_n (mkName (m + 1)) = _
        rw [hval_n, hpair_eq hG₀_eq (projImage_generic hπ_n hGn) hG₀]
      have hF₁ := hval_n' ▸ hfam (m + 1) G_n hGn
      have hF₂ := hval_nk ▸ hfam (m + 1 + k) G hG
      rw [hval_n', hval_nk]
      have hsub_0n : (s.middle.extend (T.order 0) hG₀).carrier ⊆
          (s.middle.extend (T.order (m + 1)) hGn).carrier :=
        cast_ext_eq_fls hG₀_eq (projImage_generic hπ_n hGn) hG₀ ▸ projImage_ext_sub hπ_n hGn
      exact familyLift_ext_iff hsub_0n (projImage_ext_sub (T.proj (m + 1) k) hG)
        hX₀ hXsub₀ (hU₀n.value hG₀) (Nat.succ_pos m)
        (T.z_mem_tuples (m + 1) G_n hGn) (T.z_mem_tuples (m + 1 + k) G hG)
        (T.z_dropLast (m + 1) k G hG) hF₁ hF₂ ht hA_n
  have hLim : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn n).value hG) (hfam n G hG)) c.X (zfNat k) := by
    intro n G hG k
    cases n with
    | zero =>
      exact CaptureRank.limits (hBase₀ G hG) (hsec₀ G hG) (zfNat_mem_omega k) fun t _ ↦ by
        change Measurable S_cfg (tests _ c.X S_cfg) (fanAt (val G U₀) t)
        rw [fanAt_const (hU₀_ultra G hG)]; exact hMeas₀ G hG
    | succ m =>
      have hπ : HasProjection (T.order 0) (T.order (m + 1)) (T.forget 0 (m + 1)) :=
        by simpa [Nat.zero_add] using T.proj 0 (m + 1)
      let G₀ := projImage (T.order 0) (T.forget 0 (m + 1)) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
      have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
      have hXsub₀ : c.X ⊆ cantorRealsIn (s.middle.extend (T.order 0) hG₀).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
      obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T.read_tab (m + 1) (Nat.succ_pos m) G₀ hG₀
      let _ : TransitiveModel (s.middle.extend (T.order 0) hG₀).carrier :=
        (s.middle.extend (T.order 0) hG₀).model
      have hfl := familyLift_limits (W₀ := (s.middle.extend (T.order 0) hG₀).carrier)
        (T.ccc (m + 1)) hMG₀ (hBase₀ G₀ hG₀) hXsub₀ (hsec₀ G₀ hG₀)
        (hU₀n.value hG₀) (IsFamily.const (hU₀_ultra G₀ hG₀))
        (fun s' _ ↦ by rw [fanAt_const (hU₀_ultra G₀ hG₀)]; exact hMeas₀ G₀ hG₀)
        (Nat.succ_pos m) hG (projImage_ext_sub hπ hG) hfM hfF hfEv (hfRead G hG rfl)
        (T.z_mem_tuples (m + 1) G hG) (hnonpos_0n (m + 1) G hG)
        (hcov_0n (m + 1) (Nat.succ_pos m) G hG) k
      have hsys_cast : ∀ {U₁ U₂ : ZFSet.{u}} (he : U₁ = U₂)
          (h₁ : U₁ ∈ (s.middle.extend (T.order (m + 1)) hG).carrier)
          (h₂ : U₂ ∈ (s.middle.extend (T.order (m + 1)) hG).carrier)
          (hf₁ : IsFamily (s.middle.extend (T.order (m + 1)) hG).carrier U₁)
          (hf₂ : IsFamily (s.middle.extend (T.order (m + 1)) hG).carrier U₂),
          familySystem h₁ hf₁ = familySystem h₂ hf₂ := by
        intro _ _ he _ _ _ _; subst he; rfl
      rw [hsys_cast (mkName_val (m + 1) G hG) _ _ _ _]
      exact hfl
  have htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        LargeTransfer (s.middle.extend (T.order n) hG₀).carrier
          (s.middle.extend (T.order (n + k)) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          c.X y k := by
    intro n k hk G₀ hG₀ G₁ hG₁ hproj
    have hW₀W₁ : (s.middle.extend (T.order n) hG₀).carrier ⊆
        (s.middle.extend (T.order (n + k)) hG₁).carrier :=
      cast_ext_eq_fls hproj (projImage_generic (T.proj n k) hG₁) hG₀ ▸
        projImage_ext_sub (T.proj n k) hG₁
    have hy_c := dropFirst_mem_tuples cantorRealsIn_mem (T.z_mem_tuples (n + k) G₁ hG₁)
    have hnk_pos : 0 < n + k := by omega
    cases n with
    | zero =>
      have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
      have hXsub₀ : c.X ⊆ cantorRealsIn (s.middle.extend (T.order 0) hG₀).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
      have hG₀_eq : projImage (T.order 0) (T.forget 0 (0 + k)) G₁ = G₀ := by
        simpa [Nat.zero_add] using hproj
      refine largeTransfer_zero hW₀W₁ (hBase₀ G₀ hG₀) hXsub₀ (hsec₀ G₀ hG₀)
        (hU₀n.value hG₀) (IsFamily.const (hU₀_ultra G₀ hG₀))
        (fun s' _ ↦ by rw [fanAt_const (hU₀_ultra G₀ hG₀)]; exact hMeas₀ G₀ hG₀)
        hk (fun v _ ↦ rfl) (fun v hv ↦ ?_) hy_c
        (T.code_nonpos_false 0 k G₀ hG₀ · · · · · G₁ hG₁ hproj)
      have hval := hU_pos (0 + k) hnk_pos G₁ hG₁
      have hzm := TransitiveModel.trans
        (tuples_mem _ cantorRealsIn_mem _
          (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k))))
        (T.z_mem_tuples (0 + k) G₁ hG₁)
      have hpair_eq : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
          (h₁ : IsGeneric (T.order 0) H₁) (h₂ : IsGeneric (T.order 0) H₂),
          pairOfUltraFam (s.middle.extend (T.order 0) h₁).carrier c.X (val H₁ U₀) (0 + k) =
          pairOfUltraFam (s.middle.extend (T.order 0) h₂).carrier c.X (val H₂ U₀) (0 + k) := by
        intro H₁ H₂ he _ _; subst he; rfl
      have hval' : val G₁ (U_ro (0 + k)) =
          familyLift (s.middle.extend (T.order (0 + k)) hG₁).carrier (val G₁ (T.z_name (0 + k)))
            (pairOfUltraFam (s.middle.extend (T.order 0) hG₀).carrier c.X (val G₀ U₀) (0 + k))
            (0 + k) :=
        hval.trans (congrArg
          (fun p ↦ familyLift (s.middle.extend (T.order (0 + k)) hG₁).carrier
            (val G₁ (T.z_name (0 + k))) p (0 + k))
          (hpair_eq hG₀_eq _ hG₀))
      have hpm : pairOfUltraFam (s.middle.extend (T.order 0) hG₀).carrier
            c.X (val G₀ U₀) (0 + k) ∈ (s.middle.extend (T.order (0 + k)) hG₁).carrier :=
        hW₀W₁ (pairOfUltraFam_mem (V := (s.middle.extend (T.order 0) hG₀).carrier)
          (hBase₀ G₀ hG₀).mem_X (hU₀n.value hG₀) (0 + k))
      have hz_k : val G₁ (T.z_name (0 + k)) ∈
          tuples (s.middle.extend (T.order (0 + k)) hG₁).carrier
            (cantorRealsIn (s.middle.extend (T.order (0 + k)) hG₁).carrier) (zfNat k) := by
        simpa [Nat.zero_add] using T.z_mem_tuples (0 + k) G₁ hG₁
      have hz_eq : dropFirst 0 k (val G₁ (T.z_name (0 + k))) = val G₁ (T.z_name (0 + k)) :=
        dropFirst_zero_eq_fls (W := (s.middle.extend (T.order (0 + k)) hG₁).carrier)
          cantorRealsIn_mem hz_k
      have hstep := (congrArg (fun u ↦ fanAt u v) hval').trans
        ((fanAt_familyLift hzm hpm (0 + k) hv).trans
          (congrArg (fun p ↦ liftUltraOfPairs
              (s.middle.extend (T.order (0 + k)) hG₁).carrier (val G₁ (T.z_name (0 + k))) p (0 + k))
            (apply_pairOfUltraFam (V := (s.middle.extend (T.order 0) hG₀).carrier)
              (hBase₀ G₀ hG₀).mem_X (hU₀n.value hG₀) (0 + k) hv)))
      have hcast_lp : ∀ (a b : ℕ), a = b →
          liftUltraOfPairs (s.middle.extend (T.order (0 + k)) hG₁).carrier
            (val G₁ (T.z_name (0 + k)))
            (pairOfUltraC (s.middle.extend (T.order 0) hG₀).carrier c.X (fanAt (val G₀ U₀) v) a)
            a =
          liftUltraOfPairs (s.middle.extend (T.order (0 + k)) hG₁).carrier
            (val G₁ (T.z_name (0 + k)))
            (pairOfUltraC (s.middle.extend (T.order 0) hG₀).carrier c.X (fanAt (val G₀ U₀) v) b)
            b := by intro a b hab; subst hab; rfl
      exact (hstep.trans (hcast_lp (0 + k) k (Nat.zero_add k))).trans (by rw [hz_eq])
    | succ m =>
      have hπ_n : HasProjection (T.order 0) (T.order (m + 1)) (T.forget 0 (m + 1)) :=
        by simpa [Nat.zero_add] using T.proj 0 (m + 1)
      let G_b := projImage (T.order 0) (T.forget 0 (m + 1)) G₀
      have hGb : IsGeneric (T.order 0) G_b := projImage_generic hπ_n hG₀
      have hMGb := subset_genericExtension (T.order 0) hGb.one_mem
      have hXsub_b : c.X ⊆ cantorRealsIn (s.middle.extend (T.order 0) hGb).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMGb)
      obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T.read_tab (m + 1) (Nat.succ_pos m) G_b hGb
      have hGb_eq : projImage (T.order 0) (T.forget 0 (m + 1 + k)) G₁ = G_b := by
        rw [proj_forget_comp_fls T (m + 1) k hG₁, hproj]
      have hval_n := mkName_val (m + 1) G₀ hG₀
      have hval_nk := hU_pos (m + 1 + k) hnk_pos G₁ hG₁
      have hpair_eq : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
          (h₁ : IsGeneric (T.order 0) H₁) (h₂ : IsGeneric (T.order 0) H₂),
          pairOfUltraFam (s.middle.extend (T.order 0) h₁).carrier c.X (val H₁ U₀) (m + 1 + k) =
          pairOfUltraFam (s.middle.extend (T.order 0) h₂).carrier c.X (val H₂ U₀) (m + 1 + k) := by
        intro H₁ H₂ he _ _; subst he; rfl
      let _ : TransitiveModel (s.middle.extend (T.order 0) hGb).carrier :=
        (s.middle.extend (T.order 0) hGb).model
      refine largeTransfer_pos (W_base := (s.middle.extend (T.order 0) hGb).carrier)
        (T.ccc (m + 1)) hMGb hG₀ (projImage_ext_sub hπ_n hG₀) rfl hW₀W₁
        (hBase₀ G_b hGb) hXsub_b (hsec₀ G_b hGb) (hU₀n.value hGb)
        (IsFamily.const (hU₀_ultra G_b hGb))
        (fun s' _ ↦ by rw [fanAt_const (hU₀_ultra G_b hGb)]; exact hMeas₀ G_b hGb)
        (Nat.succ_pos m) hk hfM hfF hfEv (hfRead G₀ hG₀ rfl)
        (T.z_mem_tuples (m + 1) G₀ hG₀) (T.z_mem_tuples (m + 1 + k) G₁ hG₁)
        (by rw [← hproj, ← T.z_dropLast (m + 1) k G₁ hG₁]
            exact concat_dropLast_dropFirst_fls (T.z_mem_tuples (m + 1 + k) G₁ hG₁))
        (hnonpos_0n (m + 1) G₀ hG₀) (hcov_0n (m + 1) (Nat.succ_pos m) G₀ hG₀)
        (fun v _ ↦ by change fanAt (val G₀ (mkName (m + 1))) v = _; rw [hval_n])
        (fun v hv ↦ by
          have hzm := TransitiveModel.trans
            (tuples_mem _ cantorRealsIn_mem _
              (TransitiveModel.trans omega_mem (zfNat_mem_omega (m + 1 + k))))
            (T.z_mem_tuples (m + 1 + k) G₁ hG₁)
          have hpm := hW₀W₁ ((projImage_ext_sub hπ_n hG₀)
            (pairOfUltraFam_mem (hBase₀ G_b hGb).mem_X (hU₀n.value hGb) (m + 1 + k)))
          change fanAt (val G₁ (U_ro (m + 1 + k))) v = _
          rw [hval_nk, hpair_eq hGb_eq _ hGb]
          refine (fanAt_familyLift hzm hpm (m + 1 + k) hv).trans ?_
          exact congrArg (fun p ↦ liftUltraOfPairs
              (s.middle.extend (T.order (m + 1 + k)) hG₁).carrier
              (val G₁ (T.z_name (m + 1 + k))) p (m + 1 + k))
            (apply_pairOfUltraFam (hBase₀ G_b hGb).mem_X (hU₀n.value hGb) (m + 1 + k) hv))
        hy_c (T.code_nonpos_false (m + 1) k G₀ hG₀ · · · · · G₁ hG₁ hproj)
  have hLift : ∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (S.iters j).poset G₁,
      let G₀ := (S.emb 0 j).preimage G₁
      let hG₀ : IsGeneric (S.iters 0).poset G₀ := (S.emb 0 j).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (S.iters j).poset G₁) (U_ro j) =
        familyLift (s.middle.extend (S.iters j).poset hG₁).carrier
          (val (roFilter (S.iters j).poset G₁) (iterZName S j))
          (pairOfUltraFam (s.middle.extend (S.iters 0).poset hG₀).carrier
            c.X (val (roFilter (S.iters 0).poset G₀) (U_ro 0)) j) j := by
    intro j hj G₁ hG₁ G₀ hG₀
    obtain ⟨hH₁, hW₁⟩ := Tools.ro_generic_of hG₁
    obtain ⟨hH₀, hW₀⟩ := Tools.ro_generic_of hG₀
    have hH₁' : IsGeneric (T.order j) (roFilter (S.iters j).poset G₁) := hH₁
    have hval := hU_pos j hj (roFilter (S.iters j).poset G₁) hH₁'
    have hproj_eq : projImage (T.order 0) (T.forget 0 j) (roFilter (S.iters j).poset G₁) =
        roFilter (S.iters 0).poset G₀ := by
      have hG₁' : IsGeneric (S.iters (0 + j)).poset G₁ := by simpa [Nat.zero_add] using hG₁
      have hH₁0 : IsGeneric (roPoset (S.iters (0 + j)).poset)
          (roFilter (S.iters (0 + j)).poset G₁) := (Tools.ro_generic_of hG₁').1
      have h := roProjImage_eq_roFilter_preimage (S.emb 0 j) hH₁0
      rw [show roPreFilter (S.iters (0 + j)).poset (roFilter (S.iters (0 + j)).poset G₁) = G₁ from
        Tools.roPreFilter_roFilter_eq hG₁'] at h
      have h' : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 j))
          (roFilter (S.iters j).poset G₁) =
        roFilter (S.iters 0).poset ((S.emb 0 j).preimage G₁) := by
        have hrf : ∀ (a b : ℕ), a = b →
            roFilter (S.iters a).poset G₁ = roFilter (S.iters b).poset G₁ := by
          intro a b hab; subst hab; rfl
        exact (congrArg (fun q ↦ projImage (roPoset (S.iters 0).poset)
          (roProjGraph (S.emb 0 j)) q) (hrf j (0 + j) (Nat.zero_add j).symm)).trans h
      exact h'
    have hW₀_eq : (s.middle.extend (T.order 0)
        (projImage_generic (g := T.forget 0 j) (by simpa [Nat.zero_add] using T.proj 0 j)
          hH₁')).carrier =
        (s.middle.extend (S.iters 0).poset hG₀).carrier :=
      (cast_ext_eq_fls hproj_eq _ hH₀).trans hW₀
    have hW₁_eq : (s.middle.extend (T.order j) hH₁').carrier =
        (s.middle.extend (S.iters j).poset hG₁).carrier := hW₁
    have hpair_eq : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
        {H₁ H₂ : Set ZFSet.{u}}, W₁ = W₂ → H₁ = H₂ →
        pairOfUltraFam W₁ c.X (val H₁ U₀) j = pairOfUltraFam W₂ c.X (val H₂ U₀) j := by
      rintro _ _ _ _ _ _ rfl rfl; rfl
    have hfl_eq : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂] {z p},
        W₁ = W₂ → familyLift W₁ z p j = familyLift W₂ z p j := by
      rintro _ _ _ _ _ _ rfl; rfl
    exact hval.trans ((hfl_eq hW₁_eq).trans (congrArg
      (familyLift (s.middle.extend (S.iters j).poset hG₁).carrier
        (val (roFilter (S.iters j).poset G₁) (iterZName S j)) · j)
      (hpair_eq hW₀_eq hproj_eq)))
  exact ⟨U_ro, hUn, hfam, rfl, hLim, hLift, htr, hext⟩

/-! ### 6. Packing `params'` to discharge `FanStepArgs.hmp_prev` unconditionally -/

/-- Pack a `ℕ`-indexed family `f : ℕ → ZFSet` lying in `M` into a single
`ω`-indexed function in `M`. -/
def packNatSeq (f : ℕ → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun n : ℕ ↦ ZFSet.pair (zfNat n) (f n)

/-- `apply (packNatSeq f) (zfNat n) = f n`. -/
theorem apply_packNatSeq (f : ℕ → ZFSet.{u}) (n : ℕ) :
    apply (packNatSeq f) (zfNat n) = f n := by
  have hfn : IsFunction (packNatSeq f) :=
    ⟨fun z hz ↦ by
        obtain ⟨k, rfl⟩ := ZFSet.mem_range.mp hz; exact ⟨zfNat k, f k, rfl⟩,
     fun a b₁ b₂ h₁ h₂ ↦ by
        obtain ⟨k₁, he₁⟩ := ZFSet.mem_range.mp h₁
        obtain ⟨k₂, he₂⟩ := ZFSet.mem_range.mp h₂
        obtain ⟨hk₁, rfl⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨hk₂, rfl⟩ := ZFSet.pair_inj.mp he₂
        have := zfNat_injective (hk₁.trans hk₂.symm)
        subst this; rfl⟩
  exact apply_eq_of_mem hfn (ZFSet.mem_range.mpr ⟨n, rfl⟩)

/-- `packNatSeq f ∈ M` when `f : ℕ → ZFSet` is given inside `M` via a definable
or bounded family — here stated directly as a collection premise. -/
theorem packNatSeq_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (f : ℕ → ZFSet.{u}) (hR : ∃ B ∈ M, ∀ n, f n ∈ B)
    (hD : Definable2 M fun k y ↦ ∃ n : ℕ, k = zfNat n ∧ y = f n) :
    packNatSeq f ∈ M := by
  obtain ⟨B, hBM, hfB⟩ := hR
  have heq : packNatSeq f = ZFSet.pairSep (fun k y ↦ ∃ n : ℕ, k = zfNat n ∧ y = f n)
      ZFSet.omega.{u} B := ZFSet.ext fun z ↦ by
    rw [packNatSeq, ZFSet.mem_range, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n, rfl⟩
      exact ⟨zfNat n, zfNat_mem_omega n, f n, hfB n, rfl, n, rfl, rfl⟩
    · rintro ⟨_, _, _, _, rfl, n, rfl, rfl⟩
      exact ⟨n, rfl⟩
  rw [heq]
  exact pairSep_mem hD (omega_mem (M := M)) hBM

end TopologyByExample.Forcing.CaptureWideModels
