/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanStepCodePos
public import TopologyByExample.Forcing.CaptureTheta.FanQuotient
public import TopologyByExample.Forcing.CaptureTheta.ReadTable

/-!
# Full Laver-fan (`L`) step on `ReadTableTower`

We complete the Laver-fan step on `ReadTableTower` using `FanStepBuild`,
`FanStepNames`, `FanStepCodePos`, `FanQuotient`, `FanReadAll`, `TupleFan`,
and `ReadTable`:
1. `fan_hcode_nonpos_ro`: discharges `ReadTupleTower.fan_step`'s
   `hcode_nonpos` obligation via `FanStepBuild.fan_hcode_nonpos`.
2. `fan_hcode_pos_of_nice` & `fan_hcode_pos`: every positive Cantor code in
   `M[H₀]` evaluates via the canonical `roClose` condition `fanCodeCond` to a
   condition in `quotientCarrier` hitting `dropFirst n k z_{n+k}`.
3. `fan_hquot`: discharges `roFanTower`'s `hquot` obligation via
   `FanQuotient.fan_hquot_of_forced_map`, `fan_hcode_pos_of_nice`,
   `fan_hcode_nonpos_ro`, `interCode`, and `exists_generic_of_mem_quotient`.
4. `ReadTableTower.fan_step_of_ultra`: lifts a `ReadTableTower M X` across
   any coherent family of ultrafilter names `U : ℕ → ZFSet` satisfying
   `CaptureRank.Limits`, `LargeTransfer`, and ground `hnonpos_g`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureGuides CaptureEvents CaptureFan
open TreePoset

variable {M : CTM.{u}} {X : ZFSet.{u}}

/-! ### 1. Basic helpers for `roFilter` / `roPreFilter` / `dropFirst` / `codeBase` -/

private theorem codeBase_mem_fsf {V : Set ZFSet.{u}} [TransitiveModel V] (k : ℕ) :
    codeBase (zfNat.{u} k) ∈ V := by
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hkv : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  have hpm := prod_mem omega_mem (prod_mem hkv (prod_mem omega_mem omega_mem))
  have hdef : Definable1 V fun y ↦ ∃ i ∈ zfNat k, ∃ j ∈ ZFSet.omega.{u},
      ∃ l ∈ ZFSet.omega.{u}, y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j l)) := by
    zfdef
  exact prod_mem (finSeqs_mem_of_mem omega_mem)
    (union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hdef hpm))

private theorem roPreFilter_roFilter {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    roPreFilter P (roFilter P G) = G := by
  ext p; simp only [roPreFilter, roFilter, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨hp, -, q, hqG, hqp⟩
    have hD : P.IsDense (ZFSet.sep (fun r ↦ P.Le r p ∨ ¬ P.Compat r q) P.P) := fun r hr ↦ by
      by_cases hc : P.Compat r q
      · obtain ⟨w, hw, hwr, hwq⟩ := hc
        obtain ⟨a, ha, u, hu, huw, hua⟩ := (mem_roClose.mp hqp).2 w hw hwq
        obtain rfl := ZFSet.mem_singleton.mp ha
        exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inl hua⟩, huw.trans hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
    have hDm : ZFSet.sep (fun r ↦ P.Le r p ∨ ¬ P.Compat r q) P.P ∈ M.carrier := by
      have _ := P.P_mem; have _ := P.le_mem
      have _ := TransitiveModel.trans P.P_mem hp
      have _ := TransitiveModel.trans P.P_mem (hG.subset hqG)
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P, compat_def P]) P.P_mem
    obtain ⟨r, hrG, hrD⟩ := hG.meets_dense _ hDm hD
    rcases (ZFSet.mem_sep.mp hrD).2 with hrp | hnc
    · exact hG.upward hrG hp hrp
    · obtain ⟨w, hwG, hwr, hwq⟩ := hG.directed hrG hqG
      exact (hnc ⟨w, hG.subset hwG, hwr, hwq⟩).elim
  · intro hpG
    exact ⟨hG.subset hpG, roCone_mem_ro (hG.subset hpG), p, hpG, mem_roCone_self (hG.subset hpG)⟩

