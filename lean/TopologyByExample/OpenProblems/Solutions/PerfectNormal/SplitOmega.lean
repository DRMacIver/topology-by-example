/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals

/-!
# Splitting a countable family of subsets of omega

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

private def wide (R : ZFSet.{0} → ZFSet.{0} → Prop) (i : ZFSet.{0}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega, k ∈ x ∧ R i x

private def between (R : ZFSet.{0} → ZFSet.{0} → Prop) (i l u : ZFSet.{0}) : Prop :=
  ∃ x ∈ u, l ∈ x ∧ R i x

private theorem omega_mem_trans {x y z : ZFSet.{0}} (hz : z ∈ ZFSet.omega)
    (hxy : x ∈ y) (hyz : y ∈ z) : x ∈ z :=
  (isOrdinal_omega.mem hz).isTransitive _ hyz hxy

private theorem common_bound {E e : ZFSet.{0}} (he : ZFSet.IsFunc ZFSet.omega E e)
    (R : ZFSet.{0} → ZFSet.{0} → Prop) {l : ZFSet.{0}} (hl : l ∈ ZFSet.omega) (n : ℕ) :
    ∃ u ∈ ZFSet.omega, l ∈ u ∧
      ∀ j ∈ zfNat n, ∀ i ∈ E, ZFSet.pair j i ∈ e → wide R i → between R i l u := by
  classical
  induction n with
  | zero =>
    exact ⟨insert l l, isLimitOrdinal_omega.2.2 l hl, ZFSet.mem_insert _ _,
      fun j hj => (ZFSet.notMem_empty j hj).elim⟩
  | succ n ih =>
    obtain ⟨u, hu, hlu, hith⟩ := ih
    obtain ⟨i, hi, _⟩ := he.2 (zfNat n) (zfNat_mem_omega n)
    by_cases hWide : wide R i
    · obtain ⟨x, hx, hux, hRx⟩ := hWide u hu
      have hul := omega_mem_trans hx hlu hux
      refine ⟨insert x x, isLimitOrdinal_omega.2.2 x hx, ZFSet.mem_insert_of_mem x hul,
        fun j hj q hq hjq hWideq => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hjn
      · have hqi := (isFunction_of_isFunc he).2 _ _ _ hjq hi
        exact ⟨x, ZFSet.mem_insert _ _, hul, hqi.symm ▸ hRx⟩
      · obtain ⟨z, hz, hlz, hRz⟩ := hith j hjn q hq hjq hWideq
        exact ⟨z, ZFSet.mem_insert_of_mem x (omega_mem_trans hx hz hux), hlz, hRz⟩
    · refine ⟨u, hu, hlu, fun j hj q hq hjq hWideq => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hjn
      · have hqi := (isFunction_of_isFunc he).2 _ _ _ hjq hi
        exact (hWide (hqi ▸ hWideq)).elim
      · exact hith j hjn q hq hjq hWideq

/-- An internally countable family of subsets of `ω` has an internal set that splits every
unbounded member into two unbounded subsets. -/
theorem split_omega_family {M : Set ZFSet.{0}} [TransitiveModel M] {E : ZFSet.{0}}
    (hE : E ∈ M) (hne : ∃ i, i ∈ E) (hc : IsCountableIn M E)
    {R : ZFSet.{0} → ZFSet.{0} → Prop} (hR : Definable2 M R) :
    ∃ S ∈ M, S ⊆ ZFSet.omega ∧ ∀ i ∈ E,
      (∀ k ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega, k ∈ x ∧ R i x) →
      (∀ k ∈ ZFSet.omega, ∃ x ∈ S, k ∈ x ∧ R i x) ∧
      ∀ k ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega, k ∈ x ∧ R i x ∧ x ∉ S := by
  obtain ⟨_, hi₀⟩ := hne
  obtain ⟨e, heM, he, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hE omega_mem hi₀ hc
  let W := ZFSet.prod ZFSet.omega ZFSet.omega
  have hWM : W ∈ M := prod_mem omega_mem omega_mem
  let meets (n l m u : ZFSet.{0}) : Prop :=
    ∀ j ∈ n, ∀ i ∈ E, ZFSet.pair j i ∈ e → wide R i → between R i l m ∧ between R i m u
  let advance (n p q : ZFSet.{0}) : Prop :=
    ∃ l ∈ ZFSet.omega, ∃ u ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega, ∃ w ∈ ZFSet.omega,
      p = ZFSet.pair l u ∧ q = ZFSet.pair v w ∧ u ∈ v ∧ v ∈ w ∧ meets n u v w
  have hWide (i : ℕ) : DefinablePred M (fun ρ => wide R (ρ i)) :=
    DefinablePred.ball_const trans omega_mem (DefinablePred.bex_const trans omega_mem
      ((DefinablePred.mem nonempty 1 0).and (hR.reindex (fun | 0 => i + 2 | _ => 0))))
  have hBetween (i l u : ℕ) : DefinablePred M (fun ρ => between R (ρ i) (ρ l) (ρ u)) :=
    DefinablePred.bex trans u ((DefinablePred.mem nonempty (l + 1) 0).and
      (hR.reindex (fun | 0 => i + 1 | _ => 0)))
  have hMeets : DefinablePred M (fun ρ => meets (ρ 4) (ρ 2) (ρ 1) (ρ 0)) :=
    DefinablePred.ball trans 4 (DefinablePred.ball_const trans hE
      ((Delta0Pred.pair_mem_const trans nonempty heM 1 0).toDefinable.imp
        ((hWide 0).imp ((hBetween 0 4 3).and (hBetween 0 3 2)))))
  have hAdvance : Definable3 M advance :=
    DefinablePred.bex_const trans omega_mem (DefinablePred.bex_const trans omega_mem
      (DefinablePred.bex_const trans omega_mem (DefinablePred.bex_const trans omega_mem
        ((Delta0Pred.isPair trans nonempty 3 2 5).toDefinable.and
          ((Delta0Pred.isPair trans nonempty 1 0 6).toDefinable.and
            ((DefinablePred.mem nonempty 2 1).and
              ((DefinablePred.mem nonempty 1 0).and hMeets)))))))
  obtain ⟨g, hg, hg0, hgStep⟩ := exists_omega_chain_of_step hWM
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩) hAdvance (by
      intro n hn p hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨l, hl, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨v, hv, huv, hvMeets⟩ := common_bound he R hu n
      obtain ⟨w, hw, hvw, hwMeets⟩ := common_bound he R hv n
      exact ⟨ZFSet.pair v w, ZFSet.pair_mem_prod.mpr ⟨hv, hw⟩,
        l, hl, u, hu, v, hv, w, hw, rfl, rfl, huv, hvw,
        fun j hj i hi hji hwide => ⟨hvMeets j hj i hi hji hwide, hwMeets j hj i hi hji hwide⟩⟩)
  obtain ⟨hgM, hgFun⟩ := (mem_funsIn omega_mem hWM).mp hg
  have hCoords (n : ℕ) : ∃ l u : ℕ, apply g (zfNat n) = ZFSet.pair (zfNat l) (zfNat u) := by
    obtain ⟨l, hl, u, hu, heq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hgFun (zfNat_mem_omega n))
    obtain ⟨nl, rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨nu, rfl⟩ := mem_omega_iff.mp hu
    exact ⟨nl, nu, heq⟩
  choose l u hCoords using hCoords
  have hStep (n : ℕ) : u n < l (n + 1) ∧ l (n + 1) < u (n + 1) ∧
      meets (zfNat n) (zfNat (u n)) (zfNat (l (n + 1))) (zfNat (u (n + 1))) := by
    have h := hgStep n
    rw [hCoords n, hCoords (n + 1)] at h
    obtain ⟨l', _, u', _, v', _, w', _, hp, hq, huv, hvw, hMeets⟩ := h
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp.symm
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq.symm
    exact ⟨zfNat_mem_iff.mp huv, zfNat_mem_iff.mp hvw, hMeets⟩
  have hle (n : ℕ) : l n ≤ u n := by
    cases n with
    | zero =>
      have h := ZFSet.pair_inj.mp ((hCoords 0).symm.trans hg0)
      exact le_of_eq (zfNat_injective (h.1.trans h.2.symm))
    | succ n => exact (hStep n).2.1.le
  have hlMono : StrictMono l :=
    strictMono_nat_of_lt_succ fun n => (hle n).trans_lt (hStep n).1
  have huMono : StrictMono u :=
    strictMono_nat_of_lt_succ fun n => (hStep n).1.trans (hStep n).2.1
  let inside (k : ZFSet.{0}) : Prop :=
    ∃ n ∈ ZFSet.omega, ∃ p ∈ W, ZFSet.pair n p ∈ g ∧
      ∃ left ∈ ZFSet.omega, ∃ right ∈ ZFSet.omega,
        p = ZFSet.pair left right ∧ left ∈ k ∧ k ∈ right
  have hInside : Definable1 M inside :=
    Delta0Pred.toDefinable <| Delta0Pred.bex_const trans omega_mem
      (Delta0Pred.bex_const trans hWM ((Delta0Pred.pair_mem_const trans nonempty hgM 1 0).and
        (Delta0Pred.bex_const trans omega_mem (Delta0Pred.bex_const trans omega_mem
          ((Delta0Pred.isPair trans nonempty 1 0 2).and
            ((Delta0Pred.mem nonempty 1 4).and (Delta0Pred.mem nonempty 4 0)))))))
  let S := ZFSet.sep inside ZFSet.omega
  have hS (k : ℕ) : zfNat k ∈ S ↔ ∃ n, l n < k ∧ k < u n := by
    constructor
    · intro hk
      obtain ⟨n, hn, p, _, hnp, left, _, right, _, rfl, hlk, hkr⟩ := (ZFSet.mem_sep.mp hk).2
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have h := (hCoords n).symm.trans (apply_eq_of_mem (isFunction_of_isFunc hgFun) hnp)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h.symm
      exact ⟨n, zfNat_mem_iff.mp hlk, zfNat_mem_iff.mp hkr⟩
    · rintro ⟨n, hlk, hkr⟩
      have hnm := zfNat_mem_omega.{0} n
      have hp := pair_apply_mem (isFunction_of_isFunc hgFun) ((dom_eq_of_isFunc hgFun).symm ▸ hnm)
      exact ZFSet.mem_sep.mpr ⟨zfNat_mem_omega k, zfNat n, hnm, apply g (zfNat n),
        apply_mem_codomain hgFun hnm, hp, zfNat (l n), zfNat_mem_omega _, zfNat (u n),
        zfNat_mem_omega _, hCoords n, zfNat_mem_iff.mpr hlk, zfNat_mem_iff.mpr hkr⟩
  refine ⟨S, sep_mem_of_definable hInside omega_mem, ZFSet.sep_subset, fun i hi hwide => ?_⟩
  obtain ⟨j, hj, hji⟩ := heSurj i hi
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  have hBoth (k : ZFSet.{0}) (hk : k ∈ ZFSet.omega) :
      (∃ x ∈ S, k ∈ x ∧ R i x) ∧
        (∃ x ∈ ZFSet.omega, k ∈ x ∧ R i x ∧ x ∉ S) := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    let n := max k j + 1
    have hjn : j < n := Nat.lt_succ_of_le (Nat.le_max_right _ _)
    have hku : k < u n := (Nat.lt_succ_of_le (Nat.le_max_left _ _)).trans_le huMono.le_apply
    have ⟨⟨x, hxl, hux, hRx⟩, ⟨y, hyu, hly, hRy⟩⟩ :=
      (hStep n).2.2 (zfNat j) (zfNat_mem_iff.mpr hjn) i hi hji hwide
    obtain ⟨x, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hxl)
    obtain ⟨y, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hyu)
    have hxu := zfNat_mem_iff.mp hux
    have hxl := zfNat_mem_iff.mp hxl
    have hly := zfNat_mem_iff.mp hly
    have hyu := zfNat_mem_iff.mp hyu
    refine ⟨⟨zfNat y, (hS y).mpr ⟨n + 1, hly, hyu⟩,
      zfNat_mem_iff.mpr (hku.trans ((hStep n).1.trans hly)), hRy⟩,
      ⟨zfNat x, zfNat_mem_omega x, zfNat_mem_iff.mpr (hku.trans hxu), hRx, ?_⟩⟩
    rintro hx
    obtain ⟨m, hmx, hxm⟩ := (hS x).mp hx
    rcases le_or_gt m n with hm | hm
    · exact (not_lt_of_ge (huMono.monotone hm)) (hxu.trans hxm)
    · exact (not_lt_of_ge (hlMono.monotone (Nat.succ_le_of_lt hm))) (hmx.trans hxl)
  exact ⟨fun k hk => (hBoth k hk).1, fun k hk => (hBoth k hk).2⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
