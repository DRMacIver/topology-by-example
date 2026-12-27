/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.QChoice
public import TopologyByExample.Forcing.CreatureQSet.Primitive
public import TopologyByExample.Forcing.CreatureQSet.Slaloms
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Order.Ring.Nat

/-!
# Fixed points of the chosen pieces

A piece may force a particular answer at some points. For each index set,
record all points used by the family at which a chosen piece does this.
There are few enough of them for a single slalom to catch them eventually
for every configuration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel


open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S X B Y a δ z q i j l d e O : ZFSet.{u}} {D : Params M}
  {R T U : ZFSet.{u} → Prop}

variable {w H p α ξ : ZFSet.{u}}

/-- The value of a function at a level where the piece forces a particular bit. -/
def Locked (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M) (w p : ZFSet.{u}) : Prop :=
  w ∈ pool V ∧ p ∈ ZFSet.omega ∧ ∃ j ∈ ZFSet.omega, ∃ O ∈ b3FinSubsetsIn V ZFSet.omega,
    w = ZFSet.pair j O ∧ ∃ α ∈ aleph1In M, ZFSet.pair α (ZFSet.pair j p) ∈ D.x ∧
      ∀ d ∈ O, ∀ d' ∈ O, ZFSet.pair (ZFSet.pair α j) d ∈ D.E ↔
        ZFSet.pair (ZFSet.pair α j) d' ∈ D.E

/-- The relation of fixed points with their pieces is a test. -/
theorem locked_test (hmv : M ⊆ V) (h : Algebra S B) (hs : Stored V S B) (D : Params M) :
    Binary S B (Locked V D) := by
  have hω := omega_mem (M := V)
  have ho := b3FinSubsetsIn_mem hω
  have h1 := hmv (aleph1In_mem (M := M))
  have hx := hmv D.family.mem
  have he := hmv D.E_mem
  unfold Locked
  exact count_test h hs pool_mem hω pool_countable isCountableIn_omega
    (pool_sub V h.toDomain) h.nat (by zfdef)

/-- Every recorded point is fixed by the labels. -/
theorem Locked.fixed {n k : ℕ} (hp : Locked V D (ZFSet.pair (zfNat n) O) p)
    (hg : D.BigAt n k (nums O)) :
    ∃ x ∈ CreatureQSet.fixed (Num.P n) (D.r n) (nums O), zfNat x = p := by
  obtain ⟨-, -, j, -, O', -, he, α, hα, hx, hf⟩ := hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨D.pt α n, (fixes_iff (D.sys.lt hg) hα).mp (fun _ hd _ hd' ↦ hf _ hd _ hd'),
    ((pair_mem_x hα).mp hx).symm⟩

