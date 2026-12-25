/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideFinalFanBase
public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcrete
public import TopologyByExample.Forcing.CaptureWideModels.RemapStepFan
public import TopologyByExample.Forcing.CaptureWideModels.RemapSuccSteps

/-!
# Concrete `.fan` step builder and exact `Definable3` relation for `2 Q S`

Completes **P2: Concrete `.fan` step builder** on top of `WideFinalFanBase.lean`,
providing reusable infrastructure for both `2 Q S` and `6 Q S`:

1. `definable3_check`: uniform `Definable3 M.carrier (fun o k y ↦ y = check o k)`.
2. `fanParamSpace s c ∈ s.middle.carrier` (containing `∅` and every encoded
   `.fan` step parameter `(req, (m, (U_ro0, X_seq)))`), with exact subset lemmas
   `ultraNiceNames_sub_fanUltraRoAmb` and `laverNiceB_sub_fanLaverNiceAmb`.
3. `packFanParams` and `hmp_prev_of_packFanParams`: packs `st.params`,
   `st.stage.kinds`, books, posets, embeddings, and table names into a single
   `params' ∈ s.middle.carrier` discharging all of `FanStepArgs.hmp_prev` and
   `ModelParams st.stage st.params gm` with zero `P_tag`-in-`gm` assumptions.
4. `step_fan_of_name` and `step_fan_of_request`: direct `.fan` step constructors
   invoking `exists_base_ultra_name`, `lift_ultra_family_of_base`,
   `roToNormName`, `build_fan_table_base` / `build_fan_table_step`,
   `pushFanRow_spec`, `pair_fan_ccc`, `traceCCC_of_towerRO`, and
   `S.push_row_remap`, producing `S'`, `params'`, `FanStepArgs T st S' params'`,
   the exact served `NodeFilter`/`Stage graph` ultrafilter name `U_ro0`, and the
   exact row equality `∀ n, apply (S'.books n) δ = fanRowOfTable (st.stage.iters n) (args.X n)`.
5. `R_fan_exact` (parameterized by any `paramSpace ∈ s.middle.carrier` with
   `fanParamSpace s c ⊆ paramSpace`, and `cal ∈ s.middle.carrier`): a strong,
   faithful `Definable3 s.middle.carrier` relation verifying `req = apply cal δ`
   in `speeds ∪ aleph1In s.middle.carrier`, `Numbering s.middle.carrier m`,
   `U_ro0` forced by `P₀.one` to satisfy `graphStageReq.Forced`, exact
   `CaptureIteration.row` equality for all `n ∈ ω`, and `R_fan_concrete` bounds.
6. `R_fan_exact_def`, `R_fan_exact_imp_concrete`, `htot_fan_exact`, and
   `realize_fan_exact` (with honest tower-lifting / `hbook_δ` / `hanswers_top` /
   `hkind_fn` hypotheses documented explicitly, ready for `mkConcreteWideStepPack`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta
open CaptureFan CaptureFormula CreatureQSet Capture.Trace CaptureFrame

/-! ### 1. Uniform definability of `check` and `fanParamSpace` -/

section CheckDef

variable {M : CTM.{u}}

/-- Finite-depth approximation table for `fun x ↦ check o x` inside `M.carrier`. -/
private def IsCheckApprox (o F : ZFSet.{u}) : Prop :=
  IsFunction F ∧ (∀ x ∈ dom F, ∀ y ∈ x, y ∈ dom F) ∧
    ∀ x ∈ dom F, ∀ w, w ∈ apply F x ↔ ∃ y ∈ x, w = ZFSet.pair (apply F y) o

private theorem definable2_isCheckApprox :
    Definable2 M.carrier IsCheckApprox := by
  have h : Definable2 M.carrier fun o F ↦
      (∀ z ∈ F, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, z = ZFSet.pair a b) ∧
      (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
        ZFSet.pair a b₁ ∈ F → ZFSet.pair a b₂ ∈ F → b₁ = b₂) ∧
      (∀ x ∈ dom F, ∀ y ∈ x, y ∈ dom F) ∧
      ∀ x ∈ dom F, ∀ w ∈ M.carrier,
        w ∈ apply F x ↔ ∃ y ∈ x, w = ZFSet.pair (apply F y) o := by
    zfdef [def_app, app_mem, def_dom_eq, dom_mem]
  exact h.of_iff fun ρ hρ ↦ by
    have hfn : ((∀ z ∈ ρ 1, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, z = ZFSet.pair a b) ∧
        (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
          ZFSet.pair a b₁ ∈ ρ 1 → ZFSet.pair a b₂ ∈ ρ 1 → b₁ = b₂)) ↔
        IsFunction (ρ 1) :=
      ⟨fun ⟨h1, h2⟩ ↦
        ⟨fun z hz ↦ let ⟨a, _, b, _, he⟩ := h1 z hz; ⟨a, b, he⟩,
         fun a b₁ b₂ h₁ h₂ ↦
          h2 a (TransitiveModel.trans (dom_mem (hρ 1)) (mem_dom.mpr ⟨b₁, h₁⟩))
            b₁ (TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨a, h₁⟩))
            b₂ (TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨a, h₂⟩)) h₁ h₂⟩,
       fun ⟨h1, h2⟩ ↦
        ⟨fun z hz ↦ by
            obtain ⟨a, b, he⟩ := h1 z hz
            exact ⟨a, TransitiveModel.trans (dom_mem (hρ 1)) (mem_dom.mpr ⟨b, he ▸ hz⟩),
              b, TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨a, he ▸ hz⟩), he⟩,
         fun a _ b₁ _ b₂ _ h₁ h₂ ↦ h2 a b₁ b₂ h₁ h₂⟩⟩
    dsimp only at hfn ⊢
    change (_ ∧ _ ∧ _) ↔ IsFunction (ρ 1) ∧ _
    refine and_assoc.symm.trans (and_congr hfn ?_)
    refine and_congr_right fun _ ↦ forall₂_congr fun x hx ↦ ?_
    have hxm := TransitiveModel.trans (dom_mem (hρ 1)) hx
    have haxm := apply_mem (hρ 1) hxm
    constructor
    · intro hall w
      by_cases hw : w ∈ M.carrier
      · exact hall w hw
      · refine ⟨fun h1 ↦ (hw (TransitiveModel.trans haxm h1)).elim, ?_⟩
        rintro ⟨y, hyx, rfl⟩
        exact (hw (pair_mem (apply_mem (hρ 1) (TransitiveModel.trans hxm hyx)) (hρ 0))).elim
    · intro hall w _; exact hall w

