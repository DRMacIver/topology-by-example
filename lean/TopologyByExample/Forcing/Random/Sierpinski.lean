/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Random.AvoidanceDense
public import TopologyByExample.Forcing.Random.CantorReals
public import TopologyByExample.Forcing.Random.Complement
public import TopologyByExample.Forcing.Random.Cylinders
public import TopologyByExample.Forcing.Random.FiniteExhaustion
public import TopologyByExample.Forcing.Random.MeasureAlgebra
public import TopologyByExample.Forcing.Random.NullAvoidance
public import TopologyByExample.Forcing.Random.SouslinTrees
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp

/-!
# Random reals form a Sierpiński set

A random point avoids every null set whose code does not depend on its block. So the first `ℵ₁`
random points form a Sierpiński set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) extended the two forcing profiles under
the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomSierpinski

/-- For any finite prefix `s ⊆ rndReal α` and any condition `q ∈ G`, there is an extension
`w ∈ G` of `q` that forces every bit of `s` along `J_α`. -/
private theorem rndReal_exists_forcesSeq (M : CTM.{u}) {κ π α : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M.carrier) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (hακ : α ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    {q s : ZFSet.{u}} (hqG : q ∈ G) (hsB : s ∈ rndBinSeqs.{u})
    (hsSub : s ⊆ rndReal M hκM hωκ π G α) :
    let poset := randomPoset M.carrier κ hκM hωκ
    ∃ w ∈ G, poset.Le w q ∧ rndForcesSeq M.carrier κ π α w s := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hRealSpec := rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj hακ hG
  have hStep : ∀ m : ℕ, m ≤ n → ∃ w ∈ G, poset.Le w q ∧
      rndForcesSeq M.carrier κ π α w (restrict s (zfNat.{u} m)) := by
    intro m; induction m with
    | zero =>
      intro _
      obtain ⟨eq, heqF, Tq, hTqP, hqEq, _, _, _, _⟩ :=
        (mem_randomPoset_P hκM hωκ).mp (hG.toIsFilter.subset hqG)
      refine ⟨q, hqG, poset.le_refl q (hG.toIsFilter.subset hqG), eq, heqF, Tq, hTqP, hqEq,
        fun r hr => ?_⟩
      exfalso; exact ZFSet.notMem_empty r (ZFSet.mem_inter.mp (dom_restrict ▸ hr)).2
    | succ m ih =>
      intro hm
      obtain ⟨w₁, hw₁G, hw₁Le, hw₁F⟩ := ih (Nat.le_of_succ_le hm)
      have hpa := ZFSet.pair_mem_prod.mpr ⟨hακ, zfNat_mem_omega m⟩
      let x := apply π (ZFSet.pair α (zfNat.{u} m))
      have hxκ : x ∈ κ := apply_mem_codomain hπInj.1 hpa
      have hπx : ZFSet.pair (ZFSet.pair α (zfNat.{u} m)) x ∈ π :=
        pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm ▸ hpa)
      obtain ⟨hDM, hDDense⟩ := rnd_decide_bit_dense (M := M.carrier) hκM hωκ hxκ
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDDense
      obtain ⟨w, hwG, hww₁, hwp⟩ := hG.toIsFilter.directed hw₁G hpG
      have hwP := hG.toIsFilter.subset hwG
      obtain ⟨ew, hewF, Tw, hTwP, rfl, hewInj, _, hPrw, _⟩ := (mem_randomPoset_P hκM hωκ).mp hwP
      obtain ⟨_, ep, hepF, Tp, hTpP, rfl, ip, hipW, hipx, hForb⟩ := ZFSet.mem_sep.mp hpD
      obtain ⟨_, _, hRanP, hTwSubP⟩ := (randomPoset_le_iff hκM hωκ).mp hwp
      obtain ⟨_, _, _, _, _, hepInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp
        (hG.toIsFilter.subset hpG)
      have hxRanW : x ∈ ran ew := hRanP (mem_ran.mpr ⟨ip, hipx⟩)
      obtain ⟨iw, hiwx⟩ := mem_ran.mp hxRanW
      have hiwW : iw ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hewInj.1.1 hiwx)).1
      have hForbW : ∀ b₀ ∈ zfNat.{u} 2, (∀ t ∈ Tp, ZFSet.pair ip b₀ ∉ t) →
          ∀ t ∈ Tw, ZFSet.pair iw b₀ ∉ t := fun b₀ hb₀ hTp t htTw hMem => by
        obtain ⟨ipV, rfl⟩ := mem_omega_iff.mp hipW
        obtain ⟨u, huTp, hDomU, hAg⟩ :=
          (ZFSet.mem_sep.mp (hTwSubP htTw)).2 (zfNat (ipV + 1)) (zfNat_mem_omega _)
        exact hTp u huTp (hAg iw (mem_dom.mpr ⟨b₀, hMem⟩) (zfNat ipV)
          (zfNat_mem_iff.mpr (Nat.lt_succ_self ipV)) x (mem_ran.mpr ⟨zfNat ipV, hipx⟩)
          hiwx hipx b₀ hb₀ hMem)
      have hF₁ := rndForcesSeq_mono hκM hωκ hww₁ hw₁F
      obtain ⟨_, _, _, _, hEqW, hF₁All⟩ := hF₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqW
      refine ⟨ZFSet.pair ew Tw, hwG, poset.le_trans hww₁ hw₁Le, ew, hewF, Tw, hTwP, rfl,
        fun r hr b hb hrb => ?_⟩
      have hrSucc : r ∈ insert (zfNat.{u} m) (zfNat.{u} m) :=
        (ZFSet.mem_inter.mp (dom_restrict ▸ hr)).2
      rcases ZFSet.mem_insert_iff.mp hrSucc with rfl | hrm
      · have hRealF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) (rndReal M hκM hωκ π G α) := by
          have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
          exact ((mem_cantorRealsIn (M := (M.extend poset hG).carrier)).mp hRealSpec.1).2
        have hrbReal : ZFSet.pair (zfNat.{u} m) b ∈ rndReal M hκM hωκ π G α :=
          hsSub (mem_restrict.mp hrb).1
        refine ⟨iw, hiwW, _, hpa, rfl, x, hxκ, hπx, hiwx, fun hb1 => ?_, fun hb0 => ?_⟩
        · rcases hForb with hF0 | hF1
          · exact hForbW (zfNat 0) (zfNat_mem_iff.mpr (by omega)) hF0
          · exfalso
            have h0Real := hRealSpec.2.2 ep Tp ip (zfNat m) x hpG hipW (zfNat_mem_omega m)
              hπx hipx hF1
            exact zfNat_zero_ne_zfNat_one
              ((isFunction_of_isFunc hRealF).2 _ (zfNat 0) (zfNat 1) h0Real (hb1 ▸ hrbReal))
        · rcases hForb with hF0 | hF1
          · exfalso
            have h1Real := hRealSpec.2.1 ep Tp ip (zfNat m) x hpG hipW (zfNat_mem_omega m)
              hπx hipx hF0
            exact zfNat_zero_ne_zfNat_one
              ((isFunction_of_isFunc hRealF).2 _ (zfNat 0) (zfNat 1) (hb0 ▸ hrbReal) h1Real)
          · exact hForbW (zfNat 1) (zfNat_mem_iff.mpr (by omega)) hF1
      · have hrDom1 : r ∈ dom (restrict s (zfNat.{u} m)) :=
          dom_restrict.symm ▸ ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (dom_restrict ▸ hr)).1, hrm⟩
        exact hF₁All r hrDom1 b hb (mem_restrict.mpr ⟨(mem_restrict.mp hrb).1, r, hrm, b, rfl⟩)
  obtain ⟨w, hwG, hwLe, hwF⟩ := hStep n le_rfl
  have hResEq : restrict s (zfNat.{u} n) = s := by
    ext pr; rw [mem_restrict]; constructor
    · exact fun h => h.1
    · intro hpr
      obtain ⟨r, hr, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
      exact ⟨hpr, r, hr, b, rfl⟩
  exact ⟨w, hwG, hwLe, hResEq ▸ hwF⟩

