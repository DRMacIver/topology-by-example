/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.Random.Bounding
public import TopologyByExample.Forcing.Random.BoundingTree
public import TopologyByExample.Forcing.Random.ChainCondition
public import TopologyByExample.Forcing.Random.Counting
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Exhaustion
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Merge
public import TopologyByExample.Forcing.Random.Model
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.Reals
public import TopologyByExample.Forcing.Random.Supports
public import TopologyByExample.Forcing.Random.TreeMeasure

/-!
# Category and the numbers `𝔟` and `𝔡`

Inside a model, `𝔡 = ℵ₁` implies `cov(ℳ) = ℵ₁`, and `non(ℳ) = ℵ₁` implies `𝔟 = ℵ₁`. A Luzin set
gives `non(ℳ) = ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section ZFCImplications

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Zero-tail nowhere-dense tree `zeroTailTree m`: finite binary sequences with no `1` at or
after `m`. -/
private def zeroTailTree (m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ s) rndBinSeqs.{u}

private theorem zeroTailTree_mem {m : ZFSet.{u}} (hmW : m ∈ ZFSet.omega.{u}) :
    zeroTailTree m ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hmM : m ∈ M := TransitiveModel.trans hW hmW
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ j ∈ dom (ρ 0), ρ 1 ⊆ j → ZFSet.pair j (ρ 2) ∉ ρ 0) :=
    PureDelta0.ball_dom 0 ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 3 1).not)
  have hD1 := hRaw.toDefinable1 (M := M) [m, zfNat.{u} 1] (by simp [hmM, h1M])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) rndBinSeqs_mem

/-- Extend `s ∈ rndBinSeqs` by constant bit `b ∈ 2` up to length `L : ℕ`. -/
theorem extend_const_mem_rndBinSeqs {s b : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u})
    (hb : b ∈ zfNat.{u} 2) (L : ℕ) :
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ zfNat.{u} L ⊆ dom t ∧
      ∀ j ∈ dom t, j ∉ dom s → ZFSet.pair j b ∈ t := by
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
  obtain ⟨mN, rfl⟩ := mem_omega_iff.mp hmW
  have hdom : dom s = zfNat.{u} mN := dom_eq_of_isFunc hsF
  induction L with
  | zero =>
    exact ⟨s, hs, fun _ h => h, fun z hz => (ZFSet.notMem_empty z hz).elim,
      fun _ hj hnot => (hnot hj).elim⟩
  | succ L ih =>
    obtain ⟨t, htB, hst, hLt, hFill⟩ := ih
    obtain ⟨k, hkW, htF⟩ := mem_finSeqs.mp htB
    obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hkW
    have hdomt : dom t = zfNat.{u} kN := dom_eq_of_isFunc htF
    by_cases hle : L < kN
    · refine ⟨t, htB, hst, hdomt.symm ▸ zfNat_subset_of_le (Nat.succ_le_of_lt hle), hFill⟩
    · have hkL : kN = L := by
        have hLk : L ≤ kN := by
          by_contra hlt
          push Not at hlt
          have hmem : zfNat.{u} kN ∈ dom t := hLt (zfNat_mem_iff.mpr hlt)
          rw [hdomt] at hmem
          exact ZFSet.mem_irrefl (zfNat kN) hmem
        omega
      subst hkL
      let t' := insert (ZFSet.pair (dom t) b) t
      have ht'B : t' ∈ rndBinSeqs.{u} := extend_mem_rndBinSeqs htB hb
      have hdomt' : dom t' = zfNat.{u} (kN + 1) := by
        apply ZFSet.ext; intro a
        rw [mem_dom]
        constructor
        · rintro ⟨c, hc⟩
          rcases ZFSet.mem_insert_iff.mp hc with hEq | hct
          · rw [(ZFSet.pair_inj.mp hEq).1, hdomt]; exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_iff.mpr (Or.inr (hdomt ▸ mem_dom.mpr ⟨c, hct⟩))
        · intro ha
          rcases ZFSet.mem_insert_iff.mp ha with rfl | hak
          · exact ⟨b, hdomt ▸ ZFSet.mem_insert _ _⟩
          · obtain ⟨c, hac⟩ := mem_dom.mp (hdomt.symm ▸ hak)
            exact ⟨c, ZFSet.mem_insert_iff.mpr (Or.inr hac)⟩
      refine ⟨t', ht'B, fun z hz => ZFSet.mem_insert_iff.mpr (Or.inr (hst hz)),
        hdomt' ▸ fun _ h => h, ?_⟩
      intro j hj hjnots
      rw [hdomt'] at hj
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hjk
      · exact hdomt ▸ ZFSet.mem_insert _ _
      · exact ZFSet.mem_insert_iff.mpr (Or.inr (hFill j (hdomt.symm ▸ hjk) hjnots))

private theorem zeroTailTree_isNowhereDense {m : ZFSet.{u}} (hmW : m ∈ ZFSet.omega.{u}) :
    IsNowhereDenseTree (zeroTailTree m) := by
  refine ⟨ZFSet.sep_subset, fun s hsB => ?_⟩
  obtain ⟨mN, rfl⟩ := mem_omega_iff.mp hmW
  obtain ⟨k, hkW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hkW
  have hdom : dom s = zfNat.{u} kN := dom_eq_of_isFunc hsF
  let L := max mN kN + 1
  obtain ⟨t, htB, hst, hLt, hFill⟩ :=
    extend_const_mem_rndBinSeqs hsB (zfNat_mem_iff.mpr (by omega) : zfNat.{u} 1 ∈ zfNat.{u} 2) L
  refine ⟨t, htB, hst, fun htZ => ?_⟩
  have hjDom : zfNat.{u} (max mN kN) ∈ dom t := hLt (zfNat_mem_iff.mpr (Nat.lt_succ_self _))
  have hjNotS : zfNat.{u} (max mN kN) ∉ dom s := by
    rw [hdom]; intro h; exact absurd (zfNat_mem_iff.mp h) (by omega)
  have hjSub : zfNat.{u} mN ⊆ zfNat.{u} (max mN kN) := zfNat_subset_of_le (le_max_left mN kN)
  exact (ZFSet.mem_sep.mp htZ).2 _ hjDom hjSub (hFill _ hjDom hjNotS)

/-- Next-one gap tree for a function `f ∈ omegaFunsIn M` and threshold `N ∈ ω`:
`s ∈ nextOneTree f N` iff for all `n ≥ N` such that `k = f(n)` lies in `dom s`, some `j ∈ dom s`
with `n ⊆ j ⊆ k` has `(j, 1) ∈ s`. -/
private def nextOneTree (f N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∀ n ∈ ZFSet.omega.{u}, N ⊆ n →
    ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
      ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) rndBinSeqs.{u}

private theorem nextOneTree_mem {f N : ZFSet.{u}} (hfM : f ∈ M) (hNW : N ∈ ZFSet.omega.{u}) :
    nextOneTree f N ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hNM : N ∈ M := TransitiveModel.trans hW hNW
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ n ∈ ρ 1, ρ 2 ⊆ n → ∀ k ∈ dom (ρ 0), ZFSet.pair n k ∈ ρ 3 →
        ∃ j ∈ dom (ρ 0), n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 4) ∈ ρ 0) :=
    PureDelta0.ball 1 ((PureDelta0.subset 3 0).imp
      (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 5).imp
        (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
          (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
            (PureDelta0.pair_mem 0 7 3)))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, N, f, zfNat.{u} 1]
    (by simp [hW, hNM, hfM, h1M])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) rndBinSeqs_mem

private theorem nextOneTree_isNowhereDense {f N : ZFSet.{u}}
    (hf : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} f) (hNW : N ∈ ZFSet.omega.{u}) :
    IsNowhereDenseTree (nextOneTree f N) := by
  refine ⟨ZFSet.sep_subset, fun s hsB => ?_⟩
  obtain ⟨n₀, rfl⟩ := mem_omega_iff.mp hNW
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨mN, rfl⟩ := mem_omega_iff.mp hmW
  have hdom : dom s = zfNat.{u} mN := dom_eq_of_isFunc hsF
  let n := max n₀ mN
  obtain ⟨k, hnk, _⟩ := hf.2 (zfNat n) (zfNat_mem_omega n)
  have hkW := (ZFSet.pair_mem_prod.mp (hf.1 hnk)).2
  obtain ⟨kN, rfl⟩ := mem_omega_iff.mp hkW
  let L := max (kN + 1) (mN + 1)
  obtain ⟨t, htB, hst, hLt, hFill⟩ :=
    extend_const_mem_rndBinSeqs hsB zero_mem_two L
  obtain ⟨_, _, htF⟩ := mem_finSeqs.mp htB
  refine ⟨t, htB, hst, fun htN => ?_⟩
  have hnSub : zfNat.{u} n₀ ⊆ zfNat.{u} n := zfNat_subset_of_le (le_max_left n₀ mN)
  have hkDom : zfNat.{u} kN ∈ dom t :=
    hLt (zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (Nat.lt_succ_self kN) (le_max_left _ _)))
  obtain ⟨j, hjDom, hnj, _, hj1⟩ := (ZFSet.mem_sep.mp htN).2 (zfNat n) (zfNat_mem_omega n)
    hnSub (zfNat kN) hkDom hnk
  have hjNotS : j ∉ dom s := by
    rw [hdom]; intro hjm
    obtain ⟨jN, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega mN) hjm)
    have h1 := hnj (zfNat_mem_iff.mpr
      (Nat.lt_of_lt_of_le (zfNat_mem_iff.mp hjm) (le_max_right n₀ mN)))
    exact ZFSet.mem_irrefl (zfNat jN) h1
  have hj0 : ZFSet.pair j ∅ ∈ t := hFill j hjDom hjNotS
  have heq : (∅ : ZFSet.{u}) = zfNat.{u} 1 := (isFunction_of_isFunc htF).2 j ∅ (zfNat 1) hj0 hj1
  exact zfNat_zero_ne_zfNat_one heq

/-- Construct the function `Φ : X → ω^ω` sending each `x ∈ X` to its next-one gap function (`g(n)`
= least `j ≥ n` with `x(j) = 1`, or `0` if none). -/
private theorem exists_nextOne_map {X : ZFSet.{u}} (hXM : X ∈ M) :
    ∃ Φ ∈ M, ZFSet.IsFunc X (omegaFunsIn M) Φ ∧
      ∀ x ∈ X, ∀ g ∈ omegaFunsIn M, ZFSet.pair x g ∈ Φ →
        ∀ n ∈ ZFSet.omega.{u},
          ((∃ j ∈ ZFSet.omega.{u}, n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x) →
            ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair n j ∈ g ∧ n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x ∧
              ∀ i ∈ j, n ⊆ i → ZFSet.pair i (zfNat.{u} 1) ∉ x) ∧
          ((∀ j ∈ ZFSet.omega.{u}, n ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ x) →
            ZFSet.pair n ∅ ∈ g) := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let Φ := ZFSet.sep (fun pr => ∃ x ∈ X, ∃ g ∈ omegaFunsIn M, pr = ZFSet.pair x g ∧
      ∀ n ∈ ZFSet.omega.{u},
        ((∃ j ∈ ZFSet.omega.{u}, n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x) →
          ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair n j ∈ g ∧ n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x ∧
            ∀ i ∈ j, n ⊆ i → ZFSet.pair i (zfNat.{u} 1) ∉ x) ∧
        ((∀ j ∈ ZFSet.omega.{u}, n ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ x) →
          ZFSet.pair n ∅ ∈ g)) (ZFSet.prod X (omegaFunsIn M))
  have hΦM : Φ ∈ M := by
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair x g ∧
          ∀ n ∈ ρ 3,
            ((∃ j ∈ ρ 3, n ⊆ j ∧ ZFSet.pair j (ρ 4) ∈ x) →
              ∃ j ∈ ρ 3, ZFSet.pair n j ∈ g ∧ n ⊆ j ∧ ZFSet.pair j (ρ 4) ∈ x ∧
                ∀ i ∈ j, n ⊆ i → ZFSet.pair i (ρ 4) ∉ x) ∧
            ((∀ j ∈ ρ 3, n ⊆ j → ZFSet.pair j (ρ 4) ∉ x) → ZFSet.pair n (ρ 5) ∈ g)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5
          (((PureDelta0.bex 6 ((PureDelta0.subset 1 0).and (PureDelta0.pair_mem 0 8 3))).imp
            (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 2).and ((PureDelta0.subset 1 0).and
              ((PureDelta0.pair_mem 0 8 3).and
                (PureDelta0.ball 0
                  ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 9 4).not))))))).and
           ((PureDelta0.ball 6 ((PureDelta0.subset 1 0).imp (PureDelta0.pair_mem 0 8 3).not)).imp
             (PureDelta0.pair_mem 0 8 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [X, omegaFunsIn M, ZFSet.omega.{u}, zfNat.{u} 1, ∅]
      (by simp [hXM, omegaFunsIn_mem, hW, h1M, h0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hXM omegaFunsIn_mem)
  have hΦFunc : ZFSet.IsFunc X (omegaFunsIn M) Φ := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    have hxM := TransitiveModel.trans hXM hx
    let gx := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        pr = ZFSet.pair n j ∧
        ((n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x ∧
            ∀ i ∈ j, n ⊆ i → ZFSet.pair i (zfNat.{u} 1) ∉ x) ∨
         (j = ∅ ∧ ∀ i ∈ ZFSet.omega.{u}, n ⊆ i → ZFSet.pair i (zfNat.{u} 1) ∉ x)))
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    have hgxM : gx ∈ M := by
      have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ j ∈ ρ 1, ρ 0 = ZFSet.pair n j ∧
            ((n ⊆ j ∧ ZFSet.pair j (ρ 2) ∈ ρ 3 ∧ ∀ i ∈ j, n ⊆ i → ZFSet.pair i (ρ 2) ∉ ρ 3) ∨
             (j = ρ 4 ∧ ∀ i ∈ ρ 1, n ⊆ i → ZFSet.pair i (ρ 2) ∉ ρ 3))) :=
        PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
          (((PureDelta0.subset 1 0).and ((PureDelta0.pair_mem 0 4 5).and
              (PureDelta0.ball 0 ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 5 6).not)))).or
           ((PureDelta0.eq 0 6).and
              (PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 5 6).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, zfNat.{u} 1, x, ∅]
        (by simp [hW, h1M, hxM, h0M])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hW hW)
    have hgxF : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} gx := by
      refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
      by_cases hEx : ∃ j ∈ ZFSet.omega.{u}, n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x
      · obtain ⟨j₀, hj₀W, hnj₀, hj₀1⟩ := hEx
        obtain ⟨nN, rfl⟩ := mem_omega_iff.mp hnW
        obtain ⟨jN, rfl⟩ := mem_omega_iff.mp hj₀W
        have hExNat : ∃ d : ℕ, nN ≤ d ∧ ZFSet.pair (zfNat.{u} d) (zfNat.{u} 1) ∈ x :=
          ⟨jN, by by_contra hlt; push Not at hlt
                  exact ZFSet.mem_irrefl _ (hnj₀ (zfNat_mem_iff.mpr hlt)), hj₀1⟩
        let d := Nat.find hExNat
        have hdSpec := Nat.find_spec hExNat
        have hnd : zfNat.{u} nN ⊆ zfNat.{u} d := zfNat_subset_of_le hdSpec.1
        refine ⟨zfNat d, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, zfNat_mem_omega d⟩,
          zfNat nN, hnW, zfNat d, zfNat_mem_omega d, rfl,
          Or.inl ⟨hnd, hdSpec.2, fun i hi hni hi1 => ?_⟩⟩, fun j' hj' => ?_⟩
        · obtain ⟨iN, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega d) hi)
          have hniN : nN ≤ iN := by
            by_contra hlt; push Not at hlt
            exact ZFSet.mem_irrefl _ (hni (zfNat_mem_iff.mpr hlt))
          exact Nat.find_min hExNat (zfNat_mem_iff.mp hi) ⟨hniN, hi1⟩
        · obtain ⟨_, _, _, _, hj'W, hEq, (⟨hnj', hj'1, hMin'⟩ | ⟨_, hNone⟩)⟩ := ZFSet.mem_sep.mp hj'
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hj'W)
                (isOrdinal_zfNat d) with hlt | heq | hgt
            · obtain ⟨iN, rfl⟩ := mem_omega_iff.mp hj'W
              have hniN : nN ≤ iN := by
                by_contra h; push Not at h
                exact ZFSet.mem_irrefl _ (hnj' (zfNat_mem_iff.mpr h))
              exact (Nat.find_min hExNat (zfNat_mem_iff.mp hlt) ⟨hniN, hj'1⟩).elim
            · exact heq
            · exact (hMin' (zfNat d) hgt hnd hdSpec.2).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
            exact (hNone (zfNat d) (zfNat_mem_omega d) hnd hdSpec.2).elim
      · push Not at hEx
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, ZFSet.omega_zero⟩,
          n, hnW, ∅, ZFSet.omega_zero, rfl, Or.inr ⟨rfl, hEx⟩⟩, fun j' hj' => ?_⟩
        obtain ⟨_, _, _, _, hj'W, hEq, (⟨hnj', hj'1, _⟩ | ⟨rfl, _⟩)⟩ := ZFSet.mem_sep.mp hj'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          exact (hEx j' hj'W hnj' hj'1).elim
        · exact (ZFSet.pair_inj.mp hEq).2
    have hgxMem : gx ∈ omegaFunsIn M := mem_omegaFunsIn.mpr ⟨hgxM, hgxF⟩
    refine ⟨gx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hgxMem⟩, x, hx, gx, hgxMem, rfl,
      fun n hnW => ⟨fun hEx => ?_, fun hNone => ?_⟩⟩, fun g' hg' => ?_⟩
    · obtain ⟨j, hnj, _⟩ := hgxF.2 n hnW
      obtain ⟨_, _, _, _, hjW, hEq, (⟨hnjSub, hj1, hMin⟩ | ⟨_, hNone⟩)⟩ := ZFSet.mem_sep.mp hnj
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨j, hjW, hnj, hnjSub, hj1, hMin⟩
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨j₀, hj₀W, hnj₀, hj₀1⟩ := hEx
        exact (hNone j₀ hj₀W hnj₀ hj₀1).elim
    · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, ZFSet.omega_zero⟩,
        n, hnW, ∅, ZFSet.omega_zero, rfl, Or.inr ⟨rfl, hNone⟩⟩
    · obtain ⟨_, _, _, _, hg'O, hEq, hCond⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hg'F := (mem_omegaFunsIn.mp hg'O).2
      apply ZFSet.ext; intro pr
      constructor
      · intro hpr
        obtain ⟨n, hnW, j, _, rfl⟩ := ZFSet.mem_prod.mp (hg'F.1 hpr)
        by_cases hEx : ∃ k ∈ ZFSet.omega.{u}, n ⊆ k ∧ ZFSet.pair k (zfNat.{u} 1) ∈ x
        · obtain ⟨j₁, hj₁W, hnj₁, hnj₁Sub, hj₁1, hMin₁⟩ := (hCond n hnW).1 hEx
          have hjEq : j = j₁ := (isFunction_of_isFunc hg'F).2 n j j₁ hpr hnj₁
          subst hjEq
          exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hj₁W⟩, n, hnW, j, hj₁W, rfl,
            Or.inl ⟨hnj₁Sub, hj₁1, hMin₁⟩⟩
        · push Not at hEx
          have hn0 := (hCond n hnW).2 hEx
          have hjEq : j = ∅ := (isFunction_of_isFunc hg'F).2 n j ∅ hpr hn0
          subst hjEq
          exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, ZFSet.omega_zero⟩,
            n, hnW, ∅, ZFSet.omega_zero, rfl, Or.inr ⟨rfl, hEx⟩⟩
      · intro hpr
        obtain ⟨n, hnW, j, _, rfl⟩ := ZFSet.mem_prod.mp (hgxF.1 hpr)
        obtain ⟨_, _, _, _, hjW, hEq, (⟨hnjSub, hj1, hMin⟩ | ⟨rfl, hNone⟩)⟩ := ZFSet.mem_sep.mp hpr
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          obtain ⟨j₁, hj₁W, hnj₁, hnj₁Sub, hj₁1, hMin₁⟩ :=
            (hCond n hnW).1 ⟨j, hjW, hnjSub, hj1⟩
          have hjEq : j = j₁ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hjW)
                (isOrdinal_of_omega hj₁W) with hlt | heq | hgt
            · exact (hMin₁ j hlt hnjSub hj1).elim
            · exact heq
            · exact (hMin j₁ hgt hnj₁Sub hj₁1).elim
          exact hjEq ▸ hnj₁
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          exact (hCond n hnW).2 hNone
  refine ⟨Φ, hΦM, hΦFunc, fun x _ g _ hxg => ?_⟩
  obtain ⟨_, x', _, g', _, hEq, hCond⟩ := ZFSet.mem_sep.mp hxg
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact hCond

/-- Countable family of all zero-tail nowhere-dense trees `{zeroTailTree m | m ∈ ω}` inside `M`. -/
private theorem exists_zeroTailFamily :
    ∃ ℱ₀ ∈ M, IsCountableIn M ℱ₀ ∧
      ∀ T, T ∈ ℱ₀ ↔ ∃ m ∈ ZFSet.omega.{u}, T = zeroTailTree m := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  let ℱ₀ := ZFSet.sep (fun T => ∃ m ∈ ZFSet.omega.{u},
      (∀ s ∈ T, ∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ s) ∧
      (∀ s ∈ rndBinSeqs.{u}, (∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ s) → s ∈ T)) PowB
  have hℱ₀M : ℱ₀ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1,
          (∀ s ∈ ρ 0, ∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (ρ 2) ∉ s) ∧
          (∀ s ∈ ρ 3, (∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (ρ 2) ∉ s) → s ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.ball_dom 0
        ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 5 1).not))).and
        (PureDelta0.ball 4 ((PureDelta0.ball_dom 0
          ((PureDelta0.subset 2 0).imp (PureDelta0.pair_mem 0 5 1).not)).imp
          (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, zfNat.{u} 1, rndBinSeqs.{u}]
      (by simp [hW, h1M, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPowB
  have hMemℱ₀ : ∀ T, T ∈ ℱ₀ ↔ ∃ m ∈ ZFSet.omega.{u}, T = zeroTailTree m := by
    intro T; constructor
    · intro hT
      obtain ⟨hTPow, m, hmW, h1, h2⟩ := ZFSet.mem_sep.mp hT
      have hTSub := ((TransitiveModel.mem_powersetIn hB).mp hTPow).2
      refine ⟨m, hmW, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨m, hmW, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr
        ⟨zeroTailTree_mem hmW, ZFSet.sep_subset⟩, m, hmW,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hℱ₀Cnt : IsCountableIn M ℱ₀ := by
    let sur := ZFSet.sep (fun pr => ∃ m ∈ ZFSet.omega.{u}, ∃ T ∈ ℱ₀, pr = ZFSet.pair m T ∧
        (∀ s ∈ T, ∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ s) ∧
        (∀ s ∈ rndBinSeqs.{u}, (∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (zfNat.{u} 1) ∉ s) → s ∈ T))
      (ZFSet.prod ZFSet.omega.{u} ℱ₀)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ m ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair m T ∧
            (∀ s ∈ T, ∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (ρ 3) ∉ s) ∧
            (∀ s ∈ ρ 4, (∀ j ∈ dom s, m ⊆ j → ZFSet.pair j (ρ 3) ∉ s) → s ∈ T)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.ball_dom 0
            ((PureDelta0.subset 3 0).imp (PureDelta0.pair_mem 0 7 1).not))).and
           (PureDelta0.ball 6 ((PureDelta0.ball_dom 0
            ((PureDelta0.subset 3 0).imp (PureDelta0.pair_mem 0 7 1).not)).imp
            (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ℱ₀, zfNat.{u} 1, rndBinSeqs.{u}]
        (by simp [hW, hℱ₀M, h1M, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hW hℱ₀M)
    refine isCountableIn_of_hasSurjectionIn hℱ₀M hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun m hmW => ?_⟩, fun T hT => ?_⟩ isCountableIn_omega
    · refine ⟨zeroTailTree m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hmW, (hMemℱ₀ _).mpr ⟨m, hmW, rfl⟩⟩, m, hmW, _, (hMemℱ₀ _).mpr ⟨m, hmW, rfl⟩, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩,
        fun T' hT' => ?_⟩
      obtain ⟨_, _, _, _, hT'F, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hT'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hT'Sub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hT'F).1).2
      exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hT'Sub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · obtain ⟨m, hmW, rfl⟩ := (hMemℱ₀ T).mp hT
      exact ⟨m, hmW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hT⟩, m, hmW, _, hT, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩⟩
  exact ⟨ℱ₀, hℱ₀M, hℱ₀Cnt, hMemℱ₀⟩

/-- `DominatingNumberEqAleph1In M` implies `MeagreCoveringEqAleph1In M`. -/
theorem dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
    (hD : DominatingNumberEqAleph1In M) : MeagreCoveringEqAleph1In M := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, h𝒟Dom⟩ := hD
  obtain ⟨ℱ₀, hℱ₀M, hℱ₀Cnt, hMemℱ₀⟩ := exists_zeroTailFamily (M := M)
  have hℱ₀Inj : HasInjectionIn M ℱ₀ (aleph1In M) :=
    hasInjectionIn_trans hℱ₀M hW hω1M hℱ₀Cnt (hasInjectionIn_of_subset hW omega_subset_aleph1In)
  -- Family 2: `{nextOneTree f N | (f, N) ∈ 𝒟 × ω}`, size `≤ ℵ₁`.
  let ℱ₁ := ZFSet.sep (fun T => ∃ f ∈ 𝒟, ∃ N ∈ ZFSet.omega.{u},
      (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
        ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) ∧
      (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
        ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) → s ∈ T)) PowB
  have hℱ₁M : ℱ₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ N ∈ ρ 2,
          (∀ s ∈ ρ 0, ∀ n ∈ ρ 2, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
            ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 3) ∈ s) ∧
          (∀ s ∈ ρ 4, (∀ n ∈ ρ 2, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
            ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 3) ∈ s) → s ∈ ρ 0)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.ball 2 (PureDelta0.ball 5 ((PureDelta0.subset 2 0).imp
          (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 4).imp
            (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
              (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                (PureDelta0.pair_mem 0 9 3))))))))).and
         (PureDelta0.ball 6 ((PureDelta0.ball 5 ((PureDelta0.subset 2 0).imp
          (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 4).imp
            (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
              (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                (PureDelta0.pair_mem 0 9 3)))))))).imp (PureDelta0.mem 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [𝒟, ZFSet.omega.{u}, zfNat.{u} 1, rndBinSeqs.{u}]
      (by simp [h𝒟M, hW, h1M, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPowB
  have hMemℱ₁ : ∀ T, T ∈ ℱ₁ ↔ ∃ f ∈ 𝒟, ∃ N ∈ ZFSet.omega.{u}, T = nextOneTree f N := by
    intro T; constructor
    · intro hT
      obtain ⟨hTPow, f, hf𝒟, N, hNW, h1, h2⟩ := ZFSet.mem_sep.mp hT
      have hTSub := ((TransitiveModel.mem_powersetIn hB).mp hTPow).2
      refine ⟨f, hf𝒟, N, hNW, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨f, hf𝒟, N, hNW, rfl⟩
      have hfM := TransitiveModel.trans h𝒟M hf𝒟
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr
        ⟨nextOneTree_mem hfM hNW, ZFSet.sep_subset⟩, f, hf𝒟, N, hNW,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hℱ₁Inj : HasInjectionIn M ℱ₁ (aleph1In M) := by
    let Dom := ZFSet.prod 𝒟 ZFSet.omega.{u}
    have hDomM : Dom ∈ M := TransitiveModel.prod_mem h𝒟M hW
    let sur := ZFSet.sep (fun pr => ∃ f ∈ 𝒟, ∃ N ∈ ZFSet.omega.{u}, ∃ T ∈ ℱ₁,
        pr = ZFSet.pair (ZFSet.pair f N) T ∧
        (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
          ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) ∧
        (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
          ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) → s ∈ T))
      (ZFSet.prod Dom ℱ₁)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ f ∈ ρ 1, ∃ N ∈ ρ 2, ∃ T ∈ ρ 3,
            (∃ p ∈ ρ 4, p = ZFSet.pair f N ∧ ρ 0 = ZFSet.pair p T) ∧
            (∀ s ∈ T, ∀ n ∈ ρ 2, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
              ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 5) ∈ s) ∧
            (∀ s ∈ ρ 6, (∀ n ∈ ρ 2, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ f →
              ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 5) ∈ s) → s ∈ T)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.bex 7 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
           ((PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.subset 3 0).imp
             (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 5).imp
               (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
                 (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                   (PureDelta0.pair_mem 0 12 3))))))))).and
            (PureDelta0.ball 9 ((PureDelta0.ball 6 ((PureDelta0.subset 3 0).imp
             (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 5).imp
               (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
                 (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                   (PureDelta0.pair_mem 0 12 3)))))))).imp (PureDelta0.mem 0 1)))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [𝒟, ZFSet.omega.{u}, ℱ₁, Dom, zfNat.{u} 1, rndBinSeqs.{u}]
        (by simp [h𝒟M, hW, hℱ₁M, hDomM, h1M, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun f => and_congr_right fun hf =>
          exists_congr fun N => and_congr_right fun hN =>
            exists_congr fun T => and_congr_right fun _ => and_congr_left fun _ => ?_
        exact ⟨fun ⟨p, _, hp, h0⟩ => hp ▸ h0,
          fun h0 => ⟨ZFSet.pair f N, ZFSet.pair_mem_prod.mpr ⟨hf, hN⟩, rfl, h0⟩⟩)
        (TransitiveModel.prod_mem hDomM hℱ₁M)
    have hSur : HasSurjectionIn M Dom ℱ₁ := by
      refine ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩, fun T hT => ?_⟩
      · obtain ⟨f, hf𝒟, N, hNW, rfl⟩ := ZFSet.mem_prod.mp hpr
        refine ⟨nextOneTree f N, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hpr, (hMemℱ₁ _).mpr ⟨f, hf𝒟, N, hNW, rfl⟩⟩, f, hf𝒟, N, hNW, _,
          (hMemℱ₁ _).mpr ⟨f, hf𝒟, N, hNW, rfl⟩, rfl,
          fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩,
          fun T' hT' => ?_⟩
        obtain ⟨_, f', _, N', _, _, hT'F, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hT'
        obtain ⟨hpEq, rfl⟩ := ZFSet.pair_inj.mp hEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
        have hT'Sub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hT'F).1).2
        exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hT'Sub hs, h1 s hs⟩,
          fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
      · obtain ⟨f, hf𝒟, N, hNW, rfl⟩ := (hMemℱ₁ T).mp hT
        exact ⟨ZFSet.pair f N, ZFSet.pair_mem_prod.mpr ⟨hf𝒟, hNW⟩,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf𝒟, hNW⟩, hT⟩,
            f, hf𝒟, N, hNW, _, hT, rfl,
            fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩⟩
    have hDomInj : HasInjectionIn M Dom (aleph1In M) :=
      hasInjectionIn_trans hDomM (TransitiveModel.prod_mem hω1M hω1M) hω1M
        (hasInjectionIn_prod_map h𝒟M hW hω1M hω1M h𝒟Inj
          (hasInjectionIn_of_subset hW omega_subset_aleph1In))
        (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    exact hasInjectionIn_trans hℱ₁M hDomM hω1M (hasInjectionIn_of_hasSurjectionIn hℱ₁M hDomM hSur)
      hDomInj
  refine ⟨ℱ₀ ∪ ℱ₁, TransitiveModel.union_mem hℱ₀M hℱ₁M,
    hasInjectionIn_union_aleph1 hℱ₀M hℱ₁M hℱ₀Inj hℱ₁Inj, ?_, ?_⟩
  · intro T hT
    rcases ZFSet.mem_union.mp hT with h0 | h1
    · obtain ⟨m, hmW, rfl⟩ := (hMemℱ₀ T).mp h0
      exact zeroTailTree_isNowhereDense hmW
    · obtain ⟨f, hf𝒟, N, hNW, rfl⟩ := (hMemℱ₁ T).mp h1
      exact nextOneTree_isNowhereDense (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2 hNW
  · intro x hx
    obtain ⟨hxM, hxF⟩ := mem_cantorRealsIn.mp hx
    by_cases hInf :
        ∀ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x
    · obtain ⟨Φ, _, hΦFunc, hΦSpec⟩ :=
        exists_nextOne_map (M := M) (TransitiveModel.singleton_mem hxM)
      obtain ⟨g, hxg, _⟩ := hΦFunc.2 x (ZFSet.mem_singleton.mpr rfl)
      have hgIn : g ∈ omegaFunsIn M := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hxg)).2
      have hgF := (mem_omegaFunsIn.mp hgIn).2
      obtain ⟨f, hf𝒟, N, hNW, hLe⟩ := h𝒟Dom g hgIn
      have hfF := (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2
      refine ⟨nextOneTree f N,
        ZFSet.mem_union.mpr (Or.inr ((hMemℱ₁ _).mpr ⟨f, hf𝒟, N, hNW, rfl⟩)), ?_⟩
      intro s hsB hsub
      refine ZFSet.mem_sep.mpr ⟨hsB, fun n hnW hNn k hkDom hnk => ?_⟩
      obtain ⟨j, hjW, hnj, hSub1, hOne, _⟩ :=
        (hΦSpec x (ZFSet.mem_singleton.mpr rfl) g hgIn hxg n hnW).1 (hInf n hnW)
      have hkf : k = apply f n := (apply_eq_of_mem (isFunction_of_isFunc hfF) hnk).symm
      have hgj : apply g n = j := apply_eq_of_mem (isFunction_of_isFunc hgF) hnj
      have hjk : j ⊆ k := hgj ▸ hkf ▸ hLe n hnW hNn
      obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
      have hdom : dom s = m := dom_eq_of_isFunc hsF
      have hjDom : j ∈ dom s := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hjW)
            (isOrdinal_of_omega (isOrdinal_omega.isTransitive _ hmW (hdom ▸ hkDom))) with
          hlt | heq | hgt
        · exact hdom.symm ▸ (isOrdinal_of_omega hmW).isTransitive k (hdom ▸ hkDom) hlt
        · exact heq ▸ hkDom
        · exact (ZFSet.mem_irrefl k (hjk hgt)).elim
      have hjOr : j ∈ k ∨ j = k := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hjW)
            (isOrdinal_of_omega (isOrdinal_omega.isTransitive _ hmW (hdom ▸ hkDom))) with
          hlt | heq | hgt
        · exact Or.inl hlt
        · exact Or.inr heq
        · exact (ZFSet.mem_irrefl k (hjk hgt)).elim
      have hInS : ZFSet.pair j (zfNat.{u} 1) ∈ s := by
        rw [eq_restrict_of_subset_cantor hxF hsB hsub]
        exact mem_restrict.mpr ⟨hOne, j, hjDom, zfNat 1, rfl⟩
      exact ⟨j, hjDom, hSub1, hjOr, hInS⟩
    · push Not at hInf
      obtain ⟨m, hmW, hmZero⟩ := hInf
      refine ⟨zeroTailTree m, ZFSet.mem_union.mpr (Or.inl ((hMemℱ₀ _).mpr ⟨m, hmW, rfl⟩)), ?_⟩
      intro s hsB hsub
      refine ZFSet.mem_sep.mpr ⟨hsB, fun j hjDom hmj hj1 => ?_⟩
      obtain ⟨k, hkW, hsF⟩ := mem_finSeqs.mp hsB
      have hjW : j ∈ ZFSet.omega.{u} :=
        isOrdinal_omega.isTransitive _ hkW (dom_eq_of_isFunc hsF ▸ hjDom)
      exact hmZero j hjW hmj (hsub hj1)

/-- `MeagreUniformityEqAleph1In M` implies `BoundingNumberEqAleph1In M`. -/
theorem meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In
    (hNon : MeagreUniformityEqAleph1In M) : BoundingNumberEqAleph1In M := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨X, hXM, hXInj, hXSub, hXNonMeag⟩ := hNon
  obtain ⟨Φ, hΦM, hΦFunc, hΦSpec⟩ := exists_nextOne_map hXM
  let B := ran Φ
  have hBM : B ∈ M := ran_mem hΦM
  have hBSub : B ⊆ omegaFunsIn M := fun g hg => by
    obtain ⟨x, hxg⟩ := mem_ran.mp hg
    exact (ZFSet.pair_mem_prod.mp (hΦFunc.1 hxg)).2
  have hBInj : HasInjectionIn M B (aleph1In M) :=
    hasInjectionIn_trans hBM hXM hω1M
      (hasInjectionIn_of_hasSurjectionIn hBM hXM
        ⟨Φ, hΦM, ⟨fun pr hpr => by
          obtain ⟨x, hx, g, _, rfl⟩ := ZFSet.mem_prod.mp (hΦFunc.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hpr⟩⟩, hΦFunc.2⟩,
         fun g hg => let ⟨x, hxg⟩ := mem_ran.mp hg
          ⟨x, (ZFSet.pair_mem_prod.mp (hΦFunc.1 hxg)).1, hxg⟩⟩) hXInj
  refine ⟨B, hBM, hBInj, hBSub, fun h hh => ?_⟩
  -- Suppose for contradiction that `h ∈ omegaFunsIn M` eventually bounds every `g ∈ B`.
  -- Then `X` is covered by the countable family `{zeroTailTree m} ∪ {nextOneTree h N}`!
  by_contra hAllLe
  push Not at hAllLe
  have hhM := (mem_omegaFunsIn.mp hh).1
  have hhF := (mem_omegaFunsIn.mp hh).2
  -- Build the countable family `ℱ = ℱ₀ ∪ {nextOneTree h N | N ∈ ω}`.
  obtain ⟨ℱ₀, hℱ₀M, hℱ₀Cnt, hMemℱ₀⟩ := exists_zeroTailFamily (M := M)
  let ℱ₁ := ZFSet.sep (fun T => ∃ N ∈ ZFSet.omega.{u},
      (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ h →
        ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) ∧
      (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ h →
        ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) → s ∈ T)) PowB
  have hℱ₁M : ℱ₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ N ∈ ρ 1,
          (∀ s ∈ ρ 0, ∀ n ∈ ρ 1, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ ρ 2 →
            ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 3) ∈ s) ∧
          (∀ s ∈ ρ 4, (∀ n ∈ ρ 1, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ ρ 2 →
            ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 3) ∈ s) → s ∈ ρ 0)) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 1 (PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp
          (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 6).imp
            (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
              (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                (PureDelta0.pair_mem 0 8 3))))))))).and
         (PureDelta0.ball 5 ((PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp
          (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 6).imp
            (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
              (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                (PureDelta0.pair_mem 0 8 3)))))))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, h, zfNat.{u} 1, rndBinSeqs.{u}]
      (by simp [hW, hhM, h1M, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hPowB
  have hMemℱ₁ : ∀ T, T ∈ ℱ₁ ↔ ∃ N ∈ ZFSet.omega.{u}, T = nextOneTree h N := by
    intro T; constructor
    · intro hT
      obtain ⟨hTPow, N, hNW, h1, h2⟩ := ZFSet.mem_sep.mp hT
      have hTSub := ((TransitiveModel.mem_powersetIn hB).mp hTPow).2
      refine ⟨N, hNW, ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩⟩
    · rintro ⟨N, hNW, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hB).mpr
        ⟨nextOneTree_mem hhM hNW, ZFSet.sep_subset⟩, N, hNW,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hℱ₁Cnt : IsCountableIn M ℱ₁ := by
    let sur := ZFSet.sep (fun pr => ∃ N ∈ ZFSet.omega.{u}, ∃ T ∈ ℱ₁, pr = ZFSet.pair N T ∧
        (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ h →
          ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) ∧
        (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ h →
          ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (zfNat.{u} 1) ∈ s) → s ∈ T))
      (ZFSet.prod ZFSet.omega.{u} ℱ₁)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ N ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair N T ∧
            (∀ s ∈ T, ∀ n ∈ ρ 1, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ ρ 3 →
              ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 4) ∈ s) ∧
            (∀ s ∈ ρ 5, (∀ n ∈ ρ 1, N ⊆ n → ∀ k ∈ dom s, ZFSet.pair n k ∈ ρ 3 →
              ∃ j ∈ dom s, n ⊆ j ∧ (j ∈ k ∨ j = k) ∧ ZFSet.pair j (ρ 4) ∈ s) → s ∈ T)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.ball 4 ((PureDelta0.subset 3 0).imp
            (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 8).imp
              (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
                (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                  (PureDelta0.pair_mem 0 10 3))))))))).and
           (PureDelta0.ball 7 ((PureDelta0.ball 4 ((PureDelta0.subset 3 0).imp
            (PureDelta0.ball_dom 1 ((PureDelta0.pair_mem 1 0 8).imp
              (PureDelta0.bex_dom 2 ((PureDelta0.subset 2 0).and
                (((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1)).and
                  (PureDelta0.pair_mem 0 10 3)))))))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, ℱ₁, h, zfNat.{u} 1, rndBinSeqs.{u}]
        (by simp [hW, hℱ₁M, hhM, h1M, hB])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hW hℱ₁M)
    refine isCountableIn_of_hasSurjectionIn hℱ₁M hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun N hNW => ?_⟩, fun T hT => ?_⟩ isCountableIn_omega
    · refine ⟨nextOneTree h N, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hNW, (hMemℱ₁ _).mpr ⟨N, hNW, rfl⟩⟩, N, hNW, _, (hMemℱ₁ _).mpr ⟨N, hNW, rfl⟩, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h' => ZFSet.mem_sep.mpr ⟨hsB, h'⟩⟩,
        fun T' hT' => ?_⟩
      obtain ⟨_, _, _, _, hT'F, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hT'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hT'Sub := ((TransitiveModel.mem_powersetIn hB).mp (ZFSet.mem_sep.mp hT'F).1).2
      exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hT'Sub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · obtain ⟨N, hNW, rfl⟩ := (hMemℱ₁ T).mp hT
      exact ⟨N, hNW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hNW, hT⟩, N, hNW, _, hT, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h' => ZFSet.mem_sep.mpr ⟨hsB, h'⟩⟩⟩
  obtain ⟨x, hxX, hxAvoid⟩ := hXNonMeag (ℱ₀ ∪ ℱ₁) (TransitiveModel.union_mem hℱ₀M hℱ₁M)
    (isCountableIn_union hℱ₀M hℱ₁M hℱ₀Cnt hℱ₁Cnt) (fun T hT => by
      rcases ZFSet.mem_union.mp hT with h0 | h1
      · obtain ⟨m, hmW, rfl⟩ := (hMemℱ₀ T).mp h0; exact zeroTailTree_isNowhereDense hmW
      · obtain ⟨N, hNW, rfl⟩ := (hMemℱ₁ T).mp h1; exact nextOneTree_isNowhereDense hhF hNW)
  have hxF := (mem_cantorRealsIn.mp (hXSub hxX)).2
  by_cases hInf :
      ∀ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, n ⊆ j ∧ ZFSet.pair j (zfNat.{u} 1) ∈ x
  · obtain ⟨g, hxg, _⟩ := hΦFunc.2 x hxX
    have hgB : g ∈ B := mem_ran.mpr ⟨x, hxg⟩
    obtain ⟨N, hNW, hLe⟩ := hAllLe g hgB
    have hCond := hΦSpec x hxX g (hBSub hgB) hxg
    apply hxAvoid (nextOneTree h N)
      (ZFSet.mem_union.mpr (Or.inr ((hMemℱ₁ _).mpr ⟨N, hNW, rfl⟩)))
    intro s hsB hsub
    refine ZFSet.mem_sep.mpr ⟨hsB, fun n hnW hNn k hkDom hnk => ?_⟩
    obtain ⟨j, hjW, hnj, hnjSub, hj1, _⟩ := (hCond n hnW).1 (hInf n hnW)
    have hgj : apply g n = j :=
      apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp (hBSub hgB)).2) hnj
    have hhk : apply h n = k := apply_eq_of_mem (isFunction_of_isFunc hhF) hnk
    have hjk : j ⊆ k := hgj ▸ hhk ▸ hLe n hnW hNn
    obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsB
    have hdom : dom s = m := dom_eq_of_isFunc hsF
    have hjDom : j ∈ dom s := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hjW)
          (isOrdinal_of_omega (isOrdinal_omega.isTransitive _ hmW (hdom ▸ hkDom))) with
        hlt | heq | hgt
      · exact hdom.symm ▸ (isOrdinal_of_omega hmW).isTransitive k (hdom ▸ hkDom) hlt
      · exact heq ▸ hkDom
      · exact (ZFSet.mem_irrefl k (hjk hgt)).elim
    have hjOr : j ∈ k ∨ j = k := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_of_omega hjW)
          (isOrdinal_of_omega (isOrdinal_omega.isTransitive _ hmW (hdom ▸ hkDom))) with
        hlt | heq | hgt
      · exact Or.inl hlt
      · exact Or.inr heq
      · exact (ZFSet.mem_irrefl k (hjk hgt)).elim
    have hInS : ZFSet.pair j (zfNat.{u} 1) ∈ s := by
      rw [eq_restrict_of_subset_cantor hxF hsB hsub]
      exact mem_restrict.mpr ⟨hj1, j, hjDom, zfNat 1, rfl⟩
    exact ⟨j, hjDom, hnjSub, hjOr, hInS⟩
  · push Not at hInf
    obtain ⟨m, hmW, hmZero⟩ := hInf
    apply hxAvoid (zeroTailTree m)
      (ZFSet.mem_union.mpr (Or.inl ((hMemℱ₀ _).mpr ⟨m, hmW, rfl⟩)))
    intro s hsB hsub
    refine ZFSet.mem_sep.mpr ⟨hsB, fun j hjDom hmj hj1 => ?_⟩
    obtain ⟨k, hkW, hsF⟩ := mem_finSeqs.mp hsB
    have hjW : j ∈ ZFSet.omega.{u} :=
      isOrdinal_omega.isTransitive _ hkW (dom_eq_of_isFunc hsF ▸ hjDom)
    exact hmZero j hjW hmj (hsub hj1)

/-- `ExistsLuzinSetIn M` implies `MeagreUniformityEqAleph1In M`. -/
theorem existsLuzinSetIn_implies_meagreUniformityEqAleph1In
    (hL : ExistsLuzinSetIn M) : MeagreUniformityEqAleph1In M := by
  obtain ⟨L, hLM, hLUnc, hLSub, hLLuz⟩ := hL
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hLM hLUnc
  let X := ran f
  have hXM : X ∈ M := ran_mem hfM
  have hXSubL : X ⊆ L := fun x hx => by
    obtain ⟨α, hαx⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hfInj.1.1 hαx)).2
  have hXInj : HasInjectionIn M X (aleph1In M) := by
    have hω1M : aleph1In M ∈ M := aleph1In_mem
    refine hasInjectionIn_of_hasSurjectionIn hXM hω1M
      ⟨f, hfM, ⟨fun pr hpr => by
        obtain ⟨α, hα, x, _, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hpr⟩⟩, hfInj.1.2⟩,
       fun x hx => let ⟨α, hαx⟩ := mem_ran.mp hx
        ⟨α, (ZFSet.pair_mem_prod.mp (hfInj.1.1 hαx)).1, hαx⟩⟩
  have hXUnc : ¬ IsCountableIn M X := fun hXCnt => by
    have hω1Cnt : IsCountableIn M (aleph1In M) :=
      hasInjectionIn_trans aleph1In_mem hXM TransitiveModel.omega_mem
        ⟨f, hfM, ⟨fun pr hpr => by
          obtain ⟨α, hα, x, _, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hpr⟩⟩, hfInj.1.2⟩,
         fun α₁ hα₁ α₂ hα₂ x hx h1 h2 => hfInj.2 α₁ hα₁ α₂ hα₂ x (hXSubL hx) h1 h2⟩ hXCnt
    exact not_hasInjectionIn_cardSuccIn (M := M) TransitiveModel.omega_mem hω1Cnt
  refine ⟨X, hXM, hXInj, fun x hx => hLSub (hXSubL hx), fun ℱ hℱM hℱCnt hℱNwd => ?_⟩
  by_contra hAll
  push Not at hAll
  -- For each `T ∈ ℱ`, `X ∩ [T]` is countable; hence `X = ⋃_{T ∈ ℱ} (X ∩ [T])` is countable!
  let Fam := ZFSet.sep (fun S => ∃ T ∈ ℱ,
      (∀ x ∈ S, InTreeBody x T) ∧ (∀ x ∈ X, InTreeBody x T → x ∈ S))
    (TransitiveModel.powersetIn M X)
  have hPowXM : TransitiveModel.powersetIn M X ∈ M := TransitiveModel.powersetIn_mem hXM
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hFamM : Fam ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ T ∈ ρ 1,
          (∀ x ∈ ρ 0, ∀ s ∈ ρ 2, s ⊆ x → s ∈ T) ∧
          (∀ x ∈ ρ 3, (∀ s ∈ ρ 2, s ⊆ x → s ∈ T) → x ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.ball 4
        ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2)))).and
        (PureDelta0.ball 4 ((PureDelta0.ball 4
          ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [ℱ, rndBinSeqs.{u}, X] (by simp [hℱM, hB, hXM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [InTreeBody, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hPowXM
  have hMemFam : ∀ S, S ∈ Fam ↔ ∃ T ∈ ℱ, S = ZFSet.sep (fun x => InTreeBody x T) X := by
    intro S; constructor
    · intro hS
      obtain ⟨hSPow, T, hTℱ, h1, h2⟩ := ZFSet.mem_sep.mp hS
      have hSSub := ((TransitiveModel.mem_powersetIn hXM).mp hSPow).2
      exact ⟨T, hTℱ, ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_sep.mpr ⟨hSSub hx, h1 x hx⟩,
        fun hx => h2 x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2⟩⟩
    · rintro ⟨T, hTℱ, rfl⟩
      have hTM := TransitiveModel.trans hℱM hTℱ
      exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hXM).mpr
        ⟨sep_inTreeBody_mem hXM hTM, ZFSet.sep_subset⟩, T, hTℱ,
        fun x hx => (ZFSet.mem_sep.mp hx).2, fun x hxX h => ZFSet.mem_sep.mpr ⟨hxX, h⟩⟩
  have hFamCnt : IsCountableIn M Fam := by
    let sur := ZFSet.sep (fun pr => ∃ T ∈ ℱ, ∃ S ∈ Fam, pr = ZFSet.pair T S ∧
        (∀ x ∈ S, ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → s ∈ T) ∧
        (∀ x ∈ X, (∀ s ∈ rndBinSeqs.{u}, s ⊆ x → s ∈ T) → x ∈ S)) (ZFSet.prod ℱ Fam)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ T ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair T S ∧
            (∀ x ∈ S, ∀ s ∈ ρ 3, s ⊆ x → s ∈ T) ∧
            (∀ x ∈ ρ 4, (∀ s ∈ ρ 3, s ⊆ x → s ∈ T) → x ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.ball 6
            ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 3)))).and
           (PureDelta0.ball 6 ((PureDelta0.ball 6
            ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 3))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ℱ, Fam, rndBinSeqs.{u}, X]
        (by simp [hℱM, hFamM, hB, hXM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hℱM hFamM)
    refine isCountableIn_of_hasSurjectionIn hFamM hℱM
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun T hTℱ => ?_⟩, fun S hS => ?_⟩ hℱCnt
    · refine ⟨ZFSet.sep (fun x => InTreeBody x T) X, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hTℱ, (hMemFam _).mpr ⟨T, hTℱ, rfl⟩⟩, T, hTℱ, _, (hMemFam _).mpr ⟨T, hTℱ, rfl⟩, rfl,
        fun x hx => (ZFSet.mem_sep.mp hx).2, fun x hxX h => ZFSet.mem_sep.mpr ⟨hxX, h⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, hS'F, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hS'Sub := ((TransitiveModel.mem_powersetIn hXM).mp (ZFSet.mem_sep.mp hS'F).1).2
      exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_sep.mpr ⟨hS'Sub hx, h1 x hx⟩,
        fun hx => h2 x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2⟩
    · obtain ⟨T, hTℱ, rfl⟩ := (hMemFam S).mp hS
      exact ⟨T, hTℱ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hTℱ, hS⟩, T, hTℱ, _, hS, rfl,
        fun x hx => (ZFSet.mem_sep.mp hx).2, fun x hxX h => ZFSet.mem_sep.mpr ⟨hxX, h⟩⟩⟩
  have hEachCnt : ∀ S ∈ Fam, IsCountableIn M S := by
    intro S hS
    obtain ⟨T, hTℱ, rfl⟩ := (hMemFam S).mp hS
    have hTM := TransitiveModel.trans hℱM hTℱ
    exact hasInjectionIn_trans (sep_inTreeBody_mem hXM hTM) (sep_inTreeBody_mem hLM hTM)
      TransitiveModel.omega_mem (hasInjectionIn_of_subset (sep_inTreeBody_mem hXM hTM)
        fun x hx => ZFSet.mem_sep.mpr ⟨hXSubL (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2⟩)
      (hLLuz T hTM (hℱNwd T hTℱ))
  have hUniCnt := isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt hEachCnt
  have hXSubUni : X ⊆ ZFSet.sUnion Fam := fun x hx => by
    obtain ⟨T, hTℱ, hxT⟩ := hAll x hx
    exact ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun y => InTreeBody y T) X,
      (hMemFam _).mpr ⟨T, hTℱ, rfl⟩, ZFSet.mem_sep.mpr ⟨hx, hxT⟩⟩
  exact hXUnc (hasInjectionIn_trans hXM (TransitiveModel.sUnion_mem hFamM)
    TransitiveModel.omega_mem (hasInjectionIn_of_subset hXM hXSubUni) hUniCnt)

end ZFCImplications

end TopologyByExample.Forcing
