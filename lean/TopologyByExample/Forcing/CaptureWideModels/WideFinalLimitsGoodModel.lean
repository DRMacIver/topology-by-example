/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideCfOmegaBridgesThreads
public import TopologyByExample.Forcing.CaptureWideModels.WideHooksPrepCfOmega
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelStep

/-!
# Middle-stage `GoodCutModel` providers and `V₀ = ∅` limit discharges

Self-contained helpers for the `cf(δ) = ω` and uncountable-cofinality limit
builders of `2 Q S` (and reusable by `6 Q S`):

1. `WideThetaChoice.iter_P_mem_H`, `iter_le_mem_H`, `extraZeroLift_P_mem_H`,
   `extraZeroLift_le_mem_H`, `emb_fn_mem_H`: automatic `heredCardLtIn` bounds
   for all poset, base, and embedding sets of any `RemapStageData`.
2. `hemb_appN_of_emb_mem`: derives `apply (S.emb n k).fn p ∈ gm.middleSubmodel`
   automatically from `ModelParams` and `(S.emb n k).fn ∈ gm.middleSubmodel`.
3. `genericSubmodel_inter_HTheta_ground` and `ord_mem_M₀_of_mem_middleSubmodel`:
   every element of `gm.middleSubmodel ∩ H(T.θ)^{s.ground}` (in particular
   every ordinal `j ∈ δ ∩ gm.middleSubmodel` for `δ ⊆ s.base.κ`) lies in
   `gm.M₀`.
4. `hgm_of_middle_stage_limit` and `hgm_of_middle_stage_limit_ext`: combines
   `exists_goodCutModel_containing_middle` + `threadsFilter_isElemGeneric_auto`
   + `WideThetaChoice.mk_modelParams` using the `ModelParams` typing where
   `kinds_mem`, `books_mem`, and `params_mem` live in `gm.middleSubmodel`
   (without requiring `S.kinds ∈ s.ground`).
5. `modelParams_of_restrict_stage`: transfers `ModelParams` from `S` at `δ`
   to any coherent prefix `Sj` at `j ∈ δ ∩ gm.middleSubmodel`.
6. `hstage_V0_empty_cf_omega` and `hshared_empty_uncountable`: unconditional
   discharges of `hstage_V0` (`cf(δ) = ω`) and `hshared` (uncountable
   cofinality) with the single shared forbidden set `V₀ = ∅`, via
   `indGenAt_of_towerRO` and `elemExtAt_of_towerRO_hasPosExt`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Automatic `H(T.θ)^{s.middle}` bounds and `hemb_appN` -/

namespace WideThetaChoice