/-- If `c ∈ M[G]` is a `G_δ` null code whose membership relation `(k, s) ↦ s ∈ c(k)` is
represented by a nice antichain map `Φ : (ω × 2^{<ω}) → A(P)` supported on `ran e_I` disjoint from
`J_α = { π(α, n) | n ∈ ω }`, then `rndReal α` avoids the null set coded by `c`. -/
theorem rndReal_avoids_nullCode (M : CTM.{u}) {κ π α e_I Φ c : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hπM : π ∈ M.carrier) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π) (hακ : α ∈ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hDisj : ∀ n ∈ ZFSet.omega.{u}, apply π (ZFSet.pair α n) ∉ ran e_I)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M.carrier (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M.carrier (randomPoset M.carrier κ hκM hωκ)))
    (hΦSupp : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ∀ u ∈ apply Φ x,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hcNull : letI := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).model
      IsNullCodeIn (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier c)
    (hΦRep : ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u},
      s ∈ apply c k ↔ ∃ u ∈ apply Φ (ZFSet.pair k s), u ∈ G) :
    ¬ InNullCode (rndReal M hκM hωκ π G α) c := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hDomM : ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem hW hB
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  have hαM : α ∈ M.carrier := TransitiveModel.trans hκM hακ
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _
    (rndNullAvoid_dense_mem (M := M.carrier) hκM hωκ hπM hαM hΦM)
    (rnd_avoid_nullCode_dense (M := M.carrier) hκM hωκ hπM hπInj hακ he_IF he_IInj hCovI hDisj
      hΦFuns hΦSupp)
  rcases (ZFSet.mem_sep.mp hqD).2 with ⟨kW, hkW, hB1⟩ | ⟨kW, hkW, hB2⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    intro hInNull
    refine hInNull k fun s hsB hsSub => ?_
    obtain ⟨w, hwG, hwLe, hwF⟩ := rndReal_exists_forcesSeq M hκM hωκ hπM hπInj hακ hG hqG hsB hsSub
    obtain ⟨A, _, ks, _, hksEq, hksA, u, huA, hComp⟩ :=
      hB1 s hsB w (hG.toIsFilter.subset hwG) hwLe hwF
    have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) s) :=
      (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
    -- Show `u` is compatible with `w` and lies in `apply Φ (k, s)` (wait: `w` might not be ≤ `u`!
    -- Instead use a dense set below `q`? Wait: `u` is compatible with EVERY `w ≤ q` forcing `s`,
    -- and since `rndForcesSeq` is preserved under extensions, `u ∈ apply Φ (k, s)` is PREDENSE
    -- below `w`!)
    have hPred : ∀ w' ∈ poset.P, poset.Le w' w →
        ∃ u' ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s), poset.Compat w' u' := fun w' hw'P hw'Le => by
      obtain ⟨A', _, ks', _, hks'Eq, hks'A, u', hu'A, hComp'⟩ :=
        hB1 s hsB w' hw'P (poset.le_trans hw'Le hwLe)
          (rndForcesSeq_mono hκM hωκ hw'Le hwF)
      have hA'Eq : A' = apply Φ (ZFSet.pair (zfNat.{u} k) s) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hks'Eq ▸ hks'A)).symm
      exact ⟨u', hA'Eq ▸ hu'A, hComp'⟩
    -- Meet the dense set `D_hit = { r ∈ P | (∃ u' ∈ apply Φ (k, s), Le r u') ∨ ¬ Compat r w }`!
    let A0 := apply Φ (ZFSet.pair (zfNat.{u} k) s)
    have hA0M : A0 ∈ M.carrier :=
      ((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩))).1
    have hwM : w ∈ M.carrier := TransitiveModel.trans poset.P_mem (hG.toIsFilter.subset hwG)
    let Dhit := ZFSet.sep (fun r => (∃ u' ∈ A0, poset.Le r u') ∨ ¬ poset.Compat r w) poset.P
    have hDhitM : Dhit ∈ M.carrier := by
      have hRaw := (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
        (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 5 3))).not
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [A0, poset.le, poset.P, w]
        (by simp [hA0M, poset.le_mem, poset.P_mem, hwM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [poset, ForcingPoset.Le, ForcingPoset.Compat, envCons_zero, envCons_succ,
          envOfList, List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
    have hDhitDense : poset.IsDense Dhit := fun p hp => by
      by_cases hC : poset.Compat p w
      · obtain ⟨w', hw'P, hw'p, hw'w⟩ := hC
        obtain ⟨u', hu'A0, r, hrP, hrw', hru'⟩ := hPred w' hw'P hw'w
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨u', hu'A0, hru'⟩⟩, poset.le_trans hrw' hw'p⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, Or.inr hC⟩, poset.le_refl p hp⟩
    obtain ⟨r, hrG, hrD⟩ := hG.meets_dense Dhit hDhitM hDhitDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨u', hu'A0, hru'⟩ | hInc
    · exact (hΦRep (zfNat k) (zfNat_mem_omega k) s hsB).mpr
        ⟨u', hu'A0, hG.toIsFilter.upward hrG
          (((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc
            (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩))).2.1 hu'A0) hru'⟩
    · exact (hInc (hG.toIsFilter.compat hrG hwG)).elim
  · exfalso
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    rcases hB2 with ⟨s, hsB, t, htB, hts, ⟨A, _, ks, _, hksEq, hksA, u, huA, hqu⟩, hIncT⟩ |
      ⟨nW, hnW, S, hSPow, hDecS, hNotCompl⟩
    · have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) s) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
      have huP : u ∈ poset.P :=
        ((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩))).2.1 (hAEq ▸ huA)
      have hsIn : s ∈ apply c (zfNat.{u} k) :=
        (hΦRep (zfNat k) (zfNat_mem_omega k) s hsB).mpr
          ⟨u, hAEq ▸ huA, hG.toIsFilter.upward hqG huP hqu⟩
      have hPrK := (hcNull.2 k).1
      obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp htB
      have hDomT : dom t = mW := dom_eq_of_isFunc htF
      have htSubDom : mW ⊆ dom s := fun x hx => by
        obtain ⟨y, hxy⟩ := mem_dom.mp (hDomT.symm ▸ hx)
        exact mem_dom.mpr ⟨y, hts hxy⟩
      have htEqRes : t = restrict s mW := by
        obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hsB
        ext pr; rw [mem_restrict]; constructor
        · intro hpr
          obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hpr)
          exact ⟨hts hpr, x, hx, y, rfl⟩
        · rintro ⟨hprs, x, hx, y, rfl⟩
          obtain ⟨y', hxy'⟩ := mem_dom.mp (hDomT.symm ▸ hx)
          exact (isFunction_of_isFunc hsF).2 x y y' hprs (hts hxy') ▸ hxy'
      have htIn : t ∈ apply c (zfNat.{u} k) := htEqRes ▸ hPrK.1.2 s hsIn mW hmW htSubDom
      obtain ⟨u', hu'Φ, hu'G⟩ := (hΦRep (zfNat k) (zfNat_mem_omega k) t htB).mp htIn
      have hkt := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, htB⟩
      have hPairΦ :=
        pair_apply_mem (isFunction_of_isFunc hΦFunc) ((dom_eq_of_isFunc hΦFunc).symm ▸ hkt)
      exact hIncT _ (mem_ran.mpr ⟨_,
        hPairΦ⟩) _ hkt rfl hPairΦ u' hu'Φ (hG.toIsFilter.compat hqG hu'G)
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      have hSM : S ∈ M.carrier := ((TransitiveModel.mem_powersetIn hB).mp hSPow).1
      have hLevEq : rndLevelSet S n = cantorLevelSet (apply c (zfNat.{u} k)) n := by
        ext v
        have hvB : rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
          ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v)
        have hvDom : dom (rndOfFinBool.{u} v) = zfNat.{u} n :=
          dom_eq_of_isFunc (rndOfFinBool_isFunc v)
        have hEqDef : rndOfFinBool.{u} v = ZFSet.sep (fun pr => ∃ i : Fin n,
            pr = ZFSet.pair (zfNat.{u} i.val) (if v i then zfNat.{u} 1 else ∅))
            (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := by
          ext pr; rw [ZFSet.mem_sep]; constructor
          · intro hpr
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc v).1 hpr)
            obtain ⟨i, hi, rfl⟩ := (pair_mem_rndOfFinBool_iff v a b).mp hpr
            refine ⟨(rndOfFinBool_isFunc v).1 hpr, i, ?_⟩
            cases v i <;> simp [hi]
          · rintro ⟨_, i, rfl⟩
            refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨i, rfl, ?_⟩
            cases v i <;> rfl
        have hMemCant : v ∈ cantorLevelSet (apply c (zfNat.{u} k)) n ↔
            rndOfFinBool.{u} v ∈ apply c (zfNat.{u} k) := by
          classical simp only [cantorLevelSet, Finset.mem_filter, Finset.mem_univ, true_and, hEqDef]
        rw [mem_rndLevelSet, hMemCant]
        rcases hDecS (rndOfFinBool.{u} v) hvB hvDom with
            ⟨hInS, A, _, ks, _, hksEq, hksA, u, huA, hqu⟩ | ⟨hOutS, hInc⟩
        · have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)) :=
            (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
          have huP : u ∈ poset.P :=
            ((mem_antichainsIn poset).mp (apply_mem_codomain hΦFunc
              (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hvB⟩))).2.1 (hAEq ▸ huA)
          exact ⟨fun _ => (hΦRep (zfNat k) (zfNat_mem_omega k) _ hvB).mpr
            ⟨u, hAEq ▸ huA, hG.toIsFilter.upward hqG huP hqu⟩, fun _ => hInS⟩
        · refine ⟨fun h => (hOutS h).elim, fun hInC => ?_⟩
          obtain ⟨u, huΦ, huG⟩ := (hΦRep (zfNat k) (zfNat_mem_omega k) _ hvB).mp hInC
          have hks := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hvB⟩
          have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
            ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
          exact (hInc _ (mem_ran.mpr ⟨_, hPairΦ⟩) _ hks rfl hPairΦ u huΦ
            (hG.toIsFilter.compat hqG huG)).elim
      have hCard := (hcNull.2 k).2 n
      rw [← hLevEq] at hCard
      exact hNotCompl ((rndComplInj_null_iff (M := M.carrier) hW
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1))) hSM).mpr hCard)

