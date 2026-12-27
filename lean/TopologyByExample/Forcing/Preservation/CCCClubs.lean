/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.Preservation.PowerBounds

/-!
# Clubs in extensions with the countable chain condition

In a generic extension by a ccc poset every club of `ω₁` contains a club of the ground model.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- `Orbits` of finite iterations of `h` starting at `β₀` lies in `M`. -/
private theorem closedOrd_orbits_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {h β₀ : ZFSet.{u}} (hM : h ∈ M) (hβ₀ : β₀ ∈ aleph1In M) :
    ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega, ZFSet.IsFunc (insert n n) (aleph1In M) s ∧
        ZFSet.pair ∅ β₀ ∈ s ∧
        ∀ j ∈ n, ∀ x ∈ aleph1In M, ZFSet.pair j x ∈ s →
          ∀ y ∈ aleph1In M, ZFSet.pair (insert j j) y ∈ s → ZFSet.pair x y ∈ h)
      (finSeqs (aleph1In M)) ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ 1, ∃ m ∈ ρ 1, m = insert n n ∧ ZFSet.IsFunc m (ρ 2) (ρ 0) ∧
        ZFSet.pair (ρ 3) (ρ 4) ∈ ρ 0 ∧
        ∀ j ∈ n, ∀ j' ∈ ρ 1, j' = insert j j →
          ∀ x ∈ ρ 2, ZFSet.pair j x ∈ ρ 0 →
            ∀ y ∈ ρ 2, ZFSet.pair j' y ∈ ρ 0 → ZFSet.pair x y ∈ ρ 5) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isSucc 1 0).and
      ((PureDelta0.isFunc 0 4 2).and ((PureDelta0.pair_mem 5 6 2).and
        (PureDelta0.ball 1 (PureDelta0.ball 4 ((PureDelta0.isSucc 1 0).imp
          (PureDelta0.ball 6 ((PureDelta0.pair_mem 2 0 5).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 2 0 6).imp
              (PureDelta0.pair_mem 1 0 11))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, aleph1In M, ∅, β₀, h] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · exact hW
    · exact h1M
    · exact TransitiveModel.empty_mem M
    · exact TransitiveModel.trans h1M hβ₀
    · exact hM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn => ⟨?_, ?_⟩
    · rintro ⟨m, _, rfl, hf, h0, hstep⟩
      exact ⟨hf, h0, fun j hj x hx hjx y hy hjy =>
        hstep j hj (insert j j) (ZFSet.omega_succ (isOrdinal_omega.isTransitive _ hn hj))
          rfl x hx hjx y hy hjy⟩
    · rintro ⟨hf, h0, hstep⟩
      exact ⟨insert n n, ZFSet.omega_succ hn, rfl, hf, h0, fun j hj j' _ hj' x hx hjx y hy hjy =>
        hstep j hj x hx hjx y hy (hj' ▸ hjy)⟩) (finSeqs_mem_of_mem h1M)

/-- Construct the `ω`-orbit `seq : ω → ω₁^M` in `M` with `seq(0) = β₀` and
`seq(k + 1) = h(seq(k))`. -/
private theorem closedOrd_seq_exists {M : Set ZFSet.{u}} [TransitiveModel M]
    {h β₀ : ZFSet.{u}} (hM : h ∈ M) (hFunc : ZFSet.IsFunc (aleph1In M) (aleph1In M) h)
    (hβ₀ : β₀ ∈ aleph1In M) :
    ∃ seq ∈ M, ZFSet.IsFunc ZFSet.omega (aleph1In M) seq ∧
      apply seq (zfNat 0) = β₀ ∧
      ∀ k : ℕ, apply seq (zfNat (k + 1)) = apply h (apply seq (zfNat k)) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let Orbits := ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega, ZFSet.IsFunc (insert n n) (aleph1In M) s ∧
      ZFSet.pair ∅ β₀ ∈ s ∧
      ∀ j ∈ n, ∀ x ∈ aleph1In M, ZFSet.pair j x ∈ s →
        ∀ y ∈ aleph1In M, ZFSet.pair (insert j j) y ∈ s → ZFSet.pair x y ∈ h)
    (finSeqs (aleph1In M))
  have hOrbitsM : Orbits ∈ M := closedOrd_orbits_mem hM hβ₀
  have hOrbUnique : ∀ s₁ ∈ Orbits, ∀ s₂ ∈ Orbits, ∀ k : ℕ,
      ∀ x₁ x₂, ZFSet.pair (zfNat k) x₁ ∈ s₁ → ZFSet.pair (zfNat k) x₂ ∈ s₂ → x₁ = x₂ := by
    intro s₁ hs₁ s₂ hs₂ k
    obtain ⟨_, n₁, hn₁, hf₁, h0₁, hst₁⟩ := ZFSet.mem_sep.mp hs₁
    obtain ⟨_, n₂, hn₂, hf₂, h0₂, hst₂⟩ := ZFSet.mem_sep.mp hs₂
    induction k with
    | zero =>
      intro x₁ x₂ h1 h2
      have e1 := (isFunction_of_isFunc hf₁).2 ∅ x₁ β₀ h1 h0₁
      have e2 := (isFunction_of_isFunc hf₂).2 ∅ x₂ β₀ h2 h0₂
      exact e1.trans e2.symm
    | succ k ih =>
      intro x₁ x₂ h1 h2
      have hk1 : zfNat k ∈ n₁ := by
        have hm := (ZFSet.pair_mem_prod.mp (hf₁.1 h1)).1
        obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁
        exact zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hm))
      have hk2 : zfNat k ∈ n₂ := by
        have hm := (ZFSet.pair_mem_prod.mp (hf₂.1 h2)).1
        obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
        exact zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hm))
      obtain ⟨y₁, hy₁, _⟩ := hf₁.2 (zfNat k) (ZFSet.mem_insert_of_mem _ hk1)
      obtain ⟨y₂, hy₂, _⟩ := hf₂.2 (zfNat k) (ZFSet.mem_insert_of_mem _ hk2)
      have hyEq : y₁ = y₂ := ih y₁ y₂ hy₁ hy₂
      have hp1 := hst₁ (zfNat k) hk1 y₁ (ZFSet.pair_mem_prod.mp (hf₁.1 hy₁)).2 hy₁
        x₁ (ZFSet.pair_mem_prod.mp (hf₁.1 h1)).2 h1
      have hp2 := hst₂ (zfNat k) hk2 y₂ (ZFSet.pair_mem_prod.mp (hf₂.1 hy₂)).2 hy₂
        x₂ (ZFSet.pair_mem_prod.mp (hf₂.1 h2)).2 h2
      exact (isFunction_of_isFunc hFunc).2 y₁ x₁ x₂ hp1 (hyEq ▸ hp2)
  have hOrbExists : ∀ k : ℕ, ∃ s ∈ Orbits, ZFSet.IsFunc (zfNat (k + 1)) (aleph1In M) s := by
    intro k; induction k with
    | zero =>
      let s0 : ZFSet.{u} := {ZFSet.pair ∅ β₀}
      have hs0F : ZFSet.IsFunc (zfNat 1) (aleph1In M) s0 := by
        refine ⟨fun p hp => by
          rw [ZFSet.mem_singleton.mp hp]
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hβ₀⟩, fun j hj => ?_⟩
        have hj0 : j = ∅ := by
          rcases ZFSet.mem_insert_iff.mp hj with rfl | h
          · rfl
          · exact (ZFSet.notMem_empty _ h).elim
        subst hj0
        exact ⟨β₀, ZFSet.mem_singleton.mpr rfl, fun y hy => (ZFSet.pair_inj.mp
          (ZFSet.mem_singleton.mp hy)).2⟩
      exact ⟨s0, ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat 1, zfNat_mem_omega 1, hs0F⟩,
        zfNat 0, zfNat_mem_omega 0, hs0F, ZFSet.mem_singleton.mpr rfl,
        fun _ hj => (ZFSet.notMem_empty _ hj).elim⟩, hs0F⟩
    | succ k ih =>
      obtain ⟨s, hsO, hsF⟩ := ih
      obtain ⟨_, n, hnW, hsF', h0s, hst⟩ := ZFSet.mem_sep.mp hsO
      have hkn : zfNat.{u} k ∈ zfNat.{u} (k + 1) := zfNat_mem_iff.mpr (by omega)
      obtain ⟨xk, hkxk, _⟩ := hsF.2 (zfNat k) hkn
      have hxk1 : xk ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hsF.1 hkxk)).2
      let yk := apply h xk
      have hyk1 : yk ∈ aleph1In M := apply_mem_codomain hFunc hxk1
      have hxyh : ZFSet.pair xk yk ∈ h :=
        pair_apply_mem (isFunction_of_isFunc hFunc) ((dom_eq_of_isFunc hFunc).symm ▸ hxk1)
      let s' := insert (ZFSet.pair (zfNat (k + 1)) yk) s
      have hs'F : ZFSet.IsFunc (zfNat (k + 2)) (aleph1In M) s' := by
        refine ⟨fun p hp => (ZFSet.mem_insert_iff.mp hp).elim
          (fun hEq => hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hyk1⟩)
          (fun hp' => let ⟨j, hj, y, hy, hEq⟩ := ZFSet.mem_prod.mp (hsF.1 hp')
            hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hj, hy⟩), fun j hj => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
        · refine ⟨yk, ZFSet.mem_insert _ _, fun y hy => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with hEq | hIn
          · exact (ZFSet.pair_inj.mp hEq).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsF.1 hIn)).1).elim
        · obtain ⟨y, hjy, hU⟩ := hsF.2 j hjOld
          refine ⟨y, ZFSet.mem_insert_of_mem _ hjy, fun y' hy' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hEq | hIn
          · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hEq).1 ▸ hjOld)).elim
          · exact hU y' hIn
      have hnEq : n = zfNat k := by
        have hDomEq : insert n n = zfNat (k + 1) :=
          (dom_eq_of_isFunc hsF').symm.trans (dom_eq_of_isFunc hsF)
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
        exact congrArg zfNat (Nat.succ.inj (zfNat_injective hDomEq))
      subst hnEq
      refine ⟨s', ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat (k + 2), zfNat_mem_omega (k + 2), hs'F⟩,
        zfNat (k + 1), zfNat_mem_omega (k + 1), hs'F, ZFSet.mem_insert_of_mem _ h0s,
        fun j hj x hx hjx y hy hjy => ?_⟩, hs'F⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
      · have hjx' : ZFSet.pair (zfNat k) x ∈ s := by
          rcases ZFSet.mem_insert_iff.mp hjx with hEq | hIn
          · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hEq).1 ▸ hkn)).elim
          · exact hIn
        have hxEq : x = xk := (isFunction_of_isFunc hsF).2 (zfNat k) x xk hjx' hkxk
        have hyEq : y = yk := by
          rcases ZFSet.mem_insert_iff.mp hjy with hEq | hIn
          · exact (ZFSet.pair_inj.mp hEq).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsF.1 hIn)).1).elim
        exact hxEq ▸ hyEq ▸ hxyh
      · have hjx' : ZFSet.pair j x ∈ s := by
          rcases ZFSet.mem_insert_iff.mp hjx with hEq | hIn
          · have h1 := (ZFSet.pair_inj.mp hEq).1
            exact (ZFSet.mem_asymm (zfNat_mem_iff.mpr (by omega : k < k + 1)) (h1 ▸ hjOld)).elim
          · exact hIn
        have hjy' : ZFSet.pair (insert j j) y ∈ s := by
          rcases ZFSet.mem_insert_iff.mp hjy with hEq | hIn
          · obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hjOld)
            have h1 := zfNat_injective (show zfNat.{u} (m + 1) = zfNat (k + 1) from
              (ZFSet.pair_inj.mp hEq).1)
            have h2 := zfNat_mem_iff.mp hjOld
            omega
          · exact hIn
        exact hst j hjOld x hx hjx' y hy hjy'
  let seq := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ x ∈ aleph1In M, pr = ZFSet.pair n x ∧
      ∃ s ∈ Orbits, ZFSet.pair n x ∈ s) (ZFSet.prod ZFSet.omega (aleph1In M))
  have hSeqM : seq ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair n x ∧ ∃ s ∈ ρ 3, ZFSet.pair n x ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.pair_mem 2 1 0))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, aleph1In M, Orbits] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW h1M)
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega (aleph1In M) seq := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨s, hsO, hsF⟩ := hOrbExists k
    obtain ⟨x, hkx, _⟩ := hsF.2 (zfNat k) (zfNat_mem_iff.mpr (by omega))
    have hx1 := (ZFSet.pair_mem_prod.mp (hsF.1 hkx)).2
    refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hx1⟩,
      zfNat k, zfNat_mem_omega k, x, hx1, rfl, s, hsO, hkx⟩, fun x' hx' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, s', hs'O, hkx'⟩ := ZFSet.mem_sep.mp hx'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hOrbUnique s' hs'O s hsO k x' x hkx' hkx
  refine ⟨seq, hSeqM, hSeqFunc, ?_, fun k => ?_⟩
  · obtain ⟨s, hsO, _⟩ := hOrbExists 0
    obtain ⟨_, _, _, _, h0s, _⟩ := ZFSet.mem_sep.mp hsO
    exact apply_eq_of_mem (isFunction_of_isFunc hSeqFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, hβ₀⟩,
        ∅, ZFSet.omega_zero, β₀, hβ₀, rfl, s, hsO, h0s⟩)
  · obtain ⟨s, hsO, hsF⟩ := hOrbExists (k + 1)
    obtain ⟨_, n, hn, hsF', _, hst⟩ := ZFSet.mem_sep.mp hsO
    have hnEq : n = zfNat (k + 1) := by
      have hDomEq : insert n n = zfNat (k + 2) :=
        (dom_eq_of_isFunc hsF').symm.trans (dom_eq_of_isFunc hsF)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact congrArg zfNat (Nat.succ.inj (zfNat_injective hDomEq))
    subst hnEq
    obtain ⟨x, hkx, _⟩ := hsF.2 (zfNat k) (zfNat_mem_iff.mpr (by omega))
    obtain ⟨y, hk1y, _⟩ := hsF.2 (zfNat (k + 1)) (zfNat_mem_iff.mpr (by omega))
    have hx1 := (ZFSet.pair_mem_prod.mp (hsF.1 hkx)).2
    have hy1 := (ZFSet.pair_mem_prod.mp (hsF.1 hk1y)).2
    have hxSeq : apply seq (zfNat k) = x :=
      apply_eq_of_mem (isFunction_of_isFunc hSeqFunc)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hx1⟩,
          zfNat k, zfNat_mem_omega k, x, hx1, rfl, s, hsO, hkx⟩)
    have hySeq : apply seq (zfNat (k + 1)) = y :=
      apply_eq_of_mem (isFunction_of_isFunc hSeqFunc)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega (k + 1), hy1⟩,
          zfNat (k + 1), zfNat_mem_omega (k + 1), y, hy1, rfl, s, hsO, hk1y⟩)
    rw [hxSeq, hySeq]
    exact (apply_eq_of_mem (isFunction_of_isFunc hFunc)
      (hst (zfNat k) (zfNat_mem_iff.mpr (by omega)) x hx1 hkx y hy1 hk1y)).symm

