/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanWin

/-!
# Case 1 Laver-fan (`L`) successor step on `IndExtState`

Completes the first half of `IndExtState.step_fan` on top of `IndExtFanWin.lean` by proving:
1. Shared helpers (`empty_mem_N'`, `delta_mem_N'`, `finSeqs_omega_sub_N'`, `check_mem_N'`,
   `def_normElem_eq'`, `normElem_mem'`, `elem_evalLaverNice_mem_of_forced`,
   `evalLaverNice_eq_of_extends`, `matchesBase_zero_fan`).
2. `coupleFanFilter_extendsElem` (preservation of `ExtendsElem` across `S'.emb n k`).
3. `G₀'_elem_eq_couple_fan` (identifying `G₀' ∩ N` with `coupleFanFilter`).
4. `indGenAt_fan_step` (preservation of `IndGenAt` with `V₀' = V₀`).
5. `elemUnique_of_towerRO` (unconditional uniqueness of `N`-generic filters matching `x`
   and extending `G₀ ∩ N`, via `readMatches_both_of_tower` and `avoids_nonpos_of_elem_ccc`).

`IndExtFanExt.lean` builds `elemExtAt_fan_step`, `hasIndExt_fan_step`, and
`IndExtState.step_fan` directly on top of this module.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep CaptureRank TagPartition
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta elem_sep_mem_of_HTheta_def normElemFn)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Shared helpers -/

/-- `∅ ∈ N` for any `ModelParams`. -/
theorem empty_mem_N' {S : RemapStageData s c P_tag δ} {params : ZFSet.{u}}
    {gm : GoodCutModel s θ} (mp : ModelParams S params gm) :
    (∅ : ZFSet.{u}) ∈ gm.middleSubmodel :=
  elemSubmodel_empty_mem (s.ground_sub gm.theta_mem) mp.theta_reg_M
    (omega_mem_of_aleph1_mem mp.theta_reg_M mp.aleph1_lt_theta) mp.elem.2.2
    ⟨(S.iters 0).poset.P, mp.iterP_mem 0⟩

/-- `δ ∈ N` for any `ModelParams`. -/
theorem delta_mem_N' {S : RemapStageData s c P_tag δ} {params : ZFSet.{u}}
    {gm : GoodCutModel s θ} (mp : ModelParams S params gm) :
    δ ∈ gm.middleSubmodel :=
  gm.M₀_subset_middleSubmodel (by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact mp.aleph1_lt_theta) mp.delta_mem

/-- `finSeqs ZFSet.omega ⊆ N` whenever `N ≺ H(θ)^{s.middle}` with `ω ∈ θ`. -/
theorem finSeqs_omega_sub_N' {S : RemapStageData s c P_tag δ} {params : ZFSet.{u}}
    {gm : GoodCutModel s θ} (mp : ModelParams S params gm) :
    finSeqs ZFSet.omega.{u} ⊆ gm.middleSubmodel := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have h0N := empty_mem_N' mp
  have hωsub := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have haux : ∀ k : ℕ, ∀ t, ZFSet.IsFunc (zfNat k) ZFSet.omega.{u} t → t ∈ gm.middleSubmodel := by
    intro k; induction k with
    | zero =>
      intro t ht
      have hte : t = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      exact hte ▸ h0N
    | succ k ih =>
      intro t ht
      have hsub := ih (restrict t (zfNat k)) ⟨fun z hz ↦ by
          obtain ⟨hzt, l, hl, y, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (ht.1 hzt)).2⟩,
        fun i hi ↦ by
          obtain ⟨y, hy, hu⟩ := ht.2 i (ZFSet.mem_insert_of_mem _ hi)
          exact ⟨y, pair_mem_restrict.mpr ⟨hy, hi⟩,
            fun y' hy' ↦ hu y' (mem_restrict.mp hy').1⟩⟩
      have hnm : zfNat.{u} k ∈ zfNat (k + 1) := ZFSet.mem_insert (zfNat k) (zfNat k)
      obtain ⟨y, hy, huniq⟩ := ht.2 (zfNat k) hnm
      have hpairN := elemSubmodel_pair_mem hθM hθReg hωθ hEl (hωsub (zfNat_mem_omega k))
        (hωsub (ZFSet.pair_mem_prod.mp (ht.1 hy)).2)
      have heq : t = insert (ZFSet.pair (zfNat k) y) (restrict t (zfNat k)) :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ by
          obtain ⟨i, hi, w, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
          rcases ZFSet.mem_insert_iff.mp hi with rfl | hlt
          · rw [huniq w hz]; exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hlt⟩),
        fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hy) (fun hr ↦ (mem_restrict.mp hr).1)⟩
      rw [heq]; exact elemSubmodel_insert_mem_h hθM hθReg hωθ hEl hpairN hsub
  intro t ht
  obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  exact haux k t htf

/-- `check ∅ t ∈ N` for every `t ∈ finSeqs ω`. -/
theorem check_mem_N' {S : RemapStageData s c P_tag δ} {params : ZFSet.{u}}
    {gm : GoodCutModel s θ} (mp : ModelParams S params gm) {t : ZFSet.{u}}
    (ht : t ∈ finSeqs ZFSet.omega.{u}) : check ∅ t ∈ gm.middleSubmodel := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have h0N := empty_mem_N' mp
  have htN := finSeqs_omega_sub_N' mp ht
  have hcH := check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h0N) (hEl.1 htN)
  have hfc : HThetaFormula s.middle.carrier θ (fun ρ ↦ ρ 0 = check (ρ 1) (ρ 2)) :=
    HThetaFormula.eq (HThetaTerm.var 0)
      (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2))
  obtain ⟨ch, hchN, hche⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfc
    (l := [∅, t]) (by simp [h0N, htN]) ⟨∅, h0N⟩ ⟨check ∅ t, hcH, rfl⟩
  exact hche ▸ hchN

/-- Helper: `Definable2` for `ne = normElem one r`. -/
theorem def_normElem_eq' {W : Set ZFSet.{u}} [TransitiveModel W] {one : ZFSet.{u}}
    (hone : one ∈ W) : Definable2 W fun ne r ↦ ne = normElem one r := by
  have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have hsing : Definable2 W fun x p ↦ ∀ z ∈ W, z ∈ x ↔ z = p := by zfdef
  have hd : Definable2 W fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ W, z ∈ x ↔ z = p) := by zfdef [hsing]
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ W, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} :=
      ⟨fun h ↦ ZFSet.ext fun z ↦ by
          by_cases hz : z ∈ W
          · rw [ZFSet.mem_singleton]; exact h z hz
          · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
              fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩,
       fun he z _ ↦ by rw [he, ZFSet.mem_singleton]⟩
    change (_ ∨ _) ↔ ρ 0 = normElem one (ρ 1)
    unfold normElem; by_cases h1 : ρ 1 = one <;> simp [h1, hs_iff]

/-- Helper: `normElem one r ∈ W` for `r ∈ W`. -/
theorem normElem_mem' {W : Set ZFSet.{u}} [TransitiveModel W] {one r : ZFSet.{u}}
    (hr : r ∈ W) : normElem one r ∈ W := by
  unfold normElem; split_ifs
  · exact empty_mem W
  · simpa using upair_mem hr hr