/-- Given a pairing injection `π : κ × ω ↪ κ` and a subset `J ∈ M` injecting into `lam`, the set
of coordinates `α ∈ A` whose `π`-block meets `J` lies in `M` and injects into `lam`. -/
theorem rnd_bad_coords_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ π A J lam : ZFSet.{u}}
    (hκM : κ ∈ M) (hπM : π ∈ M) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    (hAM : A ∈ M) (hJM : J ∈ M) (hLamM : lam ∈ M) (hJInj : HasInjectionIn M J lam) :
    let Bad := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
      pa = ZFSet.pair α n ∧ ∃ y ∈ J, ZFSet.pair pa y ∈ π) A
    Bad ∈ M ∧ HasInjectionIn M Bad lam := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hκM hW
  let Bad := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
      pa = ZFSet.pair α n ∧ ∃ y ∈ J, ZFSet.pair pa y ∈ π) A
  have hBadM : Bad ∈ M := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 2 1 0).and
      (PureDelta0.bex 5 (PureDelta0.pair_mem 1 0 7))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, J, π]
      (by simp [hW, hκWM, hJM, hπM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  let sur := ZFSet.sep (fun pr => ∃ y ∈ J, ∃ α ∈ Bad, pr = ZFSet.pair y α ∧
      ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
        pa = ZFSet.pair α n ∧ ZFSet.pair pa y ∈ π) (ZFSet.prod J Bad)
  have hSurM : sur ∈ M := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.pair_mem 0 3 9))))))
    have hD1 := hRaw.toDefinable1 (M :=
      M) [J, Bad, ZFSet.omega.{u}, ZFSet.prod κ ZFSet.omega.{u}, π]
      (by simp [hJM, hBadM, hW, hκWM, hπM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hJM hBadM)
  have hDomSurM : dom sur ∈ M := dom_mem hSurM
  have hDomSurInj : HasInjectionIn M (dom sur) lam :=
    hasInjectionIn_trans hDomSurM hJM hLamM
      (hasInjectionIn_of_subset hDomSurM fun y hy =>
        let ⟨α, hyα⟩ := mem_dom.mp hy; (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hyα)).1) hJInj
  refine ⟨hBadM, hasInjectionIn_trans hBadM hDomSurM hLamM
    (hasInjectionIn_of_hasSurjectionIn hBadM hDomSurM ⟨sur, hSurM,
      ⟨fun pr hpr => let ⟨y, _, α, hα, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨α, hE ▸ hpr⟩, hα⟩,
       fun y hy => ?_⟩, fun α hα => ?_⟩) hDomSurInj⟩
  · obtain ⟨α, hyα⟩ := mem_dom.mp hy
    refine ⟨α, hyα, fun α' hyα' => ?_⟩
    obtain ⟨_, _, _, _, _, hp1, n1, _, pa1, hpa1, rfl, hπ1⟩ := ZFSet.mem_sep.mp hyα
    obtain ⟨_, _, _, _, _, hp2, n2, _, pa2, hpa2, rfl, hπ2⟩ := ZFSet.mem_sep.mp hyα'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact (ZFSet.pair_inj.mp (hπInj.2 _ hpa2 _ hpa1 _
      (ZFSet.pair_mem_prod.mp (hπInj.1.1 hπ1)).2 hπ2 hπ1)).1
  · obtain ⟨_, n, hn, pa, hpa, rfl, y, hyJ, hπy⟩ := ZFSet.mem_sep.mp hα
    have hyα : ZFSet.pair y α ∈ sur := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hyJ, hα⟩, y, hyJ, α, hα, rfl, n, hn, _, hpa, rfl, hπy⟩
    exact ⟨y, mem_dom.mpr ⟨α, hyα⟩, hyα⟩