/-- Given `h : ω₁^M → ω₁^M` in `M` with `∀ β ∈ ω₁^M, β ∈ h(β)` and `β₀ ∈ ω₁^M`, there exists
`δ ∈ ω₁^M` with `β₀ ∈ δ` such that every `α ∈ δ` lies below some `b ∈ δ` with `apply h b ∈ δ`. -/
theorem exists_closed_ordinal_above {M : Set ZFSet.{u}} [TransitiveModel M]
    {h β₀ : ZFSet.{u}} (hM : h ∈ M) (hFunc : ZFSet.IsFunc (aleph1In M) (aleph1In M) h)
    (hInc : ∀ β ∈ aleph1In M, β ∈ apply h β) (hβ₀ : β₀ ∈ aleph1In M) :
    ∃ δ ∈ aleph1In M, β₀ ∈ δ ∧ ∀ α ∈ δ, ∃ b ∈ δ, α ∈ b ∧ apply h b ∈ δ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_aleph1In
  obtain ⟨seq, hSeqM, hSeqFunc, hSeq0, hSeqStep⟩ := closedOrd_seq_exists hM hFunc hβ₀
  let B := ran seq
  have hBM : B ∈ M := ran_mem hSeqM
  have hBSub : B ⊆ aleph1In M := fun x hx => by
    obtain ⟨n, hnx⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnx)).2
  have hBCnt : IsCountableIn M B :=
    isCountableIn_of_hasSurjectionIn hBM hW
      ⟨seq, hSeqM, ⟨fun p hp => by
        obtain ⟨n, hn, x, _, rfl⟩ := ZFSet.mem_prod.mp (hSeqFunc.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hp⟩⟩, hSeqFunc.2⟩,
       fun x hx => let ⟨n, hnx⟩ := mem_ran.mp hx
        ⟨n, (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnx)).1, hnx⟩⟩ isCountableIn_omega
  obtain ⟨γ, hγ1, hγBound⟩ := exists_bound_of_isCountableIn_aleph1 hBM hBSub hBCnt
  let δ := ZFSet.sUnion B
  have hδOrd : ZFSet.IsOrdinal δ := by
    refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr ⟨b, hbB, (h1Ord.mem (hBSub hbB)).isTransitive _ hxb hy⟩
    · obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
      exact (h1Ord.mem (hBSub hbB)).mem hxb
  have hδSub : δ ⊆ γ := fun x hx => by
    obtain ⟨b, hbB, hxb⟩ := ZFSet.mem_sUnion.mp hx
    exact (h1Ord.mem hγ1).isTransitive _ (hγBound b hbB) hxb
  have hδ1 : δ ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hδOrd (h1Ord.mem hγ1) with hlt | rfl | hgt
    · exact h1Ord.isTransitive _ hγ1 hlt
    · exact hγ1
    · exact (ZFSet.mem_irrefl γ (hδSub hgt)).elim
  have hSeqMemB : ∀ k : ℕ, apply seq (zfNat k) ∈ B := fun k =>
    mem_ran.mpr ⟨zfNat k, pair_apply_mem (isFunction_of_isFunc hSeqFunc)
      ((dom_eq_of_isFunc hSeqFunc).symm ▸ zfNat_mem_omega k)⟩
  refine ⟨δ, hδ1, ZFSet.mem_sUnion.mpr ⟨apply seq (zfNat 1), hSeqMemB 1, ?_⟩, fun α hα => ?_⟩
  · rw [hSeqStep 0, hSeq0]; exact hInc β₀ hβ₀
  · obtain ⟨b, hbB, hαb⟩ := ZFSet.mem_sUnion.mp hα
    obtain ⟨n, hnb⟩ := mem_ran.mp hbB
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnb)).1
    have hbEq : b = apply seq (zfNat k) :=
      (apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hnb).symm
    subst hbEq
    have hbδ : apply seq (zfNat k) ∈ δ := ZFSet.mem_sUnion.mpr ⟨apply seq (zfNat (k + 1)),
      hSeqMemB (k + 1), by rw [hSeqStep k]; exact hInc _ (hBSub (hSeqMemB k))⟩
    have hhbδ : apply h (apply seq (zfNat k)) ∈ δ := ZFSet.mem_sUnion.mpr
      ⟨apply seq (zfNat (k + 2)), hSeqMemB (k + 2), by
        rw [hSeqStep (k + 1), ← hSeqStep k]; exact hInc _ (hBSub (hSeqMemB (k + 1)))⟩
    exact ⟨apply seq (zfNat k), hbδ, hαb, hhbδ⟩