/-- `(S.iters n).poset.le ∈ H(T.θ)^{s.middle}` for every `S` and `n : ℕ`. -/
theorem iter_le_mem_H (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (n : ℕ) :
    (S.iters n).poset.le ∈ heredCardLtIn s.middle.carrier T.θ :=
  subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1
    (S.iters n).poset.le_mem
    (prod_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      (T.iterP_mem_H S n) (T.iterP_mem_H S n))
    (S.iters n).poset.le_subset

/-- `(extraZeroLift s c n).P ∈ H(T.θ)^{s.middle}` for every `n : ℕ`. -/
theorem extraZeroLift_P_mem_H (T : WideThetaChoice s c) (n : ℕ) :
    (extraZeroLift s c n).P ∈ heredCardLtIn s.middle.carrier T.θ := by
  let P1 := (extraZeroLift s c n).P
  have hProdH : ZFSet.prod P1 s.base.reservoir ∈ heredCardLtIn s.middle.carrier T.θ :=
    heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ (T.pow_base_prod_H n)
      ((mem_powersetIn (prod_mem (extraZeroLift s c n).P_mem s.base.reservoir_mem)).mpr
        ⟨prod_mem (extraZeroLift s c n).P_mem s.base.reservoir_mem, fun _ h ↦ h⟩)
  have h0r : (∅ : ZFSet.{u}) ∈ s.base.reservoir :=
    (ZFSet.mem_sep.mp (mem_pool.mpr (s.base.empty_valid ∅))).1
  have hP1_sub : P1 ⊆ heredCardLtIn s.middle.carrier T.θ := fun a ha ↦ by
    have hpH := heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ hProdH
      (ZFSet.pair_mem_prod.mpr ⟨ha, h0r⟩)
    exact heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _
      (heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ hpH
        (ZFSet.mem_pair.mpr (.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨_, α, hαθ, hProd_inj⟩ :=
    (mem_heredCardLtIn T.mem_middle T.reg_middle.1).mp hProdH
  have hP1_inj : HasInjectionIn s.middle.carrier P1 (ZFSet.prod P1 s.base.reservoir) := by
    let g := ZFSet.pairSep (fun a p ↦ p = ZFSet.pair a ∅) P1 (ZFSet.prod P1 s.base.reservoir)
    have hgm : g ∈ s.middle.carrier := by
      have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
      exact pairSep_mem (by zfdef) (extraZeroLift s c n).P_mem
        (prod_mem (extraZeroLift s c n).P_mem s.base.reservoir_mem)
    refine ⟨g, hgm, ⟨Filling.pairSep_subset, fun a ha ↦ ?_⟩,
      fun a₁ _ a₂ _ p _ h1 h2 ↦ ?_⟩
    · exact ⟨ZFSet.pair a ∅, Filling.pair_mem_pairSep.mpr
        ⟨ha, ZFSet.pair_mem_prod.mpr ⟨ha, h0r⟩, rfl⟩,
        fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩
    · exact (ZFSet.pair_inj.mp ((Filling.pair_mem_pairSep.mp h1).2.2.symm.trans
        (Filling.pair_mem_pairSep.mp h2).2.2)).1
  have hP1_tc := hasInjectionIn_trans (extraZeroLift s c n).P_mem
    (prod_mem (extraZeroLift s c n).P_mem s.base.reservoir_mem)
    (tc_mem (prod_mem (extraZeroLift s c n).P_mem s.base.reservoir_mem)) hP1_inj
    (hasInjectionIn_of_subset (prod_mem (extraZeroLift s c n).P_mem s.base.reservoir_mem)
      fun _ h ↦ subset_tc _ h)
  exact mem_heredCardLtIn_of_subset T.mem_middle T.reg_middle T.omega_lt
    (extraZeroLift s c n).P_mem hP1_sub
    ⟨α, hαθ, hasInjectionIn_trans (extraZeroLift s c n).P_mem
      (tc_mem (prod_mem (extraZeroLift s c n).P_mem s.base.reservoir_mem))
      (TransitiveModel.trans T.mem_middle hαθ) hP1_tc hProd_inj⟩

/-- `(extraZeroLift s c n).le ∈ H(T.θ)^{s.middle}` for every `n : ℕ`. -/
theorem extraZeroLift_le_mem_H (T : WideThetaChoice s c) (n : ℕ) :
    (extraZeroLift s c n).le ∈ heredCardLtIn s.middle.carrier T.θ :=
  subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1
    (extraZeroLift s c n).le_mem
    (prod_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      (T.extraZeroLift_P_mem_H n) (T.extraZeroLift_P_mem_H n))
    (extraZeroLift s c n).le_subset

/-- `(S.emb n k).fn ∈ H(T.θ)^{s.middle}` for every `S` and `n, k : ℕ`. -/
theorem emb_fn_mem_H (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (n k : ℕ) :
    (S.emb n k).fn ∈ heredCardLtIn s.middle.carrier T.θ :=
  subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1
    (S.emb n k).fn_mem
    (prod_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt
      (T.iterP_mem_H S n) (T.iterP_mem_H S (n + k)))
    (S.emb n k).isFunc.1

end WideThetaChoice

/-- Automatic `hemb_appN`: if `mp : ModelParams S params gm` and
`(S.emb n k).fn ∈ gm.middleSubmodel`, then `apply (S.emb n k).fn p ∈ gm.middleSubmodel`
for every `p ∈ (S.iters n).poset.P ∩ gm.middleSubmodel`. -/
theorem hemb_appN_of_emb_mem {S : RemapStageData s c P_tag δ}
    {params θ : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {n k : ℕ} (hEmb : (S.emb n k).fn ∈ gm.middleSubmodel)
    {p : ZFSet.{u}} (hpP : p ∈ (S.iters n).poset.P) (hpN : p ∈ gm.middleSubmodel) :
    apply (S.emb n k).fn p ∈ gm.middleSubmodel := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hfm := HThetaFormula.mem
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)) (HThetaTerm.var 2)
  obtain ⟨y, hyN, hpy⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [p, (S.emb n k).fn])
    (by intro w hw; rcases List.mem_cons.mp hw with rfl | hw
        · exact hpN
        · exact (List.mem_singleton.mp hw) ▸ hEmb)
    ⟨(S.iters (n + k)).poset.P, mp.iterP_mem (n + k)⟩
    ⟨apply (S.emb n k).fn p,
      hH _ (hEl.1 (mp.iterP_mem (n + k))) ((S.emb n k).apply_mem_P hpP),
      pair_apply_mem (isFunction_of_isFunc (S.emb n k).isFunc)
        ((dom_eq_of_isFunc (S.emb n k).isFunc).symm ▸ hpP)⟩
  exact (apply_eq_of_mem (isFunction_of_isFunc (S.emb n k).isFunc) hpy) ▸ hyN

/-! ### 2. Reflection of `gm.middleSubmodel ∩ H(T.θ)^{s.ground}` into `gm.M₀` -/

/-- `prep.P ∈ gm.M₀` unconditionally from `gm.dist_P_mem` and `WideThetaChoice`
(since `prep.P = dom (distinguished.P)` by `exists_marked_of_prep`). -/
theorem prep_P_mem_M₀_of_gm (T : WideThetaChoice s c) (gm : GoodCutModel s T.θ) :
    (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈ gm.M₀ := by
  let hκ := aleph2In_mem (M := s.ground.carrier)
  let P_prep := prep hκ true
  let Q_dist := distinguished hκ
  have hθM := T.mem_ground
  have hθReg := T.reg_ground
  have hωθ := T.omega_lt
  have hEl := gm.M₀_elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hdom_eq : P_prep.P = dom Q_dist.P := ZFSet.ext fun a ↦ by
    rw [mem_dom]; constructor
    · intro ha
      obtain ⟨t, -, hmt⟩ := exists_marked_of_prep hκ ha
      exact ⟨t, mem_marked.mpr hmt⟩
    · rintro ⟨t, hat⟩
      exact (ZFSet.pair_mem_prod.mp (marked_sub hκ true hat)).1
  have hfm := HThetaFormula.all (HThetaFormula.iff
    (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
    (HThetaFormula.ex (HThetaFormula.mem
      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
      (HThetaTerm.var 3))))
  have hiff_b : ∀ a ∈ heredCardLtIn s.ground.carrier T.θ,
      a ∈ P_prep.P ↔
        ∃ t ∈ heredCardLtIn s.ground.carrier T.θ, ZFSet.pair a t ∈ Q_dist.P := fun a _ ↦ by
    rw [hdom_eq, mem_dom]
    constructor
    · rintro ⟨t, hat⟩
      have hpH := hH _ (hEl.1 gm.dist_P_mem) hat
      have htH := hH _ (hH _ hpH (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact ⟨t, htH, hat⟩
    · rintro ⟨t, _, hat⟩; exact ⟨t, hat⟩
  obtain ⟨P', hP'M₀, hP'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [Q_dist.P]) (by intro z hz; exact (List.mem_singleton.mp hz) ▸ gm.dist_P_mem)
    ⟨Q_dist.P, gm.dist_P_mem⟩
    ⟨P_prep.P, T.prep_P_mem_H, fun a ha ↦ by
      dsimp only [envCons, envOfList]; exact hiff_b a ha⟩
  have hEq : P' = P_prep.P := ZFSet.ext fun a ↦ by
    by_cases ha : a ∈ heredCardLtIn s.ground.carrier T.θ
    · have h := hP'R a ha; dsimp only [envCons, envOfList] at h
      exact h.trans (hiff_b a ha).symm
    · exact ⟨fun h ↦ (ha (hH _ (hEl.1 hP'M₀) h)).elim,
        fun h ↦ (ha (hH _ T.prep_P_mem_H h)).elim⟩
  exact hEq ▸ hP'M₀

/-- `prep.le ∈ gm.M₀` unconditionally from `gm.dist_P_mem` and `WideThetaChoice`
(since `prep.le = { (b, a) ∈ prep.P × prep.P | a ⊆ b }`). -/
theorem prep_le_mem_M₀_of_gm (T : WideThetaChoice s c) (gm : GoodCutModel s T.θ) :
    (prep (aleph2In_mem (M := s.ground.carrier)) true).le ∈ gm.M₀ := by
  let hκ := aleph2In_mem (M := s.ground.carrier)
  let P_prep := prep hκ true
  have hPN : P_prep.P ∈ gm.M₀ := prep_P_mem_M₀_of_gm T gm
  have hθM := T.mem_ground
  have hθReg := T.reg_ground
  have hωθ := T.omega_lt
  have hEl := gm.M₀_elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hfm := HThetaFormula.all (HThetaFormula.iff
    (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
    (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
      (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
        ((HThetaFormula.eq (HThetaTerm.var 2)
            (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))).and
          (HThetaFormula.ball hθM hθReg.1 0
            (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)))))))))
  have hiff_b : ∀ z ∈ heredCardLtIn s.ground.carrier T.θ,
      z ∈ P_prep.le ↔
        ∃ b ∈ heredCardLtIn s.ground.carrier T.θ, b ∈ P_prep.P ∧
          ∃ a ∈ heredCardLtIn s.ground.carrier T.θ, a ∈ P_prep.P ∧
            z = ZFSet.pair b a ∧ ∀ x ∈ a, x ∈ b := fun z _ ↦ by
    constructor
    · intro hz
      obtain ⟨b, hb, a, ha, hze⟩ := ZFSet.mem_prod.mp (P_prep.le_subset hz)
      have hle := prep_le.mp (hze ▸ hz)
      exact ⟨b, hH _ (hEl.1 hPN) hb, hb, a, hH _ (hEl.1 hPN) ha, ha, hze, fun _ hx ↦ hle.2.2 hx⟩
    · rintro ⟨b, _, hb, a, _, ha, rfl, hsub⟩
      exact prep_le.mpr ⟨hb, ha, fun _ hx ↦ hsub _ hx⟩
  obtain ⟨L', hL'M₀, hL'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [P_prep.P]) (by intro z hz; exact (List.mem_singleton.mp hz) ▸ hPN)
    ⟨P_prep.P, hPN⟩
    ⟨P_prep.le, T.prep_le_mem_H, fun z hz ↦ by
      dsimp only [envCons, envOfList]; exact hiff_b z hz⟩
  have hEq : L' = P_prep.le := ZFSet.ext fun z ↦ by
    by_cases hz : z ∈ heredCardLtIn s.ground.carrier T.θ
    · have h := hL'R z hz; dsimp only [envCons, envOfList] at h
      exact h.trans (hiff_b z hz).symm
    · exact ⟨fun h ↦ (hz (hH _ (hEl.1 hL'M₀) h)).elim,
        fun h ↦ (hz (hH _ T.prep_le_mem_H h)).elim⟩
  exact hEq ▸ hL'M₀

private lemma exists_formula_forcesEq_check_H (T : WideThetaChoice s c)
    (gm : GoodCutModel s T.θ) (τ : ZFSet.{u}) (hτM₀ : τ ∈ gm.M₀) :
    let P_prep := prep (aleph2In_mem (M := s.ground.carrier)) true
    ∃ ψ : ZFFormula,
      ∀ p v, p ∈ heredCardLtIn s.ground.carrier T.θ →
        v ∈ heredCardLtIn s.ground.carrier T.θ →
        (Realize { z | z ∈ heredCardLtIn s.ground.carrier T.θ } ψ
          (envCons p (envCons v (envCons P_prep.P (envCons P_prep.le
            (envCons P_prep.one (fun _ ↦ τ)))))) ↔
         ForcesEq P_prep p τ (check P_prep.one v)) := by
  intro P_prep
  have hPN : P_prep.P ∈ gm.M₀ := prep_P_mem_M₀_of_gm T gm
  have hLN : P_prep.le ∈ gm.M₀ := prep_le_mem_M₀_of_gm T gm
  have hθM := T.mem_ground
  have hθReg := T.reg_ground
  have hωθ := T.omega_lt
  have hEl := gm.M₀_elem.2.2
  have h0M₀ : (∅ : ZFSet.{u}) ∈ gm.M₀ := elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨_, hPN⟩
  have h1M₀ : P_prep.one ∈ gm.M₀ := by
    have : P_prep.one = ∅ := rfl
    rwa [this]
  obtain ⟨φe, hφe⟩ := exists_formula_forcesEq_H (M := s.ground.carrier)
  obtain ⟨φc, hφc⟩ := exists_formula_check_H (M := s.ground.carrier)
  refine ⟨.ex (.and (φc.reindex fun | 0 => 5 | 1 => 2 | _ => 0)
                    (φe.reindex fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 6 | _ => 0)),
    fun p v hp hv ↦ ?_⟩
  simp only [realize_ex, realize_and, realize_reindex, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨cv, hcv, hc, he⟩
    have hce : cv = check P_prep.one v :=
      (hφc hθM hθReg hωθ (hEl.1 h1M₀) hv hcv
        (envCons cv (envCons p (envCons v (envCons P_prep.P (envCons P_prep.le
          (envCons P_prep.one (fun _ ↦ τ)))))) ∘ fun | 0 => 5 | 1 => 2 | _ => 0) rfl rfl rfl
        (fun i ↦ by rcases i with _ | _ | _ <;>
          simp [envCons_zero, envCons_succ, hEl.1 h1M₀, hv, hcv])).mp hc
    exact hce ▸ (hφe hθM hθReg hωθ P_prep (hEl.1 hPN) (hEl.1 hLN) hp (hEl.1 hτM₀) hcv
      (envCons cv (envCons p (envCons v (envCons P_prep.P (envCons P_prep.le
        (envCons P_prep.one (fun _ ↦ τ)))))) ∘
        fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 6 | _ => 0)
      rfl rfl rfl rfl rfl (fun i ↦ by
        rcases i with _ | _ | _ | _ | _ <;>
          simp [envCons_zero, envCons_succ, hEl.1 hPN, hEl.1 hLN, hp, hEl.1 hτM₀, hcv])).mp he
  · intro hf
    have hcv := check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1M₀) hv
    exact ⟨check P_prep.one v, hcv,
      (hφc hθM hθReg hωθ (hEl.1 h1M₀) hv hcv
        (envCons (check P_prep.one v) (envCons p (envCons v (envCons P_prep.P
          (envCons P_prep.le (envCons P_prep.one (fun _ ↦ τ)))))) ∘
          fun | 0 => 5 | 1 => 2 | _ => 0) rfl rfl rfl
        (fun i ↦ by rcases i with _ | _ | _ <;>
          simp [envCons_zero, envCons_succ, hEl.1 h1M₀, hv, hcv])).mpr rfl,
      (hφe hθM hθReg hωθ P_prep (hEl.1 hPN) (hEl.1 hLN) hp (hEl.1 hτM₀) hcv
        (envCons (check P_prep.one v) (envCons p (envCons v (envCons P_prep.P
          (envCons P_prep.le (envCons P_prep.one (fun _ ↦ τ)))))) ∘
          fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 6 | _ => 0)
        rfl rfl rfl rfl rfl (fun i ↦ by
          rcases i with _ | _ | _ | _ | _ <;>
            simp [envCons_zero, envCons_succ, hEl.1 hPN, hEl.1 hLN, hp, hEl.1 hτM₀, hcv])).mpr
        hf⟩

/-- Every ground element in `H(T.θ)^{s.ground}` that enters `gm.middleSubmodel`
already lies in `gm.M₀` (via `GoodCutModel.generic_meets_M₀_dense`, with no
ccc assumption on `prep`). -/
theorem genericSubmodel_inter_HTheta_ground (T : WideThetaChoice s c)
    (gm : GoodCutModel s T.θ)
    {w : ZFSet.{u}} (hwH : w ∈ heredCardLtIn s.ground.carrier T.θ)
    (hwN : w ∈ gm.middleSubmodel) :
    w ∈ gm.M₀ := by
  let P_prep := prep (aleph2In_mem (M := s.ground.carrier)) true
  have hPN : P_prep.P ∈ gm.M₀ := prep_P_mem_M₀_of_gm T gm
  have hLN : P_prep.le ∈ gm.M₀ := prep_le_mem_M₀_of_gm T gm
  have hθM := T.mem_ground
  have hθReg := T.reg_ground
  have hωθ := T.omega_lt
  have hEl := gm.M₀_elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have h0M₀ : (∅ : ZFSet.{u}) ∈ gm.M₀ :=
    elemSubmodel_empty_mem hθM hθReg hωθ hEl ⟨_, hPN⟩
  have h1M₀ : P_prep.one ∈ gm.M₀ := by
    have : P_prep.one = ∅ := rfl
    rwa [this]
  obtain ⟨τ, hτM₀, hτis, rfl⟩ :=
    (mem_genericSubmodel_iff P_prep s.generic.one_mem).mp hwN
  have hτM : τ ∈ s.ground.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτM₀)).1
  have hwM : val s.G τ ∈ s.ground.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hwH).1
  obtain ⟨ψ, hψ⟩ := exists_formula_forcesEq_check_H T gm τ hτM₀
  let D := ZFSet.sep (fun p ↦
    (∃ v ∈ heredCardLtIn s.ground.carrier T.θ, ForcesEq P_prep p τ (check P_prep.one v)) ∨
    ∀ q ∈ P_prep.P, P_prep.Le q p →
      ∀ v ∈ heredCardLtIn s.ground.carrier T.θ, ¬ ForcesEq P_prep q τ (check P_prep.one v))
    P_prep.P
  have hDm : D ∈ s.ground.carrier := by
    have _ := P_prep.P_mem; have _ := hτM
    have _ : heredCardLtIn s.ground.carrier T.θ ∈ s.ground.carrier := heredCardLtIn_mem hθM
    have hf := definable3_forcesEq P_prep
    have hck := definable2_check (M := s.ground.carrier) P_prep.one_mem
    have hle := CapturePatterns.le_def P_prep
    have hd : Definable1 s.ground.carrier fun p ↦
        (∃ v ∈ heredCardLtIn s.ground.carrier T.θ,
          ∃ cv ∈ s.ground.carrier, cv = check P_prep.one v ∧ ForcesEq P_prep p τ cv) ∨
        ∀ q ∈ P_prep.P, P_prep.Le q p → ∀ v ∈ heredCardLtIn s.ground.carrier T.θ,
          ∀ cv ∈ s.ground.carrier, cv = check P_prep.one v → ¬ ForcesEq P_prep q τ cv := by
      zfdef [hf, hck, hle]
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ by
      refine or_congr (exists_congr fun v ↦ and_congr_right fun hv ↦ ?_)
        (forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
          forall₂_congr fun v hv ↦ ?_)
      · have hvm : v ∈ s.ground.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hv).1
        exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨_, check_mem P_prep.one_mem hvm, rfl, h⟩⟩
      · have hvm : v ∈ s.ground.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hv).1
        exact ⟨fun h ↦ h _ (check_mem P_prep.one_mem hvm) rfl, fun h _ _ hc ↦ hc ▸ h⟩)
      P_prep.P_mem
  have hDD : P_prep.IsDense D := fun p hp ↦ by
    by_cases h : ∃ q ∈ P_prep.P, P_prep.Le q p ∧
        ∃ v ∈ heredCardLtIn s.ground.carrier T.θ, ForcesEq P_prep q τ (check P_prep.one v)
    · obtain ⟨q, hq, hqp, hv⟩ := h
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hv⟩, hqp⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun q hq hqp v hv hf ↦ h ⟨q, hq, hqp, v, hv, hf⟩⟩,
        P_prep.le_refl p hp⟩
  have hDM₀ : D ∈ gm.M₀ := by
    have hD_H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDm (hEl.1 hPN) ZFSet.sep_subset
    have hψ_f : HThetaFormula s.ground.carrier T.θ fun ρ ↦
        Realize { z | z ∈ heredCardLtIn s.ground.carrier T.θ } ψ
          (envCons (ρ 0) (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3)
            (envCons (ρ 4) (fun _ ↦ ρ 5)))))) :=
      ⟨⟨ψ.reindex fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 5,
        fun ρ _ ↦ by
          rw [realize_reindex]
          refine iff_of_eq (congrArg (Realize _ ψ) (funext fun i ↦ ?_))
          rcases i with _ | _ | _ | _ | _ | j <;> rfl⟩⟩
    have hψ1 : HThetaFormula s.ground.carrier T.θ fun ρ ↦
        ∃ v ∈ heredCardLtIn s.ground.carrier T.θ,
          Realize { z | z ∈ heredCardLtIn s.ground.carrier T.θ } ψ
            (envCons (ρ 0) (envCons v (envCons (ρ 1) (envCons (ρ 2)
              (envCons (ρ 3) (fun _ ↦ ρ 4)))))) :=
      HThetaFormula.ex (hψ_f.reindex fun
        | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 5)
    have hψ2 : HThetaFormula s.ground.carrier T.θ fun ρ ↦
        ∀ q ∈ ρ 1, ZFSet.pair q (ρ 0) ∈ ρ 2 →
          ∀ v ∈ heredCardLtIn s.ground.carrier T.θ,
            ¬ Realize { z | z ∈ heredCardLtIn s.ground.carrier T.θ } ψ
              (envCons q (envCons v (envCons (ρ 1) (envCons (ρ 2)
                (envCons (ρ 3) (fun _ ↦ ρ 4)))))) :=
      HThetaFormula.ball hθM hθReg.1 1
        ((HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
            (HThetaTerm.var 3)).imp
          (HThetaFormula.all ((hψ_f.reindex fun
            | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6).not)))
    have hfm := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        ((hψ1.reindex fun | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 5).or
         (hψ2.reindex fun | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 5))))
    obtain ⟨D', hD'M₀, hD'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [P_prep.P, P_prep.le, P_prep.one, τ])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl <;> assumption)
      ⟨P_prep.P, hPN⟩
      ⟨D, hD_H, fun p hp ↦ by
        change p ∈ D ↔ p ∈ P_prep.P ∧
          ((∃ v ∈ heredCardLtIn s.ground.carrier T.θ,
              Realize { z | z ∈ heredCardLtIn s.ground.carrier T.θ } ψ
                (envCons p (envCons v (envCons P_prep.P
                  (envCons P_prep.le (envCons P_prep.one (fun _ ↦ τ))))))) ∨
           ∀ q ∈ P_prep.P, ZFSet.pair q p ∈ P_prep.le →
             ∀ v ∈ heredCardLtIn s.ground.carrier T.θ,
               ¬ Realize { z | z ∈ heredCardLtIn s.ground.carrier T.θ } ψ
                 (envCons q (envCons v (envCons P_prep.P
                   (envCons P_prep.le (envCons P_prep.one (fun _ ↦ τ)))))))
        rw [ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ or_congr
          (exists_congr fun v ↦ and_congr_right fun hv ↦ (hψ p v hp hv).symm)
          (forall₂_congr fun q hq ↦ imp_congr_right fun _ ↦
            forall₂_congr fun v hv ↦ not_congr (hψ q v (hH _ (hEl.1 hPN) hq) hv).symm)⟩
    have hEq : D' = D := ZFSet.ext fun p ↦ by
      by_cases hp : p ∈ heredCardLtIn s.ground.carrier T.θ
      · have h := hD'R p hp
        change p ∈ D' ↔ p ∈ P_prep.P ∧
          ((∃ v ∈ heredCardLtIn s.ground.carrier T.θ,
              Realize { z | z ∈ heredCardLtIn s.ground.carrier T.θ } ψ
                (envCons p (envCons v (envCons P_prep.P
                  (envCons P_prep.le (envCons P_prep.one (fun _ ↦ τ))))))) ∨
           ∀ q ∈ P_prep.P, ZFSet.pair q p ∈ P_prep.le →
             ∀ v ∈ heredCardLtIn s.ground.carrier T.θ,
               ¬ Realize { z | z ∈ heredCardLtIn s.ground.carrier T.θ } ψ
                 (envCons q (envCons v (envCons P_prep.P
                   (envCons P_prep.le (envCons P_prep.one (fun _ ↦ τ))))))) at h
        rw [h, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ or_congr
          (exists_congr fun v ↦ and_congr_right fun hv ↦ hψ p v hp hv)
          (forall₂_congr fun q hq ↦ imp_congr_right fun _ ↦
            forall₂_congr fun v hv ↦ not_congr (hψ q v (hH _ (hEl.1 hPN) hq) hv))
      · exact ⟨fun h ↦ (hp (hH _ (hEl.1 hD'M₀) h)).elim,
          fun h ↦ (hp (hH _ hD_H h)).elim⟩
    exact hEq ▸ hD'M₀
  obtain ⟨p, hpG, hpD, hpM₀⟩ := gm.generic_meets_M₀_dense hDM₀ hDD
  have hpP : p ∈ P_prep.P := (ZFSet.mem_sep.mp hpD).1
  have htr : ∃ q ∈ s.G, ForcesEq P_prep q τ (check P_prep.one (val s.G τ)) := by
    have h := (truth_eq s.generic hτM (check_mem P_prep.one_mem hwM)
      hτis (isName_check P_prep.one_mem_P (val s.G τ))).mp
    rw [val_check s.generic.one_mem] at h; exact h rfl
  obtain ⟨q, hqG, hqF⟩ := htr
  have hsome : ∃ v ∈ heredCardLtIn s.ground.carrier T.θ,
      ForcesEq P_prep p τ (check P_prep.one v) := by
    rcases (ZFSet.mem_sep.mp hpD).2 with hex | hno
    · exact hex
    · exfalso
      obtain ⟨r, hrG, hrp, hrq⟩ := s.generic.directed hpG hqG
      exact hno r (s.generic.subset hrG) hrp (val s.G τ) hwH (ForcesEq.mono hqF hrq)
  have hv_ex : ∃ v ∈ gm.M₀, ForcesEq P_prep p τ (check P_prep.one v) := by
    have hψ_f : HThetaFormula s.ground.carrier T.θ fun ρ ↦
        Realize { z | z ∈ heredCardLtIn s.ground.carrier T.θ } ψ
          (envCons (ρ 1) (envCons (ρ 0) (envCons (ρ 2) (envCons (ρ 3)
            (envCons (ρ 4) (fun _ ↦ ρ 5)))))) :=
      ⟨⟨ψ.reindex fun | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 5,
        fun ρ _ ↦ by
          rw [realize_reindex]
          refine iff_of_eq (congrArg (Realize _ ψ) (funext fun i ↦ ?_))
          rcases i with _ | _ | _ | _ | _ | j <;> rfl⟩⟩
    obtain ⟨v₀, hv₀H, hv₀F⟩ := hsome
    obtain ⟨v, hvM₀, hvR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hψ_f
      (l := [p, P_prep.P, P_prep.le, P_prep.one, τ])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      ⟨∅, h0M₀⟩
      ⟨v₀, hv₀H, (hψ p v₀ (hEl.1 hpM₀) hv₀H).mpr hv₀F⟩
    exact ⟨v, hvM₀, (hψ p v (hEl.1 hpM₀) (hEl.1 hvM₀)).mp hvR⟩
  obtain ⟨v, hvM₀, hvF⟩ := hv_ex
  have hveq : val s.G τ = v := by
    have hvm : v ∈ s.ground.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hvM₀)).1
    have h := (truth_eq s.generic hτM (check_mem P_prep.one_mem hvm)
      hτis (isName_check P_prep.one_mem_P v)).mpr ⟨p, hpG, hvF⟩
    rwa [val_check s.generic.one_mem] at h
  exact hveq ▸ hvM₀

/-- Every ordinal `j ∈ δ ∩ gm.middleSubmodel` (for `δ ⊆ s.base.κ`) already
belongs to `gm.M₀`. -/
theorem ord_mem_M₀_of_mem_middleSubmodel (T : WideThetaChoice s c)
    (gm : GoodCutModel s T.θ)
    {j : ZFSet.{u}} (hj_ord : j.IsOrdinal) (hj_sub : j ⊆ s.base.κ)
    (hjN : j ∈ gm.middleSubmodel) :
    j ∈ gm.M₀ := by
  have hjM : j ∈ s.middle.carrier := by
    by_cases he : j = s.base.κ
    · exact he ▸ s.base.sys.coords
    · rcases ZFSet.IsOrdinal.mem_trichotomous hj_ord s.base.ord with hlt | heq | hgt
      · exact TransitiveModel.trans s.base.sys.coords hlt
      · exact (he heq).elim
      · exact (ZFSet.mem_irrefl _ (hj_sub hgt)).elim
  have hjG : j ∈ s.ground.carrier :=
    (isOrdinal_mem_genericExtension_iff s.generic hj_ord).mp hjM
  have hκ_H : s.base.κ ∈ heredCardLtIn s.middle.carrier T.θ :=
    (mem_heredCardLtIn T.mem_middle T.reg_middle.1).mpr
      ⟨s.base.sys.coords, s.base.κ, s.length.symm ▸ T.aleph2_lt,
        hasInjectionIn_of_subset (tc_mem s.base.sys.coords)
          (tc_subset_of_isTransitive (fun _ h ↦ h) s.base.ord.isTransitive)⟩
  have hj_H_mid : j ∈ heredCardLtIn s.middle.carrier T.θ :=
    subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1 hjM hκ_H hj_sub
  exact genericSubmodel_inter_HTheta_ground T gm
    (mem_heredCardLtIn_ground_of_middle T hjG hj_H_mid) hjN

/-! ### 3. Deliverable 1: `hgm_of_middle_stage_limit` -/

/-- Self-contained middle-stage `GoodCutModel` provider combining
`exists_goodCutModel_containing_middle`, `threadsFilter_isElemGeneric_auto`,
and `WideThetaChoice.mk_modelParams` using the `ModelParams` typing where
`kinds_mem`, `books_mem`, and `params_mem` live in `gm.middleSubmodel`
(eliminating the unprovable `S.kinds ∈ s.ground` requirement of
`WidePackConcreteCfOmega.build_recChainInvariant_concrete`).

Matches the exact `hgm_of` signature of `IndExtState.limit_cf_omega_done`. -/
theorem hgm_of_middle_stage_limit (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ)
    (hMset : ∃ Mset ∈ s.middle.carrier, Mset ⊆ heredCardLtIn s.middle.carrier T.θ ∧
      IsCountableIn s.middle.carrier Mset ∧
      S.kinds ∈ Mset ∧ params ∈ Mset ∧ (∀ n, S.books n ∈ Mset) ∧
      (∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
        (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset) ∧
      (∀ n k, (S.emb n k).fn ∈ Mset)) :
    ∀ (extra : ZFSet.{u}), extra ∈ s.middle.carrier →
      extra ⊆ heredCardLtIn s.middle.carrier T.θ → IsCountableIn s.middle.carrier extra →
      ∃ gm : GoodCutModel s T.θ, ModelParams S params gm ∧
        (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        extra ⊆ gm.middleSubmodel := by
  intro extra hexM hexH hexC
  have hδM : δ ∈ s.middle.carrier := by
    by_cases hsub : δ = s.base.κ
    · exact hsub ▸ s.base.sys.coords
    · rcases ZFSet.IsOrdinal.mem_trichotomous hδ_ord s.base.ord with hlt | heq | hgt
      · exact TransitiveModel.trans s.base.sys.coords hlt
      · exact (hsub heq).elim
      · exact (ZFSet.mem_irrefl _ (hδ_sub hgt)).elim
  have hδG : δ ∈ s.ground.carrier :=
    (isOrdinal_mem_genericExtension_iff s.generic hδ_ord).mp hδM
  have hδ_H_mid : δ ∈ heredCardLtIn s.middle.carrier T.θ := by
    have hκ_H : s.base.κ ∈ heredCardLtIn s.middle.carrier T.θ :=
      (mem_heredCardLtIn T.mem_middle T.reg_middle.1).mpr
        ⟨s.base.sys.coords, s.base.κ, s.length.symm ▸ T.aleph2_lt,
          hasInjectionIn_of_subset (tc_mem s.base.sys.coords)
            (tc_subset_of_isTransitive (fun _ h ↦ h) s.base.ord.isTransitive)⟩
    exact subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1 hδM hκ_H hδ_sub
  have hδ_H_g : δ ∈ heredCardLtIn s.ground.carrier T.θ :=
    mem_heredCardLtIn_ground_of_middle T hδG hδ_H_mid
  obtain ⟨Mset, hMM, hMH, hMC, hkM, hpM, hbM, hPMin, hEmbin⟩ := hMset
  obtain ⟨gm, hPN, hLN, hXN, hJN, hgpN, hex'N⟩ :=
    exists_goodCutModel_containing_middle T (groundParams := {δ})
      (singleton_mem hδG) (fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ hδ_H_g)
      (isCountableIn_singleton hδG)
      (union_mem hexM hMM)
      (fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hexH ·) (hMH ·))
      (isCountableIn_union hexM hMM hexC hMC)
  have hth := threadsFilter_isElemGeneric_auto T gm hPN hLN
  have mp := T.mk_modelParams S gm hPN hLN
    (hgpN (ZFSet.mem_singleton.mpr rfl))
    (hex'N (ZFSet.mem_union.mpr (.inr hkM)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hbM n))))
    (hex'N (ZFSet.mem_union.mpr (.inr hpM)))
    hXN hJN
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).1)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).2.1)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).2.2.1)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).2.2.2)))
    hth
  exact ⟨gm, mp, fun n k ↦ hex'N (ZFSet.mem_union.mpr (.inr (hEmbin n k))),
    fun z hz ↦ hex'N (ZFSet.mem_union.mpr (.inl hz))⟩