/-- Build the injective enumeration `e : ℵ₁^{MG} ↪ cantorRealsIn MG` sending `α ↦ rndReal α`. -/
private theorem rnd_exists_sierpinski_enum (M : CTM.{u}) {κ π : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ) (h1Sub : aleph1In M.carrier ⊆ κ)
    (hπM : π ∈ M.carrier) (hπInj : IsInjection (ZFSet.prod κ ZFSet.omega.{u}) κ π)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    let poset := randomPoset M.carrier κ hκM hωκ
    let MG := (M.extend poset hG).carrier
    letI : TransitiveModel MG := (M.extend poset hG).model
    ∃ e ∈ MG, IsInjection (aleph1In MG) (cantorRealsIn MG) e ∧
      ∀ α ∈ aleph1In MG, ∀ x ∈ cantorRealsIn MG,
        ZFSet.pair α x ∈ e ↔ x = rndReal M hκM hωκ π G α := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc : HasCCC M.carrier poset := randomPoset_hasCCC (M := M.carrier) hκM hωκ
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have hω1MG : aleph1In MG ∈ MG := aleph1In_mem
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  let GSet := genericSet poset G
  have hGSetMG : GSet ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  let ESet := TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}
  have hESetM : ESet ∈ M.carrier := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M.carrier := TransitiveModel.powersetIn_mem hB
  have hκWM : ZFSet.prod κ ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.prod_mem hκM hW
  have h0M : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let e := ZFSet.sep (fun pr => ∃ α ∈ aleph1In MG, ∃ x ∈ cantorRealsIn MG,
      pr = ZFSet.pair α x ∧ ∀ n ∈ ZFSet.omega.{u},
        (ZFSet.pair n (zfNat.{u} 1) ∈ x ↔
          ∃ p ∈ GSet, ∃ e₀ ∈ ESet, ∃ T₀ ∈ TSet, p = ZFSet.pair e₀ T₀ ∧
            ∃ i ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u}, pa = ZFSet.pair α n ∧
              ∃ y ∈ κ, ZFSet.pair pa y ∈ π ∧ ZFSet.pair i y ∈ e₀ ∧
                ∀ s ∈ T₀, ZFSet.pair i (zfNat.{u} 0) ∉ s))
    (ZFSet.prod (aleph1In MG) (cantorRealsIn MG))
  have heMG : e ∈ MG := by
    let oneBit := PureDelta0.bex 8 (PureDelta0.bex 10 (PureDelta0.bex 12
      ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 9 (PureDelta0.bex 15
        ((PureDelta0.isPair 7 5 0).and (PureDelta0.bex 17 ((PureDelta0.pair_mem 1 0 19).and
          ((PureDelta0.pair_mem 2 0 4).and
            (PureDelta0.ball 3 (PureDelta0.pair_mem 3 21 0).not))))))))))
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 7 1).imp oneBit).and
        (oneBit.imp (PureDelta0.pair_mem 0 7 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph1In MG, cantorRealsIn MG, ZFSet.omega.{u}, zfNat.{u} 1, GSet, ESet, TSet,
        ZFSet.prod κ ZFSet.omega.{u}, κ, π, zfNat.{u} 0]
      (by simp [hω1MG, cantorRealsIn_mem (M := MG), hWMG, hSubMG h1M, hGSetMG,
        hSubMG hESetM, hSubMG hTSetM, hSubMG hκWM, hSubMG hκM, hSubMG hπM, hSubMG h0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [iff_iff_implies_and_implies, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hω1MG (cantorRealsIn_mem (M := MG)))
  have heChar : ∀ α ∈ aleph1In MG, ∀ x ∈ cantorRealsIn MG,
      ZFSet.pair α x ∈ e ↔ x = rndReal M hκM hωκ π G α := fun α hα1 x hxC => by
    have hακ : α ∈ κ := h1Sub (h1Eq ▸ hα1)
    have hrC := (rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj hακ hG).1
    have hxF := ((mem_cantorRealsIn (M := MG)).mp hxC).2
    have hrF := ((mem_cantorRealsIn (M := MG)).mp hrC).2
    constructor
    · intro hMem
      obtain ⟨_, _, _, _, _, hp, hIff⟩ := ZFSet.mem_sep.mp hMem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have h1Iff : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair n (zfNat.{u} 1) ∈ x ↔
          ZFSet.pair n (zfNat.{u} 1) ∈ rndReal M hκM hωκ π G α := fun n hn => by
        rw [hIff n hn]; unfold rndReal; rw [ZFSet.mem_sep]
        constructor
        · intro h
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, zfNat_mem_iff.mpr (by omega)⟩, n, hn,
            Or.inl ⟨rfl, ZFSet.mem_sep.mpr ⟨hn, h⟩⟩⟩
        · rintro ⟨_, n', _, ⟨hp', hOne⟩ | ⟨hp', _⟩⟩
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp'; exact (ZFSet.mem_sep.mp hOne).2
          · exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp hp').2.symm).elim
      ext pr; constructor <;> intro hpr
      · obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hxF.1 hpr)
        rcases eq_zero_or_one_of_mem_two hb with rfl | rfl
        · obtain ⟨br, hbr⟩ := mem_dom.mp ((dom_eq_of_isFunc hrF).symm ▸ hn)
          rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hrF.1 hbr)).2 with rfl | rfl
          · exact hbr
          · exfalso; exact zfNat_zero_ne_zfNat_one
              ((isFunction_of_isFunc hxF).2 n ∅ (zfNat 1) hpr ((h1Iff n hn).mpr hbr))
        · exact (h1Iff n hn).mp hpr
      · obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hpr)
        rcases eq_zero_or_one_of_mem_two hb with rfl | rfl
        · obtain ⟨bx, hbx⟩ := mem_dom.mp ((dom_eq_of_isFunc hxF).symm ▸ hn)
          rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hxF.1 hbx)).2 with rfl | rfl
          · exact hbx
          · exfalso; exact zfNat_zero_ne_zfNat_one
              ((isFunction_of_isFunc hrF).2 n ∅ (zfNat 1) hpr ((h1Iff n hn).mp hbx))
        · exact (h1Iff n hn).mpr hpr
    · rintro rfl
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hxC⟩, α, hα1, _, hxC, rfl,
        fun n hn => ?_⟩
      unfold rndReal; rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨_, _, _, ⟨hp', hOne⟩ | ⟨hp', _⟩⟩
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp'; exact (ZFSet.mem_sep.mp hOne).2
        · exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp hp').2.symm).elim
      · intro h
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, zfNat_mem_iff.mpr (by omega)⟩, n, hn,
          Or.inl ⟨rfl, ZFSet.mem_sep.mpr ⟨hn, h⟩⟩⟩
  refine ⟨e, heMG, ⟨⟨ZFSet.sep_subset, fun α hα1 => ?_⟩, fun α₁ hα₁ α₂ hα₂ x hx h1 h2 => ?_⟩,
    heChar⟩
  · have hrC := (rndReal_mem_cantorRealsIn M hκM hωκ hπM hπInj (h1Sub (h1Eq ▸ hα1)) hG).1
    exact ⟨rndReal M hκM hωκ π G α, (heChar α hα1 _ hrC).mpr rfl,
      fun x hx => (heChar α hα1 x (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hx)).2).mp hx⟩
  · have hEq1 := (heChar α₁ hα₁ x hx).mp h1
    have hEq2 := (heChar α₂ hα₂ x hx).mp h2
    by_contra hNe
    exact rndReal_injective M hκM hωκ hπM hπInj (h1Sub (h1Eq ▸ hα₁)) (h1Sub (h1Eq ▸ hα₂)) hNe hG
      (hEq1.symm.trans hEq2)