/-- Deciding set for `ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ τ` lies in `N` and is dense,
yielding a witness in `G` whenever every full generic containing some `r' ∈ G` satisfies
`t ∈ val (normFilter P G₁) τ`. -/
theorem elem_evalLaverNice_mem_of_forced {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {k : ℕ} {τ t : ZFSet.{u}} (hτN : τ ∈ gm.middleSubmodel)
    (hτB : τ ∈ laverNiceB s.middle.carrier (normPoset (S.iters k).poset).P
      (normPoset (S.iters k).poset).le)
    (ht : t ∈ finSeqs ZFSet.omega.{u})
    {G : Set ZFSet.{u}} (hG : IsElemGeneric (S.iters k).poset gm.middleSubmodel G)
    {r' : ZFSet.{u}} (hr'G : r' ∈ G)
    (hforced : ∀ G₁, ∀ _hG₁ : IsGeneric (S.iters k).poset G₁,
      r' ∈ G₁ → t ∈ val (normFilter (S.iters k).poset G₁) τ) :
    t ∈ evalLaverNice (S.iters k).poset G τ := by
  let P := (S.iters k).poset
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have hPN := mp.iterP_mem k
  have hLN := mp.iterLe_mem k
  have h1N := iter_one_mem_elem mp k
  have hcktN := check_mem_N' mp ht
  have hE_den : P.IsDense (ZFSet.sep (fun w ↦
      (∃ w₀ ∈ P.P, P.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ τ) ∨
      ∀ w₀ ∈ P.P, P.Compat w w₀ →
        ZFSet.pair (check ∅ t) (normElem P.one w₀) ∉ τ) P.P) := fun w hw ↦ by
    by_cases hc : ∃ w₀ ∈ P.P, P.Compat w w₀ ∧ ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ τ
    · obtain ⟨w₀, hw₀, ⟨z, hz, hzw, hzw₀⟩, hm⟩ := hc
      exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl ⟨w₀, hw₀, hzw₀, hm⟩⟩, hzw⟩
    · push Not at hc
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hc⟩, P.le_refl w hw⟩
  have hE_N : ZFSet.sep (fun w ↦
      (∃ w₀ ∈ P.P, P.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ τ) ∨
      ∀ w₀ ∈ P.P, P.Compat w w₀ →
        ZFSet.pair (check ∅ t) (normElem P.one w₀) ∉ τ) P.P ∈ gm.middleSubmodel := by
    have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
        (∃ w₀ ∈ ρ 1, ZFSet.pair (ρ 0) w₀ ∈ ρ 2 ∧
          ZFSet.pair (ρ 4) (normElemFn (ρ 5) w₀) ∈ ρ 3) ∨
        (∀ w₀ ∈ ρ 1, (∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z w₀ ∈ ρ 2) →
          ZFSet.pair (ρ 4) (normElemFn (ρ 5) w₀) ∉ ρ 3)) := by htheta_auto
    have h1m : P.one ∈ s.middle.carrier := TransitiveModel.trans P.P_mem P.one_mem_P
    have hdef_ne := def_normElem_eq' (W := s.middle.carrier) h1m
    have hdef_E : Definable1 s.middle.carrier (fun w ↦
        (∃ w₀ ∈ P.P, P.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ τ) ∨
        ∀ w₀ ∈ P.P, P.Compat w w₀ →
          ZFSet.pair (check ∅ t) (normElem P.one w₀) ∉ τ) := by
      have _ := P.P_mem; have _ := P.le_mem
      have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hcktN)).1
      have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτN)).1
      have hd : Definable1 s.middle.carrier (fun w ↦
          (∃ w₀ ∈ P.P, ZFSet.pair w w₀ ∈ P.le ∧
            ∃ ne ∈ s.middle.carrier, ne = normElem P.one w₀ ∧
              ZFSet.pair (check ∅ t) ne ∈ τ) ∨
          ∀ w₀ ∈ P.P, (∃ z ∈ P.P, ZFSet.pair z w ∈ P.le ∧ ZFSet.pair z w₀ ∈ P.le) →
            ∀ ne ∈ s.middle.carrier, ne = normElem P.one w₀ →
              ZFSet.pair (check ∅ t) ne ∉ τ) := by zfdef [hdef_ne]
      exact hd.of_iff fun _ _ ↦ or_congr
        (exists_congr fun w₀ ↦ and_congr_right fun hw₀ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
           fun hm ↦ ⟨_, normElem_mem' (TransitiveModel.trans P.P_mem hw₀), rfl, hm⟩⟩)
        (forall_congr' fun w₀ ↦ imp_congr_right fun hw₀ ↦ imp_congr_right fun _ ↦
          ⟨fun hall hm ↦ hall _ (normElem_mem' (TransitiveModel.trans P.P_mem hw₀)) rfl hm,
           fun hno _ _ he ↦ he ▸ hno⟩)
    exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hPN hfm hdef_E
      [P.P, P.le, τ, check ∅ t, P.one] (by simp [P, hPN, hLN, hτN, hcktN, h1N])
      fun _ _ ↦ by dsimp only [envCons_zero, envCons_succ, envOfList]; rfl
  obtain ⟨w, hwG, hwE⟩ := hG.meets_dense _ hE_N hE_den
  rcases (ZFSet.mem_sep.mp hwE).2 with ⟨w₀, hw₀P, hww₀, hm⟩ | hno
  · have hw₀H := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hPN) hw₀P
    have hwN := (hG.subset w hwG).2
    have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
        ρ 0 ∈ ρ 2 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 3 ∧
          ZFSet.pair (ρ 5) (normElemFn (ρ 6) (ρ 0)) ∈ ρ 4) := by htheta_auto
    obtain ⟨w₀', hw₀'N, hw₀'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [w, P.P, P.le, τ, check ∅ t, P.one])
      (by simp [P, hwN, hPN, hLN, hτN, hcktN, h1N]) ⟨w, hwN⟩ ⟨w₀, hw₀H, hw₀P, hww₀, hm⟩
    exact mem_evalLaverNice.mpr ⟨ht, w₀', hG.upward hwG hw₀'R.1 hw₀'N hw₀'R.2.1, hw₀'R.2.2⟩
  · exfalso
    obtain ⟨z, hzG, hzw, hzr'⟩ := hG.directed hwG hr'G
    obtain ⟨G₁, hG₁, hz1⟩ := exists_generic s.middle P (hG.subset z hzG).1
    have ht1 := hforced G₁ hG₁ (hG₁.upward hz1 (hG.subset r' hr'G).1 hzr')
    rw [← evalLaverNice_eq_val hG₁ hτB] at ht1
    obtain ⟨_, w₀, hw₀G1, hm⟩ := mem_evalLaverNice.mp ht1
    obtain ⟨z', hz', hz'z, hz'w₀⟩ := hG₁.directed hz1 hw₀G1
    exact hno w₀ (hG₁.subset hw₀G1) ⟨z', hG₁.subset hz', hz'z.trans hzw, hz'w₀⟩ hm

/-- `evalLaverNice` is preserved across `S.emb n k` whenever `hval_emb` holds. -/
private theorem evalLaverNice_eq_of_extends {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (hXN : ∀ j, X j ∈ gm.middleSubmodel)
    {n k : ℕ} {e e' : ZFSet.{u}}
    (he : e ∈ entries s.middle.carrier true) (heN : e ∈ gm.middleSubmodel)
    (he' : e' ∈ entries s.middle.carrier true) (he'N : e' ∈ gm.middleSubmodel)
    (hve : ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
      val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) e') =
      val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (apply (X n) e))
    {G_n G_nk : Set ZFSet.{u}}
    (hGn : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_n)
    (hGnk : IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_nk)
    (hExt : ExtendsElem S n k gm.middleSubmodel G_n G_nk) :
    evalLaverNice (S.iters (n + k)).poset G_nk (apply (X (n + k)) e') =
    evalLaverNice (S.iters n).poset G_n (apply (X n) e) := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hEl := mp.elem.2.2
  have hτN := elemSubmodel_apply_mem_h hθM hθReg hEl (hXN n) heN
  have hτ'N := elemSubmodel_apply_mem_h hθM hθReg hEl (hXN (n + k)) he'N
  have hτB := apply_mem_codomain (L n).indexes.1 he
  have hτ'B := apply_mem_codomain (L (n + k)).indexes.1 he'
  refine ZFSet.ext fun t ↦ ⟨fun ht ↦ ?_, fun ht ↦ ?_⟩
  · obtain ⟨htf, r', hr'G, hpr⟩ := mem_evalLaverNice.mp ht
    -- Pull `t ∈ evalLaverNice` back to `G_n` via `ExtendsElem` + deciding set in `N`.
    have hθReg := mp.theta_reg_M
    have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
    let P := (S.iters n).poset
    have hPN := mp.iterP_mem n
    have hLN := mp.iterLe_mem n
    have h1N := iter_one_mem_elem mp n
    have hcktN := check_mem_N' mp htf
    have hE_den : P.IsDense (ZFSet.sep (fun w ↦
        (∃ w₀ ∈ P.P, P.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ apply (X n) e) ∨
        ∀ w₀ ∈ P.P, P.Compat w w₀ →
          ZFSet.pair (check ∅ t) (normElem P.one w₀) ∉ apply (X n) e) P.P) := fun w hw ↦ by
      by_cases hc : ∃ w₀ ∈ P.P, P.Compat w w₀ ∧
          ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ apply (X n) e
      · obtain ⟨w₀, hw₀, ⟨z, hz, hzw, hzw₀⟩, hm⟩ := hc
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl ⟨w₀, hw₀, hzw₀, hm⟩⟩, hzw⟩
      · push Not at hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hc⟩, P.le_refl w hw⟩
    have hE_N : ZFSet.sep (fun w ↦
        (∃ w₀ ∈ P.P, P.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ apply (X n) e) ∨
        ∀ w₀ ∈ P.P, P.Compat w w₀ →
          ZFSet.pair (check ∅ t) (normElem P.one w₀) ∉ apply (X n) e) P.P ∈ gm.middleSubmodel := by
      have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
          (∃ w₀ ∈ ρ 1, ZFSet.pair (ρ 0) w₀ ∈ ρ 2 ∧
            ZFSet.pair (ρ 4) (normElemFn (ρ 5) w₀) ∈ ρ 3) ∨
          (∀ w₀ ∈ ρ 1, (∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z w₀ ∈ ρ 2) →
            ZFSet.pair (ρ 4) (normElemFn (ρ 5) w₀) ∉ ρ 3)) := by htheta_auto
      have h1m : P.one ∈ s.middle.carrier := TransitiveModel.trans P.P_mem P.one_mem_P
      have hdef_ne := def_normElem_eq' (W := s.middle.carrier) h1m
      have hdef_E : Definable1 s.middle.carrier (fun w ↦
          (∃ w₀ ∈ P.P, P.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ apply (X n) e) ∨
          ∀ w₀ ∈ P.P, P.Compat w w₀ →
            ZFSet.pair (check ∅ t) (normElem P.one w₀) ∉ apply (X n) e) := by
        have _ := P.P_mem; have _ := P.le_mem
        have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hcktN)).1
        have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτN)).1
        have hd : Definable1 s.middle.carrier (fun w ↦
            (∃ w₀ ∈ P.P, ZFSet.pair w w₀ ∈ P.le ∧
              ∃ ne ∈ s.middle.carrier, ne = normElem P.one w₀ ∧
                ZFSet.pair (check ∅ t) ne ∈ apply (X n) e) ∨
            ∀ w₀ ∈ P.P, (∃ z ∈ P.P, ZFSet.pair z w ∈ P.le ∧ ZFSet.pair z w₀ ∈ P.le) →
              ∀ ne ∈ s.middle.carrier, ne = normElem P.one w₀ →
                ZFSet.pair (check ∅ t) ne ∉ apply (X n) e) := by zfdef [hdef_ne]
        exact hd.of_iff fun _ _ ↦ or_congr
          (exists_congr fun w₀ ↦ and_congr_right fun hw₀ ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
             fun hm ↦ ⟨_, normElem_mem' (TransitiveModel.trans P.P_mem hw₀), rfl, hm⟩⟩)
          (forall_congr' fun w₀ ↦ imp_congr_right fun hw₀ ↦ imp_congr_right fun _ ↦
            ⟨fun hall hm ↦ hall _ (normElem_mem' (TransitiveModel.trans P.P_mem hw₀)) rfl hm,
             fun hno _ _ he ↦ he ▸ hno⟩)
      exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hPN hfm hdef_E
        [P.P, P.le, apply (X n) e, check ∅ t, P.one] (by simp [P, hPN, hLN, hτN, hcktN, h1N])
        fun _ _ ↦ by dsimp only [envCons_zero, envCons_succ, envOfList]; rfl
    obtain ⟨w, hwG, hwE⟩ := hGn.meets_dense _ hE_N hE_den
    rcases (ZFSet.mem_sep.mp hwE).2 with ⟨w₀, hw₀P, hww₀, hm⟩ | hno
    · have hw₀H := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hPN) hw₀P
      have hwN := (hGn.subset w hwG).2
      have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
          ρ 0 ∈ ρ 2 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 3 ∧
            ZFSet.pair (ρ 5) (normElemFn (ρ 6) (ρ 0)) ∈ ρ 4) := by htheta_auto
      obtain ⟨w₀', hw₀'N, hw₀'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
        (l := [w, P.P, P.le, apply (X n) e, check ∅ t, P.one])
        (by simp [P, hwN, hPN, hLN, hτN, hcktN, h1N]) ⟨w, hwN⟩ ⟨w₀, hw₀H, hw₀P, hww₀, hm⟩
      exact mem_evalLaverNice.mpr ⟨htf, w₀', hGn.upward hwG hw₀'R.1 hw₀'N hw₀'R.2.1, hw₀'R.2.2⟩
    · exfalso
      obtain ⟨w', hw'G, hw'le⟩ := (hExt w (hGn.subset w hwG).1 (hGn.subset w hwG).2).mp hwG
      obtain ⟨z, hzG, hzw', hzr'⟩ := hGnk.directed hw'G hr'G
      obtain ⟨G₁, hG₁, hz1⟩ := exists_generic s.middle (S.iters (n + k)).poset (hGnk.subset z hzG).1
      have ht1 : t ∈ val (normFilter (S.iters (n + k)).poset G₁) (apply (X (n + k)) e') := by
        rw [← evalLaverNice_eq_val hG₁ hτ'B]
        exact mem_evalLaverNice.mpr ⟨htf, r', hG₁.upward hz1 (hGnk.subset r' hr'G).1 hzr', hpr⟩
      rw [hve G₁ hG₁, ← evalLaverNice_eq_val ((S.emb n k).preimage_isGeneric hG₁) hτB] at ht1
      obtain ⟨_, w₀, hw₀G1, hm⟩ := mem_evalLaverNice.mp ht1
      have hG₀ := (S.emb n k).preimage_isGeneric hG₁
      have hwG0 : w ∈ (S.emb n k).preimage G₁ :=
        ⟨(hGn.subset w hwG).1, hG₁.upward hz1 hw'le.mem_right (hzw'.trans hw'le)⟩
      obtain ⟨z', hz', hz'w, hz'w₀⟩ := hG₀.directed hwG0 hw₀G1
      exact hno w₀ (hG₀.subset hw₀G1) ⟨z', hG₀.subset hz', hz'w, hz'w₀⟩ hm
  · obtain ⟨htf, r, hrG, hpr⟩ := mem_evalLaverNice.mp ht
    obtain ⟨r', hr'G, hr'le⟩ := (hExt r (hGn.subset r hrG).1 (hGn.subset r hrG).2).mp hrG
    exact elem_evalLaverNice_mem_of_forced mp hτ'N hτ'B htf hGnk hr'G fun G₁ hG₁ hr'1 ↦ by
      rw [hve G₁ hG₁, ← evalLaverNice_eq_val ((S.emb n k).preimage_isGeneric hG₁) hτB]
      exact mem_evalLaverNice.mpr ⟨htf, r,
        ⟨(hGn.subset r hrG).1, hG₁.upward hr'1 hr'le.mem_right hr'le⟩, hpr⟩

/-- `MatchesBase` holds vacuously for `n = 0` and `x = ∅`. -/
theorem matchesBase_zero_fan {S : RemapStageData s c P_tag δ}
    {N : ZFSet.{u}} {G₀ : Set ZFSet.{u}} (hG₀ : IsElemGeneric (S.iters 0).poset N G₀) :
    MatchesBase S 0 N ∅ G₀ := fun a ha _ ↦ by
  have ha1 : a = (extraZeroLift s c 0).one := by
    have hfa := c.forest.mem_power.mp ha
    have hf1 := c.forest.mem_power.mp (c.forest.power 0).one_mem_P
    exact (ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (hfa.1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩).trans
      (ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (hf1.1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩).symm
  have h1 : ZFSet.pair a ∅ = (S.iters 0).poset.one := by rw [ha1]; rfl
  exact ⟨fun _ _ hi ↦ (ZFSet.notMem_empty _ hi).elim, fun _ ↦ h1 ▸ hG₀.one_mem⟩

/-! ### 2. `coupleFanFilter_extendsElem` -/

set_option linter.longDeclaration false in
/-- `coupleFanFilter` preserves `ExtendsElem` across `S'.emb n k`. -/
theorem coupleFanFilter_extendsElem {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (X j) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (X n) (apply u δ)))
    (hXN : ∀ j, X j ∈ gm.middleSubmodel)
    {n k : ℕ} {G_n G_nk K : Set ZFSet.{u}}
    (hGn : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_n)
    (hGnk : IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_nk)
    (hExt : ExtendsElem S n k gm.middleSubmodel G_n G_nk)
    (hK_up : ∀ {T₁ e}, T₁ ∈ K → e ∈ entries s.middle.carrier true → e ∈ gm.middleSubmodel →
      T₁ ⊆ evalLaverNice (S.iters n).poset G_n (apply (X n) e) →
      evalLaverNice (S.iters n).poset G_n (apply (X n) e) ∈ K)
    (hpair_emb_N : ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb n k).fn p ∈ gm.middleSubmodel) :
    ExtendsElem S' n k gm.middleSubmodel
      (coupleFanFilter S S' X n gm.middleSubmodel G_n K)
      (coupleFanFilter S S' X (n + k) gm.middleSubmodel G_nk K) := by
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hδN := delta_mem_N' mp
  have hlt_eq : ∀ l ∈ δ, apply (S'.books (n + k)) l = apply (S.books (n + k)) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters (n + k)).fn ((S.iters (n + k)).domain hl)
    have h2 : ZFSet.pair l (apply (S.books (n + k)) l) ∈ restrict (S'.books (n + k)) δ := by
      rw [hres (n + k)]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters (n + k)).fn (mem_restrict.mp h2).1
  intro p hpP hpN
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
  obtain ⟨a', u', hpe1, hpe2, hδ_eq⟩ := hemb_fst n k a ha u hu hpP
  have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
  have hprP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
  have ⟨haN, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hpN
  have hprN := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN
    (elemSubmodel_restrict_mem_h hθM hθReg hEl huN hδN)
  have hp'_emb_P : ZFSet.pair a' u' ∈ (S'.iters (n + k)).poset.P :=
    hpe1 ▸ apply_mem_codomain (S'.emb n k).isFunc hpP
  have hp'_emb_N : ZFSet.pair a' u' ∈ N := hpe1 ▸ hpair_emb_N _ hpP hpN
  obtain ⟨ha', hu'⟩ := ZFSet.pair_mem_prod.mp hp'_emb_P
  have ⟨ha'N, hu'N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hp'_emb_N
  have heq_eval : ∀ (hδu : δ ∈ dom u),
      evalLaverNice (S.iters (n + k)).poset G_nk (apply (X (n + k)) (apply u' δ)) =
      evalLaverNice (S.iters n).poset G_n (apply (X n) (apply u δ)) := fun hδu ↦ by
    have hδu' := hδ_eq.mpr hδu
    have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
      (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    have heu' := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu').sub
      (pair_apply_mem (mem_pool.mp hu').fn hδu'))).2
    exact evalLaverNice_eq_of_extends mp L hXN heu
      (elemSubmodel_apply_mem_h hθM hθReg hEl huN hδN) heu'
      (elemSubmodel_apply_mem_h hθM hθReg hEl hu'N hδN)
      (hval_emb n k a ha u hu hpP hδu a' u' hpe1) hGn hGnk hExt
  constructor
  · rintro ⟨_, _, a₁, u₁, he, hgx, hhit⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨q, hqG, hqle⟩ := (hExt _ hprP hprN).mp hgx
    rw [← hpe2] at hqle
    have hemb_res_P : ZFSet.pair a' (restrict u' δ) ∈ (S.iters (n + k)).poset.P :=
      hpe2 ▸ apply_mem_codomain (S.emb n k).isFunc hprP
    have hemb_res_N := elemSubmodel_pair_mem hθM hθReg hωθ hEl ha'N
      (elemSubmodel_restrict_mem_h hθM hθReg hEl hu'N hδN)
    refine ⟨ZFSet.pair a' u', ⟨hp'_emb_P, hp'_emb_N, a', u', rfl,
      hGnk.upward hqG hemb_res_P hemb_res_N hqle, fun hδu' ↦ ?_⟩,
      by rw [hpe1]; exact (S'.iters (n + k)).poset.le_refl _ hp'_emb_P⟩
    rw [heq_eval (hδ_eq.mp hδu')]; exact hhit (hδ_eq.mp hδu')
  · rintro ⟨q, ⟨hqP, _, b, v, rfl, hqgx, hqhit⟩, hqle⟩
    rw [hpe1] at hqle
    have h1 := (S'.iters (n + k)).le_iff.mp hqle
    have hvr : restrict v δ ∈ s.base.pool δ :=
      mem_pool.mpr ((mem_pool.mp h1.2.1).cut (S.iters (n + k)).mem)
    have hu'r : restrict u' δ ∈ s.base.pool δ :=
      mem_pool.mpr ((mem_pool.mp h1.2.2.2.1).cut (S.iters (n + k)).mem)
    have hle_res : (S.iters (n + k)).poset.Le (ZFSet.pair b (restrict v δ))
        (apply (S.emb n k).fn (ZFSet.pair a (restrict u δ))) := by
      rw [← hpe2]
      refine (S.iters (n + k)).le_iff.mpr ⟨h1.1, hvr, h1.2.2.1, hu'r, h1.2.2.2.2.1,
        fun l hl ↦ ?_, fun l hl ↦ ?_⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hyu, j, hj, _, he⟩ := mem_restrict.mp hy
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        obtain ⟨y', hy'⟩ := mem_dom.mp (h1.2.2.2.2.2.1 (mem_dom.mpr ⟨y, hyu⟩))
        exact mem_dom.mpr ⟨y', pair_mem_restrict.mpr ⟨hy', hld⟩⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hyu, j, hj, _, he⟩ := mem_restrict.mp hy
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        have hlu : l ∈ dom u' := mem_dom.mpr ⟨y, hyu⟩
        have hpt := h1.2.2.2.2.2.2 l hlu
        have hrl : restrict (restrict v δ) l = restrict v l := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨⟨h1', _⟩, j', hj', y', he'⟩ ↦ ⟨h1', j', hj', y', he'⟩,
            fun ⟨h1', j', hj', y', he'⟩ ↦
              ⟨⟨h1', j', (S.iters (n + k)).ord.isTransitive l hld hj', y', he'⟩,
                j', hj', y', he'⟩⟩
        have hvl := apply_eq_of_mem (mem_pool.mp hvr).fn
          (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.1).fn
            (h1.2.2.2.2.2.1 hlu), hld⟩)
        have hul := apply_eq_of_mem (mem_pool.mp hu'r).fn
          (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.2.2.1).fn hlu, hld⟩)
        rw [hrl, hvl, hul]; simpa only [PairTest, hlt_eq l hld] using hpt
    have hpr_in : ZFSet.pair a (restrict u δ) ∈ G_n := (hExt _ hprP hprN).mpr ⟨_, hqgx, hle_res⟩
    refine ⟨hpP, hpN, a, u, rfl, hpr_in, fun hδu ↦ ?_⟩
    have hδu' := hδ_eq.mpr hδu
    have hδv := h1.2.2.2.2.2.1 hδu'
    have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp h1.2.1).sub
      (pair_apply_mem (mem_pool.mp h1.2.1).fn hδv))).2
    have heu' := (ZFSet.pair_mem_prod.mp ((mem_pool.mp h1.2.2.2.1).sub
      (pair_apply_mem (mem_pool.mp h1.2.2.2.1).fn hδu'))).2
    have hrow := (htest_iff (n + k) b h1.1 (restrict v δ) hvr _ hev _ heu').mp
      (h1.2.2.2.2.2.2 δ hδu')
    have hsub : evalLaverNice (S.iters (n + k)).poset G_nk (apply (X (n + k)) (apply v δ)) ⊆
        evalLaverNice (S.iters (n + k)).poset G_nk (apply (X (n + k)) (apply u' δ)) := fun t ht ↦ by
      obtain ⟨htf, r, hrG, hpair⟩ := mem_evalLaverNice.mp ht
      obtain ⟨r', hr'G, hr'r, hr'q⟩ := hGnk.directed hrG hqgx
      exact elem_evalLaverNice_mem_of_forced mp
        (elemSubmodel_apply_mem_h hθM hθReg hEl (hXN (n + k))
          (elemSubmodel_apply_mem_h hθM hθReg hEl hu'N hδN))
        (apply_mem_codomain (L (n + k)).indexes.1 heu') htf hGnk hr'G fun G₁ hG₁ hr'1 ↦ by
          have hsubG := ((L (n + k)).row_iff
            (mem_normDom.mpr ⟨_, hle_res.mem_left, rfl⟩) hev heu').mp hrow
            (normFilter (S.iters (n + k)).poset G₁) (normFilter_generic hG₁)
            ⟨_, hG₁.upward hr'1 (hGnk.subset _ hqgx).1 hr'q, rfl⟩
          exact hsubG (by
            rw [← evalLaverNice_eq_val hG₁ (apply_mem_codomain (L (n + k)).indexes.1 hev)]
            exact mem_evalLaverNice.mpr ⟨htf, r, hG₁.upward hr'1 (hGnk.subset _ hrG).1 hr'r, hpair⟩)
    have hsub' : evalLaverNice (S.iters (n + k)).poset G_nk (apply (X (n + k)) (apply v δ)) ⊆
        evalLaverNice (S.iters n).poset G_n (apply (X n) (apply u δ)) :=
      heq_eval hδu ▸ hsub
    have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
      (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    exact hK_up (hqhit hδv) heu (elemSubmodel_apply_mem_h hθM hθReg hEl huN hδN) hsub'

/-! ### 3. `G₀'_elem_eq_couple_fan` and `indGenAt_fan_step` -/

set_option linter.longDeclaration false in
/-- Identifies `G₀' ∩ N` with `coupleFanFilter S S' X 0 N (G₀ ∩ N) K`. -/
theorem G₀'_elem_eq_couple_fan {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (hUn : ∀ j, Name (roPoset (S.iters j).poset) (U_ro j))
    (hfam : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters j).poset) hG).carrier (val G (U_ro j)))
    (hU_eq : ∀ j, ∀ G, ∀ _hG : IsGeneric (S.iters j).poset G,
      val (normFilter (S.iters j).poset G) (U j) =
        val (roFilter (S.iters j).poset G) (U_ro j))
    (hLim : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn j).value hG) (hfam j G hG)) c.X (zfNat k))
    (hLift : ∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (S.iters j).poset G₁,
      let G₀ := (S.emb 0 j).preimage G₁
      let hG₀ : IsGeneric (S.iters 0).poset G₀ := (S.emb 0 j).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (S.iters j).poset G₁) (U_ro j) =
        familyLift (s.middle.extend (S.iters j).poset hG₁).carrier
          (val (roFilter (S.iters j).poset G₁) (iterZName S j))
          (pairOfUltraFam (s.middle.extend (S.iters 0).poset hG₀).carrier
            c.X (val (roFilter (S.iters 0).poset G₀) (U_ro 0)) j) j)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (X j) true)
    (hccc' : ∀ j, HasCCC s.middle.carrier (S'.iters j).poset)
    (hU0N : U_ro 0 ∈ gm.middleSubmodel) (hXN : ∀ j, X j ∈ gm.middleSubmodel)
    (hiterP'N : ∀ j, (S'.iters j).poset.P ∈ gm.middleSubmodel)
    (hiterLe'N : ∀ j, (S'.iters j).poset.le ∈ gm.middleSubmodel)
    (h1P'N : ∀ j, (S'.iters j).poset.one ∈ gm.middleSubmodel)
    (hEmb0N : ∀ j, (S.emb 0 j).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ j, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 j).fn p ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (S'.iters 0).poset G₀') :
    let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
    let hG₀ : IsGeneric (S.iters 0).poset G₀ :=
      (pair_succ_proj_generic (S.iters 0) (S'.iters 0) (hres 0) hG₀').1
    let hGn := normFilter_generic hG₀
    let K : Set ZFSet.{u} :=
      { T | T ∈ ((L 0).fan.system hGn).poset.P ∧
        ∃ a u, ZFSet.pair a u ∈ G₀' ∧ δ ∈ dom u ∧
          val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) ⊆ T }
    { p | p ∈ G₀' ∧ p ∈ gm.middleSubmodel } =
      coupleFanFilter S S' X 0 gm.middleSubmodel { p | p ∈ G₀ ∧ p ∈ gm.middleSubmodel } K := by
  intro G₀ hG₀ hGn K
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  obtain ⟨_, hK, _⟩ := pair_fan_extension hδ hres L htest_iff 0 hG₀'
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0)
    (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hG₀
  have hG₀'N := elem_generic_inter hθM hθReg h1θ hEl (hccc' 0)
    (hiterP'N 0) (hiterLe'N 0) (h1P'N 0) hG₀'
  have hExt0 : ExtendsElem S 0 0 N G₀ { p | p ∈ G₀ ∧ p ∈ N } := fun p hpP hpN ↦
    ⟨fun hpG ↦ ⟨p, ⟨hpG, hpN⟩, by
        rw [S.apply_emb_zero 0 hpP]; exact (S.iters 0).poset.le_refl p hpP⟩,
     fun ⟨_, ⟨hqG, _⟩, hqp⟩ ↦ by
        rw [S.apply_emb_zero 0 hpP] at hqp; exact hG₀.upward hqG hpP hqp⟩
  have h0_t : (∅ : ZFSet.{u}) ∈ tuples s.middle.carrier c.X (zfNat 0) :=
    (mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega 0)).mpr ⟨ZFSet.empty_subset _,
      fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  have h0_d : Distinct (zfNat 0) ∅ := fun i hi ↦ (ZFSet.notMem_empty i hi).elim
  have h0_a : CaptureVertices.Avoids (zfNat 0) ∅ N := fun i hi ↦ (ZFSet.notMem_empty i hi).elim
  have hcouple := coupleFanFilter_isElemGeneric mp R hpow_P0 hδ hres L hUn hfam hU_eq hLim hLift
    htest_iff hccc' hU0N hXN hiterP'N hiterLe'N h1P'N hEmb0N hemb_appN hG₀ hK h0_t h0_d h0_a
    hG₀N (matchesBase_zero_fan hG₀N) hExt0
    (by
      have hgW := genericSet_mem_genericExtension (S.iters 0).poset hG₀.toIsFilter
      have hNW : N ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier :=
        subset_genericExtension _ hG₀.one_mem mp.elem.1
      refine ⟨ZFSet.sep (fun p ↦ p ∈ N) (genericSet (S.iters 0).poset G₀),
        sep_mem_of_definable (by zfdef) hgW, fun p ↦ ?_⟩
      simp only [ZFSet.mem_sep, Set.mem_ofPred_eq, mem_genericSet hG₀.subset, and_comm]
      rfl)
    fun 𝒜 h𝒜N h𝒜max h𝒜cnt ↦ fan_winning_tree_hit_zero mp hδ hres L htest_iff hXN hG₀ hK h𝒜N
      (elemSubmodel_countable_subset hθM hθReg hωθ hEl h𝒜N h𝒜cnt) h𝒜max
  refine (elem_generic_eq_of_subset hθM hθReg hEl (hiterP'N 0) (hiterLe'N 0) hcouple hG₀'N ?_).symm
  rintro p ⟨hpP, hpN, a, u, rfl, harG, hhit⟩
  refine ⟨?_, hpN⟩
  by_cases hδu : δ ∈ dom u
  · obtain ⟨_, b, v, hbvG', hδv, hsub_N⟩ := hhit hδu
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpP
    obtain ⟨hb, hv⟩ := ZFSet.pair_mem_prod.mp (hG₀'.subset hbvG')
    have hvr : restrict v δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hv).cut (S.iters 0).mem)
    have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters 0).mem)
    have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
      (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
      (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
    have hsub_full : val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply v δ)) ⊆
        val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) := fun t ht ↦ by
      have htN := hsub_N ht
      rw [← evalLaverNice_eq_val hG₀ (apply_mem_codomain (L 0).indexes.1 heu)]
      obtain ⟨htf, r, hrG, hp⟩ := mem_evalLaverNice.mp htN
      exact mem_evalLaverNice.mpr ⟨htf, r, hrG.1, hp⟩
    have hρM : ∀ i, envCons (apply (X 0) (apply v δ)) (fun _ ↦ apply (X 0) (apply u δ)) i ∈
        s.middle.carrier := fun i ↦ by
      cases i
      · exact apply_mem (L 0).mem (TransitiveModel.trans (entries_mem true) hev)
      · exact apply_mem (L 0).mem (TransitiveModel.trans (entries_mem true) heu)
    have hρN : ∀ i, IsName (normPoset (S.iters 0).poset).P
        (envCons (apply (X 0) (apply v δ)) (fun _ ↦ apply (X 0) (apply u δ)) i) := fun i ↦ by
      cases i
      · exact ((L 0).name hev).isName
      · exact ((L 0).name heu).isName
    obtain ⟨_, ⟨r₀, hr₀G, rfl⟩, hfrc⟩ := (D0F.truth_lemma hGn D0F.subD0 hρM hρN).mp
      ((D0F.eval_subD0 _).mpr hsub_full)
    have hr₀G' : r₀ ∈ G₀' := hr₀G.2
    obtain ⟨w1, hw1G', hw1r, hw1b⟩ := hG₀'.directed hr₀G' hbvG'
    obtain ⟨w, hwG', hw1, hwa⟩ := hG₀'.directed hw1G' harG.1.2
    obtain ⟨c₀, hc₀, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hG₀'.subset hwG')
    have hzr : restrict z δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hz).cut (S.iters 0).mem)
    have hwr_le_r : (S.iters 0).poset.Le (ZFSet.pair c₀ (restrict z δ)) r₀ := by
      obtain ⟨rb, hrb, ru, hru, hre⟩ := ZFSet.mem_prod.mp (hG₀.subset hr₀G)
      subst hre
      have hle := pair_le_res_fan (hres 0) (hw1.trans hw1r)
      have hreq : restrict ru δ = ru := ZFSet.ext fun y ↦
        ⟨fun hy ↦ (mem_restrict.mp hy).1, fun hy ↦ by
          obtain ⟨l, hl, _, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hru).sub hy)
          exact pair_mem_restrict.mpr ⟨hy, (mem_pool.mp hru).bound (mem_dom.mpr ⟨_, hy⟩)⟩⟩
      rwa [hreq] at hle
    have hwr_le_b := pair_le_res_fan (hres 0) (hw1.trans hw1b)
    have hwr_le_a : (S.iters 0).poset.Le (ZFSet.pair c₀ (restrict z δ))
        (ZFSet.pair a (restrict u δ)) := by
      have hle := pair_le_res_fan (hres 0) hwa
      have hreq : restrict (restrict u δ) δ = restrict u δ := ZFSet.ext fun y ↦
        ⟨fun hy ↦ (mem_restrict.mp hy).1, fun hy ↦ by
          obtain ⟨hyu, l, hl, _, e⟩ := mem_restrict.mp hy
          rw [e]; exact pair_mem_restrict.mpr ⟨e ▸ hy, hl⟩⟩
      rwa [hreq] at hle
    have hδz : δ ∈ dom z := ((S'.iters 0).le_iff.mp (hw1.trans hw1b)).2.2.2.2.2.1 hδv
    have hez := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hz).sub
      (pair_apply_mem (mem_pool.mp hz).fn hδz))).2
    have hrow_zb := (htest_iff 0 c₀ hc₀ (restrict z δ) hzr _ hez _ hev).mp
      (((S'.iters 0).le_iff.mp (hw1.trans hw1b)).2.2.2.2.2.2 δ hδv)
    have hrow_zu := ((L 0).row_iff (mem_normDom.mpr ⟨_, hwr_le_a.mem_left, rfl⟩) hez heu).mpr
      fun G₁n hG₁n hwm ↦ by
        let G₁ := unnormFilter (S.iters 0).poset G₁n
        have hG₁ := unnormFilter_generic hG₁n
        have h1' : val (normFilter (S.iters 0).poset G₁) (apply (X 0) (apply z δ)) ⊆
            val (normFilter (S.iters 0).poset G₁) (apply (X 0) (apply v δ)) := by
          rw [normFilter_unnormFilter hG₁n]
          exact ((L 0).row_iff (mem_normDom.mpr ⟨_, hwr_le_a.mem_left, rfl⟩) hez hev).mp hrow_zb
            G₁n hG₁n hwm
        have hwr_G1 : ZFSet.pair c₀ (restrict z δ) ∈ G₁ := ⟨hwr_le_a.mem_left, hwm⟩
        have hr0_1 : normElem (S.iters 0).poset.one r₀ ∈ normFilter (S.iters 0).poset G₁ :=
          ⟨r₀, hG₁.upward hwr_G1 (hG₀.subset hr₀G) hwr_le_r, rfl⟩
        have h2' := (D0F.eval_subD0 _).mp
          ((D0F.truth_lemma (normFilter_generic hG₁) D0F.subD0 hρM hρN).mpr ⟨_, hr0_1, hfrc⟩)
        rw [← normFilter_unnormFilter hG₁n]
        exact h1'.trans h2'
    have hpt_zu := (htest_iff 0 c₀ hc₀ (restrict z δ) hzr _ hez _ heu).mpr hrow_zu
    have hwa_full : (S'.iters 0).poset.Le (ZFSet.pair c₀ z) (ZFSet.pair a u) := by
      have ha1 := (S.iters 0).le_iff.mp hwr_le_a
      have ha0 := (S'.iters 0).le_iff.mp hwa
      refine (S'.iters 0).le_iff.mpr ⟨hc₀, hz, ha, hu, ha1.2.2.2.2.1, fun l hl ↦ ?_,
        fun l hl ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound hl) with rfl | hld
        · exact hδz
        · obtain ⟨y, hy⟩ := mem_dom.mp hl
          exact mem_dom.mpr ⟨_, (mem_restrict.mp (mem_dom.mp
            (ha1.2.2.2.2.2.1 (mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩))).choose_spec).1⟩
      · rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound hl) with rfl | hld
        · exact hpt_zu
        · have hl' : l ∈ dom (restrict u δ) := by
            obtain ⟨y, hy⟩ := mem_dom.mp hl
            exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩
          have hpt := ha0.2.2.2.2.2.2 l hl'
          have hrl : restrict (restrict z δ) l = restrict z l := ZFSet.ext fun y ↦ by
            simp only [mem_restrict]
            exact ⟨fun ⟨⟨h1', _⟩, j', hj', y', e⟩ ↦ ⟨h1', j', hj', y', e⟩,
              fun ⟨h1', j', hj', y', e⟩ ↦ ⟨⟨h1', j', (S.iters 0).ord.isTransitive l hld hj', y', e⟩,
                j', hj', y', e⟩⟩
          have hrl' : restrict (restrict u δ) l = restrict u l := ZFSet.ext fun y ↦ by
            simp only [mem_restrict]
            exact ⟨fun ⟨⟨h1', _⟩, j', hj', y', e⟩ ↦ ⟨h1', j', hj', y', e⟩,
              fun ⟨h1', j', hj', y', e⟩ ↦ ⟨⟨h1', j', (S.iters 0).ord.isTransitive l hld hj', y', e⟩,
                j', hj', y', e⟩⟩
          have hzl := apply_eq_of_mem (mem_pool.mp hzr).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hz).fn
              (by
                obtain ⟨y, hy⟩ := mem_dom.mp hl
                exact mem_dom.mpr ⟨_, (mem_restrict.mp (mem_dom.mp (ha1.2.2.2.2.2.1
                  (mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩))).choose_spec).1⟩), hld⟩)
          have hul := apply_eq_of_mem (mem_pool.mp hur).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu).fn hl, hld⟩)
          have hlt_eq : apply (S'.books 0) l = apply (S.books 0) l := by
            have hm := pair_apply_mem (S.iters 0).fn ((S.iters 0).domain hld)
            have h2 : ZFSet.pair l (apply (S.books 0) l) ∈ restrict (S'.books 0) δ := by
              rw [hres 0]; exact pair_mem_restrict.mpr ⟨hm, hld⟩
            exact apply_eq_of_mem (S'.iters 0).fn (mem_restrict.mp h2).1
          rw [hul] at hpt
          simpa only [PairTest, hlt_eq, hzl] using hpt
    exact hG₀'.upward hwG' hpP hwa_full
  · have hru : restrict u δ = u := ZFSet.ext fun y ↦
      ⟨fun hy ↦ (mem_restrict.mp hy).1, fun hy ↦ by
        obtain ⟨l, _, _, _, rfl⟩ :=
          ZFSet.mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp hpP).2).sub hy)
        have hld := (ZFSet.mem_insert_iff.mp
          ((mem_pool.mp (ZFSet.pair_mem_prod.mp hpP).2).bound (mem_dom.mpr ⟨_, hy⟩))).resolve_left
          fun he ↦ hδu (he ▸ mem_dom.mpr ⟨_, hy⟩)
        exact pair_mem_restrict.mpr ⟨hy, hld⟩⟩
    rw [hru] at harG; exact harG.1.2