/-- Extended variant of `hgm_of_middle_stage_limit` also returning
`hemb_appN` for all arities `n, k : ℕ`. -/
theorem hgm_of_middle_stage_limit_ext (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ)
    (hMset : ∃ Mset ∈ s.middle.carrier, Mset ⊆ heredCardLtIn s.middle.carrier T.θ ∧
      IsCountableIn s.middle.carrier Mset ∧
      S.kinds ∈ Mset ∧ params ∈ Mset ∧ (∀ n, S.books n ∈ Mset) ∧
      (∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
        (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset) ∧
      (∀ n k, (S.emb n k).fn ∈ Mset)) :
    ∀ (extra : ZFSet.{u}), extra ∈ s.middle.carrier →
      extra ⊆ heredCardLtIn s.middle.carrier T.θ → IsCountableIn s.middle.carrier extra →
      ∃ gm : GoodCutModel s T.θ, ModelParams S params gm ∧
        (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        (∀ n k, ∀ p ∈ (S.iters n).poset.P, p ∈ gm.middleSubmodel →
          apply (S.emb n k).fn p ∈ gm.middleSubmodel) ∧
        extra ⊆ gm.middleSubmodel := by
  intro extra hexM hexH hexC
  obtain ⟨gm, mp, hEmbN, hsub⟩ :=
    hgm_of_middle_stage_limit T S params hδ_ord hδ_sub hMset extra hexM hexH hexC
  exact ⟨gm, mp, hEmbN, fun n k _ hp hpN ↦ hemb_appN_of_emb_mem mp (hEmbN n k) hp hpN, hsub⟩

/-! ### 4. Prefix `ModelParams` transfer -/

/-- Build `ModelParams Sj params' gm` for a coherent prefix `j ∈ δ ∩ gm.middleSubmodel`
from `ModelParams S params gm`, discharging `iterP_mem` and `iterLe_mem` via
`pair_stage_poset_eq_of_res` and `H(θ)` reflection whenever `j ∈ gm.M₀`. -/
theorem modelParams_of_restrict_stage {S : RemapStageData s c P_tag δ}
    {params θ j params' : ZFSet.{u}} {gm : GoodCutModel s θ}
    (mp : ModelParams S params gm)
    (hj : j ∈ δ) (hjM₀ : j ∈ gm.M₀) (hjN : j ∈ gm.middleSubmodel)
    (Sj : RemapStageData s c P_tag j)
    (hres : ∀ n, restrict (S.books n) j = restrict (Sj.books n) j)
    (hkinds_j : Sj.kinds ∈ gm.middleSubmodel)
    (hbooks_j : ∀ n, Sj.books n ∈ gm.middleSubmodel)
    (hparams_j : params' ∈ gm.middleSubmodel) :
    ModelParams Sj params' gm := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hP_mem : ∀ n, (Sj.iters n).poset.P ∈ gm.middleSubmodel := fun n ↦ by
    have hpeq := pair_stage_poset_eq_of_res (S.iters n) (Sj.iters n) hj (hres n)
    have hPm : (Sj.iters n).poset.P ∈ s.middle.carrier := (Sj.iters n).poset.P_mem
    have hPsub : (Sj.iters n).poset.P ⊆ (S.iters n).poset.P := fun p hp ↦ by
      have hp' : p ∈ ((S.iters n).stage j hj).poset.P := hpeq.symm ▸ hp
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp'
      exact ZFSet.pair_mem_prod.mpr
        ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono ((S.iters n).ord.isTransitive j hj))⟩
    have hPH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hPm (hEl.1 (mp.iterP_mem n)) hPsub
    have hfm := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        (HThetaFormula.ex (HThetaFormula.ex
          ((HThetaFormula.eq (HThetaTerm.var 2)
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))).and
           (HThetaFormula.all
             ((HThetaFormula.ex (HThetaFormula.mem
                 (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                 (HThetaTerm.var 2))).imp
              (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 6)))))))))
    have hiff_b : ∀ p ∈ heredCardLtIn s.middle.carrier θ,
        p ∈ (Sj.iters n).poset.P ↔ p ∈ (S.iters n).poset.P ∧
          ∃ a ∈ heredCardLtIn s.middle.carrier θ, ∃ u ∈ heredCardLtIn s.middle.carrier θ,
            p = ZFSet.pair a u ∧
            ∀ l ∈ heredCardLtIn s.middle.carrier θ,
              (∃ y ∈ heredCardLtIn s.middle.carrier θ, ZFSet.pair l y ∈ u) → l ∈ j := fun p _ ↦ by
      constructor
      · intro hp
        have hp' : p ∈ ((S.iters n).stage j hj).poset.P := hpeq.symm ▸ hp
        obtain ⟨a, ha, u, hu, hpe⟩ := ZFSet.mem_prod.mp hp'
        have hpH : p ∈ heredCardLtIn s.middle.carrier θ := hH _ (hEl.1 (mp.iterP_mem n)) (hPsub hp)
        have hprH : ZFSet.pair a u ∈ heredCardLtIn s.middle.carrier θ := hpe ▸ hpH
        refine ⟨hPsub hp, a,
          hH _ (hH _ hprH (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
          u, hH _ (hH _ hprH (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)),
          hpe, fun l _ ⟨y, _, hly⟩ ↦ (mem_pool.mp hu).bound (mem_dom.mpr ⟨y, hly⟩)⟩
      · rintro ⟨hpS, a, _, u, huH, hpe, hbd⟩
        rw [← hpeq]
        obtain ⟨a', ha', u', hu', hpe'⟩ := ZFSet.mem_prod.mp hpS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hpe')
        refine hpe ▸ ZFSet.pair_mem_prod.mpr ⟨ha', mem_pool.mpr
          ⟨(mem_pool.mp hu').mem, (mem_pool.mp hu').sub, (mem_pool.mp hu').fn,
           fun l hl ↦ ?_, (mem_pool.mp hu').pattern⟩⟩
        obtain ⟨y, hy⟩ := mem_dom.mp hl
        have hlH := hH _ (hH _ (hH _ huH hy) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
        have hyH := hH _ (hH _ (hH _ huH hy) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        exact hbd l hlH ⟨y, hyH, hy⟩
    obtain ⟨P', hP'N, hP'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [(S.iters n).poset.P, j])
      (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
          · exact mp.iterP_mem n
          · exact (List.mem_singleton.mp hz) ▸ hjN)
      ⟨(S.iters n).poset.P, mp.iterP_mem n⟩
      ⟨(Sj.iters n).poset.P, hPH, fun p hp ↦ by
        dsimp only [envCons, envOfList]; exact hiff_b p hp⟩
    have hEq : P' = (Sj.iters n).poset.P := ZFSet.ext fun p ↦ by
      by_cases hp : p ∈ heredCardLtIn s.middle.carrier θ
      · have h := hP'R p hp; dsimp only [envCons, envOfList] at h
        exact h.trans (hiff_b p hp).symm
      · exact ⟨fun h ↦ (hp (hH _ (hEl.1 hP'N) h)).elim,
          fun h ↦ (hp (hH _ hPH h)).elim⟩
    exact hEq ▸ hP'N
  have hLe_mem : ∀ n, (Sj.iters n).poset.le ∈ gm.middleSubmodel := fun n ↦ by
    have hpeq := pair_stage_poset_eq_of_res (S.iters n) (Sj.iters n) hj (hres n)
    have hLe_eq : (Sj.iters n).poset.le =
        ZFSet.sep (fun z ↦ ∃ a ∈ (Sj.iters n).poset.P, ∃ b ∈ (Sj.iters n).poset.P,
          z = ZFSet.pair a b) (S.iters n).poset.le := by
      refine ZFSet.ext fun z ↦ ?_; rw [ZFSet.mem_sep]; constructor
      · intro hz
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((Sj.iters n).poset.le_subset hz)
        have hleS : (S.iters n).poset.Le a b :=
          (pair_stage_le_iff (S.iters n) hj (hpeq.symm ▸ ha) (hpeq.symm ▸ hb)).mp
            ((show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
              ∀ {u v}, P₁.Le u v → P₂.Le u v from
                by rintro _ _ rfl _ _ h; exact h) hpeq.symm hz)
        exact ⟨hleS, a, ha, b, hb, rfl⟩
      · rintro ⟨hz, a, ha, b, hb, rfl⟩
        exact (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
          ∀ {u v}, P₁.Le u v → P₂.Le u v from
            by rintro _ _ rfl _ _ h; exact h) hpeq
          ((pair_stage_le_iff (S.iters n) hj (hpeq.symm ▸ ha) (hpeq.symm ▸ hb)).mpr hz)
    rw [hLe_eq]
    have hfm := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
          (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 5)).and
            (HThetaFormula.eq (HThetaTerm.var 2)
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))))))))
    have hL_H : (Sj.iters n).poset.le ∈ heredCardLtIn s.middle.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (Sj.iters n).poset.le_mem
        (hEl.1 (mp.iterLe_mem n)) fun z hz ↦ by
          have hz' := hLe_eq ▸ hz; exact (ZFSet.mem_sep.mp hz').1
    obtain ⟨L', hL'N, hL'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [(S.iters n).poset.le, (Sj.iters n).poset.P])
      (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
          · exact mp.iterLe_mem n
          · exact (List.mem_singleton.mp hz) ▸ hP_mem n)
      ⟨(S.iters n).poset.le, mp.iterLe_mem n⟩
      ⟨ZFSet.sep (fun z ↦ ∃ a ∈ (Sj.iters n).poset.P, ∃ b ∈ (Sj.iters n).poset.P,
          z = ZFSet.pair a b) (S.iters n).poset.le,
        hLe_eq ▸ hL_H, fun z _ ↦ by
          dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
          exact and_congr_right fun _ ↦
            ⟨fun ⟨a, ha, b, hb, he⟩ ↦
              ⟨a, hH _ (hEl.1 (hP_mem n)) ha, ha, b, hH _ (hEl.1 (hP_mem n)) hb, hb, he⟩,
             fun ⟨a, _, ha, b, _, hb, he⟩ ↦ ⟨a, ha, b, hb, he⟩⟩⟩
    have hEq : L' = ZFSet.sep (fun z ↦ ∃ a ∈ (Sj.iters n).poset.P,
        ∃ b ∈ (Sj.iters n).poset.P, z = ZFSet.pair a b) (S.iters n).poset.le :=
      ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ heredCardLtIn s.middle.carrier θ
        · have h := hL'R z hz; dsimp only [envCons, envOfList] at h
          rw [h, ZFSet.mem_sep]
          exact and_congr_right fun _ ↦
            ⟨fun ⟨a, _, ha, b, _, hb, he⟩ ↦ ⟨a, ha, b, hb, he⟩,
             fun ⟨a, ha, b, hb, he⟩ ↦
              ⟨a, hH _ (hEl.1 (hP_mem n)) ha, ha, b, hH _ (hEl.1 (hP_mem n)) hb, hb, he⟩⟩
        · exact ⟨fun h ↦ (hz (hH _ (hEl.1 hL'N) h)).elim,
            fun h ↦ (hz (hH _ (hLe_eq ▸ hL_H) h)).elim⟩
    exact hEq ▸ hL'N
  exact ⟨mp.elem, mp.theta_reg_M, mp.aleph1_lt_theta, hjM₀,
    hkinds_j, hbooks_j, hparams_j, mp.X_mem, mp.forest_mem, mp.pow_X_H,
    hP_mem, hLe_mem, mp.baseP_mem, mp.baseLe_mem, mp.threads_gen⟩

/-! ### 5. Unconditional `V₀ = ∅` discharges for both limit steps -/

/-- Unconditional discharge of `hstage_V0` at `cf(δ) = ω` with `V₀ = ∅`,
using `indGenAt_of_towerRO` and `elemExtAt_of_towerRO_hasPosExt`. -/
theorem hstage_V0_empty_cf_omega (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (stm : ∀ m, IndExtState s c P_tag (seq m) T.θ)
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hmp_prev : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ m, ModelParams (stm m).stage (stm m).params gm ∧
        (∀ a b, ((stm m).stage.emb a b).fn ∈ gm.middleSubmodel)) :
    ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
        ∃ V₀ ∈ s.middle.carrier, V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
          (∀ m, IndGenAt (stm m).stage gm
            ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
            (isGeneric_congr_poset
              (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
              ((S.iters 0).projFilter_generic _
                ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀) ∧
          (∀ m, ElemExtAt (stm m).stage gm
            ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
            (isGeneric_congr_poset
              (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
              ((S.iters 0).projFilter_generic _
                ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀) := by
  intro gm mp G₀ hG₀
  refine ⟨∅, empty_mem s.middle.carrier, ZFSet.empty_subset c.X, isCountableIn_empty,
    fun m ↦ ?_, fun m ↦ ?_⟩
  · obtain ⟨mp_m, hEmb_m⟩ := hmp_prev gm mp m
    exact indGenAt_of_towerRO mp_m (stm m).towerRO (T.pow_P0_H (stm m).stage)
      (hEmb_m 0) (fun j _ hp hpN ↦ hemb_appN_of_emb_mem mp_m (hEmb_m 0 j) hp hpN) _ ∅
  · obtain ⟨mp_m, hEmb_m⟩ := hmp_prev gm mp m
    exact elemExtAt_of_towerRO_hasPosExt mp_m (stm m).towerRO (T.pow_P0_H (stm m).stage)
      hEmb_m (fun a b _ hp hpN ↦ hemb_appN_of_emb_mem mp_m (hEmb_m a b) hp hpN)
      _ ((stm m).hasPosExt _ _) ((stm m).sections _ _)
      (empty_mem s.middle.carrier) (ZFSet.empty_subset c.X) isCountableIn_empty

/-- Unconditional discharge of `hshared` in `IndExtState.limit_uncountable_cof_full`
with `V₀ = ∅`, using `indGenAt_of_towerRO` and `elemExtAt_of_towerRO_hasPosExt`. -/
theorem hshared_empty_uncountable (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (stj : ∀ j, ∀ _hj : j ∈ δ, IndExtState s c P_tag j T.θ)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((stj j hj).stage.books m) j)
    (hmp_prev : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
        ModelParams (stj j hj).stage (stj j hj).params gm ∧
        (∀ a b, ((stj j hj).stage.emb a b).fn ∈ gm.middleSubmodel)) :
    ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
        ∃ V₀ ∈ s.middle.carrier, V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
          (∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
            IndGenAt (stj j hj).stage gm
              ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀)
              (isGeneric_congr_poset
                (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0))
                ((S.iters 0).projFilter_generic _
                  ((S.iters 0).ord.isTransitive j hj) hG₀)) V₀) ∧
          (∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
            ElemExtAt (stj j hj).stage gm
              ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀)
              (isGeneric_congr_poset
                (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0))
                ((S.iters 0).projFilter_generic _
                  ((S.iters 0).ord.isTransitive j hj) hG₀)) V₀) := by
  intro gm mp G₀ hG₀
  refine ⟨∅, empty_mem s.middle.carrier, ZFSet.empty_subset c.X, isCountableIn_empty,
    fun j hj hjN ↦ ?_, fun j hj hjN ↦ ?_⟩
  · obtain ⟨mp_j, hEmb_j⟩ := hmp_prev gm mp j hj hjN
    exact indGenAt_of_towerRO mp_j (stj j hj).towerRO (T.pow_P0_H (stj j hj).stage)
      (hEmb_j 0) (fun k _ hp hpN ↦ hemb_appN_of_emb_mem mp_j (hEmb_j 0 k) hp hpN) _ ∅
  · obtain ⟨mp_j, hEmb_j⟩ := hmp_prev gm mp j hj hjN
    exact elemExtAt_of_towerRO_hasPosExt mp_j (stj j hj).towerRO (T.pow_P0_H (stj j hj).stage)
      hEmb_j (fun a b _ hp hpN ↦ hemb_appN_of_emb_mem mp_j (hEmb_j a b) hp hpN)
      _ ((stj j hj).hasPosExt _ _) ((stj j hj).sections _ _)
      (empty_mem s.middle.carrier) (ZFSet.empty_subset c.X) isCountableIn_empty

end TopologyByExample.Forcing.CaptureWideModels