/-- For any `κ ∈ M` with `ℵ₁^M ⊆ κ` and a pairing injection `κ × ω ↪ κ` in `M`, forcing with
`randomPoset M κ` satisfies `ExistsSierpinskiSetIn`. -/
theorem randomPoset_existsSierpinskiSetIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ) (h1Sub : aleph1In M.carrier ⊆ κ)
    (hProdInj : HasInjectionIn M.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G) :
    letI := (M.extend (randomPoset M.carrier κ hκM hωκ) hG).model
    ExistsSierpinskiSetIn (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := randomPoset M.carrier κ hκM hωκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc : HasCCC M.carrier poset := randomPoset_hasCCC (M := M.carrier) hκM hωκ
  have hSubMG : M.carrier ⊆ MG := fun x hx => subset_genericExtension poset hG.one_mem hx
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have hω1MG : aleph1In MG ∈ MG := aleph1In_mem
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  obtain ⟨π, hπM, hπInj⟩ := hProdInj
  obtain ⟨e, heMG, heInj, heChar⟩ :=
    rnd_exists_sierpinski_enum M hκM hωκ h1Sub hπM hπInj hG
  let ESet := TransitiveModel.funsIn M.carrier ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M.carrier rndBinSeqs.{u}
  let S := ran e
  have hSMG : S ∈ MG := ran_mem heMG
  have hSSub : S ⊆ cantorRealsIn MG := fun x hx =>
    let ⟨α, hαx⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (heInj.1.1 hαx)).2
  have hSUnc : ¬ IsCountableIn MG S := fun hSCnt =>
    not_hasInjectionIn_cardSuccIn (M := MG) hWMG (hasInjectionIn_trans hω1MG hSMG hWMG
      ⟨e, heMG, ⟨fun pr hpr => let ⟨α, hα, _, _, hE⟩ := ZFSet.mem_prod.mp (heInj.1.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hE ▸ hpr⟩⟩, heInj.1.2⟩,
       fun α₁ hα₁ α₂ hα₂ x hx h1 h2 => heInj.2 α₁ hα₁ α₂ hα₂ x (hSSub hx) h1 h2⟩ hSCnt)
  refine ⟨S, hSMG, hSUnc, hSSub, fun c hcMG hcNull => ?_⟩
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hDomM : Dom ∈ M.carrier := TransitiveModel.prod_mem hW hB
  let Rc := ZFSet.sep (fun ks => ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ rndBinSeqs.{u},
      ks = ZFSet.pair k s ∧ ∃ T ∈ ran c, ZFSet.pair k T ∈ c ∧ s ∈ T) Dom
  change c ∈ MG at hcMG
  have hRcMG : Rc ∈ MG := by
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.mem 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := MG) [ZFSet.omega.{u}, rndBinSeqs.{u}, c]
      (by simp [hWMG, hSubMG hB, hcMG])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMG hDomM)
  obtain ⟨τ, hτM, hτName, hRcEq⟩ := hRcMG
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M poset hDomM hτM hτName
  have hΦRep : ∀ k ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u},
      s ∈ apply c k ↔ ∃ u ∈ apply Φ (ZFSet.pair k s), u ∈ G := fun k hk s hs => by
    have hks : ZFSet.pair k s ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩
    rw [← hΦIff _ hks G hG, hRcEq, ZFSet.mem_sep]
    have hcFunc := ((TransitiveModel.mem_funsIn hWMG
      (TransitiveModel.powersetIn_mem (hSubMG hB))).mp hcNull.1).2
    have hPairC :=
      pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hk)
    constructor
    · intro hsC
      exact ⟨hks, k, hk, s, hs, rfl, apply c k, mem_ran.mpr ⟨k, hPairC⟩, hPairC, hsC⟩
    · rintro ⟨_, _, _, _, _, hp, T, _, hkT, hsT⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hkT) ▸ hsT
  have hDomCntM : IsCountableIn M.carrier Dom :=
    hasInjectionIn_trans (M := M.carrier) hDomM (TransitiveModel.prod_mem hW hW) hW
      (hasInjectionIn_prod_map hW hB hW hW (hasInjectionIn_refl hW) isCountableIn_rndBinSeqs)
      (hasInjectionIn_omega_prod_omega (M := M.carrier))
  obtain ⟨hIM, hICntM⟩ := randomPoset_support_card_le (M := M.carrier) hκM hωκ hDomM hW
    isOrdinal_omega (fun _ h => h) hDomCntM hΦFuns
  let I := ZFSet.sep (fun ξ => ∃ x ∈ Dom, ∃ u ∈ apply Φ x,
      ∃ e_u ∈ ESet, ∃ T_u ∈ TSet, u = ZFSet.pair e_u T_u ∧
        ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i ξ ∈ e_u) κ
  let I' := I ∪ ZFSet.omega.{u}
  have hI'M : I' ∈ M.carrier := TransitiveModel.union_mem hIM hW
  have hI'CntM : IsCountableIn M.carrier I' :=
    isCountableIn_union hIM hW hICntM isCountableIn_omega
  obtain ⟨e_I, he_IF, he_IInj, hRanI⟩ := rnd_exists_enum_of_isCountableIn (M := M.carrier) hκM hI'M
    (fun _ h => ZFSet.mem_union.mpr (Or.inr h))
    (fun x hx => (ZFSet.mem_union.mp hx).elim (fun h => ZFSet.sep_subset h) (fun h => hωκ h))
    hI'CntM
  have he_IM : e_I ∈ M.carrier := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
  obtain ⟨hBadM, hBadCntM⟩ := rnd_bad_coords_inj (M := M.carrier) hκM hπM hπInj
    aleph1In_mem (ran_mem he_IM) hW (hRanI.symm ▸ hI'CntM)
  let Bad := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ pa ∈ ZFSet.prod κ ZFSet.omega.{u},
      pa = ZFSet.pair α n ∧ ∃ y ∈ ran e_I, ZFSet.pair pa y ∈ π) (aleph1In M.carrier)
  have hBadMG : Bad ∈ MG := hSubMG hBadM
  have hBadCntMG : IsCountableIn MG Bad := by
    obtain ⟨g, hgM, hgInj⟩ := hBadCntM; exact ⟨g, hSubMG hgM, hgInj⟩
  have hΦSupp : ∀ x ∈ Dom, ∀ u ∈ apply Φ x, ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧
    ran e_u ⊆ ran e_I := by
    intro x hx u hu
    have huP := ((mem_antichainsIn poset).mp (apply_mem_codomain
      ((TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns).2 hx)).2.1 hu
    obtain ⟨e_u, he_uF, T_u, hT_uP, rfl, he_uInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp huP
    refine ⟨e_u, T_u, rfl, fun ξ hξ =>
      hRanI.symm ▸ ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ?_))⟩
    obtain ⟨i, hiξ⟩ := mem_ran.mp hξ
    exact ⟨(ZFSet.pair_mem_prod.mp (he_uInj.1.1 hiξ)).2, x, hx, ZFSet.pair e_u T_u, hu,
      e_u, he_uF, T_u, hT_uP, rfl, i, (ZFSet.pair_mem_prod.mp (he_uInj.1.1 hiξ)).1, hiξ⟩
  have hSepSub : ZFSet.sep (fun x => InNullCode x c) S ⊆ ran (restrict e Bad) := by
    intro x hx
    obtain ⟨hxS, hxNull⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨α, hαx⟩ := mem_ran.mp hxS
    have hα1 : α ∈ aleph1In MG := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαx)).1
    have hxEq : x = rndReal M hκM hωκ π G α := (heChar α hα1 x (hSSub hxS)).mp hαx
    have hαBad : α ∈ Bad := by
      by_contra hNotBad
      have hDisj : ∀ n ∈ ZFSet.omega.{u}, apply π (ZFSet.pair α n) ∉ ran e_I := fun n hn hyI => by
        have hpa := ZFSet.pair_mem_prod.mpr ⟨h1Sub (h1Eq ▸ hα1), hn⟩
        have hπy := pair_apply_mem (isFunction_of_isFunc hπInj.1) ((dom_eq_of_isFunc hπInj.1).symm
          ▸ hpa)
        exact hNotBad (ZFSet.mem_sep.mpr ⟨h1Eq ▸ hα1, n, hn, _, hpa, rfl, _, hyI, hπy⟩)
      exact rndReal_avoids_nullCode M hκM hωκ hπM hπInj (h1Sub (h1Eq ▸ hα1)) he_IF he_IInj
        (hRanI.symm ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)) hDisj hΦFuns hΦSupp hG hcNull hΦRep
        (hxEq ▸ hxNull)
    exact mem_ran.mpr ⟨α, mem_restrict.mpr ⟨hαx, α, hαBad, x, rfl⟩⟩
  have hRanCnt : IsCountableIn MG (ran (restrict e Bad)) := isCountableIn_of_hasSurjectionIn
    (ran_mem (restrict_mem heMG hBadMG)) hBadMG ⟨restrict e Bad, restrict_mem heMG hBadMG,
      ⟨fun pr hpr => let ⟨_, α, hαB, _, hE⟩ := mem_restrict.mp hpr
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hαB, mem_ran.mpr ⟨α, hE ▸ hpr⟩⟩,
       fun α hαB => let ⟨x, hαx, hU⟩ := heInj.1.2 α (h1Eq.symm ▸ ZFSet.sep_subset hαB)
          ⟨x, mem_restrict.mpr ⟨hαx, α, hαB, x, rfl⟩, fun x' hx' => hU x' (mem_restrict.mp hx').1⟩⟩,
      fun x hx => by
        obtain ⟨α, hαx⟩ := mem_ran.mp hx
        obtain ⟨_, α', hα'B, _, hp⟩ := mem_restrict.mp hαx
        exact ⟨α, (ZFSet.pair_inj.mp hp).1 ▸ hα'B, hαx⟩⟩ hBadCntMG
  have hcFuncMG := ((TransitiveModel.mem_funsIn hWMG
    (TransitiveModel.powersetIn_mem (hSubMG hB))).mp hcNull.1).2
  exact hasInjectionIn_trans (sep_inNullCode_mem hSMG hcMG hcFuncMG)
    (ran_mem (restrict_mem heMG hBadMG)) hWMG
    (hasInjectionIn_of_subset (sep_inNullCode_mem hSMG hcMG hcFuncMG) hSepSub) hRanCnt

end RandomSierpinski

end TopologyByExample.Forcing
