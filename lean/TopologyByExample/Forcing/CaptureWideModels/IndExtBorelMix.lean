/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTowerMain
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanMain
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanApply

/-!
# General `indGenAt_of_towerRO` and `extendsElem_of_elemUnique`

Provides the general elementary-genericity tools used by `IndExtBorelExt.lean`
(valid for any `RemapStageData` carrying a `TowerRO`):

1. `goodCodeDec_reads_full`: any `GoodCodeDec` witness for `q` below `p₀ ∈ G₀`
   reads `q` in every full `Pₙ`-generic extension projecting to `G₀`.
2. `nonpos_of_no_generic`: uses `TowerRO.code_pos_mem_quotient` to turn any
   Borel code false at `z_n` in every `Pₙ`-generic projecting to `G₀` into a
   non-positive set in `W₀`.
3. `indGenAt_of_towerRO`: constructs `G_x ∈ W₀` directly from `GoodCodeDec`
   witnesses in `N` and verifies `IsElemGeneric`, `MatchesBase`, and
   `ExtendsElem` via `read_countable_set_name` and `avoids_nonpos_of_elem_ccc`
   (for any forbidden set `V₀`, in particular `V₀' = V₀`).
4. `extendsElem_of_elemUnique`: deduces `ExtendsElem S n k N G_x G_xy` from
   `ExtendsElem S 0 n`, `ExtendsElem S 0 (n + k)`, `MatchesBase`, and
   `elemUnique_of_towerRO`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition Tools

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Small helpers -/

/-- Realization of a `ZFFormula` inside a set `H ∈ W` with fixed tail parameters is
definable in `W`. -/
private theorem definable_realize_in_env {W : Set ZFSet.{u}} [TransitiveModel W]
    {H : ZFSet.{u}} (hH : H ∈ W) (params : ℕ → ZFSet.{u}) (hp : ∀ i, params i ∈ W) :
    ∀ (φ : ZFFormula) (m : ℕ),
      DefinablePred W fun ρ ↦
        Realize { z | z ∈ H } φ (fun i ↦ if i < m then ρ i else params (i - m))
  | .mem i j, m => by
    by_cases hi : i < m <;> by_cases hj : j < m
    · exact (Delta0Pred.mem TransitiveModel.nonempty i j).toDefinable.of_iff fun _ _ ↦ by
        simp [hi, hj]
    · exact ((Delta0Pred.mem TransitiveModel.nonempty (i + 1) 0).toDefinable.spec
        (hp (j - m))).of_iff fun _ _ ↦ by simp [hi, hj]
    · exact ((Delta0Pred.mem TransitiveModel.nonempty 0 (j + 1)).toDefinable.spec
        (hp (i - m))).of_iff fun _ _ ↦ by simp [hi, hj]
    · exact (((Delta0Pred.mem TransitiveModel.nonempty 0 1).toDefinable.spec
        (hp (i - m))).spec (hp (j - m))).of_iff fun _ _ ↦ by simp [hi, hj]
  | .eq i j, m => by
    by_cases hi : i < m <;> by_cases hj : j < m
    · exact (Delta0Pred.eq TransitiveModel.nonempty i j).toDefinable.of_iff fun _ _ ↦ by
        simp [hi, hj]
    · exact ((Delta0Pred.eq TransitiveModel.nonempty (i + 1) 0).toDefinable.spec
        (hp (j - m))).of_iff fun _ _ ↦ by simp [hi, hj]
    · exact ((Delta0Pred.eq TransitiveModel.nonempty 0 (j + 1)).toDefinable.spec
        (hp (i - m))).of_iff fun _ _ ↦ by simp [hi, hj]
    · exact (((Delta0Pred.eq TransitiveModel.nonempty 0 1).toDefinable.spec
        (hp (i - m))).spec (hp (j - m))).of_iff fun _ _ ↦ by simp [hi, hj]
  | .not ψ, m => (definable_realize_in_env hH params hp ψ m).not
  | .and ψ₁ ψ₂, m =>
    (definable_realize_in_env hH params hp ψ₁ m).and
      (definable_realize_in_env hH params hp ψ₂ m)
  | .ex ψ, m =>
    (DefinablePred.bex_const TransitiveModel.trans hH
      (definable_realize_in_env hH params hp ψ (m + 1))).of_iff fun ρ _ ↦
        exists_congr fun z ↦ and_congr_right fun _ ↦ iff_of_eq (congrArg
          (Realize { w | w ∈ H } ψ) (funext fun i ↦ by
            cases i with
            | zero => simp
            | succ i =>
              by_cases hi : i < m
              · simp [hi, Nat.succ_lt_succ hi]
              · simp [hi, Nat.not_lt.mpr (Nat.succ_le_succ (Nat.not_lt.mp hi))]))

/-- Monotonicity of `IsPointwiseEvalRk` along inclusion of ambient sets. -/
private theorem pointwiseEvalRk_mono {H W : Set ZFSet.{u}} (hHW : ∀ z ∈ H, z ∈ W)
    {C k y b : ZFSet.{u}} (h : IsPointwiseEvalRk H C k y b) :
    IsPointwiseEvalRk W C k y b :=
  let ⟨D, hD, α, hα, f, hf, rk, hrk, hd⟩ := h
  ⟨D, hHW D hD, α, hHW α hα, f, hHW f hf, rk, hHW rk hrk, hd⟩

/-- Monotonicity of `tuples` into `cantorRealsIn`. -/
private theorem tuples_sub_cantor_bm {W : Set ZFSet.{u}} [TransitiveModel W]
    {X : ZFSet.{u}} (hX : X ∈ W) (hXsub : X ⊆ cantorRealsIn W) {n : ℕ} {y : ZFSet.{u}}
    (hy : y ∈ tuples W X (zfNat n)) :
    y ∈ tuples W (cantorRealsIn W) (zfNat n) := by
  have hnw := zfNat_mem_omega n
  have ⟨h1, h2⟩ := (mem_tuples hX hnw).mp hy
  exact (mem_tuples cantorRealsIn_mem hnw).mpr
    ⟨fun z hz ↦ by
      obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (h1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hXsub hv⟩, h2⟩

/-- Local copy of `leaf_sound_on_W` for `leafPos` / `leafNeg`. -/
private theorem leaf_sound_bm {W : Set ZFSet.{u}} [TransitiveModel W]
    {n : ℕ} {i j k x a : ZFSet.{u}}
    (hi : i ∈ zfNat.{u} n) (hj : j ∈ ZFSet.omega.{u})
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hon : CaptureVertices.On (zfNat n) x a) :
    (a ∈ leafPos s c n i j k → apply (apply x i) j = k) ∧
    (a ∈ leafNeg s c n i j k → apply (apply x i) j ≠ k) := by
  have hxi : apply x i ∈ cantorRealsIn W :=
    apply_mem_codomain ((mem_tuples (cantorRealsIn_mem (M := W)) (zfNat_mem_omega n)).mp hx) hi
  obtain ⟨_, hxd⟩ := mem_cantorRealsIn.mp hxi
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
  let t := restrict (apply x i) (zfNat (m + 1))
  have ht_sub : t ⊆ apply x i := fun _ hz ↦ (mem_restrict.mp hz).1
  have ht_mem : t ∈ rndBinSeqs.{u} := by
    refine mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1),
      ⟨fun z hz ↦ ?_, fun l hl ↦ ?_⟩⟩
    · obtain ⟨hzx, l, hl, w, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hxd.1 hzx)).2⟩
    · have hlω : l ∈ ZFSet.omega.{u} :=
        let ⟨r, _, he⟩ := mem_zfNat_nat_iff.mp hl; he ▸ zfNat_mem_omega r
      obtain ⟨w, hw, hwu⟩ := hxd.2 l hlω
      exact ⟨w, mem_restrict.mpr ⟨hw, l, hl, w, rfl⟩,
        fun w' hw' ↦ hwu w' (mem_restrict.mp hw').1⟩
  have ht_a : t ∈ apply a i := hon i hi t ht_mem ht_sub
  obtain ⟨w, hw, _⟩ := hxd.2 (zfNat m) (zfNat_mem_omega m)
  have hwt : ZFSet.pair (zfNat m) w ∈ t :=
    mem_restrict.mpr ⟨hw, zfNat m, mem_zfNat_nat_iff.mpr ⟨m, Nat.lt_succ_self m, rfl⟩, w, rfl⟩
  have hj_dom : zfNat m ∈ dom t := mem_dom.mpr ⟨w, hwt⟩
  have hval_eq : apply t (zfNat m) = apply (apply x i) (zfNat m) :=
    (apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hxd)) hwt).trans
      (apply_eq_of_mem (isFunction_of_isFunc hxd) hw).symm
  exact ⟨fun hp ↦ hval_eq ▸ (ZFSet.mem_sep.mp hp).2.2 t ht_a hj_dom,
    fun hn ↦ hval_eq ▸ (ZFSet.mem_sep.mp hn).2.2 t ht_a hj_dom⟩

/-- Any set evaluated by `HasEval W X (zfNat n) C A` is a subset of `tuples W X (zfNat n)`. -/
private theorem hasEval_sub_tuples {W : Set ZFSet.{u}} [TransitiveModel W]
    {X C A : ZFSet.{u}} {n : ℕ} (h : HasEval W X (zfNat n) C A) :
    A ⊆ tuples W X (zfNat n) := by
  rcases h with ⟨_, _, E, _, _, _, _, _, ⟨_, _, _, _, _, hnode⟩, hd0, hEA⟩
  rw [← hEA]
  rcases hnode ∅ hd0 with ⟨_, _, _, _, _, _, -, he⟩ | ⟨-, -, -, he⟩ | ⟨-, -, he⟩
  · rw [he]; exact ZFSet.sep_subset
  · rw [he]; exact fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1
  · rw [he]; exact ZFSet.sep_subset

/-- `gDot P.P P.one ∈ N` whenever `P.P, P.one ∈ N ≺ H(θ)^M`. -/
private theorem gDot_mem_N_bm {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N : ZFSet.{u}} (P : ForcingPoset M)
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hPN : P.P ∈ N) (h1N : P.one ∈ N) (h0N : (∅ : ZFSet.{u}) ∈ N) :
    gDot P.P P.one ∈ N := by
  let H := heredCardLtIn M θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH := hEl.1 hPN; have h1H := hEl.1 h1N
  have hg_sub : gDot P.P P.one ⊆ H := fun z hz ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_gDot.mp hz
    have hpH := hH _ hPH hp
    exact pair_mem_heredCardLtIn hθM hθReg hωθ
      (check_mem_heredCardLtIn hθM hθReg hωθ h1H hpH) hpH
  have hgH : gDot P.P P.one ∈ H := by
    have hgdM : gDot P.P P.one ∈ M := gDot_mem P
    obtain ⟨_, κ, hκθ, hinjP⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hPH
    have hPtc : P.P ⊆ tc P.P := subset_tc P.P
    have hproj : HasInjectionIn M (gDot P.P P.one) P.P := by
      let f := ZFSet.sep (fun z ↦ ∃ a ∈ gDot P.P P.one, ∃ p ∈ P.P,
          z = ZFSet.pair a p ∧ ∀ w ∈ gDot P.P P.one, w = a →
            ∃ c ∈ M, w = ZFSet.pair c p) (ZFSet.prod (gDot P.P P.one) P.P)
      have hfm : f ∈ M := by
        have _ := hgdM; have _ := P.P_mem
        exact sep_mem_of_definable (by zfdef) (prod_mem hgdM P.P_mem)
      refine ⟨f, hfm, ⟨ZFSet.sep_subset, fun a ha ↦ ?_⟩, fun a₁ _ a₂ _ p _ h1 h2 ↦ ?_⟩
      · obtain ⟨p, hp, he⟩ := mem_gDot.mp ha
        refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩, a, ha, p, hp, rfl,
          fun _ _ hw ↦ ⟨check P.one p,
            check_mem P.one_mem (TransitiveModel.trans P.P_mem hp), hw.trans he⟩⟩,
          fun p' hp' ↦ ?_⟩
        obtain ⟨_, _, _, p'', _, he1, hall⟩ := ZFSet.mem_sep.mp hp'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
        obtain ⟨c, -, he'⟩ := hall _ ha rfl
        exact (ZFSet.pair_inj.mp (he'.symm.trans he)).2
      · obtain ⟨_, _, ha₁, p₁, _, hf1, hall1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, ha₂, p₂, _, hf2, hall2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hf1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hf2
        obtain ⟨c₁, -, he1⟩ := hall1 _ ha₁ rfl
        obtain ⟨c₂, -, he2⟩ := hall2 _ ha₂ rfl
        obtain ⟨q₁, _, hq1⟩ := mem_gDot.mp ha₁
        obtain ⟨q₂, _, hq2⟩ := mem_gDot.mp ha₂
        have hp1 : q₁ = p := (ZFSet.pair_inj.mp (hq1.symm.trans he1)).2
        have hp2 : q₂ = p := (ZFSet.pair_inj.mp (hq2.symm.trans he2)).2
        rw [hq1, hq2, hp1, hp2]
    exact mem_heredCardLtIn_of_subset hθM hθReg hωθ hgdM hg_sub
      ⟨κ, hκθ, hasInjectionIn_trans hgdM P.P_mem (TransitiveModel.trans hθM hκθ) hproj
        (hasInjectionIn_trans P.P_mem (tc_mem P.P_mem) (TransitiveModel.trans hθM hκθ)
          (hasInjectionIn_of_subset P.P_mem hPtc) hinjP)⟩
  obtain ⟨φc, hφc⟩ := Tools.exists_formula_check_H (M := M)
  have huniq : ∀ G ∈ H,
      (∀ z ∈ H, z ∈ G ↔ ∃ p ∈ P.P, ∃ ck ∈ H, ck = check P.one p ∧ z = ZFSet.pair ck p) →
      G = gDot P.P P.one := fun G hGH hiff ↦
    ZFSet.ext fun z ↦ by
      by_cases hz : z ∈ H
      · rw [hiff z hz, mem_gDot]
        exact ⟨fun ⟨p, hp, _, _, hck, he⟩ ↦ ⟨p, hp, hck ▸ he⟩,
          fun ⟨p, hp, he⟩ ↦ ⟨p, hp, check P.one p,
            check_mem_heredCardLtIn hθM hθReg hωθ h1H (hH _ hPH hp), rfl, he⟩⟩
      · exact ⟨fun h ↦ (hz (hH _ hGH h)).elim, fun h ↦ (hz (hH _ hgH h)).elim⟩
  have hφc_r : HThetaFormula M θ fun ρ ↦ check (ρ 5) (ρ 1) = ρ 0 :=
    ⟨φc.reindex fun | 0 => 5 | 1 => 1 | 2 => 0 | _ => 0, fun ρ hρ ↦ by
      rw [realize_reindex]
      exact (hφc hθM hθReg hωθ (hρ 5) (hρ 1) (hρ 0)
        (ρ ∘ fun | 0 => 5 | 1 => 1 | 2 => 0 | _ => 0) rfl rfl rfl
        (fun i ↦ by
          dsimp only [Function.comp_apply]
          match i with
          | 0 => exact hρ 5 | 1 => exact hρ 1 | 2 => exact hρ 0 | _ + 3 => exact hρ 0)).trans
        eq_comm⟩
  have hfm_ck : HThetaFormula M θ fun ρ ↦
      ∀ z ∈ H, z ∈ ρ 0 ↔ ∃ p ∈ ρ 1, ∃ ck ∈ H, check (ρ 2) p = ck ∧ z = ZFSet.pair ck p :=
    HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (HThetaFormula.bex hθM hθReg.1 2
        (HThetaFormula.ex
          (hφc_r.and (HThetaFormula.eq (HThetaTerm.var 2)
            (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)))))))
  obtain ⟨G, hGN, hGR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm_ck
    (l := [P.P, P.one]) (by simp [hPN, h1N]) ⟨∅, h0N⟩
    ⟨gDot P.P P.one, hgH, fun z _ ↦ by
      change z ∈ gDot P.P P.one ↔ ∃ p ∈ P.P, ∃ ck ∈ H, check P.one p = ck ∧ z = ZFSet.pair ck p
      rw [mem_gDot]
      exact ⟨fun ⟨p, hp, he⟩ ↦ ⟨p, hp, check P.one p,
          check_mem_heredCardLtIn hθM hθReg hωθ h1H (hH _ hPH hp), rfl, he⟩,
        fun ⟨p, hp, _, _, hck, he⟩ ↦ ⟨p, hp, hck.symm ▸ he⟩⟩⟩
  exact (huniq G (hEl.1 hGN) fun z hz ↦ (hGR z hz).trans
    (exists_congr fun p ↦ and_congr_right fun _ ↦
      exists_congr fun ck ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ eq_comm)) ▸ hGN

/-- Helper: `padRight` preserves `On` against `concatTuple`. -/
private theorem on_concat_padRight_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {X : ZFSet.{u}} (hX : X ∈ M) {n k : ℕ} {x y a : ZFSet.{u}}
    (hx : x ∈ tuples M X (zfNat n)) (hy : y ∈ tuples M X (zfNat k))
    (_ha : a ∈ (extraZeroLift s c n).P) :
    On (zfNat (n + k)) (concatTuple n k x y) (padRight n k a) ↔ On (zfNat n) x a := by
  have hxf := (mem_tuples hX (zfNat_mem_omega n)).mp hx
  have hyf := (mem_tuples hX (zfNat_mem_omega k)).mp hy
  have hct_eq : ∀ j : Fin (n + k),
      apply (concatTuple n k x y) (zfNat j.val) =
        if h : j.val < n then apply x (zfNat j.val) else apply y (zfNat (j.val - n)) := fun j ↦ by
    unfold concatTuple
    exact tuple_apply (f := fun r : Fin (n + k) ↦
      if r.val < n then apply x (zfNat r.val) else apply y (zfNat (r.val - n))) j
  have hpr_eq : ∀ j : Fin (n + k),
      apply (padRight n k a) (zfNat j.val) =
        if j.val < n then apply a (zfNat j.val) else rndBinSeqs := fun j ↦ by
    unfold padRight
    exact tuple_apply (f := fun r : Fin (n + k) ↦
      if r.val < n then apply a (zfNat r.val) else rndBinSeqs) j
  constructor
  · intro hon i hi
    obtain ⟨j, rfl⟩ := index_cases hi
    have h1 := hon (zfNat j.val) (index_mem ⟨j.val, by omega⟩)
    rw [hct_eq ⟨j.val, by omega⟩, hpr_eq ⟨j.val, by omega⟩,
      dite_eq_left j.isLt, ite_eq_left j.isLt] at h1
    exact h1
  · intro hon i hi
    obtain ⟨j, rfl⟩ := index_cases hi
    rw [hct_eq j, hpr_eq j]
    by_cases hlt : j.val < n
    · rw [dite_eq_left hlt, ite_eq_left hlt]; exact hon (zfNat j.val) (index_mem ⟨j.val, hlt⟩)
    · rw [dite_eq_right hlt, ite_eq_right hlt]; intro t ht _; exact ht

/-- Helper: `val G₁ (iterZName S n)` is in `tuples (s.middle.extend Pₙ hG₁).carrier`. -/
private theorem iterZName_mem_tuples_raw {S : RemapStageData s c P_tag δ} (n : ℕ)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters n).poset G₁) :
    val (CaptureTheta.roFilter (S.iters n).poset G₁) (iterZName S n) ∈
      tuples (s.middle.extend (S.iters n).poset hG₁).carrier
        (cantorRealsIn (s.middle.extend (S.iters n).poset hG₁).carrier) (zfNat n) := by
  have ⟨hH₁, hW₁⟩ := Tools.ro_generic_of hG₁
  have h := iterZName_mem_tuples S n hH₁
  have hc : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] {z : ZFSet.{u}},
      V₁ = V₂ → z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat n) →
      z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat n) := by
    rintro _ _ _ _ _ rfl; exact id
  exact hc hW₁ h

/-- Helper: `a ∈ (baseEmbedIter S n).preimage G₁` implies `On (zfNat n) z_n a`. -/
private theorem on_iterZName_of_preimage {S : RemapStageData s c P_tag δ} (n : ℕ)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters n).poset G₁)
    {a : ZFSet.{u}} (ha : a ∈ (baseEmbedIter S n).preimage G₁) :
    CaptureVertices.On (zfNat n)
      (val (CaptureTheta.roFilter (S.iters n).poset G₁) (iterZName S n)) a := by
  intro i hi
  have hGb := generic_down_ground ((baseEmbedIter S n).preimage_isGeneric hG₁)
  rw [val_iterZName S n hG₁]
  change InTreeBody (apply (val ((baseEmbedIter S n).preimage G₁) (sacksTupleName c n)) i)
    (apply a i)
  rw [apply_val_sacksTupleName c hGb hi]
  exact inTreeBody_of_generic c hGb hi ha

/-! ### 2. `goodCodeDec_reads_full` and `nonpos_of_no_generic` -/

