/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Avoid
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.TestSystems.Names

/-!
# The one-step property below a sequence of conditions

Let a submodel be good for a point and all sequences of tests of all rates. We show that its limits
of runs are generic conditions which force that the generic extension of the submodel is good.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

section Table

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N 𝒟 𝒲 : ZFSet.{u}} {l : ℕ → ℕ}
  {Q : ForcingPoset V} {x : ℕ → Bool}

/-- **Finitely many rows with different rates.** The first rows of a table are the rows of a table
all of whose rows have the same rate. -/
theorem exists_rows (hN : ArithModel V θ N) (hC : codeSet.{u} ∈ N) (hP : Has N Q) (hD : 𝒟 ∈ N)
    (hDt : Table Q natPairs codeSet 𝒲 𝒟) (hR : Rated (rates.{u} l) 𝒲) (c : ℕ) :
    ∃ G ∈ N, ∃ e, IsTable l e Q G ∧ ∀ i < c, ∀ w m a, ZFSet.pair w
      (ZFSet.pair (ZFSet.pair (zfNat i) m) a) ∈ 𝒟 → ZFSet.pair w
        (ZFSet.pair (ZFSet.pair (zfNat i) m) a) ∈ G := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hgr := PPointLimit.Model.prod_mem hN.model hω hω
  have hgC := PPointLimit.Model.prod_mem hN.model hgr hC
  have hPc := hP.carrier
  have hc := hN.nat c
  let o : ZFSet.{u} := zfNat (encode ([] : List Str))
  have ho : o ∈ N := hN.nat _
  have hoC : o ∈ codeSet.{u} := zfNat_mem_natSet.mpr ⟨[], rfl⟩
  let Z (z : ZFSet.{u}) : Prop := ∃ w ∈ Q.P, ∃ y ∈ ZFSet.prod natPairs codeSet, z = ZFSet.pair w y ∧
    ∃ i ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ p ∈ natPairs.{u}, p = ZFSet.pair i m ∧
      ∃ a ∈ codeSet.{u}, y = ZFSet.pair p a ∧
        ((i ∈ zfNat.{u} c ∧ z ∈ 𝒟) ∨ (i ∉ zfNat.{u} c ∧ a = o))
  have hG : ZFSet.sep Z (ZFSet.prod Q.P (ZFSet.prod natPairs codeSet)) ∈ N :=
    sep_mem_model hN.model (PPointLimit.Model.prod_mem hN.model hPc hgC) (by
      simp only [Z]
      bdef hne)
  have hmem {w a : ZFSet.{u}} {i m : ℕ} : ZFSet.pair w (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m))
      a) ∈ ZFSet.sep Z (ZFSet.prod Q.P (ZFSet.prod natPairs codeSet)) ↔ (i < c ∧ ZFSet.pair w
        (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) a) ∈ 𝒟) ∨ (c ≤ i ∧ w ∈ Q.P ∧ a = o) := by
    have hp : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ natPairs :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, w', hw, y, -, h1, i', -, m', -, _, -, rfl, a', -, rfl, h2⟩
      obtain ⟨rfl, h3⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp h3
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
      rcases h2 with ⟨h2, h5⟩ | ⟨h2, h5⟩
      · exact .inl ⟨zfNat_mem_iff.mp h2, h5⟩
      · exact .inr ⟨not_lt.mp fun h ↦ h2 (zfNat_mem_iff.mpr h), hw, h5⟩
    · intro h1
      have h2 : w ∈ Q.P ∧ a ∈ codeSet.{u} := by
        rcases h1 with ⟨-, h1⟩ | ⟨-, h1, rfl⟩
        · exact ⟨(hDt.mem h1).1, (hDt.mem h1).2.2⟩
        · exact ⟨h1, hoC⟩
      have hy := ZFSet.pair_mem_prod.mpr ⟨hp, h2.2⟩
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨h2.1, hy⟩, w, h2.1, _, hy, rfl, _, zfNat_mem_omega i, _,
        zfNat_mem_omega m, _, hp, rfl, a, h2.2, rfl, ?_⟩
      exact h1.imp (fun h ↦ ⟨zfNat_mem_iff.mpr h.1, h.2⟩)
        fun h ↦ ⟨fun h' ↦ absurd (zfNat_mem_iff.mp h') (not_lt.mpr h.1), h.2.2⟩
  have hR' (i : ℕ) : ∃ e, ∀ m a, ZFSet.pair (ZFSet.pair (zfNat i) m) a ∈ 𝒲 →
      ZFSet.pair m a ∈ rate l e := by
    obtain ⟨ρ, hρ, h1⟩ := hR _ (zfNat_mem_omega i)
    obtain ⟨e, rfl⟩ := mem_rates.mp hρ
    exact ⟨e, h1⟩
  choose ε hε using hR'
  have hgrid {p : ZFSet.{u}} (hp : p ∈ natPairs.{u}) :
      ∃ i m : ℕ, p = ZFSet.pair (zfNat i) (zfNat m) := by
    obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨i, m, rfl⟩
  have hsub {w y : ZFSet.{u}} (h : ZFSet.pair w y ∈ ZFSet.sep Z (ZFSet.prod Q.P
      (ZFSet.prod natPairs codeSet))) : ∃ (i m : ℕ) (a : ZFSet.{u}), y = ZFSet.pair (ZFSet.pair
        (zfNat i) (zfNat m)) a := by
    obtain ⟨p, hp, a, -, rfl⟩ := ZFSet.mem_prod.mp
      (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)).2
    obtain ⟨i, m, rfl⟩ := hgrid hp
    exact ⟨i, m, a, rfl⟩
  refine ⟨_, hG, (Finset.range c).sup ε, ⟨ZFSet.sep_subset, fun {p q y} hqp hp ↦ ?_,
    fun {p y a a'} ha ha' ↦ ?_, fun {p y a} hp ↦ ?_, fun p hp y hy ↦ ?_⟩, fun i hi w m a h1 ↦ ?_⟩
  · obtain ⟨i, m, a, rfl⟩ := hsub hp
    exact hmem.mpr ((hmem.mp hp).imp (fun h ↦ ⟨h.1, hDt.down hqp h.2⟩)
      fun h ↦ ⟨h.1, hqp.mem_left, h.2.2⟩)
  · obtain ⟨i, m, b, h1⟩ := hsub ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    rcases hmem.mp ha with ⟨h1, h2⟩ | ⟨h1, -, h2⟩ <;>
      rcases hmem.mp ha' with ⟨h3, h4⟩ | ⟨h3, -, h4⟩
    · exact hDt.unique h2 h4
    · omega
    · omega
    · exact h2.trans h4.symm
  · obtain ⟨i, m, b, h1⟩ := hsub hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    rcases hmem.mp hp with ⟨hic, h2⟩ | ⟨-, -, rfl⟩
    · have h3 := (hDt.mem h2).2.2
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp (natSet_subset _ h3)
      exact mem_wide.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m, h3, mem_rate.mpr
        ((mem_rate.mp (hε i _ _ (hDt.small h2))).mono (Finset.le_sup (Finset.mem_range.mpr hic)))⟩
    · exact mem_wide.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m, hoC, mem_rate.mpr isTest_nil⟩
  · obtain ⟨i, m, rfl⟩ := hgrid hy
    rcases Nat.lt_or_ge i c with hi | hi
    · obtain ⟨q, a, hq, h1⟩ := hDt.dense p hp _ hy
      exact ⟨q, a, hq, hmem.mpr (.inl ⟨hi, h1⟩)⟩
    · exact ⟨p, o, .refl hp, hmem.mpr (.inr ⟨hi, hp, rfl⟩)⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hDt.mem h1).2.1).2
    exact hmem.mpr (.inl ⟨hi, h1⟩)