set_option linter.longDeclaration false in
/-- Case 1 Laver-fan (`L`) step preserves `IndGenAt` with `V₀' = V₀`. -/
theorem indGenAt_fan_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (hUn : ∀ j, Name (roPoset (S.iters j).poset) (U_ro j))
    (hfam : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters j).poset) hG).carrier (val G (U_ro j)))
    (hU_eq : ∀ j, ∀ G, ∀ _hG : IsGeneric (S.iters j).poset G,
      val (normFilter (S.iters j).poset G) (U j) =
        val (roFilter (S.iters j).poset G) (U_ro j))
    (hLim : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn j).value hG) (hfam j G hG)) c.X (zfNat k))
    (hLift : ∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (S.iters j).poset G₁,
      let G₀ := (S.emb 0 j).preimage G₁
      let hG₀ : IsGeneric (S.iters 0).poset G₀ := (S.emb 0 j).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (S.iters j).poset G₁) (U_ro j) =
        familyLift (s.middle.extend (S.iters j).poset hG₁).carrier
          (val (roFilter (S.iters j).poset G₁) (iterZName S j))
          (pairOfUltraFam (s.middle.extend (S.iters 0).poset hG₀).carrier
            c.X (val (roFilter (S.iters 0).poset G₀) (U_ro 0)) j) j)
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        ∀ C' D', C' ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
          HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) C' D' →
          ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) D' →
          ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        LargeTransfer (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier
          (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          c.X y k)
    (hTr₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      TraceCCC (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (X j) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (X n) (apply u δ)))
    (hccc' : ∀ j, HasCCC s.middle.carrier (S'.iters j).poset)
    (hmN : m ∈ gm.middleSubmodel) (hU0N : U_ro 0 ∈ gm.middleSubmodel)
    (hUN0 : U 0 ∈ gm.middleSubmodel) (hXN : ∀ j, X j ∈ gm.middleSubmodel)
    (hiterP'N : ∀ j, (S'.iters j).poset.P ∈ gm.middleSubmodel)
    (hiterLe'N : ∀ j, (S'.iters j).poset.le ∈ gm.middleSubmodel)
    (h1P'N : ∀ j, (S'.iters j).poset.one ∈ gm.middleSubmodel)
    (hEmb0N : ∀ j, (S.emb 0 j).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ j, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 j).fn p ∈ gm.middleSubmodel)
    (hpair_emb_N : ∀ j, ∀ p ∈ (S'.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb 0 j).fn p ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (S'.iters 0).poset G₀')
    {V₀ : ZFSet.{u}}
    (hIG : ∀ hG₀ : IsGeneric (S.iters 0).poset { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' },
      IndGenAt S gm { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' } hG₀ V₀) :
    IndGenAt S' gm G₀' hG₀' V₀ := by
  let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
  obtain ⟨hG₀, hK, hExt_W⟩ := pair_fan_extension hδ hres L htest_iff 0 hG₀'
  let hGn := normFilter_generic hG₀
  let K : Set ZFSet.{u} :=
    { T | T ∈ ((L 0).fan.system hGn).poset.P ∧
      ∃ a u, ZFSet.pair a u ∈ G₀' ∧ δ ∈ dom u ∧
        val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) ⊆ T }
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hδN := delta_mem_N' mp
  have hsub_W0 : (s.middle.extend (S.iters 0).poset hG₀).carrier ⊆
      (s.middle.extend (S'.iters 0).poset hG₀').carrier := by
    rw [hExt_W, ← genericExtension_normFilter_eq hG₀]
    exact subset_genericExtension _ hK.one_mem
  have hsub_M : s.middle.carrier ⊆ (s.middle.extend (S'.iters 0).poset hG₀').carrier :=
    subset_genericExtension _ hG₀'.one_mem
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0)
    (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hG₀
  have hG₀_eq := G₀'_elem_eq_couple_fan mp R hpow_P0 hδ hres L hUn hfam hU_eq hLim hLift
    htest_iff hccc' hU0N hXN hiterP'N hiterLe'N h1P'N hEmb0N hemb_appN hG₀'
  have hK_m : ∃ k ∈ (s.middle.extend (S'.iters 0).poset hG₀').carrier, ∀ T, T ∈ K ↔ T ∈ k := by
    rw [hExt_W]
    exact ⟨genericSet ((L 0).fan.system hGn).poset K,
      genericSet_mem_genericExtension ((L 0).fan.system hGn).poset hK.toIsFilter,
      fun T ↦ (mem_genericSet hK.subset).symm⟩
  intro n x hx hxd hxN hxV
  obtain ⟨G_x, hGx_m, hGx_gen, hGx_base, hGx_ext⟩ := hIG hG₀ n x hx hxd hxN hxV
  let G_x' := coupleFanFilter S S' X n N G_x K
  have hGx_ext' : ExtendsElem S 0 n N G₀ G_x := fun p hp hpN ↦ by
    simpa only [Nat.zero_add] using hGx_ext p hp hpN
  refine ⟨G_x', ?_, ?_, ?_, ?_⟩
  · have hδW := hsub_M ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
    exact coupleFanFilter_mem_ext (hsub_M (S'.iters n).poset.P_mem) (hsub_M mp.elem.1) hδW
      (hsub_M ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 (hXN n))).1)
      (hsub_M (S.iters n).poset.one_mem) (let ⟨g, hg, hm⟩ := hGx_m; ⟨g, hsub_W0 hg, hm⟩) hK_m
  · exact coupleFanFilter_isElemGeneric mp R hpow_P0 hδ hres L hUn hfam hU_eq hLim hLift
      htest_iff hccc' hU0N hXN hiterP'N hiterLe'N h1P'N hEmb0N hemb_appN hG₀ hK hx hxd hxN
      hGx_gen hGx_base hGx_ext' hGx_m fun 𝒜 h𝒜N h𝒜max h𝒜cnt ↦
        fan_winning_tree_hit mp R hpow_P0 hres L hUn hfam hU_eq hLim hLift hnonpos_g htr hTr₀
          htest_iff hδ hmN hU0N hUN0 hXN hEmb0N hemb_appN hG₀ hK hx hxd hxN hGx_gen hGx_base
          hGx_ext' hGx_m h𝒜N h𝒜max h𝒜cnt
  · exact coupleFanFilter_matchesBase hθM hθReg hωθ hEl (empty_mem_N' mp) hGx_base
  · have hExt' := coupleFanFilter_extendsElem mp hres L htest_iff hemb_fst hval_emb hXN
      hG₀N (by simpa only [Nat.zero_add] using hGx_gen)
      (fun p hp hpN ↦ by
        simpa only [G₀, Set.mem_ofPred_eq, hp, hpN, true_and, and_true, Nat.zero_add] using
          hGx_ext p hp hpN)
      (fun {T₁ e} h1 he heN hsub ↦ by
        have hT0 := evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift
          hU0N hXN hEmb0N hemb_appN (empty_mem_N' mp) hG₀ he heN
          ((mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega 0)).mp
            ((mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega 0)).mpr
              ⟨ZFSet.empty_subset _, fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim⟩) |> fun h ↦
            (mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega 0)).mpr h)
          (fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim)
          (fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim)
          hG₀N (matchesBase_zero_fan hG₀N)
          (fun p hp hpN ↦ ⟨fun h ↦ ⟨p, ⟨h, hpN⟩, by
              rw [S.apply_emb_zero 0 hp]; exact (S.iters 0).poset.le_refl p hp⟩,
            fun ⟨_, ⟨hq, _⟩, hle⟩ ↦ by
              rw [S.apply_emb_zero 0 hp] at hle; exact hG₀.upward hq hp hle⟩)
          (by
            have hgW := genericSet_mem_genericExtension (S.iters 0).poset hG₀.toIsFilter
            have hNW : N ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier :=
              subset_genericExtension _ hG₀.one_mem mp.elem.1
            refine ⟨ZFSet.sep (fun p ↦ p ∈ N) (genericSet (S.iters 0).poset G₀),
              sep_mem_of_definable (by zfdef) hgW, fun p ↦ ?_⟩
            simp only [ZFSet.mem_sep, Set.mem_ofPred_eq]
            exact ⟨fun ⟨h1, h2⟩ ↦ ⟨(mem_genericSet hG₀.subset).mpr h1, h2⟩,
              fun ⟨h1, h2⟩ ↦ ⟨(mem_genericSet hG₀.subset).mp h1, h2⟩⟩)
        exact hK.upward h1 hT0.1 (((L 0).fan.system hGn).le_iff.mpr ⟨hK.subset h1, hT0.1, hsub⟩))
      (by simpa only [Nat.zero_add] using hpair_emb_N n)
    intro p hpP hpN
    have hpG : p ∈ G₀' ↔ p ∈ coupleFanFilter S S' X 0 N { r | r ∈ G₀ ∧ r ∈ N } K := by
      have : p ∈ G₀' ↔ p ∈ { r | r ∈ G₀' ∧ r ∈ N } := ⟨fun h ↦ ⟨h, hpN⟩, fun h ↦ h.1⟩
      rw [this, hG₀_eq]
    rw [hpG]; simpa only [Nat.zero_add] using hExt' p hpP hpN

/-! ### 4. `elemUnique_of_towerRO` -/

set_option linter.longDeclaration false in
/-- Unconditional uniqueness of `N`-generic filters on `(S.iters n).poset` matching `x`
and extending `G₀ ∩ N`, proved directly from `readMatches_both_of_tower`,
`R.code_pos_mem_quotient`, and `avoids_nonpos_of_elem_ccc`. -/
theorem elemUnique_of_towerRO {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmb0N : ∀ n, (S.emb 0 n).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {n : ℕ} {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (hxd : Distinct (zfNat n) x) (hxN : CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel)
    {G₁ G₂ : Set ZFSet.{u}}
    (hG₁ : IsElemGeneric (S.iters n).poset gm.middleSubmodel G₁)
    (hG₂ : IsElemGeneric (S.iters n).poset gm.middleSubmodel G₂)
    (hB₁ : MatchesBase S n gm.middleSubmodel x G₁)
    (hB₂ : MatchesBase S n gm.middleSubmodel x G₂)
    (hE₁ : ExtendsElem S 0 n gm.middleSubmodel G₀ G₁)
    (hE₂ : ExtendsElem S 0 n gm.middleSubmodel G₀ G₂) :
    G₁ = G₂ := by
  let N := gm.middleSubmodel
  let P₀ := (S.iters 0).poset
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h1_0N := iter_one_mem_elem mp 0
  have h0N := empty_mem_N' mp
  cases n with
  | zero =>
    have hEq : ∀ {G}, IsElemGeneric (S.iters 0).poset N G →
        ExtendsElem S 0 0 N G₀ G → G = { p | p ∈ G₀ ∧ p ∈ N } := fun hG hE ↦
      Set.ext fun p ↦ ⟨fun hp ↦ ⟨(hE p (hG.subset p hp).1 (hG.subset p hp).2).mpr ⟨p, hp, by
          rw [S.apply_emb_zero 0 (hG.subset p hp).1]
          exact (S.iters 0).poset.le_refl p (hG.subset p hp).1⟩, (hG.subset p hp).2⟩,
        fun ⟨hpG, hpN⟩ ↦ by
          obtain ⟨q, hqG, hqp⟩ := (hE p (hG₀.subset hpG) hpN).mp hpG
          rw [S.apply_emb_zero 0 (hG₀.subset hpG)] at hqp
          exact hG.upward hqG (hG₀.subset hpG) hpN hqp⟩
    rw [hEq hG₁ hE₁, hEq hG₂ hE₂]
  | succ k =>
    let m := k + 1
    have h0m : 0 + m = m := Nat.zero_add m
    have hXN_M : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
    have hsub_M0 : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
    have hXW₀ : c.X ∈ W₀ := hsub_M0 hXN_M
    have hXsubW₀ : c.X ⊆ cantorRealsIn W₀ := fun v hv ↦ by
      let ⟨hvm, hvf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hv)
      exact mem_cantorRealsIn.mpr ⟨hsub_M0 hvm, hvf⟩
    have hxW₀ : x ∈ tuples W₀ c.X (zfNat m) := (mem_tuples hXW₀ (zfNat_mem_omega m)).mpr
      ⟨fun z hz ↦ by
        obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (((mem_tuples hXN_M
          (zfNat_mem_omega m)).mp hx).1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hi, hv⟩,
       ((mem_tuples hXN_M (zfNat_mem_omega m)).mp hx).2⟩
    have hEl₀ := (elemSubmodel_W0 mp hpow_P0 hG₀).2.2
    have hθW₀ : θ ∈ W₀ := hsub_M0 hθM
    have hθRegW₀ : IsRegularCardinalIn W₀ θ :=
      isRegularCardinalIn_of_mem_heredCardLtIn s.middle P₀ hθM hθReg hωθ
        (hEl.1 (mp.iterP_mem 0)) hG₀
    have h1θW₀ : aleph1In W₀ ∈ θ := by
      rw [CaptureFinal.ccc_preserves_aleph1 P₀ (S.cccs 0) hG₀]; exact h1θ
    have hH₀ := heredCardLtIn_isTransitive hθW₀ hθRegW₀.1
    have hHW₀ : ∀ z ∈ heredCardLtIn W₀ θ, z ∈ W₀ := fun _ hz ↦
      ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp hz).1
    let N₀ := genericSubmodel P₀ N G₀
    have hsub_N0 : ∀ z ∈ N, z ∈ N₀ := fun z hz ↦
      (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr
        ⟨check P₀.one z, Tools.check_mem_N hθM hθReg hωθ hEl h1_0N hz,
          isName_check P₀.one_mem_P z, val_check hG₀.one_mem z⟩
    have hnatN₀ : zfNat.{u} m ∈ N₀ := hsub_N0 _ (elemSubmodel_omega_subset hθM hθReg hωθ hEl
      ⟨∅, h0N⟩ (zfNat_mem_omega m))
    have hXN_N : c.X ∈ N := gm.M₀_subset_middleSubmodel (by
      have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
      rw [← hfix.aleph1]; exact h1θ) mp.X_mem
    have hTW₀_N₀ : tuples W₀ c.X (zfNat m) ∈ N₀ := by
      have hXN0 : c.X ∈ N₀ := hsub_N0 _ hXN_N
      have hTm : tuples W₀ c.X (zfNat m) ∈ W₀ :=
        tuples_mem _ hXW₀ _ (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
      have hTH := subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hTm
        (finSeqs_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ (hEl₀.1 hXN0))
        (fun z hz ↦ mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m,
          (mem_tuples hXW₀ (zfNat_mem_omega m)).mp hz⟩)
      have hisF := HThetaFormula.app₃
        (Tools.htheta_of_pureDelta0 hθW₀ hθRegW₀.1 (Forcing.PureDelta0.isFunc 0 1 2))
        (HThetaTerm.var 3) (HThetaTerm.var 2) (HThetaTerm.var 0)
      have hfm : HThetaFormula W₀ θ fun ρ ↦
          ∀ y ∈ heredCardLtIn W₀ θ, y ∈ ρ 0 ↔ ZFSet.IsFunc (ρ 2) (ρ 1) y :=
        HThetaFormula.all (HThetaFormula.iff
          (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
          (hisF.of_iff fun _ _ ↦ Iff.rfl))
      obtain ⟨T', hT'N, hT'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm
        (l := [c.X, zfNat m]) (by
          intro z hz; rcases List.mem_cons.mp hz with rfl | hz
          · exact hXN0
          · exact (List.mem_singleton.mp hz) ▸ hnatN₀)
        ⟨zfNat m, hnatN₀⟩ ⟨tuples W₀ c.X (zfNat m), hTH,
          fun y _ ↦ mem_tuples hXW₀ (zfNat_mem_omega m)⟩
      exact (ZFSet.ext fun y ↦ by
        by_cases hy : y ∈ heredCardLtIn W₀ θ
        · exact (hT'R y hy).trans (mem_tuples hXW₀ (zfNat_mem_omega m)).symm
        · exact ⟨fun h ↦ (hy (hH₀ _ (hEl₀.1 hT'N) h)).elim,
            fun h ↦ (hy (hH₀ _ hTH h)).elim⟩) ▸ hT'N
    have himp : ∀ {Ga Gb : Set ZFSet.{u}},
        IsElemGeneric (S.iters m).poset N Ga → IsElemGeneric (S.iters m).poset N Gb →
        MatchesBase S m N x Ga → MatchesBase S m N x Gb →
        ExtendsElem S 0 m N G₀ Ga → ExtendsElem S 0 m N G₀ Gb →
        ∀ q ∈ (S.iters m).poset.P, q ∈ N → q ∈ Ga → q ∈ Gb := by
      intro Ga Gb hGa hGb hBa hBb hEa hEb q hqP hqN hqa
      obtain ⟨C1n, hC1nN, hC1n_is, A1, hA1m, hE1, hq1, hG1_all⟩ :=
        readMatches_both_of_tower mp R h1_0N h0N (Nat.succ_pos k) (hEmb0N m) (hemb_appN m) hG₀
          (x := x) (by simpa only [Nat.zero_add] using hx) (by simpa only [Nat.zero_add] using hGa)
          (by simpa only [Nat.zero_add] using hBa)
          (fun p hp hpN ↦ by simpa only [Nat.zero_add] using hEa p hp hpN)
          (by simpa only [Nat.zero_add] using hqP) hqN
      obtain ⟨C2n, hC2nN, hC2n_is, A2, hA2m, hE2, hq2, hG2_all⟩ :=
        readMatches_both_of_tower mp R h1_0N h0N (Nat.succ_pos k) (hEmb0N m) (hemb_appN m) hG₀
          (x := x) (by simpa only [Nat.zero_add] using hx) (by simpa only [Nat.zero_add] using hGb)
          (by simpa only [Nat.zero_add] using hBb)
          (fun p hp hpN ↦ by simpa only [Nat.zero_add] using hEb p hp hpN)
          (by simpa only [Nat.zero_add] using hqP) hqN
      let C1 := val G₀ C1n; let C2 := val G₀ C2n
      have hC1_N₀ : C1 ∈ N₀ :=
        (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr ⟨C1n, hC1nN, hC1n_is, rfl⟩
      have hC2_N₀ : C2 ∈ N₀ :=
        (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr ⟨C2n, hC2nN, hC2n_is, rfl⟩
      have hC1m : C1 ∈ W₀ :=
        ⟨C1n, ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hC1nN)).1, hC1n_is, rfl⟩
      have hC2m : C2 ∈ W₀ :=
        ⟨C2n, ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hC2nN)).1, hC2n_is, rfl⟩
      let C_diff := pairInterCode W₀ m C1 (negCode C2)
      let A_diff := (A1 ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat m) \ A2)) ∩ tuples W₀ c.X (zfNat m)
      have hE1' : HasEval W₀ (cantorRealsIn W₀) (zfNat m) C1 A1 := by
        simpa only [Nat.zero_add] using hE1
      have hE2' : HasEval W₀ (cantorRealsIn W₀) (zfNat m) C2 A2 := by
        simpa only [Nat.zero_add] using hE2
      have hCd_m : C_diff ∈ W₀ := pairInterCode_mem_cs m hC1m (negCode_mem hC2m)
      have hEd_c := hasEval_pairInterCode cantorRealsIn_mem hC1m (negCode_mem hC2m) hE1'
        (hasEval_negCode cantorRealsIn_mem hE2')
      have hEd_X : HasEval W₀ c.X (zfNat m) C_diff A_diff :=
        hasEval_trace hXW₀ hXsubW₀ hEd_c
      have hnp : ¬ Positive W₀ c.X (zfNat m) A_diff := by
        intro hpos
        obtain ⟨hG₀r, hW₀r⟩ := Tools.ro_generic_of hG₀
        have hpos' : Positive (s.middle.extend (roPoset P₀) hG₀r).carrier c.X (zfNat m) A_diff := by
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → Positive V₁ c.X (zfNat m) A_diff → Positive V₂ c.X (zfNat m) A_diff := by
            rintro _ _ _ _ rfl h; exact h
          exact aux hW₀r.symm hpos
        have hEd' : HasEval (s.middle.extend (roPoset P₀) hG₀r).carrier c.X (zfNat m)
            C_diff A_diff := by
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → HasEval V₁ c.X (zfNat m) C_diff A_diff →
              HasEval V₂ c.X (zfNat m) C_diff A_diff := by rintro _ _ _ _ rfl h; exact h
          exact aux hW₀r.symm hEd_X
        obtain ⟨rq, hrq, hlift_ev⟩ := R.code_pos_mem_quotient 0 m _ hG₀r C_diff A_diff
          (hW₀r.symm ▸ hCd_m) hEd' hpos'
        obtain ⟨G₁_ro, hG₁_ro, hrqG₁, hproj⟩ :=
          exists_generic_of_mem_quotient (R.toReadTableTower.proj 0 m) hG₀r hrq
        let G₁ := roPreFilter (S.iters (0 + m)).poset G₁_ro
        obtain ⟨hG₁, hG₁_ro_eq, hW₁_eq⟩ := roPreFilter_generic hG₁_ro
        have hproj0 : (S.emb 0 m).preimage G₁ = G₀ := by
          have hG₁_n : IsGeneric (S.iters m).poset G₁ :=
            (congrArg (fun j ↦ IsGeneric (S.iters j).poset G₁) h0m).mp hG₁
          have hp := projImage_roFilter_eq S m hG₁_n
          have hG₁_f : roFilter (S.iters m).poset G₁ = G₁_ro := by
            have aux : ∀ {a b : ℕ} (_ : a = b), roFilter (S.iters a).poset G₁ = G₁_ro →
                roFilter (S.iters b).poset G₁ = G₁_ro := by rintro _ _ rfl; exact id
            exact aux h0m hG₁_ro_eq
          change projImage (roPoset P₀) (roProjGraph (S.emb 0 m))
            (roFilter (S.iters m).poset G₁) = roFilter P₀ ((S.emb 0 m).preimage G₁) at hp
          have hp' : Tools.roFilter P₀ G₀ = roFilter P₀ ((S.emb 0 m).preimage G₁) := by
            rw [← hproj, ← hG₁_f]; exact hp
          have hpre := congrArg (roPreFilter P₀) hp'
          change roPreFilter P₀ (roFilter P₀ G₀) =
            roPreFilter P₀ (roFilter P₀ ((S.emb 0 m).preimage G₁)) at hpre
          rw [roPreFilter_roFilter_eq hG₀,
            roPreFilter_roFilter_eq ((S.emb 0 m).preimage_isGeneric hG₁)] at hpre
          exact hpre.symm
        let W₁ := (s.middle.extend (S.iters (0 + m)).poset hG₁).carrier
        have hsub01 : W₀ ⊆ W₁ := by
          have hsub : (s.middle.extend (S.iters 0).poset
              ((S.emb 0 m).preimage_isGeneric hG₁)).carrier ⊆ W₁ :=
            fun _ hz ↦ CompleteEmbedding.genericExtension_subset (S.emb 0 m) G₁ hz
          have aux : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P₀ G'), G' = G₀ →
              (s.middle.extend P₀ hG').carrier ⊆ W₁ → W₀ ⊆ W₁ := by
            rintro G' hG' rfl h; exact h
          exact aux ((S.emb 0 m).preimage_isGeneric hG₁) hproj0 hsub
        have hz_eq_drop : dropFirst 0 m (val G₁_ro (iterZName S (0 + m))) =
            val G₁_ro (iterZName S (0 + m)) := by
          have hz_m := iterZName_mem_tuples S (0 + m) hG₁_ro
          have hvf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (0 + m))).mp hz_m
          have hdf : ZFSet.IsFunc (zfNat m)
              (cantorRealsIn (s.middle.extend (roPoset (S.iters (0 + m)).poset) hG₁_ro).carrier)
              (dropFirst 0 m (val G₁_ro (iterZName S (0 + m)))) :=
            tuple_func fun i ↦
              apply_mem_codomain hvf (index_mem ⟨0 + i.val, by omega⟩)
          refine func_ext hdf (by simpa only [Nat.zero_add] using hvf) fun i hi ↦ ?_
          obtain ⟨j, rfl⟩ := index_cases hi
          rw [show apply (dropFirst 0 m (val G₁_ro (iterZName S (0 + m)))) (zfNat j.val) =
              apply (val G₁_ro (iterZName S (0 + m))) (zfNat (0 + j.val)) from by
            unfold dropFirst; exact tuple_apply (f := fun s : Fin m ↦
              apply (val G₁_ro (iterZName S (0 + m))) (zfNat (0 + s.val))) j]
          simp only [Nat.zero_add]
        have hev_d : evalCodeOn W₁ m C_diff
            (val (CaptureTheta.roFilter (S.iters (0 + m)).poset G₁) (iterZName S (0 + m))) := by
          have h := hlift_ev G₁_ro hG₁_ro hrqG₁ hproj
          rw [hz_eq_drop] at h
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → ∀ {G' G'' : Set ZFSet.{u}}, G' = G'' →
              evalCodeOn V₁ m C_diff (val G' (iterZName S (0 + m))) →
              evalCodeOn V₂ m C_diff (val G'' (iterZName S (0 + m))) := by
            rintro _ _ _ _ rfl _ _ rfl h'; exact h'
          exact aux hW₁_eq.symm hG₁_ro_eq.symm h
        have hz1 : val (CaptureTheta.roFilter (S.iters (0 + m)).poset G₁) (iterZName S (0 + m)) ∈
            tuples W₁ (cantorRealsIn W₁) (zfNat m) := by
          have h := iterZName_mem_tuples S (0 + m) hG₁_ro
          have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
              V₁ = V₂ → ∀ {G' G'' : Set ZFSet.{u}}, G' = G'' →
              val G' (iterZName S (0 + m)) ∈ tuples V₁ (cantorRealsIn V₁) (zfNat (0 + m)) →
              val G'' (iterZName S (0 + m)) ∈ tuples V₂ (cantorRealsIn V₂) (zfNat m) := by
            rintro _ _ _ _ rfl _ _ rfl h'; simpa only [h0m] using h'
          exact aux hW₁_eq.symm hG₁_ro_eq.symm h
        have hcb_m : ∀ {V : Set ZFSet.{u}} [TransitiveModel V], codeBase (zfNat m) ∈ V :=
          fun {_ _} ↦ codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
        have hne : C_diff = pairInterCode W₁ m C1 (negCode C2) := by
          change pairInterCode W₀ m C1 (negCode C2) = pairInterCode W₁ m C1 (negCode C2)
          unfold pairInterCode pairUnionCode
          refine congrArg negCode (congrArg (unionCode m) (ZFSet.ext fun z ↦ ?_))
          simp only [ZFSet.mem_pairSep]; constructor
          · rintro ⟨a, ha, b, hb, rfl, hd⟩
            obtain ⟨hbm, hbs⟩ := (mem_powersetIn hcb_m).mp hb
            exact ⟨a, ha, b, (mem_powersetIn hcb_m).mpr ⟨hsub01 hbm, hbs⟩, rfl, hd⟩
          · rintro ⟨a, ha, b, hb, rfl, hd⟩
            have hbs := ((mem_powersetIn hcb_m).mp hb).2
            refine ⟨a, ha, b, (mem_powersetIn hcb_m).mpr ⟨?_, hbs⟩, rfl, hd⟩
            rcases hd with ⟨_, rfl⟩ | ⟨_, rfl⟩
            · exact negCode_mem hC1m
            · exact negCode_mem (negCode_mem hC2m)
        rw [hne] at hev_d
        have he1_w1 := (hasEval_cantor_lift hsub01 hC1m hE1').choose_spec.2
        have he2_w1 := (hasEval_cantor_lift hsub01 hC2m hE2').choose_spec.2
        have he2n_w1 := hasEval_negCode cantorRealsIn_mem he2_w1
        have ⟨he1, hneg2⟩ := (evalCodeOn_pairInterCode (hsub01 hC1m) (hsub01 (negCode_mem hC2m))
          he1_w1 he2n_w1).mp hev_d
        have hq_in : q ∈ G₁ := (hG1_all G₁ hG₁ hproj0).mpr (by
          change evalCodeOn W₁ (0 + m) C1 _
          simpa only [Nat.zero_add] using he1)
        have hq_out : q ∉ G₁ := fun hin ↦ by
          have h2_raw := (hG2_all G₁ hG₁ hproj0).mp hin
          have h2 : evalCodeOn W₁ m C2
              (val (CaptureTheta.roFilter (S.iters (0 + m)).poset G₁)
                (iterZName S (0 + m))) := by
            exact (congrArg (fun j ↦ evalCodeOn W₁ j C2
              (val (CaptureTheta.roFilter (S.iters (0 + m)).poset G₁)
                (iterZName S (0 + m)))) (Nat.zero_add m)).mp h2_raw
          rw [evalCodeOn_iff_of_hasEval he2n_w1, ZFSet.mem_sdiff] at hneg2
          exact hneg2.2 ((evalCodeOn_iff_of_hasEval he2_w1).mp h2)
        exact hq_out hq_in
      have hx_not : x ∉ A_diff := by
        have hAd_m : A_diff ∈ W₀ := inter_mem (inter_mem hA1m
          (sdiff_mem (tuples_mem _ cantorRealsIn_mem _
            (TransitiveModel.trans omega_mem (zfNat_mem_omega m))) hA2m))
          (tuples_mem _ hXW₀ _ (TransitiveModel.trans omega_mem (zfNat_mem_omega m)))
        have hAd_H := subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hAd_m (hEl₀.1 hTW₀_N₀)
          (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
        have hfm_a : HThetaFormula W₀ θ fun ρ ↦
            ∀ y ∈ heredCardLtIn W₀ θ, y ∈ ρ 0 ↔
              y ∈ ρ 1 ∧
                IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } (ρ 2) (ρ 4) y (zfNat 1) ∧
                ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } (ρ 3) (ρ 4) y (zfNat 1) :=
          HThetaFormula.all (HThetaFormula.iff
            (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
            ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
              ((htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
                (HThetaTerm.var 3) (HThetaTerm.var 5) (HThetaTerm.var 0)
                (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)).and
               (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
                (HThetaTerm.var 4) (HThetaTerm.var 5) (HThetaTerm.var 0)
                (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)).not)))
        have hpwr_mono : ∀ {H W : Set ZFSet.{u}}, (∀ z ∈ H, z ∈ W) →
            ∀ {C k y b : ZFSet.{u}}, IsPointwiseEvalRk H C k y b →
              IsPointwiseEvalRk W C k y b := fun hHW _ _ _ _ ⟨D, hD, α, hα, f, hf, rk, hrk, h⟩ ↦
          ⟨D, hHW D hD, α, hHW α hα, f, hHW f hf, rk, hHW rk hrk, h⟩
        have hAd_iff : ∀ y, y ∈ A_diff ↔ y ∈ tuples W₀ c.X (zfNat m) ∧
            IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C1 (zfNat m) y (zfNat 1) ∧
            ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C2 (zfNat m) y (zfNat 1) :=
          fun y ↦ by
            have hyC_of : y ∈ tuples W₀ c.X (zfNat m) →
                y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat m) := fun hyT ↦
              tuples_mono_cantor_fa hXW₀ hXsubW₀ hyT
            constructor
            · intro hy
              obtain ⟨h1s, hyT⟩ := ZFSet.mem_inter.mp hy
              obtain ⟨h1, hs⟩ := ZFSet.mem_inter.mp h1s
              obtain ⟨_, hn2⟩ := ZFSet.mem_sdiff.mp hs
              have hyC := hyC_of hyT
              exact ⟨hyT,
                pointwiseEvalRk_in_HTheta hθW₀ hθRegW₀ h1θW₀ hE1' hyC ⟨_, hA1m, hE1', h1⟩,
                fun hpt ↦ hn2 (by
                  obtain ⟨_, _, hEv0, hy0⟩ := (evalCodeOn_iff_pointwiseEvalRk hE2' hyC).mpr
                    (hpwr_mono hHW₀ hpt)
                  exact (evalCodeOn_iff_of_hasEval hE2').mp
                    ((evalCodeOn_iff_of_hasEval hEv0).mpr hy0))⟩
            · rintro ⟨hyT, hp1, hn2⟩
              have hyC := hyC_of hyT
              obtain ⟨_, _, hEv1, hy1⟩ := (evalCodeOn_iff_pointwiseEvalRk hE1' hyC).mpr
                (hpwr_mono hHW₀ hp1)
              have h1 := (evalCodeOn_iff_of_hasEval hE1').mp
                ((evalCodeOn_iff_of_hasEval hEv1).mpr hy1)
              have hnot2 : y ∉ A2 := fun h2 ↦
                hn2 (pointwiseEvalRk_in_HTheta hθW₀ hθRegW₀ h1θW₀ hE2' hyC ⟨_, hA2m, hE2', h2⟩)
              exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr
                ⟨h1, ZFSet.mem_sdiff.mpr ⟨hyC, hnot2⟩⟩, hyT⟩
        have hAd_N₀ : A_diff ∈ N₀ := by
          obtain ⟨B', hB'N, hB'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm_a
            (l := [tuples W₀ c.X (zfNat m), C1, C2, zfNat m])
            (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                rcases hz with rfl | rfl | rfl | rfl
                · exact hTW₀_N₀
                · exact hC1_N₀
                · exact hC2_N₀
                · exact hnatN₀)
            ⟨∅, hsub_N0 _ h0N⟩ ⟨A_diff, hAd_H, fun y _ ↦ hAd_iff y⟩
          exact (ZFSet.ext fun y ↦ by
            by_cases hy : y ∈ heredCardLtIn W₀ θ
            · exact (hB'R y hy).trans (hAd_iff y).symm
            · exact ⟨fun h ↦ (hy (hH₀ _ (hEl₀.1 hB'N) h)).elim,
                fun h ↦ (hy (hH₀ _ hAd_H h)).elim⟩) ▸ hB'N
        obtain ⟨Bn, hBnN, hBn_is, hBn_eq⟩ := (mem_genericSubmodel_iff P₀ hG₀.one_mem).mp hAd_N₀
        intro hxA
        exact avoids_nonpos_of_elem_ccc (S.cccs 0) hθM hθReg h1θ hEl
          (mp.iterP_mem 0) (mp.iterLe_mem 0) h1_0N mp.pow_X_H hXN_N hG₀ hBnN hBn_is
          (hBn_eq.symm ▸ hnp) hx hxd hxN (hBn_eq.symm ▸ hxA)
      have hxA1 : x ∈ A1 := hq1.mp hqa
      have hxA2 : x ∈ A2 := by
        by_contra hn2
        exact hx_not (ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr
          ⟨hxA1, ZFSet.mem_sdiff.mpr ⟨tuples_mono_cantor_fa hXW₀ hXsubW₀ hxW₀, hn2⟩⟩, hxW₀⟩)
      exact hq2.mpr hxA2
    exact Set.ext fun q ↦
      ⟨fun hq ↦ himp hG₁ hG₂ hB₁ hB₂ hE₁ hE₂ q (hG₁.subset q hq).1 (hG₁.subset q hq).2 hq,
       fun hq ↦ himp hG₂ hG₁ hB₂ hB₁ hE₂ hE₁ q (hG₂.subset q hq).1 (hG₂.subset q hq).2 hq⟩

end TopologyByExample.Forcing.CaptureWideModels
