/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanFinish
public import TopologyByExample.Forcing.CaptureTheta.FanLiftUltra
public import TopologyByExample.Forcing.CaptureTheta.DetCodeOps
public import TopologyByExample.Forcing.CaptureRank.Borel

/-!
# Final assembly of `IndExtState.step_fan` (Case 1 Laver-fan `L` step)

Completes the Case 1 Laver-fan (`L`) successor step on `IndExtState`:

1. Shared `N[G₀ ∩ N] ≺ H(θ)^{W₀}` reflection helpers, uniform code map
   `build_laver_code_map`, `evalLaverNice_mem_fanPoset_zero`, and
   `evalLaverNice_mem_fanPoset`.
2. `coupleFanFilter_directed`.
3. `fan_winning_tree_hit` and `coupleFanFilter_isElemGeneric`.
4. `G₀'_elem_eq_couple_fan`, `indGenAt_fan_step`, `elemExtAt_fan_step`,
   `hasIndExt_fan_step`, and `IndExtState.step_fan`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep CaptureRank TagPartition Tools

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Shared `H(θ)` helpers, `build_laver_code_map`, and `evalLaverNice_mem_fanPoset` -/

/-- `finSeqs ZFSet.omega ⊆ N` whenever `N ≺ H(θ)^M` contains `∅`. -/
private theorem finSeqs_sub_N_fd {M : CTM.{u}} {θ N : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N) (h0N : (∅ : ZFSet.{u}) ∈ N) :
    finSeqs ZFSet.omega.{u} ⊆ N := by
  have hωS := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have haux : ∀ m : ℕ, ∀ t, ZFSet.IsFunc (zfNat m) ZFSet.omega.{u} t → t ∈ N := fun m ↦ by
    induction m with
    | zero =>
      intro t ht
      have he : t = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      exact he ▸ h0N
    | succ m ih =>
      intro t ht
      have hm : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert (zfNat m) (zfNat m)
      obtain ⟨y, hy, huniq⟩ := ht.2 _ hm
      have hyN : y ∈ N := hωS (ZFSet.pair_mem_prod.mp (ht.1 hy)).2
      have hpairN := elemSubmodel_pair_mem hθM hθReg hωθ hEl (hωS (zfNat_mem_omega m)) hyN
      have hsub : restrict t (zfNat m) ∈ N := ih _ ⟨fun z hz ↦ by
          obtain ⟨hz1, i, hi, w, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (ht.1 hz1)).2⟩,
        fun i hi ↦ by
          obtain ⟨w, hw, hu⟩ := ht.2 i (ZFSet.mem_insert_of_mem _ hi)
          exact ⟨w, pair_mem_restrict.mpr ⟨hw, hi⟩,
            fun w' hw' ↦ hu w' (mem_restrict.mp hw').1⟩⟩
      have heq : t = insert (ZFSet.pair (zfNat m) y) (restrict t (zfNat m)) :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ by
          obtain ⟨i, hi, w, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
          rcases ZFSet.mem_insert_iff.mp hi with rfl | hlt
          · rw [huniq w hz]; exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hlt⟩),
          fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hy) fun hr ↦ (mem_restrict.mp hr).1⟩
      rw [heq]; exact elemSubmodel_insert_mem hθM hθReg hωθ hEl hpairN hsub
  intro t ht
  obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  exact haux k t htf

/-- `pair_mem_ff` helper for `HThetaFormula`. -/
private theorem ht_pm {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {a b c : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : HThetaTerm M θ a) (hb : HThetaTerm M θ b) (hc : HThetaTerm M θ c) :
    HThetaFormula M θ fun ρ ↦ ZFSet.pair (a ρ) (b ρ) ∈ c ρ :=
  HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ ha hb) hc

/-- Bounded universal quantifier for `HThetaFormula`. -/
private theorem ht_ball {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ha : HThetaTerm M θ a) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ fun ρ ↦ ∀ z ∈ a ρ, P (envCons z ρ) :=
  (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) ha.shift).imp hP)).of_iff
    fun ρ hρ ↦ forall_congr' fun _ ↦
      ⟨fun h hz ↦ h (heredCardLtIn_isTransitive hθM hθReg.1 _ (ha.mem ρ hρ) hz) hz,
       fun h _ hz ↦ h hz⟩

/-- Bounded existential quantifier for `HThetaFormula`. -/
private theorem ht_bex {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ha : HThetaTerm M θ a) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ fun ρ ↦ ∃ z ∈ a ρ, P (envCons z ρ) :=
  (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) ha.shift).and hP)).of_iff
    fun ρ hρ ↦ exists_congr fun _ ↦
      ⟨fun ⟨_, hz, hp⟩ ↦ ⟨hz, hp⟩,
       fun ⟨hz, hp⟩ ↦ ⟨heredCardLtIn_isTransitive hθM hθReg.1 _ (ha.mem ρ hρ) hz, hz, hp⟩⟩

/-- `HThetaTerm` for `snocSeq t k`. -/
private theorem htt_snoc {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tt tk : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ tt) (hk : HThetaTerm M θ tk) :
    HThetaTerm M θ (fun ρ ↦ snocSeq (tt ρ) (tk ρ)) :=
  (HThetaTerm.insert hθM hθReg hωθ
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.dom hθM hθReg.1 ht) hk) ht).of_eq
    fun _ _ ↦ rfl

/-- Local definability helper for `ne = normElem one r`. -/
private theorem def_normElem_eq_fd {W : Set ZFSet.{u}} [TransitiveModel W]
    {one : ZFSet.{u}} (h1m : one ∈ W) :
    Definable2 W fun ne r ↦ ne = normElem one r := by
  have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have h : Definable2 W fun ne r ↦
      (r = one ∧ ∀ x ∈ W, x ∉ ne) ∨ (r ≠ one ∧ ∀ x ∈ W, x ∈ ne ↔ x = r) := by zfdef
  refine h.of_iff fun ρ hρ ↦ by
    dsimp only; unfold normElem
    by_cases he : ρ 1 = one
    · simp only [he, ↓reduceIte, true_and, ne_eq, not_true_eq_false, false_and, or_false]
      exact ⟨fun h0 ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ (h0 x (TransitiveModel.trans (M := W) (hρ 0) hx)
          hx).elim, fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩,
        fun h0 _ _ hx ↦ ZFSet.notMem_empty _ (h0 ▸ hx)⟩
    · simp only [he, ↓reduceIte, false_and, false_or, ne_eq, not_false_eq_true, true_and]
      exact ⟨fun hs ↦ ZFSet.ext fun x ↦ by
          by_cases hx : x ∈ W
          · exact (hs x hx).trans ZFSet.mem_singleton.symm
          · exact ⟨fun hx' ↦ (hx (TransitiveModel.trans (hρ 0) hx')).elim,
              fun hx' ↦ (hx ((ZFSet.mem_singleton.mp hx') ▸ hρ 1)).elim⟩,
        fun hs x _ ↦ by rw [hs]; exact ZFSet.mem_singleton⟩

/-- Membership of `normElem one r` in any transitive model `W` containing `r`. -/
private theorem normElem_mem_fd {W : Set ZFSet.{u}} [TransitiveModel W] {one r : ZFSet.{u}}
    (hr : r ∈ W) : normElem one r ∈ W := by
  unfold normElem; split_ifs
  · exact empty_mem W
  · simpa using upair_mem hr hr

/-- `HThetaTerm` for `normElem one r`. -/
private theorem htt_normElem {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {t1 tr : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h1 : HThetaTerm M θ t1) (hr : HThetaTerm M θ tr) :
    HThetaTerm M θ (fun ρ ↦ normElem (t1 ρ) (tr ρ)) := by
  have he := HThetaTerm.empty hθM hθReg.1 hωθ
  have hs := HThetaTerm.insert hθM hθReg hωθ hr he
  refine ⟨fun ρ hρ ↦ by
      unfold normElem; split_ifs
      · exact he.mem ρ hρ
      · exact hs.mem ρ hρ,
    (((HThetaFormula.eq h1.shift hr.shift).and (HThetaFormula.eq (HThetaTerm.var 0) he.shift)).or
      ((HThetaFormula.eq h1.shift hr.shift).not.and
        (HThetaFormula.eq (HThetaTerm.var 0) hs.shift))).of_iff fun ρ _ ↦ by
      unfold normElem; dsimp only [envCons_zero, envCons_succ]
      by_cases h : t1 (fun i ↦ ρ (i + 1)) = tr (fun i ↦ ρ (i + 1))
      · simp [h]
      · simp [h, Ne.symm h]⟩

/-- `HThetaFormula` for `c = consSeq k s` over `H(θ)^W`. -/
private theorem ht_consSeq_eq {W : Set ZFSet.{u}} [TransitiveModel W]
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tc tk ts : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hc : HThetaTerm W θ tc) (hk : HThetaTerm W θ tk) (hs : HThetaTerm W θ ts) :
    HThetaFormula W θ fun ρ ↦ tc ρ = consSeq (tk ρ) (ts ρ) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have h0t := HThetaTerm.zfNat hθW hθReg hωθ 0
  have hωt := HThetaTerm.omega hθW hθReg.1 hωθ
  have hfm : HThetaFormula W θ fun ρ ↦
      ∀ z ∈ heredCardLtIn W θ, z ∈ tc ρ ↔
        z = ZFSet.pair (zfNat 0) (tk ρ) ∨
        ∃ j ∈ dom (ts ρ), z = ZFSet.pair (insert j j) (apply (ts ρ) j) ∧
          insert j j ∈ ZFSet.omega.{u} ∧ apply (ts ρ) j ∈ ZFSet.omega.{u} :=
    HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) hc.shift)
      ((HThetaFormula.eq (HThetaTerm.var 0)
          (HThetaTerm.pair hθW hθReg hωθ h0t hk.shift)).or
        (ht_bex hθW hθReg (HThetaTerm.dom hθW hθReg.1 hs.shift)
          ((HThetaFormula.eq (HThetaTerm.var 1)
              (HThetaTerm.pair hθW hθReg hωθ
                (HThetaTerm.insert hθW hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 0))
                (HThetaTerm.apply hθW hθReg.1 hs.shift.shift (HThetaTerm.var 0)))).and
            ((HThetaFormula.mem
                (HThetaTerm.insert hθW hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 0))
                hωt).and
              (HThetaFormula.mem
                (HThetaTerm.apply hθW hθReg.1 hs.shift.shift (HThetaTerm.var 0))
                hωt))))))
  exact hfm.of_iff fun ρ hρ ↦ by
    have hsm := ((mem_heredCardLtIn hθW hθReg.1).mp (hs.mem ρ hρ)).1
    have hcsH : consSeq (tk ρ) (ts ρ) ∈ heredCardLtIn W θ :=
      insert_mem_heredCardLtIn hθW hθReg hωθ
        (pair_mem_heredCardLtIn hθW hθReg hωθ
          (hH _ (omega_mem_heredCardLtIn hθW hθReg.1 hωθ) (zfNat_mem_omega 0)) (hk.mem ρ hρ))
        (subset_mem_heredCardLtIn_of_mem hθW hθReg.1
          (pairSep_mem (by
            have _ := dom_mem hsm; have _ := hsm
            zfdef [def_app, app_mem]) omega_mem omega_mem)
          (prod_mem_heredCardLtIn hθW hθReg hωθ
            (omega_mem_heredCardLtIn hθW hθReg.1 hωθ)
            (omega_mem_heredCardLtIn hθW hθReg.1 hωθ))
          Filling.pairSep_subset)
    have hmem_cs : ∀ z, z ∈ consSeq (tk ρ) (ts ρ) ↔
        z = ZFSet.pair (zfNat 0) (tk ρ) ∨
        ∃ j ∈ dom (ts ρ), z = ZFSet.pair (insert j j) (apply (ts ρ) j) ∧
          insert j j ∈ ZFSet.omega.{u} ∧ apply (ts ρ) j ∈ ZFSet.omega.{u} := fun z ↦ by
      unfold consSeq; rw [ZFSet.mem_insert_iff]
      refine or_congr_right ⟨fun hz ↦ ?_, fun ⟨j, hj, he, hi, hy⟩ ↦ ?_⟩
      · obtain ⟨i, hi, y, hy, rfl, j, hj, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz
        exact ⟨j, hj, rfl, hi, hy⟩
      · subst he; exact Filling.pair_mem_pairSep.mpr ⟨hi, hy, j, hj, rfl, rfl⟩
    constructor
    · intro hall; exact ZFSet.ext fun z ↦ by
        by_cases hz : z ∈ heredCardLtIn W θ
        · exact (hall z hz).trans (hmem_cs z).symm
        · exact ⟨fun h ↦ (hz (hH _ (hc.mem ρ hρ) h)).elim,
            fun h ↦ (hz (hH _ hcsH h)).elim⟩
    · intro he z _; rw [he]; exact hmem_cs z