set_option linter.longDeclaration false in
/-- Any `GoodCodeDec` witness for `q` below `p₀ ∈ G₀` reads `q` in every full
`Pₙ`-generic extension `G₁` projecting to `G₀`. -/
theorem goodCodeDec_reads_full {S : RemapStageData s c P_tag δ}
    {n : ℕ} {q p₀ C_nice rk_nice Hpos Hneg : ZFSet.{u}}
    (hqP : q ∈ (S.iters (0 + n)).poset.P)
    (hCm : C_nice ∈ s.middle.carrier) (hrkm : rk_nice ∈ s.middle.carrier)
    (hHpm : Hpos ∈ s.middle.carrier) (hHnm : Hneg ∈ s.middle.carrier)
    (hGood : GoodCodeDec s c δ (S.emb 0 n) (0 + n) q p₀ C_nice rk_nice Hpos Hneg)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) (hp₀G : p₀ ∈ G₀) :
    let P₀ : ForcingPoset s.middle.carrier := (S.iters 0).poset
    let Pₙ : ForcingPoset s.middle.carrier := (S.iters (0 + n)).poset
    let W₀ := (s.middle.extend P₀ hG₀).carrier
    let C := evalNicePair G₀ (codeBase (zfNat (0 + n))) C_nice
    C ∈ W₀ ∧ C ⊆ codeBase (zfNat (0 + n)) ∧
    (∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + n)) C A) ∧
    ∀ G₁, ∀ hG₁ : IsGeneric Pₙ G₁, (S.emb 0 n).preimage G₁ = G₀ →
      (q ∈ G₁ ↔ evalCodeOn (s.middle.extend Pₙ hG₁).carrier (0 + n) C
        (val (CaptureTheta.roFilter Pₙ G₁) (iterZName S (0 + n)))) := by
  intro P₀ Pₙ W₀ C
  let M := s.middle.carrier
  let emb : CompleteEmbedding P₀ Pₙ := S.emb 0 n
  have hcb_M : codeBase.{u} (zfNat (0 + n)) ∈ M :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))
  have hCm_W₀ : C ∈ W₀ := evalNicePair_mem_ext hG₀ hcb_M hCm
  obtain ⟨A, hAm, hEv⟩ := hasEval_of_isCodeRankNice hG₀ hp₀G hCm hrkm hGood.1
  refine ⟨hCm_W₀, ZFSet.sep_subset, ⟨A, hAm, hEv⟩, fun G₁ hG₁ hpre ↦ ?_⟩
  let W₁ := (s.middle.extend Pₙ hG₁).carrier
  have hW₀₁ : W₀ ⊆ W₁ := by
    have h1 : (s.middle.extend P₀ (emb.preimage_isGeneric hG₁)).carrier ⊆ W₁ :=
      fun _ hz ↦ CompleteEmbedding.genericExtension_subset emb G₁ hz
    have aux : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P₀ G'), G' = G₀ →
        (s.middle.extend P₀ hG').carrier ⊆ W₁ → W₀ ⊆ W₁ := by
      rintro G' hG' rfl h; exact h
    exact aux (emb.preimage_isGeneric hG₁) hpre h1
  let y := val (CaptureTheta.roFilter Pₙ G₁) (iterZName S (0 + n))
  have hy_W₁ : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat (0 + n)) :=
    iterZName_mem_tuples_raw (0 + n) hG₁
  obtain ⟨A₁, -, hEv₁⟩ := hasEval_cantor_lift hW₀₁ hCm_W₀ hEv
  rw [evalCodeOn_iff_of_hasEval hEv₁]
  obtain ⟨_, _, E, _, α, _, rk, _, hce, hd0, hEA⟩ := hEv₁
  have hval_base : ∀ {a u}, ZFSet.pair a u ∈ G₁ →
      CaptureVertices.On (zfNat (0 + n)) y a := fun {a u} hG ↦ by
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp (hG₁.subset hG)
    have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool δ := mem_pool.mpr (s.base.empty_valid δ)
    have ha0 : ZFSet.pair a ∅ ∈ G₁ :=
      hG₁.upward hG (ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩)
        ((S.iters (0 + n)).le_iff.mpr ⟨ha, hu, ha, h0_pool,
          (extraZeroLift s c (0 + n)).le_refl a ha,
          fun _ h ↦ by simp at h,
          fun _ h ↦ by simp at h⟩)
    have hpre_b : a ∈ (baseEmbedIter S (0 + n)).preimage G₁ :=
      ⟨ha, by rwa [apply_baseEmbedIter S (0 + n) ha]⟩
    exact on_iterZName_of_preimage (0 + n) hG₁ hpre_b
  have hG₀_wit : ∀ w ∈ C, ∃ p ∈ G₀, P₀.Le p p₀ ∧ ForcesInNice P₀ C_nice p w := fun w hw ↦ by
    obtain ⟨p, hpG, hFp⟩ := (mem_evalNicePair_iff_forcesInNice hG₀ hcb_M hCm hGood.1.2.1
      (ZFSet.sep_subset hw)).mp hw
    obtain ⟨p', hp'G, hp'p, hp'0⟩ := hG₀.directed hpG hp₀G
    exact ⟨p', hp'G, hp'0, hFp.mono (hG₀.subset hp'G) hp'p⟩
  have hG₀_emb : ∀ p ∈ G₀, apply emb.fn p ∈ G₁ := fun p hp ↦ by
    rw [← hpre] at hp; exact hp.2
  have hsound_t : ∀ β ∈ α, ∀ t ∈ dom E, apply rk t = β →
      ((∃ r ∈ G₁, ZFSet.pair t r ∈ Hpos) → y ∈ apply E t) ∧
      ((∃ r ∈ G₁, ZFSet.pair t r ∈ Hneg) → y ∉ apply E t) := by
    intro β; induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ t ht hrt
      have hC_sub_p : ∀ {s' l'}, ZFSet.pair s' l' ∈ C → s' ∈ finSeqs ZFSet.omega.{u} :=
        fun h ↦ (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)).1
      rcases hce.node t ht with ⟨i, hi, j, hj, k, hk, hCt, hbr⟩ |
          ⟨hCt, hd_s, hlt, hbr⟩ | ⟨hCt, hch, hbr⟩
      · have ht_fs : t ∈ finSeqs ZFSet.omega.{u} := hC_sub_p hCt
        obtain ⟨p, hpG, -, hFp⟩ := hG₀_wit _ hCt
        have hpG₁ := hG₀_emb p hpG
        have hleaf : ∀ {r : ZFSet.{u}}, r ∈ G₁ →
            (ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) →
            (ZFSet.pair t r ∈ Hpos → apply (apply y i) j = k) ∧
            (ZFSet.pair t r ∈ Hneg → apply (apply y i) j ≠ k) := fun {r} hrG hor ↦ by
          obtain ⟨r', hr'G, hr'r, hr'p⟩ := hG₁.directed hrG hpG₁
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hr'G)
          have hor' : ZFSet.pair t (ZFSet.pair a u) ∈ Hpos ∨
              ZFSet.pair t (ZFSet.pair a u) ∈ Hneg :=
            hor.elim (fun h ↦ .inl (hGood.2.1.pos_down t r _ h (hG₁.subset hr'G) hr'r))
              (fun h ↦ .inr (hGood.2.1.neg_down t r _ h (hG₁.subset hr'G) hr'r))
          have hln := hGood.2.1.leaf t ht_fs i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hr'G) hr'p hor'
          have hls := leaf_sound_bm (s := s) (c := c) (k := k) hi hj hy_W₁ (hval_base hr'G)
          exact ⟨fun hp ↦ hls.1 (hln.1 (hGood.2.1.pos_down t r _ hp (hG₁.subset hr'G) hr'r)),
            fun hn ↦ hls.2 (hln.2 (hGood.2.1.neg_down t r _ hn (hG₁.subset hr'G) hr'r))⟩
        exact ⟨fun ⟨r, hrG, hp⟩ ↦ by
            rw [hbr]; exact ZFSet.mem_sep.mpr ⟨hy_W₁, (hleaf hrG (.inl hp)).1 hp⟩,
          fun ⟨r, hrG, hn⟩ hm ↦ by
            rw [hbr] at hm; exact (hleaf hrG (.inr hn)).2 hn (ZFSet.mem_sep.mp hm).2⟩
      · have ht_fs : t ∈ finSeqs ZFSet.omega.{u} := hC_sub_p hCt
        obtain ⟨p, hpG, -, hFp⟩ := hG₀_wit _ hCt
        have hpG₁ := hG₀_emb p hpG
        have hlt' : apply rk (snocSeq t (zfNat 0)) ∈ β := hrt ▸ hlt
        have hih := ih (apply rk (snocSeq t (zfNat 0))) hlt'
          (hce.ord.isTransitive _ hβ hlt') (snocSeq t (zfNat 0)) hd_s rfl
        refine ⟨fun ⟨r, hrG, hp⟩ ↦ ?_, fun ⟨r, hrG, hn⟩ hm ↦ ?_⟩
        · obtain ⟨r', hr'G, hr'r, hr'p⟩ := hG₁.directed hrG hpG₁
          have hdn := (hGood.2.1.compl t ht_fs p (hG₀.subset hpG) hFp r'
            (hG₁.subset hr'G) hr'p).1 (hGood.2.1.pos_down t r r' hp (hG₁.subset hr'G) hr'r)
          rw [hbr]
          exact ZFSet.mem_sdiff.mpr ⟨hy_W₁, hih.2 ⟨r', hr'G, hdn⟩⟩
        · obtain ⟨r', hr'G, hr'r, hr'p⟩ := hG₁.directed hrG hpG₁
          have hdp := (hGood.2.1.compl t ht_fs p (hG₀.subset hpG) hFp r'
            (hG₁.subset hr'G) hr'p).2.1 (hGood.2.1.neg_down t r r' hn (hG₁.subset hr'G) hr'r)
          rw [hbr] at hm
          exact (ZFSet.mem_sdiff.mp hm).2 (hih.1 ⟨r', hr'G, hdp⟩)
      · have ht_fs : t ∈ finSeqs ZFSet.omega.{u} := hC_sub_p hCt
        obtain ⟨p, hpG, hp0le, hFp⟩ := hG₀_wit _ hCt
        have hpG₁ := hG₀_emb p hpG
        refine ⟨fun ⟨r, hrG, hp⟩ ↦ ?_, fun ⟨r, hrG, hn⟩ hm ↦ ?_⟩
        · obtain ⟨r', hr'G, hr'r, hr'p⟩ := hG₁.directed hrG hpG₁
          have hp' := hGood.2.1.pos_down t r r' hp (hG₁.subset hr'G) hr'r
          have hdu := (hGood.2.1.union t ht_fs p (hG₀.subset hpG) hFp r'
            (hG₁.subset hr'G) hr'p).1 hp'
          let D_u := ZFSet.sep (fun w ↦ ¬ Pₙ.Compat w r' ∨
            ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t k) w ∈ Hpos) Pₙ.P
          have hDu_m : D_u ∈ M := by
            have _ := Pₙ.P_mem; have _ := Pₙ.le_mem; have _ := hHpm
            have _ : r' ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hr'G)
            have _ : t ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht_fs
            have hle := CapturePatterns.le_def Pₙ
            have hsn := def_snocSeq (V := M)
            have hsnm : ∀ a ∈ M, ∀ b ∈ M, snocSeq a b ∈ M := fun _ ha _ hb ↦ snocSeq_mem ha hb
            have hd : Definable1 M fun w ↦ ¬ Pₙ.Compat w r' ∨
                ∃ k ∈ ZFSet.omega.{u}, ∃ s' ∈ M, s' = snocSeq t k ∧
                  ZFSet.pair s' w ∈ Hpos := by
              unfold ForcingPoset.Compat; zfdef [hle, hsn]
            exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ or_congr_right
              (exists_congr fun k ↦ and_congr_right fun hk ↦
                ⟨fun ⟨_, _, hs, hm⟩ ↦ hs ▸ hm,
                 fun hm ↦ ⟨snocSeq t k, hsnm t ‹_› k (TransitiveModel.trans omega_mem hk),
                   rfl, hm⟩⟩)) Pₙ.P_mem
          have hDu_d : Pₙ.IsDense D_u := fun w hw ↦ by
            by_cases hc : Pₙ.Compat w r'
            · obtain ⟨w₀, hw₀, hw₀w, hw₀r⟩ := hc
              obtain ⟨w', hw', hw'0, hwit⟩ := hdu w₀ hw₀ hw₀r
              exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', .inr hwit⟩, hw'0.trans hw₀w⟩
            · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hc⟩, Pₙ.le_refl w hw⟩
          obtain ⟨w, hwG, hwD⟩ := hG₁.meets_dense D_u hDu_m hDu_d
          obtain ⟨k, hk, hkw⟩ := (ZFSet.mem_sep.mp hwD).2.resolve_left
            (fun h ↦ h (hG₁.compat hwG hr'G))
          obtain ⟨ht', hlt⟩ := hch k hk
          have hlt' : apply rk (snocSeq t k) ∈ β := hrt ▸ hlt
          have hih := ih (apply rk (snocSeq t k)) hlt'
            (hce.ord.isTransitive _ hβ hlt') (snocSeq t k) ht' rfl
          rw [hbr]
          exact ZFSet.mem_sep.mpr ⟨hy_W₁, k, hk, hih.1 ⟨w, hwG, hkw⟩⟩
        · obtain ⟨r', hr'G, hr'r, hr'p⟩ := hG₁.directed hrG hpG₁
          have hn' := hGood.2.1.neg_down t r r' hn (hG₁.subset hr'G) hr'r
          have hno := (hGood.2.1.union t ht_fs p (hG₀.subset hpG) hFp r'
            (hG₁.subset hr'G) hr'p).2.2 hn'
          rw [hbr] at hm
          obtain ⟨_, k, hk, hyt'⟩ := ZFSet.mem_sep.mp hm
          obtain ⟨ht', hlt⟩ := hch k hk
          have hlt' : apply rk (snocSeq t k) ∈ β := hrt ▸ hlt
          let Dc := ZFSet.sep (fun w ↦ ¬ Pₙ.Compat w r' ∨
              (Pₙ.Le w r' ∧ (ZFSet.pair (snocSeq t k) w ∈ Hpos ∨
                ZFSet.pair (snocSeq t k) w ∈ Hneg))) Pₙ.P
          have hdu_c : Pₙ.IsDense Dc := fun w hw ↦ by
            by_cases hc : Pₙ.Compat w r'
            · obtain ⟨w₀, hw₀, hw₀w, hw₀r⟩ := hc
              obtain ⟨w', hw', hw'0, hor⟩ := hGood.2.1.dense_union_child t ht_fs r'
                (hG₁.subset hr'G) (.inr hn') k hk p (hG₀.subset hpG)
                hp0le hr'p hFp w₀ hw₀ hw₀r
              exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', .inr ⟨hw'0.trans hw₀r, hor⟩⟩, hw'0.trans hw₀w⟩
            · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hc⟩, Pₙ.le_refl w hw⟩
          have hDc_m : Dc ∈ M := by
            have _ := Pₙ.P_mem; have _ := Pₙ.le_mem; have _ := hHpm; have _ := hHnm
            have _ : r' ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hr'G)
            have _ : snocSeq t k ∈ M := snocSeq_mem
              (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht_fs)
              (TransitiveModel.trans omega_mem hk)
            have hle := CapturePatterns.le_def Pₙ
            have hdef_c : Definable1 M fun w ↦
                ¬ (∃ z ∈ Pₙ.P, Pₙ.Le z w ∧ Pₙ.Le z r') ∨
                (Pₙ.Le w r' ∧ (ZFSet.pair (snocSeq t k) w ∈ Hpos ∨
                  ZFSet.pair (snocSeq t k) w ∈ Hneg)) := by zfdef [hle]
            exact sep_mem_of_definable hdef_c Pₙ.P_mem
          obtain ⟨w, hwG, hwD⟩ := hG₁.meets_dense Dc hDc_m hdu_c
          obtain ⟨hwr', hor⟩ := (ZFSet.mem_sep.mp hwD).2.resolve_left
            (fun h ↦ h (hG₁.compat hwG hr'G))
          have hw_neg : ZFSet.pair (snocSeq t k) w ∈ Hneg :=
            hor.resolve_left (hno k hk w (hG₁.subset hwG) hwr')
          exact (ih (apply rk (snocSeq t k)) hlt'
            (hce.ord.isTransitive _ hβ hlt') (snocSeq t k) ht' rfl).2
            ⟨w, hwG, hw_neg⟩ hyt'
  rw [← hEA]
  have hp₀_G₁ : apply emb.fn p₀ ∈ G₁ := hG₀_emb p₀ hp₀G
  have hroot := hsound_t (apply rk ∅) (hce.rank_mem ∅ hd0) ∅ hd0 rfl
  have hdec_root : ∀ {r₀ : ZFSet.{u}}, r₀ ∈ G₁ → Pₙ.Le r₀ (apply emb.fn p₀) →
      ∃ w ∈ G₁, Pₙ.Le w r₀ ∧ (ZFSet.pair ∅ w ∈ Hpos ∨ ZFSet.pair ∅ w ∈ Hneg) :=
    fun {r₀} hr₀G hr₀p ↦ by
      let Dr := ZFSet.sep (fun w ↦ ¬ Pₙ.Compat w r₀ ∨
        (Pₙ.Le w r₀ ∧ (ZFSet.pair ∅ w ∈ Hpos ∨ ZFSet.pair ∅ w ∈ Hneg))) Pₙ.P
      have hDr : Pₙ.IsDense Dr := fun w hw ↦ by
        by_cases hc : Pₙ.Compat w r₀
        · obtain ⟨z, hz, hzw, hz0⟩ := hc
          obtain ⟨z', hz', hz'z, hor'⟩ := hGood.2.1.dense_root z hz (hz0.trans hr₀p)
          exact ⟨z', ZFSet.mem_sep.mpr ⟨hz', .inr ⟨hz'z.trans hz0, hor'⟩⟩, hz'z.trans hzw⟩
        · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hc⟩, Pₙ.le_refl w hw⟩
      have hDr_m : Dr ∈ M := by
        have _ := Pₙ.P_mem; have _ := Pₙ.le_mem; have _ := hHpm; have _ := hHnm
        have _ : r₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hr₀G)
        have _ : (∅ : ZFSet.{u}) ∈ M := empty_mem M
        have hle := CapturePatterns.le_def Pₙ
        have hdef_r : Definable1 M fun w ↦
            ¬ (∃ z ∈ Pₙ.P, Pₙ.Le z w ∧ Pₙ.Le z r₀) ∨
            (Pₙ.Le w r₀ ∧ (ZFSet.pair ∅ w ∈ Hpos ∨ ZFSet.pair ∅ w ∈ Hneg)) := by zfdef [hle]
        exact sep_mem_of_definable hdef_r Pₙ.P_mem
      obtain ⟨w, hwG, hwD⟩ := hG₁.meets_dense Dr hDr_m hDr
      exact ⟨w, hwG, (ZFSet.mem_sep.mp hwD).2.resolve_left (fun h ↦ h (hG₁.compat hwG hr₀G))⟩
  constructor
  · intro hqG
    obtain ⟨r₀, hr₀G, hr₀q, hr₀p⟩ := hG₁.directed hqG hp₀_G₁
    obtain ⟨w, hwG, hw0, hor'⟩ := hdec_root hr₀G hr₀p
    exact hroot.1 ⟨w, hwG, hor'.resolve_right
      ((hGood.2.2 w (hG₁.subset hwG) (hw0.trans hr₀p)).1 (hw0.trans hr₀q))⟩
  · intro hyE
    by_contra hq_not
    let Dq := ZFSet.sep (fun w ↦ Pₙ.Le w q ∨ ¬ Pₙ.Compat w q) Pₙ.P
    have hDq : Pₙ.IsDense Dq := fun w hw ↦ by
      by_cases hc : Pₙ.Compat w q
      · obtain ⟨z, hz, hzw, hzq⟩ := hc
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inl hzq⟩, hzw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr hc⟩, Pₙ.le_refl w hw⟩
    have hDq_m : Dq ∈ M := by
      have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
      have _ : q ∈ M := TransitiveModel.trans Pₙ.P_mem hqP
      have hle := CapturePatterns.le_def Pₙ
      have hdef_q : Definable1 M fun w ↦ Pₙ.Le w q ∨ ¬ (∃ z ∈ Pₙ.P, Pₙ.Le z w ∧ Pₙ.Le z q) := by
        zfdef [hle]
      exact sep_mem_of_definable hdef_q Pₙ.P_mem
    obtain ⟨w₀, hw₀G, hw₀D⟩ := hG₁.meets_dense Dq hDq_m hDq
    have hnc : ¬ Pₙ.Compat w₀ q := (ZFSet.mem_sep.mp hw₀D).2.resolve_left fun hle ↦
      hq_not (hG₁.upward hw₀G hqP hle)
    obtain ⟨r₀, hr₀G, hr₀w, hr₀p⟩ := hG₁.directed hw₀G hp₀_G₁
    obtain ⟨w, hwG, hw0, hor'⟩ := hdec_root hr₀G hr₀p
    have hnc_w : ¬ Pₙ.Compat w q := fun ⟨z, hz, hzw, hzq⟩ ↦
      hnc ⟨z, hz, hzw.trans (hw0.trans hr₀w), hzq⟩
    exact hroot.2 ⟨w, hwG, hor'.resolve_left
      ((hGood.2.2 w (hG₁.subset hwG) (hw0.trans hr₀p)).2 hnc_w)⟩ hyE

/-- If no full `Pₙ`-generic projecting to `G₀` satisfies `evalCodeOn W₁ n C z_n`,
then the evaluation of `C` on `tuples W₀ c.X (zfNat n)` is non-positive in `W₀`. -/
theorem nonpos_of_no_generic {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {n : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {C A : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hEv : HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier) (zfNat (0 + n)) C A)
    (hno : ∀ G₁, ∀ hG₁ : IsGeneric (S.iters (0 + n)).poset G₁,
      (S.emb 0 n).preimage G₁ = G₀ →
      ¬ evalCodeOn (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier (0 + n) C
        (val (CaptureTheta.roFilter (S.iters (0 + n)).poset G₁) (iterZName S (0 + n)))) :
    ¬ Positive (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (0 + n))
      (A ∩ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (0 + n))) := by
  intro hpos
  let P₀ : ForcingPoset s.middle.carrier := (S.iters 0).poset
  let Pₙ : ForcingPoset s.middle.carrier := (S.iters (0 + n)).poset
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  have hXW₀ : c.X ∈ W₀ := subset_genericExtension P₀ hG₀.one_mem (s.ground_sub c.mem_X)
  have hXsubW₀ : c.X ⊆ cantorRealsIn W₀ := fun v hv ↦ by
    obtain ⟨hvm, hvf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hv)
    exact mem_cantorRealsIn.mpr ⟨subset_genericExtension P₀ hG₀.one_mem hvm, hvf⟩
  have htr : HasEval W₀ c.X (zfNat (0 + n)) C (A ∩ tuples W₀ c.X (zfNat (0 + n))) :=
    hasEval_trace hXW₀ hXsubW₀ hEv
  have hG₀r : IsGeneric (CaptureTheta.roPoset P₀) (CaptureTheta.roFilter P₀ G₀) :=
    (Tools.ro_generic_of hG₀).1
  have hW₀r : (s.middle.extend (CaptureTheta.roPoset P₀) hG₀r).carrier = W₀ :=
    (Tools.ro_generic_of hG₀).2
  have hc_pos : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
      (_ : V₁ = V₂),
      C ∈ V₁ → HasEval V₁ c.X (zfNat (0 + n)) C (A ∩ tuples V₁ c.X (zfNat (0 + n))) →
      Positive V₁ c.X (zfNat (0 + n)) (A ∩ tuples V₁ c.X (zfNat (0 + n))) →
      C ∈ V₂ ∧ HasEval V₂ c.X (zfNat (0 + n)) C (A ∩ tuples V₂ c.X (zfNat (0 + n))) ∧
      Positive V₂ c.X (zfNat (0 + n)) (A ∩ tuples V₂ c.X (zfNat (0 + n))) := by
    intro _ _ _ _ he; subst he; intro h1 h2 h3; exact ⟨h1, h2, h3⟩
  obtain ⟨hCr, htrr, hposr⟩ := hc_pos hW₀r.symm hCm htr hpos
  obtain ⟨r, hrQ, hrEv⟩ := R.code_pos_mem_quotient 0 n (CaptureTheta.roFilter P₀ G₀) hG₀r
    C (A ∩ tuples (s.middle.extend (CaptureTheta.roPoset P₀) hG₀r).carrier c.X (zfNat n))
    hCr (by simpa only [Nat.zero_add] using htrr) (by simpa only [Nat.zero_add] using hposr)
  obtain ⟨H₁, hH₁, hrH₁, hproj⟩ := exists_generic_of_mem_quotient
    (R.toReadTableTower.proj 0 n) hG₀r hrQ
  let G₁ := Tools.roPreFilter Pₙ H₁
  obtain ⟨hG₁, hH₁_eq, hW₁⟩ := Tools.roPreFilter_generic hH₁
  have hpre : (S.emb 0 n).preimage G₁ = G₀ := by
    have h0n : 0 + n = n := Nat.zero_add n
    have hG₁_n : IsGeneric (S.iters n).poset G₁ :=
      (congrArg (fun j ↦ IsGeneric (S.iters j).poset G₁) h0n).mp hG₁
    have hp := projImage_roFilter_eq S n hG₁_n
    have hHf : CaptureTheta.roFilter (S.iters n).poset G₁ = H₁ := by
      have aux : ∀ {a b : ℕ} (_ : a = b),
          CaptureTheta.roFilter (S.iters a).poset G₁ = H₁ →
          CaptureTheta.roFilter (S.iters b).poset G₁ = H₁ := by
        rintro _ _ rfl; exact id
      exact aux h0n hH₁_eq
    change CaptureTheta.projImage (CaptureTheta.roPoset P₀)
      (CaptureTheta.roProjGraph (S.emb 0 n))
      (CaptureTheta.roFilter (S.iters n).poset G₁) =
        CaptureTheta.roFilter P₀ ((S.emb 0 n).preimage G₁) at hp
    have hp' : CaptureTheta.roFilter P₀ G₀ =
        CaptureTheta.roFilter P₀ ((S.emb 0 n).preimage G₁) := by
      rw [← hproj, ← hHf]; exact hp
    have h1 := congrArg (Tools.roPreFilter P₀) hp'
    change Tools.roPreFilter P₀ (Tools.roFilter P₀ G₀) =
      Tools.roPreFilter P₀ (Tools.roFilter P₀ ((S.emb 0 n).preimage G₁)) at h1
    rw [Tools.roPreFilter_roFilter_eq hG₀,
      Tools.roPreFilter_roFilter_eq ((S.emb 0 n).preimage_isGeneric hG₁)] at h1
    exact h1.symm
  have hev := hrEv H₁ hH₁ hrH₁ hproj
  have hz_drop : dropFirst 0 n (val H₁ (iterZName S (0 + n))) =
      val H₁ (iterZName S (0 + n)) := by
    have hz_m := iterZName_mem_tuples S (0 + n) hH₁
    have hvf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (0 + n))).mp hz_m
    have hdf : ZFSet.IsFunc (zfNat n)
        (cantorRealsIn (s.middle.extend (CaptureTheta.roPoset Pₙ) hH₁).carrier)
        (dropFirst 0 n (val H₁ (iterZName S (0 + n)))) :=
      tuple_func fun i ↦ apply_mem_codomain hvf (index_mem ⟨0 + i.val, by omega⟩)
    refine func_ext hdf (by simpa only [Nat.zero_add] using hvf) fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    rw [show apply (dropFirst 0 n (val H₁ (iterZName S (0 + n)))) (zfNat j.val) =
        apply (val H₁ (iterZName S (0 + n))) (zfNat (0 + j.val)) from by
      unfold dropFirst; exact tuple_apply (f := fun r : Fin n ↦
        apply (val H₁ (iterZName S (0 + n))) (zfNat (0 + r.val))) j]
    simp only [Nat.zero_add]
  rw [hz_drop] at hev
  have hcast : ∀ {a b : ℕ} (_ : a = b) {V₁ V₂ : Set ZFSet.{u}}
      [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂)
      {H₁' H₂' : Set ZFSet.{u}} (_ : H₁' = H₂'),
      evalCodeOn V₁ b C (val H₁' (iterZName S a)) →
      evalCodeOn V₂ a C (val H₂' (iterZName S a)) := by
    rintro _ _ rfl _ _ _ _ rfl _ _ rfl h'; exact h'
  have hW₁' : (s.middle.extend (CaptureTheta.roPoset Pₙ) hH₁).carrier =
      (s.middle.extend Pₙ hG₁).carrier := hW₁
  have hH₁' : H₁ = Tools.roFilter Pₙ G₁ := hH₁_eq.symm
  exact hno G₁ hG₁ hpre (hcast (Nat.zero_add n) hW₁' hH₁' hev)

/-! ### 3. `indGenAt_of_towerRO` -/

set_option linter.longDeclaration false in
/-- Any `RemapStageData` carrying `TowerRO S` satisfies `IndGenAt S gm G₀ hG₀ V₀`
for every `V₀` (in particular, `V₀' = V₀` is preserved across Borel steps). -/
theorem indGenAt_of_towerRO {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmb0N : ∀ n, (S.emb 0 n).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (V₀ : ZFSet.{u}) :
    IndGenAt S gm G₀ hG₀ V₀ := by
  let M := s.middle.carrier
  let N := gm.middleSubmodel
  let P₀ : ForcingPoset M := (S.iters 0).poset
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  let N₀ := genericSubmodel P₀ N G₀
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have h1_0N := iter_one_mem_elem mp 0
  have h0N := empty_mem_N' mp
  have hsub_M0 : M ⊆ W₀ := subset_genericExtension P₀ hG₀.one_mem
  have hNW₀ : N ∈ W₀ := hsub_M0 mp.elem.1
  have hXM : c.X ∈ M := s.ground_sub c.mem_X
  have hXW₀ : c.X ∈ W₀ := hsub_M0 hXM
  have hXsubW₀ : c.X ⊆ cantorRealsIn W₀ := fun v hv ↦
    let ⟨hvm, hvf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hv)
    mem_cantorRealsIn.mpr ⟨hsub_M0 hvm, hvf⟩
  have hXN_N : c.X ∈ N := gm.M₀_subset_middleSubmodel (by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ) mp.X_mem
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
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
  have hsub_N0 : ∀ z ∈ N, z ∈ N₀ := fun z hz ↦
    (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr
      ⟨check P₀.one z, Tools.check_mem_N hθM hθReg hωθ hEl h1_0N hz,
        isName_check P₀.one_mem_P z, val_check hG₀.one_mem z⟩
  have hG₀N : IsElemGeneric P₀ N { p | p ∈ G₀ ∧ p ∈ N } :=
    elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0)
      (mp.iterP_mem 0) (mp.iterLe_mem 0) h1_0N hG₀
  have hgm : genericSet P₀ G₀ ∈ W₀ := genericSet_mem_genericExtension P₀ hG₀.toIsFilter
  intro n x hx hxd hxN _
  cases n with
  | zero =>
    refine ⟨{ p | p ∈ G₀ ∧ p ∈ N },
      ⟨ZFSet.sep (fun p ↦ p ∈ N) (genericSet P₀ G₀),
        sep_mem_of_definable (by zfdef) hgm, fun p ↦ by
          rw [ZFSet.mem_sep, mem_genericSet hG₀.subset]
          exact ⟨fun h ↦ h, fun h ↦ h⟩⟩,
      hG₀N, fun a ha _ ↦ ?_, fun p hpP hpN ↦ ?_⟩
    · have heq_a : a = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp ((c.forest.mem_power.mp ha).1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      subst heq_a
      exact ⟨fun _ i hi ↦ (ZFSet.notMem_empty i hi).elim, fun _ ↦ ⟨hG₀.one_mem, h1_0N⟩⟩
    · exact ⟨fun hpG ↦ ⟨p, ⟨hpG, hpN⟩, by
          rw [S.apply_emb_zero 0 hpP]; exact P₀.le_refl p hpP⟩,
        fun ⟨q, ⟨hqG, _⟩, hqp⟩ ↦ by
          rw [S.apply_emb_zero 0 hpP] at hqp; exact hG₀.upward hqG hpP hqp⟩
  | succ m =>
    let k := m + 1
    have hk : 0 < k := Nat.succ_pos m
    have h0k : 0 + k = k := Nat.zero_add k
    let Pₖ : ForcingPoset M := (S.iters (0 + k)).poset
    let emb : CompleteEmbedding P₀ Pₖ := S.emb 0 k
    have hP₀N := mp.iterP_mem 0
    have hL₀N := mp.iterLe_mem 0
    have hPₖN : Pₖ.P ∈ N := mp.iterP_mem (0 + k)
    have hLₖN : Pₖ.le ∈ N := mp.iterLe_mem (0 + k)
    have hEmbN : emb.fn ∈ N := hEmb0N k
    have hB₀N := mp.baseP_mem (0 + k)
    have hcbN : codeBase (zfNat (0 + k)) ∈ N :=
      codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + k)
    have hcbM : codeBase (zfNat (0 + k)) ∈ M :=
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hcbN)).1
    have hcbW₀ : codeBase (zfNat (0 + k)) ∈ W₀ := hsub_M0 hcbM
    have hnatN₀ : zfNat.{u} (0 + k) ∈ N₀ := hsub_N0 _
      (elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩ (zfNat_mem_omega (0 + k)))
    have hxW₀ : x ∈ tuples W₀ c.X (zfNat (0 + k)) := by
      have hx' : x ∈ tuples M c.X (zfNat (0 + k)) := by simpa only [h0k] using hx
      have ⟨h1, h2⟩ := (mem_tuples hXM (zfNat_mem_omega (0 + k))).mp hx'
      exact (mem_tuples hXW₀ (zfNat_mem_omega (0 + k))).mpr
        ⟨fun z hz ↦ by
          obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (h1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hv⟩, h2⟩
    have hxC : x ∈ tuples W₀ (cantorRealsIn W₀) (zfNat (0 + k)) :=
      tuples_sub_cantor_bm hXW₀ hXsubW₀ hxW₀
    have hTW₀_m : tuples W₀ c.X (zfNat (0 + k)) ∈ W₀ :=
      tuples_mem _ hXW₀ _ (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k)))
    have hTW₀_N₀ : tuples W₀ c.X (zfNat (0 + k)) ∈ N₀ := by
      have hXN0 : c.X ∈ N₀ := hsub_N0 _ hXN_N
      have hTH := subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hTW₀_m
        (finSeqs_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ (hEl₀.1 hXN0))
        (fun z hz ↦ mem_finSeqs.mpr ⟨zfNat (0 + k), zfNat_mem_omega (0 + k),
          (mem_tuples hXW₀ (zfNat_mem_omega (0 + k))).mp hz⟩)
      have hisF := HThetaFormula.app₃
        (Tools.htheta_of_pureDelta0 hθW₀ hθRegW₀.1 (Forcing.PureDelta0.isFunc 0 1 2))
        (HThetaTerm.var 3) (HThetaTerm.var 2) (HThetaTerm.var 0)
      have hfm : HThetaFormula W₀ θ fun ρ ↦
          ∀ y ∈ heredCardLtIn W₀ θ, y ∈ ρ 0 ↔ ZFSet.IsFunc (ρ 2) (ρ 1) y :=
        HThetaFormula.all (HThetaFormula.iff
          (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
          (hisF.of_iff fun _ _ ↦ Iff.rfl))
      obtain ⟨T', hT'N, hT'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm
        (l := [c.X, zfNat (0 + k)])
        (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl <;> assumption)
        ⟨zfNat (0 + k), hnatN₀⟩ ⟨tuples W₀ c.X (zfNat (0 + k)), hTH,
          fun y _ ↦ mem_tuples hXW₀ (zfNat_mem_omega (0 + k))⟩
      exact (ZFSet.ext fun y ↦ by
        by_cases hy : y ∈ heredCardLtIn W₀ θ
        · exact (hT'R y hy).trans (mem_tuples hXW₀ (zfNat_mem_omega (0 + k))).symm
        · exact ⟨fun h ↦ (hy (hH₀ _ (hEl₀.1 hT'N) h)).elim,
            fun h ↦ (hy (hH₀ _ hTH h)).elim⟩) ▸ hT'N
    -- Helper: any non-positive `A ∈ N₀` avoids `x`.
    have hnp_avoids : ∀ {A : ZFSet.{u}}, A ∈ N₀ →
        ¬ Positive W₀ c.X (zfNat (0 + k)) A → x ∉ A := fun {A} hAN₀ hnp hxA ↦ by
      obtain ⟨Bn, hBnN, hBn_is, hBn_eq⟩ := (mem_genericSubmodel_iff P₀ hG₀.one_mem).mp hAN₀
      exact avoids_nonpos_of_elem_ccc (S.cccs 0) hθM hθReg h1θ hEl
        hP₀N hL₀N h1_0N mp.pow_X_H hXN_N hG₀ hBnN hBn_is
        (by simpa only [h0k, hBn_eq] using hnp) hx hxd hxN (hBn_eq.symm ▸ hxA)
    -- Generalized implication helper: avoids needing `topCode`, `emptyCode`, `negCode`,
    -- or `rectCode` inside `N₀`.
    have hcode_imp_pred : ∀ {C₁ C₂ A₁ A₂ : ZFSet.{u}},
        C₁ ∈ W₀ → C₂ ∈ W₀ →
        HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + k)) C₁ A₁ →
        HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + k)) C₂ A₂ →
        (∃ P₁ P₂ : ZFSet.{u} → Prop,
          (∀ y ∈ tuples W₀ c.X (zfNat (0 + k)), y ∈ A₁ ↔ P₁ y) ∧
          (∀ y ∈ tuples W₀ c.X (zfNat (0 + k)), y ∈ A₂ ↔ P₂ y) ∧
          ZFSet.sep (fun y ↦ P₁ y ∧ ¬ P₂ y) (tuples W₀ c.X (zfNat (0 + k))) ∈ N₀) →
        (∀ G₁, ∀ hG₁ : IsGeneric Pₖ G₁, emb.preimage G₁ = G₀ →
          evalCodeOn (s.middle.extend Pₖ hG₁).carrier (0 + k) C₁
            (val (CaptureTheta.roFilter Pₖ G₁) (iterZName S (0 + k))) →
          evalCodeOn (s.middle.extend Pₖ hG₁).carrier (0 + k) C₂
            (val (CaptureTheta.roFilter Pₖ G₁) (iterZName S (0 + k)))) →
        evalCodeOn W₀ (0 + k) C₁ x → evalCodeOn W₀ (0 + k) C₂ x := by
      intro C₁ C₂ A₁ A₂ hC₁m hC₂m hE₁ hE₂ ⟨P₁, P₂, hP₁, hP₂, hAd_N₀⟩ himp hx1
      let Cd := pairInterCode W₀ (0 + k) C₁ (negCode C₂)
      let Ad := (A₁ ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat (0 + k)) \ A₂)) ∩
        tuples W₀ c.X (zfNat (0 + k))
      have hAd_eq : Ad = ZFSet.sep (fun y ↦ P₁ y ∧ ¬ P₂ y) (tuples W₀ c.X (zfNat (0 + k))) :=
        ZFSet.ext fun y ↦ by
          simp only [Ad, ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.mem_sep]
          constructor
          · rintro ⟨⟨h1, _, hn2⟩, hyT⟩
            exact ⟨hyT, (hP₁ y hyT).mp h1, fun hp2 ↦ hn2 ((hP₂ y hyT).mpr hp2)⟩
          · rintro ⟨hyT, hp1, hnp2⟩
            exact ⟨⟨(hP₁ y hyT).mpr hp1, tuples_sub_cantor_bm hXW₀ hXsubW₀ hyT,
              fun h2 ↦ hnp2 ((hP₂ y hyT).mp h2)⟩, hyT⟩
      have hCd_m : Cd ∈ W₀ := pairInterCode_mem_cs (0 + k) hC₁m (negCode_mem hC₂m)
      have hEd_c := hasEval_pairInterCode cantorRealsIn_mem hC₁m (negCode_mem hC₂m) hE₁
        (hasEval_negCode cantorRealsIn_mem hE₂)
      have hnp : ¬ Positive W₀ c.X (zfNat (0 + k)) Ad :=
        nonpos_of_no_generic R hG₀ hCd_m hEd_c fun G₁ hG₁ hpre hev ↦ by
          have hW₀₁ : W₀ ⊆ (s.middle.extend Pₖ hG₁).carrier := by
            have h1 : (s.middle.extend P₀ (emb.preimage_isGeneric hG₁)).carrier ⊆
                (s.middle.extend Pₖ hG₁).carrier :=
              fun _ hz ↦ CompleteEmbedding.genericExtension_subset emb G₁ hz
            have aux : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P₀ G'), G' = G₀ →
                (s.middle.extend P₀ hG').carrier ⊆ (s.middle.extend Pₖ hG₁).carrier →
                W₀ ⊆ (s.middle.extend Pₖ hG₁).carrier := by
              rintro _ _ rfl h; exact h
            exact aux (emb.preimage_isGeneric hG₁) hpre h1
          have ⟨h1, h2n⟩ := (evalCodeOn_pairInterCode_sub hW₀₁ (0 + k) hC₁m (negCode_mem hC₂m)
            hE₁ (hasEval_negCode cantorRealsIn_mem hE₂)).mp hev
          have h2 := himp G₁ hG₁ hpre h1
          obtain ⟨_, -, hE₂'⟩ := hasEval_cantor_lift hW₀₁ hC₂m hE₂
          rw [evalCodeOn_iff_of_hasEval (hasEval_negCode cantorRealsIn_mem hE₂'),
            ZFSet.mem_sdiff] at h2n
          exact h2n.2 ((evalCodeOn_iff_of_hasEval hE₂').mp h2)
      by_contra hx2
      have hx_in : x ∈ Ad := ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr
        ⟨(evalCodeOn_iff_of_hasEval hE₁).mp hx1,
         ZFSet.mem_sdiff.mpr ⟨hxC, fun h ↦ hx2 ((evalCodeOn_iff_of_hasEval hE₂).mpr h)⟩⟩, hxW₀⟩
      exact hnp_avoids (hAd_eq ▸ hAd_N₀) hnp hx_in
    have hpwr_iff : ∀ {C A : ZFSet.{u}},
        HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + k)) C A →
        ∀ y ∈ tuples W₀ c.X (zfNat (0 + k)),
          y ∈ A ↔ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C (zfNat (0 + k)) y (zfNat 1) :=
      fun {C A} hEv y hyT ↦ by
        have hAm : A ∈ W₀ := by
          obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hEA⟩ := hEv
          exact hEA ▸ apply_mem hEm (empty_mem _)
        have hyC := tuples_sub_cantor_bm hXW₀ hXsubW₀ hyT
        exact ⟨fun h ↦ pointwiseEvalRk_in_HTheta hθW₀ hθRegW₀ h1θW₀ hEv hyC ⟨A, hAm, hEv, h⟩,
          fun hp ↦ by
            obtain ⟨_, _, hEv0, hy0⟩ :=
              (evalCodeOn_iff_pointwiseEvalRk hEv hyC).mpr (pointwiseEvalRk_mono hHW₀ hp)
            exact (evalCodeOn_iff_of_hasEval hEv).mp ((evalCodeOn_iff_of_hasEval hEv0).mpr hy0)⟩
    have hsep_mem_N₀ : ∀ {P : ZFSet.{u} → Prop} {R : (ℕ → ZFSet.{u}) → Prop},
        HThetaFormula W₀ θ R →
        (l : List ZFSet.{u}) → (∀ z ∈ l, z ∈ N₀) →
        ZFSet.sep P (tuples W₀ c.X (zfNat (0 + k))) ∈ W₀ →
        (∀ y ∈ tuples W₀ c.X (zfNat (0 + k)), R (envCons y (envOfList l)) ↔ P y) →
        ZFSet.sep P (tuples W₀ c.X (zfNat (0 + k))) ∈ N₀ :=
      fun hR l hl hmem he ↦
        elem_sep_mem_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hTW₀_N₀ hR l hl hmem he
    have hpwr_N₀_imp : ∀ {C₁ C₂ A₁ A₂ : ZFSet.{u}},
        C₁ ∈ N₀ → C₂ ∈ N₀ →
        HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + k)) C₁ A₁ →
        HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + k)) C₂ A₂ →
        (∀ G₁, ∀ hG₁ : IsGeneric Pₖ G₁, emb.preimage G₁ = G₀ →
          evalCodeOn (s.middle.extend Pₖ hG₁).carrier (0 + k) C₁
            (val (CaptureTheta.roFilter Pₖ G₁) (iterZName S (0 + k))) →
          evalCodeOn (s.middle.extend Pₖ hG₁).carrier (0 + k) C₂
            (val (CaptureTheta.roFilter Pₖ G₁) (iterZName S (0 + k)))) →
        evalCodeOn W₀ (0 + k) C₁ x → evalCodeOn W₀ (0 + k) C₂ x := by
      intro C₁ C₂ A₁ A₂ hC₁N hC₂N hE₁ hE₂ himp hx1
      have hC₁m := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hC₁N)).1
      have hC₂m := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hC₂N)).1
      have hA₁m : A₁ ∈ W₀ := by
        obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hEA⟩ := hE₁
        exact hEA ▸ apply_mem hEm (empty_mem _)
      have hA₂m : A₂ ∈ W₀ := by
        obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hEA⟩ := hE₂
        exact hEA ▸ apply_mem hEm (empty_mem _)
      have hR := (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
        (HThetaTerm.var 1) (HThetaTerm.var 3) (HThetaTerm.var 0)
        (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)).and
        (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
        (HThetaTerm.var 2) (HThetaTerm.var 3) (HThetaTerm.var 0)
        (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)).not
      have hmem_s : ZFSet.sep (fun y ↦
          IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C₁ (zfNat (0 + k)) y (zfNat 1) ∧
          ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C₂ (zfNat (0 + k)) y (zfNat 1))
          (tuples W₀ c.X (zfNat (0 + k))) ∈ W₀ := by
        have heq : ZFSet.sep (fun y ↦
            IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C₁ (zfNat (0 + k)) y (zfNat 1) ∧
            ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C₂ (zfNat (0 + k)) y (zfNat 1))
            (tuples W₀ c.X (zfNat (0 + k))) = (A₁ \ A₂) ∩ tuples W₀ c.X (zfNat (0 + k)) :=
          ZFSet.ext fun y ↦ by
            simp only [ZFSet.mem_sep, ZFSet.mem_inter, ZFSet.mem_sdiff]
            constructor
            · rintro ⟨hyT, h1, h2⟩
              exact ⟨⟨(hpwr_iff hE₁ y hyT).mpr h1, fun ha ↦ h2 ((hpwr_iff hE₂ y hyT).mp ha)⟩, hyT⟩
            · rintro ⟨⟨h1, h2⟩, hyT⟩
              exact ⟨hyT, (hpwr_iff hE₁ y hyT).mp h1, fun hp ↦ h2 ((hpwr_iff hE₂ y hyT).mpr hp)⟩
        rw [heq]; exact inter_mem (sdiff_mem hA₁m hA₂m) hTW₀_m
      refine hcode_imp_pred hC₁m hC₂m hE₁ hE₂ ⟨_, _, hpwr_iff hE₁, hpwr_iff hE₂,
        hsep_mem_N₀ hR [C₁, C₂, zfNat (0 + k)]
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl <;> assumption)
          hmem_s fun _ _ ↦ Iff.rfl⟩ himp hx1
    -- Define `Gx` directly from `GoodCodeDec` witnesses in `N`.
    let Gx : Set ZFSet.{u} := { q | q ∈ Pₖ.P ∧ q ∈ N ∧
      ∃ p₀ ∈ N, p₀ ∈ G₀ ∧ ∃ C_nice ∈ N, ∃ rk_nice ∈ N, ∃ Hpos ∈ N, ∃ Hneg ∈ N,
        GoodCodeDec s c δ emb (0 + k) q p₀ C_nice rk_nice Hpos Hneg ∧
        evalCodeOn W₀ (0 + k) (evalNicePair G₀ (codeBase (zfNat (0 + k))) C_nice) x }
    -- Key equivalence: for ANY countable `B ∈ N` with `B ⊆ Pₖ.P`, `read_countable_set_name`
    -- yields a `P₀`-name `G_name ∈ N` reading `q ∈ Gx` uniformly across all `q ∈ B`.
    have hg_N₀ : val G₀ (gDot P₀.P P₀.one) ∈ N₀ :=
      (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr
        ⟨gDot P₀.P P₀.one, gDot_mem_N_bm P₀ hθM hθReg hωθ hEl hP₀N h1_0N h0N,
          isName_gDot P₀.one_mem_P, rfl⟩
    have hread_eq : ∀ {B : ZFSet.{u}}, B ∈ N → B ⊆ Pₖ.P → IsCountableIn M B →
        ∃ G_name ∈ N, IsName P₀.P G_name ∧
          ∀ q ∈ B,
            let Cq := ZFSet.sep (fun u ↦ ZFSet.pair q u ∈ val G₀ G_name)
              (codeBase (zfNat (0 + k)))
            Cq ∈ N₀ ∧ (∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + k)) Cq A) ∧
            (q ∈ Gx ↔ evalCodeOn W₀ (0 + k) Cq x) ∧
            (∀ G₁, ∀ hG₁ : IsGeneric Pₖ G₁, emb.preimage G₁ = G₀ →
              (q ∈ G₁ ↔ evalCodeOn (s.middle.extend Pₖ hG₁).carrier (0 + k) Cq
                (val (CaptureTheta.roFilter Pₖ G₁) (iterZName S (0 + k))))) := by
      intro B hBN hBsub hBcnt
      obtain ⟨G_name, hGnN, hGn_is, hspec⟩ := read_countable_set_name mp R h1_0N h0N hk
        hEmbN (hemb_appN k) hBN hBsub hBcnt hG₀
      have hBsubN : B ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hBN hBcnt
      refine ⟨G_name, hGnN, hGn_is, fun q hqB ↦ ?_⟩
      obtain ⟨hCqW₀, ⟨Aq, hAqm, hEvq⟩, -, hqG₁⟩ := hspec q hqB
      let Cq := ZFSet.sep (fun u ↦ ZFSet.pair q u ∈ val G₀ G_name) (codeBase (zfNat (0 + k)))
      have hCqN₀ : Cq ∈ N₀ := by
        have hGnN₀ : val G₀ G_name ∈ N₀ :=
          (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr ⟨G_name, hGnN, hGn_is, rfl⟩
        have hqN₀ : q ∈ N₀ := hsub_N0 _ (hBsubN hqB)
        have hcbN₀ : codeBase (zfNat (0 + k)) ∈ N₀ := hsub_N0 _ hcbN
        have hCqH := subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hCqW₀ (hEl₀.1 hcbN₀)
          ZFSet.sep_subset
        have hfm : HThetaFormula W₀ θ fun ρ ↦
            ∀ u ∈ heredCardLtIn W₀ θ, u ∈ ρ 0 ↔ u ∈ ρ 1 ∧ ZFSet.pair (ρ 2) u ∈ ρ 3 := by
          htheta_auto
        obtain ⟨C', hC'N, hC'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm
          (l := [codeBase (zfNat (0 + k)), q, val G₀ G_name])
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with h | h | h <;> rw [h]
              · exact hcbN₀
              · exact hqN₀
              · exact hGnN₀)
          ⟨∅, hsub_N0 _ h0N⟩ ⟨Cq, hCqH, fun u _ ↦ by
            change u ∈ Cq ↔ u ∈ codeBase (zfNat (0 + k)) ∧
              ZFSet.pair q u ∈ val G₀ G_name
            exact ZFSet.mem_sep⟩
        have hEq_C : C' = Cq := ZFSet.ext fun u ↦ by
          by_cases hu : u ∈ heredCardLtIn W₀ θ
          · have h1 := hC'R u hu
            change u ∈ C' ↔ u ∈ codeBase (zfNat (0 + k)) ∧
              ZFSet.pair q u ∈ val G₀ G_name at h1
            exact h1.trans (ZFSet.mem_sep (p := fun u ↦ ZFSet.pair q u ∈ val G₀ G_name)
              (x := codeBase (zfNat (0 + k)))).symm
          · exact ⟨fun h ↦ (hu (hH₀ _ (hEl₀.1 hC'N) h)).elim,
              fun h ↦ (hu (hH₀ _ hCqH h)).elim⟩
        exact hEq_C ▸ hC'N
      refine ⟨hCqN₀, ⟨Aq, hAqm, hEvq⟩, ?_, hqG₁⟩
      have heval_N₀ : ∀ {C_nice : ZFSet.{u}}, C_nice ∈ N →
          evalNicePair G₀ (codeBase (zfNat (0 + k))) C_nice ∈ N₀ := fun {C_nice} hCnN ↦ by
        let Cn_m := evalNicePair G₀ (codeBase (zfNat (0 + k))) C_nice
        have hCn_N₀ : C_nice ∈ N₀ := hsub_N0 _ hCnN
        have hcbN₀ : codeBase (zfNat (0 + k)) ∈ N₀ := hsub_N0 _ hcbN
        have hmem_g : ∀ w, w ∈ val G₀ (gDot P₀.P P₀.one) ↔ w ∈ G₀ := fun w ↦ by
          constructor
          · intro h; obtain ⟨σ, p, hσp, hpG, rfl⟩ := mem_val.mp h
            obtain ⟨p', _, heq⟩ := mem_gDot.mp hσp
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
            rwa [val_check hG₀.one_mem p]
          · intro hwG
            exact mem_val.mpr ⟨check P₀.one w, w, mem_gDot.mpr ⟨w, hG₀.subset hwG, rfl⟩,
              hwG, val_check hG₀.one_mem w⟩
        have hCn_W₀ : Cn_m ∈ W₀ :=
          evalNicePair_mem_ext hG₀ hcbM ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCnN)).1
        have hCnH := subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hCn_W₀ (hEl₀.1 hcbN₀)
          ZFSet.sep_subset
        have hfm : HThetaFormula W₀ θ fun ρ ↦
            ∀ u ∈ heredCardLtIn W₀ θ, u ∈ ρ 0 ↔
              u ∈ ρ 1 ∧ ∃ w ∈ ρ 2, ZFSet.pair u w ∈ ρ 3 := by htheta_auto
        obtain ⟨C', hC'N, hC'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm
          (l := [codeBase (zfNat (0 + k)), val G₀ (gDot P₀.P P₀.one), C_nice])
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with h | h | h <;> rw [h]
              · exact hcbN₀
              · exact hg_N₀
              · exact hCn_N₀)
          ⟨∅, hsub_N0 _ h0N⟩ ⟨Cn_m, hCnH, fun u _ ↦ by
            change u ∈ Cn_m ↔ u ∈ codeBase (zfNat (0 + k)) ∧
              ∃ w ∈ val G₀ (gDot P₀.P P₀.one), ZFSet.pair u w ∈ C_nice
            simp only [Cn_m, mem_evalNicePair, hmem_g]⟩
        exact (ZFSet.ext fun u ↦ by
          by_cases hu : u ∈ heredCardLtIn W₀ θ
          · have h1 := hC'R u hu
            change u ∈ C' ↔ u ∈ codeBase (zfNat (0 + k)) ∧
              ∃ w ∈ val G₀ (gDot P₀.P P₀.one), ZFSet.pair u w ∈ C_nice at h1
            exact h1.trans (Iff.symm (by
              rw [mem_evalNicePair]
              exact and_congr_right fun _ ↦ exists_congr fun w ↦
                and_congr_left fun _ ↦ (hmem_g w).symm))
          · exact ⟨fun h ↦ (hu (hH₀ _ (hEl₀.1 hC'N) h)).elim,
              fun h ↦ (hu (hH₀ _ hCnH h)).elim⟩) ▸ hC'N
      have hpair_iff : ∀ {p₀ C_nice rk_nice Hpos Hneg : ZFSet.{u}},
          p₀ ∈ G₀ → C_nice ∈ N → rk_nice ∈ N → Hpos ∈ N → Hneg ∈ N →
          GoodCodeDec s c δ emb (0 + k) q p₀ C_nice rk_nice Hpos Hneg →
          (evalCodeOn W₀ (0 + k) (evalNicePair G₀ (codeBase (zfNat (0 + k))) C_nice) x ↔
            evalCodeOn W₀ (0 + k) Cq x) := fun hp₀G hCnN hrkN hHpN hHnN hGood ↦ by
        obtain ⟨-, -, ⟨Ac, -, hEvc⟩, hread_c⟩ := goodCodeDec_reads_full (hBsub hqB)
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCnN)).1
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrkN)).1
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHpN)).1
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHnN)).1 hGood hG₀ hp₀G
        exact ⟨hpwr_N₀_imp (heval_N₀ hCnN) hCqN₀ hEvc hEvq fun G₁ hG₁ hpre h1 ↦
            (hqG₁ G₁ hG₁ hpre).mp ((hread_c G₁ hG₁ hpre).mpr h1),
          hpwr_N₀_imp hCqN₀ (heval_N₀ hCnN) hEvq hEvc fun G₁ hG₁ hpre h1 ↦
            (hread_c G₁ hG₁ hpre).mp ((hqG₁ G₁ hG₁ hpre).mpr h1)⟩
      exact ⟨fun ⟨_, _, _, _, hp₀G, _, hCnN, _, hrkN, _, hHpN, _, hHnN, hG, hev⟩ ↦
          (hpair_iff hp₀G hCnN hrkN hHpN hHnN hG).mp hev,
        fun hev ↦ by
          obtain ⟨p₀, hp₀N, hp₀G, C_n, hCnN, rk_n, hrkN, Hp, hHpN, Hn, hHnN, hG⟩ :=
            exists_goodCodeDec_in_N mp R h1_0N h0N hk hEmbN hG₀ (hBsub hqB) (hBsubN hqB)
          exact ⟨hBsub hqB, hBsubN hqB, p₀, hp₀N, hp₀G, C_n, hCnN, rk_n, hrkN,
            Hp, hHpN, Hn, hHnN, hG, (hpair_iff hp₀G hCnN hrkN hHpN hHnN hG).mpr hev⟩⟩
    -- Helper: `{q} ∈ N` and `{p, q} ∈ N`.
    have hsing_N : ∀ {q : ZFSet.{u}}, q ∈ N → ({q} : ZFSet.{u}) ∈ N := fun {q} hqN ↦ by
      have hH_s : ({q} : ZFSet.{u}) ∈ heredCardLtIn M θ := by
        have heq : ({q} : ZFSet.{u}) = ({q, q} : ZFSet.{u}) := ZFSet.ext fun z ↦ by
          simp [ZFSet.mem_singleton]
        rw [heq]; exact upair_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hqN) (hEl.1 hqN)
      have hfm : HThetaFormula M θ fun ρ ↦ ∀ z ∈ heredCardLtIn M θ, z ∈ ρ 0 ↔ z = ρ 1 := by
        htheta_auto
      obtain ⟨y, hyN, hyR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
        (l := [q])
        (by
          intro z hz
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rw [hz]; exact hqN)
        ⟨∅, h0N⟩ ⟨{q}, hH_s, fun z _ ↦ by
          change z ∈ {q} ↔ z = q
          exact ZFSet.mem_singleton⟩
      exact (ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ heredCardLtIn M θ
        · have h1 := hyR z hz
          change z ∈ y ↔ z = q at h1
          exact h1.trans ZFSet.mem_singleton.symm
        · exact ⟨fun h ↦ (hz (hH _ (hEl.1 hyN) h)).elim,
            fun h ↦ (hz (hH _ hH_s h)).elim⟩) ▸ hyN
    have hpair_N : ∀ {p q : ZFSet.{u}}, p ∈ N → q ∈ N →
        ({p, q} : ZFSet.{u}) ∈ N := fun {p q} hpN hqN ↦ by
      have hH_s : ({p, q} : ZFSet.{u}) ∈ heredCardLtIn M θ :=
        upair_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hpN) (hEl.1 hqN)
      have hfm : HThetaFormula M θ fun ρ ↦
          ∀ z ∈ heredCardLtIn M θ, z ∈ ρ 0 ↔ z = ρ 1 ∨ z = ρ 2 := by htheta_auto
      obtain ⟨y, hyN, hyR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
        (l := [p, q])
        (by
          intro z hz
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with h | h <;> rw [h]
          · exact hpN
          · exact hqN)
        ⟨∅, h0N⟩
        ⟨{p, q}, hH_s, fun z _ ↦ by
          change z ∈ ({p, q} : ZFSet.{u}) ↔ z = p ∨ z = q
          simp⟩
      exact (ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ heredCardLtIn M θ
        · have h1 := hyR z hz
          change z ∈ y ↔ z = p ∨ z = q at h1
          exact h1.trans
            ⟨fun h ↦ h.elim (fun h' ↦ ZFSet.mem_insert_iff.mpr (.inl h'))
               (fun h' ↦ ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_singleton.mpr h'))),
             fun h ↦ (ZFSet.mem_insert_iff.mp h).imp id ZFSet.mem_singleton.mp⟩
        · exact ⟨fun h ↦ (hz (hH _ (hEl.1 hyN) h)).elim,
            fun h ↦ (hz (hH _ hH_s h)).elim⟩) ▸ hyN
    -- Helper: for any countable maximal antichain `A ∈ N` of `Pₖ`, `∃ a ∈ A, a ∈ Gx`.
    have hhit_mac : ∀ {A : ZFSet.{u}}, A ∈ N → A ⊆ Pₖ.P → IsCountableIn M A →
        (∀ r ∈ Pₖ.P, ∃ a ∈ A, Pₖ.Compat r a) → ∃ a ∈ A, a ∈ Gx := by
      intro A hAN hAsub hAcnt hAmax
      obtain ⟨G_name, hGnN, hGn_is, hspec⟩ := hread_eq hAN hAsub hAcnt
      have hAN₀ : A ∈ N₀ := hsub_N0 _ hAN
      have hGnN₀ : val G₀ G_name ∈ N₀ :=
        (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr ⟨G_name, hGnN, hGn_is, rfl⟩
      have hcbN₀ : codeBase (zfNat (0 + k)) ∈ N₀ := hsub_N0 _ hcbN
      have hAm_M : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
      obtain (rfl | ⟨a₀, ha₀⟩) := ZFSet.eq_empty_or_nonempty A
      · obtain ⟨a, ha, -⟩ := hAmax Pₖ.one Pₖ.one_mem_P; exact (ZFSet.notMem_empty a ha).elim
      obtain ⟨f, hfm_f, hff, hfsurj⟩ :=
        ((isCountableIn_iff_empty_or_surj hAm_M).mp hAcnt).resolve_left
          (fun he ↦ ZFSet.notMem_empty a₀ (he ▸ ha₀))
      let C_of (a : ZFSet.{u}) :=
        ZFSet.sep (fun u ↦ ZFSet.pair a u ∈ val G₀ G_name) (codeBase (zfNat (0 + k)))
      let F := ZFSet.pairSep (fun j C ↦ C = C_of (apply f j))
        ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat (0 + k))))
      have hFm : F ∈ W₀ := by
        have _ := hsub_M0 hfm_f; have _ := hcbW₀
        have _ : val G₀ G_name ∈ W₀ := ⟨G_name,
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hGnN)).1, hGn_is, rfl⟩
        have hd : Definable2 W₀ fun j C ↦
            (∀ u ∈ C, u ∈ codeBase (zfNat (0 + k)) ∧
              ZFSet.pair (apply f j) u ∈ val G₀ G_name) ∧
            (∀ u ∈ codeBase (zfNat (0 + k)),
              ZFSet.pair (apply f j) u ∈ val G₀ G_name → u ∈ C) := by
          zfdef [def_app, app_mem]
        exact pairSep_mem (hd.of_iff fun ρ _ ↦ by
          change ((∀ u ∈ ρ 1, u ∈ codeBase (zfNat (0 + k)) ∧
              ZFSet.pair (apply f (ρ 0)) u ∈ val G₀ G_name) ∧
            (∀ u ∈ codeBase (zfNat (0 + k)),
              ZFSet.pair (apply f (ρ 0)) u ∈ val G₀ G_name → u ∈ ρ 1)) ↔
            ρ 1 = C_of (apply f (ρ 0))
          exact ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun u ↦
              ⟨fun hu ↦ ZFSet.mem_sep.mpr (h1 u hu),
               fun hu ↦ h2 u (ZFSet.mem_sep.mp hu).1 (ZFSet.mem_sep.mp hu).2⟩,
           fun he ↦ ⟨fun u hu ↦ by
               rw [he] at hu; exact ZFSet.mem_sep.mp hu,
             fun u h1 h2 ↦ by rw [he]; exact ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩⟩)
          omega_mem (powersetIn_mem hcbW₀)
      have hF_app : ∀ j ∈ ZFSet.omega.{u}, apply F j = C_of (apply f j) := fun j hj ↦ by
        have hCm : C_of (apply f j) ∈ W₀ :=
          ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp
            (hEl₀.1 (hspec _ (apply_mem_codomain hff hj)).1)).1
        have hF_fn : IsFunction F :=
          ⟨fun p hp ↦ by
            obtain ⟨j', _, C', _, rfl, _⟩ := (ZFSet.mem_sep.mp hp).2
            exact ⟨j', C', rfl⟩,
           fun _ _ _ h1 h2 ↦
            ((Filling.pair_mem_pairSep.mp h1).2.2).trans
              ((Filling.pair_mem_pairSep.mp h2).2.2).symm⟩
        exact apply_eq_of_mem hF_fn (Filling.pair_mem_pairSep.mpr ⟨hj,
            (mem_powersetIn hcbW₀).mpr ⟨hCm, ZFSet.sep_subset⟩, rfl⟩)
      have hsubF : ∀ j ∈ ZFSet.omega.{u}, apply F j ⊆ codeBase (zfNat (0 + k)) :=
        fun j hj ↦ by rw [hF_app j hj]; exact ZFSet.sep_subset
      have hEv_of : ∀ j ∈ ZFSet.omega.{u},
          ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + k)) (apply F j) B :=
        fun j hj ↦ by rw [hF_app j hj]; exact (hspec _ (apply_mem_codomain hff hj)).2.1
      have hTm := tuples_mem (V := W₀) _ cantorRealsIn_mem _
        (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k)))
      have hde := CaptureBorelStep.def_hasEval (V := W₀) cantorRealsIn_mem
        (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k)))
      have _ := hFm
      have hdef_sel : Definable2 W₀ fun j B ↦
          HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + k)) (apply F j) B := by
        zfdef [hde, def_app, app_mem]
      obtain ⟨B_fn, hBfn_m, -, hBfn_ev⟩ := exists_selector_of_definable
        omega_mem (powersetIn_mem hTm) hdef_sel
        fun j hj ↦ by
          obtain ⟨B, hBm, hEv⟩ := hEv_of j hj
          exact ⟨B, (mem_powersetIn hTm).mpr ⟨hBm, hasEval_sub_tuples hEv⟩, hEv⟩
      have hEv_u := hasEval_unionCode cantorRealsIn_mem hFm hsubF (fun j hj ↦ hBfn_ev j hj)
      let E_u := ZFSet.sep (fun z ↦ ∃ j ∈ ZFSet.omega.{u}, z ∈ apply B_fn j)
        (tuples W₀ (cantorRealsIn W₀) (zfNat (0 + k)))
      have hEu_iff : ∀ y ∈ tuples W₀ c.X (zfNat (0 + k)),
          y ∈ E_u ↔ ∃ a ∈ A, evalCodeOn W₀ (0 + k) (C_of a) y := fun y hyT ↦ by
        simp only [E_u, ZFSet.mem_sep, tuples_sub_cantor_bm hXW₀ hXsubW₀ hyT, true_and]
        exact ⟨fun ⟨j, hj, h⟩ ↦ ⟨apply f j, apply_mem_codomain hff hj, by
            rw [← hF_app j hj]; exact (evalCodeOn_iff_of_hasEval (hBfn_ev j hj)).mpr h⟩,
          fun ⟨a, haA, h⟩ ↦ by
            obtain ⟨j, hj, hfj⟩ := hfsurj a haA
            exact ⟨j, hj, (evalCodeOn_iff_of_hasEval (hBfn_ev j hj)).mp
              (by rw [hF_app j hj, apply_eq_of_mem (isFunction_of_isFunc hff) hfj]; exact h)⟩⟩
      let htop_ev := hasEval_topCode (V := W₀) cantorRealsIn_mem (by omega : 0 < 0 + k)
      have hmiss_N₀ : ZFSet.sep (fun y ↦ True ∧
          ¬ ∃ a ∈ A, evalCodeOn W₀ (0 + k) (C_of a) y) (tuples W₀ c.X (zfNat (0 + k))) ∈ N₀ := by
        have hfm : HThetaFormula W₀ θ fun ρ ↦
            ¬ ∃ a ∈ ρ 1, ∃ C ∈ heredCardLtIn W₀ θ,
              (∀ u ∈ heredCardLtIn W₀ θ, u ∈ C ↔ u ∈ ρ 3 ∧ ZFSet.pair a u ∈ ρ 2) ∧
              IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C (ρ 4) (ρ 0) (zfNat 1) :=
          (HThetaFormula.bex hθW₀ hθRegW₀.1 1 (HThetaFormula.ex
            (HThetaFormula.and
              (HThetaFormula.all (HThetaFormula.iff
                (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
                ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 6)).and
                  (HThetaFormula.mem (HThetaTerm.pair hθW₀ hθRegW₀ hωθ
                    (HThetaTerm.var 2) (HThetaTerm.var 0)) (HThetaTerm.var 5)))))
              (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
                (HThetaTerm.var 0) (HThetaTerm.var 6) (HThetaTerm.var 2)
                (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1))))).not
        have hmem_m : ZFSet.sep (fun y ↦ True ∧
            ¬ ∃ a ∈ A, evalCodeOn W₀ (0 + k) (C_of a) y) (tuples W₀ c.X (zfNat (0 + k))) ∈ W₀ := by
          have heq : ZFSet.sep (fun y ↦ True ∧
              ¬ ∃ a ∈ A, evalCodeOn W₀ (0 + k) (C_of a) y) (tuples W₀ c.X (zfNat (0 + k))) =
              ZFSet.sep (fun y ↦ ∀ j ∈ ZFSet.omega.{u}, y ∉ apply B_fn j)
                (tuples W₀ c.X (zfNat (0 + k))) := ZFSet.ext fun y ↦ by
            simp only [ZFSet.mem_sep, true_and]
            refine and_congr_right fun _ ↦ ⟨fun h j hj hy ↦ h ⟨apply f j,
                apply_mem_codomain hff hj, by
                  rw [← hF_app j hj]; exact (evalCodeOn_iff_of_hasEval (hBfn_ev j hj)).mpr hy⟩,
              fun h ⟨a, haA, hev⟩ ↦ by
                obtain ⟨j, hj, hfj⟩ := hfsurj a haA
                exact h j hj ((evalCodeOn_iff_of_hasEval (hBfn_ev j hj)).mp
                  (by rw [hF_app j hj, apply_eq_of_mem (isFunction_of_isFunc hff) hfj]; exact hev))⟩
          rw [heq]
          have _ := hBfn_m
          exact sep_mem_of_definable (by zfdef [def_app, app_mem]) hTW₀_m
        refine hsep_mem_N₀ hfm [A, val G₀ G_name, codeBase (zfNat (0 + k)), zfNat (0 + k)]
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with h | h | h | h <;> rw [h]
              · exact hAN₀
              · exact hGnN₀
              · exact hcbN₀
              · exact hnatN₀)
          hmem_m fun y hyT ↦ ?_
        change (¬ ∃ a ∈ A, ∃ C ∈ heredCardLtIn W₀ θ,
            (∀ u ∈ heredCardLtIn W₀ θ, u ∈ C ↔ u ∈ codeBase (zfNat (0 + k)) ∧
              ZFSet.pair a u ∈ val G₀ G_name) ∧
            IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } C (zfNat (0 + k)) y (zfNat 1)) ↔
          True ∧ ¬ ∃ a ∈ A, evalCodeOn W₀ (0 + k) (C_of a) y
        rw [true_and]
        refine not_congr (exists_congr fun a ↦ and_congr_right fun haA ↦ ?_)
        obtain ⟨hCaN₀, ⟨Ba, hBam, hEva⟩, -, -⟩ := hspec a haA
        have hyC := tuples_sub_cantor_bm hXW₀ hXsubW₀ hyT
        constructor
        · rintro ⟨C, hCH, hCiff, hpw⟩
          have hCeq : C = C_of a := ZFSet.ext fun u ↦ by
            by_cases hu : u ∈ heredCardLtIn W₀ θ
            · exact (hCiff u hu).trans (ZFSet.mem_sep (p := fun u ↦ ZFSet.pair a u ∈ val G₀ G_name)
                (x := codeBase (zfNat (0 + k)))).symm
            · exact ⟨fun h ↦ (hu (hH₀ _ hCH h)).elim,
                fun h ↦ (hu (hH₀ _ (hEl₀.1 hCaN₀) h)).elim⟩
          rw [hCeq] at hpw
          obtain ⟨_, _, hEv0, hy0⟩ :=
            (evalCodeOn_iff_pointwiseEvalRk hEva hyC).mpr (pointwiseEvalRk_mono hHW₀ hpw)
          exact (evalCodeOn_iff_of_hasEval hEv0).mpr hy0
        · intro hev
          exact ⟨C_of a, hEl₀.1 hCaN₀, fun _ _ ↦ ZFSet.mem_sep,
            pointwiseEvalRk_in_HTheta hθW₀ hθRegW₀ h1θW₀ hEva hyC
              ⟨Ba, hBam, hEva, (evalCodeOn_iff_of_hasEval hEva).mp hev⟩⟩
      have hhit_ev : evalCodeOn W₀ (0 + k) (unionCode (0 + k) F) x :=
        hcode_imp_pred (topCode_mem (0 + k)) (unionCode_mem (0 + k) hFm) htop_ev hEv_u
          ⟨fun _ ↦ True, fun y ↦ ∃ a ∈ A, evalCodeOn W₀ (0 + k) (C_of a) y,
            fun y hyT ↦ ⟨fun _ ↦ trivial, fun _ ↦ tuples_sub_cantor_bm hXW₀ hXsubW₀ hyT⟩,
            hEu_iff, hmiss_N₀⟩
          (fun G₁ hG₁ hpre _ ↦ by
            have hW₀₁ : W₀ ⊆ (s.middle.extend Pₖ hG₁).carrier := by
              have h1 : (s.middle.extend P₀ (emb.preimage_isGeneric hG₁)).carrier ⊆
                  (s.middle.extend Pₖ hG₁).carrier :=
                fun _ hz ↦ CompleteEmbedding.genericExtension_subset emb G₁ hz
              have aux : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P₀ G'), G' = G₀ →
                  (s.middle.extend P₀ hG').carrier ⊆ (s.middle.extend Pₖ hG₁).carrier →
                  W₀ ⊆ (s.middle.extend Pₖ hG₁).carrier := by
                rintro _ _ rfl h; exact h
              exact aux (emb.preimage_isGeneric hG₁) hpre h1
            have hDA : Pₖ.IsDense (ZFSet.sep (fun r ↦ ∃ a ∈ A, Pₖ.Le r a) Pₖ.P) := fun r hr ↦ by
              obtain ⟨a, haA, w, hw, hwr, hwa⟩ := hAmax r hr
              exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, haA, hwa⟩, hwr⟩
            have hDA_m : ZFSet.sep (fun r ↦ ∃ a ∈ A, Pₖ.Le r a) Pₖ.P ∈ M := by
              have _ := Pₖ.P_mem; have _ := Pₖ.le_mem; have _ := hAm_M
              have hle := CapturePatterns.le_def Pₖ
              exact sep_mem_of_definable (by zfdef [hle]) Pₖ.P_mem
            obtain ⟨w, hwG, hwD⟩ := hG₁.meets_dense _ hDA_m hDA
            obtain ⟨_, a, haA, hwa⟩ := ZFSet.mem_sep.mp hwD
            have hea := (hspec a haA).2.2.2 G₁ hG₁ hpre |>.mp (hG₁.upward hwG (hAsub haA) hwa)
            obtain ⟨j, hj, hfj⟩ := hfsurj a haA
            have hej : evalCodeOn (s.middle.extend Pₖ hG₁).carrier (0 + k) (apply F j)
                (val (CaptureTheta.roFilter Pₖ G₁) (iterZName S (0 + k))) := by
              rw [hF_app j hj, apply_eq_of_mem (isFunction_of_isFunc hff) hfj]; exact hea
            have hTm₁ := tuples_mem (V := (s.middle.extend Pₖ hG₁).carrier) _ cantorRealsIn_mem _
              (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k)))
            have hde₁ := CaptureBorelStep.def_hasEval (V := (s.middle.extend Pₖ hG₁).carrier)
              cantorRealsIn_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k)))
            have _ := hW₀₁ hFm
            have hdef_sel₁ : Definable2 (s.middle.extend Pₖ hG₁).carrier fun r B ↦
                HasEval (s.middle.extend Pₖ hG₁).carrier
                  (cantorRealsIn (s.middle.extend Pₖ hG₁).carrier) (zfNat (0 + k))
                  (apply F r) B := by
              zfdef [hde₁, def_app, app_mem]
            obtain ⟨B₁, -, -, hB₁_ev⟩ := exists_selector_of_definable
              omega_mem (powersetIn_mem hTm₁) hdef_sel₁
              fun r hr ↦ by
                obtain ⟨B, hBm, hE⟩ := hEv_of r hr
                obtain ⟨B', hB'm, hE'⟩ := hasEval_cantor_lift hW₀₁
                  (by rw [hF_app r hr]; exact ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp
                    (hEl₀.1 (hspec _ (apply_mem_codomain hff hr)).1)).1) hE
                exact ⟨B', (mem_powersetIn hTm₁).mpr ⟨hB'm, hasEval_sub_tuples hE'⟩, hE'⟩
            rw [evalCodeOn_iff_of_hasEval (hasEval_unionCode cantorRealsIn_mem (hW₀₁ hFm)
              hsubF (fun r hr ↦ hB₁_ev r hr)), ZFSet.mem_sep]
            exact ⟨iterZName_mem_tuples_raw (0 + k) hG₁, j, hj,
              (evalCodeOn_iff_of_hasEval (hB₁_ev j hj)).mp hej⟩)
          ((evalCodeOn_iff_of_hasEval htop_ev).mpr hxC)
      obtain ⟨a, haA, hea⟩ := (hEu_iff x hxW₀).mp ((evalCodeOn_iff_of_hasEval hEv_u).mp hhit_ev)
      exact ⟨a, haA, (hspec a haA).2.2.1.mpr hea⟩
    -- `Gx` is a set in `W₀`.
    have hGx_ext : ∃ g ∈ W₀, ∀ q, q ∈ g ↔ q ∈ Gx := by
      let H := heredCardLtIn M θ
      let lP : List ZFSet.{u} :=
        [P₀.P, P₀.le, Pₖ.P, Pₖ.le, emb.fn, (extraZeroLift s c (0 + k)).P, s.base.pool δ,
         finSeqs ZFSet.omega.{u}, codeBase (zfNat (0 + k)), codeLabel (zfNat (0 + k)), aleph1In M]
      have hlP_N : ∀ z ∈ lP, z ∈ N := by
        have hPoolN : s.base.pool δ ∈ N := by
          have heq : s.base.pool δ = ran Pₖ.P := ZFSet.ext fun u ↦ by
            rw [mem_ran]
            exact ⟨fun hu ↦ ⟨(extraZeroLift s c (0 + k)).one,
                ZFSet.pair_mem_prod.mpr ⟨(extraZeroLift s c (0 + k)).one_mem_P, hu⟩⟩,
              fun ⟨_, hz⟩ ↦ (ZFSet.pair_mem_prod.mp hz).2⟩
          rw [heq]
          obtain ⟨y, hyN, hyR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl
            (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.ran hθM hθReg.1 (HThetaTerm.var 1)))
            (l := [Pₖ.P])
            (by
              intro z hz
              simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rw [hz]; exact hPₖN)
            ⟨∅, h0N⟩
            ⟨ran Pₖ.P, ran_mem_heredCardLtIn_h hθM hθReg.1 (hEl.1 hPₖN), rfl⟩
          exact hyR ▸ hyN
        have hclN : codeLabel (zfNat (0 + k)) ∈ N := by
          have heq : codeLabel (zfNat (0 + k)) = ran (codeBase (zfNat (0 + k))) :=
            ZFSet.ext fun y ↦ by
              rw [mem_ran]
              exact ⟨fun hy ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hy⟩⟩,
                fun ⟨_, hz⟩ ↦ (ZFSet.pair_mem_prod.mp hz).2⟩
          rw [heq]
          obtain ⟨y, hyN, hyR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl
            (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.ran hθM hθReg.1 (HThetaTerm.var 1)))
            (l := [codeBase (zfNat (0 + k))])
            (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                exact hz ▸ hcbN) ⟨∅, h0N⟩
            ⟨ran (codeBase (zfNat (0 + k))),
              ran_mem_heredCardLtIn_h hθM hθReg.1 (hEl.1 hcbN), rfl⟩
          exact hyR ▸ hyN
        have hfsN : finSeqs ZFSet.omega.{u} ∈ N := by
          have hfc : HThetaFormula M θ (fun ρ ↦ ∃ m ∈ ρ 2, ZFSet.IsFunc m (ρ 2) (ρ 0)) := by
            htheta_auto
          obtain ⟨φ, hφ⟩ := hfc
          let ψ : ZFFormula := .all (.iff (.mem 0 1) φ)
          have hfsH := finSeqs_mem_heredCardLtIn hθM hθReg hωθ
            (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
          have huniq : ∀ F ∈ H,
              Realize { z | z ∈ H } ψ (envCons F (fun _ ↦ ZFSet.omega.{u})) ↔
                F = finSeqs ZFSet.omega.{u} := fun F hFH ↦ by
            simp only [ψ, realize_all, realize_iff, realize_mem, envCons_zero, envCons_succ]
            have hiff : ∀ z ∈ H, Realize { w | w ∈ H } φ
                (envCons z (envCons F (fun _ ↦ ZFSet.omega.{u}))) ↔
                z ∈ finSeqs ZFSet.omega.{u} := fun z hz ↦ by
              rw [hφ _ (fun i ↦ by rcases i with _ | _ | _ <;>
                first | exact hz | exact hFH | exact omega_mem_heredCardLtIn hθM hθReg.1 hωθ)]
              exact mem_finSeqs.symm
            exact ⟨fun h ↦ ZFSet.ext fun z ↦
                ⟨fun hz ↦ (hiff z (hH _ hFH hz)).mp ((h z (hH _ hFH hz)).mp hz),
                 fun hz ↦ (h z (hH _ hfsH hz)).mpr ((hiff z (hH _ hfsH hz)).mpr hz)⟩,
              fun he ↦ by subst he; exact fun z hz ↦ (hiff z hz).symm⟩
          obtain ⟨F, hFN, hFR⟩ := elemSubmodel_witness hEl (φ := ψ) (fun _ ↦ hωN)
            ⟨finSeqs ZFSet.omega.{u}, hfsH, (huniq _ hfsH).mpr rfl⟩
          exact ((huniq F (hEl.1 hFN)).mp hFR) ▸ hFN
        have hαN : aleph1In M ∈ N := elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨∅, h0N⟩
        intro z hz; simp only [lP, List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        all_goals assumption
      have hlP_H : ∀ i, envOfList lP i ∈ H := fun i ↦ hEl.1 (envOfList_mem_N h0N hlP_N i)
      obtain ⟨φG, hφG⟩ := htheta_goodCodeDec (c := c) (δ := δ) hθM hθReg hωθ emb (0 + k)
        (HThetaTerm.var 6) (HThetaTerm.var 7) (HThetaTerm.var 8) (HThetaTerm.var 9)
        (HThetaTerm.var 10) (HThetaTerm.var 11) (HThetaTerm.var 12) (HThetaTerm.var 13)
        (HThetaTerm.var 14) (HThetaTerm.var 15) (HThetaTerm.var 16)
        (HThetaTerm.var 1) (HThetaTerm.var 0) (HThetaTerm.var 2) (HThetaTerm.var 3)
        (HThetaTerm.var 4) (HThetaTerm.var 5)
      let N_P : ZFSet.{u} := ZFSet.sep (fun q ↦ q ∈ Pₖ.P) N
      have hNP_m : N_P ∈ W₀ := by
        have _ := hsub_M0 Pₖ.P_mem; have _ := hNW₀
        exact sep_mem_of_definable (by zfdef) hNW₀
      have hdef_R : Definable1 W₀ fun q ↦
          ∃ p₀ ∈ N, p₀ ∈ genericSet P₀ G₀ ∧
          ∃ C_n ∈ N, ∃ rk_n ∈ N, ∃ Hp ∈ N, ∃ Hn ∈ N,
            Realize { z | z ∈ H } φG
              (envCons p₀ (envCons q (envCons C_n (envCons rk_n
                (envCons Hp (envCons Hn (envOfList lP))))))) ∧
            ∃ C ∈ W₀,
              (∀ u ∈ C, u ∈ codeBase (zfNat (0 + k)) ∧
                ∃ w ∈ genericSet P₀ G₀, ZFSet.pair u w ∈ C_n) ∧
              (∀ u ∈ codeBase (zfNat (0 + k)),
                (∃ w ∈ genericSet P₀ G₀, ZFSet.pair u w ∈ C_n) → u ∈ C) ∧
              ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + k)) C A ∧ x ∈ A := by
        have hH_m : H ∈ W₀ := hsub_M0 (heredCardLtIn_mem hθM)
        have hde := CaptureBorelStep.def_hasEval (V := W₀) cantorRealsIn_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k)))
        have _ := hNW₀; have _ := hgm; have _ := hcbW₀
        have _ : x ∈ W₀ := hsub_M0 (TransitiveModel.trans (tuples_mem _ hXM _
          (TransitiveModel.trans omega_mem (zfNat_mem_omega k))) hx)
        have hlp_w : ∀ i, envOfList lP i ∈ W₀ := fun i ↦
          hsub_M0 ((mem_heredCardLtIn hθM hθReg.1).mp (hlP_H i)).1
        have hφ_d1 : DefinablePred W₀ fun ρ ↦
            Realize { z | z ∈ H } φG
              (envCons (ρ 0) (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3)
                (envCons (ρ 4) (envCons (ρ 5) (envOfList lP))))))) :=
          (definable_realize_in_env hH_m (envOfList lP) hlp_w φG 6).of_iff fun ρ _ ↦
            iff_of_eq (congrArg (Realize { z | z ∈ H } φG) (funext fun i ↦ by
              match i with
              | 0 | 1 | 2 | 3 | 4 | 5 => simp [envCons_zero, envCons_succ]
              | r + 6 => simp [envCons_succ]))
        have hφ_d : DefinablePred W₀ fun ρ ↦
            Realize { z | z ∈ H } φG
              (envCons (ρ 4) (envCons (ρ 5) (envCons (ρ 3) (envCons (ρ 2)
                (envCons (ρ 1) (envCons (ρ 0) (envOfList lP))))))) :=
          hφ_d1.reindex fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | r + 6 => r + 6
        zfdef [hφ_d, hde]
      refine ⟨ZFSet.sep (fun q ↦
          ∃ p₀ ∈ N, p₀ ∈ genericSet P₀ G₀ ∧
          ∃ C_n ∈ N, ∃ rk_n ∈ N, ∃ Hp ∈ N, ∃ Hn ∈ N,
            Realize { z | z ∈ H } φG
              (envCons p₀ (envCons q (envCons C_n (envCons rk_n
                (envCons Hp (envCons Hn (envOfList lP))))))) ∧
            ∃ C ∈ W₀,
              (∀ u ∈ C, u ∈ codeBase (zfNat (0 + k)) ∧
                ∃ w ∈ genericSet P₀ G₀, ZFSet.pair u w ∈ C_n) ∧
              (∀ u ∈ codeBase (zfNat (0 + k)),
                (∃ w ∈ genericSet P₀ G₀, ZFSet.pair u w ∈ C_n) → u ∈ C) ∧
              ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + k)) C A ∧ x ∈ A) N_P,
        sep_mem_of_definable hdef_R hNP_m, fun q ↦ ?_⟩
      simp only [N_P, Gx, ZFSet.mem_sep]
      constructor
      · rintro ⟨⟨hqN, hqP⟩, p₀, hp₀N, hp₀G, C_n, hCnN, rk_n, hrkN, Hp, hHpN, Hn, hHnN,
          hR, C, -, hC1, hC2, A, -, hEv, hxA⟩
        have hp₀G' : p₀ ∈ G₀ := (mem_genericSet hG₀.subset).mp hp₀G
        have hG := (hφG
          (envCons p₀ (envCons q (envCons C_n (envCons rk_n
            (envCons Hp (envCons Hn (envOfList lP)))))))
          (fun i ↦ by
            match i with
            | 0 => exact hEl.1 hp₀N | 1 => exact hEl.1 hqN | 2 => exact hEl.1 hCnN
            | 3 => exact hEl.1 hrkN | 4 => exact hEl.1 hHpN | 5 => exact hEl.1 hHnN
            | r + 6 => exact hlP_H r) rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl).mp hR
        have hCeq : C = evalNicePair G₀ (codeBase (zfNat (0 + k))) C_n :=
          ZFSet.ext fun u ↦ by
            rw [mem_evalNicePair]
            exact ⟨fun hu ↦
                ⟨(hC1 u hu).1, let ⟨w, hw, hpw⟩ := (hC1 u hu).2
                  ⟨w, (mem_genericSet hG₀.subset).mp hw, hpw⟩⟩,
              fun ⟨hu1, w, hw, hpw⟩ ↦
                hC2 u hu1 ⟨w, (mem_genericSet hG₀.subset).mpr hw, hpw⟩⟩
        rw [hCeq] at hEv
        exact ⟨hqP, hqN, p₀, hp₀N, hp₀G', C_n, hCnN, rk_n, hrkN, Hp, hHpN, Hn, hHnN, hG,
          (evalCodeOn_iff_of_hasEval hEv).mpr hxA⟩
      · rintro ⟨hqP, hqN, p₀, hp₀N, hp₀G, C_n, hCnN, rk_n, hrkN, Hp, hHpN, Hn, hHnN, hG, hev⟩
        have hR := (hφG
          (envCons p₀ (envCons q (envCons C_n (envCons rk_n
            (envCons Hp (envCons Hn (envOfList lP)))))))
          (fun i ↦ by
            match i with
            | 0 => exact hEl.1 hp₀N | 1 => exact hEl.1 hqN | 2 => exact hEl.1 hCnN
            | 3 => exact hEl.1 hrkN | 4 => exact hEl.1 hHpN | 5 => exact hEl.1 hHnN
            | r + 6 => exact hlP_H r) rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl).mpr hG
        obtain ⟨hCW₀, -, ⟨A, hAm, hEv⟩, -⟩ := goodCodeDec_reads_full hqP
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCnN)).1
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrkN)).1
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHpN)).1
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHnN)).1 hG hG₀ hp₀G
        exact ⟨⟨hqN, hqP⟩, p₀, hp₀N, (mem_genericSet hG₀.subset).mpr hp₀G,
          C_n, hCnN, rk_n, hrkN, Hp, hHpN, Hn, hHnN, hR,
          evalNicePair G₀ (codeBase (zfNat (0 + k))) C_n, hCW₀,
          fun u hu ↦
            ⟨(mem_evalNicePair.mp hu).1, let ⟨w, hw, hpw⟩ := (mem_evalNicePair.mp hu).2
              ⟨w, (mem_genericSet hG₀.subset).mpr hw, hpw⟩⟩,
          fun u hu1 ⟨w, hw, hpw⟩ ↦
            mem_evalNicePair.mpr ⟨hu1, w, (mem_genericSet hG₀.subset).mp hw, hpw⟩,
          A, hAm, hEv, (evalCodeOn_iff_of_hasEval hEv).mp hev⟩
    -- Prove `IsElemGeneric Pₖ N Gx`, `MatchesBase`, `ExtendsElem`.
    have hgoal_k : ∃ G_x : Set ZFSet.{u},
        (∃ g ∈ W₀, ∀ p, p ∈ G_x ↔ p ∈ g) ∧
        IsElemGeneric Pₖ N G_x ∧
        MatchesBase S (0 + k) N x G_x ∧
        (∀ p ∈ P₀.P, p ∈ N → (p ∈ G₀ ↔ ∃ q ∈ G_x, Pₖ.Le q (apply emb.fn p))) := by
      have hGx_ext' : ∃ g ∈ W₀, ∀ p, p ∈ Gx ↔ p ∈ g :=
      let ⟨g, hgW, hg⟩ := hGx_ext; ⟨g, hgW, fun p ↦ (hg p).symm⟩
      refine ⟨Gx, hGx_ext', ?_, ?_, ?_⟩
      · refine ⟨fun q hq ↦ ⟨hq.1, hq.2.1⟩, ?_, ?_, ?_, ?_⟩
        · -- `one_mem`
          have h1N : Pₖ.one ∈ N := iter_one_mem_elem mp (0 + k)
          obtain ⟨G_name, hGnN, hGn_is, hspec⟩ := hread_eq (hsing_N h1N)
            (fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ Pₖ.one_mem_P)
            (isCountableIn_singleton (TransitiveModel.trans Pₖ.P_mem Pₖ.one_mem_P))
          obtain ⟨hCqN₀, ⟨Aq, hAqm, hEvq⟩, hiff, hG₁_iff⟩ :=
            hspec Pₖ.one (ZFSet.mem_singleton.mpr rfl)
          let Cq := ZFSet.sep (fun u ↦ ZFSet.pair Pₖ.one u ∈ val G₀ G_name)
            (codeBase (zfNat (0 + k)))
          have hCq_m := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCqN₀)).1
          have htop_ev := hasEval_topCode (V := W₀) cantorRealsIn_mem (by omega : 0 < 0 + k)
          have hR := (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
            (HThetaTerm.var 1) (HThetaTerm.var 2) (HThetaTerm.var 0)
            (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)).not
          have hmem_s : ZFSet.sep (fun y ↦ True ∧
              ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cq (zfNat (0 + k)) y (zfNat 1))
              (tuples W₀ c.X (zfNat (0 + k))) ∈ W₀ := by
            have heq : ZFSet.sep (fun y ↦ True ∧
                ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cq (zfNat (0 + k)) y (zfNat 1))
                (tuples W₀ c.X (zfNat (0 + k))) = tuples W₀ c.X (zfNat (0 + k)) \ Aq :=
              ZFSet.ext fun y ↦ by
                simp only [ZFSet.mem_sep, ZFSet.mem_sdiff, true_and]
                exact and_congr_right fun hyT ↦ not_congr (hpwr_iff hEvq y hyT).symm
            rw [heq]; exact sdiff_mem hTW₀_m hAqm
          exact hiff.mpr (hcode_imp_pred (topCode_mem (0 + k)) hCq_m htop_ev hEvq
            ⟨fun _ ↦ True, fun y ↦
                IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cq (zfNat (0 + k)) y (zfNat 1),
              fun y hyT ↦ ⟨fun _ ↦ trivial, fun _ ↦ tuples_sub_cantor_bm hXW₀ hXsubW₀ hyT⟩,
              hpwr_iff hEvq,
              hsep_mem_N₀ hR [Cq, zfNat (0 + k)]
                (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                    rcases hz with h | h <;> rw [h]
                    · exact hCqN₀
                    · exact hnatN₀)
                hmem_s fun _ _ ↦ by
                  change ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ }
                      Cq (zfNat (0 + k)) _ (zfNat 1) ↔
                    True ∧ ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ }
                      Cq (zfNat (0 + k)) _ (zfNat 1)
                  exact ⟨fun h ↦ ⟨trivial, h⟩, And.right⟩⟩
            (fun G₁ hG₁ hpre _ ↦ (hG₁_iff G₁ hG₁ hpre).mp hG₁.one_mem)
            ((evalCodeOn_iff_of_hasEval htop_ev).mpr hxC))
        · -- `upward`
          intro p q hp hqP hqN hle
          have hsub_pq : ({p, q} : ZFSet.{u}) ⊆ Pₖ.P := fun _ hz ↦ by
            simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hz
            exact hz.elim (fun h ↦ h ▸ hp.1) (fun h ↦ h ▸ hqP)
          have hsp_M : ({p} : ZFSet.{u}) ∈ M :=
            insert_mem (TransitiveModel.trans Pₖ.P_mem hp.1) (empty_mem M)
          have hsq_M : ({q} : ZFSet.{u}) ∈ M :=
            insert_mem (TransitiveModel.trans Pₖ.P_mem hqP) (empty_mem M)
          obtain ⟨_, -, -, hspec⟩ := hread_eq (hpair_N hp.2.1 hqN) hsub_pq
            (by
              have heq : ({p, q} : ZFSet.{u}) = {p} ∪ {q} := ZFSet.ext fun z ↦ by
                simp [ZFSet.mem_insert_iff, ZFSet.mem_singleton, ZFSet.mem_union]
              rw [heq]
              exact isCountableIn_union hsp_M hsq_M
                (isCountableIn_singleton (TransitiveModel.trans Pₖ.P_mem hp.1))
                (isCountableIn_singleton (TransitiveModel.trans Pₖ.P_mem hqP)))
          obtain ⟨hCpN₀, ⟨Ap, -, hEvp⟩, hiff_p, hG₁_p⟩ :=
            hspec p (ZFSet.mem_insert_iff.mpr (.inl rfl))
          obtain ⟨hCqN₀, ⟨Aq, -, hEvq⟩, hiff_q, hG₁_q⟩ :=
            hspec q (ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))
          exact hiff_q.mpr (hpwr_N₀_imp hCpN₀ hCqN₀ hEvp hEvq
            (fun G₁ hG₁ hpre h1 ↦ (hG₁_q G₁ hG₁ hpre).mp
              (hG₁.upward ((hG₁_p G₁ hG₁ hpre).mpr h1) hqP hle))
            (hiff_p.mp hp))
        · -- `directed`
          intro p q hp hq
          let E := ZFSet.sep (fun r ↦ (Pₖ.Le r p ∧ Pₖ.Le r q) ∨
            ¬ Pₖ.Compat r p ∨ ¬ Pₖ.Compat r q) Pₖ.P
          have hEN : E ∈ N := by
            have _ := Pₖ.P_mem; have _ := Pₖ.le_mem
            have _ : p ∈ M := TransitiveModel.trans Pₖ.P_mem hp.1
            have _ : q ∈ M := TransitiveModel.trans Pₖ.P_mem hq.1
            have hfm : HThetaFormula M θ fun ρ ↦
                (ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 1 ∧ ZFSet.pair (ρ 0) (ρ 3) ∈ ρ 1) ∨
                ¬ (∃ z ∈ ρ 4, ZFSet.pair z (ρ 0) ∈ ρ 1 ∧ ZFSet.pair z (ρ 2) ∈ ρ 1) ∨
                ¬ (∃ z ∈ ρ 4, ZFSet.pair z (ρ 0) ∈ ρ 1 ∧ ZFSet.pair z (ρ 3) ∈ ρ 1) := by
              have hpm : ∀ a b c : (ℕ → ZFSet.{u}) → ZFSet.{u},
                  HThetaTerm M θ a → HThetaTerm M θ b → HThetaTerm M θ c →
                  HThetaFormula M θ fun ρ ↦ ZFSet.pair (a ρ) (b ρ) ∈ c ρ :=
                fun _ _ _ ha hb hc ↦
                  HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ ha hb) hc
              refine ((hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 2) (HThetaTerm.var 1)).and
                (hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1))).or
                ((HThetaFormula.bex hθM hθReg.1 4
                  ((hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2)).and
                   (hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 2)))).not.or
                 (HThetaFormula.bex hθM hθReg.1 4
                  ((hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2)).and
                   (hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 4) (HThetaTerm.var 2)))).not)
            have hle := CapturePatterns.le_def Pₖ
            have hdef : Definable1 M fun r ↦ (Pₖ.Le r p ∧ Pₖ.Le r q) ∨
                ¬ Pₖ.Compat r p ∨ ¬ Pₖ.Compat r q := by
              unfold ForcingPoset.Compat; zfdef [hle]
            exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl (mp.iterP_mem (0 + k)) hfm hdef
              [Pₖ.le, p, q, Pₖ.P]
              (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                  rcases hz with rfl | rfl | rfl | rfl
                  · exact mp.iterLe_mem (0 + k)
                  · exact hp.2.1
                  · exact hq.2.1
                  · exact mp.iterP_mem (0 + k))
              fun _ _ ↦ by
                simp [ForcingPoset.Compat, ForcingPoset.Le, envCons_zero, envCons_succ]
          have hED : Pₖ.IsDense E := fun r hr ↦ by
            by_cases c1 : Pₖ.Compat r p
            · obtain ⟨w, hw, hwr, hwp⟩ := c1
              by_cases c2 : Pₖ.Compat w q
              · obtain ⟨z, hz, hzw, hzq⟩ := c2
                exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inl ⟨hzw.trans hwp, hzq⟩⟩, hzw.trans hwr⟩
              · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr (.inr c2)⟩, hwr⟩
            · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr (.inl c1)⟩, Pₖ.le_refl r hr⟩
          obtain ⟨A, hAN, hAE, -, hAcnt, -, hAmax⟩ := exists_elem_max_antichain_countable
            (S.cccs (0 + k)) hθM hθReg h1θ hEl hPₖN hLₖN hEN ZFSet.sep_subset hED
          obtain ⟨r, hrA, hrG⟩ := hhit_mac hAN (fun _ h ↦ (ZFSet.mem_sep.mp (hAE h)).1) hAcnt hAmax
          have hnc_not : ∀ {u : ZFSet.{u}}, u ∈ Pₖ.P → u ∈ N → u ∈ Gx → Pₖ.Compat r u := by
            intro u huP huN huG
            by_contra hnc
            have hsub_ru : ({r, u} : ZFSet.{u}) ⊆ Pₖ.P := fun _ hz ↦ by
              simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hz
              exact hz.elim (· ▸ hrG.1) (· ▸ huP)
            have hsr_M : ({r} : ZFSet.{u}) ∈ M :=
              insert_mem (TransitiveModel.trans Pₖ.P_mem hrG.1) (empty_mem M)
            have hsu_M : ({u} : ZFSet.{u}) ∈ M :=
              insert_mem (TransitiveModel.trans Pₖ.P_mem huP) (empty_mem M)
            obtain ⟨G_name, -, -, hspec⟩ := hread_eq (hpair_N hrG.2.1 huN) hsub_ru
              (by
                have heq : ({r, u} : ZFSet.{u}) = {r} ∪ {u} := ZFSet.ext fun z ↦ by
                  simp [ZFSet.mem_insert_iff, ZFSet.mem_singleton, ZFSet.mem_union]
                rw [heq]
                exact isCountableIn_union hsr_M hsu_M
                  (isCountableIn_singleton (TransitiveModel.trans Pₖ.P_mem hrG.1))
                  (isCountableIn_singleton (TransitiveModel.trans Pₖ.P_mem huP)))
            obtain ⟨hCrN₀, ⟨Ar, -, hEvr⟩, hiff_r, hG₁_r⟩ :=
              hspec r (ZFSet.mem_insert_iff.mpr (.inl rfl))
            obtain ⟨hCuN₀, ⟨Au, -, hEvu⟩, hiff_u, hG₁_u⟩ :=
              hspec u (ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))
            let Cr := ZFSet.sep (fun w ↦ ZFSet.pair r w ∈ val G₀ G_name) (codeBase (zfNat (0 + k)))
            let Cu := ZFSet.sep (fun w ↦ ZFSet.pair u w ∈ val G₀ G_name) (codeBase (zfNat (0 + k)))
            have hCr_m := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCrN₀)).1
            have hCu_m := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCuN₀)).1
            have hemp_ev := hasEval_emptyCode (V := W₀) cantorRealsIn_mem (by omega : 0 < 0 + k)
            have hR := (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
              (HThetaTerm.var 1) (HThetaTerm.var 3) (HThetaTerm.var 0)
              (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)).and
              (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
              (HThetaTerm.var 2) (HThetaTerm.var 3) (HThetaTerm.var 0)
              (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1))
            have hArm : Ar ∈ W₀ := by
              obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hEA⟩ := hEvr
              exact hEA ▸ apply_mem hEm (empty_mem _)
            have hAum : Au ∈ W₀ := by
              obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hEA⟩ := hEvu
              exact hEA ▸ apply_mem hEm (empty_mem _)
            have hmem_s : ZFSet.sep (fun y ↦
                (IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cr (zfNat (0 + k)) y (zfNat 1) ∧
                 IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cu (zfNat (0 + k)) y (zfNat 1)) ∧
                ¬ False) (tuples W₀ c.X (zfNat (0 + k))) ∈ W₀ := by
              have heq : ZFSet.sep (fun y ↦
                  (IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cr (zfNat (0 + k)) y (zfNat 1) ∧
                   IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ }
                     Cu (zfNat (0 + k)) y (zfNat 1)) ∧
                  ¬ False) (tuples W₀ c.X (zfNat (0 + k))) =
                  (Ar ∩ Au) ∩ tuples W₀ c.X (zfNat (0 + k)) :=
                ZFSet.ext fun y ↦ by
                  simp only [ZFSet.mem_sep, ZFSet.mem_inter, not_false_eq_true, and_true]
                  constructor
                  · rintro ⟨hyT, h1, h2⟩
                    exact ⟨⟨(hpwr_iff hEvr y hyT).mpr h1, (hpwr_iff hEvu y hyT).mpr h2⟩, hyT⟩
                  · rintro ⟨⟨h1, h2⟩, hyT⟩
                    exact ⟨hyT, (hpwr_iff hEvr y hyT).mp h1, (hpwr_iff hEvu y hyT).mp h2⟩
              rw [heq]; exact inter_mem (inter_mem hArm hAum) hTW₀_m
            have hEv_int := hasEval_pairInterCode cantorRealsIn_mem hCr_m hCu_m hEvr hEvu
            have hboth : evalCodeOn W₀ (0 + k) (pairInterCode W₀ (0 + k) Cr Cu) x :=
              (evalCodeOn_pairInterCode hCr_m hCu_m hEvr hEvu).mpr
                ⟨hiff_r.mp hrG, hiff_u.mp huG⟩
            have hcontra := hcode_imp_pred (pairInterCode_mem_cs (0 + k) hCr_m hCu_m)
              (emptyCode_mem (0 + k)) hEv_int hemp_ev
              ⟨fun y ↦
                  IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cr (zfNat (0 + k)) y (zfNat 1) ∧
                  IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cu (zfNat (0 + k)) y (zfNat 1),
                fun _ ↦ False,
                fun y hyT ↦ by
                  simp only [ZFSet.mem_inter]
                  exact and_congr (hpwr_iff hEvr y hyT) (hpwr_iff hEvu y hyT),
                fun _ _ ↦ by simp,
                hsep_mem_N₀ hR [Cr, Cu, zfNat (0 + k)]
                  (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                      rcases hz with h | h | h <;> rw [h]
                      · exact hCrN₀
                      · exact hCuN₀
                      · exact hnatN₀)
                  hmem_s fun _ _ ↦ by
                    simp only [envCons_zero, not_false_eq_true, and_true]
                    exact Iff.rfl⟩
              (fun G₁ hG₁ hpre h1 ↦ by
                have hW₀₁ : W₀ ⊆ (s.middle.extend Pₖ hG₁).carrier := by
                  have h1' : (s.middle.extend P₀ (emb.preimage_isGeneric hG₁)).carrier ⊆
                      (s.middle.extend Pₖ hG₁).carrier :=
                    fun _ hz ↦ CompleteEmbedding.genericExtension_subset emb G₁ hz
                  have aux : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric P₀ G'), G' = G₀ →
                      (s.middle.extend P₀ hG').carrier ⊆ (s.middle.extend Pₖ hG₁).carrier →
                      W₀ ⊆ (s.middle.extend Pₖ hG₁).carrier := by
                    rintro _ _ rfl h; exact h
                  exact aux (emb.preimage_isGeneric hG₁) hpre h1'
                have ⟨h1r, h1u⟩ := (evalCodeOn_pairInterCode_sub hW₀₁ (0 + k) hCr_m hCu_m
                  hEvr hEvu).mp h1
                exact (hnc (hG₁.compat ((hG₁_r G₁ hG₁ hpre).mpr h1r)
                  ((hG₁_u G₁ hG₁ hpre).mpr h1u))).elim)
              hboth
            exact ZFSet.notMem_empty x ((evalCodeOn_iff_of_hasEval hemp_ev).mp hcontra)
          rcases (ZFSet.mem_sep.mp (hAE hrA)).2 with ⟨hlp, hlq⟩ | hncp | hncq
          · refine ⟨r, hrG, ?_, ?_⟩
            · exact hlp
            · exact hlq
          · exact (hncp (hnc_not hp.1 hp.2.1 hp)).elim
          · exact (hncq (hnc_not hq.1 hq.2.1 hq)).elim
        · -- `meets_dense`
          intro E hEN hED
          let E' := ZFSet.sep (fun r ↦ r ∈ Pₖ.P) E
          have hE'N : E' ∈ N := by
            have hfm : HThetaFormula M θ fun ρ ↦ ρ 0 ∈ ρ 1 :=
              HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)
            have _ := Pₖ.P_mem
            have hdef_e : Definable1 M fun r ↦ r ∈ Pₖ.P := by zfdef
            exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hEN hfm hdef_e [Pₖ.P]
              (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                  rw [hz]; exact mp.iterP_mem (0 + k))
              fun r _ ↦ by
                change r ∈ Pₖ.P ↔ r ∈ Pₖ.P; exact Iff.rfl
          have hE'D : Pₖ.IsDense E' := fun r hr ↦ by
            obtain ⟨e, heE, her⟩ := hED r hr
            exact ⟨e, ZFSet.mem_sep.mpr ⟨heE, her.mem_left⟩, her⟩
          obtain ⟨A, hAN, hAE', -, hAcnt, -, hAmax⟩ := exists_elem_max_antichain_countable
            (S.cccs (0 + k)) hθM hθReg h1θ hEl hPₖN hLₖN hE'N
            (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hE'D
          obtain ⟨a, haA, haG⟩ := hhit_mac hAN (fun _ h ↦ (ZFSet.mem_sep.mp (hAE' h)).2) hAcnt hAmax
          exact ⟨a, haG, (ZFSet.mem_sep.mp (hAE' haA)).1⟩
      · -- `MatchesBase`
        intro a ha haN
        let q := ZFSet.pair a ∅
        have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool δ := mem_pool.mpr (s.base.empty_valid δ)
        have hqP : q ∈ Pₖ.P :=
          ZFSet.pair_mem_prod.mpr ⟨by simpa only [Nat.zero_add] using ha, h0_pool⟩
        have hqN : q ∈ N := by
          have hH_q : q ∈ heredCardLtIn M θ :=
            pair_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 haN) (hEl.1 h0N)
          have hfm : HThetaFormula M θ fun ρ ↦ ρ 0 = ZFSet.pair (ρ 1) (ρ 2) :=
            HThetaFormula.eq (HThetaTerm.var 0)
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2))
          obtain ⟨y, hyN, hyR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
            (l := [a, ∅])
            (by
              intro z hz
              simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with h | h <;> rw [h]
              · exact haN
              · exact h0N)
            ⟨∅, h0N⟩ ⟨q, hH_q, rfl⟩
          change y = q at hyR
          exact hyR ▸ hyN
        obtain ⟨G_name, -, -, hspec⟩ := hread_eq (hsing_N hqN)
          (fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ hqP)
          (isCountableIn_singleton (TransitiveModel.trans Pₖ.P_mem hqP))
        obtain ⟨hCqN₀, ⟨Aq, -, hEvq⟩, hiff_q, hG₁_q⟩ := hspec q (ZFSet.mem_singleton.mpr rfl)
        let Cq := ZFSet.sep (fun u ↦ ZFSet.pair q u ∈ val G₀ G_name) (codeBase (zfNat (0 + k)))
        have hCq_m := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCqN₀)).1
        let e := ProperIteration.binCode s.middle
        have heM : e ∈ M := ProperIteration.binCode_mem s.middle
        have he_inj : IsInjection rndBinSeqs.{u} ZFSet.omega.{u} e :=
          ProperIteration.isInjection_binCode s.middle
        have haM : a ∈ M := TransitiveModel.trans (extraZeroLift s c (0 + k)).P_mem ha
        let Cr := rectCode M e (0 + k) a
        have hCr_m : Cr ∈ W₀ := hsub_M0 (rectCode_mem_sub (V := M) (by omega) heM he_inj haM).1
        have hCr_ev := hasEval_rectCode_of_sub hsub_M0 (by omega : 0 < 0 + k) heM he_inj haM
        have hOn_iff : ∀ y, y ∈ ZFSet.sep (fun z ↦ ∀ i ∈ zfNat (0 + k),
              InTreeBody (apply z i) (apply a i)) (tuples W₀ (cantorRealsIn W₀) (zfNat (0 + k))) →
            y ∈ tuples W₀ c.X (zfNat (0 + k)) → On (zfNat (0 + k)) y a := fun _ hy _ ↦
          (ZFSet.mem_sep.mp hy).2
        have hrbsN₀ : rndBinSeqs.{u} ∈ N₀ := by
          have hωN₀ : ZFSet.omega.{u} ∈ N₀ := hsub_N0 _ hωN
          have h2N₀ : zfNat.{u} 2 ∈ N₀ := hsub_N0 _
            (elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩ (zfNat_mem_omega 2))
          have hfsH := finSeqs_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ (hEl₀.1 h2N₀)
          have hfc : HThetaFormula W₀ θ (fun ρ ↦
              ∃ m ∈ ρ 2, ZFSet.IsFunc m (ρ 3) (ρ 0)) := by htheta_auto
          obtain ⟨φ, hφ⟩ := hfc
          let ψ : ZFFormula := .all (.iff (.mem 0 1) φ)
          have huniq : ∀ F ∈ heredCardLtIn W₀ θ,
              Realize { z | z ∈ heredCardLtIn W₀ θ } ψ
                (envCons F (envCons ZFSet.omega.{u} (fun _ ↦ zfNat 2))) ↔
                F = rndBinSeqs.{u} := fun F hFH ↦ by
            simp only [ψ, realize_all, realize_iff, realize_mem, envCons_zero, envCons_succ]
            have hiff : ∀ z ∈ heredCardLtIn W₀ θ, Realize { w | w ∈ heredCardLtIn W₀ θ } φ
                (envCons z (envCons F (envCons ZFSet.omega.{u} (fun _ ↦ zfNat 2)))) ↔
                z ∈ rndBinSeqs.{u} := fun z hz ↦ by
              rw [hφ _ (fun i ↦ by rcases i with _ | _ | _ | _ <;>
                first | exact hz | exact hFH | exact hEl₀.1 hωN₀ | exact hEl₀.1 h2N₀)]
              exact mem_finSeqs.symm
            exact ⟨fun h ↦ ZFSet.ext fun z ↦
                ⟨fun hz ↦ (hiff z (hH₀ _ hFH hz)).mp ((h z (hH₀ _ hFH hz)).mp hz),
                 fun hz ↦ (h z (hH₀ _ hfsH hz)).mpr ((hiff z (hH₀ _ hfsH hz)).mpr hz)⟩,
              fun he ↦ by subst he; exact fun z hz ↦ (hiff z hz).symm⟩
          obtain ⟨F, hFN, hFR⟩ := elemSubmodel_witness hEl₀ (φ := ψ)
            (ρ := envCons ZFSet.omega.{u} (fun _ ↦ zfNat 2))
            (fun i ↦ by cases i with | zero => exact hωN₀ | succ _ => exact h2N₀)
            ⟨rndBinSeqs.{u}, hfsH, (huniq _ hfsH).mpr rfl⟩
          exact ((huniq F (hEl₀.1 hFN)).mp hFR) ▸ hFN
        have hOn_ht : HThetaFormula W₀ θ fun ρ ↦
            ∀ i ∈ ρ 2, ∀ t ∈ ρ 4,
              (∀ z ∈ t, z ∈ apply (ρ 0) i) → t ∈ apply (ρ 3) i := by
          let happ : ∀ a b : (ℕ → ZFSet.{u}) → ZFSet.{u},
              HThetaTerm W₀ θ a → HThetaTerm W₀ θ b → HThetaTerm W₀ θ fun ρ ↦ apply (a ρ) (b ρ) :=
            fun _ _ ha hb ↦ HThetaTerm.apply hθW₀ hθRegW₀.1 ha hb
          refine (HThetaFormula.all
            ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).imp
              (HThetaFormula.all
                ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 6)).imp
                  ((HThetaFormula.all
                    ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).imp
                      (HThetaFormula.mem (HThetaTerm.var 0)
                        (happ _ _ (HThetaTerm.var 3) (HThetaTerm.var 2))))).imp
                   (HThetaFormula.mem (HThetaTerm.var 0)
                      (happ _ _ (HThetaTerm.var 5) (HThetaTerm.var 1)))))))).of_iff fun ρ hρ ↦ ?_
          simp only [envCons_zero, envCons_succ]
          refine forall_congr' fun i ↦ ⟨fun h hi ↦ ?_, fun h _ hi ↦ ?_⟩
          · have hiH := hH₀ _ (hρ 2) hi
            refine fun t ht hsub ↦ ?_
            have htH := hH₀ _ (hρ 4) ht
            exact h hiH hi t htH ht (fun z _ hz ↦ hsub z hz)
          · exact fun t _ ht hsub ↦ h hi t ht (fun z hz ↦ hsub z (hH₀ _ (hH₀ _ (hρ 4) ht) hz) hz)
        have hAqm : Aq ∈ W₀ := by
          obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hEA⟩ := hEvq
          exact hEA ▸ apply_mem hEm (empty_mem _)
        have haN₀ : a ∈ N₀ := hsub_N0 _ haN
        have hOn_m : ZFSet.sep (fun y ↦ On (zfNat (0 + k)) y a) (tuples W₀ c.X (zfNat (0 + k))) ∈
            W₀ := by
          have _ := hsub_M0 haM; have _ := hsub_M0 rndBinSeqs_mem
          have _ := hsub_M0 (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k)))
          exact sep_mem_of_definable (by unfold On InTreeBody; zfdef [def_app, app_mem]) hTW₀_m
        have hrect_iff : ∀ {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric Pₖ G₁),
            emb.preimage G₁ = G₀ →
            (q ∈ G₁ ↔ evalCodeOn (s.middle.extend Pₖ hG₁).carrier (0 + k) Cr
              (val (CaptureTheta.roFilter Pₖ G₁) (iterZName S (0 + k)))) := fun {G₁} hG₁ _ ↦ by
          rw [evalCodeOn_rectCode (W := (s.middle.extend Pₖ hG₁).carrier)
            (subset_genericExtension Pₖ hG₁.one_mem) (by omega) heM he_inj haM
            (iterZName_mem_tuples_raw (0 + k) hG₁), val_iterZName S (0 + k) hG₁]
          have hgb := generic_down_ground ((baseEmbedIter S (0 + k)).preimage_isGeneric hG₁)
          constructor
          · intro hqG i hi
            change InTreeBody (apply (val _ (sacksTupleName c (0 + k))) i) (apply a i)
            rw [apply_val_sacksTupleName c hgb hi]
            exact inTreeBody_of_generic c hgb hi ⟨ha, by rwa [apply_baseEmbedIter S (0 + k) ha]⟩
          · intro hon
            have ha_pre : a ∈ (baseEmbedIter S (0 + k)).preimage G₁ := by
              by_contra hnot
              let D := ZFSet.sep (fun r ↦ (extraZero c (0 + k)).Le r a ∨
                ∃ i ∈ zfNat (0 + k), ∃ s' ∈ apply r i, s' ∉ apply a i ∧
                  ∀ t ∈ apply r i, t ⊆ s' ∨ s' ⊆ t) (extraZero c (0 + k)).P
              have hDm : D ∈ s.ground.carrier := sep_mem_of_definable
                (by
                  have hnm : zfNat.{u} (0 + k) ∈ s.ground.carrier :=
                    TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k))
                  have _ : a ∈ s.ground.carrier :=
                    TransitiveModel.trans (extraZero c (0 + k)).P_mem ha
                  zfdef [CapturePatterns.le_def (extraZero c (0 + k)),
                    def_app (V := s.ground.carrier), app_mem (V := s.ground.carrier)])
                (extraZero c (0 + k)).P_mem
              have hDd : (extraZero c (0 + k)).IsDense D := fun q' hq' ↦ by
                by_cases hsub : ∀ i ∈ zfNat (0 + k), apply q' i ⊆ apply a i
                · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', .inl (c.forest.le_iff.mpr
                    ⟨c.forest.mem_power.mp hq', c.forest.mem_power.mp ha, hsub⟩)⟩,
                    (extraZero c (0 + k)).le_refl q' hq'⟩
                · push Not at hsub
                  obtain ⟨i, hi, hns⟩ := hsub
                  have hex : ∃ s' ∈ apply q' i, s' ∉ apply a i := by
                    by_contra h; push Not at h; exact hns h
                  obtain ⟨s', hs', hsn⟩ := hex
                  have hqf := c.forest.mem_power.mp hq'
                  have hcone := c.forest.cone _ (apply_mem_codomain hqf hi) s' hs'
                  let r := insert (ZFSet.pair i (sacksSubtree (apply q' i) s'))
                    (ZFSet.sep (fun w ↦ ∃ j ∈ zfNat (0 + k), j ≠ i ∧ w = ZFSet.pair j (apply q' j))
                      q')
                  have hrf : ZFSet.IsFunc (zfNat (0 + k)) c.J r := by
                    refine ⟨fun w hw ↦ ?_, fun j hj ↦ ?_⟩
                    · rcases ZFSet.mem_insert_iff.mp hw with rfl | hw'
                      · exact ZFSet.pair_mem_prod.mpr ⟨hi, hcone⟩
                      · obtain ⟨_, j', hj', _, rfl⟩ := ZFSet.mem_sep.mp hw'
                        exact ZFSet.pair_mem_prod.mpr ⟨hj', apply_mem_codomain hqf hj'⟩
                    · by_cases hji : j = i
                      · subst hji
                        exact ⟨sacksSubtree (apply q' j) s', ZFSet.mem_insert _ _, fun y hy ↦ by
                          rcases ZFSet.mem_insert_iff.mp hy with he | hy'
                          · exact (ZFSet.pair_inj.mp he).2
                          · obtain ⟨_, _, _, hne, he⟩ := ZFSet.mem_sep.mp hy'
                            exact (hne (ZFSet.pair_inj.mp he).1.symm).elim⟩
                      · exact ⟨apply q' j, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
                          ⟨pair_apply_mem (isFunction_of_isFunc hqf)
                            ((dom_eq_of_isFunc hqf).symm ▸ hj), j, hj, hji, rfl⟩), fun y hy ↦ by
                          rcases ZFSet.mem_insert_iff.mp hy with he | hy'
                          · exact (hji (ZFSet.pair_inj.mp he).1).elim
                          · obtain ⟨_, _, _, _, he⟩ := ZFSet.mem_sep.mp hy'
                            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩
                  have hrP : r ∈ (extraZero c (0 + k)).P := c.forest.mem_power.mpr hrf
                  have hri : apply r i = sacksSubtree (apply q' i) s' :=
                    apply_eq_of_mem (isFunction_of_isFunc hrf) (ZFSet.mem_insert _ _)
                  have hrj : ∀ j ∈ zfNat (0 + k), j ≠ i → apply r j = apply q' j := fun j hj hne ↦
                    apply_eq_of_mem (isFunction_of_isFunc hrf) (ZFSet.mem_insert_of_mem _
                      (ZFSet.mem_sep.mpr ⟨pair_apply_mem (isFunction_of_isFunc hqf)
                        ((dom_eq_of_isFunc hqf).symm ▸ hj), j, hj, hne, rfl⟩))
                  have hrq : (extraZero c (0 + k)).Le r q' := c.forest.le_iff.mpr ⟨hrf, hqf,
                    fun j hj ↦ by
                      by_cases hji : j = i
                      · subst hji; rw [hri]; exact fun _ h ↦ (ZFSet.mem_sep.mp h).1
                      · rw [hrj j hj hji]⟩
                  have hsr : s' ∈ apply r i := by
                    rw [hri]; exact ZFSet.mem_sep.mpr ⟨hs', .inl fun _ h ↦ h⟩
                  exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, .inr ⟨i, hi, s', hsr, hsn,
                    fun t ht ↦ (ZFSet.mem_sep.mp (hri ▸ ht)).2⟩⟩, hrq⟩
              obtain ⟨r, hrG, hrD⟩ := hgb.meets_dense D hDm hDd
              rcases (ZFSet.mem_sep.mp hrD).2 with hra | ⟨i, hi, s', hsr, hsn, hcone⟩
              · exact hnot (hgb.upward hrG ha hra)
              · have hrb : InTreeBody (val _ (sacksCoordName c (0 + k) i)) (apply r i) :=
                  inTreeBody_of_generic c hgb hi hrG
                have hxr := sacksCoordName_val_mem_cantor c hgb hi
                have hsm : s' ∈ rndBinSeqs.{u} :=
                  (mem_sacksP.mp (c.forest.sub (apply_mem_codomain
                    (c.forest.mem_power.mp (hgb.subset hrG)) hi))).2.1 hsr
                obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp hsm
                let Gb := (baseEmbedIter S (0 + k)).preimage G₁
                let t := restrict (val Gb (sacksCoordName c (0 + k) i)) m
                have htf : ZFSet.IsFunc m (zfNat 2) t := by
                  have hxf := (mem_cantorRealsIn.mp hxr).2
                  exact ⟨fun z hz ↦ by
                      obtain ⟨hzx, l, hl, w, rfl⟩ := mem_restrict.mp hz
                      exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hxf.1 hzx)).2⟩,
                    fun l hl ↦ by
                      obtain ⟨w, hw, hwu⟩ := hxf.2 l
                        (by obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm; obtain ⟨d, _, rfl⟩ :=
                              mem_zfNat_nat_iff.mp hl; exact zfNat_mem_omega d)
                      exact ⟨w, mem_restrict.mpr ⟨hw, l, hl, w, rfl⟩,
                        fun w' hw' ↦ hwu w' (mem_restrict.mp hw').1⟩⟩
                have ht_mem : t ∈ rndBinSeqs.{u} := mem_finSeqs.mpr ⟨m, hm, htf⟩
                have ht_sub : t ⊆ val Gb (sacksCoordName c (0 + k) i) :=
                  fun _ hz ↦ (mem_restrict.mp hz).1
                have htr : t ∈ apply r i := hrb t ht_mem ht_sub
                have hst : s' ⊆ val Gb (sacksCoordName c (0 + k) i) := by
                  have heq : s' = t := by
                    have hsub_eq : ∀ {f g : ZFSet.{u}},
                        ZFSet.IsFunc m (zfNat 2) f → ZFSet.IsFunc m (zfNat 2) g →
                        f ⊆ g → f = g := fun {f g} hf hg hfg ↦
                      func_ext hf hg fun l hl ↦
                        (apply_eq_of_mem (isFunction_of_isFunc hg)
                          (hfg (pair_apply_mem (isFunction_of_isFunc hf)
                            (by rw [dom_eq_of_isFunc hf]; exact hl)))).symm
                    exact (hcone t htr).elim (fun h1 ↦ (hsub_eq htf hsf h1).symm)
                      (fun h2 ↦ hsub_eq hsf htf h2)
                  rw [heq]; exact ht_sub
                have h0 := hon i hi
                change InTreeBody (apply (val Gb (sacksTupleName c (0 + k))) i) (apply a i) at h0
                rw [apply_val_sacksTupleName c hgb hi] at h0
                exact hsn (h0 s' hsm hst)
            have hfn := apply_baseEmbedIter S (0 + k) ha
            have h2 := ha_pre.2
            rw [hfn] at h2
            exact h2
        have hR1 := (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
          (HThetaTerm.var 1) (HThetaTerm.var 2) (HThetaTerm.var 0)
          (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)).and hOn_ht.not
        have hR2 := hOn_ht.and (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
          (HThetaTerm.var 1) (HThetaTerm.var 2) (HThetaTerm.var 0)
          (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)).not
        have hmem1 : ZFSet.sep (fun y ↦
            IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cq (zfNat (0 + k)) y (zfNat 1) ∧
            ¬ On (zfNat (0 + k)) y a) (tuples W₀ c.X (zfNat (0 + k))) ∈ W₀ := by
          have heq : ZFSet.sep (fun y ↦
              IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cq (zfNat (0 + k)) y (zfNat 1) ∧
              ¬ On (zfNat (0 + k)) y a) (tuples W₀ c.X (zfNat (0 + k))) =
              (Aq ∩ tuples W₀ c.X (zfNat (0 + k))) \
                ZFSet.sep (fun y ↦ On (zfNat (0 + k)) y a) (tuples W₀ c.X (zfNat (0 + k))) :=
            ZFSet.ext fun y ↦ by
              simp only [ZFSet.mem_sep, ZFSet.mem_inter, ZFSet.mem_sdiff]
              constructor
              · rintro ⟨hyT, h1, h2⟩; exact ⟨⟨(hpwr_iff hEvq y hyT).mpr h1, hyT⟩, fun h ↦ h2 h.2⟩
              · rintro ⟨⟨h1, hyT⟩, h2⟩
                exact ⟨hyT, (hpwr_iff hEvq y hyT).mp h1, fun h ↦ h2 ⟨hyT, h⟩⟩
          rw [heq]; exact sdiff_mem (inter_mem hAqm hTW₀_m) hOn_m
        have hmem2 : ZFSet.sep (fun y ↦
            On (zfNat (0 + k)) y a ∧
            ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cq (zfNat (0 + k)) y (zfNat 1))
            (tuples W₀ c.X (zfNat (0 + k))) ∈ W₀ := by
          have heq : ZFSet.sep (fun y ↦
              On (zfNat (0 + k)) y a ∧
              ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cq (zfNat (0 + k)) y (zfNat 1))
              (tuples W₀ c.X (zfNat (0 + k))) =
              ZFSet.sep (fun y ↦ On (zfNat (0 + k)) y a) (tuples W₀ c.X (zfNat (0 + k))) \ Aq :=
            ZFSet.ext fun y ↦ by
              simp only [ZFSet.mem_sep, ZFSet.mem_sdiff]
              constructor
              · rintro ⟨hyT, h1, h2⟩; exact ⟨⟨hyT, h1⟩, fun h ↦ h2 ((hpwr_iff hEvq y hyT).mp h)⟩
              · rintro ⟨⟨hyT, h1⟩, h2⟩
                exact ⟨hyT, h1, fun h ↦ h2 ((hpwr_iff hEvq y hyT).mpr h)⟩
          rw [heq]; exact sdiff_mem hOn_m hAqm
        have hR1_eq : (q ∈ Gx ↔ evalCodeOn W₀ (0 + k) Cr x) :=
          ⟨fun h ↦ hcode_imp_pred hCq_m hCr_m hEvq hCr_ev
              ⟨_, fun y ↦ On (zfNat (0 + k)) y a, hpwr_iff hEvq,
                fun y hyT ↦ by
                  change y ∈ _ ↔ On (zfNat (0 + k)) y a
                  rw [ZFSet.mem_sep]
                  exact ⟨And.right, fun ho ↦ ⟨tuples_sub_cantor_bm hXW₀ hXsubW₀ hyT, ho⟩⟩,
                hsep_mem_N₀ hR1 [Cq, zfNat (0 + k), a, rndBinSeqs.{u}]
                  (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                      rcases hz with h | h | h | h <;> rw [h]
                      · exact hCqN₀
                      · exact hnatN₀
                      · exact haN₀
                      · exact hrbsN₀)
                  hmem1 fun _ _ ↦ Iff.rfl⟩
              (fun G₁ hG₁ hpre h1 ↦ (hrect_iff hG₁ hpre).mp ((hG₁_q G₁ hG₁ hpre).mpr h1))
              (hiff_q.mp h),
           fun h ↦ hiff_q.mpr (hcode_imp_pred hCr_m hCq_m hCr_ev hEvq
              ⟨fun y ↦ On (zfNat (0 + k)) y a, _,
                fun y hyT ↦ by
                  change y ∈ _ ↔ On (zfNat (0 + k)) y a
                  rw [ZFSet.mem_sep]
                  exact ⟨And.right, fun ho ↦ ⟨tuples_sub_cantor_bm hXW₀ hXsubW₀ hyT, ho⟩⟩,
                hpwr_iff hEvq,
                hsep_mem_N₀ hR2 [Cq, zfNat (0 + k), a, rndBinSeqs.{u}]
                  (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                      rcases hz with h | h | h | h <;> rw [h]
                      · exact hCqN₀
                      · exact hnatN₀
                      · exact haN₀
                      · exact hrbsN₀)
                  hmem2 fun _ _ ↦ Iff.rfl⟩
              (fun G₁ hG₁ hpre h1 ↦ (hG₁_q G₁ hG₁ hpre).mp ((hrect_iff hG₁ hpre).mpr h1))
              h)⟩
        rw [hR1_eq, evalCodeOn_rectCode hsub_M0 (by omega) heM he_inj haM hxC]
        exact Iff.rfl
      · -- `ExtendsElem 0 k`
        intro p hpP hpN
        let q := apply emb.fn p
        have hqP : q ∈ Pₖ.P := emb.apply_mem_P hpP
        have hqN : q ∈ N := hemb_appN k p hpP hpN
        constructor
        · intro hpG
          obtain ⟨G_name, -, -, hspec⟩ := hread_eq (hsing_N hqN)
            (fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ hqP)
            (isCountableIn_singleton (TransitiveModel.trans Pₖ.P_mem hqP))
          obtain ⟨hCqN₀, ⟨Aq, -, hEvq⟩, hiff_q, hG₁_q⟩ := hspec q (ZFSet.mem_singleton.mpr rfl)
          let Cq := ZFSet.sep (fun u ↦ ZFSet.pair q u ∈ val G₀ G_name) (codeBase (zfNat (0 + k)))
          have hCq_m := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCqN₀)).1
          have htop_ev := hasEval_topCode (V := W₀) cantorRealsIn_mem (by omega : 0 < 0 + k)
          have hR := (htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
            (HThetaTerm.var 1) (HThetaTerm.var 2) (HThetaTerm.var 0)
            (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)).not
          have hAqm : Aq ∈ W₀ := by
            obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hEA⟩ := hEvq
            exact hEA ▸ apply_mem hEm (empty_mem _)
          have hmem_s : ZFSet.sep (fun y ↦ True ∧
              ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cq (zfNat (0 + k)) y (zfNat 1))
              (tuples W₀ c.X (zfNat (0 + k))) ∈ W₀ := by
            have heq : ZFSet.sep (fun y ↦ True ∧
                ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cq (zfNat (0 + k)) y (zfNat 1))
                (tuples W₀ c.X (zfNat (0 + k))) = tuples W₀ c.X (zfNat (0 + k)) \ Aq :=
              ZFSet.ext fun y ↦ by
                simp only [ZFSet.mem_sep, ZFSet.mem_sdiff, true_and]
                exact and_congr_right fun hyT ↦ not_congr (hpwr_iff hEvq y hyT).symm
            rw [heq]; exact sdiff_mem hTW₀_m hAqm
          exact ⟨q, hiff_q.mpr (hcode_imp_pred (topCode_mem (0 + k)) hCq_m htop_ev hEvq
            ⟨fun _ ↦ True,
              fun y ↦ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ }
                Cq (zfNat (0 + k)) y (zfNat 1),
              fun y hyT ↦ ⟨fun _ ↦ trivial, fun _ ↦ tuples_sub_cantor_bm hXW₀ hXsubW₀ hyT⟩,
              hpwr_iff hEvq,
              hsep_mem_N₀ hR [Cq, zfNat (0 + k)]
                (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                    rcases hz with h | h <;> rw [h]
                    · exact hCqN₀
                    · exact hnatN₀)
                hmem_s fun _ _ ↦ by
                  change ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ }
                      Cq (zfNat (0 + k)) _ (zfNat 1) ↔
                    True ∧ ¬ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ }
                      Cq (zfNat (0 + k)) _ (zfNat 1)
                  exact ⟨fun h ↦ ⟨trivial, h⟩, And.right⟩⟩
            (fun G₁ hG₁ hpre _ ↦ (hG₁_q G₁ hG₁ hpre).mp (by rw [← hpre] at hpG; exact hpG.2))
            ((evalCodeOn_iff_of_hasEval htop_ev).mpr hxC)), Pₖ.le_refl q hqP⟩
        · rintro ⟨r, hrG, hrq⟩
          by_contra hp_not
          obtain ⟨G_name, -, -, hspec⟩ := hread_eq (hsing_N hrG.2.1)
            (fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ hrG.1)
            (isCountableIn_singleton (TransitiveModel.trans Pₖ.P_mem hrG.1))
          obtain ⟨hCrN₀, ⟨Ar, -, hEvr⟩, hiff_r, hG₁_r⟩ := hspec r (ZFSet.mem_singleton.mpr rfl)
          let Cr := ZFSet.sep (fun u ↦ ZFSet.pair r u ∈ val G₀ G_name) (codeBase (zfNat (0 + k)))
          have hCr_m := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hCrN₀)).1
          have hemp_ev := hasEval_emptyCode (V := W₀) cantorRealsIn_mem (by omega : 0 < 0 + k)
          have hR := htheta_pointwiseEvalRk hθW₀ hθRegW₀ hωθ
            (HThetaTerm.var 1) (HThetaTerm.var 2) (HThetaTerm.var 0)
            (HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1)
          have hArm : Ar ∈ W₀ := by
            obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hEA⟩ := hEvr
            exact hEA ▸ apply_mem hEm (empty_mem _)
          have hmem_s : ZFSet.sep (fun y ↦
              IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cr (zfNat (0 + k)) y (zfNat 1) ∧
              ¬ False) (tuples W₀ c.X (zfNat (0 + k))) ∈ W₀ := by
            have heq : ZFSet.sep (fun y ↦
                IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ } Cr (zfNat (0 + k)) y (zfNat 1) ∧
                ¬ False) (tuples W₀ c.X (zfNat (0 + k))) = Ar ∩ tuples W₀ c.X (zfNat (0 + k)) :=
              ZFSet.ext fun y ↦ by
                simp only [ZFSet.mem_sep, ZFSet.mem_inter, not_false_eq_true, and_true]
                exact ⟨fun ⟨hyT, hp⟩ ↦ ⟨(hpwr_iff hEvr y hyT).mpr hp, hyT⟩,
                  fun ⟨h, hyT⟩ ↦ ⟨hyT, (hpwr_iff hEvr y hyT).mp h⟩⟩
            rw [heq]; exact inter_mem hArm hTW₀_m
          have hev_e := hcode_imp_pred hCr_m (emptyCode_mem (0 + k)) hEvr hemp_ev
            ⟨fun y ↦ IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ }
                Cr (zfNat (0 + k)) y (zfNat 1),
              fun _ ↦ False, hpwr_iff hEvr, fun _ _ ↦ by simp,
              hsep_mem_N₀ hR [Cr, zfNat (0 + k)]
                (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                    rcases hz with h | h <;> rw [h]
                    · exact hCrN₀
                    · exact hnatN₀)
                hmem_s fun _ _ ↦ by
                  change IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ }
                      Cr (zfNat (0 + k)) _ (zfNat 1) ↔
                    IsPointwiseEvalRk { z | z ∈ heredCardLtIn W₀ θ }
                      Cr (zfNat (0 + k)) _ (zfNat 1) ∧ ¬ False
                  exact ⟨fun h ↦ ⟨h, not_false⟩, And.left⟩⟩
            (fun G₁ hG₁ hpre h1 ↦ (hp_not (by
              have hq1 : q ∈ G₁ := hG₁.upward ((hG₁_r G₁ hG₁ hpre).mpr h1) hqP hrq
              rw [← hpre]; exact ⟨hpP, hq1⟩)).elim)
            (hiff_r.mp hrG)
          exact ZFSet.notMem_empty x ((evalCodeOn_iff_of_hasEval hemp_ev).mp hev_e)
    have aux : ∀ {a b : ℕ} (h : a = b) (x' : ZFSet.{u}),
        (∃ G_x : Set ZFSet.{u},
          (∃ g ∈ W₀, ∀ p, p ∈ G_x ↔ p ∈ g) ∧
          IsElemGeneric (S.iters a).poset N G_x ∧
          MatchesBase S a N x' G_x ∧
          (∀ p ∈ P₀.P, p ∈ N →
            (p ∈ G₀ ↔ ∃ q ∈ G_x, (S.iters a).poset.Le q (apply (S.emb 0 b).fn p)))) →
        ∃ G_x : Set ZFSet.{u},
          (∃ g ∈ W₀, ∀ p, p ∈ G_x ↔ p ∈ g) ∧
          IsElemGeneric (S.iters b).poset N G_x ∧
          MatchesBase S b N x' G_x ∧
          (∀ p ∈ P₀.P, p ∈ N →
            (p ∈ G₀ ↔ ∃ q ∈ G_x, (S.iters b).poset.Le q (apply (S.emb 0 b).fn p))) := by
      rintro _ _ rfl _ h; exact h
    exact aux h0k x hgoal_k

/-! ### 4. `extendsElem_of_elemUnique` -/

set_option linter.longDeclaration false in
/-- Uniqueness implies `ExtendsElem S n k N G_x G_xy` automatically whenever
`G_x` and `G_xy` are `N`-generic matching `x` and `concatTuple n k x y` and
extending `G₀ ∩ N`. -/
theorem extendsElem_of_elemUnique {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmbN : ∀ j, (S.emb 0 j).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ j, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 j).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {n k : ℕ} (hEmb_nkN : (S.emb n k).fn ∈ gm.middleSubmodel)
    (hemb_nk_appN : ∀ p ∈ (S.iters n).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb n k).fn p ∈ gm.middleSubmodel)
    {x y : ZFSet.{u}}
    (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (hxd : Distinct (zfNat n) x) (hxN : CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel)
    (hy : y ∈ tuples s.middle.carrier c.X (zfNat k))
    {G_x G_xy : Set ZFSet.{u}}
    (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hGxy : IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_xy)
    (hBx : MatchesBase S n gm.middleSubmodel x G_x)
    (hBxy : MatchesBase S (n + k) gm.middleSubmodel (concatTuple n k x y) G_xy)
    (hEx : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x)
    (hExy : ExtendsElem S 0 (n + k) gm.middleSubmodel G₀ G_xy) :
    ExtendsElem S n k gm.middleSubmodel G_x G_xy := by
  let N := gm.middleSubmodel
  let M := s.middle.carrier
  let Pₙ : ForcingPoset M := (S.iters n).poset
  let Pnk : ForcingPoset M := (S.iters (n + k)).poset
  let emb : CompleteEmbedding Pₙ Pnk := S.emb n k
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  let H : Set ZFSet.{u} := { p | p ∈ Pₙ.P ∧ p ∈ N ∧
    ∃ r ∈ G_xy, Pnk.Le r (apply emb.fn p) }
  have hH_gen : IsElemGeneric Pₙ N H := by
    refine ⟨fun _ hp ↦ ⟨hp.1, hp.2.1⟩,
      ⟨Pₙ.one_mem_P, iter_one_mem_elem mp n, Pnk.one, hGxy.one_mem,
        by rw [emb.map_one]; exact Pnk.le_refl Pnk.one Pnk.one_mem_P⟩,
      fun {p q} hp hqP hqN hle ↦ by
        obtain ⟨r, hrG, hrp⟩ := hp.2.2
        exact ⟨hqP, hqN, r, hrG, Pnk.le_trans hrp (emb.mono p hp.1 q hqP hle)⟩,
      fun {p₁ p₂} hp₁ hp₂ ↦ by
        obtain ⟨r₁, hr₁G, hr₁⟩ := hp₁.2.2
        obtain ⟨r₂, hr₂G, hr₂⟩ := hp₂.2.2
        obtain ⟨r, hrG, hrr₁, hrr₂⟩ := hGxy.directed hr₁G hr₂G
        let D := ZFSet.sep (fun p ↦ (Pₙ.Le p p₁ ∧ Pₙ.Le p p₂) ∨
          ¬ Pₙ.Compat p p₁ ∨ ¬ Pₙ.Compat p p₂) Pₙ.P
        have hDN : D ∈ N := by
          have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
          have _ : p₁ ∈ M := TransitiveModel.trans Pₙ.P_mem hp₁.1
          have _ : p₂ ∈ M := TransitiveModel.trans Pₙ.P_mem hp₂.1
          have hfm : HThetaFormula M θ fun ρ ↦
              (ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 1 ∧ ZFSet.pair (ρ 0) (ρ 3) ∈ ρ 1) ∨
              ¬ (∃ z ∈ ρ 4, ZFSet.pair z (ρ 0) ∈ ρ 1 ∧ ZFSet.pair z (ρ 2) ∈ ρ 1) ∨
              ¬ (∃ z ∈ ρ 4, ZFSet.pair z (ρ 0) ∈ ρ 1 ∧ ZFSet.pair z (ρ 3) ∈ ρ 1) := by
            have hpm : ∀ a b c : (ℕ → ZFSet.{u}) → ZFSet.{u},
                HThetaTerm M θ a → HThetaTerm M θ b → HThetaTerm M θ c →
                HThetaFormula M θ fun ρ ↦ ZFSet.pair (a ρ) (b ρ) ∈ c ρ :=
              fun _ _ _ ha hb hc ↦
                HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ ha hb) hc
            refine ((hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 2) (HThetaTerm.var 1)).and
              (hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1))).or
              ((HThetaFormula.bex hθM hθReg.1 4
                ((hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2)).and
                 (hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 2)))).not.or
               (HThetaFormula.bex hθM hθReg.1 4
                ((hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2)).and
                 (hpm _ _ _ (HThetaTerm.var 0) (HThetaTerm.var 4) (HThetaTerm.var 2)))).not)
          have hle := CapturePatterns.le_def Pₙ
          have hdef : Definable1 M fun p ↦ (Pₙ.Le p p₁ ∧ Pₙ.Le p p₂) ∨
              ¬ Pₙ.Compat p p₁ ∨ ¬ Pₙ.Compat p p₂ := by
            unfold ForcingPoset.Compat; zfdef [hle]
          exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl (mp.iterP_mem n) hfm hdef
            [Pₙ.le, p₁, p₂, Pₙ.P]
            (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                rcases hz with rfl | rfl | rfl | rfl
                · exact mp.iterLe_mem n
                · exact hp₁.2.1
                · exact hp₂.2.1
                · exact mp.iterP_mem n)
            fun _ _ ↦ by
              simp [ForcingPoset.Compat, ForcingPoset.Le, envCons_zero, envCons_succ]
        have hD_den : Pₙ.IsDense D := fun p hp ↦ by
          by_cases c1 : Pₙ.Compat p p₁
          · obtain ⟨w, hw, hwp, hw1⟩ := c1
            by_cases c2 : Pₙ.Compat w p₂
            · obtain ⟨z, hz, hzw, hz2⟩ := c2
              exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, .inl ⟨hzw.trans hw1, hz2⟩⟩, hzw.trans hwp⟩
            · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inr (.inr c2)⟩, hwp⟩
          · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr (.inl c1)⟩, Pₙ.le_refl p hp⟩
        let Dup := ZFSet.sep (fun s ↦ ∃ p ∈ D, Pnk.Le s (apply emb.fn p)) Pnk.P
        have hDup_N : Dup ∈ N := by
          have _ := Pnk.P_mem; have _ := Pnk.le_mem; have _ := emb.fn_mem
          have _ : D ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
          have hfm : HThetaFormula M θ fun ρ ↦
              ∃ p ∈ ρ 1, ZFSet.pair (ρ 0) (apply (ρ 2) p) ∈ ρ 3 := by htheta_auto
          have hle := CapturePatterns.le_def Pnk
          have hdef : Definable1 M fun s ↦ ∃ p ∈ D, Pnk.Le s (apply emb.fn p) := by
            zfdef [hle, def_app, app_mem]
          exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl (mp.iterP_mem (n + k)) hfm hdef
            [D, emb.fn, Pnk.le]
            (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                rcases hz with rfl | rfl | rfl
                · exact hDN
                · exact hEmb_nkN
                · exact mp.iterLe_mem (n + k))
            fun _ _ ↦ by
              simp [ForcingPoset.Le, envCons_zero, envCons_succ]
        have hDup_den : Pnk.IsDense Dup := fun s hs ↦ by
          obtain ⟨q₀, hq₀, hred⟩ := emb.reduction s hs
          obtain ⟨p, hpD, hpq₀⟩ := hD_den q₀ hq₀
          obtain ⟨z, hz, hzp, hzs⟩ := hred p (ZFSet.mem_sep.mp hpD).1 hpq₀
          exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, p, hpD, hzp⟩, hzs⟩
        obtain ⟨s', hs'G, hs'D⟩ := hGxy.meets_dense Dup hDup_N hDup_den
        obtain ⟨_, p, hpD, hsp⟩ := ZFSet.mem_sep.mp hs'D
        have hfm : HThetaFormula M θ fun ρ ↦
            ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 2) (apply (ρ 3) (ρ 0)) ∈ ρ 4 := by htheta_auto
        obtain ⟨p', hp'N, hp'D, hsp'⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
          (l := [D, s', emb.fn, Pnk.le])
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with h | h | h | h <;> rw [h]
              · exact hDN
              · exact (hGxy.subset s' hs'G).2
              · exact hEmb_nkN
              · exact mp.iterLe_mem (n + k))
          ⟨s', (hGxy.subset s' hs'G).2⟩
          ⟨p, hH _ (hEl.1 hDN) hpD, hpD, hsp⟩
        change p' ∈ D at hp'D
        change ZFSet.pair s' (apply emb.fn p') ∈ Pnk.le at hsp'
        have hp'P : p' ∈ Pₙ.P := (ZFSet.mem_sep.mp hp'D).1
        obtain ⟨t₁, ht₁G, ht₁s, ht₁r⟩ := hGxy.directed hs'G hr₁G
        obtain ⟨t₂, ht₂G, ht₂s, ht₂r⟩ := hGxy.directed hs'G hr₂G
        have hcompat_p : ∀ {pᵢ rᵢ tᵢ : ZFSet.{u}}, pᵢ ∈ Pₙ.P →
            tᵢ ∈ G_xy → Pnk.Le tᵢ s' → Pnk.Le tᵢ rᵢ → Pnk.Le rᵢ (apply emb.fn pᵢ) →
            Pₙ.Compat p' pᵢ := fun {pᵢ rᵢ tᵢ} hpᵢP htᵢG hts htr hri ↦ by
          by_contra hnc
          exact emb.incompat p' hp'P pᵢ hpᵢP hnc
            ⟨tᵢ, (hGxy.subset tᵢ htᵢG).1, hts.trans hsp', htr.trans hri⟩
        rcases (ZFSet.mem_sep.mp hp'D).2 with ⟨h1, h2⟩ | hnc1 | hnc2
        · exact ⟨p', ⟨hp'P, hp'N, s', hs'G, hsp'⟩, h1, h2⟩
        · exact (hnc1 (hcompat_p hp₁.1 ht₁G ht₁s ht₁r hr₁)).elim
        · exact (hnc2 (hcompat_p hp₂.1 ht₂G ht₂s ht₂r hr₂)).elim,
      fun D hDN hD_den ↦ by
        let D' := ZFSet.sep (fun p ↦ p ∈ Pₙ.P) D
        have hD'N : D' ∈ N := by
          have hfm : HThetaFormula M θ fun ρ ↦ ρ 0 ∈ ρ 1 :=
            HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)
          have _ := Pₙ.P_mem
          have hdef_d : Definable1 M fun p ↦ p ∈ Pₙ.P := by zfdef
          exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hDN hfm hdef_d [Pₙ.P]
            (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                rw [hz]; exact mp.iterP_mem n)
            fun _ _ ↦ Iff.rfl
        have hD'den : Pₙ.IsDense D' := fun p hp ↦ by
          obtain ⟨d, hdD, hdp⟩ := hD_den p hp
          exact ⟨d, ZFSet.mem_sep.mpr ⟨hdD, hdp.mem_left⟩, hdp⟩
        let Dup := ZFSet.sep (fun s ↦ ∃ p ∈ D', Pnk.Le s (apply emb.fn p)) Pnk.P
        have hDup_N : Dup ∈ N := by
          have _ := Pnk.P_mem; have _ := Pnk.le_mem; have _ := emb.fn_mem
          have _ : D' ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hD'N)).1
          have hfm : HThetaFormula M θ fun ρ ↦
              ∃ p ∈ ρ 1, ZFSet.pair (ρ 0) (apply (ρ 2) p) ∈ ρ 3 := by htheta_auto
          have hle := CapturePatterns.le_def Pnk
          have hdef : Definable1 M fun s ↦ ∃ p ∈ D', Pnk.Le s (apply emb.fn p) := by
            zfdef [hle, def_app, app_mem]
          exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl (mp.iterP_mem (n + k)) hfm hdef
            [D', emb.fn, Pnk.le]
            (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                rcases hz with rfl | rfl | rfl
                · exact hD'N
                · exact hEmb_nkN
                · exact mp.iterLe_mem (n + k))
            fun _ _ ↦ by
              simp [ForcingPoset.Le, envCons_zero, envCons_succ]
        have hDup_den : Pnk.IsDense Dup := fun s hs ↦ by
          obtain ⟨q₀, hq₀, hred⟩ := emb.reduction s hs
          obtain ⟨p, hpD, hpq₀⟩ := hD'den q₀ hq₀
          obtain ⟨z, hz, hzp, hzs⟩ := hred p (ZFSet.mem_sep.mp hpD).2 hpq₀
          exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, p, hpD, hzp⟩, hzs⟩
        obtain ⟨s', hs'G, hs'D⟩ := hGxy.meets_dense Dup hDup_N hDup_den
        obtain ⟨_, p, hpD, hsp⟩ := ZFSet.mem_sep.mp hs'D
        have hfm : HThetaFormula M θ fun ρ ↦
            ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 2) (apply (ρ 3) (ρ 0)) ∈ ρ 4 := by htheta_auto
        obtain ⟨p', hp'N, hp'D, hsp'⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
          (l := [D', s', emb.fn, Pnk.le])
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with h | h | h | h <;> rw [h]
              · exact hD'N
              · exact (hGxy.subset s' hs'G).2
              · exact hEmb_nkN
              · exact mp.iterLe_mem (n + k))
          ⟨s', (hGxy.subset s' hs'G).2⟩
          ⟨p, hH _ (hEl.1 hD'N) hpD, hpD, hsp⟩
        change p' ∈ D' at hp'D
        change ZFSet.pair s' (apply emb.fn p') ∈ Pnk.le at hsp'
        exact ⟨p', ⟨(ZFSet.mem_sep.mp hp'D).2, hp'N, s', hs'G, hsp'⟩,
          (ZFSet.mem_sep.mp hp'D).1⟩⟩
  have hH_base : MatchesBase S n N x H := by
    intro a ha haN
    have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool δ := mem_pool.mpr (s.base.empty_valid δ)
    have hpa : ZFSet.pair a ∅ ∈ Pₙ.P := ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩
    have hpaN : ZFSet.pair a ∅ ∈ N := by
      have hH_p : ZFSet.pair a ∅ ∈ heredCardLtIn M θ :=
        pair_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 haN) (hEl.1 h0N)
      have hfm : HThetaFormula M θ fun ρ ↦ ρ 0 = ZFSet.pair (ρ 1) (ρ 2) :=
        HThetaFormula.eq (HThetaTerm.var 0)
          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2))
      obtain ⟨z, hzN, hzR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
        (l := [a, ∅]) (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                          rcases hz with rfl | rfl <;> assumption)
        ⟨∅, h0N⟩ ⟨ZFSet.pair a ∅, hH_p, rfl⟩
      exact hzR ▸ hzN
    have hemb_eq : apply emb.fn (ZFSet.pair a ∅) =
        ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) ∅ := by
      rw [← apply_baseEmbedIter S n ha, baseEmbedIter_comm S n k ha,
        apply_baseEmbedIter S (n + k) (apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha)]
    have hpr_eq : apply (padRightEmbedLift s c n k).fn a = padRight n k a := by
      have hfn : (padRightEmbedLift s c n k).fn = padZeroGraph c n k := rfl
      rw [hfn, apply_padZeroGraph c ha]
    have hpa_nkP : ZFSet.pair (padRight n k a) ∅ ∈ Pnk.P := by
      rw [← hpr_eq]
      exact ZFSet.pair_mem_prod.mpr
        ⟨apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha, h0_pool⟩
    have hpa_nkN : ZFSet.pair (padRight n k a) ∅ ∈ N := by
      have h := hemb_nk_appN (ZFSet.pair a ∅) hpa hpaN
      rwa [hemb_eq, hpr_eq] at h
    have hpr_N : padRight n k a ∈ N := by
      have hmem_pair : padRight n k a ∈ ({padRight n k a} : ZFSet.{u}) :=
        ZFSet.mem_singleton.mpr rfl
      have h1_in : ({padRight n k a} : ZFSet.{u}) ∈ ZFSet.pair (padRight n k a) ∅ := by
        simp [ZFSet.pair]
      have hpr_H : padRight n k a ∈ heredCardLtIn M θ :=
        hH _ (hH _ (hEl.1 hpa_nkN) h1_in) hmem_pair
      have hfm : HThetaFormula M θ fun ρ ↦ ∃ u ∈ heredCardLtIn M θ, ρ 1 = ZFSet.pair (ρ 0) u :=
        HThetaFormula.ex (HThetaFormula.eq (HThetaTerm.var 2)
          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))
      obtain ⟨z, hzN, u, -, hu⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
        (l := [ZFSet.pair (padRight n k a) ∅])
        (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rw [hz]; exact hpa_nkN)
        ⟨∅, h0N⟩
        ⟨padRight n k a, hpr_H, ∅, empty_mem_heredCardLtIn hθM hθReg.1 hωθ, rfl⟩
      exact (ZFSet.pair_inj.mp hu).1.symm ▸ hzN
    have hpr_B : padRight n k a ∈ (extraZeroLift s c (n + k)).P :=
      (ZFSet.pair_mem_prod.mp hpa_nkP).1
    have hmem_iff : ZFSet.pair a ∅ ∈ H ↔ ZFSet.pair (padRight n k a) ∅ ∈ G_xy := by
      change (ZFSet.pair a ∅ ∈ Pₙ.P ∧ ZFSet.pair a ∅ ∈ N ∧
        ∃ r ∈ G_xy, Pnk.Le r (apply emb.fn (ZFSet.pair a ∅))) ↔ _
      rw [hemb_eq, hpr_eq]
      refine ⟨fun ⟨_, _, r, hrG, hle⟩ ↦ hGxy.upward hrG hpa_nkP hpa_nkN hle,
        fun hG ↦ ⟨hpa, hpaN, _, hG, Pnk.le_refl _ hpa_nkP⟩⟩
    rw [hmem_iff, hBxy (padRight n k a) hpr_B hpr_N]
    exact on_concat_padRight_iff (s.ground_sub c.mem_X) hx hy ha
  have hH_ext : ExtendsElem S 0 n N G₀ H := by
    intro p hpP hpN
    rw [hExy p hpP hpN]
    have h0n : 0 + n = n := Nat.zero_add n
    have h1 : apply (S.emb 0 (n + k)).fn p = apply emb.fn (apply (S.emb 0 n).fn p) := by
      have aux : ∀ {a b : ℕ} (h : a = b) (p₀ : ZFSet.{u}),
          apply (S.emb a k).fn p₀ = apply (S.emb b k).fn p₀ := by
        rintro _ _ rfl _; rfl
      rw [S.emb_comm 0 n k hpP, aux h0n]
    have hemb_p : apply (S.emb 0 n).fn p ∈ Pₙ.P := by
      simpa only [h0n] using (S.emb 0 n).apply_mem_P hpP
    have hle_eq : ∀ {a b : ℕ} (_ : a = b) (x₁ x₂ : ZFSet.{u}),
        (S.iters a).poset.Le x₁ x₂ ↔ (S.iters b).poset.Le x₁ x₂ := by
      rintro _ _ rfl _ _; exact Iff.rfl
    constructor
    · rintro ⟨r, hrG, hrp⟩
      refine ⟨apply (S.emb 0 n).fn p, ⟨hemb_p, hemb_appN n p hpP hpN, r, hrG, ?_⟩, ?_⟩
      · rw [← h1]; exact (hle_eq (Nat.zero_add (n + k)) _ _).mp hrp
      · exact (hle_eq h0n.symm _ _).mp (Pₙ.le_refl _ hemb_p)
    · rintro ⟨q, hqH, hqp⟩
      obtain ⟨r, hrG, hrq⟩ := hqH.2.2
      exact ⟨r, hrG, (hle_eq (Nat.zero_add (n + k)).symm _ _).mp (by
        rw [h1]
        exact Pnk.le_trans hrq (emb.mono q hqH.1 _ hemb_p ((hle_eq h0n _ _).mp hqp)))⟩
  have hEq : G_x = H := elemUnique_of_towerRO mp R hpow_P0 hEmbN hemb_appN hG₀ hx hxd hxN
    hGx hH_gen hBx hH_base hEx hH_ext
  intro p hpP hpN
  change p ∈ G_x ↔ ∃ r ∈ G_xy, Pnk.Le r (apply emb.fn p)
  rw [hEq]
  exact ⟨fun hp ↦ hp.2.2, fun hex ↦ ⟨hpP, hpN, hex⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