/-- All recorded points at this level from all chosen pieces for the given index set. -/
def obstacles (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (Y e H a z j p : ZFSet.{u}) : Prop :=
  ∃ q ∈ ZFSet.omega, ∃ O ∈ b3FinSubsetsIn V ZFSet.omega,
    Chosen V D Y e H a z q (ZFSet.pair j O) ∧ Locked V D (ZFSet.pair j O) p

/-- The obstacles are a measurable table over the alphabet of points. -/
theorem obstacle_table (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (D : Params M) (hy : Y ∈ V) (he : e ∈ V) (hi : IsInjection (pool V) ZFSet.omega e)
    (hH : H ∈ B) (ha : a ∈ V) :
    ∃ A, Alphabet M ZFSet.omega A ∧ Table S B A (obstacles V D Y e H a) := by
  obtain ⟨A, hb, hb'⟩ := box (bound_P (M := M))
  have h := F.alg
  have hω := F.naturals
  have ho := hs.countable h (b3FinSubsetsIn_mem omega_mem)
    (fin_countable omega_mem isCountableIn_omega) (fin_sub V h.toDomain)
  refine ⟨A, hb, ?_, ?_⟩
  · unfold obstacles
    trace_def h [chosen_test hmv F hs D hy he hi hH ha, locked_test hmv h hs D]
  · rintro z _ j hj p _ ⟨q, hq, O, -, hw, hp⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    obtain ⟨x, hx, rfl⟩ := hp.fixed (piece_iff.mp hw.piece.2.2).2.2.1
    exact (hb' j _).mpr (zfNat_mem_iff.mpr (mem_fixed.mp hx).1)

/-- One piece contributes at most the prescribed number of fixed points. -/
theorem one_bound (hi : IsInjection (pool V) ZFSet.omega e) (D : Params M)
    (Y H a z q : ZFSet.{u}) (n : ℕ) :
    {p | ∃ O ∈ b3FinSubsetsIn V ZFSet.omega,
      Chosen V D Y e H a z q (ZFSet.pair (zfNat n) O) ∧
        Locked V D (ZFSet.pair (zfNat n) O) p}.encard ≤ D.sys.fix n := by
  by_cases ht : ∃ O, Chosen V D Y e H a z q (ZFSet.pair (zfNat n) O)
  · obtain ⟨O, hw⟩ := ht
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw.1.1
    have hg := (piece_iff.mp hw.piece.2.2).2.2.1
    refine (Set.encard_le_encard (t := zfNat.{u} ''
      (↑(fixed (Num.P n) (D.r n) (nums O)) : Set ℕ)) ?_).trans
        ((Set.encard_image_le _ _).trans ?_)
    · rintro p ⟨O', -, hw', hp⟩
      obtain rfl := (ZFSet.pair_inj.mp (hw.unique hw' hi)).2
      exact hp.fixed hg
    rw [Set.encard_coe_eq_coe_finsetCard]
    exact Nat.cast_le.mpr hg.card_fixed
  · refine (Set.encard_le_encard (t := (∅ : Set ZFSet.{u})) ?_).trans (by simp)
    exact fun _ ⟨O, _, hw, _⟩ ↦ (ht ⟨O, hw⟩).elim

/-- Only the first `n + 1` cutoffs can contribute at level `n`. -/
theorem obstacles_small (hi : IsInjection (pool V) ZFSet.omega e) (D : Params M)
    (S Y H a z : ZFSet.{u}) {r : ℕ → ℕ} (hr : Budget M r) :
    ∀ᶠ n in atTop, (entries S (obstacles V D Y e H a) z n).encard ≤ r n := by
  filter_upwards [D.W_le hr.wide] with n hn
  have hq : {q | q ∈ zfNat.{u} (n+1)}.encard ≤ ((n+1 : ℕ) : ℕ∞) := (size_zfNat (n+1)).le
  have hs := collect_bound hq (fun q _ ↦ one_bound hi D Y H a z q n)
  refine (Set.encard_le_encard ?_).trans (hs.trans (Nat.cast_le.mpr
    ((Nat.mul_le_mul_left _ ?_).trans hn)))
  · rintro p ⟨-, q, hq, O, ho, hw, hp⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hq
    have hk := (piece_iff.mp hw.piece.2.2).1
    exact ⟨_, zfNat_mem_iff.mpr (Nat.lt_succ_of_le hk), O, ho, hw, hp⟩
  · exact (Nat.le_mul_of_pos_left _ (Finset.prod_pos fun i _ ↦ D.N_pos i)).trans
      (Nat.le_mul_of_pos_right _ (Nat.succ_pos n))

/-- The width of the slaloms avoided by the family is an admissible budget. -/
theorem budget_s' : Budget M Num.s' :=
  ⟨exists_width_of_primrec Num.primrec_s', grows_s', fun n ↦ by have := Num.lt_s' n; omega,
    wide_s'⟩

/-- Every sufficiently late chosen piece can accommodate any one index beyond `ξ`. -/
def Safe (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (S Y e H a ξ : ZFSet.{u}) : Prop :=
  ∀ α ∈ aleph1In M, ξ ⊆ α → ∀ z ∈ S, ∃ k ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    k ⊆ j → ∀ q ∈ ZFSet.omega, ∀ O ∈ b3FinSubsetsIn V ZFSet.omega,
      Chosen V D Y e H a z q (ZFSet.pair j O) →
        ∃ d ∈ O, ZFSet.pair (ZFSet.pair α j) d ∈ D.E ↔ α ∈ Y

/-- For each set of prescribed indices a single bound works for all configurations. -/
theorem safe_bound (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hv : D.Valid V) (hy : Y ∈ V) (he : e ∈ V)
    (hi : IsInjection (pool V) ZFSet.omega e) (hH : H ∈ B) (ha : a ∈ V) :
    ∃ ξ ∈ aleph1In M, Safe V D S Y e H a ξ := by
  obtain ⟨A, hb, ht⟩ := obstacle_table hmv F hs D hy he hi hH ha
  obtain ⟨L, hL, hc⟩ := hl.many F.alg hmv hb ht budget_s' (fun r hr z _ ↦
    obstacles_small hi D S Y H a z hr)
  have hm := hv.avoiding L hL
  rw [hv.aleph1] at hm
  obtain ⟨ξ, hξ, hm⟩ := hm
  refine ⟨ξ, hξ, fun α hα hξα z hz ↦ ?_⟩
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp ((hc z hz).and (hm α hα hξα))
  refine ⟨_, zfNat_mem_omega k, fun j hj hkj q hq O ho hw ↦ ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨hs, hm⟩ := hk j (zfNat_subset_iff.mp hkj)
  have hx := (pair_mem_x (D := D) (j := j) hα).mpr rfl
  have hf : ¬ D.Fixes α j (nums O) := by
    intro hf
    refine hm _ hx (hs ⟨F.alg.nat (zfNat_mem_omega _), q, hq, O, ho, hw,
      hw.1.2.1, zfNat_mem_omega _, _, hj, O, ho, rfl, α, hα, hx, ?_⟩)
    intro d hd d' hd'
    have hO := ((fin_iff omega_mem).mp ho).2
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hO hd)
    obtain ⟨d', rfl⟩ := mem_omega_iff.mp (hO hd')
    exact hf _ hd _ hd'
  obtain ⟨d, hd, hr⟩ := exists_right_of_not_fixes (Y := Y) hf
  exact ⟨_, hd, hr⟩

end Coding

end TopologyByExample.Forcing.Capture