/-- If `poset` is ccc in `M` and `C` is a club of `ω₁` in `M[G]`, then there is a club `C₀` of `ω₁`
in `M` with `C₀ ⊆ C`. -/
theorem ccc_club_contains_ground_club (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {C : ZFSet.{u}} (hCMG : C ∈ (M.extend poset hG).carrier)
    (hClub : IsClubIn (M.extend poset hG).carrier C) :
    ∃ C₀ ∈ M.carrier, IsClubIn M.carrier C₀ ∧ C₀ ⊆ C := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1MG : aleph1In M.carrier ∈ MG := subset_genericExtension poset hG.one_mem h1M
  have h1Ord : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  have hCSub : C ⊆ aleph1In M.carrier := h1Eq ▸ hClub.1
  -- In `MG`, define `f : ω₁^M → ω₁^M` picking the least `β ∈ C` strictly above `α`.
  let f := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M.carrier, ∃ β ∈ C, pr = ZFSet.pair α β ∧
      α ∈ β ∧ ∀ γ ∈ C, α ∈ γ → β ⊆ γ) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  have hfMG : f ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ β ∈ ρ 2, ρ 0 = ZFSet.pair α β ∧ α ∈ β ∧ ∀ γ ∈ ρ 2, α ∈ γ → β ⊆ γ) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.mem 1 0).and (PureDelta0.ball 4 ((PureDelta0.mem 2 0).imp
          (PureDelta0.subset 1 0))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [aleph1In M.carrier, C] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1MG h1MG)
  have hfFunc : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    let S : Set Ordinal.{u} := { o | ∃ β ∈ C, o = β.rank ∧ α ∈ β }
    have hSne : S.Nonempty := by
      obtain ⟨β, hβC, hαβ⟩ := hClub.2.1 α (h1Eq.symm ▸ hα)
      exact ⟨β.rank, β, hβC, rfl, hαβ⟩
    obtain ⟨β₀, hβ₀C, hβ₀r, hαβ₀⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ γ ∈ C, α ∈ γ → β₀ ⊆ γ := fun γ hγC hαγ => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem (hCSub hβ₀C)) (h1Ord.mem (hCSub hγC)) with
        hlt | rfl | hgt
      · exact (h1Ord.mem (hCSub hγC)).isTransitive _ hlt
      · exact fun _ h => h
      · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨γ, hγC, rfl, hαγ⟩ (hβ₀r ▸ ZFSet.rank_lt_of_mem hgt)).elim
    refine ⟨β₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hCSub hβ₀C⟩,
      α, hα, β₀, hβ₀C, rfl, hαβ₀, hMin⟩, fun β₁ hβ₁ => ?_⟩
    obtain ⟨_, _, _, _, hβ₁C, hp, hαβ₁, hMin₁⟩ := ZFSet.mem_sep.mp hβ₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.ext fun x => ⟨fun hx => hMin₁ β₀ hβ₀C hαβ₀ hx, fun hx => hMin β₁ hβ₁C hαβ₁ hx⟩
  have hfProp : ∀ α ∈ aleph1In M.carrier, apply f α ∈ C ∧ α ∈ apply f α := fun α hα => by
    have hp := pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hα)
    obtain ⟨_, _, _, β, hβC, hEq, hαβ, _⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨hβC, hαβ⟩
  -- Apply `ccc_countable_approx` to get a ground-model countable covering `F ∈ M.carrier`.
  obtain ⟨F, hFM, hFFn, hFdom, hFCnt, hFCov⟩ :=
    ccc_countable_approx M poset hccc hG h1M h1M hfMG hfFunc
  -- Build the ground-model club `C₀ := { δ ∈ ω₁^M | δ ≠ ∅ ∧ ∀ α ∈ δ, F(α) ⊆ δ } ∈ M.carrier`.
  let C₀ := ZFSet.sep (fun δ => δ ≠ ∅ ∧
      ∀ α ∈ δ, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ δ) (aleph1In M.carrier)
  have hC₀M : C₀ ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ≠ ∅ ∧ ∀ α ∈ ρ 0, ∀ S ∈ ran (ρ 1), ZFSet.pair α S ∈ ρ 1 → ∀ γ ∈ S, γ ∈ ρ 0) :=
      (PureDelta0.isEmpty 0).not.and
        (PureDelta0.ball 0 (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.ball 0 (PureDelta0.mem 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [F] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hFM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) h1M
  -- To prove `C₀` is unbounded in `ω₁^M`, build the step function `h : ω₁^M → ω₁^M` in `M.carrier`.
  let h := ZFSet.sep (fun pr => ∃ β ∈ aleph1In M.carrier, ∃ β' ∈ aleph1In M.carrier,
      pr = ZFSet.pair β β' ∧ β ∈ β' ∧
      (∀ α ∈ β, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ β') ∧
      ∀ η ∈ β', ¬ (β ∈ η ∧ ∀ α ∈ β, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ η))
    (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  have hhM : h ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, ∃ β' ∈ ρ 1, ρ 0 = ZFSet.pair β β' ∧ β ∈ β' ∧
          (∀ α ∈ β, ∀ S ∈ ran (ρ 2), ZFSet.pair α S ∈ ρ 2 → ∀ γ ∈ S, γ ∈ β') ∧
          ∀ η ∈ β', ¬ (β ∈ η ∧ ∀ α ∈ β, ∀ S ∈ ran (ρ 2), ZFSet.pair α S ∈ ρ 2 →
            ∀ γ ∈ S, γ ∈ η)) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.mem 1 0).and
          ((PureDelta0.ball 1 (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
            (PureDelta0.ball 0 (PureDelta0.mem 0 3))))).and
           (PureDelta0.ball 0 ((PureDelta0.mem 2 0).and
            (PureDelta0.ball 2 (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
              (PureDelta0.ball 0 (PureDelta0.mem 0 3)))))).not)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, F] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M h1M)
  have hhFunc : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) h := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    -- For each `β ∈ ω₁^M`, `⋃_{α ∈ β} F(α)` is countable in `M.carrier`, bounded below `ω₁^M`.
    have hβM : β ∈ M.carrier := TransitiveModel.trans h1M hβ
    have hβCnt : IsCountableIn M.carrier β := hasInjectionIn_of_mem_cardSuccIn
      TransitiveModel.omega_mem hβ
    let Fβ := ZFSet.sep (fun S => ∃ α ∈ β, ZFSet.pair α S ∈ F) (ran F)
    have hFβM : Fβ ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ α ∈ ρ 1, ZFSet.pair α (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [β, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (ran_mem hFM)
    have hFβCnt : IsCountableIn M.carrier Fβ := by
      let sur := restrict F β
      have hSurM : sur ∈ M.carrier := restrict_mem hFM hβM
      refine isCountableIn_of_hasSurjectionIn hFβM hβM ⟨sur, hSurM,
        ⟨fun p hp => ?_, fun α hα => ?_⟩, fun S hS => ?_⟩ hβCnt
      · obtain ⟨hpF, α, hαβ, S, rfl⟩ := mem_restrict.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hαβ, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨α, hpF⟩, α, hαβ, hpF⟩⟩
      · have hα1 := h1Ord.isTransitive _ hβ hα
        have hpF := pair_apply_mem hFFn (hFdom.symm ▸ hα1)
        refine ⟨apply F α, mem_restrict.mpr ⟨hpF, α, hα, apply F α, rfl⟩, fun S hS =>
          hFFn.2 α S _ (mem_restrict.mp hS).1 hpF⟩
      · obtain ⟨_, α, hαβ, hαS⟩ := ZFSet.mem_sep.mp hS
        exact ⟨α, hαβ, mem_restrict.mpr ⟨hαS, α, hαβ, S, rfl⟩⟩
    have hUM : ZFSet.sUnion Fβ ∈ M.carrier := TransitiveModel.sUnion_mem hFβM
    have hUCnt : IsCountableIn M.carrier (ZFSet.sUnion Fβ) :=
      isCountableIn_sUnion_of_isCountableIn hFβM hFβCnt fun S hS => by
        obtain ⟨_, α, hαβ, hαS⟩ := ZFSet.mem_sep.mp hS
        have hEq := apply_eq_of_mem hFFn hαS
        exact hEq ▸ (hFCnt α (h1Ord.isTransitive _ hβ hαβ)).2
    have hUSub : ZFSet.sUnion Fβ ⊆ aleph1In M.carrier := fun γ hγ => by
      obtain ⟨S, hSFβ, hγS⟩ := ZFSet.mem_sUnion.mp hγ
      obtain ⟨_, α, hαβ, hαS⟩ := ZFSet.mem_sep.mp hSFβ
      have hEq := apply_eq_of_mem hFFn hαS
      exact (hFCnt α (h1Ord.isTransitive _ hβ hαβ)).1 (hEq.symm ▸ hγS)
    obtain ⟨β₁, hβ₁1, hBound⟩ := exists_bound_of_isCountableIn_aleph1
      (TransitiveModel.insert_mem hβM hUM)
      (fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (fun hE => hE ▸ hβ) (fun hE => hUSub hE))
      (isCountableIn_insert hβM hUM hUCnt)
    let Q : Set Ordinal.{u} := { o | ∃ η ∈ aleph1In M.carrier, o = η.rank ∧ β ∈ η ∧
      ∀ α ∈ β, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ η }
    have hQne : Q.Nonempty := ⟨β₁.rank, β₁, hβ₁1, rfl, hBound β (ZFSet.mem_insert _ _),
      fun α hαβ S hS hαS γ hγS => hBound γ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_sUnion.mpr ⟨S, ZFSet.mem_sep.mpr ⟨hS, α, hαβ, hαS⟩, hγS⟩))⟩
    obtain ⟨β', hβ'1, hβ'r, hββ', hCl⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q hQne
    have hMin : ∀ η ∈ β', ¬ (β ∈ η ∧
        ∀ α ∈ β, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ η) :=
      fun η hη hGood => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
        ⟨η, h1Ord.isTransitive _ hβ'1 hη, rfl, hGood⟩ (hβ'r ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨β', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hβ'1⟩,
      β, hβ, β', hβ'1, rfl, hββ', hCl, hMin⟩, fun β'' hβ'' => ?_⟩
    obtain ⟨_, _, _, _, hβ''1, hp, hββ'', hCl'', hMin''⟩ := ZFSet.mem_sep.mp hβ''
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem hβ''1) (h1Ord.mem hβ'1) with
      hlt | heq | hgt
    · exact (hMin β'' hlt ⟨hββ'', hCl''⟩).elim
    · exact heq
    · exact (hMin'' β' hgt ⟨hββ', hCl⟩).elim
  have hhSpec : ∀ β ∈ aleph1In M.carrier, β ∈ apply h β ∧
      ∀ α ∈ β, ∀ S ∈ ran F, ZFSet.pair α S ∈ F → ∀ γ ∈ S, γ ∈ apply h β := fun β hβ => by
    have hp := pair_apply_mem (isFunction_of_isFunc hhFunc) ((dom_eq_of_isFunc hhFunc).symm ▸ hβ)
    obtain ⟨_, _, _, _, _, hEq, h1, h2, _⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨h1, h2⟩
  refine ⟨C₀, hC₀M, ⟨ZFSet.sep_subset, fun β₀ hβ₀ => ?_, fun δ hδ1 hδNe hLim => ?_⟩,
    fun δ hδC₀ => ?_⟩
  · -- Unboundedness of `C₀`: apply `exists_closed_ordinal_above` to `h`!
    obtain ⟨δ, hδ1, hβ₀δ, hδCl⟩ :=
      exists_closed_ordinal_above hhM hhFunc (fun β hβ => (hhSpec β hβ).1) hβ₀
    refine ⟨δ, ZFSet.mem_sep.mpr ⟨hδ1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hβ₀δ),
      fun α hαδ S hS hαS γ hγS => ?_⟩, hβ₀δ⟩
    obtain ⟨b, hbδ, hαb, hhbδ⟩ := hδCl α hαδ
    have hb1 := h1Ord.isTransitive _ hδ1 hbδ
    exact (h1Ord.mem hδ1).isTransitive _ hhbδ ((hhSpec b hb1).2 α hαb S hS hαS γ hγS)
  · -- Closure of `C₀`:
    refine ZFSet.mem_sep.mpr ⟨hδ1, hδNe, fun α hαδ S hS hαS γ hγS => ?_⟩
    obtain ⟨η, hηC₀, hαη, hηδ⟩ := hLim α hαδ
    exact (h1Ord.mem hδ1).isTransitive _ hηδ ((ZFSet.mem_sep.mp hηC₀).2.2 α hαη S hS hαS γ hγS)
  · -- `C₀ ⊆ C`: every `δ ∈ C₀` is a nonzero limit of `C` in `MG`!
    obtain ⟨hδ1, hδNe, hδCl⟩ := ZFSet.mem_sep.mp hδC₀
    refine hClub.2.2 δ (h1Eq.symm ▸ hδ1) hδNe fun α hαδ => ?_
    have hα1 := h1Ord.isTransitive _ hδ1 hαδ
    have hpF := pair_apply_mem hFFn (hFdom.symm ▸ hα1)
    exact ⟨apply f α, (hfProp α hα1).1, (hfProp α hα1).2,
      hδCl α hαδ (apply F α) (mem_ran.mpr ⟨α, hpF⟩) hpF (apply f α) (hFCov α hα1)⟩

end

end TopologyByExample.Forcing
