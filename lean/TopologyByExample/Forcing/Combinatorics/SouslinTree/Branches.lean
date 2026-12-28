/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.SouslinTree.Levels

/-!
# Cofinal branches at limit levels

In a countable normal binary tree whose height is a limit ordinal, every node lies on a cofinal
branch which meets a given maximal antichain.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Step function extending a chain of binary sequences `u_0 ⊆ u_1 ⊆ ...` in `Tsub` to cover
`lam` via a surjection `e : ω ↠ lam`. -/
private def branchBuildStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (lam Tsub c e t₀ n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then t₀
  else if h : ∃ k ∈ n, n = insert k k ∧
      ∃ v ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair k u ∈ r →
        u ⊆ v ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
          ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v)) ∧
        ∀ v' ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair k u ∈ r →
          u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v')) →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair v ξ ∈ c → ξ' ∉ ξ then
    h.choose_spec.2.2.choose
  else ∅

private theorem definable3_branchBuildStep {lam Tsub c e t₀ : ZFSet.{u}}
    (hlamM : lam ∈ M) (hlamLim : IsLimitOrdinal lam)
    (hTsubM : Tsub ∈ M) (hTsubB : Tsub ⊆ binSeqsIn M)
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (heM : e ∈ M) (ht₀M : t₀ ∈ M) :
    Definable3 M (fun n r y => y = branchBuildStep M lam Tsub c e t₀ n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hlamOrd := hlamLim.1
  have hUnionEq : ∀ (β x m : ZFSet.{u}), β ∈ lam → x ∈ lam →
      (((∀ z ∈ β, z ∈ m) ∧ (∀ z ∈ x, z ∈ m) ∧ (m = β ∨ m = x)) ↔ m = β ∪ x) := by
    intro β x m hβ hx
    rcases ord_union_eq_left_or_right (hlamOrd.mem hβ) (hlamOrd.mem hx) with ⟨heq, hs⟩ | ⟨heq, hs⟩
    · rw [heq]; constructor
      · rintro ⟨hb, _, rfl | rfl⟩
        · rfl
        · exact ZFSet.ext fun z => ⟨fun hz => hs hz, fun hz => hb z hz⟩
      · rintro rfl; exact ⟨fun _ h => h, fun _ h => hs h, Or.inl rfl⟩
    · rw [heq]; constructor
      · rintro ⟨_, hx', rfl | rfl⟩
        · exact ZFSet.ext fun z => ⟨fun hz => hs hz, fun hz => hx' z hz⟩
        · rfl
      · rintro rfl; exact ⟨fun _ h => hs h, fun _ h => h, Or.inr rfl⟩
  have hStepGood : Delta0Pred M (fun ρ =>
      ρ 0 ∈ Tsub ∧
      (∀ u ∈ Tsub, ZFSet.pair (ρ 1) u ∈ ρ 2 →
        u ⊆ ρ 0 ∧ (∀ x ∈ lam, ZFSet.pair (ρ 1) x ∈ e →
          ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) (ρ 0)))) := by
    have hRaw : Delta0Pred M (fun ρ =>
        ρ 0 ∈ Tsub ∧
        (∀ u ∈ Tsub, ZFSet.pair (ρ 1) u ∈ ρ 2 →
          (∀ p ∈ u, p ∈ ρ 0) ∧
          (∀ x ∈ lam, ZFSet.pair (ρ 1) x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ∀ m ∈ lam, (∀ z ∈ β, z ∈ m) → (∀ z ∈ x, z ∈ m) → (m = β ∨ m = x) →
                ∀ s ∈ lam, s = insert m m → ZFSet.IsFunc s (zfNat.{u} 2) (ρ 0)))) :=
      (Delta0Pred.mem_const hTsubM 0).and
        (Delta0Pred.ball_const hTrans hTsubM
          ((Delta0Pred.pair_mem hTrans hNe 2 0 3).imp
            ((Delta0Pred.ball hTrans 0 (Delta0Pred.mem hNe 0 2)).and
              (Delta0Pred.ball_const hTrans hlamM
                ((Delta0Pred.pair_mem_const hTrans hNe heM 3 0).imp
                  (Delta0Pred.ball_const hTrans hlamM
                    (((delta0Pred_isFunc h2M).reindex (fun | 0 => 0 | 1 => 2 | n => n)).imp
                      (Delta0Pred.ball_const hTrans hlamM
                        ((Delta0Pred.ball hTrans 1 (Delta0Pred.mem hNe 0 1)).imp
                          ((Delta0Pred.ball hTrans 2 (Delta0Pred.mem hNe 0 1)).imp
                            (((Delta0Pred.eq hNe 0 1).or (Delta0Pred.eq hNe 0 2)).imp
                              (Delta0Pred.ball_const hTrans hlamM
                                ((Delta0Pred.isSucc hTrans hNe 1 0).imp
                                  ((delta0Pred_isFunc h2M).reindex
                                    (fun | 0 => 0 | 1 => 5 | n => n)))))))))))))))
    refine hRaw.of_iff fun ρ _ => and_congr_right fun _ =>
      forall_congr' fun u => imp_congr_right fun _ => imp_congr_right fun _ =>
        and_congr_right fun _ => forall_congr' fun x => imp_congr_right fun hx =>
          imp_congr_right fun _ => forall_congr' fun β => imp_congr_right fun hβ =>
            imp_congr_right fun _ => ?_
    have hmlam : β ∪ x ∈ lam := by
      rcases ord_union_eq_left_or_right (hlamOrd.mem hβ) (hlamOrd.mem hx) with ⟨h, _⟩ | ⟨h, _⟩
      · rw [h]; exact hβ
      · rw [h]; exact hx
    constructor
    · intro h
      obtain ⟨h1, h2, h3⟩ := (hUnionEq β x (β ∪ x) hβ hx).mpr rfl
      exact h (β ∪ x) hmlam h1 h2 h3 (insert (β ∪ x) (β ∪ x)) (hlamLim.2.2 _ hmlam) rfl
    · intro h m hm h1 h2 h3 s _ rfl
      have hmeq : m = β ∪ x := (hUnionEq β x m hβ hx).mp ⟨h1, h2, h3⟩
      exact hmeq ▸ h
  have hIsMin : Delta0Pred M (fun ρ =>
      (ρ 0 ∈ Tsub ∧ ∀ u ∈ Tsub, ZFSet.pair (ρ 1) u ∈ ρ 2 →
        u ⊆ ρ 0 ∧ (∀ x ∈ lam, ZFSet.pair (ρ 1) x ∈ e →
          ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) (ρ 0))) ∧
      ∀ v' ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair (ρ 1) u ∈ ρ 2 →
        u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair (ρ 1) x ∈ e →
          ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v')) →
        ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
          ∀ ξ ∈ aleph1In M, ZFSet.pair (ρ 0) ξ ∈ c → ξ' ∉ ξ) :=
    (hStepGood.and (Delta0Pred.ball_const hTrans hTsubM
      ((hStepGood.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | n => n)).imp
        (Delta0Pred.ball_const hTrans aleph1In_mem
          ((Delta0Pred.pair_mem_const hTrans hNe hcM 1 0).imp
            (Delta0Pred.ball_const hTrans aleph1In_mem
              ((Delta0Pred.pair_mem_const hTrans hNe hcM 3 0).imp
                (Delta0Pred.mem hNe 1 0).not))))))).of_iff fun ρ _ =>
      and_congr_right fun _ => forall_congr' fun v' => imp_congr_right fun hv' =>
        imp_congr ⟨fun ⟨_, h⟩ => h, fun h => ⟨hv', h⟩⟩ Iff.rfl
  have hC0 : Delta0Pred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = t₀) :=
    (Delta0Pred.isEmpty hTrans hNe 0).and (Delta0Pred.eq_const ht₀M 2)
  have hC1 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧
        (ρ 2 ∈ Tsub ∧ ∀ u ∈ Tsub, ZFSet.pair k u ∈ ρ 1 →
          u ⊆ ρ 2 ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) (ρ 2))) ∧
        ∀ v' ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair k u ∈ ρ 1 →
          u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v')) →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair (ρ 2) ξ ∈ c → ξ' ∉ ξ) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (Delta0Pred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).and
        (hIsMin.reindex (fun | 0 => 3 | 1 => 0 | 2 => 2 | n => n))))
  have hC2 : Delta0Pred M (fun ρ =>
      ρ 0 ≠ ∅ ∧ (¬ ∃ k ∈ ρ 0, ρ 0 = insert k k ∧ ∃ v ∈ Tsub,
        (v ∈ Tsub ∧ ∀ u ∈ Tsub, ZFSet.pair k u ∈ ρ 1 →
          u ⊆ v ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v)) ∧
        ∀ v' ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair k u ∈ ρ 1 →
          u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair k x ∈ e →
            ∀ β ∈ lam, ZFSet.IsFunc β (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β ∪ x) (β ∪ x)) (zfNat.{u} 2) v')) →
          ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
            ∀ ξ ∈ aleph1In M, ZFSet.pair v ξ ∈ c → ξ' ∉ ξ) ∧ ρ 2 = ∅) :=
    (Delta0Pred.isEmpty hTrans hNe 0).not.and
      (((Delta0Pred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).and
          (Delta0Pred.bex_const hTrans hTsubM
            (hIsMin.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | n => n))))).not).and
        (Delta0Pred.isEmpty hTrans hNe 2))
  refine ((hC0.or hC1).or hC2).toDefinable.of_iff fun ρ _ => ?_
  dsimp only [branchBuildStep]
  split_ifs with h0 h1
  · constructor
    · rintro ((⟨_, hy⟩ | ⟨hne, _⟩) | ⟨hne, _⟩)
      · exact hy
      · exact (hne h0).elim
      · exact (hne h0).elim
    · intro hy; left; left; exact ⟨h0, hy⟩
  · obtain ⟨hk, hkeq, hvc⟩ := h1.choose_spec
    obtain ⟨hvT, hvg, hvmin⟩ := hvc.choose_spec
    constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, k', hk', hk'eq, ⟨hv2T, hv2g⟩, hv2min⟩) | ⟨_, hno, _⟩)
      · exact (h0 heq0).elim
      · have hkEq : k' = h1.choose := by
          rcases ZFSet.mem_insert_iff.mp (by rw [← hkeq]; exact hk') with h | h
          · exact h
          · rcases ZFSet.mem_insert_iff.mp (by rw [← hk'eq]; exact hk) with h' | h'
            · exact h'.symm
            · exact (ZFSet.mem_asymm h h').elim
        rw [hkEq] at hv2g hv2min
        obtain ⟨ξ1, h1c, _⟩ := hcInj.1.2 (ρ 2) (hTsubB hv2T)
        obtain ⟨ξ2, h2c, _⟩ := hcInj.1.2 hvc.choose (hTsubB hvT)
        have hξ1 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 h1c)).2
        have hξ2 := (ZFSet.pair_mem_prod.mp (hcInj.1.1 h2c)).2
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ1)
            (isOrdinal_aleph1In.mem hξ2) with hlt | heq | hgt
        · exact (hvmin _ hv2T hv2g ξ1 hξ1 h1c ξ2 hξ2 h2c hlt).elim
        · exact hcInj.2 (ρ 2) (hTsubB hv2T) hvc.choose (hTsubB hvT) ξ2 hξ2 (heq ▸ h1c) h2c
        · exact (hv2min _ hvT hvg ξ2 hξ2 h2c ξ1 hξ1 h1c hgt).elim
      · exact (hno ⟨h1.choose, hk, hkeq, hvc.choose, hvT, ⟨hvT, hvg⟩, hvmin⟩).elim
    · intro hy; rw [hy]; left; right
      exact ⟨h0, h1.choose, hk, hkeq, ⟨hvT, hvg⟩, hvmin⟩
  · constructor
    · rintro ((⟨heq0, _⟩ | ⟨_, k, hk, hkeq, ⟨hvT, hvg⟩, hvmin⟩) | ⟨_, _, hy⟩)
      · exact (h0 heq0).elim
      · exact (h1 ⟨k, hk, hkeq, ρ 2, hvT, hvg, hvmin⟩).elim
      · exact hy
    · intro hy; right
      refine ⟨h0, fun ⟨k, hk, hkeq, v, hvT, ⟨_, hvg⟩, hvmin⟩ =>
        h1 ⟨k, hk, hkeq, v, hvT, hvg, hvmin⟩, hy⟩

/-- Inductive chain invariant for `branchBuildStep`. -/
private theorem branchBuildStep_chain {lam Tsub c e t₀ : ZFSet.{u}}
    (hlamLim : IsLimitOrdinal lam)
    (hTsubB : Tsub ⊆ binSeqsIn M)
    (hTsubH : ∀ u ∈ Tsub, dom u ∈ lam)
    (hTsubNorm : ∀ u ∈ Tsub, ∀ β ∈ lam, dom u ⊆ β → ∃ v ∈ Tsub, dom v = β ∧ u ⊆ v)
    (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (heFunc : ZFSet.IsFunc ZFSet.omega lam e) (ht₀ : t₀ ∈ Tsub) :
    ∀ n : ℕ, wfRec (branchBuildStep M lam Tsub c e t₀) (zfNat.{u} n) ∈ Tsub ∧
      t₀ ⊆ wfRec (branchBuildStep M lam Tsub c e t₀) (zfNat.{u} n) ∧
      (∀ k < n, wfRec (branchBuildStep M lam Tsub c e t₀) (zfNat.{u} k) ⊆
        wfRec (branchBuildStep M lam Tsub c e t₀) (zfNat.{u} n)) ∧
      (∀ k, n = k + 1 → apply e (zfNat.{u} k) ∈
        dom (wfRec (branchBuildStep M lam Tsub c e t₀) (zfNat.{u} n))) := by
  let step := branchBuildStep M lam Tsub c e t₀
  have hlamOrd := hlamLim.1
  intro n
  induction n with
  | zero =>
    have h0eq : wfRec step (zfNat.{u} 0) = t₀ := by
      change wfRec step ∅ = t₀; rw [wfRec_eq]; dsimp only [step, branchBuildStep]; simp
    rw [h0eq]
    exact ⟨ht₀, fun _ h => h, fun k hk => by omega, fun k hk => by omega⟩
  | succ k ih =>
    obtain ⟨hukT, ht₀uk, hprev, _⟩ := ih
    have hukB := hTsubB hukT
    obtain ⟨_, β, _, hukF⟩ := ZFSet.mem_sep.mp hukB
    have hβEq : dom (wfRec step (zfNat.{u} k)) = β := dom_eq_of_isFunc hukF
    have hβlam : β ∈ lam := hβEq ▸ hTsubH _ hukT
    have hx : apply e (zfNat.{u} k) ∈ lam := apply_mem_codomain heFunc (zfNat_mem_omega k)
    have hmlam : β ∪ apply e (zfNat.{u} k) ∈ lam := by
      rcases ord_union_eq_left_or_right (hlamOrd.mem hβlam) (hlamOrd.mem hx) with ⟨h, _⟩ | ⟨h, _⟩
      · rw [h]; exact hβlam
      · rw [h]; exact hx
    let target := insert (β ∪ apply e (zfNat.{u} k)) (β ∪ apply e (zfNat.{u} k))
    have htargetLam : target ∈ lam := hlamLim.2.2 _ hmlam
    have hβsubT : dom (wfRec step (zfNat.{u} k)) ⊆ target := by
      rw [hβEq]; intro z hz
      exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hz))
    obtain ⟨v₀, hv₀T, hv₀dom, hukv₀⟩ := hTsubNorm _ hukT target htargetLam hβsubT
    have hGoodV : ∀ v ∈ Tsub, (wfRec step (zfNat.{u} k) ⊆ v ∧
        ZFSet.IsFunc target (zfNat.{u} 2) v) →
        ∀ u ∈ Tsub, ZFSet.pair (zfNat.{u} k) u ∈ wfRecGraph step (zfNat.{u} (k + 1)) →
          u ⊆ v ∧ (∀ x ∈ lam, ZFSet.pair (zfNat.{u} k) x ∈ e →
            ∀ β' ∈ lam, ZFSet.IsFunc β' (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β' ∪ x) (β' ∪ x)) (zfNat.{u} 2) v) := by
      intro v _ ⟨huv, hvF⟩ u _ hmem
      obtain ⟨m, _, hpair⟩ := mem_wfRecGraph.mp hmem
      obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp hpair
      rw [hval] at *
      refine ⟨huv, fun x _ hkx β' _ huF => ?_⟩
      have hxeq : x = apply e (zfNat.{u} k) :=
        (apply_eq_of_mem (isFunction_of_isFunc heFunc) hkx).symm
      have hβ'eq : β' = β := (dom_eq_of_isFunc huF).symm.trans hβEq
      rw [hxeq, hβ'eq]; exact hvF
    have hv₀Func : ZFSet.IsFunc target (zfNat.{u} 2) v₀ := by
      obtain ⟨_, γ, _, hv₀F⟩ := ZFSet.mem_sep.mp (hTsubB hv₀T)
      exact ((dom_eq_of_isFunc hv₀F).symm.trans hv₀dom) ▸ hv₀F
    let R : Set Ordinal.{u} := { d | ∃ v ∈ Tsub,
      (∀ u ∈ Tsub, ZFSet.pair (zfNat.{u} k) u ∈ wfRecGraph step (zfNat.{u} (k + 1)) →
        u ⊆ v ∧ (∀ x ∈ lam, ZFSet.pair (zfNat.{u} k) x ∈ e →
          ∀ β' ∈ lam, ZFSet.IsFunc β' (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β' ∪ x) (β' ∪ x)) (zfNat.{u} 2) v)) ∧
      d = (apply c v).rank }
    have hRne : R.Nonempty :=
      ⟨(apply c v₀).rank, v₀, hv₀T, hGoodV v₀ hv₀T ⟨hukv₀, hv₀Func⟩, rfl⟩
    obtain ⟨v₁, hv₁T, hv₁g, hv₁r⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hv₁min : ∀ v' ∈ Tsub, (∀ u ∈ Tsub,
        ZFSet.pair (zfNat.{u} k) u ∈ wfRecGraph step (zfNat.{u} (k + 1)) →
        u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair (zfNat.{u} k) x ∈ e →
          ∀ β' ∈ lam, ZFSet.IsFunc β' (zfNat.{u} 2) u →
            ZFSet.IsFunc (insert (β' ∪ x) (β' ∪ x)) (zfNat.{u} 2) v')) →
        ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
          ∀ ξ ∈ aleph1In M, ZFSet.pair v₁ ξ ∈ c → ξ' ∉ ξ := by
      intro v' hv'T hv'g ξ' _ h1' ξ _ h1 hlt
      have hξ'eq : apply c v' = ξ' := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1'
      have hξeq : apply c v₁ = ξ := apply_eq_of_mem (isFunction_of_isFunc hcInj.1) h1
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
        ⟨v', hv'T, hv'g, rfl⟩ (hv₁r ▸ hξ'eq ▸ hξeq ▸ ZFSet.rank_lt_of_mem hlt)
    have hne0 : zfNat.{u} (k + 1) ≠ ∅ := fun h => by
      have hm : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
      exact ZFSet.notMem_empty _ (h ▸ hm)
    have hex1 : ∃ m ∈ zfNat.{u} (k + 1), zfNat.{u} (k + 1) = insert m m ∧
        ∃ v ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair m u ∈ wfRecGraph step (zfNat.{u} (k + 1)) →
          u ⊆ v ∧ (∀ x ∈ lam, ZFSet.pair m x ∈ e →
            ∀ β' ∈ lam, ZFSet.IsFunc β' (zfNat.{u} 2) u →
              ZFSet.IsFunc (insert (β' ∪ x) (β' ∪ x)) (zfNat.{u} 2) v)) ∧
          ∀ v' ∈ Tsub, (∀ u ∈ Tsub, ZFSet.pair m u ∈ wfRecGraph step (zfNat.{u} (k + 1)) →
            u ⊆ v' ∧ (∀ x ∈ lam, ZFSet.pair m x ∈ e →
              ∀ β' ∈ lam, ZFSet.IsFunc β' (zfNat.{u} 2) u →
                ZFSet.IsFunc (insert (β' ∪ x) (β' ∪ x)) (zfNat.{u} 2) v')) →
            ∀ ξ' ∈ aleph1In M, ZFSet.pair v' ξ' ∈ c →
              ∀ ξ ∈ aleph1In M, ZFSet.pair v ξ ∈ c → ξ' ∉ ξ :=
      ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl, v₁, hv₁T, hv₁g, hv₁min⟩
    have heval : ∃ w ∈ Tsub, wfRec step (zfNat.{u} (k + 1)) = w ∧
        wfRec step (zfNat.{u} k) ⊆ w ∧ ZFSet.IsFunc target (zfNat.{u} 2) w := by
      rw [wfRec_eq]
      change ∃ w ∈ Tsub, branchBuildStep M lam Tsub c e t₀ (zfNat.{u} (k + 1))
        (wfRecGraph step (zfNat.{u} (k + 1))) = w ∧ _
      dsimp only [branchBuildStep]
      split_ifs with h0'
      · exact (hne0 h0').elim
      · have hmEq : hex1.choose = zfNat.{u} k := by
          rcases ZFSet.mem_insert_iff.mp hex1.choose_spec.1 with h | h
          · exact h
          · have hm' : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
            rw [hex1.choose_spec.2.1] at hm'
            rcases ZFSet.mem_insert_iff.mp hm' with h' | h'
            · exact h'.symm
            · exact (ZFSet.mem_asymm h h').elim
        have hwc := hex1.choose_spec.2.2.choose_spec
        have hmemK : ZFSet.pair hex1.choose (wfRec step (zfNat.{u} k)) ∈
            wfRecGraph step (zfNat.{u} (k + 1)) := by
          rw [hmEq]; exact mem_wfRecGraph.mpr ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl⟩
        have hgu := hwc.2.1 (wfRec step (zfNat.{u} k)) hukT hmemK
        have hpairE : ZFSet.pair hex1.choose (apply e (zfNat.{u} k)) ∈ e := by
          rw [hmEq]
          exact pair_apply_mem (isFunction_of_isFunc heFunc)
            ((dom_eq_of_isFunc heFunc).symm ▸ zfNat_mem_omega k)
        exact ⟨hex1.choose_spec.2.2.choose, hwc.1, rfl, hgu.1,
          hgu.2 (apply e (zfNat.{u} k)) hx hpairE β hβlam hukF⟩
    obtain ⟨w, hwT, hweq, hukw, hwF⟩ := heval
    rw [hweq]
    refine ⟨hwT, fun z hz => hukw (ht₀uk hz), fun j hj => ?_, fun k' hk' => ?_⟩
    · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
      · exact fun z hz => hukw (hprev j hlt hz)
      · exact hukw
    · obtain rfl : k' = k := Nat.succ.inj hk'.symm
      rw [dom_eq_of_isFunc hwF]
      dsimp only [target]
      rcases ord_union_eq_left_or_right (hlamOrd.mem hβlam) (hlamOrd.mem hx) with ⟨h, hs⟩ | ⟨h, _⟩
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hlamOrd.mem hx) (hlamOrd.mem hβlam) with
          hl | rfl | hg
        · exact ZFSet.mem_insert_of_mem _ (by rw [h]; exact hl)
        · rw [h]; exact ZFSet.mem_insert _ _
        · exact (ZFSet.mem_irrefl _ (hs hg)).elim
      · rw [h]; exact ZFSet.mem_insert _ _

/-- At a limit ordinal `lam ∈ ω₁^M`, given a normal downward-closed subtree `Tsub` of height
`lam` and any `t ∈ Tsub`, there exists a `SealedBranch M lam Tsub A t s`. -/
theorem exists_sealedBranch_at_limit {lam Tsub A c t : ZFSet.{u}}
    (hlam1 : lam ∈ aleph1In M) (hlamLim : IsLimitOrdinal lam)
    (hTsubM : Tsub ∈ M) (hTsubB : Tsub ⊆ binSeqsIn M)
    (hTsubH : ∀ u ∈ Tsub, dom u ∈ lam)
    (hTsubDown : ∀ u ∈ Tsub, ∀ β ∈ dom u, restrictBin u β ∈ Tsub)
    (hTsubNorm : ∀ u ∈ Tsub, ∀ β ∈ lam, dom u ⊆ β → ∃ v ∈ Tsub, dom v = β ∧ u ⊆ v)
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (ht : t ∈ Tsub) :
    ∃ s ∈ binSeqsIn M, SealedBranch M lam Tsub A t s := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hTrans hW (zfNat_mem_omega 2)
  have hlamM : lam ∈ M := hTrans aleph1In_mem hlam1
  have hlamOrd := hlamLim.1
  have hexT₀ : ∃ t₀ ∈ Tsub, t ⊆ t₀ ∧ (IsMaxAntichainIn Tsub A → ∃ a ∈ A, a ⊆ t₀) := by
    by_cases hM : IsMaxAntichainIn Tsub A
    · obtain ⟨a, haA, hat | hta⟩ := hM.2.2 t ht
      · exact ⟨t, ht, fun _ h => h, fun _ => ⟨a, haA, hat⟩⟩
      · exact ⟨a, hM.1 haA, hta, fun _ => ⟨a, haA, fun _ h => h⟩⟩
    · exact ⟨t, ht, fun _ h => h, fun h => (hM h).elim⟩
  obtain ⟨t₀, ht₀, htt₀, ht₀A⟩ := hexT₀
  have ht₀M : t₀ ∈ M := hTrans hTsubM ht₀
  have h0lam : (∅ : ZFSet.{u}) ∈ lam := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hlamOrd with h | heq | h
    · exact h
    · exact (hlamLim.2.1 heq.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  obtain ⟨e, heM, heFunc, heSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hlamM hW h0lam (isCountableIn_of_mem_aleph1In hlam1)
  let step := branchBuildStep M lam Tsub c e t₀
  have hGM : ∀ n ∈ M, ∀ r ∈ M, step n r ∈ M := fun _ _ _ _ => by
    dsimp only [step, branchBuildStep]; split_ifs with h0 h1
    · exact ht₀M
    · exact hTrans hTsubM h1.choose_spec.2.2.choose_spec.1
    · exact TransitiveModel.empty_mem M
  have hStepDef := definable3_branchBuildStep hlamM hlamLim hTsubM hTsubB hcM hcInj heM ht₀M
  let G := wfRecGraph step ZFSet.omega
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hGM hStepDef hW
    have heq : G = restrict f ZFSet.omega := by
      ext z; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec step n, rfl⟩
      · rintro ⟨hzf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨n, hn, ((apply_eq_of_mem haf.1 hzf).symm.trans (haf.apply_eq hnd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hChain := branchBuildStep_chain hlamLim hTsubB hTsubH hTsubNorm hcInj heFunc ht₀
  -- Set `s := ⋃₀ ran G ∈ M`!
  let s := ZFSet.sUnion (ran G)
  have hsM : s ∈ M := TransitiveModel.sUnion_mem (ran_mem hGM_mem)
  have hsmem : ∀ p, p ∈ s ↔ ∃ n : ℕ, p ∈ wfRec step (zfNat.{u} n) := by
    intro p; rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨u, hu, hpu⟩
      obtain ⟨m, hm⟩ := mem_ran.mp hu
      obtain ⟨m', hm'w, hp⟩ := mem_wfRecGraph.mp hm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm'w
      exact ⟨n, hpu⟩
    · rintro ⟨n, hpn⟩
      exact ⟨wfRec step (zfNat.{u} n),
        mem_ran.mpr ⟨zfNat.{u} n, mem_wfRecGraph.mpr ⟨zfNat.{u} n, zfNat_mem_omega n, rfl⟩⟩, hpn⟩
  have hsFunc : ZFSet.IsFunc lam (zfNat.{u} 2) s := by
    refine ⟨fun p hp => ?_, fun γ hγ => ?_⟩
    · obtain ⟨n, hpn⟩ := (hsmem p).mp hp
      obtain ⟨_, α, _, huF⟩ := ZFSet.mem_sep.mp (hTsubB (hChain n).1)
      have hαlam : α ∈ lam := (dom_eq_of_isFunc huF) ▸ hTsubH _ (hChain n).1
      obtain ⟨γ, hγ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (huF.1 hpn)
      exact ZFSet.pair_mem_prod.mpr ⟨hlamOrd.isTransitive.mem_trans hγ hαlam, hb⟩
    · obtain ⟨m, hm, hmγ⟩ := heSurj γ hγ
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      have hγdom : γ ∈ dom (wfRec step (zfNat.{u} (k + 1))) :=
        (apply_eq_of_mem (isFunction_of_isFunc heFunc) hmγ) ▸ (hChain (k + 1)).2.2.2 k rfl
      obtain ⟨_, α, _, huF⟩ := ZFSet.mem_sep.mp (hTsubB (hChain (k + 1)).1)
      obtain ⟨b, hγb, huniq⟩ := huF.2 γ ((dom_eq_of_isFunc huF) ▸ hγdom)
      refine ⟨b, (hsmem _).mpr ⟨k + 1, hγb⟩, fun b' hb' => ?_⟩
      obtain ⟨n, hγb'⟩ := (hsmem _).mp hb'
      rcases le_total n (k + 1) with hle | hle
      · rcases Nat.lt_or_eq_of_le hle with hlt | rfl
        · exact huniq b' ((hChain (k + 1)).2.2.1 n hlt hγb')
        · exact huniq b' hγb'
      · obtain ⟨_, α', _, huF'⟩ := ZFSet.mem_sep.mp (hTsubB (hChain n).1)
        rcases Nat.lt_or_eq_of_le hle with hlt | rfl
        · exact (isFunction_of_isFunc huF').2 γ b' b hγb' ((hChain n).2.2.1 (k + 1) hlt hγb)
        · exact huniq b' hγb'
  have hsB : s ∈ binSeqsIn M := ZFSet.mem_sep.mpr
    ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph1In_mem h2M)).mpr
      ⟨hsM, fun z hz =>
        let ⟨γ, hγ, b, hb, heq⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
        heq ▸ ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive.mem_trans hγ hlam1, hb⟩⟩,
     lam, hlam1, hsFunc⟩
  refine ⟨s, hsB, hsB, hsFunc, fun p hp => (hsmem p).mpr ⟨0, (hChain 0).2.1 (htt₀ hp)⟩,
    fun β hβ => ?_, fun hMax => ?_⟩
  · obtain ⟨m, hm, hmβ⟩ := heSurj β hβ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    have hβdom : β ∈ dom (wfRec step (zfNat.{u} (k + 1))) :=
      (apply_eq_of_mem (isFunction_of_isFunc heFunc) hmβ) ▸ (hChain (k + 1)).2.2.2 k rfl
    have hEq : restrictBin s β = restrictBin (wfRec step (zfNat.{u} (k + 1))) β := by
      have hsub : wfRec step (zfNat.{u} (k + 1)) ⊆ s := fun p hp => (hsmem p).mpr ⟨k + 1, hp⟩
      obtain ⟨_, α, _, huF⟩ := ZFSet.mem_sep.mp (hTsubB (hChain (k + 1)).1)
      have hαEq : dom (wfRec step (zfNat.{u} (k + 1))) = α := dom_eq_of_isFunc huF
      have hαlam : α ∈ lam := hαEq ▸ hTsubH _ (hChain (k + 1)).1
      have hβα : β ⊆ α := (hlamOrd.mem hαlam).isTransitive _ (hαEq ▸ hβdom)
      have hrestF := restrictBin_isFunc hβα huF
      exact restrictBin_of_subset hrestF hsFunc
        (fun p hp => hsub (restrictBin_subset _ _ hp))
    rw [hEq]
    exact hTsubDown _ (hChain (k + 1)).1 β hβdom
  · obtain ⟨a, haA, hat₀⟩ := ht₀A hMax
    exact ⟨a, haA, fun p hp => (hsmem p).mpr ⟨0, (hChain 0).2.1 (hat₀ hp)⟩⟩

end TopologyByExample.Forcing