/-- Uniform definability of `y = check o k` in all three arguments `(o, k, y)`. -/
theorem definable3_check : Definable3 M.carrier fun o k y ↦ y = check o k := by
  have hAgree : ∀ o F, IsCheckApprox o F → ∀ x ∈ dom F, apply F x = check o x := by
    intro o F hF x hx
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      refine ZFSet.ext fun w ↦ ?_
      rw [hF.2.2 x hx w, mem_check]
      constructor
      · rintro ⟨y, hyx, rfl⟩
        rw [ih y.rank (hr ▸ rank_lt_of_mem_tc (subset_tc x hyx)) y (hF.2.1 x hx y hyx) rfl]
        exact ⟨y, hyx, rfl⟩
      · rintro ⟨y, hyx, rfl⟩
        rw [← ih y.rank (hr ▸ rank_lt_of_mem_tc (subset_tc x hyx)) y (hF.2.1 x hx y hyx) rfl]
        exact ⟨y, hyx, rfl⟩
  have hAD := definable2_isCheckApprox (M := M)
  have hEx : ∀ o ∈ M.carrier, ∀ x ∈ M.carrier,
      ∃ F ∈ M.carrier, IsCheckApprox o F ∧ x ∈ dom F := by
    intro o hoM x hxM
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      have hD : Definable2 M.carrier fun y F ↦ IsCheckApprox o F ∧ y ∈ dom F := by
        zfdef [hAD, def_dom_eq, dom_mem]
      have hex_y : ∀ y ∈ x, ∃ F ∈ M.carrier, IsCheckApprox o F ∧ y ∈ dom F := fun y hy ↦
        ih y.rank (hr ▸ rank_lt_of_mem_tc (subset_tc x hy)) y (TransitiveModel.trans hxM hy) rfl
      obtain ⟨S₀, hS₀M, hS₀⟩ := collection_of_definable hD hxM hex_y
      let S := ZFSet.sep (IsCheckApprox o) S₀
      have hSM : S ∈ M.carrier := sep_mem_of_definable (by zfdef [hAD]) hS₀M
      have hS : ∀ y ∈ x, ∃ F ∈ S, IsCheckApprox o F ∧ y ∈ dom F := fun y hy ↦ by
        obtain ⟨F, hFS, hFA, hyd⟩ := hS₀ y hy
        exact ⟨F, ZFSet.mem_sep.mpr ⟨hFS, hFA⟩, hFA, hyd⟩
      let F₀ := ZFSet.sUnion S
      have hF₀m : F₀ ∈ M.carrier := sUnion_mem hSM
      have hF₀_val : ∀ F ∈ S, IsCheckApprox o F := fun F hFS ↦ (ZFSet.mem_sep.mp hFS).2
      have hF₀_fn : IsFunction F₀ :=
        ⟨fun z hz ↦ by
            obtain ⟨F, hFS, hzF⟩ := ZFSet.mem_sUnion.mp hz
            exact (hF₀_val F hFS).1.1 z hzF,
         fun a b₁ b₂ h₁ h₂ ↦ by
            obtain ⟨F₁, hF₁S, h1F⟩ := ZFSet.mem_sUnion.mp h₁
            obtain ⟨F₂, hF₂S, h2F⟩ := ZFSet.mem_sUnion.mp h₂
            rw [(apply_eq_of_mem (hF₀_val F₁ hF₁S).1 h1F).symm,
                (apply_eq_of_mem (hF₀_val F₂ hF₂S).1 h2F).symm,
                hAgree o F₁ (hF₀_val F₁ hF₁S) a (mem_dom.mpr ⟨b₁, h1F⟩),
                hAgree o F₂ (hF₀_val F₂ hF₂S) a (mem_dom.mpr ⟨b₂, h2F⟩)]⟩
      have hdom_F₀ : ∀ F ∈ S, ∀ y ∈ dom F, y ∈ dom F₀ ∧ apply F₀ y = apply F y :=
        fun F hFS y hy ↦ by
          have hp₀ := ZFSet.mem_sUnion.mpr ⟨F, hFS, pair_apply_mem (hF₀_val F hFS).1 hy⟩
          exact ⟨mem_dom.mpr ⟨_, hp₀⟩, apply_eq_of_mem hF₀_fn hp₀⟩
      have hF₀_app : IsCheckApprox o F₀ :=
        ⟨hF₀_fn, fun y hy z hzy ↦ by
            obtain ⟨w, hw⟩ := mem_dom.mp hy
            obtain ⟨F, hFS, hwF⟩ := ZFSet.mem_sUnion.mp hw
            exact (hdom_F₀ F hFS z ((hF₀_val F hFS).2.1 y (mem_dom.mpr ⟨w, hwF⟩) z hzy)).1,
         fun y hy w ↦ by
            obtain ⟨v, hv⟩ := mem_dom.mp hy
            obtain ⟨F, hFS, hvF⟩ := ZFSet.mem_sUnion.mp hv
            have hyF := mem_dom.mpr ⟨v, hvF⟩
            rw [(hdom_F₀ F hFS y hyF).2, (hF₀_val F hFS).2.2 y hyF w]
            exact exists_congr fun z ↦ and_congr_right fun hzy ↦ by
              rw [(hdom_F₀ F hFS z ((hF₀_val F hFS).2.1 y hyF z hzy)).2]⟩
      by_cases hxd : x ∈ dom F₀
      · exact ⟨F₀, hF₀m, hF₀_app, hxd⟩
      · let val_x := ZFSet.prod (ZFSet.sep (fun z ↦ ∃ y ∈ x, z = apply F₀ y) (ran F₀)) {o}
        have hdom_x_sub : ∀ y ∈ x, y ∈ dom F₀ := fun y hy ↦ by
          obtain ⟨F, hFS, _, hyF⟩ := hS y hy
          exact (hdom_F₀ F hFS y hyF).1
        have hvx_m : val_x ∈ M.carrier := by
          have _ := hxM; have _ := hF₀m; have _ := hoM
          exact prod_mem (sep_mem_of_definable (by zfdef [def_app, app_mem]) (ran_mem hF₀m))
            (singleton_mem hoM)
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
          have hp₀ := ZFSet.mem_insert_of_mem (ZFSet.pair x val_x) (pair_apply_mem hF₀_fn hy)
          exact ⟨mem_dom.mpr ⟨_, hp₀⟩, apply_eq_of_mem hF₁_fn hp₀⟩
        have hF₁_app : IsCheckApprox o F₁ :=
          ⟨hF₁_fn, fun y hy z hzy ↦ by
              obtain ⟨w, hw⟩ := mem_dom.mp hy
              rcases ZFSet.mem_insert_iff.mp hw with he | hw₀
              · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
                exact (hdom_sub z (hdom_x_sub z hzy)).1
              · exact (hdom_sub z (hF₀_app.2.1 y (mem_dom.mpr ⟨w, hw₀⟩) z hzy)).1,
           fun y hy w ↦ by
              obtain ⟨v, hv⟩ := mem_dom.mp hy
              rcases ZFSet.mem_insert_iff.mp hv with he | hv₀
              · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                rw [apply_eq_of_mem hF₁_fn (ZFSet.mem_insert _ _)]
                constructor
                · intro hw
                  obtain ⟨z, hz, q, hq, rfl⟩ := ZFSet.mem_prod.mp hw
                  obtain ⟨_, z', hz', rfl⟩ := ZFSet.mem_sep.mp hz
                  rw [ZFSet.mem_singleton.mp hq]
                  exact ⟨z', hz', by rw [(hdom_sub z' (hdom_x_sub z' hz')).2]⟩
                · rintro ⟨z', hz', rfl⟩
                  have hz₀ := hdom_x_sub z' hz'
                  rw [(hdom_sub z' hz₀).2]
                  exact ZFSet.pair_mem_prod.mpr
                    ⟨ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨z', pair_apply_mem hF₀_fn hz₀⟩,
                      z', hz', rfl⟩, ZFSet.mem_singleton.mpr rfl⟩
              · have hy₀ := mem_dom.mpr ⟨v, hv₀⟩
                rw [(hdom_sub y hy₀).2, hF₀_app.2.2 y hy₀ w]
                exact exists_congr fun z ↦ and_congr_right fun hzy ↦ by
                  rw [(hdom_sub z (hF₀_app.2.1 y hy₀ z hzy)).2]⟩
        exact ⟨F₁, hF₁m, hF₁_app, mem_dom.mpr ⟨val_x, ZFSet.mem_insert _ _⟩⟩
  have hdef : Definable3 M.carrier fun o k y ↦
      ∃ F ∈ M.carrier, IsCheckApprox o F ∧ k ∈ dom F ∧ y = apply F k := by
    zfdef [hAD, def_dom_eq, dom_mem, def_app, app_mem]
  exact hdef.of_iff fun ρ hρ ↦
    ⟨fun ⟨F, _, hF, hd, he⟩ ↦ he.trans (hAgree (ρ 0) F hF (ρ 1) hd),
     fun he ↦ let ⟨F, hFM, hF, hd⟩ := hEx (ρ 0) (hρ 0) (ρ 1) (hρ 1)
       ⟨F, hFM, hF, hd, he.trans (hAgree (ρ 0) F hF (ρ 1) hd).symm⟩⟩

end CheckDef

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 2. Ambient `.fan` parameter space `fanParamSpace s c` -/

/-- Ambient base condition set containing every `(S.iters n).poset.P`. -/
def fanBaseAmb (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  ZFSet.prod (extraAmbient s c) s.base.reservoir

/-- `fanBaseAmb s c ∈ s.middle.carrier`. -/
theorem fanBaseAmb_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanBaseAmb s c ∈ s.middle.carrier :=
  prod_mem (extraAmbient_mem s c) s.base.reservoir_mem

/-- Every `(S.iters n).poset.P ⊆ fanBaseAmb s c`. -/
theorem iterP_sub_fanBaseAmb (S : RemapStageData s c P_tag δ) (n : ℕ) :
    (S.iters n).poset.P ⊆ fanBaseAmb s c := by
  intro p hp
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  exact ZFSet.pair_mem_prod.mpr
    ⟨extraZeroLift_sub_extraAmbient s c n ha, (ZFSet.mem_sep.mp hu).1⟩

/-- Ambient set containing every `(roPoset (S.iters n).poset).P`. -/
def fanRoAmb (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  powersetIn s.middle.carrier (fanBaseAmb s c)

/-- `fanRoAmb s c ∈ s.middle.carrier`. -/
theorem fanRoAmb_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanRoAmb s c ∈ s.middle.carrier :=
  powersetIn_mem (fanBaseAmb_mem s c)

/-- `(roPoset (S.iters n).poset).P ⊆ fanRoAmb s c`. -/
theorem roP_sub_fanRoAmb (S : RemapStageData s c P_tag δ) (n : ℕ) :
    (roPoset (S.iters n).poset).P ⊆ fanRoAmb s c := fun _A hA ↦
  let ⟨hAm, hAs, _, _⟩ := mem_roCarrier.mp hA
  (mem_powersetIn (fanBaseAmb_mem s c)).mpr ⟨hAm, hAs.trans (iterP_sub_fanBaseAmb S n)⟩

/-- Ambient set containing every `(normPoset (S.iters n).poset).P`. -/
def fanNormAmb (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  insert ∅ (powersetIn s.middle.carrier (fanBaseAmb s c))

/-- `fanNormAmb s c ∈ s.middle.carrier`. -/
theorem fanNormAmb_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanNormAmb s c ∈ s.middle.carrier :=
  insert_mem (empty_mem _) (powersetIn_mem (fanBaseAmb_mem s c))

/-- `(normPoset (S.iters n).poset).P ⊆ fanNormAmb s c`. -/
theorem normP_sub_fanNormAmb (S : RemapStageData s c P_tag δ) (n : ℕ) :
    (normPoset (S.iters n).poset).P ⊆ fanNormAmb s c := by
  intro x hx
  obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
  by_cases h : p = (S.iters n).poset.one
  · simp only [normElem, h, ↓reduceIte]; exact ZFSet.mem_insert _ _
  · simp only [normElem, h, ↓reduceIte]
    exact ZFSet.mem_insert_of_mem _ ((mem_powersetIn (fanBaseAmb_mem s c)).mpr
      ⟨singleton_mem (TransitiveModel.trans (S.iters n).poset.P_mem hp),
       fun _ hz ↦ iterP_sub_fanBaseAmb S n ((ZFSet.mem_singleton.mp hz) ▸ hp)⟩)

/-- Ambient set containing every `check o k` for `o ∈ fanRoAmb s c` and `k ∈ ω`. -/
def fanCheckOmegaAmb (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  ZFSet.range fun p : ZFSet.prod (fanRoAmb s c) ZFSet.omega.{u} ↦
    check (recFst p.val) (recSnd p.val)

/-- `check o k ∈ fanCheckOmegaAmb s c` whenever `o ∈ fanRoAmb s c` and `k ∈ ω`. -/
theorem check_mem_fanCheckOmegaAmb {o k : ZFSet.{u}}
    (ho : o ∈ fanRoAmb s c) (hk : k ∈ ZFSet.omega.{u}) :
    check o k ∈ fanCheckOmegaAmb s c :=
  ZFSet.mem_range.mpr ⟨⟨ZFSet.pair o k, ZFSet.pair_mem_prod.mpr ⟨ho, hk⟩⟩, by
    simp [recFst_pair, recSnd_pair]⟩

/-- `fanCheckOmegaAmb s c ∈ s.middle.carrier`. -/
theorem fanCheckOmegaAmb_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanCheckOmegaAmb s c ∈ s.middle.carrier := by
  have hD : Definable2 s.middle.carrier fun p y ↦ y = check (recFst p) (recSnd p) := by
    have hck := definable3_check (M := s.middle)
    have hf : Definable2 s.middle.carrier fun p o ↦ o = recFst p :=
      (def_recFst_eq_auto (M := s.middle.carrier)).reindex (fun | 0 => 1 | _ => 0)
    have hs : Definable2 s.middle.carrier fun p k ↦ k = recSnd p :=
      (def_recSnd_eq_auto (M := s.middle.carrier)).reindex (fun | 0 => 1 | _ => 0)
    have h : Definable2 s.middle.carrier fun p y ↦
        ∃ o ∈ s.middle.carrier, o = recFst p ∧
        ∃ k ∈ s.middle.carrier, k = recSnd p ∧ y = check o k := by
      zfdef [hf, hs, hck]
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, h1, _, _, h2, hy⟩ ↦ by rw [h1, h2] at hy; exact hy,
       fun hy ↦ ⟨_, recFst_mem (hρ 0), rfl, _, recSnd_mem (hρ 0), rfl, hy⟩⟩
  have hdom : ZFSet.prod (fanRoAmb s c) ZFSet.omega.{u} ∈ s.middle.carrier :=
    prod_mem (fanRoAmb_mem s c) omega_mem
  obtain ⟨S, hSM, hS⟩ := collection_of_definable hD hdom fun p hp ↦
    ⟨check (recFst p) (recSnd p),
     check_mem (recFst_mem (TransitiveModel.trans hdom hp))
       (recSnd_mem (TransitiveModel.trans hdom hp)), rfl⟩
  have heq : fanCheckOmegaAmb s c =
      ZFSet.sep (fun y ↦ ∃ p ∈ ZFSet.prod (fanRoAmb s c) ZFSet.omega.{u},
        y = check (recFst p) (recSnd p)) S := ZFSet.ext fun y ↦ by
    rw [fanCheckOmegaAmb, ZFSet.mem_range, ZFSet.mem_sep]
    constructor
    · rintro ⟨⟨p, hp⟩, rfl⟩
      obtain ⟨y', hy'S, hy'e⟩ := hS p hp
      exact ⟨hy'e ▸ hy'S, p, hp, rfl⟩
    · rintro ⟨_, p, hp, rfl⟩
      exact ⟨⟨p, hp⟩, rfl⟩
  rw [heq]
  exact sep_mem_of_definable (by zfdef [hD]) hSM

/-- Ambient set containing `niceSubNames (roPoset (S.iters n).poset) ω`. -/
def fanNiceRealAmb (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  powersetIn s.middle.carrier (ZFSet.prod (fanCheckOmegaAmb s c) (fanRoAmb s c))

/-- `fanNiceRealAmb s c ∈ s.middle.carrier`. -/
theorem fanNiceRealAmb_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanNiceRealAmb s c ∈ s.middle.carrier :=
  powersetIn_mem (prod_mem (fanCheckOmegaAmb_mem s c) (fanRoAmb_mem s c))

/-- Ambient set containing `ultraNiceNames (roPoset (S.iters n).poset)`. -/
def fanUltraRoAmb (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  powersetIn s.middle.carrier (ZFSet.prod (fanNiceRealAmb s c) (fanRoAmb s c))

/-- `fanUltraRoAmb s c ∈ s.middle.carrier`. -/
theorem fanUltraRoAmb_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanUltraRoAmb s c ∈ s.middle.carrier :=
  powersetIn_mem (prod_mem (fanNiceRealAmb_mem s c) (fanRoAmb_mem s c))

/-- Every `σ ∈ ultraNiceNames (roPoset (S.iters n).poset)` belongs to `fanUltraRoAmb s c`. -/
theorem ultraNiceNames_sub_fanUltraRoAmb (S : RemapStageData s c P_tag δ) (n : ℕ) :
    ultraNiceNames (roPoset (S.iters n).poset) ⊆ fanUltraRoAmb s c := by
  let P := roPoset (S.iters n).poset
  have hnn_sub : niceSubNames P ZFSet.omega.{u} ⊆ fanNiceRealAmb s c := by
    intro τ hτ
    obtain ⟨hτm, hτs⟩ := (mem_powersetIn (prod_mem
      (checkImg_mem (P := P) omega_mem) P.P_mem)).mp hτ
    refine (mem_powersetIn (prod_mem (fanCheckOmegaAmb_mem s c) (fanRoAmb_mem s c))).mpr
      ⟨hτm, fun z hz ↦ ?_⟩
    obtain ⟨ck, hck, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hτs hz)
    obtain ⟨⟨k, hk⟩, rfl⟩ := ZFSet.mem_range.mp hck
    exact ZFSet.pair_mem_prod.mpr
      ⟨check_mem_fanCheckOmegaAmb (roP_sub_fanRoAmb S n P.one_mem_P) hk,
       roP_sub_fanRoAmb S n hp⟩
  intro σ hσ
  obtain ⟨hσm, hσs⟩ := (mem_powersetIn (prod_mem (niceSubNames_mem P omega_mem) P.P_mem)).mp hσ
  refine (mem_powersetIn (prod_mem (fanNiceRealAmb_mem s c) (fanRoAmb_mem s c))).mpr
    ⟨hσm, fun z hz ↦ ?_⟩
  obtain ⟨τ, hτ, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hσs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hnn_sub hτ, roP_sub_fanRoAmb S n hp⟩

/-- Ambient set containing `laverNiceB s.middle.carrier (normPoset (S.iters n).poset).P ...`. -/
def fanLaverNiceAmb (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  powersetIn s.middle.carrier (ZFSet.prod (finSeqsCkImg s.middle.carrier) (fanNormAmb s c))

/-- `fanLaverNiceAmb s c ∈ s.middle.carrier`. -/
theorem fanLaverNiceAmb_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanLaverNiceAmb s c ∈ s.middle.carrier :=
  powersetIn_mem (prod_mem (finSeqsCkImg_mem s.middle.carrier) (fanNormAmb_mem s c))

/-- `laverNiceB` over `normPoset (S.iters n).poset` is a subset of `fanLaverNiceAmb s c`. -/
theorem laverNiceB_sub_fanLaverNiceAmb (S : RemapStageData s c P_tag δ) (n : ℕ) :
    laverNiceB s.middle.carrier (normPoset (S.iters n).poset).P
      (normPoset (S.iters n).poset).le ⊆ fanLaverNiceAmb s c := by
  intro a ha
  obtain ⟨ham, has, _⟩ := (mem_laverNiceB (normPoset (S.iters n).poset).P_mem).mp ha
  refine (mem_powersetIn (prod_mem (finSeqsCkImg_mem s.middle.carrier) (fanNormAmb_mem s c))).mpr
    ⟨ham, fun z hz ↦ ?_⟩
  obtain ⟨ck, hck, p, hp, rfl⟩ := ZFSet.mem_prod.mp (has hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hck, normP_sub_fanNormAmb S n hp⟩

/-- Ambient set containing every Laver-fan table `X_n`. -/
def fanTableAmb (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  funsIn s.middle.carrier (entries s.middle.carrier true) (fanLaverNiceAmb s c)

/-- `fanTableAmb s c ∈ s.middle.carrier`. -/
theorem fanTableAmb_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanTableAmb s c ∈ s.middle.carrier :=
  funsIn_mem (entries_mem true) (fanLaverNiceAmb_mem s c)

/-- Ambient set containing every `ω`-sequence of Laver-fan tables. -/
def fanTableSeqAmb (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  funsIn s.middle.carrier ZFSet.omega.{u} (fanTableAmb s c)

/-- `fanTableSeqAmb s c ∈ s.middle.carrier`. -/
theorem fanTableSeqAmb_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanTableSeqAmb s c ∈ s.middle.carrier :=
  funsIn_mem omega_mem (fanTableAmb_mem s c)

/-- Ambient set containing every stem `Numbering s.middle.carrier m`. -/
def fanNumberingAmb (s : WideSource.{u}) (_c : Construction s.ground.carrier) : ZFSet.{u} :=
  funsIn s.middle.carrier ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})

/-- `fanNumberingAmb s c ∈ s.middle.carrier`. -/
theorem fanNumberingAmb_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanNumberingAmb s c ∈ s.middle.carrier :=
  funsIn_mem omega_mem (finSeqs_mem_of_mem omega_mem)

/-- Canonical `.fan` step parameter space in `s.middle.carrier`, holding `∅` and
every `(req, (m, (U_ro0, X_seq)))` tuple. -/
def fanParamSpace (s : WideSource.{u}) (c : Construction s.ground.carrier) : ZFSet.{u} :=
  insert ∅ (ZFSet.prod (requestsWide s.middle.carrier)
    (ZFSet.prod (fanNumberingAmb s c) (ZFSet.prod (fanUltraRoAmb s c) (fanTableSeqAmb s c))))

/-- `fanParamSpace s c ∈ s.middle.carrier`. -/
theorem fanParamSpace_mem (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    fanParamSpace s c ∈ s.middle.carrier :=
  insert_mem (empty_mem _)
    (prod_mem requestsWide_mem (prod_mem (fanNumberingAmb_mem s c)
      (prod_mem (fanUltraRoAmb_mem s c) (fanTableSeqAmb_mem s c))))

/-- `∅ ∈ fanParamSpace s c`. -/
theorem empty_mem_fanParamSpace (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    (∅ : ZFSet.{u}) ∈ fanParamSpace s c :=
  ZFSet.mem_insert _ _

/-! ### 3. Packing `params'` to discharge `FanStepArgs.hmp_prev` -/

/-- Pack all parameters needed by `FanStepArgs.hmp_prev` into a single set in
`s.middle.carrier` (with zero `P_tag`-in-`gm` assumptions). -/
def packFanParams (st_params st_kinds books_seq iterP_seq iterLe_seq
    m U_ro0 U0 X_seq emb_seq emb'_seq : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair st_params (ZFSet.pair st_kinds (ZFSet.pair books_seq
    (ZFSet.pair iterP_seq (ZFSet.pair iterLe_seq
      (ZFSet.pair m (ZFSet.pair U_ro0 (ZFSet.pair U0
        (ZFSet.pair X_seq (ZFSet.pair emb_seq emb'_seq)))))))))

/-- `packFanParams ... ∈ s.middle.carrier` whenever each component lies in `s.middle.carrier`. -/
theorem packFanParams_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 : ZFSet.{u}}
    (h1 : a1 ∈ M) (h2 : a2 ∈ M) (h3 : a3 ∈ M) (h4 : a4 ∈ M) (h5 : a5 ∈ M)
    (h6 : a6 ∈ M) (h7 : a7 ∈ M) (h8 : a8 ∈ M) (h9 : a9 ∈ M) (h10 : a10 ∈ M)
    (h11 : a11 ∈ M) :
    packFanParams a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 ∈ M :=
  pair_mem h1 (pair_mem h2 (pair_mem h3 (pair_mem h4 (pair_mem h5
    (pair_mem h6 (pair_mem h7 (pair_mem h8 (pair_mem h9 (pair_mem h10 h11)))))))))

/-- Unconditional `FanStepArgs.hmp_prev` from `packFanParams`. -/
theorem hmp_prev_of_packFanParams {T : WideThetaChoice s c}
    {st : IndExtState s c P_tag δ T.θ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {books_seq iterP_seq iterLe_seq m U_ro0 U0 X_seq emb_seq emb'_seq : ZFSet.{u}}
    {U : ℕ → ZFSet.{u}} {U_ro : ℕ → ZFSet.{u}} {X : ℕ → ZFSet.{u}}
    (hδ_ord : δ.IsOrdinal)
    (hbooks : ∀ n, apply books_seq (zfNat n) = st.stage.books n)
    (hiterP : ∀ n, apply iterP_seq (zfNat n) = (st.stage.iters n).poset.P)
    (hiterLe : ∀ n, apply iterLe_seq (zfNat n) = (st.stage.iters n).poset.le)
    (hU0 : U 0 = U0) (hUro0 : U_ro 0 = U_ro0)
    (hX : ∀ j, apply X_seq (zfNat j) = X j)
    (hemb : ∀ n k, apply emb_seq (ZFSet.pair (zfNat n) (zfNat k)) = (st.stage.emb n k).fn)
    (hemb' : ∀ n k, apply emb'_seq (ZFSet.pair (zfNat n) (zfNat k)) = (S'.emb n k).fn) :
    let params' := packFanParams st.params st.stage.kinds books_seq iterP_seq iterLe_seq
      m U_ro0 U0 X_seq emb_seq emb'_seq
    ∀ (gm : GoodCutModel s T.θ), ModelParams S' params' gm →
      ModelParams st.stage st.params gm ∧
      m ∈ gm.middleSubmodel ∧ U_ro 0 ∈ gm.middleSubmodel ∧ U 0 ∈ gm.middleSubmodel ∧
      (∀ j, X j ∈ gm.middleSubmodel) ∧
      (∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel) ∧
      (∀ j, ∀ p ∈ (st.stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply (st.stage.emb 0 j).fn p ∈ gm.middleSubmodel) ∧
      (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
        apply (S'.emb n k).fn p ∈ gm.middleSubmodel) := by
  intro params' gm mp'
  have hθM := T.mem_middle
  have hθReg := mp'.theta_reg_M
  have hWθ : ZFSet.omega.{u} ∈ T.θ := T.omega_lt
  have hEl := mp'.elem.2.2
  have hp := mp'.params_mem
  have hδ_M₀ : δ ∈ gm.M₀ := by
    let Hg := heredCardLtIn s.ground.carrier T.θ
    have hHg_tr : Hg.IsTransitive :=
      heredCardLtIn_isTransitive gm.theta_mem gm.theta_reg.1
    have hsucc_H : insert δ δ ∈ Hg := gm.M₀_elem.2.2.1 mp'.delta_mem
    have hδ_H : δ ∈ Hg := hHg_tr.mem_trans (ZFSet.mem_insert δ δ) hsucc_H
    let φ : ZFFormula := .all (.iff (.mem 0 1) (.ex (.and (.mem 0 3) (.mem 1 0))))
    have hδ_un : ∀ x ∈ Hg, Realize { z : ZFSet.{u} | z ∈ Hg } φ
        (envCons x (fun _ ↦ insert δ δ)) ↔ x = δ := by
      intro x hxH
      have hreal : Realize { z : ZFSet.{u} | z ∈ Hg } φ
          (envCons x (fun _ ↦ insert δ δ)) ↔
          ∀ z ∈ Hg, z ∈ x ↔ ∃ y ∈ Hg, y ∈ insert δ δ ∧ z ∈ y := by
        simp only [φ, ZFFormula.all, ZFFormula.iff, ZFFormula.imp, Realize,
          Set.mem_ofPred_eq, envCons_zero, envCons_succ, not_exists, not_and, not_not]
        exact forall₂_congr fun _ _ ↦ by
          simp only [not_imp, not_forall, not_not]
          exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h1, fun hb ↦ Classical.byContradiction fun ha ↦ h2 ⟨hb, ha⟩⟩,
            fun ⟨h1, h2⟩ ↦ ⟨h1, fun ⟨hb, ha⟩ ↦ ha (h2 hb)⟩⟩
      rw [hreal]
      constructor
      · intro h
        refine ZFSet.ext fun z ↦ ?_
        constructor
        · intro hz
          have hzH : z ∈ Hg := hHg_tr.mem_trans hz hxH
          obtain ⟨y, _, hy, hzy⟩ := (h z hzH).mp hz
          rcases ZFSet.mem_insert_iff.mp hy with rfl | hyδ
          · exact hzy
          · exact hδ_ord.isTransitive.mem_trans hzy hyδ
        · intro hz
          have hzH : z ∈ Hg := hHg_tr.mem_trans hz hδ_H
          exact (h z hzH).mpr ⟨δ, hδ_H, ZFSet.mem_insert δ δ, hz⟩
      · intro hx z hzH
        rw [hx]
        constructor
        · intro hz; exact ⟨δ, hδ_H, ZFSet.mem_insert δ δ, hz⟩
        · rintro ⟨y, _, hy, hzy⟩
          rcases ZFSet.mem_insert_iff.mp hy with rfl | hyδ
          · exact hzy
          · exact hδ_ord.isTransitive.mem_trans hzy hyδ
    exact elemSubmodel_mem_of_unique_def gm.M₀_elem.2.2 (fun _ ↦ mp'.delta_mem) hδ_H hδ_un
  have p1 := elemSubmodel_pair_proj_mem hθM hθReg hEl hp
  have p2 := elemSubmodel_pair_proj_mem hθM hθReg hEl p1.2
  have p3 := elemSubmodel_pair_proj_mem hθM hθReg hEl p2.2
  have p4 := elemSubmodel_pair_proj_mem hθM hθReg hEl p3.2
  have p5 := elemSubmodel_pair_proj_mem hθM hθReg hEl p4.2
  have p6 := elemSubmodel_pair_proj_mem hθM hθReg hEl p5.2
  have p7 := elemSubmodel_pair_proj_mem hθM hθReg hEl p6.2
  have p8 := elemSubmodel_pair_proj_mem hθM hθReg hEl p7.2
  have p9 := elemSubmodel_pair_proj_mem hθM hθReg hEl p8.2
  have p10 := elemSubmodel_pair_proj_mem hθM hθReg hEl p9.2
  have h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel :=
    elemSubmodel_empty_mem hθM hθReg hWθ hEl ⟨_, hp⟩
  have hzf : ∀ n : ℕ, zfNat.{u} n ∈ gm.middleSubmodel := fun n ↦ by
    induction n with
    | zero => exact h0N
    | succ n ih => exact elemSubmodel_insert_mem hθM hθReg hWθ hEl ih ih
  have hpair_mem : ∀ {a b : ZFSet.{u}}, a ∈ gm.middleSubmodel → b ∈ gm.middleSubmodel →
      ZFSet.pair a b ∈ gm.middleSubmodel := fun ha hb ↦
    elemSubmodel_pair_mem hθM hθReg hWθ hEl ha hb
  have hst_emb : ∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel := fun n k ↦ by
    rw [← hemb n k]
    exact elemSubmodel_apply_mem_h hθM hθReg hEl p10.1 (hpair_mem (hzf n) (hzf k))
  have hS'_emb : ∀ n k, (S'.emb n k).fn ∈ gm.middleSubmodel := fun n k ↦ by
    rw [← hemb' n k]
    exact elemSubmodel_apply_mem_h hθM hθReg hEl p10.2 (hpair_mem (hzf n) (hzf k))
  have hmp_st : ModelParams st.stage st.params gm :=
    { elem := mp'.elem
      theta_reg_M := mp'.theta_reg_M
      aleph1_lt_theta := mp'.aleph1_lt_theta
      delta_mem := hδ_M₀
      kinds_mem := p2.1
      books_mem := fun n ↦ by
        rw [← hbooks n]; exact elemSubmodel_apply_mem_h hθM hθReg hEl p3.1 (hzf n)
      params_mem := p1.1
      X_mem := mp'.X_mem
      forest_mem := mp'.forest_mem
      pow_X_H := mp'.pow_X_H
      iterP_mem := fun n ↦ by
        rw [← hiterP n]; exact elemSubmodel_apply_mem_h hθM hθReg hEl p4.1 (hzf n)
      iterLe_mem := fun n ↦ by
        rw [← hiterLe n]; exact elemSubmodel_apply_mem_h hθM hθReg hEl p5.1 (hzf n)
      baseP_mem := mp'.baseP_mem
      baseLe_mem := mp'.baseLe_mem
      threads_gen := mp'.threads_gen }
  refine ⟨hmp_st, p6.1, hUro0 ▸ p7.1, hU0 ▸ p8.1,
    fun j ↦ by rw [← hX j]; exact elemSubmodel_apply_mem_h hθM hθReg hEl p9.1 (hzf j),
    hst_emb,
    fun j p _ hpN ↦ elemSubmodel_apply_mem_h hθM hθReg hEl (hst_emb 0 j) hpN,
    fun n k p _ hpN ↦ elemSubmodel_apply_mem_h hθM hθReg hEl (hS'_emb n k) hpN⟩

/-! ### 4. Direct `.fan` step constructors (`step_fan_of_name`, `step_fan_of_request`) -/

/-- Unpack a normalized `CaptureIteration.row` into a `PairTest` row over `I.poset.P`
(exact row formula produced by `PairIter.pushFanOfTable`). -/
def fanRowOfTable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
    {f j : ZFSet.{u}} (I : PairIter C B f j) (X : ZFSet.{u}) : ZFSet.{u} :=
  let R := row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true
  ZFSet.sep (fun z ↦ ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true,
    ∃ e' ∈ entries M.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
      ZFSet.pair (normElem I.poset.one p) (ZFSet.pair e e') ∈ R)
    (ZFSet.prod I.poset.P (ZFSet.prod (entries M.carrier true) (entries M.carrier true)))

/-- `fanRowOfTable I X` is valid and pushes directly onto `I` via `PairIter.pushLaw`,
with zero `sorry` and exact `apply (books') j = fanRowOfTable I X`. -/
theorem pushFanRow_spec {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
    {j f m U X : ZFSet.{u}} (I : PairIter C B f j) (hj : j ∈ C.κ)
    (L : CaptureIteration.Table (normPoset I.poset) m U X true) :
    fanRowOfTable I X ∈ M.carrier ∧
    PairIter C B (insert (ZFSet.pair j (fanRowOfTable I X)) (restrict f j)) (insert j j) ∧
    (∀ {a u e e'},
      PairTest (insert (ZFSet.pair j (fanRowOfTable I X)) (restrict f j)) j a u e e' →
      u ∈ C.pool j ∧ e ∈ entries M.carrier true ∧ e' ∈ entries M.carrier true) ∧
    ∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
      ∀ e' ∈ entries M.carrier true,
      PairTest (insert (ZFSet.pair j (fanRowOfTable I X)) (restrict f j)) j a u e e' ↔
        ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true := by
  let R := row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true
  have _ : R ∈ M.carrier :=
    row_mem (normPoset I.poset).P_mem (normPoset I.poset).le_mem L.mem true
  have hne_d : Definable2 M.carrier fun x p ↦ x = normElem I.poset.one p := by
    have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
    have _ := I.poset.one_mem
    have hsing : Definable2 M.carrier fun x p ↦ ∀ z ∈ M.carrier, z ∈ x ↔ z = p := by zfdef
    have hd : Definable2 M.carrier fun x p ↦
        (p = I.poset.one ∧ x = ∅) ∨
        (p ≠ I.poset.one ∧ ∀ z ∈ M.carrier, z ∈ x ↔ z = p) := by zfdef [hsing]
    exact hd.of_iff fun ρ hρ ↦ by
      have hs_iff : (∀ z ∈ M.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
        constructor
        · intro h; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M.carrier
          · rw [ZFSet.mem_singleton]; exact h z hz
          · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
              fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
        · intro he z _; rw [he, ZFSet.mem_singleton]
      dsimp only; rw [hs_iff]; unfold normElem; split_ifs with h <;> simp [h]
  have hy_mem : fanRowOfTable I X ∈ M.carrier := by
    have _ := I.poset.P_mem; have _ := entries_mem (V := M.carrier) true
    have _ := (normPoset I.poset).P_mem
    have hd : Definable1 M.carrier fun z ↦
        ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true, ∃ e' ∈ entries M.carrier true,
          z = ZFSet.pair p (ZFSet.pair e e') ∧
          ∃ x ∈ (normPoset I.poset).P, x = normElem I.poset.one p ∧
            ZFSet.pair x (ZFSet.pair e e') ∈ R := by zfdef [hne_d]
    have hd' : Definable1 M.carrier fun z ↦
        ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true,
          ∃ e' ∈ entries M.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
            ZFSet.pair (normElem I.poset.one p) (ZFSet.pair e e') ∈ R :=
      hd.of_iff fun _ _ ↦
        ⟨fun ⟨p, hp, e, he, e', he', hz, _, _, heq, hr⟩ ↦
            ⟨p, hp, e, he, e', he', hz, heq ▸ hr⟩,
         fun ⟨p, hp, e, he, e', he', hz, hr⟩ ↦
            ⟨p, hp, e, he, e', he', hz, normElem I.poset.one p,
              mem_normDom.mpr ⟨p, hp, rfl⟩, rfl, hr⟩⟩
    exact sep_mem_of_definable hd'
      (prod_mem I.poset.P_mem (prod_mem (entries_mem true) (entries_mem true)))
  have hmem_y : ∀ {a u e e'}, a ∈ B.P → u ∈ C.pool j →
      e ∈ entries M.carrier true → e' ∈ entries M.carrier true →
      (ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ fanRowOfTable I X ↔
        ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈ R) := by
    intro a u e e' ha hu he he'
    simp only [fanRowOfTable, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, p, _, e₁, _, e₁', _, hp, hr⟩
      obtain ⟨rfl, hpe⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      exact hr
    · intro hr
      exact ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩,
        ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, e, he, e', he', rfl, hr⟩
  have hlaw : PairLaw C B (insert (ZFSet.pair j (fanRowOfTable I X)) (restrict f j)) j := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a u e ha hu he
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he]
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
      exact (L.row_iff hp he he).mpr fun _ _ _ _ hx ↦ hx
    · intro a u e e' e'' ha hu he he' he'' h1 h2
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'']
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'] at h1
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he' he''] at h2
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
      exact (L.row_iff hp he he'').mpr fun G hG hGm _ hx ↦
        (L.row_iff hp he' he'').mp h2 G hG hGm ((L.row_iff hp he he').mp h1 G hG hGm hx)
    · intro a b u v e e' hab hu hv huv he he' h1
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_left (mem_pool.mpr hu) he he']
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_right (mem_pool.mpr hv) he he'] at h1
      have hlt : ∀ l ∈ j, apply f l =
          apply (insert (ZFSet.pair j (fanRowOfTable I X)) (restrict f j)) l :=
        fun l hl ↦ (apply_insert_restrict_lt_pp I hl).symm
      have hle : I.poset.Le (ZFSet.pair a u) (ZFSet.pair b v) :=
        I.le_iff.mpr ⟨hab.mem_left, mem_pool.mpr hu, hab.mem_right, mem_pool.mpr hv, hab,
          (pairExtends_congr_lt hlt hv).mpr huv⟩
      have hp₁ := ZFSet.pair_mem_prod.mpr ⟨hab.mem_left, mem_pool.mpr hu⟩
      have hp₂ := ZFSet.pair_mem_prod.mpr ⟨hab.mem_right, mem_pool.mpr hv⟩
      exact (L.row_iff (mem_normDom.mpr ⟨_, hp₁, rfl⟩) he he').mpr fun G hG hGm ↦
        (L.row_iff (mem_normDom.mpr ⟨_, hp₂, rfl⟩) he he').mp h1 G hG
          (hG.upward hGm (mem_normDom.mpr ⟨_, hp₂, rfl⟩) ((normPoset_le hp₁ hp₂).mpr hle))
    · intro n ξ η hn hξ hη
      obtain ⟨ζ, hζ, hm⟩ := L.meet hn hξ hη
      refine ⟨ζ, hζ, fun a ha u hu ↦ ?_⟩
      have hidx : n ∈ letters M.carrier true := hn
      have hξe := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
      have hηe := ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
      have hζe := ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
      rw [PairTest, PairTest, apply_insert_restrict_self_pp I,
        hmem_y ha hu hζe hξe, hmem_y ha hu hζe hηe]
      exact ⟨(L.row_iff hp hζe hξe).mpr fun G hG _ x hx ↦
          (ZFSet.mem_inter.mp ((hm G hG).symm ▸ hx)).1,
        (L.row_iff hp hζe hηe).mpr fun G hG _ x hx ↦
          (ZFSet.mem_inter.mp ((hm G hG).symm ▸ hx)).2⟩
  refine ⟨hy_mem, I.pushLaw hj hy_mem hlaw, ?_, ?_⟩
  · intro a u e e' hpt
    rw [PairTest, apply_insert_restrict_self_pp I, fanRowOfTable, ZFSet.mem_sep] at hpt
    obtain ⟨_, p, hp, e₁, he₁, e₁', he₁', heq, _⟩ := hpt
    obtain ⟨hp_eq, hee⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hee
    exact ⟨(ZFSet.pair_mem_prod.mp (hp_eq ▸ hp)).2, he₁, he₁'⟩
  · intro a ha u hu e he e' he'
    rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha hu he he']

/-- Exact `FanStepOutcome` bundle returned by `step_fan_of_name` and `step_fan_of_request`,
containing `S'`, `params'`, `FanStepArgs T st S' params'`, the served `U_ro0` properties,
and the exact row equality at `δ`. -/
structure FanStepOutcome {T : WideThetaChoice s c}
    (st : IndExtState s c P_tag δ T.θ)
    (S_cfg : ZFSet.{u}) (D : CaptureFormula.Data s.middle.carrier S_cfg c.X
      (seeds s.middle.carrier c.X S_cfg))
    (P : CreatureQSet.Params s.middle.carrier) (W_name : ZFSet.{u}) : Type (u + 1) where
  /-- Extended `RemapStageData` at `insert δ δ`. -/
  S' : RemapStageData s c P_tag (insert δ δ)
  /-- Updated parameter package in `s.middle.carrier`. -/
  params' : ZFSet.{u}
  /-- Complete `FanStepArgs` feeding directly into `FanStepArgs.run`. -/
  args : FanStepArgs T st S' params'
  /-- Served base ultrafilter name in `ultraNiceNames (roPoset (st.stage.iters 0).poset)`. -/
  U_ro0_in : args.U_ro 0 ∈ ultraNiceNames (roPoset (st.stage.iters 0).poset)
  /-- `Stage graph` holds in every stage-0 generic extension. -/
  stage_graph : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters 0).poset) G₀,
    CaptureFormula.Stage CaptureFormula.graph
      (s.middle.extend (roPoset (st.stage.iters 0).poset) hG₀).carrier
      (val G₀ (args.U_ro 0)) (D.token (D.graphs P)) δ (val G₀ W_name)
  /-- Exact row equality between `S'.books n` at `δ` and `fanRowOfTable`. -/
  books_at : ∀ n, apply (S'.books n) δ = fanRowOfTable (st.stage.iters n) (args.X n)
  /-- Exact `FanTableLevel` coherence between `X n` and `X (n + 1)`. -/
  hstep : ∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
    P_tag.InSliceUpTo (n + 1) ξ →
    ∀ G, IsGeneric (normPoset (st.stage.iters (n + 1)).poset) G →
      val G (apply (args.X (n + 1)) (ZFSet.pair r ξ)) =
        val ((normConjEmbed (st.stage.emb n 1)).preimage G)
          (apply (args.X n) (ZFSet.pair r ξ))

/-- Helper: extract `Base`, `Measurable`, and `HasLists` from `Stage graph` at stage `0`. -/
theorem stage_graph_fan_props
    {S : RemapStageData s c P_tag δ} {S_cfg : ZFSet.{u}}
    (hb : CaptureFrame.Base s.middle.carrier c.X S_cfg)
    (D : CaptureFormula.Data s.middle.carrier S_cfg c.X
      (seeds s.middle.carrier c.X S_cfg))
    (P : CreatureQSet.Params s.middle.carrier)
    (hδ : δ ∈ s.base.κ)
    (hsec₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    {W_name U_ro0 : ZFSet.{u}}
    (hU₀n : Name (roPoset (S.iters 0).poset) U_ro0)
    (hsg : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      CaptureFormula.Stage CaptureFormula.graph
        (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
        (val G₀ U_ro0) (D.token (D.graphs P)) δ (val G₀ W_name)) :
    (∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      Narrow.IsUltra (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
        (val G₀ U_ro0)) ∧
    (∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      CaptureFrame.Base (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X S_cfg) ∧
    (∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      Measurable S_cfg
        (tests (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X S_cfg)
        (val G₀ U_ro0)) ∧
    (∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      CaptureTraces.Sections (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X) ∧
    (∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      NodeFilter s.middle.carrier
        (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
        S_cfg (tests (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X S_cfg)
        (val G₀ U_ro0)) := by
  have _ := hδ
  have hsec_ro : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      CaptureTraces.Sections (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X :=
    fun G₀ hG₀ ↦ by
      obtain ⟨hG_raw, -, hW_eq⟩ := Tools.roPreFilter_generic hG₀
      have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → CaptureTraces.Sections W₁ c.X → CaptureTraces.Sections W₂ c.X := by
        rintro _ _ _ _ rfl; exact id
      exact hcast hW_eq.symm (hsec₀ _ hG_raw)
  have hBase_ro : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      CaptureFrame.Base (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X S_cfg :=
    fun _ hG₀ ↦ hb.lift (subset_genericExtension _ hG₀.one_mem)
  have hnf : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      NodeFilter s.middle.carrier
        (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
        S_cfg (tests (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X S_cfg)
        (val G₀ U_ro0) := fun G₀ hG₀ ↦ by
    have hsub : s.middle.carrier ⊆ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier :=
      subset_genericExtension (roPoset (S.iters 0).poset) hG₀.one_mem
    have hgen := CaptureModels.generated hb hsub (hsec_ro G₀ hG₀)
    have halg := (hBase_ro G₀ hG₀).algebra (hsec_ro G₀ hG₀)
    exact ((D.stage_iff hsub (D.graphs_mem P) hgen halg (hU₀n.value hG₀)).mp (hsg G₀ hG₀)).1
  exact ⟨fun G₀ hG₀ ↦ (hnf G₀ hG₀).ultra, hBase_ro,
    fun G₀ hG₀ ↦ (hnf G₀ hG₀).limits, hsec_ro, hnf⟩

set_option linter.longDeclaration false in
/-- Helper: build `S'`, `FanStepArgs`, and exact row equality from a concrete
`U_ro0` serving `W_name` and a concrete `FanTableLevel` sequence `L` (shared by
`step_fan_of_name`, `htot_fan_exact`, and `realize_fan_exact`). -/
def build_fan_outcome_of_levels {T : WideThetaChoice s c}
    (st : IndExtState s c P_tag δ T.θ)
    {S_cfg : ZFSet.{u}}
    (hb : CaptureFrame.Base s.middle.carrier c.X S_cfg)
    (D : CaptureFormula.Data s.middle.carrier S_cfg c.X
      (seeds s.middle.carrier c.X S_cfg))
    (P : CreatureQSet.Params s.middle.carrier)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier)
    (hkind_fn : IsFunction st.stage.kinds)
    (hbook_δ : ∀ n, restrict (st.stage.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (st.stage.iters n).sub
        |>.earlier s.generic).carrier)
    (hanswers_top : ∀ n, ∀ m',
      ∀ J : PairIter s.base (extraZeroLift s c n) (st.stage.books n) m',
        m' ⊆ δ → PairIter.Answers J (st.stage.iters n))
    {W_name m U_ro0 : ZFSet.{u}}
    (_hm : Numbering s.middle.carrier m)
    (hU₀_in : U_ro0 ∈ ultraNiceNames (roPoset (st.stage.iters 0).poset))
    (hU₀n : Name (roPoset (st.stage.iters 0).poset) U_ro0)
    (hsg : ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters 0).poset) G₀,
      CaptureFormula.Stage CaptureFormula.graph
        (s.middle.extend (roPoset (st.stage.iters 0).poset) hG₀).carrier
        (val G₀ U_ro0) (D.token (D.graphs P)) δ (val G₀ W_name))
    {U_ro U : ℕ → ZFSet.{u}}
    (hUro0 : U_ro 0 = U_ro0)
    (hUn : ∀ j, Name (roPoset (st.stage.iters j).poset) (U_ro j))
    (hfam : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters j).poset) G,
      IsFamily (s.middle.extend (roPoset (st.stage.iters j).poset) hG).carrier (val G (U_ro j)))
    (hU_eq : ∀ j, ∀ G, ∀ _hG : IsGeneric (st.stage.iters j).poset G,
      val (normFilter (st.stage.iters j).poset G) (U j) =
        val (roFilter (st.stage.iters j).poset G) (U_ro j))
    (hLim : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters j).poset) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn j).value hG) (hfam j G hG)) c.X (zfNat k))
    (hLift : ∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (st.stage.iters j).poset G₁,
      let G₀ := (st.stage.emb 0 j).preimage G₁
      let hG₀ : IsGeneric (st.stage.iters 0).poset G₀ := (st.stage.emb 0 j).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (st.stage.iters j).poset G₁) (U_ro j) =
        familyLift (s.middle.extend (st.stage.iters j).poset hG₁).carrier
          (val (roFilter (st.stage.iters j).poset G₁) (iterZName st.stage j))
          (pairOfUltraFam (s.middle.extend (st.stage.iters 0).poset hG₀).carrier
            c.X (val (roFilter (st.stage.iters 0).poset G₀) (U_ro 0)) j) j)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (st.stage.iters (n + k)).poset) G₁,
        projImage (roPoset (st.stage.iters n).poset) (roProjGraph (st.stage.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName st.stage (n + k)))
        LargeTransfer (s.middle.extend (roPoset (st.stage.iters n).poset) hG₀).carrier
          (s.middle.extend (roPoset (st.stage.iters (n + k)).poset) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          c.X y k)
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters (n + k)).poset) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (s.middle.extend (roPoset (st.stage.iters n).poset)
          ((roCompleteEmbed (st.stage.emb n k)).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((roCompleteEmbed (st.stage.emb n k)).preimage G) (U_ro n)) t ↔
        A ∈ fanAt (val G (U_ro (n + k))) t)
    (L : ∀ n, FanTableLevel P_tag (normPoset (st.stage.iters n).poset) m (U n) (n + 1))
    (hstep : ∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
      P_tag.InSliceUpTo (n + 1) ξ →
      ∀ G, IsGeneric (normPoset (st.stage.iters (n + 1)).poset) G →
        val G (apply (L (n + 1)).X (ZFSet.pair r ξ)) =
          val ((normConjEmbed (st.stage.emb n 1)).preimage G)
            (apply (L n).X (ZFSet.pair r ξ)))
    (hpack : ∀ (S' : RemapStageData s c P_tag (insert δ δ)),
      ∃ params' ∈ s.middle.carrier,
        ∀ (gm : GoodCutModel s T.θ), ModelParams S' params' gm →
          ModelParams st.stage st.params gm ∧
          m ∈ gm.middleSubmodel ∧ U_ro 0 ∈ gm.middleSubmodel ∧ U 0 ∈ gm.middleSubmodel ∧
          (∀ j, (L j).X ∈ gm.middleSubmodel) ∧
          (∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel) ∧
          (∀ j, ∀ p ∈ (st.stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
            apply (st.stage.emb 0 j).fn p ∈ gm.middleSubmodel) ∧
          (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
            apply (S'.emb n k).fn p ∈ gm.middleSubmodel)) :
    Σ' (out : FanStepOutcome st S_cfg D P W_name), ∀ n, out.args.X n = (L n).X := by
  let S := st.stage
  have hS := stage_graph_fan_props hb D P hδ st.sections hU₀n hsg
  have hTr₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      TraceCCC (s.middle.extend (S.iters 0).poset hG₀).carrier c.X :=
    fun _ hG₀ ↦ traceCCC_of_towerRO st.towerRO hG₀
  have hlists : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
        HasLists (widths s.middle.carrier) (Bound s.middle.carrier)
          (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier
          (((L 0).tbl.fan.system (normFilter_generic hG)).fan t) := by
    intro G hG t ht
    obtain ⟨hGr, hWr⟩ := Tools.ro_generic_of hG
    have hWn := genericExtension_normFilter_eq hG
    have hW_eq : (s.middle.extend (roPoset (S.iters 0).poset) hGr).carrier =
        (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier :=
      hWr.trans hWn.symm
    have hnf0 := hS.2.2.2.2 _ hGr
    have hsub0 : s.middle.carrier ⊆ (s.middle.extend (roPoset (S.iters 0).poset) hGr).carrier :=
      subset_genericExtension _ hGr.one_mem
    have hCH0 : CHIn (s.middle.extend (roPoset (S.iters 0).poset) hGr).carrier := by
      have hc : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → CHIn W₁ → CHIn W₂ := by rintro _ _ _ _ rfl; exact id
      exact hc hWr.symm (prefix_chIn_of_stage S hδ hG)
    have hlist0 : HasLists (widths s.middle.carrier) (Bound s.middle.carrier)
        (s.middle.extend (roPoset (S.iters 0).poset) hGr).carrier (val (roFilter _ G) U_ro0) :=
      hnf0.lists.hasLists hsub0 ((hS.2.1 _ hGr).algebra (hS.2.2.2.1 _ hGr))
        ((hS.2.1 _ hGr).stored hCH0) hnf0.ultra
    have hfan_eq : ((L 0).tbl.fan.system (normFilter_generic hG)).fan t =
        val (roFilter (S.iters 0).poset G) U_ro0 := by
      change fanAt (val (normFilter (S.iters 0).poset G) (U 0)) t = _
      rw [hU_eq 0 G hG, hUro0]
      exact fanAt_const (hS.1 _ hGr)
    rw [hfan_eq]
    have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
        W₁ = W₂ → HasLists (widths s.middle.carrier) (Bound s.middle.carrier) W₁
          (val (roFilter (S.iters 0).poset G) U_ro0) →
        HasLists (widths s.middle.carrier) (Bound s.middle.carrier) W₂
          (val (roFilter (S.iters 0).poset G) U_ro0) := by rintro _ _ _ _ rfl; exact id
    exact hcast hW_eq hlist0
  have hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        ∀ C' D', C' ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
          CaptureBorelStep.HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) C' D' →
          ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) D' →
          ¬ evalCodeOn
            (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C' y :=
    fun n k G₀ hG₀ G₁ hG₁ hp C' D' hC' hE hN ↦
      st.towerRO.toReadTableTower.code_nonpos_false n k G₀ hG₀ C' D' hC' hE hN G₁ hG₁ hp
  let kinds' := insert (ZFSet.pair δ CoordKind.fan.toZF) (restrict S.kinds δ)
  have hfan_self : apply kinds' δ = CoordKind.fan.toZF := by
    have hkfn : IsFunction kinds' :=
      ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
          (fun h ↦ ⟨δ, CoordKind.fan.toZF, h⟩) (fun h ↦ hkind_fn.1 z (mem_restrict.mp h).1),
       fun a b₁ b₂ h1 h2 ↦ by
        rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2'
        · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
        · obtain ⟨_, l, hl, _, he⟩ := mem_restrict.mp h2'
          exact (ZFSet.mem_irrefl _ (((ZFSet.pair_inj.mp e1).1.symm.trans
            (ZFSet.pair_inj.mp he).1) ▸ hl)).elim
        · obtain ⟨_, l, hl, _, he⟩ := mem_restrict.mp h1'
          exact (ZFSet.mem_irrefl _ (((ZFSet.pair_inj.mp e2).1.symm.trans
            (ZFSet.pair_inj.mp he).1) ▸ hl)).elim
        · exact hkind_fn.2 a b₁ b₂ (mem_restrict.mp h1').1 (mem_restrict.mp h2').1⟩
    exact apply_eq_of_mem hkfn (ZFSet.mem_insert _ _)
  let embN : ∀ n k, CompleteEmbedding (normPoset (S.iters n).poset)
      (normPoset (S.iters (n + k)).poset) := fun n k ↦ normConjEmbed (S.emb n k)
  have hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G)
          (apply (L (n + (k + 1))).X (remapEntryAt P_tag kinds' (n + 1) δ e)) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G))
          (apply (L n).X e) := by
    intro n k G hG e he
    have hemb0 : ∀ a, ∀ p ∈ (normPoset (S.iters a).poset).P,
        apply (embN a 0).fn p = p := fun a p hp ↦ by
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
      rw [apply_normConjEmbed (S.emb a 0) hq, S.apply_emb_zero a hq]
    have hcomm : ∀ a b r, ∀ p ∈ (normPoset (S.iters a).poset).P,
        apply (embN a (b + r)).fn p =
          apply (embN (a + b) r).fn (apply (embN a b).fn p) := fun a b r p hp ↦ by
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hp
      rw [apply_normConjEmbed (S.emb a (b + r)) hq,
          apply_normConjEmbed (S.emb a b) hq,
          apply_normConjEmbed (S.emb (a + b) r) ((S.emb a b).apply_mem_P hq)]
      have hcomm_one : ∀ x y, x = y → (S.iters x).poset.one = (S.iters y).poset.one := by
        rintro x _ rfl; rfl
      rw [hcomm_one (a + (b + r)) (a + b + r) (Nat.add_assoc a b r).symm]
      exact congrArg (normElem _) (S.emb_comm a b r hq)
    have h := fan_eval_remap_eq P_tag hfan_self embN hemb0 hcomm L hstep n (k + 1) he
      (normFilter (S.iters (n + (k + 1))).poset G) (normFilter_generic hG)
    rwa [preimage_normConjEmbed (S.emb n (k + 1)) hG] at h
  have hmk : ∀ n, _ := fun n ↦ pushFanRow_spec (S.iters n) hδ (L n).tbl
  let y : ℕ → ZFSet.{u} := fun n ↦ fanRowOfTable (S.iters n) (L n).X
  let books' : ℕ → ZFSet.{u} := fun n ↦ insert (ZFSet.pair δ (y n)) (restrict (S.books n) δ)
  let iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ) :=
    fun n ↦ (hmk n).2.1
  have htest_sub : ∀ n, ∀ {a u e e'}, PairTest (books' n) δ a u e e' →
      u ∈ s.base.pool δ ∧ e ∈ entries s.middle.carrier true ∧
        e' ∈ entries s.middle.carrier true :=
    fun n ↦ (hmk n).2.2.1
  have htest_iff := fun n ↦ (hmk n).2.2.2
  have hres : ∀ n, restrict (books' n) δ = restrict (S.books n) δ := fun n ↦
    ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨hz1, l, hl, v, heq⟩ := mem_restrict.mp hz
        rcases ZFSet.mem_insert_iff.mp hz1 with h | h
        · exact (ZFSet.mem_irrefl δ (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hl)).elim
        · exact h,
      fun hz ↦ by
        obtain ⟨_, l, hl, v, heq⟩ := mem_restrict.mp hz
        exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, l, hl, v, heq⟩⟩
  have hy_eq : ∀ n, apply (books' n) δ = fanRowOfTable (S.iters n) (L n).X := fun n ↦
    apply_insert_restrict_self_pp (S.iters n)
  have hcccs' : ∀ n, HasCCC s.middle.carrier (iters' n).poset := fun n ↦
    pair_fan_ccc hδ (L n).tbl (htest_iff n) (iters' n)
  have hW₀W₁ : ∀ n k, ∀ G, ∀ hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      (s.middle.extend (normPoset (S.iters n).poset)
        (normFilter_generic ((S.emb n (k + 1)).preimage_isGeneric hG))).carrier ⊆
      (s.middle.extend (normPoset (S.iters (n + (k + 1))).poset) (normFilter_generic hG)).carrier :=
    fun n k G hG ↦ by
      have h1 := genericExtension_normFilter_eq ((S.emb n (k + 1)).preimage_isGeneric hG)
      have h2 := genericExtension_normFilter_eq hG
      rw [h1, h2]; exact (S.emb n (k + 1)).genericExtension_subset G
  have hmono_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (books' n) δ a u e e' →
      PairTest (books' (n + (k + 1))) δ
        (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag S.kinds (n + 1) u)
        (remapEntryAt P_tag kinds' (n + 1) δ e)
        (remapEntryAt P_tag kinds' (n + 1) δ e') := by
    intro n k a ha u hu e he e' he' hpt
    have hpa := apply_mem_codomain (padRightEmbedLift s c n (k + 1)).isFunc ha
    have hru := mem_pool.mpr
      (valid_remapCondAt P_tag S.kinds_mem (n + 1) (mem_pool.mp hu) (S.iters n).mem)
    have hre := remapEntryAt_mem P_tag kinds' (n + 1) δ he
    have hre' := remapEntryAt_mem P_tag kinds' (n + 1) δ he'
    exact (htest_iff (n + (k + 1)) _ hpa _ hru _ hre _ hre').mpr
      (RemapStageData.fan_mono_remap S hkind_fn m U (fun i ↦ (L i).X) (fun i ↦ (L i).tbl) hval
        n k a ha u hu e he e' he' ((htest_iff n a ha u hu e he e' he').mp hpt))
  have hcompat_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + (k + 1))).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u)) →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn b)
            (remapCondAt P_tag S.kinds (n + 1) v)) →
        PairTest (books' (n + (k + 1))) δ c₁ w₁ e_w (remapEntryAt P_tag kinds' (n + 1) δ e₁) →
        PairTest (books' (n + (k + 1))) δ c₁ w₁ e_w (remapEntryAt P_tag kinds' (n + 1) δ e₂) →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₁ ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₂ := by
    intro n k a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w h1 h2 ht1 ht2
    have hew := (htest_sub (n + (k + 1)) ht1).2.1
    have hre₁ := remapEntryAt_mem P_tag kinds' (n + 1) δ he₁
    have hre₂ := remapEntryAt_mem P_tag kinds' (n + 1) δ he₂
    obtain ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hla, hlb, hr1, hr2⟩ :=
      RemapStageData.fan_compat_meet_remap S m U (fun i ↦ (L i).X) (fun i ↦ (L i).tbl) hval
        n k a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w h1 h2
        ((htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e_w hew _ hre₁).mp ht1)
        ((htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e_w hew _ hre₂).mp ht2)
    exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hla, hlb,
      (htest_iff n c₀ hc₀ w₀ hw₀ e₃ he₃ e₁ he₁).mpr hr1,
      (htest_iff n c₀ hc₀ w₀ hw₀ e₃ he₃ e₂ he₂).mpr hr2⟩
  have hlt_eq : ∀ n l, l ∈ δ → apply (books' n) l = apply (S.books n) l := fun n l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2' : ZFSet.pair l (apply (S.books n) l) ∈ restrict (books' n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (iters' n).fn (mem_restrict.mp h2').1
  have hpos_eq : ∀ n, ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset = (S.iters n).poset := by
    intro n
    have hle_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.le =
        (S.iters n).poset.le := by
      refine ZFSet.ext fun z ↦ ?_
      change z ∈ ((iters' n).stage δ (ZFSet.mem_insert _ _)).rel ↔ z ∈ (S.iters n).rel
      unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
      exact exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
          pairExtends_congr_lt (hlt_eq n) (mem_pool.mp hv)
    have hP : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.P = (S.iters n).poset.P := rfl
    have h1 : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.one = (S.iters n).poset.one := rfl
    cases a : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset; cases b : (S.iters n).poset
    rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
  have hmix_new : ∀ n, PairMixes ((iters' n).stage δ (ZFSet.mem_insert _ _)) := fun n ↦ by
    have h : ∀ (Q : ForcingPoset s.middle.carrier) (hQ : Q = (S.iters n).poset),
        (∀ idx ∈ s.base.indices, ∀ A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
          Definable3 s.middle.carrier A →
          (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
            ∀ e ∈ entries s.middle.carrier true, A a u e →
              ∃ ξ ∈ aleph1In s.middle.carrier, e = ZFSet.pair idx ξ) →
          (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
            ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
            Q.Compat (ZFSet.pair a u) (ZFSet.pair b v) →
            ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
            A a u e → A b v e' → e = e') →
          ∃ ξ ∈ aleph1In s.middle.carrier, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
            ∀ e ∈ entries s.middle.carrier true, A a u e →
            PairTest (books' n) δ a u (ZFSet.pair idx ξ) e ∧
            PairTest (books' n) δ a u e (ZFSet.pair idx ξ)) := by
      rintro Q rfl idx hidx A hA hnum huniq
      let R (x e : ZFSet.{u}) : Prop :=
        ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
          x = normElem (S.iters n).poset.one (ZFSet.pair a u) ∧ A a u e
      have hne_d : Definable2 s.middle.carrier fun x p ↦
          x = normElem (S.iters n).poset.one p := by
        have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
        have _ := (S.iters n).poset.one_mem
        have hsing : Definable2 s.middle.carrier fun x p ↦
            ∀ z ∈ s.middle.carrier, z ∈ x ↔ z = p := by zfdef
        have hd : Definable2 s.middle.carrier fun x p ↦
            (p = (S.iters n).poset.one ∧ x = ∅) ∨
            (p ≠ (S.iters n).poset.one ∧ ∀ z ∈ s.middle.carrier, z ∈ x ↔ z = p) := by zfdef [hsing]
        exact hd.of_iff fun ρ hρ ↦ by
          have hs_iff : (∀ z ∈ s.middle.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
            constructor
            · intro h; refine ZFSet.ext fun z ↦ ?_
              by_cases hz : z ∈ s.middle.carrier
              · rw [ZFSet.mem_singleton]; exact h z hz
              · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
                  fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
            · intro he z _; rw [he, ZFSet.mem_singleton]
          dsimp only; rw [hs_iff]; unfold normElem; split_ifs with h <;> simp [h]
      have hR : Definable2 s.middle.carrier R := by
        have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem (S.iters n).mem
        unfold R; zfdef [hne_d, hA]
      obtain ⟨ξ, hξ, hmix⟩ := (L n).tbl.mix hidx hR
        (by rintro x _ e he ⟨a, ha, u, hu, _, h⟩; exact hnum a ha u hu e he h)
        (by rintro x _ y _ ⟨z, hz, hzx, hzy⟩ e he e' he'
              ⟨a, ha, u, hu, rfl, h1⟩ ⟨b, hb, v, hv, rfl, h2⟩
            obtain ⟨w, hw, rfl⟩ := mem_normDom.mp hz
            have hp₁ := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
            have hp₂ := ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩
            exact huniq a ha u hu b hb v hv
              ⟨w, hw, (normPoset_le hw hp₁).mp hzx, (normPoset_le hw hp₂).mp hzy⟩
              e he e' he' h1 h2)
      have hξe := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
      refine ⟨ξ, hξ, fun a ha u hu e he hAU ↦ ?_⟩
      have hx : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
          (normPoset (S.iters n).poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
      have hRx : R (normElem (S.iters n).poset.one (ZFSet.pair a u)) e := ⟨a, ha, u, hu, rfl, hAU⟩
      rw [htest_iff n a ha u hu (ZFSet.pair idx ξ) hξe e he,
          htest_iff n a ha u hu e he (ZFSet.pair idx ξ) hξe]
      exact ⟨((L n).tbl.row_iff hx hξe he).mpr fun G hG hGm ↦ by rw [hmix _ hx e he hRx G hG hGm],
        ((L n).tbl.row_iff hx he hξe).mpr fun G hG hGm ↦ by rw [hmix _ hx e he hRx G hG hGm]⟩
    exact h _ (hpos_eq n)
  have hpred_new : ∀ n k, ∀ 𝒜 ∈ s.middle.carrier, (iters' n).poset.IsAntichain 𝒜 →
      (∀ x ∈ (iters' n).poset.P, ∃ d ∈ 𝒜, (iters' n).poset.Compat x d) →
      ∀ y ∈ (iters' (n + (k + 1))).poset.P, ∃ d ∈ 𝒜,
        (iters' (n + (k + 1))).poset.Compat
          (apply (remapGraph P_tag kinds' (n + 1) (iters' n) (iters' (n + (k + 1)))
            (padRightEmbedLift s c n (k + 1)).fn) d) y := by
    intro n k
    refine predense_push_remap_of_fiber P_tag S.kinds_mem (n + 1)
      (padRightEmbedLift s c n (k + 1)) (S.iters n) (S.iters (n + (k + 1)))
      (iters' n) (iters' (n + (k + 1))) hkind_fn .fan (hres n) (hres (n + (k + 1)))
      (S.reduction_pres n k) (S.emb n (k + 1)) rfl
      (hmono_new n k) (fun a ha u hu e e' hpt ↦ (htest_sub n hpt).2) ?_
    intro 𝒜 h𝒜m h𝒜ac h𝒜max G₁ hG₁ _G₀ hnoδ e_tgt he_tgt
    let G₀ := (S.emb n (k + 1)).preimage G₁
    have hG₀ := (S.emb n (k + 1)).preimage_isGeneric hG₁
    let G₀' := normFilter (S.iters n).poset G₀
    let G₁' := normFilter (S.iters (n + (k + 1))).poset G₁
    have hG₀' := normFilter_generic hG₀
    have hG₁' := normFilter_generic hG₁
    let W₀ := (s.middle.extend _ hG₀').carrier
    let W₁ := (s.middle.extend _ hG₁').carrier
    have hsubW := hW₀W₁ n k G₁ hG₁
    have hδM : δ ∈ s.middle.carrier := s.middle.model.trans s.base.sys.coords hδ
    let F₀ := (L n).tbl.fan.system hG₀'
    let F₁ := (L (n + (k + 1))).tbl.fan.system hG₁'
    have hext_k : ∀ t ∈ finSeqs ZFSet.omega.{u}, F₀.fan t ⊆ F₁.fan t := by
      intro t ht A hA
      have hGr₁ := (Tools.ro_generic_of hG₁).1
      have hGr₀ := (Tools.ro_generic_of hG₀).1
      have hpre := roCompleteEmbed_preimage_eq (S.emb n (k + 1)) hGr₁
      have hpre' : (roCompleteEmbed (S.emb n (k + 1))).preimage
          (Tools.roFilter (S.iters (n + (k + 1))).poset G₁) =
          Tools.roFilter (S.iters n).poset G₀ := by
        rw [hpre, roProjImage_eq_roFilter_preimage (S.emb n (k + 1)) hGr₁,
          show roPreFilter (S.iters (n + (k + 1))).poset
            (Tools.roFilter (S.iters (n + (k + 1))).poset G₁) = G₁ from
              Tools.roPreFilter_roFilter_eq hG₁]
        rfl
      have hA_ro : A ∈ fanAt (val (Tools.roFilter (S.iters n).poset G₀) (U_ro n)) t := by
        change A ∈ fanAt (val (normFilter (S.iters n).poset G₀) (U n)) t at hA
        rwa [hU_eq n G₀ hG₀] at hA
      have hA_m := (hfam n _ hGr₀ t ht).sub hA_ro
      have hA_pow : A ∈ powersetIn
          (s.middle.extend (roPoset (S.iters n).poset)
            ((roCompleteEmbed (S.emb n (k + 1))).preimage_isGeneric hGr₁)).carrier
          ZFSet.omega.{u} := by
        have hc : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
            (h₁ : IsGeneric (roPoset (S.iters n).poset) H₁)
            (h₂ : IsGeneric (roPoset (S.iters n).poset) H₂),
            A ∈ powersetIn (s.middle.extend _ h₁).carrier ZFSet.omega.{u} →
            A ∈ powersetIn (s.middle.extend _ h₂).carrier ZFSet.omega.{u} := by
          intro _ _ he _ _ h; subst he; exact h
        exact hc hpre'.symm hGr₀ _ hA_m
      have hres_ro := (hext n (k + 1) _ hGr₁ t ht A hA_pow).mp (by rwa [hpre'])
      change A ∈ fanAt (val (normFilter (S.iters (n + (k + 1))).poset G₁) (U (n + (k + 1)))) t
      rwa [hU_eq (n + (k + 1)) G₁ hG₁]
    let D_fib : ZFSet.{u} := ZFSet.sep (fun r ↦
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
        ZFSet.pair a u ∈ 𝒜 ∧ δ ∈ dom u ∧ ZFSet.pair a (restrict u δ) ∈ G₀ ∧
        r = val G₀' (apply (L n).X (apply u δ))) F₀.poset.P
    have hD_m : D_fib ∈ W₀ := by
      have hG₀_in : ZFSet.sep (fun p ↦ p ∈ G₀) (S.iters n).poset.P ∈ W₀ :=
        generic_sub_mem_ext (S.iters n).poset hG₀
      obtain ⟨ev, hev_m, hev_fn, hev_pair⟩ := exists_val_map_in_ext (S.iters n).poset hG₀
        (entries_mem true) (L n).tbl.mem (fun _ he ↦ (L n).tbl.name he)
      have hdom_d : Definable2 W₀ fun x y ↦ x ∈ dom y := by
        let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
        have h : Definable2 W₀ fun x y ↦ ∃ z ∈ W₀, ZFSet.pair x z ∈ y := by zfdef
        exact h.of_iff fun ρ hρ ↦
          ⟨fun ⟨z, _, hz⟩ ↦ mem_dom.mpr ⟨z, hz⟩,
           fun h ↦ by
             obtain ⟨z, hz⟩ := mem_dom.mp h
             exact ⟨z, (s.middle.extend _ hG₀').model.trans (ran_mem (hρ 1))
               (mem_ran.mpr ⟨ρ 0, hz⟩), hz⟩⟩
      have hres_d : Definable2 W₀ fun ur u ↦ ur = restrict u δ := by
        let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
        have _ : δ ∈ W₀ := subset_genericExtension _ hG₀'.one_mem hδM
        have h : Definable2 W₀ fun ur u ↦ ∀ z ∈ W₀,
            z ∈ ur ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ W₀, z = ZFSet.pair l y := by zfdef
        refine h.of_iff fun ρ hρ ↦ ?_
        have hrm := restrict_mem (hρ 1) (subset_genericExtension _ hG₀'.one_mem hδM)
        dsimp only; rw [internal_ext (hρ 0) hrm]
        exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
          rw [mem_restrict]
          exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
            exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
              ⟨(s.middle.extend _ hG₀').model.trans (ran_mem (hρ 1))
                (mem_ran.mpr ⟨l, he ▸ hzu⟩), he⟩⟩)
      have _ : s.base.pool δ ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (s.base.pool_mem (S.iters n).mem)
      have _ : (extraZeroLift s c n).P ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (extraZeroLift s c n).P_mem
      have _ : s.base.pool (insert δ δ) ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (s.base.pool_mem (iters' n).mem)
      have _ : 𝒜 ∈ W₀ := subset_genericExtension _ hG₀'.one_mem h𝒜m
      have _ : δ ∈ W₀ := subset_genericExtension _ hG₀'.one_mem hδM
      have _ : entries s.middle.carrier true ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (entries_mem (V := s.middle.carrier) true)
      have hd_raw : Definable1 W₀ fun r ↦
          ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
            ZFSet.pair a u ∈ 𝒜 ∧ δ ∈ dom u ∧
            (∃ ur ∈ s.base.pool δ, ur = restrict u δ ∧
              ZFSet.pair a ur ∈ ZFSet.sep (fun p ↦ p ∈ G₀) (S.iters n).poset.P) ∧
            ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
              ZFSet.pair e r ∈ ev := by
        let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
        zfdef [hdom_d, hres_d]
      refine sep_mem_of_definable (hd_raw.of_iff fun ρ _ ↦
        exists_congr fun a ↦ and_congr_right fun ha ↦
        exists_congr fun u ↦ and_congr_right fun hu ↦
        and_congr_right fun _ ↦ and_congr_right fun hδu ↦ by
          have huv := mem_pool.mp hu
          have hur_p : restrict u δ ∈ s.base.pool δ := mem_pool.mpr (huv.cut (S.iters n).mem)
          have hpair_u := pair_apply_mem huv.fn hδu
          have heu_m : apply u δ ∈ entries s.middle.carrier true :=
            (ZFSet.pair_mem_prod.mp (huv.sub hpair_u)).2
          exact and_congr
            ⟨fun ⟨ur, _, hreq, hm⟩ ↦ hreq ▸ (ZFSet.mem_sep.mp hm).2,
             fun hm ↦ ⟨restrict u δ, hur_p, rfl,
               ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hur_p⟩, hm⟩⟩⟩
            ⟨fun ⟨e, he, hpe, hrev⟩ ↦ by
                have hee : e = apply u δ := (apply_eq_of_mem huv.fn hpe).symm
                have huniq := hev_fn.2 e (val G₀' (apply (L n).X e)) (ρ 0)
                  (hev_pair e he) hrev
                rw [hee] at huniq; exact huniq.symm,
             fun hr ↦ ⟨apply u δ, heu_m, hpair_u, hr ▸ hev_pair _ heu_m⟩⟩)
        F₀.poset.P_mem
    have hD_pred : ∀ q ∈ F₀.poset.P, ∃ r ∈ D_fib, F₀.poset.Compat q r := by
      intro q hq
      obtain ⟨hql, s₀, hqs₀⟩ := F₀.mem_poset.mp hq
      obtain ⟨idx, hidx, hmidx⟩ := (L n).tbl.numbering.onto s₀ (hql.2.1 hqs₀.1)
      have hidx_l : idx ∈ letters s.middle.carrier true := omega_subset_aleph1In hidx
      obtain ⟨τ, hτ, hτg, hτeq⟩ :=
        (L n).tbl.fan.represent (normPoset_one _) hG₀' hq (hmidx.symm ▸ hqs₀)
      obtain ⟨ξ_q, hξ_q, hξeq⟩ := (L n).tbl.indexes.2.2 idx hidx_l τ hτ hτg
      let e_q := ZFSet.pair idx ξ_q
      have he_q : e_q ∈ entries s.middle.carrier true :=
        (mem_entries (wide := true)).mpr ⟨hidx_l, hξ_q⟩
      have he_q_val : val G₀' (apply (L n).X e_q) = q := by rw [hξeq, hτeq]
      by_contra hno; push Not at hno
      have hcontra := exists_disjoint_fiber_force (S.iters n) (iters' n) (hres n) hG₀
        h𝒜m h𝒜ac.1 he_q hnoδ fun a ha u hu hdu𝒜 hδu hauG
          ⟨e₃, he₃, a', ha', u', hu', hpG, ht1, ht2⟩ ↦ by
          have he_u : apply u δ ∈ entries s.middle.carrier true :=
            (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
              (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          have hnp : normElem (S.iters n).poset.one (ZFSet.pair a' u') ∈
              (normPoset (S.iters n).poset).P :=
            mem_normDom.mpr ⟨ZFSet.pair a' u', ZFSet.pair_mem_prod.mpr ⟨ha', hu'⟩, rfl⟩
          have hr1 := (htest_iff n a' ha' u' hu' e₃ he₃ _ he_u).mp ht1
          have hr2 := (htest_iff n a' ha' u' hu' e₃ he₃ e_q he_q).mp ht2
          have hs1 := ((L n).tbl.row_iff hnp he₃ he_u).mp hr1 _ hG₀' ⟨ZFSet.pair a' u', hpG, rfl⟩
          have hs2 := ((L n).tbl.row_iff hnp he₃ he_q).mp hr2 _ hG₀' ⟨ZFSet.pair a' u', hpG, rfl⟩
          have hq_u := (L n).tbl.condition hG₀' he_u
          have hq_3 := (L n).tbl.condition hG₀' he₃
          exact hno _ (ZFSet.mem_sep.mpr ⟨hq_u, a, ha, u, hu, hdu𝒜, hδu, hauG, rfl⟩)
            ⟨val G₀' (apply (L n).X e₃), hq_3,
              F₀.le_iff.mpr ⟨hq_3, hq, he_q_val ▸ hs2⟩,
              F₀.le_iff.mpr ⟨hq_3, hq_u, hs1⟩⟩
      obtain ⟨a, ha, u, hu, _, hinc⟩ := hcontra
      have hwf := PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hu) he_q
      obtain ⟨d, hd𝒜, hcomp⟩ := h𝒜max _ (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hwf⟩)
      exact hinc d hd𝒜 hcomp
    have hsub_P : ∀ T_, T_ ∈ F₀.poset.P → T_ ∈ F₁.poset.P := fun T_ hT ↦ by
      obtain ⟨hTl, sT, hsT⟩ := F₀.mem_poset.mp hT
      exact F₁.mem_poset.mpr ⟨⟨hsubW hTl.1, hTl.2.1, hTl.2.2⟩, sT,
        ⟨hsT.1, hsT.2.1, fun t ht hst ↦ hext_k t (hTl.2.1 ht) (hsT.2.2 t ht hst)⟩⟩
    have hstay := predense_stays_predense_of_max_antichain (Q₀ := F₀.poset) (Q₁ := F₁.poset)
      hsub_P
      (fun T₁ hT₁ T₂ hT₂ hle ↦
        F₁.le_iff.mpr ⟨hsub_P T₁ hT₁, hsub_P T₂ hT₂, (F₀.le_iff.mp hle).2.2⟩)
      (fun 𝒜' h𝒜'm h𝒜'ac h𝒜'max p hp ↦
        let ⟨T', hT', w, hw, h1, h2⟩ :=
          fan_max_antichain_stays_max hsubW F₀ F₁ hext_k h𝒜'm h𝒜'ac h𝒜'max p hp
        ⟨T', hT', w, hw, h2, h1⟩)
      hD_m hD_pred
    have ht_P := (L (n + (k + 1))).tbl.condition hG₁' he_tgt
    obtain ⟨r_d, hr_d, Tw, hTw, hwd, hwt⟩ := hstay _ ht_P
    obtain ⟨_, a, ha, u, hu, hdu𝒜, hδu, hauG, hr_eq'⟩ := ZFSet.mem_sep.mp hr_d
    have he_u : apply u δ ∈ entries s.middle.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    have hre_u := remapEntryAt_mem P_tag kinds' (n + 1) δ he_u
    obtain ⟨hTwl, sw, hsw⟩ := F₁.mem_poset.mp hTw
    obtain ⟨idx₃, hidx₃, hm₃⟩ := (L (n + (k + 1))).tbl.numbering.onto sw (hTwl.2.1 hsw.1)
    have hidx₃_l : idx₃ ∈ letters s.middle.carrier true := omega_subset_aleph1In hidx₃
    obtain ⟨τ₃, hτ₃, hτ₃g, hτ₃eq⟩ :=
      (L (n + (k + 1))).tbl.fan.represent (normPoset_one _) hG₁' hTw (hm₃.symm ▸ hsw)
    obtain ⟨ξ₃, hξ₃, hξ₃eq⟩ := (L (n + (k + 1))).tbl.indexes.2.2 idx₃ hidx₃_l τ₃ hτ₃ hτ₃g
    let e₃ := ZFSet.pair idx₃ ξ₃
    have he₃ : e₃ ∈ entries s.middle.carrier true :=
      (mem_entries (wide := true)).mpr ⟨hidx₃_l, hξ₃⟩
    have he₃_eq : val G₁' (apply (L (n + (k + 1))).X e₃) = Tw := by rw [hξ₃eq, hτ₃eq]
    have hw_sub_u : val G₁' (apply (L (n + (k + 1))).X e₃) ⊆
        val G₁' (apply (L (n + (k + 1))).X (remapEntryAt P_tag kinds' (n + 1) δ (apply u δ))) := by
      rw [he₃_eq, hval n k G₁ hG₁ _ he_u, ← hr_eq']
      exact (F₁.le_iff.mp hwd).2.2
    have hw_sub_t : val G₁' (apply (L (n + (k + 1))).X e₃) ⊆
        val G₁' (apply (L (n + (k + 1))).X e_tgt) := by
      rw [he₃_eq]; exact (F₁.le_iff.mp hwt).2.2
    obtain ⟨x₁, hx₁G, hxr₁⟩ := ((L (n + (k + 1))).tbl.row_truth hG₁' he₃ hre_u).mp hw_sub_u
    obtain ⟨x₂, hx₂G, hxr₂⟩ := ((L (n + (k + 1))).tbl.row_truth hG₁' he₃ he_tgt).mp hw_sub_t
    obtain ⟨p₁, hp₁, rfl⟩ := hx₁G; obtain ⟨p₂, hp₂, rfl⟩ := hx₂G
    obtain ⟨q, hqG, hq1, hq2⟩ := hG₁.directed hp₁ hp₂
    obtain ⟨c₁, hc₁, w₁, hw₁, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hqG)
    have hq_norm : normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁) ∈
        (normPoset (S.iters (n + (k + 1))).poset).P :=
      mem_normDom.mpr ⟨ZFSet.pair c₁ w₁, hG₁.subset hqG, rfl⟩
    have hmono_r : ∀ {p e_b}, p ∈ (S.iters (n + (k + 1))).poset.P →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁) p →
        e_b ∈ entries s.middle.carrier true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one p) (ZFSet.pair e₃ e_b) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (L (n + (k + 1))).X true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e₃ e_b) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (L (n + (k + 1))).X true := by
      intro p e_b hp hle heb hr
      have hnp := mem_normDom.mpr ⟨p, hp, rfl⟩
      exact ((L (n + (k + 1))).tbl.row_iff hq_norm he₃ heb).mpr fun G' hG' hm ↦
        ((L (n + (k + 1))).tbl.row_iff hnp he₃ heb).mp hr G' hG'
          (hG'.upward hm hnp ((normPoset_le (hG₁.subset hqG) hp).mpr hle))
    exact ⟨a, ha, u, hu, hdu𝒜, hδu, hauG, c₁, hc₁, w₁, hw₁, hqG, e₃, he₃,
      (htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e₃ he₃ _ hre_u).mpr
        (hmono_r (hG₁.subset hp₁) hq1 hre_u hxr₁),
      (htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e₃ he₃ _ he_tgt).mpr
        (hmono_r (hG₁.subset hp₂) hq2 he_tgt hxr₂)⟩
  have hanswers_top' : ∀ n, ∀ m',
      ∀ J : PairIter s.base (extraZeroLift s c n) (books' n) m',
        m' ⊆ δ → PairIter.Answers J ((iters' n).stage δ (ZFSet.mem_insert _ _)) := by
    intro n m' J hmj
    let J₀ : PairIter s.base (extraZeroLift s c n) (S.books n) m' :=
      ⟨J.mem, J.ord, J.sub, (S.iters n).book, (S.iters n).fn,
        fun l hl ↦ (S.iters n).domain (hmj hl), fun l hl ↦ (S.iters n).laws l (hmj hl)⟩
    have hJ_eq : J.poset = J₀.poset := by
      have hle_eq : J.poset.le = J₀.poset.le := by
        refine ZFSet.ext fun z ↦ ?_
        change z ∈ J.rel ↔ z ∈ J₀.rel
        unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
        exact exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
            pairExtends_congr_lt (fun l hl ↦ hlt_eq n l (hmj hl)) (mem_pool.mp hv)
      have hP : J.poset.P = J₀.poset.P := rfl
      have h1 : J.poset.one = J₀.poset.one := rfl
      have hfp : ∀ {P Q : ForcingPoset s.middle.carrier},
          P.P = Q.P → P.le = Q.le → P.one = Q.one → P = Q := by
        rintro ⟨_,_,_,_,_,_,_,_,_⟩ ⟨_,_,_,_,_,_,_,_,_⟩ rfl rfl rfl; rfl
      exact hfp hP hle_eq h1
    have haug_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).augmented =
        (S.iters n).augmented := by unfold PairIter.augmented; rw [hpos_eq n]
    intro s' hs' G hG T_ E t hT ht hE
    have h := hanswers_top n m' J₀ hmj hs' (hJ_eq ▸ hG) hT ht (haug_eq ▸ hE)
    have hcw : ∀ {E' : ZFSet.{u}},
        PairIter.Witness (S.iters n) m' G s' E' t →
        PairIter.Witness ((iters' n).stage δ (ZFSet.mem_insert _ _)) m' G s' E' t := by
      rintro E' ⟨a, ha, u, hu, hgu, hm', w, hw, hws, hf⟩
      exact ⟨a, ha, u, hu, hgu, hm', w, hw, hws, by rwa [haug_eq]⟩
    exact h.imp hcw fun hn ↦ haug_eq ▸ hcw hn
  let S' : RemapStageData s c P_tag (insert δ δ) :=
    S.push_row_remap hδ hδ0 hkind_fn .fan books' iters' hres hbook_δ hcccs'
      hmix_new (fun n a ha u hu e e' hpt ↦ (htest_sub n hpt).2)
      hmono_new hcompat_new hpred_new hanswers_top'
  let params' := Classical.choose (hpack S')
  have hparams'_spec := Classical.choose_spec (hpack S')
  have hparams' := hparams'_spec.1
  have hmp_prev := hparams'_spec.2
  have hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u) := by
    intro n k a ha u hu hp
    cases k with
    | zero =>
      refine ⟨a, u, S'.apply_emb_zero n hp, ?_, Iff.rfl⟩
      exact (S.apply_emb_zero n (ZFSet.pair_mem_prod.mpr
        ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)⟩)).symm
    | succ k =>
      have hres_rm : restrict (remapCondAt P_tag S'.kinds (n + 1) u) δ =
          remapCondAt P_tag S.kinds (n + 1) (restrict u δ) := by
        rw [restrict_remapCondAt P_tag S'.kinds (n + 1) (mem_pool.mp hu).fn]
        refine ZFSet.ext fun z ↦ ?_
        have hru : IsFunction (restrict u δ) :=
          ⟨fun w hw ↦ (mem_pool.mp hu).fn.1 w (mem_restrict.mp hw).1,
           fun x b₁ b₂ h1 h2 ↦ (mem_pool.mp hu).fn.2 x b₁ b₂
             (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
        rw [mem_remapCondAt hru, mem_remapCondAt hru]
        refine exists_congr fun l ↦ exists_congr fun e ↦ and_congr_right fun hle ↦ ?_
        have hlδ : l ∈ δ := (pair_mem_restrict.mp hle).2
        have hk_eq : apply S'.kinds l = apply S.kinds l := by
          have hkfn' : IsFunction S'.kinds :=
            ⟨fun w hw ↦ (ZFSet.mem_insert_iff.mp hw).elim
                (fun h ↦ ⟨δ, CoordKind.fan.toZF, h⟩)
                (fun h ↦ hkind_fn.1 w (mem_restrict.mp h).1),
             fun x b₁ b₂ h1 h2 ↦ by
              rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1' <;>
              rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2'
              · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
              · obtain ⟨_, l', hl', _, he⟩ := mem_restrict.mp h2'
                exact (ZFSet.mem_irrefl _ (((ZFSet.pair_inj.mp e1).1.symm.trans
                  (ZFSet.pair_inj.mp he).1) ▸ hl')).elim
              · obtain ⟨_, l', hl', _, he⟩ := mem_restrict.mp h1'
                exact (ZFSet.mem_irrefl _ (((ZFSet.pair_inj.mp e2).1.symm.trans
                  (ZFSet.pair_inj.mp he).1) ▸ hl')).elim
              · exact hkind_fn.2 x b₁ b₂ (mem_restrict.mp h1').1 (mem_restrict.mp h2').1⟩
          by_cases hld : l ∈ dom S.kinds
          · exact apply_eq_of_mem hkfn' (ZFSet.mem_insert_of_mem _
              (pair_mem_restrict.mpr ⟨pair_apply_mem hkind_fn hld, hlδ⟩))
          · have hnd' : l ∉ dom S'.kinds := fun hm ↦ by
              obtain ⟨b, hb⟩ := mem_dom.mp hm
              rcases ZFSet.mem_insert_iff.mp hb with he | hb'
              · exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp he).1 ▸ hlδ)
              · exact hld (mem_dom.mpr ⟨b, (mem_restrict.mp hb').1⟩)
            rw [apply_eq_empty_of_notMem_dom hnd', apply_eq_empty_of_notMem_dom hld]
        have hre_eq : remapEntryAt P_tag S'.kinds (n + 1) l e =
            remapEntryAt P_tag S.kinds (n + 1) l e := by
          unfold remapEntryAt; rw [hk_eq]
        rw [hre_eq]
      refine ⟨apply (padRightEmbedLift s c n (k + 1)).fn a,
        remapCondAt P_tag S'.kinds (n + 1) u, ?_, ?_, ?_⟩
      · rw [S'.apply_emb_succ n k hp]
        exact apply_remapGraph P_tag S'.kinds_mem (n + 1) (S'.iters n) (S'.iters (n + (k + 1)))
          (padRightEmbedLift s c n (k + 1)) ha hu
      · rw [hres_rm, S.apply_emb_succ n k (ZFSet.pair_mem_prod.mpr
          ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)⟩)]
        exact (apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (k + 1)))
          (padRightEmbedLift s c n (k + 1)) ha
          (mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem))).symm
      · rw [dom_remapCondAt P_tag S'.kinds (n + 1) (mem_pool.mp hu).fn]
  have hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
        val (normFilter (S.iters (n + k)).poset G) (apply (L (n + k)).X (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (L n).X (apply u δ)) := by
    intro n k a ha u hu hp hδu a' u' hemb_eq G hG
    have he_u : apply u δ ∈ entries s.middle.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
        (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    cases k with
    | zero =>
      rw [S'.apply_emb_zero n hp] at hemb_eq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hemb_eq
      have hpre0 : (S.emb n 0).preimage G = G := by
        ext q; simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
        constructor
        · rintro ⟨hq, hm⟩; rwa [S.apply_emb_zero n hq] at hm
        · intro hq; exact ⟨hG.subset hq, by rwa [S.apply_emb_zero n (hG.subset hq)]⟩
      rw [hpre0]; rfl
    | succ k =>
      rw [S'.apply_emb_succ n k hp,
        apply_remapGraph P_tag S'.kinds_mem (n + 1) (S'.iters n) (S'.iters (n + (k + 1)))
          (padRightEmbedLift s c n (k + 1)) ha hu] at hemb_eq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hemb_eq
      rw [apply_remapCondAt P_tag S'.kinds (n + 1) (mem_pool.mp hu).fn hδu]
      exact hval n k G hG (apply u δ) he_u
  exact ⟨{
    S' := S'
    params' := params'
    args := {
      hparams' := hparams'
      hδ := hδ
      hkinds' := rfl
      hres := hres
      m := m
      U := U
      U_ro := U_ro
      X := fun n ↦ (L n).X
      L := fun n ↦ (L n).tbl
      hUn := hUn
      hfam := hfam
      hU_eq := hU_eq
      hLim := hLim
      hLift := hLift
      hnonpos_g := hnonpos_g
      htr := htr
      hext := hext
      htest_iff := htest_iff
      hemb_fst := hemb_fst
      hval_emb := hval_emb
      hTr₀ := hTr₀
      hlists := hlists
      hmp_prev := hmp_prev
    }
    U_ro0_in := by change U_ro 0 ∈ _; rw [hUro0]; exact hU₀_in
    stage_graph := fun G₀ hG₀ ↦ by
      change CaptureFormula.Stage CaptureFormula.graph _ (val G₀ (U_ro 0)) _ _ _
      rw [hUro0]; exact hsg G₀ hG₀
    books_at := hy_eq
    hstep := hstep
  }, fun _ ↦ rfl⟩

set_option linter.longDeclaration false in
/-- Direct `.fan` step constructor serving ANY `roPoset (st.stage.iters 0).poset`-name
`W_name` (for `WideFinalEndpoints` as well as `R_fan_exact`). -/
def step_fan_of_name {T : WideThetaChoice s c}
    (st : IndExtState s c P_tag δ T.θ)
    {S_cfg : ZFSet.{u}}
    (hb : CaptureFrame.Base s.middle.carrier c.X S_cfg)
    (D : CaptureFormula.Data s.middle.carrier S_cfg c.X
      (seeds s.middle.carrier c.X S_cfg))
    (P : CreatureQSet.Params s.middle.carrier)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier)
    (hkind_fn : IsFunction st.stage.kinds)
    (hloc₀ : ∀ G₀, ∀ hG₀ : IsGeneric (st.stage.iters 0).poset G₀,
      CaptureTraces.Localizes s.middle.carrier
        (s.middle.extend (st.stage.iters 0).poset hG₀).carrier c.X)
    (hbook_δ : ∀ n, restrict (st.stage.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (st.stage.iters n).sub
        |>.earlier s.generic).carrier)
    (hanswers_top : ∀ n, ∀ m',
      ∀ J : PairIter s.base (extraZeroLift s c n) (st.stage.books n) m',
        m' ⊆ δ → PairIter.Answers J (st.stage.iters n))
    {W_name : ZFSet.{u}} (hWn : Name (roPoset (st.stage.iters 0).poset) W_name)
    (hpack : ∀ (m : ZFSet.{u}) (U_ro U X : ℕ → ZFSet.{u})
      (S' : RemapStageData s c P_tag (insert δ δ)),
      ∃ params' ∈ s.middle.carrier,
        ∀ (gm : GoodCutModel s T.θ), ModelParams S' params' gm →
          ModelParams st.stage st.params gm ∧
          m ∈ gm.middleSubmodel ∧ U_ro 0 ∈ gm.middleSubmodel ∧ U 0 ∈ gm.middleSubmodel ∧
          (∀ j, X j ∈ gm.middleSubmodel) ∧
          (∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel) ∧
          (∀ j, ∀ p ∈ (st.stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
            apply (st.stage.emb 0 j).fn p ∈ gm.middleSubmodel) ∧
          (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
            apply (S'.emb n k).fn p ∈ gm.middleSubmodel)) :
    FanStepOutcome st S_cfg D P W_name := by
  classical
  let S := st.stage
  have hnum := exists_numbering s.middle.carrier
  let m := Classical.choose hnum
  have hm : Numbering s.middle.carrier m := Classical.choose_spec hnum
  have hU₀_ex := exists_base_ultra_name hb D P hδ st.sections hloc₀ st.localizes hWn
  let U_ro0 := Classical.choose hU₀_ex
  have hU₀_spec := Classical.choose_spec hU₀_ex
  have hU₀_in := hU₀_spec.1
  have hU₀n := hU₀_spec.2.1
  have hsg := hU₀_spec.2.2
  have hprops := stage_graph_fan_props hb D P hδ st.sections hU₀n hsg
  have hlift_ex := lift_ultra_family_of_base st.towerRO hU₀n hprops.1 hprops.2.1
    hprops.2.2.1 hprops.2.2.2.1
  let U_ro := Classical.choose hlift_ex
  let hUn := Classical.choose (Classical.choose_spec hlift_ex)
  let hfam := Classical.choose (Classical.choose_spec (Classical.choose_spec hlift_ex))
  have hlift_spec := Classical.choose_spec (Classical.choose_spec (Classical.choose_spec hlift_ex))
  have hUro0 := hlift_spec.1
  have hLim := hlift_spec.2.1
  have hLift := hlift_spec.2.2.1
  have htr := hlift_spec.2.2.2.1
  have hext := hlift_spec.2.2.2.2
  let U : ℕ → ZFSet.{u} := fun n ↦ roToNormName (S.iters n).poset (U_ro n)
  have hU_eq : ∀ n, ∀ G, ∀ _hG : IsGeneric (S.iters n).poset G,
      val (normFilter (S.iters n).poset G) (U n) =
        val (roFilter (S.iters n).poset G) (U_ro n) := fun n G hG ↦
    val_roToNormName (S.iters n).poset hG (hUn n).isName
  have hH : ∀ n, FanName (normPoset (S.iters n).poset) (U n) := fun n ↦
    { toName := ⟨roToNormName_mem (S.iters n).poset (hUn n).mem,
        roToNormName_isName (S.iters n).poset (hUn n).isName⟩
      filters := fun G hG ↦ by
        have hGu := unnormFilter_generic hG
        have hEq := normFilter_unnormFilter hG
        have hGr := (Tools.ro_generic_of hGu).1
        have hWr := (Tools.ro_generic_of hGu).2
        have hWn := genericExtension_normFilter_eq hGu
        have hval : val G (U n) =
            val (roFilter (S.iters n).poset (unnormFilter (S.iters n).poset G)) (U_ro n) :=
          (congrArg (fun H ↦ val H (U n)) hEq.symm).trans (hU_eq n _ hGu)
        have hW_eq : (s.middle.extend (roPoset (S.iters n).poset) hGr).carrier =
            (s.middle.extend (normPoset (S.iters n).poset) hG).carrier :=
          hWr.trans (hWn.symm.trans (by
            have hc : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
                (h₁ : IsGeneric (normPoset (S.iters n).poset) H₁)
                (h₂ : IsGeneric (normPoset (S.iters n).poset) H₂),
                (s.middle.extend _ h₁).carrier = (s.middle.extend _ h₂).carrier := by
              intro _ _ he _ _; subst he; rfl
            exact hc hEq _ _))
        rw [hval]
        have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
            W₁ = W₂ →
            IsFamily W₁
              (val (roFilter (S.iters n).poset (unnormFilter (S.iters n).poset G)) (U_ro n)) →
            IsFamily W₂
              (val (roFilter (S.iters n).poset (unnormFilter (S.iters n).poset G)) (U_ro n)) := by
          rintro _ _ _ _ rfl; exact id
        exact hcast hW_eq (hfam n _ hGr) }
  let embN : ∀ n k, CompleteEmbedding (normPoset (S.iters n).poset)
      (normPoset (S.iters (n + k)).poset) := fun n k ↦ normConjEmbed (S.emb n k)
  have hstep_ex : ∀ n (prev : FanTableLevel P_tag (normPoset (S.iters n).poset) m (U n) (n + 1)),
      ∃ L' : FanTableLevel P_tag (normPoset (S.iters (n + 1)).poset) m (U (n + 1)) (n + 2),
        ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
          P_tag.InSliceUpTo (n + 1) ξ →
          ∀ G, IsGeneric (normPoset (S.iters (n + 1)).poset) G →
            val G (apply L'.X (ZFSet.pair r ξ)) =
              val ((embN n 1).preimage G) (apply prev.X (ZFSet.pair r ξ)) := fun n prev ↦
    build_fan_table_step P_tag (embN n 1)
      (normPoset_one (S.iters n).poset) (normPoset_one (S.iters (n + 1)).poset)
      prev hm (hH (n + 1))
      (fun G hG t ht A hA ↦ by
        have hGu := unnormFilter_generic hG
        have hEq := normFilter_unnormFilter hG
        have hGr1 := (Tools.ro_generic_of hGu).1
        have hpre := preimage_normConjEmbed (S.emb n 1) hGu
        let Gu := unnormFilter (S.iters (n + 1)).poset G
        have hpre_eq : (embN n 1).preimage G =
            normFilter (S.iters n).poset ((S.emb n 1).preimage Gu) := by
          simpa [embN, Gu, hEq] using hpre
        have hA_ro : A ∈ fanAt (val (Tools.roFilter (S.iters n).poset
            ((S.emb n 1).preimage Gu)) (U_ro n)) t := by
          change A ∈ fanAt (val ((embN n 1).preimage G) (U n)) t at hA
          rw [congrArg (fun H ↦ val H (U n)) hpre_eq,
            hU_eq n _ ((S.emb n 1).preimage_isGeneric hGu)] at hA
          exact hA
        have hGr0 := (Tools.ro_generic_of ((S.emb n 1).preimage_isGeneric hGu)).1
        have hpre_ro : (roCompleteEmbed (S.emb n 1)).preimage
            (Tools.roFilter (S.iters (n + 1)).poset Gu) =
            Tools.roFilter (S.iters n).poset ((S.emb n 1).preimage Gu) := by
          rw [roCompleteEmbed_preimage_eq (S.emb n 1) hGr1,
            roProjImage_eq_roFilter_preimage (S.emb n 1) hGr1,
            show roPreFilter (S.iters (n + 1)).poset
              (Tools.roFilter (S.iters (n + 1)).poset Gu) = Gu from
                Tools.roPreFilter_roFilter_eq hGu]
          rfl
        have hA_m := (hfam n _ hGr0 t ht).sub hA_ro
        have hA_pow : A ∈ powersetIn
            (s.middle.extend (roPoset (S.iters n).poset)
              ((roCompleteEmbed (S.emb n 1)).preimage_isGeneric hGr1)).carrier
            ZFSet.omega.{u} := by
          have hc : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
              (h₁ : IsGeneric (roPoset (S.iters n).poset) H₁)
              (h₂ : IsGeneric (roPoset (S.iters n).poset) H₂),
              A ∈ powersetIn (s.middle.extend _ h₁).carrier ZFSet.omega.{u} →
              A ∈ powersetIn (s.middle.extend _ h₂).carrier ZFSet.omega.{u} := by
            intro _ _ he _ _ h; subst he; exact h
          exact hc hpre_ro.symm hGr0 _ hA_m
        have hres_ro := (hext n 1 _ hGr1 t ht A hA_pow).mp (by rwa [hpre_ro])
        change A ∈ fanAt (val G (U (n + 1))) t
        rw [← hEq, hU_eq (n + 1) _ hGu]; exact hres_ro)
      s.prepared.ch (normPoset_ccc (S.cccs (n + 1)))
      (normPoset_size (iter_size_aleph1In S hδ (n + 1)))
  let L : ∀ n, FanTableLevel P_tag (normPoset (S.iters n).poset) m (U n) (n + 1) :=
    Nat.rec
      (build_fan_table_base P_tag (normPoset_one _) hm (hH 0) s.prepared.ch
        (normPoset_ccc (S.cccs 0)) (normPoset_size (iter_size_aleph1In S hδ 0))).some
      fun n prev ↦ (hstep_ex n prev).choose
  have hstep : ∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
      P_tag.InSliceUpTo (n + 1) ξ →
      ∀ G, IsGeneric (normPoset (S.iters (n + 1)).poset) G →
        val G (apply (L (n + 1)).X (ZFSet.pair r ξ)) =
          val ((normConjEmbed (S.emb n 1)).preimage G) (apply (L n).X (ZFSet.pair r ξ)) :=
    fun n ↦ (hstep_ex n (L n)).choose_spec
  exact (build_fan_outcome_of_levels st hb D P hδ hδ0 hkind_fn hbook_δ hanswers_top hm
    hU₀_in hU₀n hsg hUro0 hUn hfam hU_eq hLim hLift htr hext L hstep
    (hpack m U_ro U (fun n ↦ (L n).X))).1

set_option linter.longDeclaration false in
/-- Direct `.fan` step constructor serving a ground request
`req ∈ speeds ∨ req ∈ aleph1In s.middle.carrier` (via `check P₀.one req`),
automatically discharging `hanswers_top` at `δ = ∅` and nonzero limit ordinals. -/
def step_fan_of_request {T : WideThetaChoice s c}
    (st : IndExtState s c P_tag δ T.θ)
    {S_cfg : ZFSet.{u}}
    (hb : CaptureFrame.Base s.middle.carrier c.X S_cfg)
    (D : CaptureFormula.Data s.middle.carrier S_cfg c.X
      (seeds s.middle.carrier c.X S_cfg))
    (P : CreatureQSet.Params s.middle.carrier)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier)
    (hkind_fn : IsFunction st.stage.kinds)
    (hloc₀ : ∀ G₀, ∀ hG₀ : IsGeneric (st.stage.iters 0).poset G₀,
      CaptureTraces.Localizes s.middle.carrier
        (s.middle.extend (st.stage.iters 0).poset hG₀).carrier c.X)
    (hbook_δ : ∀ n, restrict (st.stage.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (st.stage.iters n).sub
        |>.earlier s.generic).carrier)
    (hanswers_top : ∀ n, ∀ m',
      ∀ J : PairIter s.base (extraZeroLift s c n) (st.stage.books n) m',
        m' ⊆ δ → PairIter.Answers J (st.stage.iters n))
    {req : ZFSet.{u}} (hreq : req ∈ speeds ∨ req ∈ aleph1In s.middle.carrier)
    (hpack : ∀ (m : ZFSet.{u}) (U_ro U X : ℕ → ZFSet.{u})
      (S' : RemapStageData s c P_tag (insert δ δ)),
      ∃ params' ∈ s.middle.carrier,
        ∀ (gm : GoodCutModel s T.θ), ModelParams S' params' gm →
          ModelParams st.stage st.params gm ∧
          m ∈ gm.middleSubmodel ∧ U_ro 0 ∈ gm.middleSubmodel ∧ U 0 ∈ gm.middleSubmodel ∧
          (∀ j, X j ∈ gm.middleSubmodel) ∧
          (∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel) ∧
          (∀ j, ∀ p ∈ (st.stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
            apply (st.stage.emb 0 j).fn p ∈ gm.middleSubmodel) ∧
          (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
            apply (S'.emb n k).fn p ∈ gm.middleSubmodel)) :
    FanStepOutcome st S_cfg D P (check (roPoset (st.stage.iters 0).poset).one req) :=
  have hreqM : req ∈ s.middle.carrier :=
    hreq.elim (TransitiveModel.trans speeds_mem) (TransitiveModel.trans aleph1In_mem)
  step_fan_of_name st hb D P hδ hδ0 hkind_fn hloc₀ hbook_δ hanswers_top
    ⟨check_mem (roPoset (st.stage.iters 0).poset).one_mem hreqM,
     isName_check (roPoset (st.stage.iters 0).poset).one_mem_P req⟩ hpack

/-! ### 5. Strong, faithful `Definable3` relation `R_fan_exact` -/

/-- Strong, faithful `Definable3` predicate for a `.fan` step record
`y = (fan, (rowSeq, param))` at stage `δ` over prefix `r`, parameterized by any
`paramSpace ∈ s.middle.carrier` with `fanParamSpace s c ⊆ paramSpace`, and any
calendar `cal ∈ s.middle.carrier`:
1. `y ∈ wideRecSpace s c paramSpace`, `recFst y = CoordKind.fan.toZF`, and
   `apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier`.
2. `param = recSnd (recSnd y) ∈ fanParamSpace s c` decomposes as
   `(req, (m, (U_ro0, X_seq)))` with `req = apply cal δ`,
   `Numbering s.middle.carrier m`, `U_ro0 ∈ fanUltraRoAmb s c`, and
   `X_seq ∈ fanTableSeqAmb s c`.
3. Every arity `n ∈ ω` has `row_n = apply (recFst (recSnd y)) n ∈ wideRowSpace s c`,
   entries in `extraAmbient s c × s.base.pool δ × entries²`, and
   `X_n = apply X_seq n ∈ fanTableAmb s c`.
4. (Base stage-0 forcing faithfulness) There exists a valid stage-0 regular-open
   poset representation `(P₀, le₀, one₀)` in `s.middle.carrier` with
   `graphStageReq.Forced s.middle.carrier P₀ le₀ one₀ U_ro0 (check one₀ Z) (check one₀ δ)
   (check one₀ req)` (matching `exists_base_ultra_name` verbatim). -/
@[nolint defsWithUnderscore]
def R_fan_exact (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (paramSpace cal Z : ZFSet.{u}) (δ _r y : ZFSet.{u}) : Prop :=
  y ∈ wideRecSpace s c paramSpace ∧
  recFst y = CoordKind.fan.toZF ∧
  (apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier) ∧
  (∃ req ∈ requestsWide s.middle.carrier,
    ∃ m ∈ fanNumberingAmb s c,
    ∃ U_ro0 ∈ fanUltraRoAmb s c,
    ∃ X_seq ∈ fanTableSeqAmb s c,
      recSnd (recSnd y) = ZFSet.pair req (ZFSet.pair m (ZFSet.pair U_ro0 X_seq)) ∧
      req = apply cal δ ∧
      Numbering s.middle.carrier m ∧
      (∀ n ∈ ZFSet.omega.{u},
        apply (recFst (recSnd y)) n ∈ wideRowSpace s c ∧
        (∀ z ∈ apply (recFst (recSnd y)) n,
          ∃ a ∈ extraAmbient s c, ∃ u ∈ s.base.pool δ,
          ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
            z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e')) ∧
        apply X_seq n ∈ fanTableAmb s c) ∧
      ∃ P₀ ∈ powersetIn s.middle.carrier (fanRoAmb s c),
        ∃ le₀ ∈ powersetIn s.middle.carrier (ZFSet.prod (fanRoAmb s c) (fanRoAmb s c)),
        ∃ one₀ ∈ fanRoAmb s c,
          graphStageReq.Forced s.middle.carrier P₀ le₀ one₀ U_ro0
            (check one₀ Z) (check one₀ δ) (check one₀ req))

/-- `R_fan_exact` is `Definable3` in `s.middle.carrier`. -/
theorem R_fan_exact_def (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace cal Z : ZFSet.{u}}
    (hp : paramSpace ∈ s.middle.carrier) (hcal : cal ∈ s.middle.carrier)
    (hZ : Z ∈ s.middle.carrier) :
    Definable3 s.middle.carrier (R_fan_exact s c paramSpace cal Z) := by
  have _ : wideRecSpace s c paramSpace ∈ s.middle.carrier := wideRecSpace_mem s c hp
  have _ : CoordKind.fan.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have _ : ZFSet.omega.{u} ∈ s.middle.carrier := omega_mem
  have _ : speeds.{u} ∈ s.middle.carrier := speeds_mem
  have _ : aleph1In s.middle.carrier ∈ s.middle.carrier := aleph1In_mem
  have _ : requestsWide s.middle.carrier ∈ s.middle.carrier := requestsWide_mem
  have _ : fanNumberingAmb s c ∈ s.middle.carrier := fanNumberingAmb_mem s c
  have _ : fanUltraRoAmb s c ∈ s.middle.carrier := fanUltraRoAmb_mem s c
  have _ : fanTableSeqAmb s c ∈ s.middle.carrier := fanTableSeqAmb_mem s c
  have _ : fanTableAmb s c ∈ s.middle.carrier := fanTableAmb_mem s c
  have _ : fanRoAmb s c ∈ s.middle.carrier := fanRoAmb_mem s c
  have _ : powersetIn s.middle.carrier (fanRoAmb s c) ∈ s.middle.carrier :=
    powersetIn_mem (fanRoAmb_mem s c)
  have _ : powersetIn s.middle.carrier (ZFSet.prod (fanRoAmb s c) (fanRoAmb s c)) ∈
      s.middle.carrier := powersetIn_mem (prod_mem (fanRoAmb_mem s c) (fanRoAmb_mem s c))
  have _ : wideRowSpace s c ∈ s.middle.carrier := wideRowSpace_mem s c
  have _ : extraAmbient s c ∈ s.middle.carrier := extraAmbient_mem s c
  have _ : entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
  have _ : finSeqs ZFSet.omega.{u} ∈ s.middle.carrier := finSeqs_mem_of_mem omega_mem
  have hfst : Definable2 s.middle.carrier fun y k ↦ recFst y = k :=
    (def_recFst_eq_auto (M := s.middle.carrier)).reindex (fun | 0 => 1 | _ => 0) |>.of_iff
      fun _ _ ↦ eq_comm
  have hsnd : Definable2 s.middle.carrier fun y p ↦ recSnd y = p :=
    (def_recSnd_eq_auto (M := s.middle.carrier)).reindex (fun | 0 => 1 | _ => 0) |>.of_iff
      fun _ _ ↦ eq_comm
  have hrow_eq : Definable3 s.middle.carrier fun row y n ↦
      row = apply (recFst (recSnd y)) n := by
    have hd : Definable3 s.middle.carrier fun row y n ↦
        ∃ p ∈ s.middle.carrier, recSnd y = p ∧
        ∃ b ∈ s.middle.carrier, recFst p = b ∧ row = apply b n := by
      zfdef [hsnd, hfst, def_app, app_mem]
    exact hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, h1, _, _, h2, h3⟩ ↦ by dsimp only; rw [h1, h2, h3],
       fun he ↦ ⟨recSnd (ρ 1), recSnd_mem (hρ 1), rfl,
         recFst (recSnd (ρ 1)), recFst_mem (recSnd_mem (hρ 1)), rfl, he⟩⟩
  have hparam_eq : Definable2 s.middle.carrier fun p y ↦ p = recSnd (recSnd y) := by
    have hd : Definable2 s.middle.carrier fun p y ↦
        ∃ q ∈ s.middle.carrier, recSnd y = q ∧ recSnd q = p := by zfdef [hsnd]
    exact hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, h1, h2⟩ ↦ by dsimp only; rw [h1, h2],
       fun he ↦ ⟨recSnd (ρ 1), recSnd_mem (hρ 1), rfl, he.symm⟩⟩
  have hpool : Definable2 s.middle.carrier fun u δ ↦ u ∈ s.base.pool δ := by
    have _ : s.base.reservoir ∈ s.middle.carrier := s.base.reservoir_mem
    have hval : Definable2 s.middle.carrier fun u δ ↦
        u ∈ s.base.reservoir ∧ ∀ z ∈ u, ∃ l ∈ δ,
          ∃ e ∈ entries s.middle.carrier true, z = ZFSet.pair l e := by zfdef
    exact hval.of_iff fun ρ _ ↦ by
      change (ρ 0 ∈ s.base.reservoir ∧ _) ↔
        ρ 0 ∈ ZFSet.sep (fun p ↦ dom p ⊆ ρ 1) s.base.reservoir
      rw [ZFSet.mem_sep]
      refine and_congr_right fun hur ↦ ?_
      obtain ⟨hcnt, _⟩ := ZFSet.mem_sep.mp hur
      obtain ⟨_, hsub, hfn, _⟩ := (mem_cntPartialFunsIn s.base.sys.coords
        (entries_mem true)).mp hcnt
      constructor
      · intro hbd l hl
        obtain ⟨e, he⟩ := mem_dom.mp hl
        obtain ⟨l', hl', _, _, hpe⟩ := hbd _ he
        exact (ZFSet.pair_inj.mp hpe).1 ▸ hl'
      · intro hbd z hz
        obtain ⟨l, e, rfl⟩ := hfn.1 z hz
        exact ⟨l, hbd (mem_dom.mpr ⟨e, hz⟩), e, (ZFSet.pair_mem_prod.mp (hsub hz)).2, rfl⟩
  have hnum_d : Definable1 s.middle.carrier (Numbering s.middle.carrier) := by
    have hd : Definable1 s.middle.carrier fun m ↦
        m ∈ fanNumberingAmb s c ∧
        ∀ st ∈ finSeqs ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, apply m n = st := by
      zfdef [def_app, app_mem]
    exact hd.of_iff fun ρ _ ↦
      ⟨fun ⟨hm, ho⟩ ↦ let ⟨hmm, hmf⟩ := (mem_funsIn omega_mem (finSeqs_mem_of_mem omega_mem)).mp hm
        ⟨hmm, hmf, ho⟩,
       fun ⟨hmm, hmf, ho⟩ ↦ ⟨(mem_funsIn omega_mem (finSeqs_mem_of_mem omega_mem)).mpr ⟨hmm, hmf⟩,
        ho⟩⟩
  have hck_d := definable3_check (M := s.middle)
  have hfd := (graphStageReq.forced_def (V := s.middle.carrier) 0 1 2 3 4 5 6).reindex
    (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 6 | 4 => 2 | 5 => 1 | _ => 0)
  have hforced_d : DefinablePred s.middle.carrier fun ρ ↦
      graphStageReq.Forced s.middle.carrier (ρ 0) (ρ 1) (ρ 2) (ρ 3)
        (check (ρ 2) Z) (check (ρ 2) (ρ 4)) (check (ρ 2) (ρ 5)) := by
    have hfd' : DefinablePred s.middle.carrier fun ρ ↦
        graphStageReq.Forced s.middle.carrier (ρ (0 + 1 + 1 + 1)) (ρ (1 + 1 + 1 + 1))
          (ρ (2 + 1 + 1 + 1)) (ρ (3 + 1 + 1 + 1)) (ρ (0 + 1 + 1)) (ρ (0 + 1)) (ρ 0) :=
      hfd.of_iff fun _ _ ↦ Iff.rfl
    have h : DefinablePred s.middle.carrier fun ρ ↦
        ∃ cZ ∈ s.middle.carrier, cZ = check (ρ 2) Z ∧
        ∃ cδ ∈ s.middle.carrier, cδ = check (ρ 2) (ρ 4) ∧
        ∃ cr ∈ s.middle.carrier, cr = check (ρ 2) (ρ 5) ∧
        graphStageReq.Forced s.middle.carrier (ρ 0) (ρ 1) (ρ 2) (ρ 3) cZ cδ cr := by
      zfdef [hck_d, hfd']
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, hf⟩ ↦ by rw [h1, h2, h3] at hf; exact hf,
       fun hf ↦ ⟨_, check_mem (hρ 2) hZ, rfl, _, check_mem (hρ 2) (hρ 4), rfl,
         _, check_mem (hρ 2) (hρ 5), rfl, hf⟩⟩
  have hd : Definable3 s.middle.carrier fun δ _r y ↦
      y ∈ wideRecSpace s c paramSpace ∧
      recFst y = CoordKind.fan.toZF ∧
      (apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier) ∧
      ∃ req ∈ requestsWide s.middle.carrier,
      ∃ m ∈ fanNumberingAmb s c,
      ∃ U_ro0 ∈ fanUltraRoAmb s c,
      ∃ X_seq ∈ fanTableSeqAmb s c,
        (∃ p ∈ s.middle.carrier, p = recSnd (recSnd y) ∧
          p = ZFSet.pair req (ZFSet.pair m (ZFSet.pair U_ro0 X_seq))) ∧
        req = apply cal δ ∧
        Numbering s.middle.carrier m ∧
        (∀ n ∈ ZFSet.omega.{u}, ∃ row ∈ wideRowSpace s c,
          row = apply (recFst (recSnd y)) n ∧
          (∀ z ∈ row, ∃ a ∈ extraAmbient s c, ∃ u ∈ s.middle.carrier,
            u ∈ s.base.pool δ ∧
            ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
              z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e')) ∧
          apply X_seq n ∈ fanTableAmb s c) ∧
        ∃ P₀ ∈ powersetIn s.middle.carrier (fanRoAmb s c),
          ∃ le₀ ∈ powersetIn s.middle.carrier (ZFSet.prod (fanRoAmb s c) (fanRoAmb s c)),
          ∃ one₀ ∈ fanRoAmb s c,
            graphStageReq.Forced s.middle.carrier P₀ le₀ one₀ U_ro0
              (check one₀ Z) (check one₀ δ) (check one₀ req) := by
    have hforced_d' : DefinablePred s.middle.carrier fun ρ ↦
        graphStageReq.Forced s.middle.carrier ((fun n ↦ ρ (n + 1)) (0 + 1))
          ((fun n ↦ ρ (n + 1)) 0) (ρ 0) ((fun n ↦ ρ (n + 1)) (0 + 1 + 1 + 1))
          (check (ρ 0) Z)
          (check (ρ 0) ((fun n ↦ ρ (n + 1)) (0 + 1 + 1 + 1 + 1 + 1 + 1)))
          (check (ρ 0) ((fun n ↦ ρ (n + 1)) (0 + 1 + 1 + 1 + 1 + 1))) :=
      (hforced_d.reindex (fun
        | 0 => 2 | 1 => 1 | 2 => 0 | 3 => 4 | 4 => 7 | 5 => 6 | _ => 0)).of_iff
        fun _ _ ↦ Iff.rfl
    zfdef [hfst, hparam_eq, hnum_d, hrow_eq, hpool, hforced_d', def_app, app_mem]
  exact hd.of_iff fun ρ hρ ↦
    and_congr_right fun hy ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun req ↦ and_congr_right fun _ ↦
    exists_congr fun m ↦ and_congr_right fun _ ↦
    exists_congr fun U_ro0 ↦ and_congr_right fun _ ↦
    exists_congr fun X_seq ↦ and_congr_right fun hXm ↦
    and_congr
      ⟨fun ⟨_, _, h1, h2⟩ ↦ h1.symm.trans h2,
       fun he ↦ ⟨recSnd (recSnd (ρ 2)), recSnd_mem (recSnd_mem (hρ 2)), rfl, he⟩⟩
      (and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_left fun _ ↦ forall₂_congr fun n hn ↦ by
        obtain ⟨_, _, p, hp, hye⟩ := ZFSet.mem_prod.mp hy
        obtain ⟨bs, hbs, _, _, hpe⟩ := ZFSet.mem_prod.mp hp
        have hrm : apply (recFst (recSnd (ρ 2))) n ∈ wideRowSpace s c := by
          rw [hye, recSnd_pair, hpe, recFst_pair]
          exact apply_mem_codomain ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp hbs).2 hn
        exact ⟨fun ⟨_, _, he, hall, hXn⟩ ↦
            ⟨hrm, fun z hz ↦ by
              obtain ⟨a, ha, u, _, hu, e, he', e', he'', hze⟩ := hall z (he.symm ▸ hz)
              exact ⟨a, ha, u, hu, e, he', e', he'', hze⟩, hXn⟩,
          fun ⟨hrm', hall, hXn⟩ ↦
            ⟨_, hrm', rfl, fun z hz ↦ by
              obtain ⟨a, ha, u, hu, e, he', e', he'', hze⟩ := hall z hz
              exact ⟨a, ha, u, TransitiveModel.trans (s.base.pool_mem (hρ 0)) hu,
                hu, e, he', e', he'', hze⟩, hXn⟩⟩)

/-- `R_fan_exact` strictly strengthens `R_fan_concrete`. -/
theorem R_fan_exact_imp_concrete {paramSpace cal Z δ r y : ZFSet.{u}}
    (h : R_fan_exact s c paramSpace cal Z δ r y) :
    R_fan_concrete s c paramSpace cal δ r y := by
  obtain ⟨hy, hkd, _, _, _, _, _, _, _, _, _, _, _, _, hall, _⟩ := h
  exact ⟨hy, hkd, fun n hn ↦ ⟨(hall n hn).1, (hall n hn).2.1⟩⟩

/-- Totality of `R_fan_exact` from a realized prefix state `st` (given the internal
table sequence `X_seq ∈ fanTableSeqAmb s c` matching the constructed levels `L`). -/
theorem htot_fan_exact {T : WideThetaChoice s c} {paramSpace cal S_cfg : ZFSet.{u}}
    (hsub_ps : fanParamSpace s c ⊆ paramSpace)
    (hb : CaptureFrame.Base s.middle.carrier c.X S_cfg)
    (D : CaptureFormula.Data s.middle.carrier S_cfg c.X
      (seeds s.middle.carrier c.X S_cfg))
    (P : CreatureQSet.Params s.middle.carrier)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier)
    (st : IndExtState s c P_tag δ T.θ)
    (hkind_fn : IsFunction st.stage.kinds)
    (hloc₀ : ∀ G₀, ∀ hG₀ : IsGeneric (st.stage.iters 0).poset G₀,
      CaptureTraces.Localizes s.middle.carrier
        (s.middle.extend (st.stage.iters 0).poset hG₀).carrier c.X)
    (hbook_δ : ∀ n, restrict (st.stage.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (st.stage.iters n).sub
        |>.earlier s.generic).carrier)
    (hanswers_top : ∀ n, ∀ m',
      ∀ J : PairIter s.base (extraZeroLift s c n) (st.stage.books n) m',
        m' ⊆ δ → PairIter.Answers J (st.stage.iters n))
    (hreq : apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier)
    (hrow_seq_mem : ∀ (X : ℕ → ZFSet.{u}),
      (∀ n, X n ∈ fanTableAmb s c) →
      (∃ rowSeq ∈ wideBookRowSeqSpace s c, ∀ n,
        apply rowSeq (zfNat n) = fanRowOfTable (st.stage.iters n) (X n)) ∧
      ∃ X_seq ∈ fanTableSeqAmb s c, ∀ n, apply X_seq (zfNat n) = X n)
    (hpack : ∀ (m : ZFSet.{u}) (U_ro U X : ℕ → ZFSet.{u})
      (S' : RemapStageData s c P_tag (insert δ δ)),
      ∃ params' ∈ s.middle.carrier,
        ∀ (gm : GoodCutModel s T.θ), ModelParams S' params' gm →
          ModelParams st.stage st.params gm ∧
          m ∈ gm.middleSubmodel ∧ U_ro 0 ∈ gm.middleSubmodel ∧ U 0 ∈ gm.middleSubmodel ∧
          (∀ j, X j ∈ gm.middleSubmodel) ∧
          (∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel) ∧
          (∀ j, ∀ p ∈ (st.stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
            apply (st.stage.emb 0 j).fn p ∈ gm.middleSubmodel) ∧
          (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
            apply (S'.emb n k).fn p ∈ gm.middleSubmodel))
    {r : ZFSet.{u}} :
    ∃ y ∈ wideRecSpace s c paramSpace, recFst y = CoordKind.fan.toZF ∧
      R_fan_exact s c paramSpace cal (D.token (D.graphs P)) δ r y := by
  let out := step_fan_of_request st hb D P hδ hδ0 hkind_fn hloc₀ hbook_δ hanswers_top hreq hpack
  let P₀ := roPoset (st.stage.iters 0).poset
  let req := apply cal δ
  let Z := D.token (D.graphs P)
  have hXn_mem : ∀ n, out.args.X n ∈ fanTableAmb s c := fun n ↦
    (mem_funsIn (entries_mem true) (fanLaverNiceAmb_mem s c)).mpr
      ⟨(out.args.L n).mem, (out.args.L n).indexes.1.1.trans (fun z hz ↦ by
          obtain ⟨e, he, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨he, laverNiceB_sub_fanLaverNiceAmb st.stage n ha⟩),
       (out.args.L n).indexes.1.2⟩
  obtain ⟨⟨rowSeq, hrowSeq_m, hrowSeq_at⟩, ⟨X_seq, hXseq_m, hXseq_at⟩⟩ :=
    hrow_seq_mem out.args.X hXn_mem
  have hm_amb : out.args.m ∈ fanNumberingAmb s c :=
    (mem_funsIn omega_mem (finSeqs_mem_of_mem omega_mem)).mpr
      ⟨(out.args.L 0).numbering.mem, (out.args.L 0).numbering.fn⟩
  have hUro0_amb : out.args.U_ro 0 ∈ fanUltraRoAmb s c :=
    ultraNiceNames_sub_fanUltraRoAmb st.stage 0 out.U_ro0_in
  have hreq_rw : req ∈ requestsWide s.middle.carrier :=
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr hreq))
  let param := ZFSet.pair req (ZFSet.pair out.args.m (ZFSet.pair (out.args.U_ro 0) X_seq))
  have hparam_m : param ∈ fanParamSpace s c :=
    ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr ⟨hreq_rw,
      ZFSet.pair_mem_prod.mpr ⟨hm_amb, ZFSet.pair_mem_prod.mpr ⟨hUro0_amb, hXseq_m⟩⟩⟩)
  let y := packWideRec .fan rowSeq param
  have hy_m : y ∈ wideRecSpace s c paramSpace :=
    packWideRec_mem .fan hrowSeq_m (hsub_ps hparam_m)
  have hδm : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have hreqM : req ∈ s.middle.carrier :=
    hreq.elim (TransitiveModel.trans speeds_mem) (TransitiveModel.trans aleph1In_mem)
  have hZm : Z ∈ s.middle.carrier := D.token_mem (D.graphs_mem P)
  have hP0_sub : P₀.P ∈ powersetIn s.middle.carrier (fanRoAmb s c) :=
    (mem_powersetIn (fanRoAmb_mem s c)).mpr ⟨P₀.P_mem, roP_sub_fanRoAmb st.stage 0⟩
  have hle0_sub : P₀.le ∈ powersetIn s.middle.carrier (ZFSet.prod (fanRoAmb s c) (fanRoAmb s c)) :=
    (mem_powersetIn (prod_mem (fanRoAmb_mem s c) (fanRoAmb_mem s c))).mpr
      ⟨P₀.le_mem, P₀.le_subset.trans fun z hz ↦ by
        obtain ⟨a, ha, b, hb', rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨roP_sub_fanRoAmb st.stage 0 ha, roP_sub_fanRoAmb st.stage 0 hb'⟩⟩
  have hone0_sub : P₀.one ∈ fanRoAmb s c := roP_sub_fanRoAmb st.stage 0 P₀.one_mem_P
  have hU0_n : Name P₀ (out.args.U_ro 0) := out.args.hUn 0
  have hcZn : Name P₀ (check P₀.one Z) :=
    ⟨check_mem P₀.one_mem hZm, isName_check P₀.one_mem_P Z⟩
  have hcδn : Name P₀ (check P₀.one δ) :=
    ⟨check_mem P₀.one_mem hδm, isName_check P₀.one_mem_P δ⟩
  have hcrn : Name P₀ (check P₀.one req) :=
    ⟨check_mem P₀.one_mem hreqM, isName_check P₀.one_mem_P req⟩
  have hforced : graphStageReq.Forced s.middle.carrier P₀.P P₀.le P₀.one (out.args.U_ro 0)
      (check P₀.one Z) (check P₀.one δ) (check P₀.one req) :=
    (graphStageReq.forced_iff hU0_n hcZn hcδn hcrn P₀.one_mem_P).mpr fun G₀ hG₀ _ ↦ by
      have h := out.stage_graph G₀ hG₀
      dsimp only [graphStageReq]
      rw [val_check hG₀.one_mem, val_check hG₀.one_mem]
      exact h
  refine ⟨y, hy_m, recFst_packWideRec .fan rowSeq param,
    hy_m, recFst_packWideRec .fan rowSeq param, hreq,
    req, hreq_rw, out.args.m, hm_amb, out.args.U_ro 0, hUro0_amb, X_seq, hXseq_m,
    by rw [recSnd_packWideRec, recSnd_pair], rfl, (out.args.L 0).numbering, ?_,
    P₀.P, hP0_sub, P₀.le, hle0_sub, P₀.one, hone0_sub, hforced⟩
  intro nw hnw
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnw
  have hrow_eq : apply (recFst (recSnd y)) (zfNat n) = apply (out.S'.books n) δ := by
    rw [recSnd_packWideRec, recFst_pair, hrowSeq_at n, out.books_at n]
  have hsub_pt : ∀ z ∈ apply (out.S'.books n) δ,
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
      ∃ e ∈ entries s.middle.carrier true, ∃ e' ∈ entries s.middle.carrier true,
        z = ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') := fun z hz ↦ by
    rw [out.books_at n, fanRowOfTable, ZFSet.mem_sep] at hz
    obtain ⟨_, p, hp, e, he, e', he', rfl, _⟩ := hz
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ⟨a, ha, u, hu, e, he, e', he', rfl⟩
  rw [hrow_eq, hXseq_at n]
  have hbound := row_sub_wideRowSpace_of_pt_dom out.S' hδ n hsub_pt
  exact ⟨hbound.1, hbound.2, hXn_mem n⟩

/-- Realize a valid `.fan` record `y` satisfying `R_fan_exact` into an actual
`RemapStageData S'`, `params'`, and `FanStepArgs T st S' params'` with exact row
equality `∀ n, apply (S'.books n) δ = apply (recFst (recSnd y)) (zfNat n)`.
Honest hypotheses are required for the `FanTableLevel` coherence of the stored
`X_seq` against `lift_ultra_family_of_base(U_ro0)` and `roToNormName` (along with
`hbook_δ`, `hanswers_top`, `hkind_fn`, and `hpack`). -/
def realize_fan_exact {T : WideThetaChoice s c} {paramSpace cal S_cfg : ZFSet.{u}}
    (hb : CaptureFrame.Base s.middle.carrier c.X S_cfg)
    (D : CaptureFormula.Data s.middle.carrier S_cfg c.X
      (seeds s.middle.carrier c.X S_cfg))
    (P : CreatureQSet.Params s.middle.carrier)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier)
    (st : IndExtState s c P_tag δ T.θ)
    (hkind_fn : IsFunction st.stage.kinds)
    (hbook_δ : ∀ n, restrict (st.stage.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (st.stage.iters n).sub
        |>.earlier s.generic).carrier)
    (hanswers_top : ∀ n, ∀ m',
      ∀ J : PairIter s.base (extraZeroLift s c n) (st.stage.books n) m',
        m' ⊆ δ → PairIter.Answers J (st.stage.iters n))
    {r y : ZFSet.{u}}
    (hR : R_fan_exact s c paramSpace cal (D.token (D.graphs P)) δ r y)
    (hreal_param : ∀ (req m U_ro0 X_seq : ZFSet.{u}),
      recSnd (recSnd y) = ZFSet.pair req (ZFSet.pair m (ZFSet.pair U_ro0 X_seq)) →
      U_ro0 ∈ ultraNiceNames (roPoset (st.stage.iters 0).poset) ∧
      (∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters 0).poset) G₀,
        CaptureFormula.Stage CaptureFormula.graph
          (s.middle.extend (roPoset (st.stage.iters 0).poset) hG₀).carrier
          (val G₀ U_ro0) (D.token (D.graphs P)) δ
          (val G₀ (check (roPoset (st.stage.iters 0).poset).one req))) ∧
      ∃ (U_ro U : ℕ → ZFSet.{u})
        (hUn : ∀ j, Name (roPoset (st.stage.iters j).poset) (U_ro j))
        (hfam : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters j).poset) G,
          IsFamily (s.middle.extend (roPoset (st.stage.iters j).poset) hG).carrier
            (val G (U_ro j)))
        (L : ∀ n, FanTableLevel P_tag (normPoset (st.stage.iters n).poset) m (U n) (n + 1)),
        U_ro 0 = U_ro0 ∧
        (∀ j, ∀ G, ∀ _hG : IsGeneric (st.stage.iters j).poset G,
          val (normFilter (st.stage.iters j).poset G) (U j) =
            val (roFilter (st.stage.iters j).poset G) (U_ro j)) ∧
        (∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters j).poset) G, ∀ k : ℕ,
          CaptureRank.Limits (familySystem ((hUn j).value hG) (hfam j G hG)) c.X (zfNat k)) ∧
        (∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (st.stage.iters j).poset G₁,
          let G₀ := (st.stage.emb 0 j).preimage G₁
          let hG₀ : IsGeneric (st.stage.iters 0).poset G₀ := (st.stage.emb 0 j).preimage_isGeneric
            (by simpa [Nat.zero_add] using hG₁)
          val (roFilter (st.stage.iters j).poset G₁) (U_ro j) =
            familyLift (s.middle.extend (st.stage.iters j).poset hG₁).carrier
              (val (roFilter (st.stage.iters j).poset G₁) (iterZName st.stage j))
              (pairOfUltraFam (s.middle.extend (st.stage.iters 0).poset hG₀).carrier
                c.X (val (roFilter (st.stage.iters 0).poset G₀) (U_ro 0)) j) j) ∧
        (∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters n).poset) G₀,
          ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (st.stage.iters (n + k)).poset) G₁,
            projImage (roPoset (st.stage.iters n).poset) (roProjGraph (st.stage.emb n k)) G₁ = G₀ →
            let y' := dropFirst n k (val G₁ (iterZName st.stage (n + k)))
            LargeTransfer (s.middle.extend (roPoset (st.stage.iters n).poset) hG₀).carrier
              (s.middle.extend (roPoset (st.stage.iters (n + k)).poset) hG₁).carrier
              (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
              (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
              c.X y' k) ∧
        (∀ n k, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters (n + k)).poset) G,
          ∀ t ∈ finSeqs ZFSet.omega.{u},
          ∀ A ∈ powersetIn
            (s.middle.extend (roPoset (st.stage.iters n).poset)
              ((roCompleteEmbed (st.stage.emb n k)).preimage_isGeneric hG)).carrier
            ZFSet.omega.{u},
            A ∈ fanAt (val ((roCompleteEmbed (st.stage.emb n k)).preimage G) (U_ro n)) t ↔
            A ∈ fanAt (val G (U_ro (n + k))) t) ∧
        (∀ n, ∀ r ∈ aleph1In s.middle.carrier, ∀ ξ ∈ aleph1In s.middle.carrier,
          P_tag.InSliceUpTo (n + 1) ξ →
          ∀ G, IsGeneric (normPoset (st.stage.iters (n + 1)).poset) G →
            val G (apply (L (n + 1)).X (ZFSet.pair r ξ)) =
              val ((normConjEmbed (st.stage.emb n 1)).preimage G)
                (apply (L n).X (ZFSet.pair r ξ))) ∧
        (∀ n, apply (recFst (recSnd y)) (zfNat n) =
          fanRowOfTable (st.stage.iters n) (L n).X) ∧
        (∀ (S' : RemapStageData s c P_tag (insert δ δ)),
          ∃ params' ∈ s.middle.carrier,
            ∀ (gm : GoodCutModel s T.θ), ModelParams S' params' gm →
              ModelParams st.stage st.params gm ∧
              m ∈ gm.middleSubmodel ∧ U_ro 0 ∈ gm.middleSubmodel ∧ U 0 ∈ gm.middleSubmodel ∧
              (∀ j, (L j).X ∈ gm.middleSubmodel) ∧
              (∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel) ∧
              (∀ j, ∀ p ∈ (st.stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
                apply (st.stage.emb 0 j).fn p ∈ gm.middleSubmodel) ∧
              (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
                apply (S'.emb n k).fn p ∈ gm.middleSubmodel))) :
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
      (_A : FanStepArgs T st S' params'),
      ∀ n, apply (S'.books n) δ = apply (recFst (recSnd y)) (zfNat n) := by
  classical
  have hEx : ∃ req m U_ro0 X_seq,
      recSnd (recSnd y) = ZFSet.pair req (ZFSet.pair m (ZFSet.pair U_ro0 X_seq)) ∧
      Numbering s.middle.carrier m := by
    obtain ⟨_, _, _, req, _, m, _, U_ro0, _, X_seq, _, hpeq, _, hm, _, _⟩ := hR
    exact ⟨req, m, U_ro0, X_seq, hpeq, hm⟩
  let req := Classical.choose hEx
  let m := Classical.choose (Classical.choose_spec hEx)
  let U_ro0 := Classical.choose (Classical.choose_spec (Classical.choose_spec hEx))
  let X_seq := Classical.choose (Classical.choose_spec (Classical.choose_spec
    (Classical.choose_spec hEx)))
  obtain ⟨hpeq, hm⟩ := Classical.choose_spec (Classical.choose_spec (Classical.choose_spec
    (Classical.choose_spec hEx)))
  have hrp := hreal_param req m U_ro0 X_seq hpeq
  have hU₀_in := hrp.1
  have hsg := hrp.2.1
  have hU₀n : Name (roPoset (st.stage.iters 0).poset) U_ro0 :=
    ⟨(isName_of_mem_ultraNiceNames hU₀_in).1, (isName_of_mem_ultraNiceNames hU₀_in).2⟩
  let U_ro := Classical.choose hrp.2.2
  let U := Classical.choose (Classical.choose_spec hrp.2.2)
  let hUn := Classical.choose (Classical.choose_spec (Classical.choose_spec hrp.2.2))
  let hfam := Classical.choose (Classical.choose_spec (Classical.choose_spec
    (Classical.choose_spec hrp.2.2)))
  let L := Classical.choose (Classical.choose_spec (Classical.choose_spec
    (Classical.choose_spec (Classical.choose_spec hrp.2.2))))
  obtain ⟨hUro0, hU_eq, hLim, hLift, htr, hext, hstep, hrow_eq, hpack⟩ :=
    Classical.choose_spec (Classical.choose_spec (Classical.choose_spec
      (Classical.choose_spec (Classical.choose_spec hrp.2.2))))
  let res := build_fan_outcome_of_levels st hb D P hδ hδ0 hkind_fn hbook_δ hanswers_top hm
    hU₀_in hU₀n hsg hUro0 hUn hfam hU_eq hLim hLift htr hext L hstep hpack
  exact ⟨res.1.S', res.1.params', res.1.args,
    fun n ↦ (res.1.books_at n).trans (by rw [res.2 n]; exact (hrow_eq n).symm)⟩

end TopologyByExample.Forcing.CaptureWideModels