/-- `HThetaFormula` for `IsWFCode W C (zfNat n)` when `aleph1In W ∈ θ` and `tfs = finSeqs ω`. -/
private theorem ht_isWFCode {W : Set ZFSet.{u}} [TransitiveModel W]
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (h1θ : aleph1In W ∈ θ)
    (n : ℕ) {tC tfs : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hC : HThetaTerm W θ tC) (_hfs : HThetaTerm W θ tfs)
    (hfseq : ∀ ρ, (∀ i, ρ i ∈ heredCardLtIn W θ) → tfs ρ = finSeqs ZFSet.omega.{u}) :
    HThetaFormula W θ fun ρ ↦ IsWFCode W (tC ρ) (zfNat n) := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hωt := HThetaTerm.omega hθW hθReg.1 hωθ
  have hnt := HThetaTerm.zfNat hθW hθReg hωθ n
  have h0t := HThetaTerm.zfNat hθW hθReg hωθ 0
  have h1t := HThetaTerm.zfNat hθW hθReg hωθ 1
  have h2t := HThetaTerm.zfNat hθW hθReg hωθ 2
  have he := HThetaTerm.empty hθW hθReg.1 hωθ
  -- 1. Determinism: `∀ s y1 y2 ∈ H, (s, y1) ∈ C → (s, y2) ∈ C → y1 = y2`
  have hdet := HThetaFormula.all (HThetaFormula.all (HThetaFormula.all
    (((ht_pm hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1) (hC.shiftN 3)).and
      (ht_pm hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0) (hC.shiftN 3))).imp
      (HThetaFormula.eq (HThetaTerm.var 1) (HThetaTerm.var 0)))))
  -- 2. Well-formed entries: `∀ w ∈ C, ∃ s y, w = (s, y) ∧ IsFunc (dom s) ω s ∧ dom s ∈ ω ∧ tag`
  have hisF := HThetaFormula.app₃
    (htheta_of_pureDelta0 hθW hθReg.1 (Forcing.PureDelta0.isFunc 0 1 2))
    (HThetaTerm.dom hθW hθReg.1 (HThetaTerm.var 1)) hωt.shift.shift.shift (HThetaTerm.var 1)
  have htag := (HThetaFormula.eq (HThetaTerm.var 0) h0t).or
    ((HThetaFormula.eq (HThetaTerm.var 0) h1t).or
      (ht_bex hθW hθReg hnt
        (ht_bex hθW hθReg hωt
          (ht_bex hθW hθReg hωt
            (HThetaFormula.eq (HThetaTerm.var 3)
              (HThetaTerm.pair hθW hθReg hωθ h2t
                (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 2)
                  (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))))))))
  have hwf := ht_ball hθW hθReg hC
    (HThetaFormula.ex (HThetaFormula.ex
      ((HThetaFormula.eq (HThetaTerm.var 2)
          (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))).and
        (hisF.and ((HThetaFormula.mem (HThetaTerm.dom hθW hθReg.1 (HThetaTerm.var 1)) hωt).and
          htag)))))
  -- 3. Ranking: `∃ D α r, IsOrdinal α ∧ IsFunc D α r ∧ ∅ ∈ D ∧ ∀ s ∈ D, ...`
  have hOrd := HThetaFormula.app₁
    (htheta_of_pureDelta0 hθW hθReg.1 (Forcing.PureDelta0.isOrdinal 0)) (HThetaTerm.var 1)
  have hrFn := HThetaFormula.app₃
    (htheta_of_pureDelta0 hθW hθReg.1 (Forcing.PureDelta0.isFunc 0 1 2))
    (HThetaTerm.var 2) (HThetaTerm.var 1) (HThetaTerm.var 0)
  have hch_ok : ∀ {tt : (ℕ → ZFSet.{u}) → ZFSet.{u}},
      HThetaTerm W θ tt →
      HThetaFormula W θ fun ρ ↦ ∃ st ∈ ρ 3, st = tt ρ ∧
        ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair (ρ 0) γ ∈ ρ 1 ∧ ZFSet.pair st γ' ∈ ρ 1 :=
    fun htt ↦ ht_bex hθW hθReg (HThetaTerm.var 3)
      ((HThetaFormula.eq (HThetaTerm.var 0) htt.shift).and
        (ht_bex hθW hθReg (HThetaTerm.var 3)
          (ht_bex hθW hθReg (HThetaTerm.var 0)
            ((ht_pm hθW hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 4)).and
              (ht_pm hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0) (HThetaTerm.var 4))))))
  have hrank := HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex
    (hOrd.and (hrFn.and ((HThetaFormula.mem he (HThetaTerm.var 2)).and
      (ht_ball hθW hθReg (HThetaTerm.var 2)
        -- `0=s, 1=r, 2=α, 3=D`
        ((ht_bex hθW hθReg hnt
            (ht_bex hθW hθReg hωt
              (ht_bex hθW hθReg hωt
                (ht_pm hθW hθReg hωθ (HThetaTerm.var 3)
                  (HThetaTerm.pair hθW hθReg hωθ h2t
                    (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 2)
                      (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))))
                  (hC.shiftN 7))))).or
         (((ht_pm hθW hθReg hωθ (HThetaTerm.var 0) h0t (hC.shiftN 4)).and
            (hch_ok (htt_snoc hθW hθReg hωθ (HThetaTerm.var 0) h0t))).or
          ((ht_pm hθW hθReg hωθ (HThetaTerm.var 0) h1t (hC.shiftN 4)).and
            (ht_ball hθW hθReg hωt
              (ht_bex hθW hθReg (HThetaTerm.var 4)
                ((HThetaFormula.eq (HThetaTerm.var 0)
                    (htt_snoc hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1))).and
                  (ht_bex hθW hθReg (HThetaTerm.var 4)
                    (ht_bex hθW hθReg (HThetaTerm.var 0)
                      ((ht_pm hθW hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 1)
                          (HThetaTerm.var 5)).and
                        (ht_pm hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0)
                          (HThetaTerm.var 5)))))))))))))))))
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hfsH := finSeqs_mem_heredCardLtIn hθW hθReg hωθ (omega_mem_heredCardLtIn hθW hθReg.1 hωθ)
  refine (hdet.and (hwf.and hrank)).of_iff fun ρ hρ ↦ ?_
  have _ := hfseq ρ hρ
  have hCm := ((mem_heredCardLtIn hθW hθReg.1).mp (hC.mem ρ hρ)).1
  have hCH := hC.mem ρ hρ
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hd, hw, D, hDH, α, hαH, r, hrH, hord, hrf, hd0, hall⟩
    have hDm := ((mem_heredCardLtIn hθW hθReg.1).mp hDH).1
    have hαm := ((mem_heredCardLtIn hθW hθReg.1).mp hαH).1
    have hrm := ((mem_heredCardLtIn hθW hθReg.1).mp hrH).1
    refine ⟨fun s _ y1 _ y2 _ h1 h2 ↦
        hd s (hH _ (hH _ (hH _ hCH h1) (ZFSet.mem_pair.mpr (.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl))
          y1 (hH _ (hH _ (hH _ hCH h1) (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
          y2 (hH _ (hH _ (hH _ hCH h2) (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
          ⟨h1, h2⟩,
      fun w hwm ↦ by
        obtain ⟨s, _, y, _, hwe, hsf, hdl, ht⟩ := hw w hwm
        have hsm : s ∈ W := TransitiveModel.trans (TransitiveModel.trans
          (hwe ▸ TransitiveModel.trans hCm hwm) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
        have hym : y ∈ W := TransitiveModel.trans (TransitiveModel.trans
          (hwe ▸ TransitiveModel.trans hCm hwm) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        exact ⟨s, hsm, y, hym, hwe, hsf, hdl, ht⟩,
      D, hDm, α, hαm, r, hrm, hord, hrf, hd0, fun s hs ↦ ?_⟩
    rcases hall s hs with ⟨i, hi, j, hj, b, hb, hc⟩ |
      ⟨hc0, st, hst, hste, γ, hγ, γ', hγ', hsγ, hstγ⟩ | ⟨hc1, hch⟩
    · exact Or.inl ⟨i, hi, j, hj, b, hb, hc⟩
    · rw [hste] at hst hstγ
      exact Or.inr (Or.inl ⟨hc0, _, hst, rfl, γ, hγ, γ', hγ', hsγ, hstγ⟩)
    · refine Or.inr (Or.inr ⟨hc1, fun m hm ↦ ?_⟩)
      obtain ⟨st, hst, hste, γ, hγ, γ', hγ', hsγ, hstγ⟩ := hch m hm
      rw [hste] at hst hstγ
      exact ⟨_, hst, rfl, γ, hγ, γ', hγ', hsγ, hstγ⟩
  · intro hwfC
    obtain ⟨A, _, hEv⟩ := (isWFCode_iff_exists_hasEval hCm).mp hwfC
    obtain ⟨E, hEm, α₀, hα₀, rk, hrkm, hce, hd0, _⟩ := hasEval_countable_rank hEv
    have hα₀m : α₀ ∈ W := TransitiveModel.trans (M := W) aleph1In_mem hα₀
    have hDsub : dom E ⊆ finSeqs ZFSet.omega.{u} := fun s hs ↦ by
      rcases hce.node s hs with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _⟩ | ⟨hc, _⟩ <;>
        exact (ZFSet.pair_mem_prod.mp (hEv.1 hc)).1
    have hDH := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 (dom_mem hEm) hfsH hDsub
    have hαH : α₀ ∈ heredCardLtIn W θ :=
      ordinal_mem_heredCardLtIn hθW hθReg.1 (hθReg.1.1.isTransitive.mem_trans hα₀ h1θ)
    have hrf : ZFSet.IsFunc (dom E) α₀ rk :=
      ⟨fun z hz ↦ by
          obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
          have ha : a ∈ dom E := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
          exact ZFSet.pair_mem_prod.mpr ⟨ha,
            (apply_eq_of_mem hce.rFun hz).symm ▸ hce.rank_mem a ha⟩,
        fun a ha ↦ ⟨apply rk a, pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ha),
          fun b hb ↦ (apply_eq_of_mem hce.rFun hb).symm⟩⟩
    have hrH := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hrkm
      (prod_mem_heredCardLtIn hθW hθReg hωθ hDH hαH) hrf.1
    refine ⟨fun s hs _ _ _ _ ⟨h1, h2⟩ ↦ hwfC.1 s
        ((mem_heredCardLtIn hθW hθReg.1).mp hs).1
        _ (TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hCm h1)
            (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        _ (TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hCm h2)
            (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))) h1 h2,
      fun w hwm ↦ by
        obtain ⟨s, _, y, _, he, hsf, hdl, ht⟩ := hwfC.2.1 w hwm
        have hsH := hH _ (hH _ (he ▸ hH _ hCH hwm) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
        have hyH := hH _ (hH _ (he ▸ hH _ hCH hwm) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        exact ⟨s, hsH, y, hyH, he, hsf, hdl, ht⟩,
      dom E, hDH, α₀, hαH, rk, hrH, hce.ord, hrf, hd0, fun s hs ↦ ?_⟩
    rcases hce.node s hs with ⟨i, hi, j, hj, b, _, hc, _⟩ | ⟨hc, hst, hlt, _⟩ | ⟨hc, hch, _⟩
    · have hbω : b ∈ ZFSet.omega.{u} := by
        have hpr := (ZFSet.pair_mem_prod.mp (hEv.1 hc)).2
        rcases ZFSet.mem_union.mp hpr with h01 | h2'
        · exfalso; rcases ZFSet.mem_pair.mp h01 with h0' | h1'
          · have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
              h0' ▸ ZFSet.mem_pair.mpr (.inl rfl)
            exact ZFSet.notMem_empty _ hm
          · have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
              h1' ▸ ZFSet.mem_pair.mpr (.inl rfl)
            have h0e : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := ZFSet.mem_singleton.mp hm
            exact ZFSet.notMem_empty _ (h0e ▸ ZFSet.mem_singleton.mpr rfl)
        · obtain ⟨_, _, _, _, _, b', hb', he'⟩ := ZFSet.mem_sep.mp h2'
          exact (ZFSet.pair_inj.mp ((ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he').2).2)).2 ▸ hb'
      exact Or.inl ⟨i, hi, j, hj, b, hbω, hc⟩
    · exact Or.inr (Or.inl ⟨hc, snocSeq s (zfNat 0), hst, rfl,
        apply rk s, apply_mem_codomain hrf hs, apply rk (snocSeq s (zfNat 0)), hlt,
        pair_apply_mem (isFunction_of_isFunc hrf) (dom_eq_of_isFunc hrf ▸ hs),
        pair_apply_mem (isFunction_of_isFunc hrf) (dom_eq_of_isFunc hrf ▸ hst)⟩)
    · refine Or.inr (Or.inr ⟨hc, fun m hm ↦ ?_⟩)
      obtain ⟨hst, hlt⟩ := hch m hm
      exact ⟨snocSeq s m, hst, rfl,
        apply rk s, apply_mem_codomain hrf hs, apply rk (snocSeq s m), hlt,
        pair_apply_mem (isFunction_of_isFunc hrf) (dom_eq_of_isFunc hrf ▸ hs),
        pair_apply_mem (isFunction_of_isFunc hrf) (dom_eq_of_isFunc hrf ▸ hst)⟩

/-- `N[G₀ ∩ N] ≺ H(θ)^{W₀}` from `hpow_P0` and `HasCCC`. -/
theorem elemSubmodel_W0 {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) :
    IsCountableElemSubmodel (s.middle.extend (S.iters 0).poset hG₀).carrier
      (genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀)
      (heredCardLtIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ) :=
  Tools.elemSubmodel_of_isNGenericIn s.middle (S.iters 0).poset
    (s.ground_sub gm.theta_mem) mp.theta_reg_M
    (omega_mem_of_aleph1_mem mp.theta_reg_M mp.aleph1_lt_theta)
    hpow_P0 mp.elem (mp.iterP_mem 0) (mp.iterLe_mem 0)
    (isNGenericIn_one_of_ccc (S.cccs 0) (s.ground_sub gm.theta_mem) mp.theta_reg_M
      mp.aleph1_lt_theta mp.elem.2.2 (mp.iterP_mem 0) (mp.iterLe_mem 0))
    hG₀ hG₀.one_mem

/-- Local helper: `evalLaverNice P₀ (G₀ ∩ N) τ = val (normFilter P₀ G₀) τ` when `τ ∈ N`
is a countable `laverNiceB` name over a ccc poset `P₀`. -/
theorem evalLaverNice_eq_val_zero {M : CTM.{u}} {P₀ : ForcingPoset M.carrier}
    (hccc : HasCCC M.carrier P₀) {θ N τ : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h1₀N : P₀.one ∈ N)
    (hτN : τ ∈ N) (hτ : τ ∈ laverNiceB M.carrier (normPoset P₀).P (normPoset P₀).le)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀) :
    evalLaverNice P₀ { p | p ∈ G₀ ∧ p ∈ N } τ = val (normFilter P₀ G₀) τ := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hτsubN : τ ⊆ N :=
    elemSubmodel_countable_subset hθM hθReg hωθ hEl hτN (isCountableIn_laverNiceB hccc hτ)
  rw [← evalLaverNice_eq_val hG₀ hτ]
  ext t; simp only [mem_evalLaverNice]
  refine and_congr_right fun _ ↦ exists_congr fun r ↦ ?_
  constructor
  · rintro ⟨⟨hrG, _⟩, hp⟩; exact ⟨hrG, hp⟩
  · rintro ⟨hrG, hp⟩
    refine ⟨⟨hrG, ?_⟩, hp⟩
    have hprN := hτsubN hp
    have hneN := (elemSubmodel_pair_proj_mem hθM hθReg hEl hprN).2
    by_cases h1 : r = P₀.one
    · exact h1 ▸ h1₀N
    · have hne : normElem P₀.one r = {r} := by unfold normElem; exact ite_eq_right h1
      rw [hne] at hneN
      obtain ⟨x, hxN, hx⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        (l := [{r}]) (by simp [hneN]) ⟨{r}, hneN⟩
        ⟨r, hH _ (hEl.1 hneN) (ZFSet.mem_singleton.mpr rfl), ZFSet.mem_singleton.mpr rfl⟩
      exact (ZFSet.mem_singleton.mp hx) ▸ hxN

/-- `evalLaverNice P₀ (G₀ ∩ N) τ ∈ F₀.poset.P` with stem `apply m (unpack e).1` (case `n = 0`). -/
theorem evalLaverNice_mem_fanPoset_zero {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : CaptureIteration.Table (normPoset (S.iters 0).poset) m (U 0) (X 0) true)
    (h1₀N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (hXN : X 0 ∈ gm.middleSubmodel)
    {e : ZFSet.{u}} (he : e ∈ entries s.middle.carrier true) (heN : e ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) :
    let F := L.fan.system (normFilter_generic hG₀)
    let T := evalLaverNice (S.iters 0).poset { p | p ∈ G₀ ∧ p ∈ gm.middleSubmodel } (apply (X 0) e)
    T ∈ F.poset.P ∧ F.Stem T (apply m (Capture.Trace.unpack e).1) := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have hτN := elemSubmodel_apply_mem_h hθM hθReg hEl hXN heN
  have hτ := apply_mem_codomain L.indexes.1 he
  obtain ⟨k, hk, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
  have hgood := L.indexes.2.1 k hk ξ hξ
  have hτ_name : Name (normPoset (S.iters 0).poset) (apply (X 0) (ZFSet.pair k ξ)) :=
    nice_name L.top hτ
  have hval := (good_iff L.top L.fan (L.numbering.stem_at k) hτ_name).mp hgood
    (normFilter (S.iters 0).poset G₀) (normFilter_generic hG₀)
  have heq := evalLaverNice_eq_val_zero (S.cccs 0) hθM hθReg h1θ hEl h1₀N hτN hτ hG₀
  have hupk : (Capture.Trace.unpack (ZFSet.pair k ξ)).1 = k := by
    rw [Capture.Trace.unpack_pair]
  rw [heq, hupk]; exact hval

/-- Helper: `evalCodeOn W n (unionCode n F) z` across an extension `V ⊆ W`. -/
private theorem evalCodeOn_unionCode_sub {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (hVW : V ⊆ W) {n : ℕ} {F z : ZFSet.{u}}
    (hFm : F ∈ V) (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    (hev : ∀ k ∈ ZFSet.omega.{u}, ∃ A ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (apply F k) A)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (unionCode n F) z ↔ ∃ k ∈ ZFSet.omega.{u}, evalCodeOn W n (apply F k) z := by
  classical
  have hev' : ∀ k ∈ ZFSet.omega.{u},
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply F k) A := fun k hk ↦ by
    obtain ⟨A, _, hA⟩ := hev k hk
    exact hasEval_cantor_lift hVW (apply_mem hFm (TransitiveModel.trans (M := V) omega_mem hk)) hA
  choose A' hA' using fun k (hk : k ∈ ZFSet.omega.{u}) ↦ hev' k hk
  refine evalCodeOn_unionCode (hVW hFm) hsub (A := fun k ↦
      if hk : k ∈ ZFSet.omega.{u} then A' k hk else ∅)
    (fun k hk ↦ by simp only [dite_eq_left hk]; exact (hA' k hk).2) hz

/-- Helper: `evalCodeOn W n (negCode C) z` across an extension `V ⊆ W`. -/
private theorem evalCodeOn_negCode_sub {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (hVW : V ⊆ W) {n : ℕ} {C A z : ZFSet.{u}}
    (hCm : C ∈ V) (hev : HasEval V (cantorRealsIn V) (zfNat n) C A)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (negCode C) z ↔ ¬ evalCodeOn W n C z := by
  obtain ⟨A', _, hA'⟩ := hasEval_cantor_lift hVW hCm hev
  exact evalCodeOn_negCode hA' hz

/-- Helper: extract a surjection `f ∈ N` with `IsFunc ω B f` for any nonempty countable `B ∈ N`. -/
private theorem exists_omega_surj_in_N {M : CTM.{u}} {θ N B : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) (hBN : B ∈ N) (hBcnt : IsCountableIn M.carrier B)
    (hne : ∃ b, b ∈ B) :
    ∃ f ∈ N, ZFSet.IsFunc ZFSet.omega.{u} B f ∧ ∀ b ∈ B, ∃ k ∈ ZFSet.omega.{u}, apply f k = b := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hBm : B ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBN)).1
  obtain ⟨b₀, hb₀⟩ := hne
  obtain ⟨g, hgm, hg⟩ := hBcnt
  let f := ZFSet.sep (fun p ↦ ∃ k ∈ ZFSet.omega.{u},
      (∃ b ∈ B, ZFSet.pair b k ∈ g ∧ p = ZFSet.pair k b) ∨
      ((∀ b ∈ B, ZFSet.pair b k ∉ g) ∧ p = ZFSet.pair k b₀)) (ZFSet.prod ZFSet.omega.{u} B)
  have hfm : f ∈ M.carrier := by
    have _ : b₀ ∈ M.carrier := TransitiveModel.trans hBm hb₀
    exact sep_mem_of_definable (by zfdef) (prod_mem omega_mem hBm)
  have hff : ZFSet.IsFunc ZFSet.omega.{u} B f := ⟨ZFSet.sep_subset, fun k hk ↦ by
    by_cases hex : ∃ b ∈ B, ZFSet.pair b k ∈ g
    · obtain ⟨b, hb, hbk⟩ := hex
      refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hb⟩, k, hk,
          Or.inl ⟨b, hb, hbk, rfl⟩⟩, fun b' hb' ↦ ?_⟩
      rcases (ZFSet.mem_sep.mp hb').2 with ⟨_, _, hdisj⟩
      · rcases hdisj with ⟨b'', hb'', hbk'', he⟩ | ⟨hno, he⟩
        · obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he
          subst he1; subst he2
          exact hg.2 b' hb'' b hb k hk hbk'' hbk
        · have he1 := (ZFSet.pair_inj.mp he).1; subst he1
          exact (hno b hb hbk).elim
    · push Not at hex
      refine ⟨b₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hb₀⟩, k, hk,
          Or.inr ⟨hex, rfl⟩⟩, fun b' hb' ↦ ?_⟩
      rcases (ZFSet.mem_sep.mp hb').2 with ⟨_, _, ⟨b'', hb'', hbk'', he⟩ | ⟨_, he⟩⟩
      · have he1 := (ZFSet.pair_inj.mp he).1; subst he1
        exact (hex b'' hb'' hbk'').elim
      · exact (ZFSet.pair_inj.mp he).2⟩
  have hfsurj : ∀ b ∈ B, ∃ k ∈ ZFSet.omega.{u}, apply f k = b := fun b hb ↦ by
    obtain ⟨k, hbk, _⟩ := hg.1.2 b hb
    have hk : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hg.1.1 hbk)).2
    exact ⟨k, hk, apply_eq_of_mem (isFunction_of_isFunc hff)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hb⟩, k, hk, Or.inl ⟨b, hb, hbk, rfl⟩⟩)⟩
  have hfH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfm
    (prod_mem_heredCardLtIn hθM hθReg hωθ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ) (hEl.1 hBN))
    hff.1
  have hfm_ht : HThetaFormula M.carrier θ fun ρ ↦
      ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) ∧ ∀ b ∈ ρ 2, ∃ k ∈ ρ 1, ZFSet.pair k b ∈ ρ 0 :=
    (HThetaFormula.app₃ (htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isFunc 0 1 2))
      (HThetaTerm.var 1) (HThetaTerm.var 2) (HThetaTerm.var 0)).and
      (ht_ball hθM hθReg (HThetaTerm.var 2)
        (ht_bex hθM hθReg (HThetaTerm.var 2)
          (ht_pm hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2))))
  obtain ⟨f', hf'N, hf'f, hf's⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm_ht
    (l := [ZFSet.omega.{u}, B]) (by simp [hωN, hBN]) ⟨ZFSet.omega.{u}, hωN⟩
    ⟨f, hfH, hff, fun b hb ↦ by
      obtain ⟨k, hk, he⟩ := hfsurj b hb
      exact ⟨k, hk, he ▸ pair_apply_mem (isFunction_of_isFunc hff) (dom_eq_of_isFunc hff ▸ hk)⟩⟩
  exact ⟨f', hf'N, hf'f, fun b hb ↦ by
    obtain ⟨k, hk, hkb⟩ := hf's b hb
    exact ⟨k, hk, apply_eq_of_mem (isFunction_of_isFunc hf'f) hkb⟩⟩

/-- Helper: `finSeqs ZFSet.omega ∈ N` when `ω ∈ N`. -/
private theorem finSeqs_mem_N_fd {M : CTM.{u}} {θ N : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N) (hωN : ZFSet.omega.{u} ∈ N) :
    finSeqs ZFSet.omega.{u} ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hfsH := finSeqs_mem_heredCardLtIn hθM hθReg hωθ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
  have hfm : HThetaFormula M.carrier θ fun ρ ↦
      ∀ t ∈ heredCardLtIn M.carrier θ, t ∈ ρ 0 ↔
        ∃ l ∈ ρ 1, ZFSet.IsFunc l (ρ 1) t :=
    HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (ht_bex hθM hθReg (HThetaTerm.var 2)
        (HThetaFormula.app₃ (htheta_of_pureDelta0 hθM hθReg.1 (Forcing.PureDelta0.isFunc 0 1 2))
          (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1))))
  obtain ⟨F, hFN, hFR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [ZFSet.omega.{u}]) (by simp [hωN]) ⟨ZFSet.omega.{u}, hωN⟩
    ⟨finSeqs ZFSet.omega.{u}, hfsH, fun t _ ↦ mem_finSeqs⟩
  have heq : F = finSeqs ZFSet.omega.{u} := ZFSet.ext fun t ↦ by
    by_cases ht : t ∈ heredCardLtIn M.carrier θ
    · exact (hFR t ht).trans mem_finSeqs.symm
    · exact ⟨fun h ↦ (ht (hH _ (hEl.1 hFN) h)).elim, fun h ↦ (ht (hH _ hfsH h)).elim⟩
  exact heq ▸ hFN

/-- Helper: `emptyCode` is independent of the ambient transitive model for `0 < n`. -/
private theorem emptyCode_eq_model {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {n : ℕ} (hn : 0 < n) : emptyCode V n = emptyCode W n := by
  have hpu : ∀ C₁ C₂, C₁ ⊆ codeBase (zfNat n) → C₂ ⊆ codeBase (zfNat n) →
      C₁ ∈ V → C₂ ∈ V → C₁ ∈ W → C₂ ∈ W →
      pairUnionCode V n C₁ C₂ = pairUnionCode W n C₁ C₂ := by
    intro C₁ C₂ h1s h2s h1V h2V h1W h2W
    have hcbV : codeBase (zfNat.{u} n) ∈ V :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have hcbW : codeBase (zfNat.{u} n) ∈ W :=
      codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have hfe : ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))
          ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))) =
        ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := by
      ext z; simp only [ZFSet.mem_pairSep, mem_powersetIn hcbV, mem_powersetIn hcbW]
      refine exists_congr fun k ↦ and_congr_right fun _ ↦ exists_congr fun C ↦ ?_
      constructor
      · rintro ⟨⟨_, hs⟩, he, hc⟩
        refine ⟨⟨?_, hs⟩, he, hc⟩; rcases hc with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> assumption
      · rintro ⟨⟨_, hs⟩, he, hc⟩
        refine ⟨⟨?_, hs⟩, he, hc⟩; rcases hc with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> assumption
    unfold pairUnionCode; rw [hfe]
  unfold emptyCode pairInterCode
  have h0V : cylCode.{u} 0 0 0 ∈ V := cylCode_mem 0 0 0
  have h1V : cylCode.{u} 0 0 1 ∈ V := cylCode_mem 0 0 1
  have h0W : cylCode.{u} 0 0 0 ∈ W := cylCode_mem 0 0 0
  have h1W : cylCode.{u} 0 0 1 ∈ W := cylCode_mem 0 0 1
  have hs0 : negCode (cylCode.{u} 0 0 0) ⊆ codeBase (zfNat n) :=
    (hasEval_negCode cantorRealsIn_mem (hasEval_cylCode (V := V) cantorRealsIn_mem hn 0 0)).1
  have hs1 : negCode (cylCode.{u} 0 0 1) ⊆ codeBase (zfNat n) :=
    (hasEval_negCode cantorRealsIn_mem (hasEval_cylCode (V := V) cantorRealsIn_mem hn 0 1)).1
  rw [hpu _ _ hs0 hs1 (negCode_mem h0V) (negCode_mem h1V) (negCode_mem h0W) (negCode_mem h1W)]

/-- Helper: `codeLabel (zfNat n) ∈ N` when `ω ∈ N`. -/
private theorem codeLabel_mem_N_fd {M : CTM.{u}} {θ N : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hωN : ZFSet.omega.{u} ∈ N) (n : ℕ) :
    codeLabel (zfNat.{u} n) ∈ N := by
  have hωS := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hcbN := codeBase_mem_N hθM hθReg hωθ hEl hωN n
  have h0n := hωS (zfNat_mem_omega 0)
  have h1n := hωS (zfNat_mem_omega 1)
  have h2n := hωS (zfNat_mem_omega 2)
  have hnn := hωS (zfNat_mem_omega n)
  have hcb_m : codeBase (zfNat.{u} n) ∈ M.carrier :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hcl_m : codeLabel (zfNat.{u} n) ∈ M.carrier :=
    codeLabel_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hcl_H : codeLabel (zfNat.{u} n) ∈ heredCardLtIn M.carrier θ := by
    have hsub : codeLabel (zfNat.{u} n) ⊆ heredCardLtIn M.carrier θ := fun y hy ↦ by
      have hp := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hy⟩
      exact heredCardLtIn_isTransitive hθM hθReg.1 _
        (heredCardLtIn_isTransitive hθM hθReg.1 _
          (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hcbN) hp)
          (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have hinj : HasInjectionIn M.carrier (codeLabel (zfNat.{u} n)) (codeBase (zfNat.{u} n)) := by
      let g := ZFSet.sep (fun p ↦ ∃ y ∈ codeLabel (zfNat.{u} n),
          p = ZFSet.pair y (ZFSet.pair ∅ y)) (ZFSet.prod (codeLabel (zfNat.{u} n))
            (codeBase (zfNat.{u} n)))
      have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
      have hgm : g ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hcl_m hcb_m)
      refine ⟨g, hgm, ⟨ZFSet.sep_subset, fun y hy ↦
        ⟨ZFSet.pair ∅ y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hy, ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hy⟩⟩, y, hy, rfl⟩,
          fun z hz ↦ by
            obtain ⟨y', _, he⟩ := (ZFSet.mem_sep.mp hz).2
            obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
            subst h1; exact h2⟩⟩,
        fun y1 _ y2 _ z _ h1 h2 ↦ by
          obtain ⟨y1', _, e1⟩ := (ZFSet.mem_sep.mp h1).2
          obtain ⟨y2', _, e2⟩ := (ZFSet.mem_sep.mp h2).2
          obtain ⟨he1, ez1⟩ := ZFSet.pair_inj.mp e1
          obtain ⟨he2, ez2⟩ := ZFSet.pair_inj.mp e2
          rw [he1, he2]; exact (ZFSet.pair_inj.mp (ez1.symm.trans ez2)).2⟩
    obtain ⟨_, κ, hκθ, hci⟩ := (mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hcbN)
    have hlt := hasInjectionIn_trans hcl_m hcb_m (TransitiveModel.trans hθM hκθ) hinj
      (hasInjectionIn_trans hcb_m (tc_mem hcb_m) (TransitiveModel.trans hθM hκθ)
        (hasInjectionIn_of_subset hcb_m (subset_tc _)) hci)
    exact mem_heredCardLtIn_of_subset hθM hθReg hωθ hcl_m hsub ⟨κ, hκθ, hlt⟩
  have hfm : HThetaFormula M.carrier θ fun ρ ↦
      ∀ y ∈ heredCardLtIn M.carrier θ, y ∈ ρ 0 ↔
        y = ρ 1 ∨ y = ρ 2 ∨ ∃ i ∈ ρ 3, ∃ j ∈ ρ 4, ∃ k ∈ ρ 4,
          y = ZFSet.pair (ρ 5) (ZFSet.pair i (ZFSet.pair j k)) :=
    (HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 2)).or
        ((HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 3)).or
          (ht_bex hθM hθReg (HThetaTerm.var 4)
            (ht_bex hθM hθReg (HThetaTerm.var 6)
              (ht_bex hθM hθReg (HThetaTerm.var 7)
                (HThetaFormula.eq (HThetaTerm.var 3)
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 9)
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2)
                      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1)
                        (HThetaTerm.var 0)))))))))))).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  have hcl_iff : ∀ y, y ∈ codeLabel (zfNat.{u} n) ↔
      y = zfNat 0 ∨ y = zfNat 1 ∨ ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := fun y ↦ by
    unfold codeLabel
    rw [ZFSet.mem_union, ZFSet.mem_pair, ZFSet.mem_sep, or_assoc]
    refine or_congr_right (or_congr_right ⟨fun ⟨_, h⟩ ↦ h, fun ⟨i, hi, j, hj, k, hk, he⟩ ↦
      ⟨he ▸ ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
        i, hi, j, hj, k, hk, he⟩⟩)
  let l : List ZFSet.{u} := [zfNat 0, zfNat 1, zfNat n, ZFSet.omega.{u}, zfNat 2]
  have hl : ∀ x ∈ l, x ∈ N := by
    intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨L', hL'N, hL'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := l) hl ⟨∅, h0N⟩ ⟨codeLabel (zfNat n), hcl_H, fun y _ ↦ hcl_iff y⟩
  have heq : L' = codeLabel (zfNat n) := ZFSet.ext fun y ↦ by
    by_cases hy : y ∈ heredCardLtIn M.carrier θ
    · exact (hL'R y hy).trans (hcl_iff y).symm
    · exact ⟨fun h ↦ (hy (heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hL'N) h)).elim,
        fun h ↦ (hy (heredCardLtIn_isTransitive hθM hθReg.1 _ hcl_H h)).elim⟩
  exact heq ▸ hL'N

set_option linter.longDeclaration false in
/-- Helper: `emptyCode M n ∈ N` for `0 < n` when `∅, ω ∈ N`. -/
private theorem emptyCode_mem_N_fd {M : CTM.{u}} {θ N : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) (hωN : ZFSet.omega.{u} ∈ N) {n : ℕ} (hn : 0 < n) :
    emptyCode M.carrier n ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hωS := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hfsN := finSeqs_mem_N_fd hθM hθReg hωθ hEl hωN
  have hcbN := codeBase_mem_N hθM hθReg hωθ hEl hωN n
  have hclN := codeLabel_mem_N_fd hθM hθReg hωθ hEl h0N hωN n
  have hnegN : ∀ C ∈ N, C ⊆ codeBase (zfNat n) → negCode C ∈ N := fun C hCN hCs ↦ by
    have hCm : C ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCN)).1
    have hncH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (negCode_mem hCm) (hEl.1 hcbN)
      (by
        intro w hw; unfold negCode at hw
        rcases ZFSet.mem_insert_iff.mp hw with rfl | h2
        · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega,
            ZFSet.mem_union.mpr (.inl (ZFSet.mem_pair.mpr (.inl rfl)))⟩
        · obtain ⟨_, _, y, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp h2
          exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0),
            (ZFSet.pair_mem_prod.mp (hCs hsy)).2⟩)
    have hmem_neg : ∀ w, w ∈ negCode C ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
        w ∈ codeBase (zfNat n) ∧ ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
          ∃ cs ∈ heredCardLtIn M.carrier θ, cs = consSeq (zfNat 0) s ∧
            w = ZFSet.pair cs y ∧ ZFSet.pair s y ∈ C := fun w ↦ by
      unfold negCode; rw [ZFSet.mem_insert_iff]
      refine or_congr_right ⟨fun hw ↦ ?_, fun ⟨_, s, hs, y, hy, _, _, hc, he, hp⟩ ↦ ?_⟩
      · obtain ⟨_, _, y, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
        have hy := (ZFSet.pair_mem_prod.mp (hCs hsy)).2
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), hy⟩,
          s, hs, y, hy, consSeq (zfNat 0) s,
          hH _ (hEl.1 hfsN) (consSeq_mem_finSeqs hs (zfNat_mem_omega 0)), rfl, rfl, hsy⟩
      · subst hc; subst he
        exact Filling.pair_mem_pairSep.mpr
          ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), mem_ran.mpr ⟨s, hp⟩, s, hs, rfl, hp⟩
    have hfm : HThetaFormula M.carrier θ fun ρ ↦
        ∀ w ∈ heredCardLtIn M.carrier θ, w ∈ ρ 0 ↔
          w = ZFSet.pair (ρ 1) (ρ 2) ∨
          w ∈ ρ 3 ∧ ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, ∃ cs ∈ heredCardLtIn M.carrier θ,
            cs = consSeq (ρ 2) s ∧ w = ZFSet.pair cs y ∧ ZFSet.pair s y ∈ ρ 6 :=
      HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        ((HThetaFormula.eq (HThetaTerm.var 0)
            (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 3))).or
          ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
            (ht_bex hθM hθReg (HThetaTerm.var 5)
              (ht_bex hθM hθReg (HThetaTerm.var 7)
                (HThetaFormula.ex
                  ((ht_consSeq_eq hθM hθReg hωθ (HThetaTerm.var 0)
                      (HThetaTerm.var 6) (HThetaTerm.var 2)).and
                    ((HThetaFormula.eq (HThetaTerm.var 3)
                        (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))).and
                      (ht_pm hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1)
                        (HThetaTerm.var 10))))))))))
    let l : List ZFSet.{u} :=
      [∅, zfNat 0, codeBase (zfNat n), finSeqs ZFSet.omega.{u}, codeLabel (zfNat n), C]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
      · exact h0N
      · exact hωS (zfNat_mem_omega 0)
      · exact hcbN
      · exact hfsN
      · exact hclN
      · exact hCN
    obtain ⟨D, hDN, hDR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := l) hl ⟨∅, h0N⟩ ⟨negCode C, hncH, fun w _ ↦ hmem_neg w⟩
    have heq : D = negCode C := ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ heredCardLtIn M.carrier θ
      · exact (hDR w hw).trans (hmem_neg w).symm
      · exact ⟨fun h ↦ (hw (hH _ (hEl.1 hDN) h)).elim, fun h ↦ (hw (hH _ hncH h)).elim⟩
    exact heq ▸ hDN
  have hpuN : ∀ C₁ C₂, C₁ ∈ N → C₂ ∈ N → C₁ ⊆ codeBase (zfNat n) → C₂ ⊆ codeBase (zfNat n) →
      pairUnionCode M.carrier n C₁ C₂ ∈ N := fun C₁ C₂ h1N h2N h1s h2s ↦ by
    have h1m := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h1N)).1
    have h2m := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h2N)).1
    have hpum : pairUnionCode M.carrier n C₁ C₂ ∈ M.carrier := by
      have hcbm := codeBase_mem (V := M.carrier)
        (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
      unfold pairUnionCode
      exact unionCode_mem n (pairSep_mem (by
        have _ : zfNat.{u} 0 ∈ M.carrier := empty_mem _
        zfdef) omega_mem (powersetIn_mem hcbm))
    have hpu_sub : pairUnionCode M.carrier n C₁ C₂ ⊆ codeBase (zfNat n) := by
      unfold pairUnionCode unionCode
      intro w hw
      rcases ZFSet.mem_insert_iff.mp hw with rfl | h2
      · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega,
          ZFSet.mem_union.mpr (.inl (ZFSet.mem_pair.mpr (.inr rfl)))⟩
      · exact ZFSet.sep_subset h2
    have hpuH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hpum (hEl.1 hcbN) hpu_sub
    have hmem_pu : ∀ w, w ∈ pairUnionCode M.carrier n C₁ C₂ ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        w ∈ codeBase (zfNat n) ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat n), ∃ cs ∈ heredCardLtIn M.carrier θ,
            cs = consSeq k s ∧ w = ZFSet.pair cs y ∧
            ((k = zfNat 0 ∧ ZFSet.pair s y ∈ C₁) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair s y ∈ C₂)) :=
      fun w ↦ by
        have hcbm := codeBase_mem (V := M.carrier)
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
        let F := ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))
          ZFSet.omega.{u} (powersetIn M.carrier (codeBase (zfNat n)))
        have hFf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn M.carrier (codeBase (zfNat n))) F :=
          ⟨Filling.pairSep_subset, fun k hk ↦ by
            by_cases h0 : k = zfNat 0
            · exact ⟨C₁, Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcbm).mpr ⟨h1m, h1s⟩,
                  Or.inl ⟨h0, rfl⟩⟩, fun C hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2.elim
                  And.right fun h' ↦ (h'.1 h0).elim⟩
            · exact ⟨C₂, Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcbm).mpr ⟨h2m, h2s⟩,
                  Or.inr ⟨h0, rfl⟩⟩, fun C hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2.elim
                  (fun h' ↦ (h0 h'.1).elim) And.right⟩⟩
        have hFs : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦
          ((mem_powersetIn hcbm).mp (apply_mem_codomain hFf hk)).2
        have hFa : ∀ k ∈ ZFSet.omega.{u},
            (k = zfNat 0 → apply F k = C₁) ∧ (k ≠ zfNat 0 → apply F k = C₂) := fun k hk ↦ by
          obtain ⟨C, hC, _⟩ := hFf.2 k hk
          have he := apply_eq_of_mem (isFunction_of_isFunc hFf) hC
          rcases (Filling.pair_mem_pairSep.mp hC).2.2 with ⟨h0, hCe⟩ | ⟨h0, hCe⟩
          · exact ⟨fun _ ↦ he.trans hCe, fun h ↦ (h h0).elim⟩
          · exact ⟨fun h ↦ (h0 h).elim, fun _ ↦ he.trans hCe⟩
        change w ∈ unionCode n F ↔ _
        rw [mem_unionCode hFs]
        refine or_congr_right ⟨?_, ?_⟩
        · rintro ⟨k, hk, s, y, hsy, rfl⟩
          by_cases h0 : k = zfNat 0
          · rw [(hFa k hk).1 h0] at hsy
            obtain ⟨s', hs, y', hy, hpe⟩ := ZFSet.mem_prod.mp (h1s hsy)
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
            exact ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs hk, hy⟩,
              k, hk, s, hs, y, hy, consSeq k s,
              hH _ (hEl.1 hfsN) (consSeq_mem_finSeqs hs hk), rfl, rfl, Or.inl ⟨h0, hsy⟩⟩
          · rw [(hFa k hk).2 h0] at hsy
            obtain ⟨s', hs, y', hy, hpe⟩ := ZFSet.mem_prod.mp (h2s hsy)
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
            exact ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs hk, hy⟩,
              k, hk, s, hs, y, hy, consSeq k s,
              hH _ (hEl.1 hfsN) (consSeq_mem_finSeqs hs hk), rfl, rfl, Or.inr ⟨h0, hsy⟩⟩
        · rintro ⟨_, k, hk, s, _, y, _, _, _, rfl, rfl, ⟨h0, hp⟩ | ⟨h0, hp⟩⟩
          · exact ⟨k, hk, s, y, by rw [(hFa k hk).1 h0]; exact hp, rfl⟩
          · exact ⟨k, hk, s, y, by rw [(hFa k hk).2 h0]; exact hp, rfl⟩
    have hfm : HThetaFormula M.carrier θ fun ρ ↦
        ∀ w ∈ heredCardLtIn M.carrier θ, w ∈ ρ 0 ↔
          w = ZFSet.pair (ρ 1) (ρ 2) ∨
          w ∈ ρ 3 ∧ ∃ k ∈ ρ 4, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, ∃ cs ∈ heredCardLtIn M.carrier θ,
            cs = consSeq k s ∧ w = ZFSet.pair cs y ∧
            ((k = ρ 1 ∧ ZFSet.pair s y ∈ ρ 7) ∨ (k ≠ ρ 1 ∧ ZFSet.pair s y ∈ ρ 8)) :=
      (HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        ((HThetaFormula.eq (HThetaTerm.var 0)
            (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 3))).or
          ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
            (ht_bex hθM hθReg (HThetaTerm.var 5)
              (ht_bex hθM hθReg (HThetaTerm.var 7)
                (ht_bex hθM hθReg (HThetaTerm.var 9)
                  (HThetaFormula.ex
                    ((ht_consSeq_eq hθM hθReg hωθ (HThetaTerm.var 0)
                        (HThetaTerm.var 3) (HThetaTerm.var 2)).and
                      ((HThetaFormula.eq (HThetaTerm.var 4)
                          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))).and
                        (((HThetaFormula.eq (HThetaTerm.var 3) (HThetaTerm.var 6)).and
                            (ht_pm hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1)
                              (HThetaTerm.var 12))).or
                         ((HThetaFormula.eq (HThetaTerm.var 3) (HThetaTerm.var 6)).not.and
                            (ht_pm hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1)
                              (HThetaTerm.var 13)))))))))))))).of_iff fun ρ _ ↦ by
        simp only [envCons_zero, envCons_succ]
    let l : List ZFSet.{u} :=
      [∅, zfNat 1, codeBase (zfNat n), ZFSet.omega.{u}, finSeqs ZFSet.omega.{u},
        codeLabel (zfNat n), C₁, C₂]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact h0N
      · exact hωS (zfNat_mem_omega 1)
      · exact hcbN
      · exact hωN
      · exact hfsN
      · exact hclN
      · exact h1N
      · exact h2N
    obtain ⟨D, hDN, hDR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := l) hl ⟨∅, h0N⟩ ⟨pairUnionCode M.carrier n C₁ C₂, hpuH, fun w _ ↦ hmem_pu w⟩
    have heq : D = pairUnionCode M.carrier n C₁ C₂ := ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ heredCardLtIn M.carrier θ
      · exact (hDR w hw).trans (hmem_pu w).symm
      · exact ⟨fun h ↦ (hw (hH _ (hEl.1 hDN) h)).elim, fun h ↦ (hw (hH _ hpuH h)).elim⟩
    exact heq ▸ hDN
  have hcylN : ∀ b : ℕ, b < 2 → cylCode.{u} 0 0 b ∈ N := fun b _ ↦ by
    unfold cylCode
    exact elemSubmodel_insert_mem hθM hθReg hωθ hEl
      (elemSubmodel_pair_mem hθM hθReg hωθ hEl h0N
        (elemSubmodel_pair_mem hθM hθReg hωθ hEl (hωS (zfNat_mem_omega 2))
          (elemSubmodel_pair_mem hθM hθReg hωθ hEl (hωS (zfNat_mem_omega 0))
            (elemSubmodel_pair_mem hθM hθReg hωθ hEl (hωS (zfNat_mem_omega 0))
              (hωS (zfNat_mem_omega b)))))) h0N
  have hc0s := (hasEval_cylCode (V := M.carrier) cantorRealsIn_mem hn 0 0).1
  have hc1s := (hasEval_cylCode (V := M.carrier) cantorRealsIn_mem hn 0 1).1
  have hn0s := (hasEval_negCode cantorRealsIn_mem
    (hasEval_cylCode (V := M.carrier) cantorRealsIn_mem hn 0 0)).1
  have hn1s := (hasEval_negCode cantorRealsIn_mem
    (hasEval_cylCode (V := M.carrier) cantorRealsIn_mem hn 0 1)).1
  have hpu_s : pairUnionCode M.carrier n (negCode (cylCode 0 0 0)) (negCode (cylCode 0 0 1)) ⊆
      codeBase (zfNat n) :=
    (hasEval_pairUnionCode cantorRealsIn_mem (negCode_mem (cylCode_mem 0 0 0))
      (negCode_mem (cylCode_mem 0 0 1))
      (hasEval_negCode cantorRealsIn_mem (hasEval_cylCode cantorRealsIn_mem hn 0 0))
      (hasEval_negCode cantorRealsIn_mem (hasEval_cylCode cantorRealsIn_mem hn 0 1))).1
  unfold emptyCode pairInterCode
  exact hnegN _ (hpuN _ _ (hnegN _ (hcylN 0 (by decide)) hc0s)
    (hnegN _ (hcylN 1 (by decide)) hc1s) hn0s hn1s) hpu_s