private theorem roFilter_roPreFilter {P : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (roPoset P) H) :
    roFilter P (roPreFilter P H) = H := by
  ext A; simp only [roFilter, roPreFilter, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨hA, p, ⟨hp, hcp⟩, hpA⟩
    exact hH.upward hcp hA (roPoset_le.mpr ⟨roCone_mem_ro hp, hA, roCone_sub_of_mem hA hpA⟩)
  · intro hAH
    have hA := hH.subset hAH
    have hD : (roPoset P).IsDense
        (ZFSet.sep (fun B ↦ (∃ p ∈ P.P, B = roCone P p ∧ p ∈ A) ∨
          ¬ (roPoset P).Compat B A) (roPoset P).P) := by
      intro B hB
      by_cases hc : (roPoset P).Compat B A
      · obtain ⟨C, hC, hCB, hCA⟩ := hc
        obtain ⟨_, hCsub, hCne, -⟩ := mem_roCarrier.mp hC
        obtain ⟨p, hpC⟩ : ∃ p, p ∈ C := by
          by_contra h; apply hCne; ext x
          exact ⟨fun hx ↦ (h ⟨x, hx⟩).elim, fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
        have hpP := hCsub hpC
        have hpA := (roPoset_le.mp hCA).2.2 hpC
        have hcp := roCone_mem_ro hpP
        exact ⟨roCone P p, ZFSet.mem_sep.mpr ⟨hcp, .inl ⟨p, hpP, rfl, hpA⟩⟩,
          roPoset_le.mpr ⟨hcp, hB, (roCone_sub_of_mem hC hpC).trans (roPoset_le.mp hCB).2.2⟩⟩
      · exact ⟨B, ZFSet.mem_sep.mpr ⟨hB, .inr hc⟩, (roPoset P).le_refl B hB⟩
    have hDm : ZFSet.sep (fun B ↦ (∃ p ∈ P.P, B = roCone P p ∧ p ∈ A) ∨
        ¬ (roPoset P).Compat B A) (roPoset P).P ∈ M.carrier := by
      have hPm := P.P_mem; have hRm := (roPoset P).P_mem
      have hAm := TransitiveModel.trans hRm hA
      have hdef_cone : Definable2 M.carrier fun p B ↦ p ∈ P.P ∧ B = roCone P p := by
        have hlm := P.le_mem
        have h : Definable2 M.carrier fun p B ↦ p ∈ P.P ∧ ∀ q ∈ M.carrier,
            q ∈ B ↔ q ∈ P.P ∧ ∀ q' ∈ P.P, P.Le q' q →
              ∃ r ∈ P.P, P.Le r q' ∧ P.Le r p := by
          zfdef [CapturePatterns.le_def P]
        exact h.of_iff fun ρ hρ ↦ and_congr_right fun hp ↦ by
          have hcm := TransitiveModel.trans hRm (roCone_mem_ro hp)
          constructor
          · intro hall; refine ZFSet.ext fun q ↦ ?_
            by_cases hq : q ∈ M.carrier
            · exact (hall q hq).trans (by
                simp only [roCone, mem_roClose, ZFSet.mem_singleton]
                exact and_congr_right fun _ ↦ forall₂_congr fun q' _ ↦
                  imp_congr_right fun _ ↦
                    ⟨fun ⟨r, hr, hrq', hrp⟩ ↦ ⟨ρ 0, rfl, r, hr, hrq', hrp⟩,
                     fun ⟨_, ha, hc⟩ ↦ ha ▸ hc⟩)
            · exact ⟨fun h1 ↦ (hq (TransitiveModel.trans (hρ 1) h1)).elim,
                fun h1 ↦ (hq (TransitiveModel.trans hcm h1)).elim⟩
          · intro he q _; rw [he]
            simp only [roCone, mem_roClose, ZFSet.mem_singleton]
            exact and_congr_right fun _ ↦ forall₂_congr fun q' _ ↦
              imp_congr_right fun _ ↦
                ⟨fun ⟨_, ha, hc⟩ ↦ ha ▸ hc,
                 fun ⟨r, hr, hrq', hrp⟩ ↦ ⟨ρ 0, rfl, r, hr, hrq', hrp⟩⟩
      have hdef_ex : Definable1 M.carrier fun B ↦
          ∃ p ∈ P.P, (p ∈ P.P ∧ B = roCone P p) ∧ p ∈ A := by zfdef [hdef_cone]
      have hcomp : Definable1 M.carrier fun B ↦ (roPoset P).Compat B A := by
        have h : Definable1 M.carrier fun B ↦
            ∃ C ∈ (roPoset P).P, (roPoset P).Le C B ∧ (roPoset P).Le C A := by
          zfdef [CapturePatterns.le_def (roPoset P)]
        exact h
      exact sep_mem_of_definable ((hdef_ex.or hcomp.not).of_iff fun ρ _ ↦
        or_congr_left (exists_congr fun p ↦ and_congr_right fun hp ↦
          ⟨fun ⟨⟨_, he⟩, ha⟩ ↦ ⟨he, ha⟩, fun ⟨he, ha⟩ ↦ ⟨⟨hp, he⟩, ha⟩⟩)) hRm
    obtain ⟨B, hBH, hBD⟩ := hH.meets_dense _ hDm hD
    rcases (ZFSet.mem_sep.mp hBD).2 with ⟨p, hp, rfl, hpA⟩ | hnc
    · exact ⟨hA, p, ⟨hp, hBH⟩, hpA⟩
    · obtain ⟨C, hCH, hCB, hCA⟩ := hH.directed hBH hAH
      exact (hnc ⟨C, hH.subset hCH, hCB, hCA⟩).elim

private theorem ro_eq_of_mem_roFilter {P : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (roPoset P) H) {A : ZFSet.{u}} (hA : A ∈ roCarrier P) :
    A ∈ H ↔ ∃ p ∈ roPreFilter P H, p ∈ A := by
  constructor
  · intro hAH
    rw [← roFilter_roPreFilter hH] at hAH
    exact hAH.2
  · intro h
    rw [← roFilter_roPreFilter hH]
    exact ⟨hA, h⟩

private theorem emb_preimage_eq_of_roProj {P Q : ForcingPoset M.carrier}
    (emb : CompleteEmbedding P Q) {H₀ H₁ : Set ZFSet.{u}}
    (hH₀ : IsGeneric (roPoset P) H₀) (hH₁ : IsGeneric (roPoset Q) H₁)
    (hproj : projImage (roPoset P) (roProjGraph emb) H₁ = H₀) :
    emb.preimage (roPreFilter Q H₁) = roPreFilter P H₀ := by
  have _ := hH₀
  have h1 := roProjImage_eq_roFilter_preimage emb hH₁
  rw [hproj] at h1
  have hpre_gen : IsGeneric P (emb.preimage (roPreFilter Q H₁)) :=
    emb.preimage_isGeneric (roPreFilter_generic hH₁).choose
  exact (roPreFilter_roFilter hpre_gen).symm.trans (congrArg (roPreFilter P) h1.symm)

private theorem dropFirst_mem_tuples_fsf {W : Set ZFSet.{u}} {Y z : ZFSet.{u}} [TransitiveModel W]
    (hY : Y ∈ W) {n k : ℕ} (hz : z ∈ tuples W Y (zfNat (n + k))) :
    dropFirst n k z ∈ tuples W Y (zfNat k) := by
  have hzf := (mem_tuples hY (zfNat_mem_omega (n + k))).mp hz
  have hmem_iff : ∀ {m : ℕ} (f : Fin m → ZFSet.{u}) {w : ZFSet.{u}},
      w ∈ zfFinSeq m f ↔ ∃ i : Fin m, w = ZFSet.pair (zfNat i.val) (f i) := by
    intro m f w; induction m with
    | zero => simp [zfFinSeq]
    | succ r ihr =>
      simp only [zfFinSeq, ZFSet.mem_insert_iff, ihr]
      exact ⟨fun o ↦
          o.elim (fun h ↦ ⟨Fin.last r, h⟩) (fun ⟨j, hj⟩ ↦ ⟨j.castSucc, hj⟩),
        fun ⟨i, hi⟩ ↦
          Fin.lastCases (motive := fun x ↦ w = ZFSet.pair (zfNat x.val) (f x) → _)
          (fun h ↦ .inl h) (fun j h ↦ .inr ⟨j, h⟩) i hi⟩
  refine (mem_tuples hY (zfNat_mem_omega k)).mpr ⟨fun w hw ↦ ?_, fun a ha ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := (hmem_iff _).mp hw
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt,
      apply_mem_codomain hzf (zfNat_mem_iff.mpr (by omega))⟩
  · obtain ⟨i, rfl⟩ := index_cases ha
    refine ⟨_, (hmem_iff _).mpr ⟨i, rfl⟩, fun b hb ↦ ?_⟩
    obtain ⟨j, hj⟩ := (hmem_iff _).mp hb
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj
    have hij : j = i := Fin.ext (zfNat_injective h1).symm
    rw [hij] at h2; exact h2

/-- Lift a `HasEval` witness from `X` to `cantorRealsIn W₀`. -/
private theorem hasEval_to_cantor {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {k : ℕ} {C B : ZFSet.{u}}
    (hX₀ : X ∈ W₀) (hXsub₀ : X ⊆ cantorRealsIn W₀)
    (hCm : C ∈ W₀) (hCB : HasEval W₀ X (zfNat k) C B) :
    ∃ Bc ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat k) C Bc ∧
      Bc ∩ tuples W₀ X (zfNat k) = B := by
  obtain ⟨hCsub, hdet, Ev, hEvm, α, hαm, r', hrm, hce, hd0, hval⟩ := hCB
  obtain ⟨Ec, hEcm, hcec, hdomc⟩ := exists_eval_of_rank
    cantorRealsIn_mem (zfNat_mem_omega k) hCm (dom_mem hEvm) hαm hrm hce.ord hce.rFun
    hce.dom_eq hce.rank_mem
    (fun s hs ↦ by
      rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hc, _⟩ | ⟨hc, hs', hr, _⟩ |
          ⟨hc, hall, _⟩
      · exact .inl ⟨i, hi, j, hj, b, hb, hc⟩
      · exact .inr (.inl ⟨hc, hs', hr⟩)
      · exact .inr (.inr ⟨hc, hall⟩))
    hdet
  have htr_c : ∀ β, ∀ s ∈ dom Ev, apply r' s = β →
      apply Ec s ∩ tuples W₀ X (zfNat k) = apply Ev s := by
    intro β; induction β using ZFSet.inductionOn with
    | h β ih =>
      intro s hs hβ
      have hsc : s ∈ dom Ec := hdomc.symm ▸ hs
      rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hc, hE⟩ | ⟨hc, hs', hr, hE⟩ |
          ⟨hc, hall, hE⟩ <;>
      rcases hcec.node s hsc with ⟨i', _, j', _, b', _, hc', hE'⟩ | ⟨hc', hs'', _, hE'⟩ |
          ⟨hc', hall', hE'⟩
      · obtain ⟨_, hq⟩ := ZFSet.pair_inj.mp (hdet s _ _ hc hc')
        obtain ⟨rfl, hq'⟩ := ZFSet.pair_inj.mp hq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'
        rw [hE, hE']; ext t; simp only [ZFSet.mem_inter, cylSet, ZFSet.mem_sep]
        exact ⟨fun ⟨⟨_, h⟩, ht⟩ ↦ ⟨ht, h⟩,
          fun ⟨ht, h⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) ht, h⟩, ht⟩⟩
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
          (hdet s _ _ hc' hc) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        simp [zfNat] at hm
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
          (hdet s _ _ hc' hc) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        have he : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
        exact ZFSet.notMem_empty _ (he ▸ ZFSet.mem_singleton.mpr rfl)
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
          (hdet s _ _ hc hc') ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        simp [zfNat] at hm
      · rw [hE, hE']; ext t; simp only [ZFSet.mem_inter, CaptureTraces.mem_neg]
        have hih := ih _ (hβ ▸ hr) _ hs' rfl
        exact ⟨fun ⟨⟨_, hn⟩, ht⟩ ↦ ⟨ht, fun h ↦ hn (ZFSet.mem_inter.mp (hih.symm ▸ h)).1⟩,
          fun ⟨ht, hn⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) ht,
            fun h ↦ hn (hih ▸ ZFSet.mem_inter.mpr ⟨h, ht⟩)⟩, ht⟩⟩
      · exfalso; have := zfNat_injective (hdet s _ _ hc hc'); omega
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
          (hdet s _ _ hc hc') ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        have he : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
        exact ZFSet.notMem_empty _ (he ▸ ZFSet.mem_singleton.mpr rfl)
      · exfalso; have := zfNat_injective (hdet s _ _ hc' hc); omega
      · rw [hE, hE']; ext t; simp only [ZFSet.mem_inter, ZFSet.mem_sep]
        exact ⟨fun ⟨⟨_, m, hm, htm⟩, ht⟩ ↦ ⟨ht, m, hm,
            (ih _ (hβ ▸ (hall m hm).2) _ (hall m hm).1 rfl) ▸ ZFSet.mem_inter.mpr ⟨htm, ht⟩⟩,
          fun ⟨ht, m, hm, htm⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) ht,
            m, hm, (ZFSet.mem_inter.mp ((ih _ (hβ ▸ (hall m hm).2) _
              (hall m hm).1 rfl).symm ▸ htm)).1⟩, ht⟩⟩
  exact ⟨apply Ec ∅, apply_mem hEcm (empty_mem W₀),
    ⟨hCsub, hdet, Ec, hEcm, α, hαm, r', hrm, hcec, hdomc.symm ▸ hd0, rfl⟩,
    by rw [htr_c _ ∅ hd0 rfl, hval]⟩

/-- Restrict a `HasEval` witness from `cantorRealsIn W₀` to `X`. -/
private theorem hasEval_to_X {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {k : ℕ} {C Bc : ZFSet.{u}}
    (hX₀ : X ∈ W₀) (hXsub₀ : X ⊆ cantorRealsIn W₀)
    (hCm : C ∈ W₀) (hCBc : HasEval W₀ (cantorRealsIn W₀) (zfNat k) C Bc) :
    ∃ Ax ∈ W₀, HasEval W₀ X (zfNat k) C Ax ∧
      Ax = Bc ∩ tuples W₀ X (zfNat k) := by
  obtain ⟨hCsub, hdet, Ec, hEcm, α, hαm, r_ev, hrm, hcec, hd0, hvc⟩ := hCBc
  obtain ⟨Ex, hExm, hcex, hdomx⟩ := exists_eval_of_rank hX₀ (zfNat_mem_omega k) hCm
    (dom_mem hEcm) hαm hrm hcec.ord hcec.rFun hcec.dom_eq hcec.rank_mem
    (fun s hs ↦ by
      rcases hcec.node s hs with ⟨i, hi, j, hj, b, hb, hc, _⟩ | ⟨hc, hs', hr, _⟩ |
          ⟨hc, hall, _⟩
      · exact .inl ⟨i, hi, j, hj, b, hb, hc⟩
      · exact .inr (.inl ⟨hc, hs', hr⟩)
      · exact .inr (.inr ⟨hc, hall⟩))
    hdet
  have htr_x : ∀ β, ∀ s ∈ dom Ec, apply r_ev s = β →
      apply Ex s = apply Ec s ∩ tuples W₀ X (zfNat k) := by
    intro β; induction β using ZFSet.inductionOn with
    | h β ih =>
      intro s hs hβ
      have hsx : s ∈ dom Ex := hdomx.symm ▸ hs
      rcases hcec.node s hs with ⟨i, hi, j, hj, b, hb, hc, hEs⟩ | ⟨hc, hs', hr, hEs⟩ |
          ⟨hc, hall, hEs⟩ <;>
      rcases hcex.node s hsx with ⟨i', _, j', _, b', _, hc', hEx'⟩ | ⟨hc', hs'', _, hEx'⟩ |
          ⟨hc', hall', hEx'⟩
      · obtain ⟨_, hq⟩ := ZFSet.pair_inj.mp (hdet s _ _ hc hc')
        obtain ⟨rfl, hq'⟩ := ZFSet.pair_inj.mp hq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'
        rw [hEs, hEx']; ext t; simp only [ZFSet.mem_inter, cylSet, ZFSet.mem_sep]
        exact ⟨fun ⟨ht, h⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) ht, h⟩, ht⟩,
          fun ⟨⟨_, h⟩, ht⟩ ↦ ⟨ht, h⟩⟩
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
          (hdet s _ _ hc' hc) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        simp [zfNat] at hm
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
          (hdet s _ _ hc' hc) ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        have he : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
        exact ZFSet.notMem_empty _ (he ▸ ZFSet.mem_singleton.mpr rfl)
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
          (hdet s _ _ hc hc') ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        simp [zfNat] at hm
      · rw [hEs, hEx']; ext t; simp only [ZFSet.mem_inter, CaptureTraces.mem_neg]
        have hih := ih _ (hβ ▸ hr) _ hs' rfl
        exact ⟨fun ⟨ht, hn⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) ht,
            fun h ↦ hn (hih.symm ▸ ZFSet.mem_inter.mpr ⟨h, ht⟩)⟩, ht⟩,
          fun ⟨⟨_, hn⟩, ht⟩ ↦ ⟨ht, fun h ↦ hn (ZFSet.mem_inter.mp (hih ▸ h)).1⟩⟩
      · exfalso; have := zfNat_injective (hdet s _ _ hc hc'); omega
      · exfalso; have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
          (hdet s _ _ hc hc') ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        have he : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
        exact ZFSet.notMem_empty _ (he ▸ ZFSet.mem_singleton.mpr rfl)
      · exfalso; have := zfNat_injective (hdet s _ _ hc' hc); omega
      · rw [hEs, hEx']; ext t; simp only [ZFSet.mem_inter, ZFSet.mem_sep]
        exact ⟨fun ⟨ht, m, hm, htm⟩ ↦
            ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) ht,
              m, hm, (ZFSet.mem_inter.mp (ih _ (hβ ▸ (hall m hm).2) _ (hall m hm).1 rfl ▸ htm)).1⟩,
              ht⟩,
          fun ⟨⟨_, m, hm, htm⟩, ht⟩ ↦
            ⟨ht, m, hm, (ih _ (hβ ▸ (hall m hm).2) _ (hall m hm).1 rfl).symm ▸
              ZFSet.mem_inter.mpr ⟨htm, ht⟩⟩⟩
  exact ⟨apply Ex ∅, apply_mem hExm (empty_mem W₀),
    ⟨hCsub, hdet, Ex, hExm, α, hαm, r_ev, hrm, hcex, hdomx.symm ▸ hd0, rfl⟩,
    by rw [htr_x _ ∅ hd0 rfl, hvc]⟩

/-- Internal `codeBase → { check 1 w }` graph helper for `fan_hquot`. -/
private theorem exists_check_graph_on (P : ForcingPoset M.carrier)
    {S : ZFSet.{u}} (hSm : S ∈ M.carrier) :
    ∃ g ∈ M.carrier, ∀ w ∈ S, ZFSet.pair w (check P.one w) ∈ g ∧
      ∀ v, ZFSet.pair w v ∈ g → v = check P.one w := by
  have hchk := definable2_check (M := M.carrier) P.one_mem
  have hdef : Definable2 M.carrier fun w v ↦ v = check P.one w := by
    zfdef [hchk]
  have hDm : dom (check P.one S) ∈ M.carrier := dom_mem (check_mem P.one_mem hSm)
  refine ⟨ZFSet.pairSep (fun w v ↦ v = check P.one w) S (dom (check P.one S)),
    pairSep_mem hdef hSm hDm, fun w hw ↦ ⟨?_, fun v hv ↦ (Filling.pair_mem_pairSep.mp hv).2.2⟩⟩
  exact Filling.pair_mem_pairSep.mpr
    ⟨hw, mem_dom.mpr ⟨P.one, mem_check.mpr ⟨w, hw, rfl⟩⟩, rfl⟩

/-- Non-recursive pullback of a nice subset name along a `CompleteEmbedding`. -/
def pullNice {P Q : ForcingPoset M.carrier} (emb : CompleteEmbedding P Q)
    (S τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ w ∈ S, ∃ p ∈ P.P,
    ZFSet.pair (check P.one w) p ∈ τ ∧ z = ZFSet.pair (check Q.one w) (apply emb.fn p))
    (ZFSet.prod (dom (check Q.one S)) Q.P)

private theorem pullNice_mem {P Q : ForcingPoset M.carrier} (emb : CompleteEmbedding P Q)
    {S τ : ZFSet.{u}} (hSm : S ∈ M.carrier) (hτm : τ ∈ M.carrier) :
    pullNice emb S τ ∈ M.carrier := by
  obtain ⟨cg₁, hcg₁m, hcg₁⟩ := exists_check_graph_on P hSm
  obtain ⟨cg₂, hcg₂m, hcg₂⟩ := exists_check_graph_on Q hSm
  have hPm := P.P_mem; have hQm := Q.P_mem; have him := emb.fn_mem
  have hdm := dom_mem (check_mem Q.one_mem hSm)
  have hdef : Definable1 M.carrier fun z ↦
      ∃ w ∈ S, ∃ c₁ ∈ M.carrier, ZFSet.pair w c₁ ∈ cg₁ ∧
      ∃ c₂ ∈ M.carrier, ZFSet.pair w c₂ ∈ cg₂ ∧
      ∃ p ∈ P.P, ZFSet.pair c₁ p ∈ τ ∧
      ∃ q ∈ Q.P, ZFSet.pair p q ∈ emb.fn ∧ z = ZFSet.pair c₂ q := by zfdef
  have heq : pullNice emb S τ = ZFSet.sep (fun z ↦
      ∃ w ∈ S, ∃ c₁ ∈ M.carrier, ZFSet.pair w c₁ ∈ cg₁ ∧
      ∃ c₂ ∈ M.carrier, ZFSet.pair w c₂ ∈ cg₂ ∧
      ∃ p ∈ P.P, ZFSet.pair c₁ p ∈ τ ∧
      ∃ q ∈ Q.P, ZFSet.pair p q ∈ emb.fn ∧ z = ZFSet.pair c₂ q)
      (ZFSet.prod (dom (check Q.one S)) Q.P) := by
    ext z; simp only [pullNice, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ exists_congr fun w ↦ and_congr_right fun hw ↦ ?_
    constructor
    · rintro ⟨p, hp, hmem, rfl⟩
      exact ⟨check P.one w, check_mem P.one_mem (TransitiveModel.trans hSm hw), (hcg₁ w hw).1,
        check Q.one w, check_mem Q.one_mem (TransitiveModel.trans hSm hw), (hcg₂ w hw).1,
        p, hp, hmem, apply emb.fn p, emb.apply_mem_P hp,
        pair_apply_mem (isFunction_of_isFunc emb.isFunc) ((dom_eq_of_isFunc emb.isFunc).symm ▸ hp),
        rfl⟩
    · rintro ⟨c₁, _, hc₁, c₂, _, hc₂, p, hp, hmem, q, _, hpq, rfl⟩
      have h1 := (hcg₁ w hw).2 c₁ hc₁
      have h2 := (hcg₂ w hw).2 c₂ hc₂
      have h3 := (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) hpq).symm
      subst h1; subst h2; subst h3
      exact ⟨p, hp, hmem, rfl⟩
  rw [heq]; exact sep_mem_of_definable hdef (prod_mem hdm hQm)

private theorem pullNice_isName {P Q : ForcingPoset M.carrier} (emb : CompleteEmbedding P Q)
    {S τ : ZFSet.{u}} : IsName Q.P (pullNice emb S τ) := by
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨-, w, -, p, hp, -, rfl⟩ := ZFSet.mem_sep.mp hz
  exact ⟨check Q.one w, apply emb.fn p, rfl, emb.apply_mem_P hp, isName_check Q.one_mem_P w⟩

private theorem val_pullNice {P Q : ForcingPoset M.carrier} (emb : CompleteEmbedding P Q)
    {S τ : ZFSet.{u}} (hSm : S ∈ M.carrier) (hτ : τ ∈ niceSubNames P S)
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    val H (pullNice emb S τ) = val (emb.preimage H) τ := by
  ext x; simp only [Forcing.mem_val]
  constructor
  · rintro ⟨σ, q, hq, hqH, rfl⟩
    obtain ⟨-, w, -, p, hp, hmem, hpe⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
    refine ⟨check P.one w, p, hmem, ⟨hp, hqH⟩, ?_⟩
    rw [val_check hH.one_mem, val_check (emb.preimage_isGeneric hH).one_mem]
  · rintro ⟨σ, p, hmem, ⟨hp, hpH⟩, rfl⟩
    have hreq : (ZFSet.range fun x : S ↦ check P.one x.val) = dom (check P.one S) := by
      ext z; rw [ZFSet.mem_range, mem_dom]
      exact ⟨fun ⟨⟨w, hw⟩, h⟩ ↦ ⟨P.one, mem_check.mpr ⟨w, hw, h.symm ▸ rfl⟩⟩,
        fun ⟨_, hy⟩ ↦ let ⟨w, hw, h⟩ := mem_check.mp hy
          ⟨⟨w, hw⟩, (ZFSet.pair_inj.mp h).1.symm⟩⟩
    have hmem_p : ZFSet.pair σ p ∈ ZFSet.prod (ZFSet.range fun x : S ↦ check P.one x.val) P.P :=
      (mem_powersetIn (prod_mem (hreq.symm ▸ dom_mem (check_mem P.one_mem hSm)) P.P_mem)).mp hτ
        |>.2 hmem
    obtain ⟨hσ, hp'⟩ := ZFSet.pair_mem_prod.mp hmem_p
    obtain ⟨⟨w, hw⟩, rfl⟩ := ZFSet.mem_range.mp hσ
    have hmem_qn : ZFSet.pair (check Q.one w) (apply emb.fn p) ∈ pullNice emb S τ :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨mem_dom.mpr ⟨Q.one, mem_check.mpr ⟨w, hw, rfl⟩⟩, emb.apply_mem_P hp'⟩,
        w, hw, p, hp', hmem, rfl⟩
    refine ⟨check Q.one w, apply emb.fn p, hmem_qn, hpH, ?_⟩
    rw [val_check hH.one_mem, val_check (emb.preimage_isGeneric hH).one_mem]

private theorem def_pullNice_fn {P Q : ForcingPoset M.carrier} (emb : CompleteEmbedding P Q)
    {S : ZFSet.{u}} (hSm : S ∈ M.carrier) :
    Definable2 M.carrier fun τ σ ↦ τ ∈ niceSubNames P S ∧ σ = pullNice emb S τ := by
  obtain ⟨cg₁, hcg₁m, hcg₁⟩ := exists_check_graph_on P hSm
  obtain ⟨cg₂, hcg₂m, hcg₂⟩ := exists_check_graph_on Q hSm
  have hPm := P.P_mem; have hQm := Q.P_mem; have him := emb.fn_mem
  have hdm := dom_mem (check_mem Q.one_mem hSm)
  have hnn := niceSubNames_mem P hSm
  have h : Definable2 M.carrier fun τ σ ↦
      τ ∈ niceSubNames P S ∧ ∀ z ∈ M.carrier, z ∈ σ ↔
        z ∈ ZFSet.prod (dom (check Q.one S)) Q.P ∧
        ∃ w ∈ S, ∃ c₁ ∈ M.carrier, ZFSet.pair w c₁ ∈ cg₁ ∧
        ∃ c₂ ∈ M.carrier, ZFSet.pair w c₂ ∈ cg₂ ∧
        ∃ p ∈ P.P, ZFSet.pair c₁ p ∈ τ ∧
        ∃ q ∈ Q.P, ZFSet.pair p q ∈ emb.fn ∧ z = ZFSet.pair c₂ q := by
    have _ := prod_mem hdm hQm
    zfdef
  exact h.of_iff fun ρ hρ ↦ and_congr_right fun hτ ↦ by
    have hτm := TransitiveModel.trans hnn hτ
    have hpm := pullNice_mem emb hSm hτm
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ M.carrier
      · refine (hall z hz).trans ?_
        simp only [pullNice, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun w ↦ and_congr_right fun hw ↦ ?_
        constructor
        · rintro ⟨c₁, _, hc₁, c₂, _, hc₂, p, hp, hmem, q, _, hpq, rfl⟩
          have h1 := (hcg₁ w hw).2 c₁ hc₁
          have h2 := (hcg₂ w hw).2 c₂ hc₂
          have h3 := (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) hpq).symm
          subst h1; subst h2; subst h3
          exact ⟨p, hp, hmem, rfl⟩
        · rintro ⟨p, hp, hmem, rfl⟩
          exact ⟨check P.one w, check_mem P.one_mem (TransitiveModel.trans hSm hw), (hcg₁ w hw).1,
            check Q.one w, check_mem Q.one_mem (TransitiveModel.trans hSm hw), (hcg₂ w hw).1,
            p, hp, hmem, apply emb.fn p, emb.apply_mem_P hp,
            pair_apply_mem (isFunction_of_isFunc emb.isFunc)
              ((dom_eq_of_isFunc emb.isFunc).symm ▸ hp), rfl⟩
      · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hz (TransitiveModel.trans hpm h1)).elim⟩
    · intro he z _; rw [he]; simp only [pullNice, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ exists_congr fun w ↦ and_congr_right fun hw ↦ ?_
      constructor
      · rintro ⟨p, hp, hmem, rfl⟩
        exact ⟨check P.one w, check_mem P.one_mem (TransitiveModel.trans hSm hw), (hcg₁ w hw).1,
          check Q.one w, check_mem Q.one_mem (TransitiveModel.trans hSm hw), (hcg₂ w hw).1,
          p, hp, hmem, apply emb.fn p, emb.apply_mem_P hp,
          pair_apply_mem (isFunction_of_isFunc emb.isFunc)
            ((dom_eq_of_isFunc emb.isFunc).symm ▸ hp), rfl⟩
      · rintro ⟨c₁, _, hc₁, c₂, _, hc₂, p, hp, hmem, q, _, hpq, rfl⟩
        have h1 := (hcg₁ w hw).2 c₁ hc₁
        have h2 := (hcg₂ w hw).2 c₂ hc₂
        have h3 := (apply_eq_of_mem (isFunction_of_isFunc emb.isFunc) hpq).symm
        subst h1; subst h2; subst h3
        exact ⟨p, hp, hmem, rfl⟩

/-- Helper: `roClose` forcing `BoolEval` of a pulled nice Cantor code name against `y_name`. -/
def fanCodeCond (T : ReadTupleTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (M.extend (T.order n)
          ((strongCompleteEmbed T.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T.toStrongThetaTower n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t)
    (n k : ℕ) (C_fp : ZFSet.{u}) : ZFSet.{u} :=
  let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
  let emb := Classical.choose
    (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
      (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
      (hext n k))
  let zn_fp := pullName (FP (n + k)) (T.order (n + k))
    (fanFstGraph (T.order (n + k)) (U (n + k))) (T.z_name (n + k))
  let y_name := dropFirstCantorName (FP (n + k)) n k zn_fp
  let C_pull := pullNice emb (codeBase (zfNat k)) C_fp
  let φ_be := Classical.choose boolEval_uniform.{u}
  roClose (FP (n + k)) (ZFSet.sep (fun q ↦ Forces (FP (n + k)) φ_be q
    (fun j ↦ if j = 0 then C_pull else if j = 1 then y_name else ∅)) (FP (n + k)).P)

private theorem fanCodeCond_spec (T : ReadTupleTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (M.extend (T.order n)
          ((strongCompleteEmbed T.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T.toStrongThetaTower n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t)
    (n k : ℕ) {C_fp : ZFSet.{u}}
    (hCfpm : C_fp ∈ M.carrier) :
    let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
    let emb := Classical.choose
      (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
    let zn_fp := pullName (FP (n + k)) (T.order (n + k))
      (fanFstGraph (T.order (n + k)) (U (n + k))) (T.z_name (n + k))
    let y_name := dropFirstCantorName (FP (n + k)) n k zn_fp
    let C_pull := pullNice emb (codeBase (zfNat k)) C_fp
    let r := fanCodeCond T U hUn hfam hext n k C_fp
    r ∈ M.carrier ∧ r ⊆ (FP (n + k)).P ∧ IsRegular (FP (n + k)) r ∧
    r = evalRO (FP (n + k)) (fun G ↦
      ∀ hG : IsGeneric (FP (n + k)) G,
        BoolEval (M.extend (FP (n + k)) hG).carrier (val G C_pull) (val G y_name)) := by
  intro FP emb zn_fp y_name C_pull r
  have hzn_fp : Name (FP (n + k)) zn_fp :=
    ⟨pullName_mem (hasProjection_fanFst (hUn (n + k)) (hfam (n + k))) (T.z_isName (n + k)).mem,
     isName_pullName _ _ _ (T.z_isName (n + k)).isName⟩
  obtain ⟨hy_name, -⟩ := dropFirstCantorName_spec (FP (n + k)) hzn_fp n k
  have hCpull_m : C_pull ∈ M.carrier := pullNice_mem emb (codeBase_mem_fsf k) hCfpm
  have hCpull_N : IsName (FP (n + k)).P C_pull := pullNice_isName emb
  let ρ_be : ℕ → ZFSet.{u} := fun
    | 0 => C_pull
    | 1 => y_name
    | _ => ∅
  have hρbe_m : ∀ j, ρ_be j ∈ M.carrier := fun
    | 0 => hCpull_m
    | 1 => hy_name.mem
    | _ + 2 => empty_mem M.carrier
  have hρbe_N : ∀ j, IsName (FP (n + k)).P (ρ_be j) := fun j ↦
    match j with
    | 0 => hCpull_N
    | 1 => hy_name.isName
    | _ + 2 => isName_empty (FP (n + k)).P
  let φ_be := Classical.choose boolEval_uniform.{u}
  have hφ_be := Classical.choose_spec boolEval_uniform.{u}
  let S := ZFSet.sep (fun q ↦ Forces (FP (n + k)) φ_be q ρ_be) (FP (n + k)).P
  have hρ_eq : (fun j ↦ if j = 0 then C_pull else if j = 1 then y_name else ∅) = ρ_be := by
    funext j; match j with | 0 => simp [ρ_be] | 1 => simp [ρ_be] | m + 2 => simp [ρ_be]
  have hSm : S ∈ M.carrier := by
    have hdef_f := definable3_forces_two (FP (n + k)) φ_be 0 (fun _ ↦ ∅)
      (fun _ ↦ empty_mem M.carrier)
    have h1 : Definable1 M.carrier fun q ↦
        Forces (FP (n + k)) φ_be q ρ_be :=
      (((hdef_f.reindex fun | 0 => 2 | 1 => 1 | 2 => 0 | j + 3 => j + 3).spec
        hy_name.mem).spec hCpull_m).of_iff fun ρ _ ↦ by
        have h3 : (fun i ↦ if i = 0 then C_pull else if i = 1 then y_name
            else if i < 0 + 2 then ∅ else ∅) = ρ_be := by
          funext j; match j with | 0 => simp [ρ_be] | 1 => simp [ρ_be] | m + 2 => simp [ρ_be]
        simp only [Function.comp_apply, envCons]
        exact Iff.of_eq (congrArg (Forces (FP (n + k)) φ_be (ρ 0)) h3)
    exact sep_mem_of_definable h1 (FP (n + k)).P_mem
  have hSeq : S = evalSet (FP (n + k)) (fun G ↦
      ∀ hG : IsGeneric (FP (n + k)) G,
        BoolEval (M.extend (FP (n + k)) hG).carrier (val G C_pull) (val G y_name)) := by
    ext q; simp only [S, ZFSet.mem_sep, mem_evalSet]
    refine and_congr_right fun hq ↦ ?_
    rw [forces_iff_forall_generic M (FP (n + k)) φ_be hq hρbe_m hρbe_N]
    refine forall_congr' fun G ↦ forall_congr' fun hG ↦ imp_congr_right fun _ ↦ ?_
    have hiff := hφ_be (M.extend (FP (n + k)) hG).carrier (val G ∘ ρ_be)
      fun j ↦ ⟨ρ_be j, hρbe_m j, hρbe_N j, rfl⟩
    exact ⟨fun hr _ ↦ hiff.mp hr, fun hall ↦ hiff.mpr (hall hG)⟩
  have hreq : r = roClose (FP (n + k)) S := by
    change roClose (FP (n + k)) (ZFSet.sep (fun q ↦ Forces (FP (n + k)) φ_be q
      (fun j ↦ if j = 0 then C_pull else if j = 1 then y_name else ∅)) (FP (n + k)).P) = _
    rw [hρ_eq]
  refine ⟨by rw [hreq]; exact roClose_mem hSm, by rw [hreq]; exact roClose_sub,
    by rw [hreq]; exact roClose_regular, by rw [hreq, hSeq]; rfl⟩

private theorem val_zn_fp_eq (T : ReadTupleTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (m : ℕ) {H_raw : Set ZFSet.{u}}
    (hH_raw : IsGeneric (fanProdPoset (T.order m) (U m) (hUn m) (hfam m)) H_raw) :
    let FP := fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
    let zn_fp := pullName FP (T.order m) (fanFstGraph (T.order m) (U m)) (T.z_name m)
    val H_raw zn_fp = val (fanFst (T.order m) H_raw) (T.z_name m) := by
  intro FP zn_fp
  have h1 := val_pullName (g₀ := fanFstGraph (T.order m) (U m)) hH_raw (T.z_isName m).isName
  rwa [projImage_fanFst_eq_fanFst (hUn m) (hfam m) hH_raw] at h1

/-! ### 2. `fan_hcode_nonpos_ro` -/

set_option linter.longDeclaration false in
/-- `hcode_nonpos` for `roFanTower`. -/
theorem fan_hcode_nonpos_ro (T : ReadTupleTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (M.extend (T.order n)
          ((strongCompleteEmbed T.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T.toStrongThetaTower n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t)
    (hLim : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn n).value hG) (hfam n G hG)) X (zfNat k))
    (hz_X : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      val G (T.z_name n) ∈ tuples (M.extend (T.order n) hG).carrier
        (cantorRealsIn (M.extend (T.order n) hG).carrier) (zfNat n))
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        ∀ C' D', C' ∈ (M.extend (T.order n) hG₀).carrier →
          HasEval (M.extend (T.order n) hG₀).carrier X (zfNat k) C' D' →
          ¬ Positive (M.extend (T.order n) hG₀).carrier X (zfNat k) D' →
          ¬ evalCodeOn (M.extend (T.order (n + k)) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        LargeTransfer (M.extend (T.order n) hG₀).carrier
          (M.extend (T.order (n + k)) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          X y k)
    (n k : ℕ)
    (H₀ : Set ZFSet.{u})
    (hH₀ : IsGeneric (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) H₀)
    (C B : ZFSet.{u})
    (hCm : C ∈ (M.extend (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) hH₀).carrier)
    (hCB : HasEval
      (M.extend (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) hH₀).carrier
      X (zfNat k) C B)
    (hnp : ¬ Positive
      (M.extend (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) hH₀).carrier
      X (zfNat k) B)
    (H₁ : Set ZFSet.{u})
    (hH₁ : IsGeneric (roPoset (fanProdPoset (T.order (n + k)) (U (n + k))
      (hUn (n + k)) (hfam (n + k)))) H₁)
    (hproj : projImage
      (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n)))
      (roProjGraph (Classical.choose
        (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
          (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
          (hext n k)))) H₁ = H₀) :
    ¬ evalCodeOn
      (M.extend (roPoset (fanProdPoset (T.order (n + k)) (U (n + k))
        (hUn (n + k)) (hfam (n + k)))) hH₁).carrier k C
      (dropFirst n k (val H₁
        (fanLiftName (T.order (n + k)) (U (n + k)) (hUn (n + k)) (hfam (n + k))
          (T.z_name (n + k))))) := by
  let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
  let i_nk := strongCompleteEmbed T.toStrongThetaTower n k
  let emb := Classical.choose
    (fanProd_complete_embed_spec i_nk
      (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
      (hext n k))
  let hemb : emb.fn = fanEmbedFn i_nk (U n) (U (n + k)) :=
    Classical.choose_spec
      (fanProd_complete_embed_spec i_nk
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
  let H₀_raw := roPreFilter (FP n) H₀
  let H₁_raw := roPreFilter (FP (n + k)) H₁
  let hH₀_spec := roPreFilter_generic hH₀
  let hH₁_spec := roPreFilter_generic hH₁
  have hH₀_raw : IsGeneric (FP n) H₀_raw := hH₀_spec.choose
  have hH₁_raw : IsGeneric (FP (n + k)) H₁_raw := hH₁_spec.choose
  have hW₀_eq : (M.extend (roPoset (FP n)) hH₀).carrier =
      (M.extend (FP n) hH₀_raw).carrier := hH₀_spec.choose_spec.2.symm
  have hW₁_eq : (M.extend (roPoset (FP (n + k))) hH₁).carrier =
      (M.extend (FP (n + k)) hH₁_raw).carrier := hH₁_spec.choose_spec.2.symm
  have hpre_raw : emb.preimage H₁_raw = H₀_raw := emb_preimage_eq_of_roProj emb hH₀ hH₁ hproj
  let G₀ := fanFst (T.order n) H₀_raw
  let hG₀ := fanProd_fst_generic hH₀_raw
  let K₀ := fanSnd (T.order n) (U n) (hUn n) (hfam n) H₀_raw hH₀_raw
  let hK₀ := fanProd_snd_generic hH₀_raw
  let G₁ := fanFst (T.order (n + k)) H₁_raw
  let hG₁ := fanProd_fst_generic hH₁_raw
  let K₁ := fanSnd (T.order (n + k)) (U (n + k)) (hUn (n + k)) (hfam (n + k)) H₁_raw hH₁_raw
  let hK₁ := fanProd_snd_generic hH₁_raw
  have hpre_G : i_nk.preimage G₁ = G₀ := by
    have h1 := fanProd_fst_preimage i_nk emb hemb hH₁_raw
    rw [hpre_raw] at h1; exact h1.symm
  have hproj_G : projImage (T.order n) (T.forget n k) G₁ = G₀ :=
    (strong_preimage_eq_projImage T.toStrongThetaTower n k G₁ hG₁).symm.trans hpre_G
  have hbr_eq : branch K₁ = branch K₀ := by
    have h1 := fan_branch_eq_of_emb i_nk emb hemb hH₁_raw
    have hcast_br : ∀ {H' H'' : Set ZFSet.{u}} (h : H' = H'')
        (h1 : IsGeneric (FP n) H') (h2 : IsGeneric (FP n) H''),
        branch (fanSnd (T.order n) (U n) (hUn n) (hfam n) H' h1) =
        branch (fanSnd (T.order n) (U n) (hUn n) (hfam n) H'' h2) := by
      intro H' H'' h h1 h2; subst h; rfl
    exact h1.trans (hcast_br hpre_raw (emb.preimage_isGeneric hH₁_raw) hH₀_raw)
  have hsub_M₀M₁ :
      (M.extend (T.order n) hG₀).carrier ⊆ (M.extend (T.order (n + k)) hG₁).carrier := by
    have h1 := projImage_ext_sub (T.proj n k) hG₁
    have hGeq : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
        (h1 : IsGeneric (T.order n) G') (h2 : IsGeneric (T.order n) G''),
        (M.extend (T.order n) h1).carrier = (M.extend (T.order n) h2).carrier := by
      intro G' G'' h h1 h2; subst h; rfl
    rwa [hGeq hproj_G _ hG₀] at h1
  have hW₁_sub : (M.extend (T.order (n + k)) hG₁).carrier ⊆
      (M.extend (roPoset (FP (n + k))) hH₁).carrier := by
    rw [hW₁_eq, fanProd_extension hH₁_raw]
    exact subset_genericExtension _ hK₁.one_mem
  have hK₀_sub : ((M.extend (T.order n) hG₀).extend
      (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀)).poset hK₀).carrier ⊆
      (M.extend (roPoset (FP (n + k))) hH₁).carrier := by
    rw [← fanProd_extension hH₀_raw, ← hW₀_eq]
    have h1 := projImage_ext_sub (hasProjection_roProj emb) hH₁
    have hGeq : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
        (h1 : IsGeneric (roPoset (FP n)) G') (h2 : IsGeneric (roPoset (FP n)) G''),
        (M.extend (roPoset (FP n)) h1).carrier = (M.extend (roPoset (FP n)) h2).carrier := by
      intro G' G'' h h1 h2; subst h; rfl
    rwa [hGeq hproj _ hH₀] at h1
  have hM₀_sub : M.carrier ⊆ (M.extend (T.order n) hG₀).carrier :=
    subset_genericExtension _ hG₀.one_mem
  have hy_X : dropFirst n k (val G₁ (T.z_name (n + k))) ∈
      tuples (M.extend (T.order (n + k)) hG₁).carrier
        (cantorRealsIn (M.extend (T.order (n + k)) hG₁).carrier) (zfNat k) :=
    dropFirst_mem_tuples cantorRealsIn_mem (hz_X (n + k) G₁ hG₁)
  have hM₀K₀_eq : (M.extend (roPoset (FP n)) hH₀).carrier =
      ((M.extend (T.order n) hG₀).extend
        (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀)).poset hK₀).carrier :=
    hW₀_eq.trans (fanProd_extension hH₀_raw)
  have hcast_in : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ →
      (C ∈ W₁ ∧ HasEval W₁ X (zfNat k) C B ∧ ¬ Positive W₁ X (zfNat k) B) →
      (C ∈ W₂ ∧ HasEval W₂ X (zfNat k) C B ∧ ¬ Positive W₂ X (zfNat k) B) := by
    intro W₁ W₂ _ _ h; subst h; exact id
  obtain ⟨hCm', hCB', hnp'⟩ := hcast_in hM₀K₀_eq ⟨hCm, hCB, hnp⟩
  rw [val_fanLiftName (hUn (n + k)) (hfam (n + k)) hH₁ (T.z_isName (n + k)).isName]
  exact fan_hcode_nonpos hK₀ hK₁ hbr_eq hsub_M₀M₁ hW₁_sub hK₀_sub
    (hM₀_sub T.X_mem) (T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hM₀_sub))
    (T.traceCCC hG₀) (hLim n G₀ hG₀ k)
    (fun hk ↦ htr n k hk G₀ hG₀ G₁ hG₁ hproj_G) hy_X
    (hnonpos_g n k G₀ hG₀ G₁ hG₁ hproj_G) hCm' hCB' hnp'

/-! ### 3. `fan_hcode_pos_of_nice` & `fan_hcode_pos` -/

set_option linter.longDeclaration false in
/-- Given any nice `FP n`-name `C_fp` evaluating in `M[H₀]` to a positive
Cantor code of arity `k > 0`, `fanCodeCond T U hUn hfam hext n k C_fp` lies in
`quotientCarrier` and forces `evalCodeOn k C y`. -/
theorem fan_hcode_pos_of_nice (T : ReadTupleTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (M.extend (T.order n)
          ((strongCompleteEmbed T.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T.toStrongThetaTower n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t)
    (hLim : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn n).value hG) (hfam n G hG)) X (zfNat k))
    (hz_X : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      val G (T.z_name n) ∈ tuples (M.extend (T.order n) hG).carrier
        (cantorRealsIn (M.extend (T.order n) hG).carrier) (zfNat n))
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        ∀ C' D', C' ∈ (M.extend (T.order n) hG₀).carrier →
          HasEval (M.extend (T.order n) hG₀).carrier X (zfNat k) C' D' →
          ¬ Positive (M.extend (T.order n) hG₀).carrier X (zfNat k) D' →
          ¬ evalCodeOn (M.extend (T.order (n + k)) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        LargeTransfer (M.extend (T.order n) hG₀).carrier
          (M.extend (T.order (n + k)) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          X y k)
    {n k : ℕ} (hk : 0 < k)
    (H₀ : Set ZFSet.{u})
    (hH₀ : IsGeneric (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) H₀)
    {C_fp B : ZFSet.{u}}
    (hCfp_nice : C_fp ∈ niceSubNames
      (fanProdPoset (T.order n) (U n) (hUn n) (hfam n)) (codeBase (zfNat k)))
    (hCB : HasEval
      (M.extend (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) hH₀).carrier
      X (zfNat k) (val (roPreFilter (fanProdPoset (T.order n) (U n) (hUn n) (hfam n)) H₀) C_fp) B)
    (hpos : Positive
      (M.extend (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) hH₀).carrier
      X (zfNat k) B) :
    let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
    let emb := Classical.choose
      (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
    let r := fanCodeCond T U hUn hfam hext n k C_fp
    r ∈ quotientCarrier (roPoset (FP n)) (roPoset (FP (n + k))) (roProjGraph emb) H₀ ∧
    ∀ H₁, ∀ hH₁ : IsGeneric (roPoset (FP (n + k))) H₁, r ∈ H₁ →
      projImage (roPoset (FP n)) (roProjGraph emb) H₁ = H₀ →
      evalCodeOn (M.extend (roPoset (FP (n + k))) hH₁).carrier k
        (val (roPreFilter (FP n) H₀) C_fp)
        (dropFirst n k (val H₁
          (fanLiftName (T.order (n + k)) (U (n + k)) (hUn (n + k)) (hfam (n + k))
            (T.z_name (n + k))))) := by
  intro FP emb r
  let W₀ := (M.extend (roPoset (FP n)) hH₀).carrier
  have hsub₀ : M.carrier ⊆ W₀ := subset_genericExtension (roPoset (FP n)) hH₀.one_mem
  have hX₀ : X ∈ W₀ := hsub₀ T.X_mem
  have hXsub₀ : X ⊆ cantorRealsIn W₀ :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hsub₀)
  have hcbm : codeBase.{u} (zfNat k) ∈ M.carrier := codeBase_mem_fsf k
  obtain ⟨hCfpm, hCfpN⟩ := isName_of_mem_niceSubNames hcbm hCfp_nice
  let hH₀_raw := roPreFilter_generic hH₀
  have hH₀_raw_gen : IsGeneric (FP n) (roPreFilter (FP n) H₀) := hH₀_raw.choose
  have hW₀_eq : W₀ = (M.extend (FP n) hH₀_raw_gen).carrier := hH₀_raw.choose_spec.2.symm
  let C := val (roPreFilter (FP n) H₀) C_fp
  have hCm : C ∈ W₀ := hW₀_eq ▸ ⟨C_fp, hCfpm, hCfpN, rfl⟩
  obtain ⟨Bc, hBcm, hCBc, hBceq⟩ := hasEval_to_cantor hX₀ hXsub₀ hCm hCB
  let zn_fp := pullName (FP (n + k)) (T.order (n + k))
    (fanFstGraph (T.order (n + k)) (U (n + k))) (T.z_name (n + k))
  have hzn_fp : Name (FP (n + k)) zn_fp :=
    ⟨pullName_mem (hasProjection_fanFst (hUn (n + k)) (hfam (n + k))) (T.z_isName (n + k)).mem,
     isName_pullName _ _ _ (T.z_isName (n + k)).isName⟩
  let y_name := dropFirstCantorName (FP (n + k)) n k zn_fp
  obtain ⟨hy_name, hy_val⟩ := dropFirstCantorName_spec (FP (n + k)) hzn_fp n k
  let C_pull := pullNice emb (codeBase (zfNat k)) C_fp
  have hCpull_m : C_pull ∈ M.carrier := pullNice_mem emb hcbm hCfpm
  have hCpull_N : IsName (FP (n + k)).P C_pull := pullNice_isName emb
  obtain ⟨hrm, hrsub, hrreg, hr_eq⟩ :=
    fanCodeCond_spec T U hUn hfam hext n k hCfpm
  let ρ_be : ℕ → ZFSet.{u} := fun
    | 0 => C_pull
    | 1 => y_name
    | _ => ∅
  have hρbe_m : ∀ j, ρ_be j ∈ M.carrier := fun
    | 0 => hCpull_m
    | 1 => hy_name.mem
    | _ + 2 => empty_mem M.carrier
  have hρbe_N : ∀ j, IsName (FP (n + k)).P (ρ_be j) := fun
    | 0 => hCpull_N
    | 1 => hy_name.isName
    | _ + 2 => isName_empty (FP (n + k)).P
  -- Build `A₀` via `exists_roClose_forced` on `posCode_uniform`.
  let ρ_pc : ℕ → ZFSet.{u} := fun
    | 0 => C_fp
    | 1 => check (FP n).one X
    | 2 => check (FP n).one (zfNat k)
    | _ => ∅
  have hρpc_m : ∀ j, ρ_pc j ∈ M.carrier := fun
    | 0 => hCfpm
    | 1 => check_mem (FP n).one_mem T.X_mem
    | 2 => check_mem (FP n).one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
    | _ + 3 => empty_mem M.carrier
  have hρpc_N : ∀ j, IsName (FP n).P (ρ_pc j) := fun
    | 0 => hCfpN
    | 1 => isName_check (FP n).one_mem_P X
    | 2 => isName_check (FP n).one_mem_P (zfNat k)
    | _ + 3 => isName_empty (FP n).P
  obtain ⟨A₀, hA₀m, hA₀sub, hA₀reg, hA₀_eq⟩ := exists_roClose_forced (FP n)
    posCode_uniform hρpc_m hρpc_N
  -- Show `A₀ ∈ H₀`.
  have hpos_C_raw : PosCode (M.extend (FP n) hH₀_raw_gen).carrier C X (zfNat k) := by
    have hcast_pc : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
        W₁ = W₂ → PosCode W₁ C X (zfNat k) → PosCode W₂ C X (zfNat k) := by
      intro W₁ W₂ _ _ h; subst h; exact id
    exact hcast_pc hW₀_eq ((posCode_iff hCm hX₀ hXsub₀).mpr ⟨Bc, hBcm, hCBc, hBceq.symm ▸ hpos⟩)
  obtain ⟨φ_pc, hφ_pc⟩ := posCode_uniform.{u}
  have hpc_true : Realize (M.extend (FP n) hH₀_raw_gen).carrier φ_pc
      (val (roPreFilter (FP n) H₀) ∘ ρ_pc) :=
    (hφ_pc (M.extend (FP n) hH₀_raw_gen).carrier (val (roPreFilter (FP n) H₀) ∘ ρ_pc)
      fun j ↦ ⟨ρ_pc j, hρpc_m j, hρpc_N j, rfl⟩).mpr (by
      simpa only [Function.comp_apply, ρ_pc, val_check hH₀_raw_gen.one_mem] using hpos_C_raw)
  obtain ⟨q₀, hq₀H, hq₀f⟩ := (truth_lemma hH₀_raw_gen φ_pc hρpc_m hρpc_N).mp hpc_true
  have hq₀A₀ : q₀ ∈ A₀ := by
    rw [hA₀_eq]
    refine mem_roClose.mpr ⟨hH₀_raw_gen.subset hq₀H, fun q' hq' hq'q ↦
      ⟨q₀, ZFSet.mem_sep.mpr ⟨hH₀_raw_gen.subset hq₀H, fun G' hG' hq₀G ↦ ?_⟩,
        q', hq', (FP n).le_refl q' hq', hq'q⟩⟩
    have htr' := (truth_lemma hG' φ_pc hρpc_m hρpc_N).mpr ⟨q₀, hq₀G, hq₀f⟩
    simpa only [Function.comp_apply, ρ_pc, val_check hG'.one_mem] using
      (hφ_pc (M.extend (FP n) hG').carrier (val G' ∘ ρ_pc)
        fun j ↦ ⟨ρ_pc j, hρpc_m j, hρpc_N j, rfl⟩).mp htr'
  have hA₀_ro : A₀ ∈ roCarrier (FP n) :=
    mem_roCarrier.mpr ⟨hA₀m, hA₀sub, fun he ↦ ZFSet.notMem_empty q₀ (he ▸ hq₀A₀), hA₀reg⟩
  have hA₀_in_H₀ : A₀ ∈ H₀ := (ro_eq_of_mem_roFilter hH₀ hA₀_ro).mpr ⟨q₀, hq₀H, hq₀A₀⟩
  -- Show `A₀ ⊆ roProjFn emb r` using `exists_generic_hitting_code`!
  have hA₀_sub_proj : A₀ ⊆ roProjFn emb r := by
    intro q' hq'
    have hq'P := hA₀sub hq'
    refine (mem_roProjFn emb).mpr ⟨hq'P, fun q'' hq'' hq''q' ↦ ?_⟩
    have hq''A₀ : q'' ∈ A₀ := hA₀reg.down hq' hq'' hq''q'
    have hq''_ev : q'' ∈ evalRO (FP n) (fun H' ↦
        ∀ hH' : IsGeneric (FP n) H',
          PosCode (M.extend (FP n) hH').carrier (val H' C_fp) X (zfNat k)) := by
      rw [hA₀_eq] at hq''A₀
      obtain ⟨h1, h2⟩ := mem_roClose.mp hq''A₀
      refine mem_roClose.mpr ⟨h1, fun u hu huq ↦ ?_⟩
      obtain ⟨a, ha, r₀, hr₀, hru, hra⟩ := h2 u hu huq
      exact ⟨a, mem_evalSet.mpr ⟨(ZFSet.mem_sep.mp ha).1, fun G' hG' haG _ ↦ by
        simpa only [Function.comp_apply, ρ_pc, val_check hG'.one_mem] using
          (ZFSet.mem_sep.mp ha).2 G' hG' haG⟩, r₀, hr₀, hru, hra⟩
    obtain ⟨H₁_raw, hH₁_raw, hemb_in, hev_in⟩ :=
      exists_generic_hitting_code T U hUn hfam hext hLim hz_X hnonpos_g htr hk hCfp_nice hq''_ev
    have hval_pull : val H₁_raw C_pull = val (emb.preimage H₁_raw) C_fp :=
      val_pullNice emb hcbm hCfp_nice hH₁_raw
    have hval_zn : val H₁_raw zn_fp = val (fanFst (T.order (n + k)) H₁_raw) (T.z_name (n + k)) :=
      val_zn_fp_eq T U hUn hfam (n + k) hH₁_raw
    have hzn_tup : val H₁_raw zn_fp ∈ tuples (M.extend (FP (n + k)) hH₁_raw).carrier
        (cantorRealsIn (M.extend (FP (n + k)) hH₁_raw).carrier) (zfNat (n + k)) := by
      rw [hval_zn]
      have hsub_f : (M.extend (T.order (n + k)) (fanProd_fst_generic hH₁_raw)).carrier ⊆
          (M.extend (FP (n + k)) hH₁_raw).carrier := by
        rw [fanProd_extension hH₁_raw]
        exact subset_genericExtension _ (fanProd_snd_generic hH₁_raw).one_mem
      exact cantor_tuples_sub hsub_f (n + k)
        (T.z_mem_tuples (n + k) _ (fanProd_fst_generic hH₁_raw))
    have hval_y : val H₁_raw y_name =
        dropFirst n k (val (fanFst (T.order (n + k)) H₁_raw) (T.z_name (n + k))) := by
      rw [hy_val H₁_raw hH₁_raw hzn_tup, hval_zn]
    have hy_tup_c : dropFirst n k (val H₁_raw zn_fp) ∈
        tuples (M.extend (FP (n + k)) hH₁_raw).carrier
          (cantorRealsIn (M.extend (FP (n + k)) hH₁_raw).carrier) (zfNat k) :=
      dropFirst_mem_tuples_fsf
        (cantorRealsIn_mem (M := (M.extend (FP (n + k)) hH₁_raw).carrier)) hzn_tup
    have hbe_true : BoolEval (M.extend (FP (n + k)) hH₁_raw).carrier
        (val H₁_raw C_pull) (val H₁_raw y_name) := by
      rw [hval_pull, hval_y]
      rw [hval_zn] at hy_tup_c
      exact (boolEval_iff_evalCodeOn hev_in.choose_spec.2.1 hy_tup_c).mpr hev_in
    let φ_be := Classical.choose boolEval_uniform.{u}
    have hφ_be := Classical.choose_spec boolEval_uniform.{u}
    obtain ⟨b, hbH, hbf⟩ := (truth_lemma hH₁_raw φ_be hρbe_m hρbe_N).mp
      ((hφ_be (M.extend (FP (n + k)) hH₁_raw).carrier (val H₁_raw ∘ ρ_be)
        fun j ↦ ⟨ρ_be j, hρbe_m j, hρbe_N j, rfl⟩).mpr hbe_true)
    have hbr : b ∈ r := by
      dsimp only [r]
      rw [hr_eq]
      refine mem_roClose.mpr ⟨hH₁_raw.subset hbH, fun u hu hub ↦
        ⟨u, mem_evalSet.mpr ⟨hu, fun G' hG' huG' _ ↦ ?_⟩,
          u, hu, (FP (n + k)).le_refl u hu, (FP (n + k)).le_refl u hu⟩⟩
      have htr' := (truth_lemma hG' φ_be hρbe_m hρbe_N).mpr
        ⟨b, hG'.upward huG' (hH₁_raw.subset hbH) hub, hbf⟩
      exact (hφ_be (M.extend (FP (n + k)) hG').carrier (val G' ∘ ρ_be)
        fun j ↦ ⟨ρ_be j, hρbe_m j, hρbe_N j, rfl⟩).mp htr'
    obtain ⟨u, huH, hub, huq⟩ := hH₁_raw.directed hbH hemb_in
    exact ⟨b, hbr, u, hH₁_raw.subset huH, huq, hub⟩
  have hr_ne : r ≠ ∅ := by
    obtain ⟨_, hq₀_p⟩ := (mem_roProjFn emb).mp (hA₀_sub_proj hq₀A₀)
    obtain ⟨b, hb, -⟩ := hq₀_p q₀ (hA₀sub hq₀A₀) ((FP n).le_refl q₀ (hA₀sub hq₀A₀))
    exact fun he ↦ ZFSet.notMem_empty b (he ▸ hb)
  have hr_ro : r ∈ roCarrier (FP (n + k)) :=
    mem_roCarrier.mpr ⟨hrm, hrsub, hr_ne, hrreg⟩
  have hr_in_q : r ∈ quotientCarrier (roPoset (FP n)) (roPoset (FP (n + k)))
      (roProjGraph emb) H₀ := by
    refine (mem_quotientCarrier (hπ := hasProjection_roProj emb) hH₀).mpr ⟨hr_ro, ?_⟩
    rw [roProjGraph_apply emb hr_ro]
    exact hH₀.upward hA₀_in_H₀ (roProjFn_mem_ro emb hr_ro)
      (roPoset_le.mpr ⟨hA₀_ro, roProjFn_mem_ro emb hr_ro, hA₀_sub_proj⟩)
  refine ⟨hr_in_q, fun H₁ hH₁ hrH₁ hproj ↦ ?_⟩
  let hH₁_raw := roPreFilter_generic hH₁
  have hH₁_raw_gen : IsGeneric (FP (n + k)) (roPreFilter (FP (n + k)) H₁) := hH₁_raw.choose
  have hW₁_eq : (M.extend (roPoset (FP (n + k))) hH₁).carrier =
      (M.extend (FP (n + k)) hH₁_raw_gen).carrier := hH₁_raw.choose_spec.2.symm
  obtain ⟨b, hbH₁, hbr⟩ := (ro_eq_of_mem_roFilter hH₁ hr_ro).mp hrH₁
  let φ_be := Classical.choose boolEval_uniform.{u}
  have hφ_be := Classical.choose_spec boolEval_uniform.{u}
  have hbe : BoolEval (M.extend (FP (n + k)) hH₁_raw_gen).carrier
      (val (roPreFilter (FP (n + k)) H₁) C_pull) (val (roPreFilter (FP (n + k)) H₁) y_name) := by
    let D_be := ZFSet.sep (fun u ↦
      ¬ (FP (n + k)).Compat u b ∨
        ∃ a ∈ ZFSet.sep (fun q ↦ Forces (FP (n + k)) φ_be q
          (fun j ↦ if j < φ_be.freeBound then ρ_be j else ∅)) (FP (n + k)).P,
          (FP (n + k)).Le u a) (FP (n + k)).P
    have hDbem : D_be ∈ M.carrier := by
      have hPm := (FP (n + k)).P_mem; have hlm := (FP (n + k)).le_mem
      have hbm := TransitiveModel.trans hPm (hH₁_raw_gen.subset hbH₁)
      have hSm : ZFSet.sep (fun q ↦ Forces (FP (n + k)) φ_be q
          (fun j ↦ if j < φ_be.freeBound then ρ_be j else ∅)) (FP (n + k)).P ∈ M.carrier :=
        sep_mem_of_definable (definable_forces_fin (FP (n + k)) φ_be φ_be.freeBound ρ_be hρbe_m) hPm
      have hcomp : Definable1 M.carrier fun u ↦ (FP (n + k)).Compat u b := by
        have h : Definable1 M.carrier fun u ↦
            ∃ w ∈ (FP (n + k)).P, (FP (n + k)).Le w u ∧ (FP (n + k)).Le w b := by
          zfdef [CapturePatterns.le_def (FP (n + k))]
        exact h
      exact sep_mem_of_definable (by zfdef [hcomp, CapturePatterns.le_def (FP (n + k))]) hPm
    have hDbed : (FP (n + k)).IsDense D_be := fun u hu ↦ by
      by_cases hc : (FP (n + k)).Compat u b
      · obtain ⟨w, hw, hwu, hwb⟩ := hc
        dsimp only [r] at hbr
        rw [hr_eq] at hbr
        obtain ⟨a, ha, v, hv, hvw, hva⟩ := (mem_roClose.mp hbr).2 w hw hwb
        have hfa : Forces (FP (n + k)) φ_be a
            (fun j ↦ if j < φ_be.freeBound then ρ_be j else ∅) := by
          rw [forces_congr_freeBound (FP (n + k)) φ_be (mem_evalSet.mp ha).1
            (fun j ↦ by split <;> [exact hρbe_m j; exact empty_mem M.carrier])
            (fun j ↦ by split <;> [exact hρbe_N j; exact isName_empty (FP (n + k)).P])
            hρbe_m hρbe_N (fun j hj ↦ ite_eq_left hj)]
          rw [forces_iff_forall_generic M (FP (n + k)) φ_be (mem_evalSet.mp ha).1 hρbe_m hρbe_N]
          exact fun G' hG' haG ↦ (hφ_be (M.extend (FP (n + k)) hG').carrier (val G' ∘ ρ_be)
            fun j ↦ ⟨ρ_be j, hρbe_m j, hρbe_N j, rfl⟩).mpr
            ((mem_evalSet.mp ha).2 G' hG' haG hG')
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inr ⟨a, ZFSet.mem_sep.mpr ⟨(mem_evalSet.mp ha).1, hfa⟩,
          hva⟩⟩, hvw.trans hwu⟩
      · exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, .inl hc⟩, (FP (n + k)).le_refl u hu⟩
    obtain ⟨u, huH, huD⟩ := hH₁_raw_gen.meets_dense D_be hDbem hDbed
    rcases (ZFSet.mem_sep.mp huD).2 with hnc | ⟨a, ha, hua⟩
    · obtain ⟨w, hwH, hwu, hwb⟩ := hH₁_raw_gen.directed huH hbH₁
      exact (hnc ⟨w, hH₁_raw_gen.subset hwH, hwu, hwb⟩).elim
    · obtain ⟨haP, hfa⟩ := ZFSet.mem_sep.mp ha
      rw [forces_congr_freeBound (FP (n + k)) φ_be haP
        (fun j ↦ by split <;> [exact hρbe_m j; exact empty_mem M.carrier])
        (fun j ↦ by split <;> [exact hρbe_N j; exact isName_empty (FP (n + k)).P])
        hρbe_m hρbe_N (fun j hj ↦ ite_eq_left hj)] at hfa
      rw [forces_iff_forall_generic M (FP (n + k)) φ_be haP hρbe_m hρbe_N] at hfa
      exact (hφ_be (M.extend (FP (n + k)) hH₁_raw_gen).carrier
        (val (roPreFilter (FP (n + k)) H₁) ∘ ρ_be)
        fun j ↦ ⟨ρ_be j, hρbe_m j, hρbe_N j, rfl⟩).mp
        (hfa _ hH₁_raw_gen (hH₁_raw_gen.upward huH haP hua))
  have hval_pull : val (roPreFilter (FP (n + k)) H₁) C_pull = C := by
    rw [val_pullNice emb hcbm hCfp_nice hH₁_raw_gen, emb_preimage_eq_of_roProj emb hH₀ hH₁ hproj]
  have hval_zn : val (roPreFilter (FP (n + k)) H₁) zn_fp =
      val H₁ (fanLiftName (T.order (n + k)) (U (n + k)) (hUn (n + k)) (hfam (n + k))
        (T.z_name (n + k))) := by
    rw [val_zn_fp_eq T U hUn hfam (n + k) hH₁_raw_gen,
      val_fanLiftName (hUn (n + k)) (hfam (n + k)) hH₁ (T.z_isName (n + k)).isName]
  have hzn_tup : val (roPreFilter (FP (n + k)) H₁) zn_fp ∈
      tuples (M.extend (FP (n + k)) hH₁_raw_gen).carrier
        (cantorRealsIn (M.extend (FP (n + k)) hH₁_raw_gen).carrier) (zfNat (n + k)) := by
    rw [val_zn_fp_eq T U hUn hfam (n + k) hH₁_raw_gen]
    have hsub_f : (M.extend (T.order (n + k)) (fanProd_fst_generic hH₁_raw_gen)).carrier ⊆
        (M.extend (FP (n + k)) hH₁_raw_gen).carrier := by
      rw [fanProd_extension hH₁_raw_gen]
      exact subset_genericExtension _ (fanProd_snd_generic hH₁_raw_gen).one_mem
    exact cantor_tuples_sub hsub_f (n + k)
      (T.z_mem_tuples (n + k) _ (fanProd_fst_generic hH₁_raw_gen))
  have hval_y : val (roPreFilter (FP (n + k)) H₁) y_name =
      dropFirst n k (val H₁ (fanLiftName (T.order (n + k)) (U (n + k))
        (hUn (n + k)) (hfam (n + k)) (T.z_name (n + k)))) := by
    rw [hy_val _ hH₁_raw_gen hzn_tup, hval_zn]
  have hy_tup_c := dropFirst_mem_tuples cantorRealsIn_mem hzn_tup
  have hsub01 : W₀ ⊆ (M.extend (FP (n + k)) hH₁_raw_gen).carrier := by
    rw [← hW₁_eq]
    have h1 := projImage_ext_sub (hasProjection_roProj emb) hH₁
    have hGeq : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
        (h1 : IsGeneric (roPoset (FP n)) G') (h2 : IsGeneric (roPoset (FP n)) G''),
        (M.extend (roPoset (FP n)) h1).carrier = (M.extend (roPoset (FP n)) h2).carrier := by
      intro G' G'' h h1 h2; subst h; rfl
    rwa [hGeq hproj _ hH₀] at h1
  obtain ⟨Bc₁, -, hCBc₁⟩ := hasEval_cantor_lift hsub01 hCm hCBc
  have hcast_ev : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ → ∀ {C₀ z₀}, evalCodeOn W₂ k C₀ z₀ → evalCodeOn W₁ k C₀ z₀ := by
    intro W₁ W₂ _ _ h; subst h; exact id
  have hyn_tup : val (roPreFilter (FP (n + k)) H₁) y_name ∈
      tuples (M.extend (FP (n + k)) hH₁_raw_gen).carrier
        (cantorRealsIn (M.extend (FP (n + k)) hH₁_raw_gen).carrier) (zfNat k) := by
    rw [hval_y, ← hval_zn]; exact hy_tup_c
  exact hcast_ev hW₁_eq (hval_y ▸ (boolEval_iff_evalCodeOn hCBc₁ hyn_tup).mp (hval_pull ▸ hbe))

set_option linter.longDeclaration false in
/-- `hcode_pos` for the Laver-fan step on `roFanTower`. -/
theorem fan_hcode_pos (T : ReadTupleTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (M.extend (T.order n)
          ((strongCompleteEmbed T.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T.toStrongThetaTower n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t)
    (hLim : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn n).value hG) (hfam n G hG)) X (zfNat k))
    (hz_X : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      val G (T.z_name n) ∈ tuples (M.extend (T.order n) hG).carrier
        (cantorRealsIn (M.extend (T.order n) hG).carrier) (zfNat n))
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        ∀ C' D', C' ∈ (M.extend (T.order n) hG₀).carrier →
          HasEval (M.extend (T.order n) hG₀).carrier X (zfNat k) C' D' →
          ¬ Positive (M.extend (T.order n) hG₀).carrier X (zfNat k) D' →
          ¬ evalCodeOn (M.extend (T.order (n + k)) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        LargeTransfer (M.extend (T.order n) hG₀).carrier
          (M.extend (T.order (n + k)) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          X y k)
    (n k : ℕ)
    (H₀ : Set ZFSet.{u})
    (hH₀ : IsGeneric (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) H₀)
    {C B : ZFSet.{u}}
    (hCm : C ∈ (M.extend (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) hH₀).carrier)
    (hCB : HasEval
      (M.extend (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) hH₀).carrier
      X (zfNat k) C B)
    (hpos : Positive
      (M.extend (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) hH₀).carrier
      X (zfNat k) B) :
    let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
    let emb := Classical.choose
      (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
    ∃ r ∈ quotientCarrier (roPoset (FP n)) (roPoset (FP (n + k))) (roProjGraph emb) H₀,
      ∀ H₁, ∀ hH₁ : IsGeneric (roPoset (FP (n + k))) H₁, r ∈ H₁ →
        projImage (roPoset (FP n)) (roProjGraph emb) H₁ = H₀ →
        evalCodeOn (M.extend (roPoset (FP (n + k))) hH₁).carrier k C
          (dropFirst n k (val H₁
            (fanLiftName (T.order (n + k)) (U (n + k)) (hUn (n + k)) (hfam (n + k))
              (T.z_name (n + k))))) := by
  intro FP emb
  by_cases hk0 : k = 0
  · subst hk0
    let W₀ := (M.extend (roPoset (FP n)) hH₀).carrier
    have hX₀ : X ∈ W₀ := subset_genericExtension _ hH₀.one_mem T.X_mem
    have h0_in_B : (∅ : ZFSet.{u}) ∈ B := by
      obtain ⟨t, htT, -, -, htB⟩ := hpos ∅ (empty_mem W₀) (ZFSet.empty_subset _)
        isCountableIn_empty
      have ht0 : t = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
            obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp
              (((mem_tuples hX₀ (zfNat_mem_omega 0)).mp htT).1 hz)
            exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
      exact ht0 ▸ htB
    refine ⟨(roPoset (FP (n + 0))).one,
      (mem_quotientCarrier (hπ := hasProjection_roProj emb) hH₀).mpr
        ⟨(roPoset (FP (n + 0))).one_mem_P, by
        rw [(hasProjection_roProj emb).map_one]; exact hH₀.one_mem⟩,
      fun H₁ hH₁ _ hproj ↦ ?_⟩
    have hsub01 : W₀ ⊆ (M.extend (roPoset (FP (n + 0))) hH₁).carrier := by
      have h1 := projImage_ext_sub (hasProjection_roProj emb) hH₁
      have hGeq : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
          (h1 : IsGeneric (roPoset (FP n)) G') (h2 : IsGeneric (roPoset (FP n)) G''),
          (M.extend (roPoset (FP n)) h1).carrier = (M.extend (roPoset (FP n)) h2).carrier := by
        intro G' G'' h h1 h2; subst h; rfl
      rwa [hGeq hproj _ hH₀] at h1
    have h0_ev : evalCodeOn (M.extend (roPoset (FP (n + 0))) hH₁).carrier 0 C ∅ := by
      obtain ⟨hCsub, hdet, Ev, hEvm, α, hαm, r', hrm, hce, hd0, hval⟩ := hCB
      obtain ⟨Ec, hEcm, hcec, hdomc⟩ := exists_eval_of_rank
        (W := (M.extend (roPoset (FP (n + 0))) hH₁).carrier)
        cantorRealsIn_mem (zfNat_mem_omega 0) (hsub01 hCm) (hsub01 (dom_mem hEvm))
        (hsub01 hαm) (hsub01 hrm) hce.ord hce.rFun hce.dom_eq hce.rank_mem
        (fun s hs ↦ by
          rcases hce.node s hs with ⟨i, hi, _, _, _, _, _, _⟩ | ⟨hc, hs', hr, _⟩ |
              ⟨hc, hall, _⟩
          · exact (ZFSet.notMem_empty i hi).elim
          · exact .inr (.inl ⟨hc, hs', hr⟩)
          · exact .inr (.inr ⟨hc, hall⟩))
        hdet
      have hiff0 : ∀ β, ∀ s ∈ dom Ev, apply r' s = β →
          ((∅ : ZFSet.{u}) ∈ apply Ev s ↔ (∅ : ZFSet.{u}) ∈ apply Ec s) := by
        intro β; induction β using ZFSet.inductionOn with
        | h β ih =>
          intro s hs hβ
          have hsc : s ∈ dom Ec := hdomc.symm ▸ hs
          have h0X : (∅ : ZFSet.{u}) ∈ tuples W₀ X (zfNat 0) :=
            (mem_tuples hX₀ (zfNat_mem_omega 0)).mpr
              ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
          have h0C : (∅ : ZFSet.{u}) ∈ tuples (M.extend (roPoset (FP (n + 0))) hH₁).carrier
              (cantorRealsIn (M.extend (roPoset (FP (n + 0))) hH₁).carrier) (zfNat 0) :=
            (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
              ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
          rcases hce.node s hs with ⟨i, hi, _, _, _, _, _, _⟩ | ⟨hc, hs', hr, hE⟩ |
              ⟨hc, hall, hE⟩ <;>
          rcases hcec.node s hsc with ⟨i', hi', _, _, _, _, _, _⟩ | ⟨hc', hs'', _, hE'⟩ |
              ⟨hc', hall', hE'⟩
          · exact (ZFSet.notMem_empty i hi).elim
          · exact (ZFSet.notMem_empty i hi).elim
          · exact (ZFSet.notMem_empty i hi).elim
          · exact (ZFSet.notMem_empty i' hi').elim
          · rw [hE, hE', CaptureTraces.mem_neg, CaptureTraces.mem_neg,
              and_iff_right h0X, and_iff_right h0C]
            exact not_congr (ih _ (hβ ▸ hr) _ hs' rfl)
          · exfalso; have := zfNat_injective (hdet s _ _ hc hc'); omega
          · exact (ZFSet.notMem_empty i' hi').elim
          · exfalso; have := zfNat_injective (hdet s _ _ hc' hc); omega
          · rw [hE, hE', ZFSet.mem_sep, ZFSet.mem_sep,
              and_iff_right h0X, and_iff_right h0C]
            exact exists_congr fun m ↦ and_congr_right fun hm ↦
              ih _ (hβ ▸ (hall m hm).2) _ (hall m hm).1 rfl
      refine ⟨apply Ec ∅, apply_mem hEcm (empty_mem _),
        ⟨hCsub, hdet, Ec, hEcm, α, hsub01 hαm, r', hsub01 hrm, hcec, hdomc.symm ▸ hd0, rfl⟩,
        (hiff0 _ ∅ hd0 rfl).mp (hval.symm ▸ h0_in_B)⟩
    have hy0 : dropFirst n 0 (val H₁ (fanLiftName (T.order (n + 0)) (U (n + 0))
        (hUn (n + 0)) (hfam (n + 0)) (T.z_name (n + 0)))) = ∅ := rfl
    rwa [hy0]
  have hk : 0 < k := Nat.pos_of_ne_zero hk0
  have hcbm : codeBase.{u} (zfNat k) ∈ M.carrier := codeBase_mem_fsf k
  let hH₀_raw := roPreFilter_generic hH₀
  have hH₀_raw_gen : IsGeneric (FP n) (roPreFilter (FP n) H₀) := hH₀_raw.choose
  have hW₀_eq : (M.extend (roPoset (FP n)) hH₀).carrier =
      (M.extend (FP n) hH₀_raw_gen).carrier := hH₀_raw.choose_spec.2.symm
  have hcbm_raw : codeBase (zfNat k) ∈ (M.extend (FP n) hH₀_raw_gen).carrier :=
    subset_genericExtension (FP n) hH₀_raw_gen.one_mem hcbm
  have hC_p : C ∈ powersetIn (M.extend (FP n) hH₀_raw_gen).carrier (codeBase (zfNat k)) :=
    (mem_powersetIn (M := (M.extend (FP n) hH₀_raw_gen).carrier) hcbm_raw).mpr
      ⟨hW₀_eq ▸ hCm, hCB.1⟩
  obtain ⟨C_fp, hCfp_nice, hCfp_val⟩ := exists_niceSubName hH₀_raw_gen hcbm hC_p
  obtain ⟨hr_in, hr_hit⟩ := fan_hcode_pos_of_nice T U hUn hfam hext hLim hz_X hnonpos_g htr hk H₀
    hH₀ hCfp_nice (hCfp_val.symm ▸ hCB) hpos
  exact ⟨_, hr_in, fun H₁ hH₁ hrH₁ hproj ↦ hCfp_val ▸ hr_hit H₁ hH₁ hrH₁ hproj⟩

/-! ### 4. `fan_hquot` -/

set_option linter.longDeclaration false in
/-- `hquot` for `roFanTower`, via `FanQuotient.fan_hquot_of_forced_map`,
`fan_hcode_pos_of_nice`, and `fan_hcode_nonpos_ro`. -/
theorem fan_hquot (T : ReadTupleTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (M.extend (T.order n)
          ((strongCompleteEmbed T.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T.toStrongThetaTower n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t)
    (hLim : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn n).value hG) (hfam n G hG)) X (zfNat k))
    (hz_X : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      val G (T.z_name n) ∈ tuples (M.extend (T.order n) hG).carrier
        (cantorRealsIn (M.extend (T.order n) hG).carrier) (zfNat n))
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        ∀ C' D', C' ∈ (M.extend (T.order n) hG₀).carrier →
          HasEval (M.extend (T.order n) hG₀).carrier X (zfNat k) C' D' →
          ¬ Positive (M.extend (T.order n) hG₀).carrier X (zfNat k) D' →
          ¬ evalCodeOn (M.extend (T.order (n + k)) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        LargeTransfer (M.extend (T.order n) hG₀).carrier
          (M.extend (T.order (n + k)) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          X y k)
    (n : ℕ) (H₀ : Set ZFSet.{u})
    (hH₀ : IsGeneric (roPoset (fanProdPoset (T.order n) (U n) (hUn n) (hfam n))) H₀)
    (k : ℕ) :
    let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
    let emb := Classical.choose
      (fanProd_complete_embed_spec (strongCompleteEmbed T.toStrongThetaTower n k)
        (hUP := hUn n) (hUQ := hUn (n + k)) (hfP := hfam n) (hfQ := hfam (n + k))
        (hext n k))
    ∃ e ∈ (M.extend (roPoset (FP n)) hH₀).carrier,
      ZFSet.IsFunc (positives (M.extend (roPoset (FP n)) hH₀).carrier X (zfNat k))
        (quotientCarrier (roPoset (FP n)) (roPoset (FP (n + k))) (roProjGraph emb) H₀) e ∧
      ∀ A ∈ positives (M.extend (roPoset (FP n)) hH₀).carrier X (zfNat k),
        ∀ B ∈ positives (M.extend (roPoset (FP n)) hH₀).carrier X (zfNat k),
          (quotientPoset (roPoset (FP n)) (roPoset (FP (n + k))) (roProjGraph emb)
            (hasProjection_roProj emb) hH₀).Compat (apply e A) (apply e B) →
          Positive (M.extend (roPoset (FP n)) hH₀).carrier X (zfNat k) (A ∩ B) := by
  intro FP emb
  let W₀ := (M.extend (roPoset (FP n)) hH₀).carrier
  have hsub₀ : M.carrier ⊆ W₀ := subset_genericExtension (roPoset (FP n)) hH₀.one_mem
  have hX₀ : X ∈ W₀ := hsub₀ T.X_mem
  have hXsub₀ : X ⊆ cantorRealsIn W₀ :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hsub₀)
  let pos0 := positives W₀ X (zfNat k)
  let quot0 := quotientCarrier (roPoset (FP n)) (roPoset (FP (n + k))) (roProjGraph emb) H₀
  have hpos0_m : pos0 ∈ W₀ :=
    positives_mem hX₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
  have hquot0_m : quot0 ∈ W₀ :=
    quotientCarrier_mem (roPoset (FP n)) (roPoset (FP (n + k))) (roProjGraph emb)
      (hasProjection_roProj emb) hH₀
  -- Case `k = 0`: constant map to `one`.
  by_cases hk0 : k = 0
  · subst hk0
    have h1q : (roPoset (FP (n + 0))).one ∈ quot0 :=
      (mem_quotientCarrier (hπ := hasProjection_roProj emb) hH₀).mpr
        ⟨(roPoset (FP (n + 0))).one_mem_P, by
        rw [(hasProjection_roProj emb).map_one]; exact hH₀.one_mem⟩
    let e := ZFSet.pairSep (fun _ r ↦ r = (roPoset (FP (n + 0))).one) pos0 quot0
    have hem : e ∈ W₀ := by
      have _ : (roPoset (FP (n + 0))).one ∈ W₀ := hsub₀ (roPoset (FP (n + 0))).one_mem
      exact pairSep_mem (by zfdef) hpos0_m hquot0_m
    have hef : ZFSet.IsFunc pos0 quot0 e := ⟨Filling.pairSep_subset, fun A hA ↦
      ⟨(roPoset (FP (n + 0))).one, Filling.pair_mem_pairSep.mpr ⟨hA, h1q, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    refine ⟨e, hem, hef, fun A hA B hB _ E hEm hEX hEc ↦ ?_⟩
    have h0_mem : ∀ {D}, D ∈ pos0 → (∅ : ZFSet.{u}) ∈ D := fun hD ↦ by
      obtain ⟨t, htT, -, -, htD⟩ := (mem_positives.mp hD).2 ∅ (empty_mem W₀)
        (ZFSet.empty_subset _) isCountableIn_empty
      have ht0 : t = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
            obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp
              (((mem_tuples hX₀ (zfNat_mem_omega 0)).mp htT).1 hz)
            exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
      exact ht0 ▸ htD
    exact ⟨∅, (mem_tuples hX₀ (zfNat_mem_omega 0)).mpr
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
      fun i hi ↦ (ZFSet.notMem_empty i hi).elim,
      fun i hi ↦ (ZFSet.notMem_empty i hi).elim,
      ZFSet.mem_inter.mpr ⟨h0_mem hA, h0_mem hB⟩⟩
  -- Case `k > 0`: define internal `Φ : niceSubNames (FP n) (codeBase k) →`
  -- `{∅} ∪ roCarrier (FP (n+k))` in `M`, then select a nice code name for each `A ∈ pos0`.
  have hk : 0 < k := Nat.pos_of_ne_zero hk0
  have hcbm : codeBase.{u} (zfNat k) ∈ M.carrier := codeBase_mem_fsf k
  have hnn_m : niceSubNames (FP n) (codeBase (zfNat k)) ∈ M.carrier :=
    niceSubNames_mem (FP n) hcbm
  let zn_fp := pullName (FP (n + k)) (T.order (n + k))
    (fanFstGraph (T.order (n + k)) (U (n + k))) (T.z_name (n + k))
  have hzn_fp : Name (FP (n + k)) zn_fp :=
    ⟨pullName_mem (hasProjection_fanFst (hUn (n + k)) (hfam (n + k))) (T.z_isName (n + k)).mem,
     isName_pullName _ _ _ (T.z_isName (n + k)).isName⟩
  let y_name := dropFirstCantorName (FP (n + k)) n k zn_fp
  obtain ⟨hy_name, hy_val⟩ := dropFirstCantorName_spec (FP (n + k)) hzn_fp n k
  let φ_be := Classical.choose boolEval_uniform.{u}
  have hφ_be := Classical.choose_spec boolEval_uniform.{u}
  let niceCond (τ : ZFSet.{u}) : ZFSet.{u} := fanCodeCond T U hUn hfam hext n k τ
  have hniceCond_eq : ∀ τ ∈ niceSubNames (FP n) (codeBase (zfNat k)),
      niceCond τ = fanCodeCond T U hUn hfam hext n k τ := fun _ _ ↦ rfl
  let Φ := ZFSet.pairSep (fun τ r ↦ r = niceCond τ)
    (niceSubNames (FP n) (codeBase (zfNat k))) (insert ∅ (roCarrier (FP (n + k))))
  have hΦ_fn : ∀ τ ∈ niceSubNames (FP n) (codeBase (zfNat k)),
      ZFSet.pair τ (niceCond τ) ∈ Φ := fun τ hτ ↦
    Filling.pair_mem_pairSep.mpr ⟨hτ, by
      by_cases hne : niceCond τ = ∅
      · exact hne ▸ ZFSet.mem_insert _ _
      · obtain ⟨hτm, -⟩ := isName_of_mem_niceSubNames hcbm hτ
        obtain ⟨h1, h2, h3, -⟩ := fanCodeCond_spec T U hUn hfam hext n k hτm
        exact ZFSet.mem_insert_of_mem _ (mem_roCarrier.mpr ⟨h1, h2, hne, h3⟩), rfl⟩
  have hΦ_func : ZFSet.IsFunc (niceSubNames (FP n) (codeBase (zfNat k)))
      (insert ∅ (roCarrier (FP (n + k)))) Φ :=
    ⟨Filling.pairSep_subset, fun τ hτ ↦
      ⟨niceCond τ, hΦ_fn τ hτ, fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hΦ_m : Φ ∈ M.carrier := by
    have hQm := (FP (n + k)).P_mem; have hQlm := (FP (n + k)).le_mem
    have hym := hy_name.mem
    have hdef_pull := def_pullNice_fn emb hcbm
    have hdef_f := definable3_forces_two (FP (n + k)) φ_be 0 (fun _ ↦ ∅)
      (fun _ ↦ empty_mem M.carrier)
    have hdef_S : Definable2 M.carrier fun τ r ↦
        τ ∈ niceSubNames (FP n) (codeBase (zfNat k)) ∧
        ∀ q ∈ M.carrier, q ∈ r ↔ q ∈ (FP (n + k)).P ∧
          ∀ q' ∈ (FP (n + k)).P, (FP (n + k)).Le q' q →
            ∃ a ∈ (FP (n + k)).P, (∃ σ ∈ M.carrier,
              (τ ∈ niceSubNames (FP n) (codeBase (zfNat k)) ∧
                σ = pullNice emb (codeBase (zfNat k)) τ) ∧
              Forces (FP (n + k)) φ_be a
                (fun i ↦ if i = 0 then σ else if i = 1 then y_name
                  else if i < 0 + 2 then ∅ else ∅)) ∧
            ∃ v ∈ (FP (n + k)).P, (FP (n + k)).Le v q' ∧ (FP (n + k)).Le v a := by
      zfdef [hdef_pull, hdef_f, CapturePatterns.le_def (FP (n + k))]
    have hdef_cond : Definable2 M.carrier fun τ r ↦
        τ ∈ niceSubNames (FP n) (codeBase (zfNat k)) ∧ r = niceCond τ := by
      refine hdef_S.of_iff fun ρ hρ ↦ and_congr_right fun hτ ↦ ?_
      have hτm := TransitiveModel.trans hnn_m hτ
      have hpn_m := pullNice_mem emb hcbm hτm
      have hfn_eq : (fun i ↦ if i = 0 then pullNice emb (codeBase (zfNat k)) (ρ 0)
          else if i = 1 then y_name else ∅) =
          (fun i ↦ if i = 0 then pullNice emb (codeBase (zfNat k)) (ρ 0)
            else if i = 1 then y_name else if i < 0 + 2 then ∅ else ∅) := by
        funext i; match i with | 0 => simp | 1 => simp | j + 2 => simp
      have hSm : ZFSet.sep (fun q ↦ Forces (FP (n + k)) φ_be q
          (fun i ↦ if i = 0 then pullNice emb (codeBase (zfNat k)) (ρ 0)
            else if i = 1 then y_name else ∅)) (FP (n + k)).P ∈ M.carrier := by
        have h1 : Definable1 M.carrier fun q ↦ Forces (FP (n + k)) φ_be q
            (fun i ↦ if i = 0 then pullNice emb (codeBase (zfNat k)) (ρ 0)
              else if i = 1 then y_name else if i < 0 + 2 then ∅ else ∅) :=
          (((hdef_f.reindex fun | 0 => 2 | 1 => 1 | 2 => 0 | j + 3 => j + 3).spec
            hy_name.mem).spec hpn_m).of_iff fun σ _ ↦ by
            simp only [Function.comp_apply, envCons]
            exact Iff.rfl
        exact sep_mem_of_definable (h1.of_iff fun σ _ ↦ by rw [hfn_eq]) hQm
      have hrm : niceCond (ρ 0) ∈ M.carrier := roClose_mem hSm
      constructor
      · intro hall; refine ZFSet.ext fun q ↦ ?_
        by_cases hq : q ∈ M.carrier
        · refine (hall q hq).trans ?_
          simp only [niceCond, fanCodeCond, mem_roClose, ZFSet.mem_sep]
          refine and_congr_right fun _ ↦ forall₂_congr fun q' _ ↦ imp_congr_right fun _ ↦ ?_
          constructor
          · rintro ⟨a, ha, ⟨σ, _, ⟨_, hσ⟩, hf⟩, hc⟩
            subst hσ; exact ⟨a, ⟨ha, hfn_eq ▸ hf⟩, hc⟩
          · rintro ⟨a, ⟨ha, hf⟩, hc⟩
            exact ⟨a, ha, ⟨pullNice emb (codeBase (zfNat k)) (ρ 0), hpn_m,
              ⟨hτ, rfl⟩, hfn_eq.symm ▸ hf⟩, hc⟩
        · exact ⟨fun h1 ↦ (hq (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hq (TransitiveModel.trans hrm h1)).elim⟩
      · intro he q _; rw [he]; simp only [niceCond, fanCodeCond, mem_roClose, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ forall₂_congr fun q' _ ↦ imp_congr_right fun _ ↦ ?_
        constructor
        · rintro ⟨a, ⟨ha, hf⟩, hc⟩
          exact ⟨a, ha, ⟨pullNice emb (codeBase (zfNat k)) (ρ 0), hpn_m,
            ⟨hτ, rfl⟩, hfn_eq.symm ▸ hf⟩, hc⟩
        · rintro ⟨a, ha, ⟨σ, _, ⟨_, hσ⟩, hf⟩, hc⟩
          subst hσ; exact ⟨a, ⟨ha, hfn_eq ▸ hf⟩, hc⟩
    have hΦ_eq : Φ = ZFSet.sep (fun p ↦ ∃ τ ∈ niceSubNames (FP n) (codeBase (zfNat k)),
        ∃ r ∈ insert ∅ (roCarrier (FP (n + k))),
          (τ ∈ niceSubNames (FP n) (codeBase (zfNat k)) ∧ r = niceCond τ) ∧
          p = ZFSet.pair τ r)
        (ZFSet.prod (niceSubNames (FP n) (codeBase (zfNat k)))
          (insert ∅ (roCarrier (FP (n + k))))) := by
      ext p; simp only [Φ, ZFSet.mem_pairSep, ZFSet.mem_sep]
      constructor
      · rintro ⟨τ, hτ, r, hr, rfl, he⟩
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hτ, hr⟩, τ, hτ, r, hr, ⟨hτ, he⟩, rfl⟩
      · rintro ⟨_, τ, hτ, r, hr, ⟨_, he⟩, rfl⟩
        exact ⟨τ, hτ, r, hr, rfl, he⟩
    rw [hΦ_eq]
    have hIm := insert_mem (empty_mem M.carrier) (roPoset (FP (n + k))).P_mem
    have h_pdef : Definable1 M.carrier fun p ↦
        ∃ τ ∈ niceSubNames (FP n) (codeBase (zfNat k)),
        ∃ r ∈ insert ∅ (roCarrier (FP (n + k))),
          (τ ∈ niceSubNames (FP n) (codeBase (zfNat k)) ∧ r = niceCond τ) ∧
          p = ZFSet.pair τ r := by
      have _ : niceSubNames (FP n) (codeBase (zfNat k)) ∈ M.carrier := hnn_m
      have _ : insert ∅ (roCarrier (FP (n + k))) ∈ M.carrier := hIm
      have hpair : DefinablePred M.carrier fun ρ ↦ ρ 2 = ZFSet.pair (ρ 1) (ρ 0) := by
        zfdef
      have h1 : Definable1 M.carrier fun p ↦
          ∃ τ ∈ niceSubNames (FP n) (codeBase (zfNat k)),
          ∃ r ∈ insert ∅ (roCarrier (FP (n + k))),
            (τ ∈ niceSubNames (FP n) (codeBase (zfNat k)) ∧ r = niceCond τ) ∧
            p = ZFSet.pair τ r := by
        zfdef [hdef_cond, hpair]
      exact h1
    exact sep_mem_of_definable h_pdef (prod_mem hnn_m hIm)
  -- Build `H₀_raw_set ∈ W₀`.
  have hH₀_raw_gen : IsGeneric (FP n) (roPreFilter (FP n) H₀) := (roPreFilter_generic hH₀).choose
  have hW₀_eq : W₀ = (M.extend (FP n) hH₀_raw_gen).carrier :=
    (roPreFilter_generic hH₀).choose_spec.2.symm
  let H₀_raw_set : ZFSet.{u} :=
    genericSet (FP n) (roPreFilter (FP n) H₀)
  have hH₀_raw_mem : H₀_raw_set ∈ W₀ := by
    rw [hW₀_eq]
    exact ⟨gDot (FP n).P (FP n).one, gDot_mem _, isName_gDot (FP n).one_mem_P,
      val_gDot hH₀_raw_gen.toIsFilter⟩
  -- Build `e : pos0 → quot0` in `W₀` via `exists_selector_of_definable`.
  obtain ⟨cg_n, hcg_nm, hcg_n⟩ := exists_check_graph_on (FP n) hcbm
  obtain ⟨φ_ce, hφ_ce⟩ := codeEvalAt_uniform.{u}
  have hmem_nice : ∀ {τ}, τ ∈ niceSubNames (FP n) (codeBase (zfNat k)) →
      ∀ {w}, w ∈ val (roPreFilter (FP n) H₀) τ ↔
        w ∈ codeBase (zfNat k) ∧ ∃ p ∈ roPreFilter (FP n) H₀,
          ZFSet.pair (check (FP n).one w) p ∈ τ := fun {τ} hτ {w} ↦ by
    have hreq : (ZFSet.range fun x : codeBase.{u} (zfNat k) ↦ check (FP n).one x.val) =
        dom (check (FP n).one (codeBase (zfNat k))) := by
      ext z; rw [ZFSet.mem_range, mem_dom]
      exact ⟨fun ⟨⟨a, ha⟩, h⟩ ↦ ⟨(FP n).one, mem_check.mpr ⟨a, ha, h.symm ▸ rfl⟩⟩,
        fun ⟨_, hy⟩ ↦ let ⟨a, ha, h⟩ := mem_check.mp hy
          ⟨⟨a, ha⟩, (ZFSet.pair_inj.mp h).1.symm⟩⟩
    rw [Forcing.mem_val]
    constructor
    · rintro ⟨σ, p, hmem, hpH, rfl⟩
      have hmp := (mem_powersetIn (prod_mem (hreq.symm ▸ dom_mem (check_mem (FP n).one_mem hcbm))
        (FP n).P_mem)).mp hτ |>.2 hmem
      obtain ⟨⟨a, ha⟩, rfl⟩ := ZFSet.mem_range.mp (ZFSet.pair_mem_prod.mp hmp).1
      rw [val_check hH₀_raw_gen.one_mem]
      exact ⟨ha, p, hpH, hmem⟩
    · rintro ⟨ha, p, hpH, hmem⟩
      exact ⟨check (FP n).one w, p, hmem, hpH, val_check hH₀_raw_gen.one_mem w⟩
  have hτ_eval : ∀ A ∈ pos0, ∃ τ ∈ niceSubNames (FP n) (codeBase (zfNat k)),
      ∃ C ∈ powersetIn W₀ (codeBase (zfNat k)),
        (∀ w ∈ codeBase (zfNat k),
          w ∈ C ↔ ∃ p ∈ H₀_raw_set, ∃ cw ∈ W₀, ZFSet.pair w cw ∈ cg_n ∧
            ZFSet.pair cw p ∈ τ) ∧
        (∃ α ∈ W₀, ∃ r_ev ∈ W₀, ∃ β₀ ∈ W₀, α.IsOrdinal ∧
          CodeEvalAt W₀ C (zfNat k) α r_ev β₀ (finSeqs ZFSet.omega.{u})) ∧
        (∀ t ∈ tuples W₀ X (zfNat k), t ∈ A ↔ BoolEval W₀ C t) ∧
        apply Φ τ ∈ quot0 := by
    intro A hA
    obtain ⟨hAb, hApos⟩ := mem_positives.mp hA
    obtain ⟨C, hCm, Bc, hBcb, hCBc, hBc_eq⟩ := exists_cantor_code_of_borel hX₀ hXsub₀ hk hAb
    have hcbm_raw : codeBase (zfNat k) ∈ (M.extend (FP n) hH₀_raw_gen).carrier :=
      subset_genericExtension (FP n) hH₀_raw_gen.one_mem hcbm
    have hCp : C ∈ powersetIn (M.extend (FP n) hH₀_raw_gen).carrier (codeBase (zfNat k)) :=
      (mem_powersetIn (M := (M.extend (FP n) hH₀_raw_gen).carrier) hcbm_raw).mpr
        ⟨hW₀_eq ▸ hCm, hCBc.1⟩
    obtain ⟨τ, hτ_nice, hτ_val⟩ := exists_niceSubName hH₀_raw_gen hcbm hCp
    obtain ⟨hτm, hτN⟩ := isName_of_mem_niceSubNames hcbm hτ_nice
    have hCB_X : HasEval W₀ X (zfNat k) C A := by
      obtain ⟨Ax, -, hAx, hAx_eq⟩ := hasEval_to_X hX₀ hXsub₀ hCm hCBc
      rwa [hAx_eq, hBc_eq] at hAx
    obtain ⟨hr_in, -⟩ := fan_hcode_pos_of_nice T U hUn hfam hext hLim hz_X hnonpos_g htr hk
      H₀ hH₀ hτ_nice (hτ_val.symm ▸ hCB_X) hApos
    have hΦ_val : apply Φ τ = fanCodeCond T U hUn hfam hext n k τ :=
      apply_eq_of_mem (isFunction_of_isFunc hΦ_func) (hΦ_fn τ hτ_nice)
    obtain ⟨hCsub', hCdet', Ec, hEcm, α, hαm, r_ev, hrm, hcec, hd0, hvc⟩ := hCBc
    have hCBc' : HasEval W₀ (cantorRealsIn W₀) (zfNat k) C Bc :=
      ⟨hCsub', hCdet', Ec, hEcm, α, hαm, r_ev, hrm, hcec, hd0, hvc⟩
    refine ⟨τ, hτ_nice, C, (mem_powersetIn (hsub₀ hcbm)).mpr ⟨hCm, hCsub'⟩, ?_, ?_, ?_,
      hΦ_val.symm ▸ hr_in⟩
    · intro w hw; rw [← hτ_val, hmem_nice hτ_nice]
      constructor
      · rintro ⟨_, p, hpH, hwp⟩
        exact ⟨p, (mem_genericSet hH₀_raw_gen.subset).mpr hpH,
          check (FP n).one w, hsub₀ (check_mem (FP n).one_mem (TransitiveModel.trans hcbm hw)),
          (hcg_n w hw).1, hwp⟩
      · rintro ⟨p, hpH, cw, _, hwc, hwp⟩
        have hcwe := (hcg_n w hw).2 cw hwc; subst hcwe
        exact ⟨hw, p, (mem_genericSet hH₀_raw_gen.subset).mp hpH, hwp⟩
    · exact ⟨α, hαm, r_ev, hrm, apply r_ev ∅, apply_mem hrm (empty_mem W₀), hcec.ord,
        codeEvalAt_of_isCodeEval hCm hCsub' hCdet' hEcm hcec hd0⟩
    · intro t ht
      have htc := tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) ht
      rw [boolEval_iff_evalCodeOn hCBc' htc, evalCodeOn_iff_of_hasEval hCBc']
      constructor
      · intro htA
        have hmem := hBc_eq.symm ▸ htA
        exact (ZFSet.mem_inter.mp hmem).1
      · intro htB
        have : t ∈ Bc ∩ tuples W₀ X (zfNat k) := ZFSet.mem_inter.mpr ⟨htB, ht⟩
        rwa [hBc_eq] at this
  -- Use `exists_selector_of_definable` in `W₀` to pick `r ∈ quot0` for each `A ∈ pos0`.
  have hRel_def : Definable2 W₀ fun A r ↦
      ∃ τ ∈ niceSubNames (FP n) (codeBase (zfNat k)),
      ∃ C ∈ powersetIn W₀ (codeBase (zfNat k)),
        (∀ w ∈ codeBase (zfNat k),
          w ∈ C ↔ ∃ p ∈ H₀_raw_set, ∃ cw ∈ W₀, ZFSet.pair w cw ∈ cg_n ∧
            ZFSet.pair cw p ∈ τ) ∧
        (∃ α ∈ W₀, ∃ r_ev ∈ W₀, ∃ β₀ ∈ W₀, α.IsOrdinal ∧
          CodeEvalAt W₀ C (zfNat k) α r_ev β₀ (finSeqs ZFSet.omega.{u})) ∧
        (∀ t ∈ tuples W₀ X (zfNat k), t ∈ A ↔ BoolEval W₀ C t) ∧
        ZFSet.pair τ r ∈ Φ := by
    have _ := hsub₀ hnn_m; have _ := powersetIn_mem (hsub₀ hcbm)
    have _ := hsub₀ hcbm; have _ := hH₀_raw_mem; have _ := hsub₀ hcg_nm
    have _ := finSeqs_mem_of_mem (omega_mem (M := W₀))
    have _ := tuples_mem _ hX₀ _ (hsub₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega k)))
    have _ := hsub₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
    have _ := hsub₀ hΦ_m
    have hdef_ord : Definable1 W₀ fun α ↦ α.IsOrdinal :=
      (PureDelta0.isOrdinal 0).toDefinablePred
    have hdef_of_u : ∀ {P : ∀ (W : Set ZFSet.{u}) [TransitiveModel W], (ℕ → ZFSet.{u}) → Prop},
        Uniform.{u} P → DefinablePred W₀ (P W₀) := fun {P} hP ↦ by
      obtain ⟨φ, hφ⟩ := hP
      refine ⟨φ.reindex (fun i ↦ 2 * i), fun _ ↦ ∅, fun _ ↦ empty_mem W₀, fun ρ hρ ↦ ?_⟩
      rw [realize_reindex]
      have heq : (interleave ρ (fun _ ↦ ∅) ∘ fun i ↦ 2 * i) = ρ := by
        funext i; simp [interleave]
      rw [heq]; exact (hφ W₀ ρ hρ).symm
    have hdef_ce : DefinablePred W₀ fun ρ ↦
        CodeEvalAt W₀ (ρ 3) (zfNat k) (ρ 2) (ρ 1) (ρ 0) (finSeqs ZFSet.omega.{u}) :=
      (((hdef_of_u codeEvalAt_uniform.{u}).reindex
        (fun | 0 => 5 | 1 => 0 | 2 => 4 | 3 => 3 | 4 => 2 | 5 => 1 | j + 6 => j + 6)).spec
        (hsub₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega k)))).spec
        (finSeqs_mem_of_mem (omega_mem (M := W₀))) |>.of_iff fun ρ _ ↦ by
        simp only [Function.comp_apply, envCons]
    have hdef_ce_ex : Definable1 W₀ fun C ↦
        ∃ α ∈ W₀, ∃ r_ev ∈ W₀, ∃ β₀ ∈ W₀, α.IsOrdinal ∧
          CodeEvalAt W₀ C (zfNat k) α r_ev β₀ (finSeqs ZFSet.omega.{u}) := by
      have h1 : DefinablePred W₀ fun ρ ↦ (ρ 2).IsOrdinal ∧
          CodeEvalAt W₀ (ρ 3) (zfNat k) (ρ 2) (ρ 1) (ρ 0) (finSeqs ZFSet.omega.{u}) :=
        ((hdef_ord.reindex fun | 0 => 2 | j + 1 => j + 1).and hdef_ce).of_iff fun _ _ ↦ Iff.rfl
      zfdef [h1]
    have hdef_be : Definable2 W₀ fun C t ↦ BoolEval W₀ C t :=
      hdef_of_u boolEval_uniform.{u}
    zfdef [hdef_ce_ex, hdef_be]
  obtain ⟨e, hem, hef, heR⟩ := exists_selector_of_definable hpos0_m hquot0_m hRel_def
    fun A hA ↦ by
      obtain ⟨τ, hτ, C, hCp, hCeq, hCce, hCbe, hΦq⟩ := hτ_eval A hA
      exact ⟨apply Φ τ, hΦq, τ, hτ, C, hCp, hCeq, hCce, hCbe,
        pair_apply_mem (isFunction_of_isFunc hΦ_func) ((dom_eq_of_isFunc hΦ_func).symm ▸ hτ)⟩
  refine fan_hquot_of_forced_map emb hH₀ e hem hef fun A hA B hB hnp hAB ↦ ?_
  -- Contradiction from `A ∩ B` non-positive and `apply e A ∩ apply e B ∈ quot0`.
  exfalso
  obtain ⟨τ₁, hτ₁, C₁, hC₁p, hC₁eq, ⟨α₁, hα₁, r₁, hr₁, β₁, hβ₁, hord₁, hce₁⟩, hbe₁, hp₁⟩ :=
    heR A hA
  obtain ⟨τ₂, hτ₂, C₂, hC₂p, hC₂eq, ⟨α₂, hα₂, r₂, hr₂, β₂, hβ₂, hord₂, hce₂⟩, hbe₂, hp₂⟩ :=
    heR B hB
  have hAB_ro : apply e A ∩ apply e B ∈ roCarrier (FP (n + k)) :=
    ((mem_quotientCarrier (hπ := hasProjection_roProj emb) hH₀).mp hAB).1
  have hA_eq : apply e A = fanCodeCond T U hUn hfam hext n k τ₁ :=
    (Filling.pair_mem_pairSep.mp hp₁).2.2
  have hB_eq : apply e B = fanCodeCond T U hUn hfam hext n k τ₂ :=
    (Filling.pair_mem_pairSep.mp hp₂).2.2
  have hmem_nice : ∀ {τ}, τ ∈ niceSubNames (FP n) (codeBase (zfNat k)) →
      ∀ {w}, w ∈ val (roPreFilter (FP n) H₀) τ ↔
        w ∈ codeBase (zfNat k) ∧ ∃ p ∈ roPreFilter (FP n) H₀,
          ZFSet.pair (check (FP n).one w) p ∈ τ := fun {τ} hτ {w} ↦ by
    have hreq : (ZFSet.range fun x : codeBase.{u} (zfNat k) ↦ check (FP n).one x.val) =
        dom (check (FP n).one (codeBase (zfNat k))) := by
      ext z; rw [ZFSet.mem_range, mem_dom]
      exact ⟨fun ⟨⟨a, ha⟩, h⟩ ↦ ⟨(FP n).one, mem_check.mpr ⟨a, ha, h.symm ▸ rfl⟩⟩,
        fun ⟨_, hy⟩ ↦ let ⟨a, ha, h⟩ := mem_check.mp hy
          ⟨⟨a, ha⟩, (ZFSet.pair_inj.mp h).1.symm⟩⟩
    rw [Forcing.mem_val]
    constructor
    · rintro ⟨σ, p, hmem, hpH, rfl⟩
      have hmp := (mem_powersetIn (prod_mem (hreq.symm ▸ dom_mem (check_mem (FP n).one_mem hcbm))
        (FP n).P_mem)).mp hτ |>.2 hmem
      obtain ⟨⟨a, ha⟩, rfl⟩ := ZFSet.mem_range.mp (ZFSet.pair_mem_prod.mp hmp).1
      rw [val_check hH₀_raw_gen.one_mem]
      exact ⟨ha, p, hpH, hmem⟩
    · rintro ⟨ha, p, hpH, hmem⟩
      exact ⟨check (FP n).one w, p, hmem, hpH, val_check hH₀_raw_gen.one_mem w⟩
  have hC₁_val : C₁ = val (roPreFilter (FP n) H₀) τ₁ := by
    ext w; constructor
    · intro hw
      have hwb := ((mem_powersetIn (hsub₀ hcbm)).mp hC₁p).2 hw
      obtain ⟨p, hpH, cw, _, hwc, hwp⟩ := (hC₁eq w hwb).mp hw
      have hcwe := (hcg_n w hwb).2 cw hwc; subst hcwe
      exact (hmem_nice hτ₁).mpr
        ⟨hwb, p, (mem_genericSet hH₀_raw_gen.subset).mp hpH, hwp⟩
    · intro hw
      obtain ⟨hwb, p, hpH, hwp⟩ := (hmem_nice hτ₁).mp hw
      exact (hC₁eq w hwb).mpr ⟨p, (mem_genericSet hH₀_raw_gen.subset).mpr hpH,
        check (FP n).one w, hsub₀ (check_mem (FP n).one_mem (TransitiveModel.trans hcbm hwb)),
        (hcg_n w hwb).1, hwp⟩
  have hC₂_val : C₂ = val (roPreFilter (FP n) H₀) τ₂ := by
    ext w; constructor
    · intro hw
      have hwb := ((mem_powersetIn (hsub₀ hcbm)).mp hC₂p).2 hw
      obtain ⟨p, hpH, cw, _, hwc, hwp⟩ := (hC₂eq w hwb).mp hw
      have hcwe := (hcg_n w hwb).2 cw hwc; subst hcwe
      exact (hmem_nice hτ₂).mpr
        ⟨hwb, p, (mem_genericSet hH₀_raw_gen.subset).mp hpH, hwp⟩
    · intro hw
      obtain ⟨hwb, p, hpH, hwp⟩ := (hmem_nice hτ₂).mp hw
      exact (hC₂eq w hwb).mpr ⟨p, (mem_genericSet hH₀_raw_gen.subset).mpr hpH,
        check (FP n).one w, hsub₀ (check_mem (FP n).one_mem (TransitiveModel.trans hcbm hwb)),
        (hcg_n w hwb).1, hwp⟩
  have hC₁m : C₁ ∈ W₀ := ((mem_powersetIn (hsub₀ hcbm)).mp hC₁p).1
  have hC₂m : C₂ ∈ W₀ := ((mem_powersetIn (hsub₀ hcbm)).mp hC₂p).1
  obtain ⟨hC₁sub, hdet₁, E₁, hE₁m, hce₁', hd₁⟩ :=
    exists_eval_of_codeEvalAt hC₁m hα₁ hr₁ hord₁ hce₁
  obtain ⟨hC₂sub, hdet₂, E₂, hE₂m, hce₂', hd₂⟩ :=
    exists_eval_of_codeEvalAt hC₂m hα₂ hr₂ hord₂ hce₂
  have hEv₁ : HasEval W₀ (cantorRealsIn W₀) (zfNat k) C₁ (apply E₁ ∅) :=
    ⟨hC₁sub, hdet₁, E₁, hE₁m, α₁, hα₁, r₁, hr₁, hce₁', hd₁, rfl⟩
  have hEv₂ : HasEval W₀ (cantorRealsIn W₀) (zfNat k) C₂ (apply E₂ ∅) :=
    ⟨hC₂sub, hdet₂, E₂, hE₂m, α₂, hα₂, r₂, hr₂, hce₂', hd₂, rfl⟩
  have hEv₁_X : HasEval W₀ X (zfNat k) C₁ A := by
    have h1 := hasEval_to_X hX₀ hXsub₀ hC₁m hEv₁
    obtain ⟨Ax, _, hAx, hAx_eq⟩ := h1
    have heq : Ax = A := by
      ext t; constructor
      · intro ht
        have htm : t ∈ tuples W₀ X (zfNat k) := by
          obtain ⟨_, _, Ex, _, _, _, _, _, hcex, hd0x, hvx⟩ := hAx
          rw [← hvx] at ht
          rcases hcex.node ∅ hd0x with ⟨i, hi, _, _, _, _, _, hE⟩ | ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
          · rw [hE] at ht; exact (ZFSet.mem_sep.mp ht).1
          · rw [hE] at ht; exact (CaptureTraces.mem_neg.mp ht).1
          · rw [hE] at ht; exact (ZFSet.mem_sep.mp ht).1
        have htc := tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) htm
        have := (ZFSet.mem_inter.mp (hAx_eq.symm ▸ ht)).1
        exact (hbe₁ t htm).mpr ((boolEval_iff_evalCodeOn hEv₁ htc).mpr
          ((evalCodeOn_iff_of_hasEval hEv₁).mpr this))
      · intro htA
        have htm : t ∈ tuples W₀ X (zfNat k) :=
          borel_sub hX₀ (hsub₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega k)))
            (mem_positives.mp hA).1 htA
        exact hAx_eq.symm ▸ ZFSet.mem_inter.mpr
          ⟨(evalCodeOn_iff_of_hasEval hEv₁).mp
            ((boolEval_iff_evalCodeOn hEv₁
              (tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) htm)).mp
              ((hbe₁ t htm).mp htA)), htm⟩
    rwa [heq] at hAx
  have hEv₂_X : HasEval W₀ X (zfNat k) C₂ B := by
    obtain ⟨Ax, _, hAx, hAx_eq⟩ := hasEval_to_X hX₀ hXsub₀ hC₂m hEv₂
    have heq : Ax = B := by
      ext t; constructor
      · intro ht
        have htm : t ∈ tuples W₀ X (zfNat k) := by
          obtain ⟨_, _, Ex, _, _, _, _, _, hcex, hd0x, hvx⟩ := hAx
          rw [← hvx] at ht
          rcases hcex.node ∅ hd0x with ⟨i, hi, _, _, _, _, _, hE⟩ | ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
          · rw [hE] at ht; exact (ZFSet.mem_sep.mp ht).1
          · rw [hE] at ht; exact (CaptureTraces.mem_neg.mp ht).1
          · rw [hE] at ht; exact (ZFSet.mem_sep.mp ht).1
        have htc := tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) htm
        have := (ZFSet.mem_inter.mp (hAx_eq.symm ▸ ht)).1
        exact (hbe₂ t htm).mpr ((boolEval_iff_evalCodeOn hEv₂ htc).mpr
          ((evalCodeOn_iff_of_hasEval hEv₂).mpr this))
      · intro htB
        have htm : t ∈ tuples W₀ X (zfNat k) :=
          borel_sub hX₀ (hsub₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega k)))
            (mem_positives.mp hB).1 htB
        exact hAx_eq.symm ▸ ZFSet.mem_inter.mpr
          ⟨(evalCodeOn_iff_of_hasEval hEv₂).mp
            ((boolEval_iff_evalCodeOn hEv₂
              (tuples_sub_cantor hX₀ hXsub₀ _ (zfNat_mem_omega k) htm)).mp
              ((hbe₂ t htm).mp htB)), htm⟩
    rwa [heq] at hAx
  -- Take a generic `H₁` for `roPoset (FP (n+k))` containing `apply e A ∩ apply e B` over `H₀`.
  obtain ⟨H₁, hH₁, hRH₁, hproj₁⟩ :=
    exists_generic_of_mem_quotient (hasProjection_roProj emb) hH₀ hAB
  have hsub01 : W₀ ⊆ (M.extend (roPoset (FP (n + k))) hH₁).carrier := by
    have h1 := projImage_ext_sub (hasProjection_roProj emb) hH₁
    have hGeq : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
        (h1 : IsGeneric (roPoset (FP n)) G') (h2 : IsGeneric (roPoset (FP n)) G''),
        (M.extend (roPoset (FP n)) h1).carrier = (M.extend (roPoset (FP n)) h2).carrier := by
      intro G' G'' h h1 h2; subst h; rfl
    rwa [hGeq hproj₁ _ hH₀] at h1
  have hA_ro := ((mem_quotientCarrier (hπ := hasProjection_roProj emb) hH₀).mp
    (apply_mem_codomain hef hA)).1
  have hB_ro := ((mem_quotientCarrier (hπ := hasProjection_roProj emb) hH₀).mp
    (apply_mem_codomain hef hB)).1
  have hAH₁ : apply e A ∈ H₁ := hH₁.upward hRH₁ hA_ro
    (roPoset_le.mpr ⟨hAB_ro, hA_ro, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩)
  have hBH₁ : apply e B ∈ H₁ := hH₁.upward hRH₁ hB_ro
    (roPoset_le.mpr ⟨hAB_ro, hB_ro, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩)
  have hev₁_H₁ : evalCodeOn (M.extend (roPoset (FP (n + k))) hH₁).carrier k C₁
      (dropFirst n k (val H₁ (fanLiftName (T.order (n + k)) (U (n + k))
        (hUn (n + k)) (hfam (n + k)) (T.z_name (n + k))))) := by
    rw [hC₁_val]
    exact (fan_hcode_pos_of_nice T U hUn hfam hext hLim hz_X hnonpos_g htr hk H₀ hH₀ hτ₁
      (hC₁_val ▸ hEv₁_X) (mem_positives.mp hA).2).2 H₁ hH₁ (hA_eq ▸ hAH₁) hproj₁
  have hev₂_H₁ : evalCodeOn (M.extend (roPoset (FP (n + k))) hH₁).carrier k C₂
      (dropFirst n k (val H₁ (fanLiftName (T.order (n + k)) (U (n + k))
        (hUn (n + k)) (hfam (n + k)) (T.z_name (n + k))))) := by
    rw [hC₂_val]
    exact (fan_hcode_pos_of_nice T U hUn hfam hext hLim hz_X hnonpos_g htr hk H₀ hH₀ hτ₂
      (hC₂_val ▸ hEv₂_X) (mem_positives.mp hB).2).2 H₁ hH₁ (hB_eq ▸ hBH₁) hproj₁
  -- Form `interCode W₀ k F_pair` where `F_pair 0 = C₁` and `F_pair m = C₂` for `m ≠ 0`.
  classical
  let F_pair := ZFSet.pairSep (fun m C ↦ (m = zfNat 0 ∧ C = C₁) ∨ (m ≠ zfNat 0 ∧ C = C₂))
    ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat k)))
  have hFpm : F_pair ∈ W₀ := by
    have _ := omega_mem (M := W₀); have _ := hC₁m; have _ := hC₂m
    have _ : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    exact pairSep_mem (by zfdef) omega_mem (powersetIn_mem (hsub₀ hcbm))
  have hFp_app : ∀ m ∈ ZFSet.omega.{u},
      apply F_pair m = if m = zfNat 0 then C₁ else C₂ := fun m hm ↦ by
    have hf_pair : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat k))) F_pair :=
      ⟨Filling.pairSep_subset, fun x hx ↦ by
        by_cases hx0 : x = zfNat 0
        · exact ⟨C₁, Filling.pair_mem_pairSep.mpr ⟨hx, hC₁p, .inl ⟨hx0, rfl⟩⟩,
            fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.elim (fun h1 ↦ h1.2)
              (fun h2 ↦ (h2.1 hx0).elim)⟩
        · exact ⟨C₂, Filling.pair_mem_pairSep.mpr ⟨hx, hC₂p, .inr ⟨hx0, rfl⟩⟩,
            fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.elim (fun h1 ↦ (hx0 h1.1).elim)
              (fun h2 ↦ h2.2)⟩⟩
    by_cases hm0 : m = zfNat 0
    · rw [ite_eq_left hm0]
      exact apply_eq_of_mem (isFunction_of_isFunc hf_pair)
        (Filling.pair_mem_pairSep.mpr ⟨hm, hC₁p, .inl ⟨hm0, rfl⟩⟩)
    · rw [ite_eq_right hm0]
      exact apply_eq_of_mem (isFunction_of_isFunc hf_pair)
        (Filling.pair_mem_pairSep.mpr ⟨hm, hC₂p, .inr ⟨hm0, rfl⟩⟩)
  have hFp_ev_X : ∀ m ∈ ZFSet.omega.{u},
      HasEval W₀ X (zfNat k) (apply F_pair m) (if m = zfNat 0 then A else B) := fun m hm ↦ by
    rw [hFp_app m hm]; split <;> [exact hEv₁_X; exact hEv₂_X]
  have hI_mem : interCode W₀ k F_pair ∈ W₀ :=
    interCode_mem k hFpm (fun m hm _ _ hp ↦ by
      rw [hFp_app m hm] at hp
      split at hp
      · exact (ZFSet.pair_mem_prod.mp (hC₁sub hp)).1
      · exact (ZFSet.pair_mem_prod.mp (hC₂sub hp)).1)
  have hI_ev_X : HasEval W₀ X (zfNat k) (interCode W₀ k F_pair) (A ∩ B) := by
    have h1 := hasEval_interCode hX₀ hFpm (fun m hm ↦ by
      rw [hFp_app m hm]; split <;> [exact hC₁sub; exact hC₂sub]) hFp_ev_X
    have heq : ZFSet.sep (fun t ↦ ∀ m ∈ ZFSet.omega.{u}, t ∈ if m = zfNat 0 then A else B)
        (tuples W₀ X (zfNat k)) = A ∩ B := by
      ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter]
      constructor
      · rintro ⟨_, hall⟩
        exact ⟨by simpa using hall (zfNat 0) (zfNat_mem_omega 0),
          by have h1ne : zfNat.{u} 1 ≠ zfNat 0 := fun h ↦ by have := zfNat_injective h; omega
             simpa [h1ne] using hall (zfNat 1) (zfNat_mem_omega 1)⟩
      · rintro ⟨htA, htB⟩
        refine ⟨borel_sub hX₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
            (mem_positives.mp hA).1 htA, fun m _ ↦ ?_⟩
        split <;> [exact htA; exact htB]
    rwa [heq] at h1
  have hI_ev_H₁ : evalCodeOn (M.extend (roPoset (FP (n + k))) hH₁).carrier k
      (interCode W₀ k F_pair)
      (dropFirst n k (val H₁ (fanLiftName (T.order (n + k)) (U (n + k))
        (hUn (n + k)) (hfam (n + k)) (T.z_name (n + k))))) := by
    obtain ⟨Bc₁, -, hCBc₁⟩ := hasEval_cantor_lift hsub01 hC₁m hEv₁
    obtain ⟨Bc₂, -, hCBc₂⟩ := hasEval_cantor_lift hsub01 hC₂m hEv₂
    have hz_tup_H₁ : dropFirst n k (val H₁ (fanLiftName (T.order (n + k)) (U (n + k))
        (hUn (n + k)) (hfam (n + k)) (T.z_name (n + k)))) ∈
        tuples (M.extend (roPoset (FP (n + k))) hH₁).carrier
          (cantorRealsIn (M.extend (roPoset (FP (n + k))) hH₁).carrier) (zfNat k) := by
      let hG₁_raw := roPreFilter_generic hH₁
      have hG₁_fan := hG₁_raw.choose
      have hW₁_eq : (M.extend (roPoset (FP (n + k))) hH₁).carrier =
          (M.extend (FP (n + k)) hG₁_fan).carrier := hG₁_raw.choose_spec.2.symm
      rw [val_fanLiftName (hUn (n + k)) (hfam (n + k)) hH₁ (T.z_isName (n + k)).isName]
      have hG₁ := fanProd_fst_generic hG₁_fan
      have hsub_f : (M.extend (T.order (n + k)) hG₁).carrier ⊆
          (M.extend (roPoset (FP (n + k))) hH₁).carrier := by
        rw [hW₁_eq, fanProd_extension hG₁_fan]
        exact subset_genericExtension _ (fanProd_snd_generic hG₁_fan).one_mem
      exact dropFirst_mem_tuples_fsf
        (cantorRealsIn_mem (M := (M.extend (roPoset (FP (n + k))) hH₁).carrier))
        (cantor_tuples_sub hsub_f (n + k) (T.z_mem_tuples (n + k) _ hG₁))
    refine (evalCodeOn_interCode_of_sub hsub01 hFpm
      (fun m hm ↦ by rw [hFp_app m hm]; split <;> [exact hC₁sub; exact hC₂sub])
      (A := fun m ↦ if m = zfNat 0 then Bc₁ else Bc₂)
      (fun m hm ↦ by rw [hFp_app m hm]; split <;> [exact hCBc₁; exact hCBc₂])
      hz_tup_H₁).mpr fun m hm ↦ ?_
    rw [hFp_app m hm]; split <;> [exact hev₁_H₁; exact hev₂_H₁]
  exact fan_hcode_nonpos_ro T U hUn hfam hext hLim hz_X hnonpos_g htr n k H₀ hH₀
    (interCode W₀ k F_pair) (A ∩ B) hI_mem hI_ev_X hnp H₁ hH₁ hproj₁ hI_ev_H₁

/-! ### 5. `ReadTableTower.fan_step_of_ultra` -/

set_option linter.longDeclaration false in
/-- Complete Laver-fan (`L`) step on `ReadTableTower`, assembling
`ReadTupleTower.fan_step` with `fan_hquot`, `fan_hcode_nonpos_ro`,
`fan_hcode_pos`, and `FanReadAll.exists_fan_read_table`. -/
@[nolint defsWithUnderscore]
def ReadTableTower.fan_step_of_ultra (T : ReadTableTower M X)
    (U : ℕ → ZFSet.{u})
    (hUn : ∀ n, Name (T.order n) (U n))
    (hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)))
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (M.extend (T.order n)
          ((strongCompleteEmbed T.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T.toStrongThetaTower n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t)
    (hLim : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn n).value hG) (hfam n G hG)) X (zfNat k))
    (hz_X : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      val G (T.z_name n) ∈ tuples (M.extend (T.order n) hG).carrier
        (cantorRealsIn (M.extend (T.order n) hG).carrier) (zfNat n))
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        ∀ C' D', C' ∈ (M.extend (T.order n) hG₀).carrier →
          HasEval (M.extend (T.order n) hG₀).carrier X (zfNat k) C' D' →
          ¬ Positive (M.extend (T.order n) hG₀).carrier X (zfNat k) D' →
          ¬ evalCodeOn (M.extend (T.order (n + k)) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        LargeTransfer (M.extend (T.order n) hG₀).carrier
          (M.extend (T.order (n + k)) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          X y k) :
    ReadTableTower M X where
  toReadTupleTower := T.toReadTupleTower.fan_step U hUn hfam hext
    (fan_hquot T.toReadTupleTower U hUn hfam hext hLim hz_X hnonpos_g htr)
    T.read_tab
    (fan_hcode_nonpos_ro T.toReadTupleTower U hUn hfam hext hLim hz_X hnonpos_g htr)
    (fan_hcode_pos T.toReadTupleTower U hUn hfam hext hLim hz_X hnonpos_g htr)
  read_tab := fun n hn H₀ hH₀ ↦ by
    let FP := fun m ↦ fanProdPoset (T.order m) (U m) (hUn m) (hfam m)
    let i_0n := strongCompleteEmbed T.toStrongThetaTower 0 n
    let emb := Classical.choose
      (fanProd_complete_embed_spec i_0n
        (hUP := hUn 0) (hUQ := hUn (0 + n)) (hfP := hfam 0) (hfQ := hfam (0 + n))
        (hext 0 n))
    let hemb : emb.fn = fanEmbedFn i_0n (U 0) (U (0 + n)) :=
      Classical.choose_spec
        (fanProd_complete_embed_spec i_0n
          (hUP := hUn 0) (hUQ := hUn (0 + n)) (hfP := hfam 0) (hfQ := hfam (0 + n))
          (hext 0 n))
    obtain ⟨hG₀_fan, hro₀, hW₀_eq⟩ := roPreFilter_generic hH₀
    have hG₀ := fanProd_fst_generic hG₀_fan
    have hK₀ := fanProd_snd_generic hG₀_fan
    let W₀ := (M.extend (roPoset (FP 0)) hH₀).carrier
    have : TransitiveModel W₀ := (M.extend (roPoset (FP 0)) hH₀).model
    have hsub₀ : (M.extend (T.order 0) hG₀).carrier ⊆ W₀ := fun x hx ↦ by
      have h1 := projImage_ext_sub (hasProjection_fanFst (hUn 0) (hfam 0)) hG₀_fan (by
        change x ∈ genericExtension _ _ _ at hx ⊢
        rwa [projImage_fanFst_eq_fanFst (hUn 0) (hfam 0) hG₀_fan])
      rw [hW₀_eq] at h1
      exact h1
    obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T.read_tab n hn _ hG₀
    have hcbm : codeBase (zfNat n) ∈ (M.extend (T.order 0) hG₀).carrier := codeBase_mem_fsf n
    have hcbmW : codeBase (zfNat n) ∈ W₀ := hsub₀ hcbm
    have hpcbmW : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcbmW
    have hfF' : ZFSet.IsFunc (T.order n).P (powersetIn W₀ (codeBase (zfNat n))) f_read :=
      ⟨fun z hz ↦ by
        obtain ⟨q, hq, C, hC, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
        obtain ⟨hCm, hCsub⟩ := (mem_powersetIn hcbm).mp hC
        exact ZFSet.pair_mem_prod.mpr ⟨hq, (mem_powersetIn hcbmW).mpr ⟨hsub₀ hCm, hCsub⟩⟩,
       hfF.2⟩
    have hfEv' : ∀ q ∈ (T.order n).P,
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) B := fun q hq ↦ by
      obtain ⟨B, -, hBe⟩ := hfEv q hq
      have hCm := ((mem_powersetIn hcbm).mp (apply_mem_codomain hfF hq)).1
      exact hasEval_cantor_lift hsub₀ hCm hBe
    have hb₀_mem : branch (fanSnd (T.order 0) (U 0) (hUn 0) (hfam 0)
        (roPreFilter (FP 0) H₀) hG₀_fan) ∈ omegaFunsIn W₀ := by
      have h1 := CaptureFan.System.branch_mem
        (F := familySystem ((hUn 0).value hG₀) (hfam 0 _ hG₀)) hK₀
      have hEq : ((M.extend (T.order 0) hG₀).extend _ hK₀).carrier = W₀ := by
        rw [← fanProd_extension hG₀_fan, hW₀_eq]
      exact mem_omegaFunsIn.mpr ⟨hEq ▸ (mem_omegaFunsIn.mp h1).1, (mem_omegaFunsIn.mp h1).2⟩
    obtain ⟨f_read', hf'M, hf'F, hf'Ev, hf'Read⟩ :=
      exists_fan_read_table (W₀ := (M.extend (roPoset (FP 0)) hH₀).carrier)
        (T.ccc n) (hUn n) (hfam n) hn
        (subset_genericExtension (roPoset (FP 0)) hH₀.one_mem)
        (hsub₀ hfM) hfF' hfEv' hb₀_mem
    exact ⟨f_read', hf'M, hf'F, hf'Ev, fun H₁ hH₁ hproj q hq ↦ by
      have hcast_H : ∀ {a b : ℕ} (h : a = b) (H : Set ZFSet.{u})
          (ha : IsGeneric (roPoset (FP a)) H) (hb : IsGeneric (roPoset (FP b)) H),
          (M.extend (roPoset (FP a)) ha).carrier = (M.extend (roPoset (FP b)) hb).carrier := by
        intro a b h H ha hb; subst h; rfl
      have hH₁_0n : IsGeneric (roPoset (FP (0 + n))) H₁ := (Nat.zero_add n).symm ▸ hH₁
      have hproj_0n : projImage (roPoset (FP 0)) (roProjGraph emb) H₁ = H₀ := hproj
      have hpre_eq := emb_preimage_eq_of_roProj emb hH₀ hH₁_0n hproj_0n
      let hG₁_fan := (roPreFilter_generic hH₁).choose
      have hG₁_0n_fan : IsGeneric (FP (0 + n)) (roPreFilter (FP (0 + n)) H₁) :=
        (Nat.zero_add n).symm ▸ hG₁_fan
      have hW₁_eq := (roPreFilter_generic hH₁).choose_spec.2
      have hG₁ := fanProd_fst_generic hG₁_fan
      have hG₁_0n := fanProd_fst_generic hG₁_0n_fan
      have hsub₀₁ : W₀ ⊆ (M.extend (roPoset (FP n)) hH₁).carrier := by
        have h1 := projImage_ext_sub (hasProjection_roProj emb) hH₁_0n
        have hGeq : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
            (h1 : IsGeneric (roPoset (FP 0)) G') (h2 : IsGeneric (roPoset (FP 0)) G''),
            (M.extend (roPoset (FP 0)) h1).carrier = (M.extend (roPoset (FP 0)) h2).carrier := by
          intro G' G'' h h1 h2; subst h; rfl
        rw [hGeq hproj_0n _ hH₀] at h1
        rwa [hcast_H (Nat.zero_add n) H₁ hH₁_0n hH₁] at h1
      have hbr_eq : branch (fanSnd (T.order n) (U n) (hUn n) (hfam n)
          (roPreFilter (FP n) H₁) hG₁_fan) =
          branch (fanSnd (T.order 0) (U 0) (hUn 0) (hfam 0)
            (roPreFilter (FP 0) H₀) hG₀_fan) := by
        have h1 := fan_branch_eq_of_emb i_0n emb hemb hG₁_0n_fan
        have hcast : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
            (h1 : IsGeneric (FP 0) G') (h2 : IsGeneric (FP 0) G''),
            branch (fanSnd (T.order 0) (U 0) (hUn 0) (hfam 0) G' h1) =
            branch (fanSnd (T.order 0) (U 0) (hUn 0) (hfam 0) G'' h2) := by
          intro G' G'' h h1 h2; subst h; rfl
        have hcast_n : ∀ {a b : ℕ} (h : a = b) (H : Set ZFSet.{u})
            (ha : IsGeneric (FP a) (roPreFilter (FP a) H))
            (hb : IsGeneric (FP b) (roPreFilter (FP b) H)),
            branch (fanSnd (T.order b) (U b) (hUn b) (hfam b) (roPreFilter (FP b) H) hb) =
            branch (fanSnd (T.order a) (U a) (hUn a) (hfam a) (roPreFilter (FP a) H) ha) := by
          intro a b h H ha hb; subst h; rfl
        have h2 := hcast hpre_eq (emb.preimage_isGeneric hG₁_0n_fan) hG₀_fan
        exact (hcast_n (Nat.zero_add n) H₁ hG₁_0n_fan hG₁_fan).trans (h1.trans h2)
      have hproj_T : projImage (T.order 0) (T.forget 0 n)
          (fanFst (T.order n) (roPreFilter (FP n) H₁)) =
          fanFst (T.order 0) (roPreFilter (FP 0) H₀) := by
        have h1 := strong_preimage_eq_projImage T.toStrongThetaTower 0 n
          (fanFst (T.order (0 + n)) (roPreFilter (FP (0 + n)) H₁)) hG₁_0n
        have h2 := fanProd_fst_preimage i_0n emb hemb hG₁_0n_fan
        have hcast_f : ∀ {a b : ℕ} (h : a = b) (H : Set ZFSet.{u}),
            fanFst (T.order b) (roPreFilter (FP b) H) =
            fanFst (T.order a) (roPreFilter (FP a) H) := by intro a b h H; subst h; rfl
        rw [hcast_f (Nat.zero_add n) H₁, ← h1, ← h2, hpre_eq]
      have hread_G₁ : ∀ r ∈ (T.order n).P, r ∈ fanFst (T.order n) (roPreFilter (FP n) H₁) ↔
          evalCodeOn (M.extend (roPoset (FP n)) hH₁).carrier n (apply f_read r)
            (val H₁ (fanLiftName (T.order n) (U n) (hUn n) (hfam n) (T.z_name n))) := by
        intro r hr
        have hsub₁ : (M.extend (T.order n) hG₁).carrier ⊆
            (M.extend (roPoset (FP n)) hH₁).carrier := by
          rw [← hW₁_eq, fanProd_extension hG₁_fan]
          exact subset_genericExtension _ (fanProd_snd_generic hG₁_fan).one_mem
        have hsub01 : (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (T.order n) hG₁).carrier := by
          have h1 := projImage_ext_sub (T.proj 0 n) hG₁_0n
          have hproj_0n_T : projImage (T.order 0) (T.forget 0 n)
              (fanFst (T.order (0 + n)) (roPreFilter (FP (0 + n)) H₁)) =
              fanFst (T.order 0) (roPreFilter (FP 0) H₀) := by
            have h1 := strong_preimage_eq_projImage T.toStrongThetaTower 0 n
              (fanFst (T.order (0 + n)) (roPreFilter (FP (0 + n)) H₁)) hG₁_0n
            have h2 := fanProd_fst_preimage i_0n emb hemb hG₁_0n_fan
            exact h1.symm.trans (h2.symm.trans (congrArg _ hpre_eq))
          have hGeq : ∀ {G' G'' : Set ZFSet.{u}} (h : G' = G'')
              (h1 : IsGeneric (T.order 0) G') (h2 : IsGeneric (T.order 0) G''),
              (M.extend (T.order 0) h1).carrier = (M.extend (T.order 0) h2).carrier := by
            intro G' G'' h h1 h2; subst h; rfl
          have hcast_t : ∀ {a b : ℕ} (h : a = b) (H : Set ZFSet.{u})
              (ha : IsGeneric (T.order a) (fanFst (T.order a) (roPreFilter (FP a) H)))
              (hb : IsGeneric (T.order b) (fanFst (T.order b) (roPreFilter (FP b) H))),
              (M.extend (T.order a) ha).carrier = (M.extend (T.order b) hb).carrier := by
            intro a b h H ha hb; subst h; rfl
          rw [hGeq hproj_0n_T _ hG₀] at h1
          rwa [hcast_t (Nat.zero_add n) H₁ hG₁_0n hG₁] at h1
        have hCm := ((mem_powersetIn hcbm).mp (apply_mem_codomain hfF hr)).1
        obtain ⟨Br, -, hBr⟩ := hfEv r hr
        rw [hfRead _ hG₁ hproj_T r hr,
          val_fanLiftName (hUn n) (hfam n) hH₁ (T.z_isName n).isName]
        exact evalCodeOn_abs hsub₁ (T.z_mem_tuples n _ hG₁)
          (hasEval_cantor_lift hsub01 hCm hBr)
          (hasEval_cantor_lift (hsub01.trans hsub₁) hCm hBr)
      exact hf'Read H₁ hH₁ hsub₀₁ hbr_eq hread_G₁ (T.z_isName n).isName
        (T.z_mem_tuples n _ hG₁) q hq⟩

end TopologyByExample.Forcing.CaptureTheta
