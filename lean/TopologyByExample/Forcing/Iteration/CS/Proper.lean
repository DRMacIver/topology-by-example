/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# Countable support iterations of proper posets

The extension property passes to limit stages, and so it holds at all stages by induction. Hence
a countable support iteration of proper posets is proper and preserves `ω₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ShelahPreservation

/-- Forms the countable union `r = ⋃_m rSeq m ∈ P_α` from the internal `ω`-sequence `seq : ω → P_α
× N`. -/
theorem csIter_limit_union_of_seq {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α N β_seq seq : ZFSet.{u}} (hα : α ∈ insert κ κ) (hNM : N ∈ M.carrier)
    (hSeqM : seq ∈ M.carrier) (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (hβInc : ∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1)))
    (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (ZFSet.prod (csIterP M spec α) N) seq)
    (rSeq pSeq : ℕ → ZFSet.{u})
    (hSeqEq : ∀ m : ℕ, apply seq (zfNat.{u} m) = ZFSet.pair (rSeq m) (pSeq m))
    (hrIn : ∀ m : ℕ, rSeq m ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P)
    (hpN : ∀ m : ℕ, pSeq m ∈ N)
    (hStepR : ∀ m : ℕ, restrict (rSeq (m + 1)) (apply β_seq (zfNat.{u} m)) = rSeq m) :
    ∃ r ∈ (csIterPoset M spec hα).P,
      (∀ m : ℕ, restrict r (apply β_seq (zfNat.{u} m)) = rSeq m) ∧
      (∀ m : ℕ, rSeq m ⊆ r) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  let Pα := csIterPoset M spec hα
  have hβIn : ∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ insert κ κ := fun m =>
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)
  have hβMono : ∀ {m n : ℕ}, m ≤ n → apply β_seq (zfNat.{u} m) ⊆ apply β_seq (zfNat.{u} n) := by
    intro m n hmn; induction hmn with
    | refl => exact fun _ hx => hx
    | @step k _ ih =>
      exact fun x hx => (hαOrd.mem (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega (k + 1)))).2).isTransitive _ (hβInc k) (ih hx)
  have hRestrStep : ∀ {m n : ℕ}, m ≤ n →
      restrict (rSeq n) (apply β_seq (zfNat.{u} m)) = rSeq m := by
    intro m n hmn; induction hmn with
    | refl =>
      have hrS := (mem_csIterP spec (hβIn m)).mp (hrIn m)
      ext z; rw [mem_restrict]
      exact ⟨fun h => h.1, fun hz => by
        obtain ⟨δ, v, rfl⟩ := hrS.2.1.1 z hz
        exact ⟨hz, δ, hrS.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
    | @step k hmk ih => rw [← restrict_restrict_of_subset (hβMono hmk), hStepR k, ih]
  let R := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ N,
      ZFSet.pair n (ZFSet.pair x p) ∈ seq) Pα.P
  have hRM : R ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hNM
      (DefinablePred.ex ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 3 1 0).toDefinable.and
        (Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hSeqM 2 0).toDefinable)))).of_iff
      fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨n, hn, p, hp, pr, _, hpr, hIn⟩ => ⟨n, hn, p, hp, hpr ▸ hIn⟩,
          fun ⟨n, hn, p, hp, hIn⟩ => ⟨n, hn, p, hp, ZFSet.pair (ρ 0) p,
            TransitiveModel.pair_mem (hρ 0) (hTrans hNM hp), rfl, hIn⟩⟩) Pα.P_mem
  have hRIff : ∀ x, x ∈ R ↔ ∃ m : ℕ, x = rSeq m := fun x => by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, n, hnW, p, _, hIn⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      have hEq : ZFSet.pair x p = apply seq (zfNat.{u} m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hIn).symm
      rw [hSeqEq m] at hEq; exact ⟨m, (ZFSet.pair_inj.mp hEq).1⟩
    · rintro ⟨m, rfl⟩
      have hβmSub := hαOrd.isTransitive _
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2
      have hxmP := csIterP_mono spec (csIter_mem_M spec (hβIn m)) hαM hβmSub (hrIn m)
      have hPairS := pair_apply_mem (isFunction_of_isFunc hSeqFunc)
        ((dom_eq_of_isFunc hSeqFunc).symm ▸ zfNat_mem_omega m)
      rw [hSeqEq m] at hPairS
      exact ⟨hxmP, zfNat m, zfNat_mem_omega m, pSeq m, hpN m, hPairS⟩
  have hRCnt : IsCountableIn M.carrier R := by
    let fR := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ R, pr = ZFSet.pair n x ∧
        ∃ p ∈ N, ZFSet.pair n (ZFSet.pair x p) ∈ seq) (ZFSet.prod ZFSet.omega.{u} R)
    have hfRM : fR ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hRM
        ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans hNM (DefinablePred.ex
            ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 2 1 0).toDefinable.and
              (Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hSeqM 3 0).toDefinable)))))
        |>.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
          exact exists_congr fun n => and_congr_right fun _ => exists_congr fun x =>
            and_congr_right fun hxR => and_congr_right fun _ => exists_congr fun p =>
              and_congr_right fun hp' =>
                ⟨fun ⟨pr, _, hpr, hIn⟩ => hpr ▸ hIn, fun hIn => ⟨ZFSet.pair x p,
                  TransitiveModel.pair_mem (hTrans hRM hxR) (hTrans hNM hp'), rfl, hIn⟩⟩))
      (TransitiveModel.prod_mem hW hRM)
    have hfRSurj : IsSurjection ZFSet.omega.{u} R fR := by
      refine ⟨⟨ZFSet.sep_subset, fun n hn => ?_⟩, fun x hxR => ?_⟩
      · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        have hPairS := pair_apply_mem (isFunction_of_isFunc hSeqFunc)
          ((dom_eq_of_isFunc hSeqFunc).symm ▸ hn)
        rw [hSeqEq m] at hPairS
        refine ⟨rSeq m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, (hRIff _).mpr ⟨m, rfl⟩⟩,
          zfNat m, hn, rSeq m, (hRIff _).mpr ⟨m, rfl⟩, rfl, pSeq m, hpN m, hPairS⟩, fun y hy => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, p', _, hIn'⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hSeqFunc).2 _ _ _ hIn' hPairS)).1
      · obtain ⟨m, rfl⟩ := (hRIff x).mp hxR
        have hPairS := pair_apply_mem (isFunction_of_isFunc hSeqFunc)
          ((dom_eq_of_isFunc hSeqFunc).symm ▸ zfNat_mem_omega m)
        rw [hSeqEq m] at hPairS
        exact ⟨zfNat m, zfNat_mem_omega m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega m, hxR⟩, zfNat m, zfNat_mem_omega m, rSeq m, hxR, rfl,
          pSeq m, hpN m, hPairS⟩⟩
    exact hasInjectionIn_of_hasSurjectionIn hRM hW ⟨fR, hfRM, hfRSurj⟩
  let r := ZFSet.sUnion R
  have hrRestrM : ∀ m : ℕ, restrict r (apply β_seq (zfNat.{u} m)) = rSeq m := fun m => by
    ext z; rw [mem_restrict, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨⟨x, hxR, hzx⟩, γ, hγβ, v, rfl⟩
      obtain ⟨n, rfl⟩ := (hRIff x).mp hxR
      rcases Nat.le_total m n with hmn | hnm
      · rw [← hRestrStep hmn]; exact mem_restrict.mpr ⟨hzx, γ, hγβ, v, rfl⟩
      · rw [← hRestrStep hnm] at hzx; exact (mem_restrict.mp hzx).1
    · intro hzm
      have hrS := (mem_csIterP spec (hβIn m)).mp (hrIn m)
      obtain ⟨γ, v, rfl⟩ := hrS.2.1.1 z hzm
      exact ⟨⟨rSeq m, (hRIff _).mpr ⟨m, rfl⟩, hzm⟩, γ, hrS.2.2.1 (mem_dom.mpr ⟨v, hzm⟩), v, rfl⟩
  have hUnion := csIter_limit_union spec hα hRM hRCnt
    (fun x hxR => by
      obtain ⟨m, rfl⟩ := (hRIff x).mp hxR
      have hβmI := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))
      exact csIterP_mono spec (csIter_mem_M spec (hβIn m)) hαM
        (hαOrd.isTransitive _ hβmI.2) (hrIn m))
    (fun x₁ hx₁ x₂ hx₂ γ v₁ v₂ h1 h2 => by
      obtain ⟨m₁, rfl⟩ := (hRIff x₁).mp hx₁; obtain ⟨m₂, rfl⟩ := (hRIff x₂).mp hx₂
      rcases Nat.le_total m₁ m₂ with hle | hle
      · rw [← hRestrStep hle] at h1
        exact ((mem_csIterP spec (hβIn m₂)).mp (hrIn m₂)).2.1.2 γ v₁ v₂ (mem_restrict.mp h1).1 h2
      · rw [← hRestrStep hle] at h2
        exact ((mem_csIterP spec (hβIn m₁)).mp (hrIn m₁)).2.1.2 γ v₁ v₂ h1 (mem_restrict.mp h2).1)
    (fun x hxR γ hγd => by
      obtain ⟨m, rfl⟩ := (hRIff x).mp hxR
      have hγβm := ((mem_csIterP spec (hβIn m)).mp (hrIn m)).2.2.1 hγd
      have hγSub := (hαOrd.mem (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2).isTransitive γ hγβm
      rw [← restrict_restrict_of_subset hγSub, hrRestrM m])
  exact ⟨r, hUnion.1, hrRestrM,
    fun m z hz => ZFSet.mem_sUnion.mpr ⟨rSeq m, (hRIff _).mpr ⟨m, rfl⟩, hz⟩⟩

/-- Given `γ ∈ β_{k+1} \ β_k` and `restrict r γ ∈ K`, shows `restrict (val Kk (pSeq k)) γ ∈ K`. -/
private theorem csIter_limit_restrict_in_K {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α β_seq r : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (rSeq pSeq : ℕ → ZFSet.{u}) (hrP : r ∈ (csIterPoset M spec hα).P)
    (hrRestrM : ∀ m : ℕ, restrict r (apply β_seq (zfNat.{u} m)) = rSeq m)
    (hrSubM : ∀ m : ℕ, rSeq m ⊆ r)
    (hrIn : ∀ m : ℕ, rSeq m ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P)
    (hpN : ∀ m : ℕ, pSeq m ∈ N)
    (hpName : ∀ m : ℕ, IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P (pSeq m))
    (hFM : ∀ m : ℕ, CSIterForcesMemP M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα (rSeq m) (pSeq m))
    (hStepCL : ∀ (k : ℕ) (γ : ZFSet.{u}) (hγβ1 : γ ∈ apply β_seq (zfNat.{u} (k + 1))),
      γ ∉ apply β_seq (zfNat.{u} k) →
      let hβkIn := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega k))).2)
      let hγκ := csIter_subset_kappa spec hα ((csIter_isOrdinal spec hα).isTransitive _
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (k + 1)))).2 hγβ1)
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) K),
        restrict (rSeq (k + 1)) γ ∈ K →
        let Kk := { p | p ∈ (csIterPoset M spec hβkIn).P ∧ p ∈ K }
        γ ∈ dom (val Kk (pSeq k)) →
          γ ∈ dom (rSeq (k + 1)) ∧ ((csIterStageQ M spec hγκ).eval hK).Le
            (val K (apply (rSeq (k + 1)) γ)) (val K (apply (val Kk (pSeq k)) γ)))
    {k : ℕ} {γ : ZFSet.{u}} (hγα : γ ∈ α) (hγN : γ ∈ N)
    (hγβk1 : γ ∈ apply β_seq (zfNat.{u} (k + 1)))
    (hβkSubγ : apply β_seq (zfNat.{u} k) ⊆ γ)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric
      (csIterPoset M spec (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hγα))) K)
    (hrγK : restrict r γ ∈ K) :
    let hβkIn := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega k))).2)
    restrict (val { p | p ∈ (csIterPoset M spec hβkIn).P ∧ p ∈ K } (pSeq k)) γ ∈ K := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  have hγκ := csIter_subset_kappa spec hα hγα
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
  have hγOrd := spec.κ_ord.mem hγκ; have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
  have hβIn : ∀ j : ℕ, apply β_seq (zfNat.{u} j) ∈ insert κ κ := fun j =>
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega j))).2)
  have hγSubβk1 : γ ⊆ apply β_seq (zfNat.{u} (k + 1)) := (hαOrd.mem (ZFSet.mem_inter.mp
    (apply_mem_codomain hβFunc (zfNat_mem_omega (k + 1)))).2).isTransitive γ hγβk1
  let Kk := { p | p ∈ (csIterPoset M spec (hβIn k)).P ∧ p ∈ K }
  have hKk : IsGeneric (csIterPoset M spec (hβIn k)) Kk :=
    csIter_generic_restrict spec (hβIn k) hγIn hβkSubγ hK
  have hrkKk : rSeq k ∈ Kk := by
    have hR : restrict (restrict r γ) (apply β_seq (zfNat.{u} k)) = rSeq k := by
      rw [restrict_restrict_of_subset hβkSubγ, hrRestrM k]
    exact ⟨hrIn k, hR ▸ hK.upward hrγK (csIterP_mono spec (csIter_mem_M spec (hβIn k)) hγM hβkSubγ
      (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn k))
        (csIter_mem_M spec (hβIn k)) hγM (hK.subset hrγK)))
      (csIter_le_restrict_self spec (hβIn k) hγIn hβkSubγ (hK.subset hrγK))⟩
  have hdkP := (hFM k Kk hKk hrkKk).1
  have hβkI := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega k))
  obtain ⟨pkγ, hpkγN, hpkγName, hpkγVal⟩ := csIter_restrict_name_in_submodel spec hθM hθReg hWθ
    hα hPowαH hEl hPαN hLeαN (hβIn k) (hαOrd.isTransitive _ hβkI.2) hβkI.1 hγN (hpN k) (hpName k)
  have hRrk : restrict (restrict r γ) (apply β_seq (zfNat.{u} k)) = rSeq k := by
    rw [restrict_restrict_of_subset hβkSubγ, hrRestrM k]
  have hFMkγ : CSIterForcesMemP M spec (hβIn k) hγIn
      (restrict (restrict r γ) (apply β_seq (zfNat.{u} k))) pkγ := by
    rw [hRrk]; intro G hG hrkG
    obtain ⟨hvP, hvR⟩ := hFM k G hG hrkG
    rw [hpkγVal G hG hvP, restrict_restrict_of_subset hβkSubγ]
    exact ⟨csIterP_restrict_mem spec hγOrd hγM hαM hvP, hvR⟩
  have hCLkγ : CSIterCoordLe M spec (hβIn k) hγIn (restrict r γ) pkγ := by
    intro δ hδγ hδβk; dsimp only; intro K' hK' hrγδK' hδd'
    have hδβk1 : δ ∈ apply β_seq (zfNat.{u} (k + 1)) := hγSubβk1 hδγ
    have hδSubγ : δ ⊆ γ := hγOrd.isTransitive δ hδγ
    have hδSubβk1 : δ ⊆ apply β_seq (zfNat.{u} (k + 1)) := fun x hx => hγSubβk1 (hδSubγ hx)
    have hRδEq : restrict (rSeq (k + 1)) δ = restrict (restrict r γ) δ := by
      rw [restrict_restrict_of_subset hδSubγ, ← hrRestrM (k + 1),
        restrict_restrict_of_subset hδSubβk1]
    have hβkSubδ : apply β_seq (zfNat.{u} k) ⊆ δ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec (hβIn k)) (hγOrd.mem hδγ)
        with h | rfl | h
      · exact (hγOrd.mem hδγ).isTransitive _ h
      · exact fun _ hx => hx
      · exact (hδβk h).elim
    let K'k := { p | p ∈ (csIterPoset M spec (hβIn k)).P ∧ p ∈ K' }
    have hK'k : IsGeneric (csIterPoset M spec (hβIn k)) K'k :=
      csIter_generic_restrict spec (hβIn k) _ hβkSubδ hK'
    have hrkK'k : rSeq k ∈ K'k := by
      have hR0 : restrict (restrict (restrict r γ) δ) (apply β_seq (zfNat.{u} k)) = rSeq k := by
        rw [restrict_restrict_of_subset hβkSubδ, restrict_restrict_of_subset hβkSubγ, hrRestrM k]
      exact ⟨hrIn k, hR0 ▸ hK'.upward hrγδK' (csIterP_mono spec (csIter_mem_M spec (hβIn k))
        (hTrans hγM hδγ) hβkSubδ (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn k))
          (csIter_mem_M spec (hβIn k)) (hTrans hγM hδγ) (hK'.subset hrγδK')))
        (csIter_le_restrict_self spec (hβIn k) _ hβkSubδ (hK'.subset hrγδK'))⟩
    have hvP := (hFM k K'k hK'k hrkK'k).1
    rw [hpkγVal K'k hK'k hvP] at hδd'
    have hδdFull : δ ∈ dom (val K'k (pSeq k)) := by
      obtain ⟨v, hv⟩ := mem_dom.mp hδd'; exact mem_dom.mpr ⟨v, (mem_restrict.mp hv).1⟩
    obtain ⟨hδrk1, hLeδ⟩ := hStepCL k δ hδβk1 hδβk K' hK' (hRδEq.symm ▸ hrγδK') hδdFull
    have hAppR : apply (restrict r γ) δ = apply (rSeq (k + 1)) δ := by
      have hPair := pair_apply_mem ((mem_csIterP spec (hβIn (k + 1))).mp (hrIn (k + 1))).2.1 hδrk1
      have hInR : ZFSet.pair δ (apply (rSeq (k + 1)) δ) ∈ restrict r γ :=
        mem_restrict.mpr ⟨hrSubM (k + 1) hPair, δ, hδγ, _, rfl⟩
      exact apply_eq_of_mem ((mem_csIterP spec hγIn).mp
        (csIterP_restrict_mem spec hγOrd hγM hαM hrP)).2.1 hInR
    have hAppV : apply (val K'k pkγ) δ = apply (val K'k (pSeq k)) δ := by
      rw [hpkγVal K'k hK'k hvP]
      exact apply_eq_of_mem ((mem_csIterP spec hγIn).mp
        (csIterP_restrict_mem spec hγOrd hγM hαM hvP)).2.1
        (mem_restrict.mpr ⟨pair_apply_mem ((mem_csIterP spec hα).mp hvP).2.1 hδdFull,
          δ, hδγ, _, rfl⟩)
    have hδInRγ : δ ∈ dom (restrict r γ) := by
      obtain ⟨v, hv⟩ := mem_dom.mp hδrk1
      exact mem_dom.mpr ⟨v, mem_restrict.mpr ⟨hrSubM (k + 1) hv, δ, hδγ, v, rfl⟩⟩
    exact ⟨hδInRγ, by rw [hAppR, hAppV]; exact hLeδ⟩
  have hMem := csIter_forces_mem_G_of_coord_le spec (hβIn k) hγIn hβkSubγ
    (csIterP_restrict_mem spec hγOrd hγM hαM hrP) (hTrans hEl.1 hpkγN) hpkγName hFMkγ hCLkγ
    hK hrγK
  rwa [hpkγVal Kk hKk hdkP] at hMem

/-- Proves `CSIterCoordLe M spec (hβIn m) hα r (pSeq m)` for every `m : ℕ` along the countable
limit union `r`. -/
theorem csIter_limit_coord_le {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {θ N α β_seq D_seq r : ZFSet.{u}} (hθM : θ ∈ M.carrier)
    (hθReg : IsRegularCardinalIn M.carrier θ) (hWθ : ZFSet.omega.{u} ∈ θ) (hα : α ∈ insert κ κ)
    (hPowαH : TransitiveModel.powersetIn M.carrier (csIterP M spec α) ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPαN : csIterP M spec α ∈ N) (hLeαN : csIterLe M spec α ∈ N)
    (hβFunc : ZFSet.IsFunc ZFSet.omega.{u} (N ∩ α) β_seq)
    (hβInc : ∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ apply β_seq (zfNat.{u} (m + 1)))
    (hβCof : ∀ γ ∈ N, γ ∈ α → ∃ m : ℕ, γ ∈ apply β_seq (zfNat.{u} m))
    (rSeq pSeq : ℕ → ZFSet.{u}) (hrP : r ∈ (csIterPoset M spec hα).P)
    (hrRestrM : ∀ m : ℕ, restrict r (apply β_seq (zfNat.{u} m)) = rSeq m)
    (hrSubM : ∀ m : ℕ, rSeq m ⊆ r)
    (hrIn : ∀ m : ℕ, rSeq m ∈ (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P)
    (hpN : ∀ m : ℕ, pSeq m ∈ N)
    (hpName : ∀ m : ℕ, IsName (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))).P (pSeq m))
    (hrGen : ∀ m : ℕ, IsNGenericIn M.carrier (csIterPoset M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))) N (rSeq m))
    (hFM : ∀ m : ℕ, CSIterForcesMemP M spec (ZFSet.mem_insert_of_mem κ
      (csIter_subset_kappa spec hα (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα (rSeq m) (pSeq m))
    (hFD : ∀ m : ℕ, CSIterForcesDenseLe M spec
      (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2))
      (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))).2))
      hα (apply D_seq (zfNat.{u} m)) (rSeq (m + 1)) (pSeq m) (pSeq (m + 1)))
    (hStepCL : ∀ (k : ℕ) (γ : ZFSet.{u}) (hγβ1 : γ ∈ apply β_seq (zfNat.{u} (k + 1))),
      γ ∉ apply β_seq (zfNat.{u} k) →
      let hβkIn := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega k))).2)
      let hγκ := csIter_subset_kappa spec hα ((csIter_isOrdinal spec hα).isTransitive _
        (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (k + 1)))).2 hγβ1)
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hγκ)) K),
        restrict (rSeq (k + 1)) γ ∈ K →
        let Kk := { p | p ∈ (csIterPoset M spec hβkIn).P ∧ p ∈ K }
        γ ∈ dom (val Kk (pSeq k)) →
          γ ∈ dom (rSeq (k + 1)) ∧ ((csIterStageQ M spec hγκ).eval hK).Le
            (val K (apply (rSeq (k + 1)) γ)) (val K (apply (val Kk (pSeq k)) γ))) (m : ℕ) :
    CSIterCoordLe M spec (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)) hα r (pSeq m) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  let Pα := csIterPoset M spec hα
  have hβIn : ∀ j : ℕ, apply β_seq (zfNat.{u} j) ∈ insert κ κ := fun j =>
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega j))).2)
  have hβMono : ∀ {i j : ℕ}, i ≤ j → apply β_seq (zfNat.{u} i) ⊆ apply β_seq (zfNat.{u} j) := by
    intro i j hij; induction hij with
    | refl => exact fun _ hx => hx
    | @step t _ ih =>
      exact fun x hx => (hαOrd.mem (ZFSet.mem_inter.mp
        (apply_mem_codomain hβFunc (zfNat_mem_omega (t + 1)))).2).isTransitive _ (hβInc t) (ih hx)
  intro γ hγα hγβm; dsimp only; intro K hK hrγK hγd
  have hγκ := csIter_subset_kappa spec hα hγα
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ hγκ
  have hγOrd := spec.κ_ord.mem hγκ; have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγκ
  let Pγ := csIterPoset M spec hγIn; let Qγ := csIterStageQ M spec hγκ
  have hβmSubγ : apply β_seq (zfNat.{u} m) ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec (hβIn m)) hγOrd with h | rfl | h
    · exact hγOrd.isTransitive _ h
    · exact fun _ hx => hx
    · exact (hγβm h).elim
  let Km := { p | p ∈ (csIterPoset M spec (hβIn m)).P ∧ p ∈ K }
  have hKm : IsGeneric (csIterPoset M spec (hβIn m)) Km :=
    csIter_generic_restrict spec (hβIn m) hγIn hβmSubγ hK
  have hrmKm : rSeq m ∈ Km := by
    have hR : restrict (restrict r γ) (apply β_seq (zfNat.{u} m)) = rSeq m := by
      rw [restrict_restrict_of_subset hβmSubγ, hrRestrM m]
    exact ⟨hrIn m, hR ▸ hK.upward hrγK (csIterP_mono spec (csIter_mem_M spec (hβIn m)) hγM hβmSubγ
      (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn m))
        (csIter_mem_M spec (hβIn m)) hγM (hK.subset hrγK)))
      (csIter_le_restrict_self spec (hβIn m) hγIn hβmSubγ (hK.subset hrγK))⟩
  have hdmP : val Km (pSeq m) ∈ Pα.P := (hFM m Km hKm hrmKm).1
  have hβmI := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))
  obtain ⟨hPmN, hLemN, hPowmH⟩ := csIter_reflect_stage spec hθM hθReg hα hPowαH hEl hPαN hLeαN
    (hβIn m) (hαOrd.isTransitive _ hβmI.2) hβmI.1
  have hdmN : val Km (pSeq m) ∈ N := eval_mem_submodel_of_generic M _ hθM hθReg hWθ hPowmH hEl
    hPmN hLemN hPαN (hpN m) (hpName m) (hrGen m) hKm hrmKm hdmP
  have hDomN : dom (val Km (pSeq m)) ∈ N := by
    have hdmS := (mem_csIterP spec hα).mp hdmP
    have hDomH : dom (val Km (pSeq m)) ∈ heredCardLtIn M.carrier θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (dom_mem hdmS.1)
        (sUnion_mem_heredCardLtIn hθM hθReg hWθ (sUnion_mem_heredCardLtIn hθM hθReg hWθ
          (hEl.2.2.1 hdmN))) fun x hx => by
          obtain ⟨v, hxv⟩ := mem_dom.mp hx
          exact ZFSet.mem_sUnion.mpr ⟨{x}, ZFSet.mem_sUnion.mpr ⟨ZFSet.pair x v, hxv,
            ZFSet.mem_pair.mpr (Or.inl rfl)⟩, ZFSet.mem_singleton.mpr rfl⟩
    obtain ⟨φD, _, hφD⟩ := (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
      (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1))
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φD) (ρ := fun _ => val Km (pSeq m))
      (fun _ => hdmN) hDomH fun X hXH => ?_
    rw [hφD { z | z ∈ heredCardLtIn M.carrier θ }
      (fun _ _ ha hb => heredCardLtIn_isTransitive hθM hθReg.1 _ ha hb) _
      (fun i => by cases i <;> [exact hXH; exact hEl.2.2.1 hdmN])]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
      fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
  have hγN : γ ∈ N := elemSubmodel_countable_subset hθM hθReg hWθ hEl.2.2 hDomN
    ((mem_csIterP spec hα).mp hdmP).2.2.2.1 hγd
  obtain ⟨n₀, hγn₀⟩ := hβCof γ hγN hγα
  have hExK : ∃ k : ℕ, m ≤ k ∧ γ ∉ apply β_seq (zfNat.{u} k) ∧
      γ ∈ apply β_seq (zfNat.{u} (k + 1)) := by
    have hFind : ∀ d : ℕ, γ ∈ apply β_seq (zfNat.{u} (m + d)) →
        ∃ k : ℕ, m ≤ k ∧ γ ∉ apply β_seq (zfNat.{u} k) ∧
          γ ∈ apply β_seq (zfNat.{u} (k + 1)) := by
      intro d; induction d with
      | zero => intro h; exact (hγβm h).elim
      | succ d' ih =>
        intro hIn
        by_cases hPrev : γ ∈ apply β_seq (zfNat.{u} (m + d'))
        · exact ih hPrev
        · exact ⟨m + d', Nat.le_add_right m d', hPrev, hIn⟩
    exact hFind (n₀ - m) (hβMono (by omega : n₀ ≤ m + (n₀ - m)) hγn₀)
  obtain ⟨k, hmk, hγβk, hγβk1⟩ := hExK
  have hβkSubγ : apply β_seq (zfNat.{u} k) ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec (hβIn k)) hγOrd with h | rfl | h
    · exact hγOrd.isTransitive _ h
    · exact fun _ hx => hx
    · exact (hγβk h).elim
  have hChain : ∀ j : ℕ, m ≤ j → j ≤ k →
      let Kj := { p | p ∈ (csIterPoset M spec (hβIn j)).P ∧ p ∈ K }
      Pα.Le (val Kj (pSeq j)) (val Km (pSeq m)) := by
    intro j hmj hjk; induction hmj with
    | refl => exact Pα.le_refl _ hdmP
    | @step i hmi ih =>
      have hiSubγ : apply β_seq (zfNat.{u} (i + 1)) ⊆ γ := fun x hx => hβkSubγ (hβMono hjk hx)
      let Ki1 := { p | p ∈ (csIterPoset M spec (hβIn (i + 1))).P ∧ p ∈ K }
      have hKi1 : IsGeneric (csIterPoset M spec (hβIn (i + 1))) Ki1 :=
        csIter_generic_restrict spec (hβIn (i + 1)) hγIn hiSubγ hK
      have hri1Ki1 : rSeq (i + 1) ∈ Ki1 := by
        have hR : restrict (restrict r γ) (apply β_seq (zfNat.{u} (i + 1))) = rSeq (i + 1) := by
          rw [restrict_restrict_of_subset hiSubγ, hrRestrM (i + 1)]
        exact ⟨hrIn (i + 1), hR ▸ hK.upward hrγK
          (csIterP_mono spec (csIter_mem_M spec (hβIn (i + 1))) hγM hiSubγ
            (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn (i + 1)))
              (csIter_mem_M spec (hβIn (i + 1))) hγM (hK.subset hrγK)))
          (csIter_le_restrict_self spec (hβIn (i + 1)) hγIn hiSubγ (hK.subset hrγK))⟩
      have hStepLe := (hFD i Ki1 hKi1 hri1Ki1).2
      have hSame : { p | p ∈ (csIterPoset M spec (hβIn i)).P ∧ p ∈ Ki1 } =
          { p | p ∈ (csIterPoset M spec (hβIn i)).P ∧ p ∈ K } := by
        ext p; exact ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1,
          csIterP_mono spec (csIter_mem_M spec (hβIn i)) (csIter_mem_M spec (hβIn (i + 1)))
            (hβMono (Nat.le_succ i)) h.1, h.2⟩⟩
      rw [hSame] at hStepLe
      exact hStepLe.trans (ih (Nat.le_of_succ_le hjk))
  let Kk := { p | p ∈ (csIterPoset M spec (hβIn k)).P ∧ p ∈ K }
  have hKk : IsGeneric (csIterPoset M spec (hβIn k)) Kk :=
    csIter_generic_restrict spec (hβIn k) hγIn hβkSubγ hK
  have hrkKk : rSeq k ∈ Kk := by
    have hR : restrict (restrict r γ) (apply β_seq (zfNat.{u} k)) = rSeq k := by
      rw [restrict_restrict_of_subset hβkSubγ, hrRestrM k]
    exact ⟨hrIn k, hR ▸ hK.upward hrγK (csIterP_mono spec (csIter_mem_M spec (hβIn k)) hγM hβkSubγ
      (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn k))
        (csIter_mem_M spec (hβIn k)) hγM (hK.subset hrγK)))
      (csIter_le_restrict_self spec (hβIn k) hγIn hβkSubγ (hK.subset hrγK))⟩
  have hLeKM : Pα.Le (val Kk (pSeq k)) (val Km (pSeq m)) := hChain k hmk (le_refl k)
  have hγdk : γ ∈ dom (val Kk (pSeq k)) := ((csIterPoset_le_iff spec hα).mp hLeKM).2.2.1 hγd
  have hγSubβk1 : γ ⊆ apply β_seq (zfNat.{u} (k + 1)) := (hαOrd.mem (ZFSet.mem_inter.mp
    (apply_mem_codomain hβFunc (zfNat_mem_omega (k + 1)))).2).isTransitive γ hγβk1
  have hrk1γEq : restrict (rSeq (k + 1)) γ = restrict r γ := by
    rw [← hrRestrM (k + 1), restrict_restrict_of_subset hγSubβk1]
  obtain ⟨hγrk1, hLeRk⟩ := hStepCL k γ hγβk1 hγβk K hK (hrk1γEq.symm ▸ hrγK) hγdk
  have hdkP := (hFM k Kk hKk hrkKk).1
  have hdkγK : restrict (val Kk (pSeq k)) γ ∈ K :=
    csIter_limit_restrict_in_K spec hθM hθReg hWθ hα hPowαH hEl hPαN hLeαN hβFunc rSeq pSeq
      hrP hrRestrM hrSubM hrIn hpN hpName hFM hStepCL hγα hγN hγβk1 hβkSubγ hK hrγK
  have hLeKM_γ : (Qγ.eval hK).Le (val K (apply (val Kk (pSeq k)) γ))
      (val K (apply (val Km (pSeq m)) γ)) := by
    have h1 := ((csIterPoset_le_iff spec hα).mp hLeKM).2.2.2 γ hγα hγd
    dsimp only at h1
    have hdkB := (((mem_csIterP spec hα).mp hdkP).2.2.2.2 γ hγα hγdk).1
    have hdmB := (((mem_csIterP spec hα).mp hdmP).2.2.2.2 γ hγα hγd).1
    change ZFSet.pair _ _ ∈ (Qγ.eval hK).le
    rw [Qγ.eval_le hK, ← val_opairName hK.one_mem]
    exact (truth_mem hK (opairName_mem Pγ.one_mem (hTrans Qγ.B_mem hdkB) (hTrans Qγ.B_mem hdmB))
      Qγ.Q_le_mem (isName_opairName Pγ.one_mem_P (Qγ.B_names _ hdkB) (Qγ.B_names _ hdmB))
      Qγ.Q_le_name).mpr ⟨restrict (val Kk (pSeq k)) γ, hdkγK, h1⟩
  have hγr : γ ∈ dom r := by
    obtain ⟨v, hv⟩ := mem_dom.mp hγrk1; exact mem_dom.mpr ⟨v, hrSubM (k + 1) hv⟩
  have hAppEq : apply r γ = apply (rSeq (k + 1)) γ :=
    apply_eq_of_mem ((mem_csIterP spec hα).mp hrP).2.1
      (hrSubM (k + 1) (pair_apply_mem
        ((mem_csIterP spec (hβIn (k + 1))).mp (hrIn (k + 1))).2.1 hγrk1))
  exact ⟨hγr, hAppEq.symm ▸ hLeRk.trans hLeKM_γ⟩

/-- If `α ∈ insert κ κ` is a limit ordinal and `CSIterShelahIH M spec δ` holds for all `δ ∈ α`,
then `CSIterShelahIH M spec α` holds. -/
theorem csIter_shelah_limit_step {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) (hαLim : ∀ γ ∈ α, insert γ γ ∈ α)
    (hIH : ∀ δ (hδ : δ ∈ α), CSIterShelahIH M spec
      (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hδ))) :
    CSIterShelahIH M spec hα := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hαM := csIter_mem_M spec hα; have hαOrd := csIter_isOrdinal spec hα
  let Pα := csIterPoset M spec hα
  intro θ N β q p_dot hθM hθReg h1θ hPowαH hEl hPαN hLeαN hβ hβα hβN hqP hqGen hpN hpName hFM
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  by_cases hβEq : β = α
  · subst β
    have hqRestr : restrict q α = q := by
      have hqS := (mem_csIterP spec hα).mp hqP
      ext z; rw [mem_restrict]
      exact ⟨fun h => h.1, fun hz => by
        obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hz
        exact ⟨hz, δ, hqS.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
    exact ⟨q, hqP, hqRestr, hqGen, fun δ hδ hδNot => (hδNot hδ).elim⟩
  have hβαMem : β ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal spec hβ) hαOrd with h | h | h
    · exact h
    · exact (hβEq h).elim
    · exact (ZFSet.mem_irrefl α (hβα h)).elim
  obtain ⟨β_seq, hβsM, hβFunc, hβ0, hβInc, hβCof⟩ :=
    csIter_limit_cofinal_seq hθM hθReg hWθ hEl hαM hαOrd hαLim hβαMem hβN
  let 𝒟 := ZFSet.sep (fun D => D ⊆ Pα.P ∧ Pα.IsDense D) N
  have h𝒟M : 𝒟 ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ x ∈ ρ 0, x ∈ ρ 1) ∧ ∀ x ∈ ρ 1, ∃ y ∈ ρ 0, ZFSet.pair y x ∈ ρ 2) :=
      (PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [Pα.P, Pα.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact Pα.P_mem; exact Pα.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.IsDense, ForcingPoset.Le]; rfl) hEl.1
  have hPαIn𝒟 : Pα.P ∈ 𝒟 :=
    ZFSet.mem_sep.mpr ⟨hPαN, fun _ hx => hx, fun p hp => ⟨p, hp, Pα.le_refl p hp⟩⟩
  obtain ⟨D_seq, hDsM, hDSurj⟩ := hasSurjectionIn_of_hasInjectionIn h𝒟M hW hPαIn𝒟
    (isCountableIn_of_subset h𝒟M hEl.1 ZFSet.sep_subset hEl.2.1)
  have hβIn : ∀ m : ℕ, apply β_seq (zfNat.{u} m) ∈ insert κ κ := fun m =>
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα
      (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega m))).2)
  have hStep0 : ∃ z ∈ ZFSet.prod Pα.P N,
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} 0) (ZFSet.pair q p_dot) z := by
    have hqP0 : q ∈ (csIterPoset M spec (hβIn 0)).P := hβ0.symm ▸ hqP
    have hqGen0 : IsNGenericIn M.carrier (csIterPoset M spec (hβIn 0)) N q := hβ0.symm ▸ hqGen
    have hpName0 : IsName (csIterPoset M spec (hβIn 0)).P p_dot := hβ0.symm ▸ hpName
    have hFM0 : CSIterForcesMemP M spec (hβIn 0) hα q p_dot := by
      intro G hG hqG; rw [hβ0]; exact hFM G (hβ0 ▸ hG) hqG
    exact csIter_limit_step_exists spec hθM hθReg h1θ hα hPowαH hEl hPαN hLeαN hβFunc (hβInc 0)
      hDSurj.1 (hIH _ (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega 1))).2)
      hqP0 hqGen0 hpN hpName0 hFM0
  have hStepSucc : ∀ (j : ℕ) (st₀ st : ZFSet.{u}), st ∈ ZFSet.prod Pα.P N →
      CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} j) st₀ st →
      ∃ z ∈ ZFSet.prod Pα.P N, CSIterLimitStep M spec α N β_seq D_seq (zfNat.{u} (j + 1)) st z := by
    intro j st₀ st _ hSt
    obtain ⟨r0, p0, r1, p1, hE0, hE1, β0', _, hβ0'P, β1', _, hβ1'P, D', _, _,
      pr0, _, _, P0', le0', rfl, pr1, _, hGr1, P1', le1', rfl,
      hr1P, _, hp1N, hp1Name, hC1, hC2, _, _⟩ := hSt
    have hβ1Eq : β1' = apply β_seq (zfNat.{u} (j + 1)) :=
      (apply_eq_of_mem (isFunction_of_isFunc hβFunc) hβ1'P).symm
    subst hβ1Eq
    obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hGr1
    have hr1Gen : IsNGenericIn M.carrier (csIterPoset M spec (hβIn (j + 1))) N r1 :=
      ⟨hr1P, fun E hEN hESub hEDense w hwr => by
        obtain ⟨a, haE, haN, v, hvP, hvw, hva⟩ := hC1 E hEN ⟨hESub, hEDense⟩ w hwr.mem_left hwr
        exact ⟨a, ZFSet.mem_inter.mpr ⟨haE, haN⟩, v, hvP, hvw, hva⟩⟩
    have hFM1 : CSIterForcesMemP M spec (hβIn (j + 1)) hα r1 p1 :=
      (csIterForcesMemP_iff_uniform spec (hβIn (j + 1)) hα hr1P (hTrans hEl.1 hp1N) hp1Name).mpr hC2
    rw [hE1]
    exact csIter_limit_step_exists spec hθM hθReg h1θ hα hPowαH hEl hPαN hLeαN hβFunc
      (hβInc (j + 1)) hDSurj.1
      (hIH _ (ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (j + 2)))).2)
      hr1P hr1Gen hp1N hp1Name hFM1
  obtain ⟨seq, hSeqM, hSeqFunc, hSeq0, hSeqStep⟩ := csIter_limit_build_seq spec hαM hEl.1 hβsM hDsM
    (csIterP_mono spec (csIter_mem_M spec hβ) hαM hβα hqP) hpN hStep0 hStepSucc
  have hUnpack : ∀ m : ℕ, ∃ rm pm, apply seq (zfNat.{u} m) = ZFSet.pair rm pm ∧
      rm ∈ (csIterPoset M spec (hβIn m)).P ∧ pm ∈ N ∧
      IsName (csIterPoset M spec (hβIn m)).P pm ∧
      IsNGenericIn M.carrier (csIterPoset M spec (hβIn m)) N rm ∧
      CSIterForcesMemP M spec (hβIn m) hα rm pm := by
    intro m; induction m with
    | zero =>
      refine ⟨q, p_dot, hSeq0, hβ0.symm ▸ hqP, hpN, hβ0.symm ▸ hpName, hβ0.symm ▸ hqGen,
        fun G hG hqG => by rw [hβ0]; exact hFM G (hβ0 ▸ hG) hqG⟩
    | succ j ih =>
      obtain ⟨rj, pj, hjEq, _, hpjN, hpjName, _, hFMj⟩ := ih
      obtain ⟨r1, _, p1, _, hj1Eq⟩ :=
        ZFSet.mem_prod.mp (apply_mem_codomain hSeqFunc (zfNat_mem_omega (j + 1)))
      have hSt := hSeqStep j; rw [hjEq, hj1Eq] at hSt
      obtain ⟨hr1P', _, hp1N', hp1Name, hr1Gen, hFM1, _, _⟩ := csIter_limit_unpack_step spec hα
        hEl.1 hβFunc (hβInc j) hDSurj.1 (hTrans hEl.1 hpjN) hpjName hFMj hSt
      exact ⟨r1, p1, hj1Eq, hr1P', hp1N', hp1Name, hr1Gen, hFM1⟩
  let rSeq (m : ℕ) := (hUnpack m).choose
  let pSeq (m : ℕ) := (hUnpack m).choose_spec.choose
  have hRP (m : ℕ) := (hUnpack m).choose_spec.choose_spec
  have hStepUnpack (m : ℕ) := csIter_limit_unpack_step spec hα hEl.1 hβFunc (hβInc m) hDSurj.1
    (hTrans hEl.1 (hRP m).2.2.1) (hRP m).2.2.2.1 (hRP m).2.2.2.2.2
    (by have hSt := hSeqStep m; rw [(hRP m).1, (hRP (m + 1)).1] at hSt; exact hSt)
  obtain ⟨r, hrP, hrRestrM, hrSubM⟩ := csIter_limit_union_of_seq spec hα hEl.1 hSeqM hβFunc hβInc
    hSeqFunc rSeq pSeq (fun m => (hRP m).1) (fun m => (hRP m).2.1) (fun m => (hRP m).2.2.1)
    (fun m => (hStepUnpack m).2.1)
  have hrRestrβ : restrict r β = q := by
    have h0 := hrRestrM 0; rw [hβ0] at h0
    exact h0.trans (ZFSet.pair_inj.mp ((hRP 0).1.symm.trans hSeq0)).1
  have hrCLAll (m : ℕ) : CSIterCoordLe M spec (hβIn m) hα r (pSeq m) :=
    csIter_limit_coord_le spec hθM hθReg hWθ hα hPowαH hEl hPαN hLeαN hβFunc hβInc hβCof
      rSeq pSeq hrP hrRestrM hrSubM (fun j => (hRP j).2.1) (fun j => (hRP j).2.2.1)
      (fun j => (hRP j).2.2.2.1) (fun j => (hRP j).2.2.2.2.1) (fun j => (hRP j).2.2.2.2.2)
      (fun j => (hStepUnpack j).2.2.2.2.2.2.1) (fun k => (hStepUnpack k).2.2.2.2.2.2.2) m
  have hrGen : IsNGenericIn M.carrier Pα N r := by
    refine ⟨hrP, fun D hDN hDSub hDDense w hwr => ?_⟩
    obtain ⟨n, hnW, hnD⟩ := hDSurj.2 D (ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDDense⟩)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    have hDEq : apply D_seq (zfNat.{u} m) = D := apply_eq_of_mem (isFunction_of_isFunc hDSurj.1) hnD
    obtain ⟨G, hG, hwG⟩ := exists_generic M Pα hwr.mem_left
    have hrG : r ∈ G := hG.upward hwG hrP hwr
    have hβm1I := ZFSet.mem_inter.mp (apply_mem_codomain hβFunc (zfNat_mem_omega (m + 1)))
    have hβm1Sub := hαOrd.isTransitive _ hβm1I.2
    let Gm1 := { p | p ∈ (csIterPoset M spec (hβIn (m + 1))).P ∧ p ∈ G }
    have hGm1 : IsGeneric (csIterPoset M spec (hβIn (m + 1))) Gm1 :=
      csIter_generic_restrict spec (hβIn (m + 1)) hα hβm1Sub hG
    have hrm1Gm1 : rSeq (m + 1) ∈ Gm1 :=
      ⟨(hRP (m + 1)).2.1, hrRestrM (m + 1) ▸ hG.upward hrG
        (csIterP_mono spec (csIter_mem_M spec (hβIn (m + 1))) hαM hβm1Sub
          (csIterP_restrict_mem spec (csIter_isOrdinal spec (hβIn (m + 1)))
            (csIter_mem_M spec (hβIn (m + 1))) hαM hrP))
        (csIter_le_restrict_self spec (hβIn (m + 1)) hα hβm1Sub hrP)⟩
    have hdD : val Gm1 (pSeq (m + 1)) ∈ D :=
      hDEq ▸ ((hStepUnpack m).2.2.2.2.2.2.1 Gm1 hGm1 hrm1Gm1).1
    obtain ⟨hPm1N, hLem1N, hPowm1H⟩ := csIter_reflect_stage spec hθM hθReg hα hPowαH hEl
      hPαN hLeαN (hβIn (m + 1)) hβm1Sub hβm1I.1
    have hdN : val Gm1 (pSeq (m + 1)) ∈ N := eval_mem_submodel_of_generic M _ hθM hθReg hWθ
      hPowm1H hEl hPm1N hLem1N hPαN (hRP (m + 1)).2.2.1 (hRP (m + 1)).2.2.2.1
      (hRP (m + 1)).2.2.2.2.1 hGm1 hrm1Gm1 (hDSub hdD)
    have hdG : val Gm1 (pSeq (m + 1)) ∈ G := csIter_forces_mem_G_of_coord_le spec (hβIn (m + 1))
      hα hβm1Sub hrP (hTrans hEl.1 (hRP (m + 1)).2.2.1) (hRP (m + 1)).2.2.2.1
      (hrRestrM (m + 1) ▸ (hRP (m + 1)).2.2.2.2.2) (hrCLAll (m + 1)) hG hrG
    obtain ⟨v, hvG, hvw, hvd⟩ := hG.directed hwG hdG
    exact ⟨val Gm1 (pSeq (m + 1)), ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, v, hG.subset hvG, hvw, hvd⟩
  have hrCL0 : CSIterCoordLe M spec hβ hα r p_dot := by
    have h0 := hrCLAll 0
    have hp0Eq : pSeq 0 = p_dot := (ZFSet.pair_inj.mp ((hRP 0).1.symm.trans hSeq0)).2
    rw [hp0Eq] at h0
    intro δ hδα hδβ; dsimp only; intro K hK hrδK hδd
    have hSetEq : { p | p ∈ (csIterPoset M spec (hβIn 0)).P ∧ p ∈ K } =
        { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ K } := by
      ext p; simp only [Set.mem_ofPred_eq, csIterPoset, hβ0]
    have hRes := h0 δ hδα (hβ0.symm ▸ hδβ) K hK hrδK (hSetEq.symm ▸ hδd)
    rwa [hSetEq] at hRes
  exact ⟨r, hrP, hrRestrβ, hrGen, hrCL0⟩

/-- If every iterand `Q_γ` (`γ ∈ κ`) of a countable support iteration is forced to be proper, then
the extension property `CSIterShelahIH M spec hα` holds for every `α ∈ insert κ κ`. -/
theorem csIter_shelah_extension {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hAllProp : CSIterAllProper M spec) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), CSIterShelahIH M spec hα := by
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    intro hα
    have hαOrd := csIter_isOrdinal spec hα
    rcases ZFSet.eq_empty_or_nonempty α with rfl | hαNe
    · intro θ N β q p_dot _ _ _ _ _ _ _ hβ hβα _ hqP hqGen _ _ _
      have hβ0 : β = ∅ := ZFSet.ext fun z =>
        ⟨fun hz => hβα hz, fun hz => (ZFSet.notMem_empty z hz).elim⟩
      subst hβ0
      have hqR : restrict q ∅ = q := by
        have hqS := (mem_csIterP spec hα).mp hqP
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hz
          exact (ZFSet.notMem_empty δ (hqS.2.2.1 (mem_dom.mpr ⟨v, hz⟩))).elim⟩
      exact ⟨q, hqP, hqR, hqGen, fun δ hδ => (ZFSet.notMem_empty δ hδ).elim⟩
    · change CSIterShelahIH M spec hα
      by_cases hLim : ∀ γ ∈ α, insert γ γ ∈ α
      · refine csIter_shelah_limit_step spec hα hLim fun δ hδ => ?_
        exact ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hδ) rfl
          (ZFSet.mem_insert_of_mem κ (csIter_subset_kappa spec hα hδ))
      · push Not at hLim
        obtain ⟨γ, hγα, hγ1Not⟩ := hLim
        have hαEq : α = insert γ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hαOrd.mem hγα)) hαOrd
            with h | h | h
          · exact (hγ1Not h).elim
          · exact h.symm
          · exfalso
            rcases ZFSet.mem_insert_iff.mp h with hEq | hαγ
            · exact ZFSet.mem_irrefl α (hEq ▸ hγα)
            · exact ZFSet.mem_irrefl α (hαOrd.isTransitive.mem_trans hαγ hγα)
        subst hαEq
        have hγκ : γ ∈ κ := csIter_subset_kappa spec hα (ZFSet.mem_insert γ γ)
        have hIHγ : CSIterShelahIH M spec (ZFSet.mem_insert_of_mem κ hγκ) :=
          ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem (ZFSet.mem_insert γ γ)) rfl
            (ZFSet.mem_insert_of_mem κ hγκ)
        exact csIter_shelah_succ_step spec hAllProp hγκ hα hIHγ

/-- Any countable-support iteration of proper forcings is proper. -/
theorem csIter_isProper {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hAllProp : CSIterAllProper M spec) :
    IsProperIn M.carrier (csIterPoset M spec (ZFSet.mem_insert κ κ)) :=
  csIter_isProper_of_shelahIH spec (ZFSet.mem_insert κ κ)
    (csIter_shelah_extension spec hAllProp (ZFSet.mem_insert κ κ))

/-- Corollary: any countable-support iteration of proper forcings preserves `ω₁^M`. -/
theorem csIter_preserves_aleph1 {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (hAllProp : CSIterAllProper M spec) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert κ κ)) G) :
    aleph1In (M.extend (csIterPoset M spec (ZFSet.mem_insert κ κ)) hG).carrier =
      aleph1In M.carrier :=
  proper_preserves_aleph1 M (csIterPoset M spec (ZFSet.mem_insert κ κ))
    (csIter_isProper spec hAllProp) hG

end ShelahPreservation

end TopologyByExample.Forcing