set_option linter.longDeclaration false in
/-- Helper: build a uniform code map `codeMap ∈ N[G₀ ∩ N]` reading every `t ∈ finSeqs ω` for
a single `laverNiceB` name `τ ∈ N` over `(S.iters n).poset` (`n > 0`). -/
theorem build_laver_code_map
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    {n : ℕ} (hn : 0 < n)
    (h1_nN : (S.iters (0 + n)).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    (hEmb0N : (S.emb 0 n).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    {τ : ZFSet.{u}} (hτN : τ ∈ gm.middleSubmodel)
    (hτ : τ ∈ laverNiceB s.middle.carrier (normPoset (S.iters (0 + n)).poset).P
      (normPoset (S.iters (0 + n)).poset).le)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) :
    let W₀ := (s.middle.extend (S.iters 0).poset hG₀).carrier
    let N₀ := genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀
    ∃ codeMap ∈ N₀,
      ZFSet.IsFunc (finSeqs ZFSet.omega.{u}) (powersetIn W₀ (codeBase (zfNat (0 + n)))) codeMap ∧
      (∀ t ∈ finSeqs ZFSet.omega.{u},
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + n)) (apply codeMap t) A) ∧
      (∀ x ∈ tuples s.middle.carrier c.X (zfNat (0 + n)),
        ∀ G_x : Set ZFSet.{u},
          IsElemGeneric (S.iters (0 + n)).poset gm.middleSubmodel G_x →
          MatchesBase S (0 + n) gm.middleSubmodel x G_x →
          (∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
            (p ∈ G₀ ↔ ∃ r ∈ G_x,
              (S.iters (0 + n)).poset.Le r (apply (S.emb 0 n).fn p))) →
          ∀ t ∈ finSeqs ZFSet.omega.{u},
            t ∈ evalLaverNice (S.iters (0 + n)).poset G_x τ ↔
              evalCodeOn W₀ (0 + n) (apply codeMap t) x) ∧
      (∀ G₁, ∀ hG₁ : IsGeneric (S.iters (0 + n)).poset G₁,
        (S.emb 0 n).preimage G₁ = G₀ →
        ∀ t ∈ finSeqs ZFSet.omega.{u},
          t ∈ val (normFilter (S.iters (0 + n)).poset G₁) τ ↔
            evalCodeOn (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier (0 + n)
              (apply codeMap t)
              (val (CaptureTheta.roFilter (S.iters (0 + n)).poset G₁)
                (iterZName S (0 + n)))) := by
  intro W₀ N₀
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hPₙN := mp.iterP_mem (0 + n)
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hfsN : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_N_fd hθM hθReg hωθ hEl hωN
  have hcbN : codeBase (zfNat (0 + n)) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + n)
  have hclN : codeLabel (zfNat (0 + n)) ∈ N :=
    codeLabel_mem_N_fd hθM hθReg hωθ hEl h0N hωN (0 + n)
  have hpos_n : 0 < 0 + n := by omega
  have hecN : emptyCode M (0 + n) ∈ N := emptyCode_mem_N_fd hθM hθReg hωθ hEl h0N hωN hpos_n
  have hτsub := ((mem_laverNiceB (normPoset Pₙ).P_mem).mp hτ).2.1
  have hτm : τ ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτN)).1
  have hτcnt : IsCountableIn M τ := isCountableIn_laverNiceB (S.cccs (0 + n)) hτ
  let B := ZFSet.sep (fun r ↦ ∃ t ∈ finSeqs ZFSet.omega.{u},
      ZFSet.pair (check ∅ t) (normElem Pₙ.one r) ∈ τ) Pₙ.P
  have hBN : B ∈ N := by
    have h1m : Pₙ.one ∈ M := TransitiveModel.trans Pₙ.P_mem Pₙ.one_mem_P
    have hdef_ne := def_normElem_eq_fd (W := M) h1m
    have hdef_B : Definable1 M fun r ↦ ∃ t ∈ finSeqs ZFSet.omega.{u},
        ZFSet.pair (check ∅ t) (normElem Pₙ.one r) ∈ τ := by
      have _ := finSeqs_mem_of_mem (omega_mem (M := M))
      have _ := hτm
      have hchk : Definable2 M fun c t ↦ c = check ∅ t :=
        ((definable2_check (M := M) (empty_mem M)).reindex
          fun | 0 => 1 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
      have h : Definable1 M fun r ↦ ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ ck ∈ M, ck = check ∅ t ∧ ∃ ne ∈ M, ne = normElem Pₙ.one r ∧
            ZFSet.pair ck ne ∈ τ := by zfdef [hchk, hdef_ne]
      exact h.of_iff fun ρ hρ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
        ⟨fun ⟨_, _, hc, _, _, hn', hm⟩ ↦ hc ▸ hn' ▸ hm,
         fun hm ↦ ⟨_, check_mem (empty_mem M)
             (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht), rfl,
           _, normElem_mem_fd (hρ 0), rfl, hm⟩⟩
    have hfm : HThetaFormula M θ fun ρ ↦
        ∃ t ∈ ρ 1, ZFSet.pair (check (ρ 2) t) (normElem (ρ 3) (ρ 0)) ∈ ρ 4 :=
      ht_bex hθM hθReg (HThetaTerm.var 1)
        (ht_pm hθM hθReg hωθ
          (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 0))
          (htt_normElem hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 1))
          (HThetaTerm.var 5))
    exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hPₙN hfm hdef_B
      [finSeqs ZFSet.omega.{u}, ∅, Pₙ.one, τ]
      (by intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl | rfl <;> assumption)
      fun _ _ ↦ by rfl
  have hBsub : B ⊆ Pₙ.P := ZFSet.sep_subset
  have hBcnt : IsCountableIn M B := by
    let g := ZFSet.sep (fun p ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ r ∈ B,
        p = ZFSet.pair (ZFSet.pair (check ∅ t) (normElem Pₙ.one r)) r) (ZFSet.prod τ B)
    have hBm : B ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBN)).1
    have hgm : g ∈ M := by
      have _ := finSeqs_mem_of_mem (omega_mem (M := M))
      have h1m : Pₙ.one ∈ M := TransitiveModel.trans Pₙ.P_mem Pₙ.one_mem_P
      have hdef_ne := def_normElem_eq_fd (W := M) h1m
      have hchk : Definable2 M fun c t ↦ c = check ∅ t :=
        ((definable2_check (M := M) (empty_mem M)).reindex
          fun | 0 => 1 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
      have h : Definable1 M fun p ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ r ∈ B,
          ∃ ck ∈ M, ck = check ∅ t ∧ ∃ ne ∈ M, ne = normElem Pₙ.one r ∧
            p = ZFSet.pair (ZFSet.pair ck ne) r := by zfdef [hchk, hdef_ne]
      refine sep_mem_of_definable (h.of_iff fun _ _ ↦ exists_congr fun t ↦
        and_congr_right fun ht ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
          ⟨fun ⟨_, _, hc, _, _, hn', hp⟩ ↦ hc ▸ hn' ▸ hp,
           fun hp ↦ ⟨_, check_mem (empty_mem M)
               (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht), rfl,
             _, normElem_mem_fd (TransitiveModel.trans hBm hr), rfl, hp⟩⟩)
        (prod_mem hτm hBm)
    exact isCountableIn_of_hasSurjectionIn hBm hτm
      ⟨g, hgm, ⟨ZFSet.sep_subset, fun z hz ↦ by
        obtain ⟨ck, hck, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hτsub hz)
        obtain ⟨t, ht, rfl⟩ := mem_finSeqsCkImg.mp hck
        obtain ⟨r, hrP, rfl⟩ := mem_normDom.mp hp
        have hrB : r ∈ B := ZFSet.mem_sep.mpr ⟨hrP, t, ht, hz⟩
        refine ⟨r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hrB⟩, t, ht, r, hrB, rfl⟩,
          fun r' hr' ↦ by
            obtain ⟨_, _, r'', _, he⟩ := (ZFSet.mem_sep.mp hr').2
            obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he
            have hne := (ZFSet.pair_inj.mp he1).2
            rw [he2]; exact normElem_inj hne.symm⟩⟩,
       fun r hrB ↦ by
        obtain ⟨_, t, ht, hmem⟩ := ZFSet.mem_sep.mp hrB
        exact ⟨ZFSet.pair (check ∅ t) (normElem Pₙ.one r), hmem,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmem, hrB⟩, t, ht, r, hrB, rfl⟩⟩⟩ hτcnt
  let cb := codeBase (zfNat (0 + n))
  have hcb_m : cb ∈ M := codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))
  have hsub_W0 : M ⊆ W₀ := subset_genericExtension P₀ hG₀.one_mem
  have hcb_W0 : cb ∈ W₀ := hsub_W0 hcb_m
  have hθW₀ : θ ∈ W₀ := hsub_W0 hθM
  have hθRegW₀ := isRegularCardinalIn_of_mem_heredCardLtIn s.middle P₀ hθM hθReg hωθ
    (hEl.1 (mp.iterP_mem 0)) hG₀
  have hEl₀ := (elemSubmodel_W0 mp hpow_P0 hG₀).2.2
  have hH₀_trans := heredCardLtIn_isTransitive hθW₀ hθRegW₀.1
  have hsub_N0 : ∀ z ∈ N, z ∈ N₀ := fun z hz ↦
    (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr
      ⟨check P₀.one z, Tools.check_mem_N hθM hθReg hωθ hEl h1_0N hz,
       isName_check P₀.one_mem_P _, val_check hG₀.one_mem _⟩
  have hec_M : emptyCode M (0 + n) ∈ M := emptyCode_mem (0 + n)
  have hec_W0 : HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + n)) (emptyCode M (0 + n)) ∅ := by
    rw [emptyCode_eq_model (W := W₀) hpos_n]; exact hasEval_emptyCode cantorRealsIn_mem hpos_n
  have hcb_H0 : cb ∈ heredCardLtIn W₀ θ := hEl₀.1 (hsub_N0 cb hcbN)
  have hfs_H0 : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn W₀ θ := hEl₀.1 (hsub_N0 _ hfsN)
  -- Helper: any `codeMap` defined by `ZFSet.IsFunc (finSeqs ω) (powersetIn W₀ cb) codeMap`
  -- with an `HThetaFormula` characterizing its values uniquely belongs to `N₀`.
  have hcm_reflect : ∀ (codeMap : ZFSet.{u}),
      ZFSet.IsFunc (finSeqs ZFSet.omega.{u}) (powersetIn W₀ cb) codeMap → codeMap ∈ W₀ →
      ∀ (P : ZFSet.{u} → ZFSet.{u} → Prop),
        (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ C, ZFSet.pair t C ∈ codeMap ↔ P t C) →
        ∀ (l : List ZFSet.{u}), (∀ x ∈ l, x ∈ N₀) →
        ∀ (φ : (ℕ → ZFSet.{u}) → Prop),
          HThetaFormula W₀ θ φ →
          (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ C ∈ heredCardLtIn W₀ θ,
            P t C ↔ φ (envCons t (envCons C (envOfList l)))) →
          (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ C₁ ∈ heredCardLtIn W₀ θ, ∀ C₂ ∈ heredCardLtIn W₀ θ,
            P t C₁ → P t C₂ → C₁ = C₂) →
          codeMap ∈ N₀ := by
    intro codeMap hcf hcmW P hPiff l hl φ hφ hPφ hPuniq
    have hcm_H0 : codeMap ∈ heredCardLtIn W₀ θ := by
      obtain ⟨_, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθW₀ hθRegW₀.1).mp hfs_H0
      have hsub : codeMap ⊆ heredCardLtIn W₀ θ := fun z hz ↦ by
        obtain ⟨t, ht, C, hC, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hz)
        obtain ⟨hCW, hCsub⟩ := (mem_powersetIn hcb_W0).mp hC
        exact pair_mem_heredCardLtIn hθW₀ hθRegW₀ hωθ (hH₀_trans _ hfs_H0 ht)
          (subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hCW hcb_H0 hCsub)
      have hinj_cm : HasInjectionIn W₀ codeMap (finSeqs ZFSet.omega.{u}) := by
        let g := ZFSet.sep (fun p ↦ ∃ t ∈ finSeqs ZFSet.omega.{u},
            p = ZFSet.pair (ZFSet.pair t (apply codeMap t)) t)
          (ZFSet.prod codeMap (finSeqs ZFSet.omega.{u}))
        have hgm : g ∈ W₀ := sep_mem_of_definable (by
          have _ := hcmW; have _ : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
          zfdef [def_app, app_mem]) (prod_mem hcmW (finSeqs_mem_of_mem omega_mem))
        refine ⟨g, hgm, ⟨ZFSet.sep_subset, fun z hz ↦ ?_⟩, fun z1 _ z2 _ t _ h1 h2 ↦ ?_⟩
        · obtain ⟨t, ht, _, _, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hz)
          have he := apply_eq_of_mem (isFunction_of_isFunc hcf) hz
          exact ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, ht⟩, t, ht, by rw [he]⟩,
            fun t' ht' ↦ by
              obtain ⟨t'', _, he'⟩ := (ZFSet.mem_sep.mp ht').2
              have he1 := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he').1).1
              have he2 := (ZFSet.pair_inj.mp he').2
              exact he2.trans he1.symm⟩
        · obtain ⟨_, _, e1⟩ := (ZFSet.mem_sep.mp h1).2
          obtain ⟨_, _, e2⟩ := (ZFSet.mem_sep.mp h2).2
          rw [(ZFSet.pair_inj.mp e1).1, (ZFSet.pair_inj.mp e2).1,
              (ZFSet.pair_inj.mp e1).2.symm.trans (ZFSet.pair_inj.mp e2).2]
      have hlt := hasInjectionIn_trans hcmW (finSeqs_mem_of_mem omega_mem)
        (TransitiveModel.trans hθW₀ hκθ) hinj_cm
        (hasInjectionIn_trans (finSeqs_mem_of_mem omega_mem) (tc_mem (finSeqs_mem_of_mem omega_mem))
          (TransitiveModel.trans hθW₀ hκθ)
          (hasInjectionIn_of_subset (finSeqs_mem_of_mem omega_mem) (subset_tc _)) hinj)
      exact mem_heredCardLtIn_of_subset hθW₀ hθRegW₀ hωθ hcmW hsub ⟨κ, hκθ, hlt⟩
    -- Build `∀ z ∈ H, z ∈ ρ 0 ↔ ∃ t ∈ ρ 1, ∃ C ∈ H, z = (t, C) ∧ φ(t, C, l)`.
    let φ' : (ℕ → ZFSet.{u}) → Prop := fun ρ ↦
      φ (envCons (ρ 1) (envCons (ρ 0) (fun i ↦ ρ (i + 5))))
    have hφ' : HThetaFormula W₀ θ φ' :=
      (hφ.reindex fun | 0 => 1 | 1 => 0 | i + 2 => i + 5).of_iff fun ρ _ ↦ by
        have heq : (ρ ∘ fun | 0 => 1 | 1 => 0 | i + 2 => i + 5) =
            envCons (ρ 1) (envCons (ρ 0) (fun i ↦ ρ (i + 5))) := by
          funext i; rcases i with _ | _ | j <;> rfl
        rw [heq]
    have hfm : HThetaFormula W₀ θ fun ρ ↦
        ∀ z ∈ heredCardLtIn W₀ θ, z ∈ ρ 0 ↔
          ∃ t ∈ ρ 1, ∃ C ∈ heredCardLtIn W₀ θ, z = ZFSet.pair t C ∧
            φ' (envCons C (envCons t (envCons z ρ))) :=
      (HThetaFormula.all (HThetaFormula.iff
        (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
        (ht_bex hθW₀ hθRegW₀ (HThetaTerm.var 2)
          (HThetaFormula.ex
            ((HThetaFormula.eq (HThetaTerm.var 2)
                (HThetaTerm.pair hθW₀ hθRegW₀ hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))).and
              hφ'))))).of_iff fun ρ _ ↦ by
        simp only [envCons_zero, envCons_succ, φ']
    have hcm_iff : ∀ z ∈ heredCardLtIn W₀ θ, z ∈ codeMap ↔
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ C ∈ heredCardLtIn W₀ θ, z = ZFSet.pair t C ∧ P t C :=
      fun z _ ↦ ⟨fun hz ↦ by
        obtain ⟨t, ht, C, hC, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hz)
        obtain ⟨hCW, hCsub⟩ := (mem_powersetIn hcb_W0).mp hC
        exact ⟨t, ht, C, subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hCW hcb_H0 hCsub,
          rfl, (hPiff t ht C).mp hz⟩,
      fun ⟨t, ht, C, _, he, hp⟩ ↦ he ▸ (hPiff t ht C).mpr hp⟩
    obtain ⟨cm', hcm'N, hcm'R⟩ := elem_witness_of_HTheta hθW₀ hθRegW₀ hωθ hEl₀ hfm
      (l := finSeqs ZFSet.omega.{u} :: l)
      (by intro x hx; rcases List.mem_cons.mp hx with rfl | hx'
          · exact hsub_N0 _ hfsN
          · exact hl x hx')
      ⟨∅, hsub_N0 _ h0N⟩
      ⟨codeMap, hcm_H0, fun z hz ↦ (hcm_iff z hz).trans
        (exists_congr fun t ↦ and_congr_right fun ht ↦
          exists_congr fun C ↦ and_congr_right fun hCH ↦
            and_congr_right fun _ ↦ hPφ t ht C hCH)⟩
    have _ := hPuniq
    have heq : cm' = codeMap := ZFSet.ext fun z ↦ by
      by_cases hz : z ∈ heredCardLtIn W₀ θ
      · exact (hcm'R z hz).trans ((exists_congr fun t ↦ and_congr_right fun ht ↦
          exists_congr fun C ↦ and_congr_right fun hCH ↦
            and_congr_right fun _ ↦ (hPφ t ht C hCH).symm).trans (hcm_iff z hz).symm)
      · exact ⟨fun h ↦ (hz (hH₀_trans _ (hEl₀.1 hcm'N) h)).elim,
          fun h ↦ (hz (hH₀_trans _ hcm_H0 h)).elim⟩
    exact heq ▸ hcm'N
  by_cases hBne : ∃ b, b ∈ B
  · obtain ⟨f_en, hf_enN, hf_enf, hf_ens⟩ :=
      exists_omega_surj_in_N hθM hθReg hωθ hEl h0N hBN hBcnt hBne
    obtain ⟨G_name, hGname_N, hGname_is, hG_spec⟩ :=
      read_countable_set_name mp R h1_0N h0N hn hEmb0N hemb_appN hBN hBsub hBcnt hG₀
    let G_eval := val G₀ G_name
    have hG_eval_N0 : G_eval ∈ N₀ :=
      (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr ⟨G_name, hGname_N, hGname_is, rfl⟩
    let sliceFn : ZFSet.{u} → ZFSet.{u} := fun r ↦
      ZFSet.sep (fun u ↦ ZFSet.pair r u ∈ G_eval) cb
    let mkF : ZFSet.{u} → ZFSet.{u} := fun t ↦
      ZFSet.pairSep (fun k C ↦
        (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ ∧
          C = sliceFn (apply f_en k)) ∨
        (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∉ τ ∧
          C = emptyCode M (0 + n))) ZFSet.omega.{u} (powersetIn W₀ cb)
    let codeFor : ZFSet.{u} → ZFSet.{u} := fun t ↦ unionCode (0 + n) (mkF t)
    have hdef_p : ∀ t ∈ finSeqs ZFSet.omega.{u}, Definable2 W₀ fun k C ↦
        (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ ∧
          C = sliceFn (apply f_en k)) ∨
        (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∉ τ ∧
          C = emptyCode M (0 + n)) := fun t ht ↦ by
      have htm : t ∈ W₀ := hsub_W0 (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht)
      have _ : check ∅ t ∈ W₀ := check_mem (empty_mem W₀) htm
      have _ : Pₙ.one ∈ W₀ := hsub_W0 (TransitiveModel.trans Pₙ.P_mem Pₙ.one_mem_P)
      have _ : cb ∈ W₀ := hcb_W0
      have _ : emptyCode M (0 + n) ∈ W₀ := hsub_W0 hec_M
      have _ : f_en ∈ W₀ := hsub_W0 ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hf_enN)).1
      have _ : G_eval ∈ W₀ := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hG_eval_N0)).1
      have _ : τ ∈ W₀ := hsub_W0 hτm
      have hdef_sl : Definable2 W₀ fun r C ↦ C = sliceFn r := by
        have h : Definable2 W₀ fun r C ↦ ∀ u ∈ W₀, u ∈ C ↔ u ∈ cb ∧ ZFSet.pair r u ∈ G_eval := by
          zfdef
        exact h.of_iff fun ρ hρ ↦
          ⟨fun hall ↦ ZFSet.ext fun u ↦ by
              by_cases hu : u ∈ W₀
              · exact (hall u hu).trans (by rw [ZFSet.mem_sep])
              · exact ⟨fun h' ↦ (hu (TransitiveModel.trans (M := W₀) (hρ 1) h')).elim,
                  fun h' ↦ (hu (TransitiveModel.trans (M := W₀) hcb_W0
                    (ZFSet.mem_sep.mp h').1)).elim⟩,
           fun he u _ ↦ by rw [he]; exact ZFSet.mem_sep⟩
      have hdef_ne := def_normElem_eq_fd (W := W₀)
        (hsub_W0 (TransitiveModel.trans Pₙ.P_mem Pₙ.one_mem_P))
      have h : Definable2 W₀ fun k C ↦
          ∃ r ∈ W₀, r = apply f_en k ∧ ∃ ne ∈ W₀, ne = normElem Pₙ.one r ∧
            ((ZFSet.pair (check ∅ t) ne ∈ τ ∧ C = sliceFn r) ∨
             (ZFSet.pair (check ∅ t) ne ∉ τ ∧ C = emptyCode M (0 + n))) := by
        zfdef [def_app, hdef_ne, hdef_sl]
      exact h.of_iff fun ρ hρ ↦
        ⟨fun ⟨r, _, hr, ne, _, hn', hd⟩ ↦ by subst hr; subst hn'; exact hd,
         fun hd ↦ ⟨_, apply_mem (hsub_W0 ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hf_enN)).1)
             (hρ 0), rfl,
           _, normElem_mem_fd (apply_mem
             (hsub_W0 ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hf_enN)).1) (hρ 0)), rfl, hd⟩⟩
    have hF_spec : ∀ t ∈ finSeqs ZFSet.omega.{u},
        mkF t ∈ W₀ ∧
        (∀ k ∈ ZFSet.omega.{u}, apply (mkF t) k ⊆ cb) ∧
        (∀ k ∈ ZFSet.omega.{u},
          (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ →
            apply (mkF t) k = sliceFn (apply f_en k)) ∧
          (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∉ τ →
            apply (mkF t) k = emptyCode M (0 + n))) ∧
        (∀ k ∈ ZFSet.omega.{u},
          ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + n)) (apply (mkF t) k) A) :=
      fun t ht ↦ by
        have hFn : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ cb) (mkF t) :=
          ⟨Filling.pairSep_subset, fun k hk ↦ by
            by_cases hm : ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ
            · have hslW := (hG_spec _ (apply_mem_codomain hf_enf hk)).1
              exact ⟨sliceFn (apply f_en k),
                Filling.pair_mem_pairSep.mpr ⟨hk,
                  (mem_powersetIn hcb_W0).mpr ⟨hslW, ZFSet.sep_subset⟩, Or.inl ⟨hm, rfl⟩⟩,
                fun C hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2.elim And.right
                  fun h' ↦ (h'.1 hm).elim⟩
            · exact ⟨emptyCode M (0 + n),
                Filling.pair_mem_pairSep.mpr ⟨hk,
                  (mem_powersetIn hcb_W0).mpr ⟨hsub_W0 hec_M, hec_W0.1⟩, Or.inr ⟨hm, rfl⟩⟩,
                fun C hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2.elim
                  (fun h' ↦ (hm h'.1).elim) And.right⟩⟩
        have hFt_m : mkF t ∈ W₀ := pairSep_mem (hdef_p t ht) omega_mem (powersetIn_mem hcb_W0)
        have happ_eq : ∀ k ∈ ZFSet.omega.{u},
            (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ →
              apply (mkF t) k = sliceFn (apply f_en k)) ∧
            (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∉ τ →
              apply (mkF t) k = emptyCode M (0 + n)) := fun k hk ↦ by
          obtain ⟨C, hC, _⟩ := hFn.2 k hk
          have he := apply_eq_of_mem (isFunction_of_isFunc hFn) hC
          rcases (Filling.pair_mem_pairSep.mp hC).2.2 with ⟨hm, hCe⟩ | ⟨hnm, hCe⟩
          · exact ⟨fun _ ↦ he.trans hCe, fun h ↦ (h hm).elim⟩
          · exact ⟨fun h ↦ (hnm h).elim, fun _ ↦ he.trans hCe⟩
        refine ⟨hFt_m, fun k hk ↦ ((mem_powersetIn hcb_W0).mp (apply_mem_codomain hFn hk)).2,
          happ_eq, fun k hk ↦ ?_⟩
        by_cases hm : ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ
        · rw [(happ_eq k hk).1 hm]; exact (hG_spec _ (apply_mem_codomain hf_enf hk)).2.1
        · rw [(happ_eq k hk).2 hm]; exact ⟨∅, empty_mem W₀, hec_W0⟩
    have hcodeFor_ev : ∀ t ∈ finSeqs ZFSet.omega.{u},
        ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + n)) (codeFor t) A := fun t ht ↦ by
      classical
      obtain ⟨hFt_m, hFsub, _, hFev⟩ := hF_spec t ht
      choose A hA using fun k (hk : k ∈ ZFSet.omega.{u}) ↦ hFev k hk
      have hce := hasEval_unionCode cantorRealsIn_mem hFt_m hFsub
        (A := fun k ↦ if hk : k ∈ ZFSet.omega.{u} then A k hk else ∅)
        (fun k hk ↦ by simp only [dite_eq_left hk]; exact (hA k hk).2)
      obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hAe⟩ :=
        hasEval_unionCode cantorRealsIn_mem hFt_m hFsub
          (A := fun k ↦ if hk : k ∈ ZFSet.omega.{u} then A k hk else ∅)
          (fun k hk ↦ by simp only [dite_eq_left hk]; exact (hA k hk).2)
      exact ⟨_, hAe ▸ apply_mem hEm (empty_mem W₀), hce⟩
    let codeMap := ZFSet.pairSep (fun t C ↦ C = codeFor t)
      (finSeqs ZFSet.omega.{u}) (powersetIn W₀ cb)
    have hcm_func : ZFSet.IsFunc (finSeqs ZFSet.omega.{u}) (powersetIn W₀ cb) codeMap :=
      ⟨Filling.pairSep_subset, fun t ht ↦ by
        obtain ⟨_, _, hce⟩ := hcodeFor_ev t ht
        exact ⟨codeFor t, Filling.pair_mem_pairSep.mpr ⟨ht,
            (mem_powersetIn hcb_W0).mpr ⟨unionCode_mem (0 + n) (hF_spec t ht).1, hce.1⟩, rfl⟩,
          fun C hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2⟩⟩
    have hcm_app : ∀ t ∈ finSeqs ZFSet.omega.{u}, apply codeMap t = codeFor t := fun t ht ↦ by
      obtain ⟨_, _, hce⟩ := hcodeFor_ev t ht
      exact apply_eq_of_mem (isFunction_of_isFunc hcm_func)
        (Filling.pair_mem_pairSep.mpr ⟨ht,
          (mem_powersetIn hcb_W0).mpr ⟨unionCode_mem (0 + n) (hF_spec t ht).1, hce.1⟩, rfl⟩)
    have hcm_mem_cf : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w,
        w ∈ codeFor t ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
          w ∈ cb ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
            ∃ y ∈ codeLabel (zfNat (0 + n)), w = ZFSet.pair (consSeq k s) y ∧
            ((ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ ∧
                ZFSet.pair (apply f_en k) (ZFSet.pair s y) ∈ G_eval) ∨
             (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∉ τ ∧
                ZFSet.pair s y ∈ emptyCode M (0 + n))) := fun t ht w ↦ by
      obtain ⟨_, hFsub, hFeq, _⟩ := hF_spec t ht
      unfold codeFor; rw [mem_unionCode hFsub]
      refine or_congr_right ?_
      constructor
      · rintro ⟨k, hk, s, y, hsy, rfl⟩
        obtain ⟨s', hs, y', hy, hpe⟩ := ZFSet.mem_prod.mp (hFsub k hk hsy)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
        refine ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs hk, hy⟩, k, hk, s, hs, y, hy,
          rfl, ?_⟩
        by_cases hm : ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ
        · rw [(hFeq k hk).1 hm] at hsy
          exact Or.inl ⟨hm, (ZFSet.mem_sep.mp hsy).2⟩
        · rw [(hFeq k hk).2 hm] at hsy
          exact Or.inr ⟨hm, hsy⟩
      · rintro ⟨_, k, hk, s, hs, y, hy, rfl, ⟨hm, hge⟩ | ⟨hnm, hec⟩⟩
        · refine ⟨k, hk, s, y, ?_, rfl⟩
          rw [(hFeq k hk).1 hm]
          exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩, hge⟩
        · refine ⟨k, hk, s, y, ?_, rfl⟩
          rw [(hFeq k hk).2 hnm]; exact hec
    have hcm_m : codeMap ∈ W₀ := by
      have _ : Pₙ.one ∈ W₀ := hsub_W0 (TransitiveModel.trans Pₙ.P_mem Pₙ.one_mem_P)
      have _ : emptyCode M (0 + n) ∈ W₀ := hsub_W0 hec_M
      have _ : f_en ∈ W₀ := hsub_W0 ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hf_enN)).1
      have _ : G_eval ∈ W₀ := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp (hEl₀.1 hG_eval_N0)).1
      have _ : τ ∈ W₀ := hsub_W0 hτm
      have _ : cb ∈ W₀ := hcb_W0
      have _ : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
      have _ : codeLabel (zfNat.{u} (0 + n)) ∈ W₀ :=
        codeLabel_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))
      have _ : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 1)
      have _ : ∅ ∈ W₀ := empty_mem W₀
      have hdef_ne := def_normElem_eq_fd (W := W₀)
        (hsub_W0 (TransitiveModel.trans Pₙ.P_mem Pₙ.one_mem_P))
      have hchk : Definable2 W₀ fun c t ↦ c = check ∅ t :=
        ((definable2_check (M := W₀) (empty_mem W₀)).reindex
          fun | 0 => 1 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
      have hdef_cf : Definable2 W₀ fun t C ↦
          ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
            w ∈ cb ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
              ∃ y ∈ codeLabel (zfNat (0 + n)), w = ZFSet.pair (consSeq k s) y ∧
              ((ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ ∧
                  ZFSet.pair (apply f_en k) (ZFSet.pair s y) ∈ G_eval) ∨
               (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∉ τ ∧
                  ZFSet.pair s y ∈ emptyCode M (0 + n))) := by
        have h : Definable2 W₀ fun t C ↦
            ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
              w ∈ cb ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
                ∃ y ∈ codeLabel (zfNat (0 + n)),
                ∃ cs ∈ W₀, cs = consSeq k s ∧ w = ZFSet.pair cs y ∧
                ∃ r ∈ W₀, r = apply f_en k ∧ ∃ ne ∈ W₀, ne = normElem Pₙ.one r ∧
                ∃ ck ∈ W₀, ck = check ∅ t ∧
                ((ZFSet.pair ck ne ∈ τ ∧ ZFSet.pair r (ZFSet.pair s y) ∈ G_eval) ∨
                 (ZFSet.pair ck ne ∉ τ ∧ ZFSet.pair s y ∈ emptyCode M (0 + n))) := by
          zfdef [def_app, hdef_ne, hchk, CaptureBorelStep.def_consSeq]
        exact h.of_iff fun ρ hρ ↦ forall₂_congr fun w _ ↦ iff_congr Iff.rfl
          (or_congr_right (and_congr_right fun _ ↦ exists_congr fun k ↦
            and_congr_right fun hk ↦ exists_congr fun s ↦ and_congr_right fun hs ↦
              exists_congr fun y ↦ and_congr_right fun _ ↦
                ⟨fun ⟨_, _, hcs, hw, _, _, hr, _, _, hn', _, _, hck, hd⟩ ↦ by
                  subst hcs; subst hr; subst hn'; subst hck; exact ⟨hw, hd⟩,
                 fun ⟨hw, hd⟩ ↦
                  ⟨_, consSeq_mem (TransitiveModel.trans (M := W₀) omega_mem hk)
                      (TransitiveModel.trans (M := W₀) (finSeqs_mem_of_mem omega_mem) hs),
                    rfl, hw, _, apply_mem (hsub_W0 ((mem_heredCardLtIn hθM hθReg.1).mp
                      (hEl.1 hf_enN)).1) (TransitiveModel.trans (M := W₀) omega_mem hk), rfl,
                    _, normElem_mem_fd (apply_mem (hsub_W0 ((mem_heredCardLtIn hθM hθReg.1).mp
                      (hEl.1 hf_enN)).1) (TransitiveModel.trans (M := W₀) omega_mem hk)), rfl,
                    _, check_mem (empty_mem W₀) (hρ 0), rfl, hd⟩⟩))
      have h1 : Definable2 W₀ fun t _ ↦ t ∈ finSeqs ZFSet.omega.{u} := by zfdef
      have hdef_p2 : Definable2 W₀ fun t C ↦ t ∈ finSeqs ZFSet.omega.{u} ∧ C = codeFor t :=
        (h1.and hdef_cf).of_iff fun ρ hρ ↦ and_congr_right fun ht ↦ by
          have hcfW : codeFor (ρ 0) ∈ W₀ := unionCode_mem (0 + n) (hF_spec (ρ 0) ht).1
          exact ⟨fun hall ↦ ZFSet.ext fun w ↦ by
              by_cases hw : w ∈ W₀
              · exact (hall w hw).trans (hcm_mem_cf (ρ 0) ht w).symm
              · exact ⟨fun h' ↦ (hw (TransitiveModel.trans (hρ 1) h')).elim,
                  fun h' ↦ (hw (TransitiveModel.trans hcfW h')).elim⟩,
            fun he w _ ↦ by rw [he]; exact hcm_mem_cf (ρ 0) ht w⟩
      have hseq : codeMap = ZFSet.pairSep (fun t C ↦ t ∈ finSeqs ZFSet.omega.{u} ∧ C = codeFor t)
          (finSeqs ZFSet.omega.{u}) (powersetIn W₀ cb) := ZFSet.ext fun z ↦ by
        simp only [codeMap, ZFSet.mem_pairSep]
        exact exists_congr fun t ↦ and_congr_right fun ht ↦ exists_congr fun C ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨fun h ↦ ⟨ht, h⟩, And.right⟩
      rw [hseq]
      exact pairSep_mem hdef_p2 (finSeqs_mem_of_mem omega_mem) (powersetIn_mem hcb_W0)
    have hcm_N0 : codeMap ∈ N₀ := by
      let l : List ZFSet.{u} :=
        [∅, cb, ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}, codeLabel (zfNat (0 + n)),
          Pₙ.one, f_en, τ, G_eval, emptyCode M (0 + n)]
      have hl : ∀ x ∈ l, x ∈ N₀ := by
        intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hsub_N0 _ h0N
        · exact hsub_N0 _ hcbN
        · exact hsub_N0 _ hωN
        · exact hsub_N0 _ hfsN
        · exact hsub_N0 _ hclN
        · exact hsub_N0 _ h1_nN
        · exact hsub_N0 _ hf_enN
        · exact hsub_N0 _ hτN
        · exact hG_eval_N0
        · exact hsub_N0 _ hecN
      -- `0=t, 1=C, 2=∅, 3=cb, 4=ω, 5=finSeqs ω, 6=codeLabel, 7=Pₙ.one, 8=f_en, 9=τ, 10=G_eval,`
      -- `11=ec`
      have h1t := HThetaTerm.zfNat hθW₀ hθRegW₀ hωθ 1
      have hφ : HThetaFormula W₀ θ fun ρ ↦
          ∀ w ∈ heredCardLtIn W₀ θ, w ∈ ρ 1 ↔
            w = ZFSet.pair (ρ 2) (zfNat 1) ∨
            w ∈ ρ 3 ∧ ∃ k ∈ ρ 4, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, ∃ cs ∈ heredCardLtIn W₀ θ,
              cs = consSeq k s ∧ w = ZFSet.pair cs y ∧
              ((ZFSet.pair (check (ρ 2) (ρ 0)) (normElem (ρ 7) (apply (ρ 8) k)) ∈ ρ 9 ∧
                  ZFSet.pair (apply (ρ 8) k) (ZFSet.pair s y) ∈ ρ 10) ∨
               (ZFSet.pair (check (ρ 2) (ρ 0)) (normElem (ρ 7) (apply (ρ 8) k)) ∉ ρ 9 ∧
                  ZFSet.pair s y ∈ ρ 11)) :=
        HThetaFormula.all (HThetaFormula.iff
          (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2))
          ((HThetaFormula.eq (HThetaTerm.var 0)
              (HThetaTerm.pair hθW₀ hθRegW₀ hωθ (HThetaTerm.var 3) h1t)).or
            ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
              (ht_bex hθW₀ hθRegW₀ (HThetaTerm.var 5)
                (ht_bex hθW₀ hθRegW₀ (HThetaTerm.var 7)
                  (ht_bex hθW₀ hθRegW₀ (HThetaTerm.var 9)
                    (HThetaFormula.ex
                      ((ht_consSeq_eq hθW₀ hθRegW₀ hωθ (HThetaTerm.var 0)
                          (HThetaTerm.var 3) (HThetaTerm.var 2)).and
                        ((HThetaFormula.eq (HThetaTerm.var 4)
                            (HThetaTerm.pair hθW₀ hθRegW₀ hωθ
                              (HThetaTerm.var 0) (HThetaTerm.var 1))).and
                          (((ht_pm hθW₀ hθRegW₀ hωθ
                              (HThetaTerm.check hθW₀ hθRegW₀ hωθ (HThetaTerm.var 7)
                                (HThetaTerm.var 5))
                              (htt_normElem hθW₀ hθRegW₀ hωθ (HThetaTerm.var 12)
                                (HThetaTerm.apply hθW₀ hθRegW₀.1 (HThetaTerm.var 13)
                                  (HThetaTerm.var 3)))
                              (HThetaTerm.var 14)).and
                            (ht_pm hθW₀ hθRegW₀ hωθ
                              (HThetaTerm.apply hθW₀ hθRegW₀.1 (HThetaTerm.var 13)
                                (HThetaTerm.var 3))
                              (HThetaTerm.pair hθW₀ hθRegW₀ hωθ (HThetaTerm.var 2)
                                (HThetaTerm.var 1))
                              (HThetaTerm.var 15))).or
                           ((ht_pm hθW₀ hθRegW₀ hωθ
                              (HThetaTerm.check hθW₀ hθRegW₀ hωθ (HThetaTerm.var 7)
                                (HThetaTerm.var 5))
                              (htt_normElem hθW₀ hθRegW₀ hωθ (HThetaTerm.var 12)
                                (HThetaTerm.apply hθW₀ hθRegW₀.1 (HThetaTerm.var 13)
                                  (HThetaTerm.var 3)))
                              (HThetaTerm.var 14)).not.and
                            (ht_pm hθW₀ hθRegW₀ hωθ (HThetaTerm.var 2) (HThetaTerm.var 1)
                              (HThetaTerm.var 16)))))))))))))
      refine hcm_reflect codeMap hcm_func hcm_m (fun t C ↦ C = codeFor t)
        (fun t ht C ↦ by
          rw [← hcm_app t ht]
          exact ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hcm_func) h).symm,
            fun h ↦ h ▸ pair_apply_mem (isFunction_of_isFunc hcm_func)
              (dom_eq_of_isFunc hcm_func ▸ ht)⟩)
        l hl _ hφ
        (fun t ht C hCH ↦ by
          have hCW := ((mem_heredCardLtIn hθW₀ hθRegW₀.1).mp hCH).1
          have hcfW : codeFor t ∈ W₀ := unionCode_mem (0 + n) (hF_spec t ht).1
          have hcfH : codeFor t ∈ heredCardLtIn W₀ θ :=
            subset_mem_heredCardLtIn_of_mem hθW₀ hθRegW₀.1 hcfW hcb_H0
              ((hcm_app t ht) ▸ ((mem_powersetIn hcb_W0).mp (apply_mem_codomain hcm_func ht)).2)
          have hiff_w : ∀ w, w ∈ codeFor t ↔
              w = ZFSet.pair ∅ (zfNat 1) ∨
              w ∈ cb ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
                ∃ y ∈ codeLabel (zfNat (0 + n)), ∃ cs ∈ heredCardLtIn W₀ θ,
                  cs = consSeq k s ∧ w = ZFSet.pair cs y ∧
                  ((ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ ∧
                      ZFSet.pair (apply f_en k) (ZFSet.pair s y) ∈ G_eval) ∨
                   (ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∉ τ ∧
                      ZFSet.pair s y ∈ emptyCode M (0 + n))) := fun w ↦
            (hcm_mem_cf t ht w).trans (or_congr_right (and_congr_right fun _ ↦
              exists_congr fun k ↦ and_congr_right fun hk ↦
              exists_congr fun s ↦ and_congr_right fun hs ↦
              exists_congr fun y ↦ and_congr_right fun _ ↦
                ⟨fun ⟨hw, hd⟩ ↦ ⟨consSeq k s,
                    hH₀_trans _ hfs_H0 (consSeq_mem_finSeqs hs hk), rfl, hw, hd⟩,
                 fun ⟨_, _, hc, hw, hd⟩ ↦ ⟨hc ▸ hw, hd⟩⟩))
          exact ⟨fun he w _ ↦ by
              simp only [l, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
                List.getD_cons_succ, he]
              exact hiff_w w,
            fun hall ↦ ZFSet.ext fun w ↦ by
              by_cases hw : w ∈ heredCardLtIn W₀ θ
              · have := hall w hw
                simp only [l, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
                  List.getD_cons_succ] at this
                exact this.trans (hiff_w w).symm
              · exact ⟨fun h ↦ (hw (hH₀_trans _ hCH h)).elim,
                  fun h ↦ (hw (hH₀_trans _ hcfH h)).elim⟩⟩)
        (fun _ _ _ _ _ _ h1 h2 ↦ h1.trans h2.symm)
    refine ⟨codeMap, hcm_N0, hcm_func, fun t ht ↦ by rw [hcm_app t ht]; exact hcodeFor_ev t ht,
      fun x hx G_x hGx hBase hExt t ht ↦ ?_, fun G₁ hG₁ hproj t ht ↦ ?_⟩
    · rw [hcm_app t ht]
      obtain ⟨hFt_m, hFsub, hFeq, hFev⟩ := hF_spec t ht
      have hxt : x ∈ tuples W₀ (cantorRealsIn W₀) (zfNat (0 + n)) := by
        have hxf := (mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega (0 + n))).mp hx
        exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (0 + n))).mpr
          ⟨fun z hz ↦ by
              obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
              have hyc := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hy)
              exact ZFSet.pair_mem_prod.mpr ⟨hi,
                mem_cantorRealsIn.mpr ⟨hsub_W0 hyc.1, hyc.2⟩⟩,
           hxf.2⟩
      rw [evalCodeOn_unionCode_sub (fun _ h ↦ h) hFt_m hFsub hFev hxt, mem_evalLaverNice]
      simp only [ht, true_and]
      constructor
      · rintro ⟨r, hrG, hpair⟩
        have hrB : r ∈ B := ZFSet.mem_sep.mpr ⟨(hGx.subset _ hrG).1, t, ht, hpair⟩
        obtain ⟨k, hk, hfk⟩ := hf_ens r hrB
        refine ⟨k, hk, ?_⟩
        rw [(hFeq k hk).1 (hfk ▸ hpair), hfk]
        exact ((hG_spec r hrB).2.2.1 x hx G_x hGx hBase hExt).mp hrG
      · rintro ⟨k, hk, hev⟩
        by_cases hm : ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ
        · rw [(hFeq k hk).1 hm] at hev
          exact ⟨apply f_en k,
            ((hG_spec _ (apply_mem_codomain hf_enf hk)).2.2.1 x hx G_x hGx hBase hExt).mpr hev, hm⟩
        · rw [(hFeq k hk).2 hm] at hev
          rw [emptyCode_eq_model (W := W₀) hpos_n] at hev
          exact (evalCodeOn_emptyCode hpos_n hev).elim
    · rw [hcm_app t ht]
      obtain ⟨hFt_m, hFsub, hFeq, hFev⟩ := hF_spec t ht
      let W₁ := (s.middle.extend Pₙ hG₁).carrier
      let z_n := val (CaptureTheta.roFilter Pₙ G₁) (iterZName S (0 + n))
      have hW₀W₁ : W₀ ⊆ W₁ := fun w hw ↦ by
        obtain ⟨σ, hσm, hσn, rfl⟩ := hw
        exact ⟨(S.emb 0 n).mapName σ, (S.emb 0 n).mapName_mem hσm, (S.emb 0 n).isName_mapName hσn,
          ((S.emb 0 n).val_mapName hσn).trans (by rw [hproj])⟩
      have hz_t : z_n ∈ tuples W₁ (cantorRealsIn W₁) (zfNat (0 + n)) := by
        have ⟨hH₁, hW₁⟩ := Tools.ro_generic_of hG₁
        have hz := iterZName_mem_tuples S (0 + n) hH₁
        have hcast : ∀ {U₁ U₂ : Set ZFSet.{u}} [TransitiveModel U₁] [TransitiveModel U₂]
            {z : ZFSet.{u}}, U₁ = U₂ → z ∈ tuples U₁ (cantorRealsIn U₁) (zfNat (0 + n)) →
            z ∈ tuples U₂ (cantorRealsIn U₂) (zfNat (0 + n)) := by rintro _ _ _ _ _ rfl; exact id
        exact hcast hW₁ hz
      rw [evalCodeOn_unionCode_sub hW₀W₁ hFt_m hFsub hFev hz_t,
        ← evalLaverNice_eq_val hG₁ hτ, mem_evalLaverNice]
      simp only [ht, true_and]
      constructor
      · rintro ⟨r, hrG, hpair⟩
        have hrB : r ∈ B := ZFSet.mem_sep.mpr ⟨hG₁.subset hrG, t, ht, hpair⟩
        obtain ⟨k, hk, hfk⟩ := hf_ens r hrB
        refine ⟨k, hk, ?_⟩
        rw [(hFeq k hk).1 (hfk ▸ hpair), hfk]
        exact ((hG_spec r hrB).2.2.2 G₁ hG₁ hproj).mp hrG
      · rintro ⟨k, hk, hev⟩
        by_cases hm : ZFSet.pair (check ∅ t) (normElem Pₙ.one (apply f_en k)) ∈ τ
        · rw [(hFeq k hk).1 hm] at hev
          exact ⟨apply f_en k,
            ((hG_spec _ (apply_mem_codomain hf_enf hk)).2.2.2 G₁ hG₁ hproj).mpr hev, hm⟩
        · rw [(hFeq k hk).2 hm] at hev
          rw [emptyCode_eq_model (W := W₁) hpos_n] at hev
          exact (evalCodeOn_emptyCode hpos_n hev).elim
  · push Not at hBne
    let codeMap := ZFSet.pairSep (fun _ C ↦ C = emptyCode M (0 + n))
      (finSeqs ZFSet.omega.{u}) (powersetIn W₀ cb)
    have hcm_func : ZFSet.IsFunc (finSeqs ZFSet.omega.{u}) (powersetIn W₀ cb) codeMap :=
      ⟨Filling.pairSep_subset, fun t ht ↦
        ⟨emptyCode M (0 + n),
          Filling.pair_mem_pairSep.mpr ⟨ht, (mem_powersetIn hcb_W0).mpr
            ⟨hsub_W0 hec_M, hec_W0.1⟩, rfl⟩,
          fun C hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2⟩⟩
    have hcm_app : ∀ t ∈ finSeqs ZFSet.omega.{u}, apply codeMap t = emptyCode M (0 + n) :=
      fun t ht ↦ apply_eq_of_mem (isFunction_of_isFunc hcm_func)
        (Filling.pair_mem_pairSep.mpr ⟨ht, (mem_powersetIn hcb_W0).mpr
          ⟨hsub_W0 hec_M, hec_W0.1⟩, rfl⟩)
    have hcm_m : codeMap ∈ W₀ := by
      have _ : emptyCode M (0 + n) ∈ W₀ := hsub_W0 hec_M
      exact pairSep_mem (by zfdef) (finSeqs_mem_of_mem omega_mem) (powersetIn_mem hcb_W0)
    have hcm_N0 : codeMap ∈ N₀ :=
      hcm_reflect codeMap hcm_func hcm_m (fun _ C ↦ C = emptyCode M (0 + n))
        (fun t ht C ↦ by
          rw [← hcm_app t ht]
          exact ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hcm_func) h).symm,
            fun h ↦ h ▸ pair_apply_mem (isFunction_of_isFunc hcm_func)
              (dom_eq_of_isFunc hcm_func ▸ ht)⟩)
        [emptyCode M (0 + n)]
        (by intro x hx; rcases List.mem_cons.mp hx with rfl | h
            · exact hsub_N0 _ hecN
            · exact (List.not_mem_nil h).elim) _
        (HThetaFormula.eq (HThetaTerm.var 1) (HThetaTerm.var 2))
        (fun _ _ _ _ ↦ Iff.rfl) (fun _ _ _ _ _ _ h1 h2 ↦ h1.trans h2.symm)
    refine ⟨codeMap, hcm_N0, hcm_func,
      fun t ht ↦ by rw [hcm_app t ht]; exact ⟨∅, empty_mem W₀, hec_W0⟩,
      fun x _ G_x hGx _ _ t ht ↦ ?_, fun G₁ hG₁ _ t ht ↦ ?_⟩
    · rw [hcm_app t ht, mem_evalLaverNice]
      refine ⟨fun ⟨_, r, hrG, hp⟩ ↦
          (hBne r (ZFSet.mem_sep.mpr ⟨(hGx.subset _ hrG).1, t, ht, hp⟩)).elim,
        fun h ↦ by
          rw [emptyCode_eq_model (W := W₀) hpos_n] at h
          exact (evalCodeOn_emptyCode hpos_n h).elim⟩
    · rw [hcm_app t ht, ← evalLaverNice_eq_val hG₁ hτ, mem_evalLaverNice]
      refine ⟨fun ⟨_, r, hrG, hp⟩ ↦
          (hBne r (ZFSet.mem_sep.mpr ⟨hG₁.subset hrG, t, ht, hp⟩)).elim,
        fun h ↦ by
          rw [emptyCode_eq_model (W := (s.middle.extend Pₙ hG₁).carrier) hpos_n] at h
          exact (evalCodeOn_emptyCode hpos_n h).elim⟩

end TopologyByExample.Forcing.CaptureWideModels