end Table

variable {M : Set ZFSet.{u}} [TransitiveModel M] {W : CTM.{u}} {D : Params M}
  {T Y H θ N 𝒟 𝒲 r g : ZFSet.{u}} {l : ℕ → ℕ} {x : ℕ → Bool} {c : ℕ} {n : ℕ → ℕ}

/-- **The one-step property for valid parameters.** -/
theorem Setting.exists_kept (h : Setting D W.carrier T Y H θ N l)
    (hpow : powersetIn W.carrier (D.poset h.sub h.T_mem h.Y_mem).P ∈ heredCardLtIn W.carrier θ)
    (hP : Has N (D.poset h.sub h.T_mem h.Y_mem)) (hT : (pointSystem.{u} x).Mem N)
    (hx : {i | x i = true} ∈ reals W.carrier) (hR : rates.{u} l ∈ N)
    (hg : GoodR (pointSystem x) (rates l) N) (hD : 𝒟 ∈ N)
    (hDt : Table (D.poset h.sub h.T_mem h.Y_mem) natPairs codeSet 𝒲 𝒟) (hW : Rated (rates.{u} l) 𝒲)
    (hr : r ∈ N) (hi : InterpretsR (pointSystem x) (rates l) (D.poset h.sub h.T_mem h.Y_mem) 𝒟 c r
      g) (hf : ∀ e < c, (pointSystem.{u} x).Free g e (n e)) :
    ∃ q, (D.poset h.sub h.T_mem h.Y_mem).Le q (apply r (zfNat 0)) ∧
      IsNGenericIn W.carrier (D.poset h.sub h.T_mem h.Y_mem) N q ∧
        KeepsAtR W (pointSystem x) (rates l) (D.poset h.sub h.T_mem h.Y_mem) N 𝒟 c n q := by
  have hxV : Ar (reals W.carrier) fun n ↦ x n = true := by
    unfold Ar
    simpa using hx
  have hrf := isFunction_of_isFunc hi.func
  have hri (L : ℕ) : ZFSet.pair (zfNat L) (apply r (zfNat L)) ∈ r :=
    pair_apply_mem hrf ((dom_eq_of_isFunc hi.func).symm ▸ zfNat_mem_omega L)
  have hrP (L : ℕ) : apply r (zfNat L) ∈ D.conds W.carrier T Y :=
    apply_mem_codomain hi.func (zfNat_mem_omega L)
  obtain ⟨G₀, hG₀, e₀, hG₀t, hG₀D⟩ := exists_rows h.model h.env.code hP hD hDt hW c
  obtain ⟨m₀, hm₀⟩ := eventually_atTop.mp eventually_fit
  obtain ⟨S, F, b, G, L, lv, cc, R, hRS, hLA, hL, hS0, hF0⟩ := h.exists_run
    ((goodR_iff_covers h.model (MeasuredModel.ar_isTest_of h.model.arithClosed h.ar)).mp hg) hxV hr
    (fun L ↦ ⟨_, hrP L, hri L⟩) (fun L p p' ↦ hrf.2 _ _ _) hG₀ hG₀t (max (max m₀ 1) c)
  have hs := R.stages (by omega) fun i hi ↦ hm₀ i (by omega)
  obtain ⟨q, hq, hqP⟩ := R.exists_limit hs hRS hLA hxV
  have hB := thins_bigIn h.thins T
  have hqc := ((mem_conds_of_valid h.sub h.valid).mp hq).2
  have hqS (m : ℕ) : q ⊆ S m := fun t ht ↦ by
    obtain ⟨t, rfl⟩ := exists_node (hqc.tree.seq ht)
    exact hs.mem_of_pruned hB ((hqP t).mp ht) m
  have hqr : (D.poset h.sub h.T_mem h.Y_mem).Le q (apply r (zfNat (L 0))) :=
    (poset_le h.sub h.T_mem h.Y_mem).mpr ⟨hq, hrP _, fun t ht ↦ hS0 _ (hri _) (hqS 0 ht)⟩
  have hgen := R.generic hP hq hqS
  have hav {w : ZFSet.{u}} (hw : (D.poset h.sub h.T_mem h.Y_mem).Le w q) :
      w ∈ D.conds W.carrier T Y ∧ w ⊆ q :=
    ⟨hw.mem_left, ((poset_le h.sub h.T_mem h.Y_mem).mp hw).2.2⟩
  refine ⟨q, hqr.trans (hi.below _), hgen, fun 𝒢 h𝒢 hq𝒢 ↦
    ⟨goodR_of_goodAt h.model.model hpow hP hT (isIn_pointSystem hx) hR hg.trace hgen
      ⟨fun ρ hρ G' hG' hGt u hu ↦ ?_, fun t _ ht u hu j ↦ ?_⟩ h𝒢 hq𝒢, fun e he m hm p hp a ha ↦ ?_⟩⟩
  · obtain ⟨e, rfl⟩ := mem_rates.mp hρ
    obtain ⟨k, rfl⟩ := R.tables G' hG' e hGt
    refine ⟨u, .refl hu.mem_left, L (k + 1), fun i hi m hm w hw a ha ↦ ?_⟩
    obtain ⟨hw1, hw2⟩ := hav (hw.trans hu)
    exact R.avoids hs (fun u ↦ (hqP u).mp) (((R.good k).mem _).mpr (.inr rfl)) (hi.trans hm)
      ((hs.strictMono.monotone (Nat.zero_le _)).trans (hi.trans hm)) hm hw1 hw2 ha
  · obtain ⟨_, _, -, h1⟩ := ht.dense u hu.mem_left _ (zfNat_mem_omega j)
    exact (ZFSet.notMem_empty _ (ht.small h1)).elim
  · obtain ⟨w, -, hwp, hwq⟩ := h𝒢.directed hp hq𝒢
    have hwa := hDt.down hwp ha
    rcases Nat.lt_or_ge m (L 0) with hmL | hmL
    · rw [hDt.unique hwa (hDt.down (hwq.trans hqr) (hi.decides _ e he m hmL))]
      exact hf e he m hm
    · obtain ⟨hw1, hw2⟩ := hav hwq
      exact R.avoids hs (fun u ↦ (hqP u).mp) ((hF0 _).mpr rfl) hmL hmL (by omega) hw1 hw2
        (hG₀D e he _ _ _ hwa)

end TopologyByExample.Forcing.PointKept
