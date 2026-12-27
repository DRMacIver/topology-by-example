/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.PartitionTight.Labels
public import TopologyByExample.Forcing.Principles.NullCovering
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Interval.Set.Nat
import TopologyByExample.Forcing.Cichon.FourModels
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Random.AvoidanceDense
import TopologyByExample.Forcing.Random.AvoidanceMeasure
import TopologyByExample.Forcing.Random.Complement
import TopologyByExample.Forcing.Random.ExhaustionSequence
import TopologyByExample.Forcing.Random.NullAvoidance
import TopologyByExample.Forcing.Random.Predense
import TopologyByExample.Forcing.Random.Sierpinski
import TopologyByExample.Forcing.Random.Uniformity
import TopologyByExample.Forcing.RandomGuess.System

/-!
# Sparse families and codes for null sets

A null set of the Cantor space is given by a sparse family of finite sets, or by a sequence of trees
whose bodies have measure close to one. For each sparse family in a transitive model, the model
contains a sequence of trees such that all sets hit by the family belong to the null set given by
the sequence. So a random real over the model is not hit by any sparse family of the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample

open MeasureTheory Set Filter Topology
open scoped ENNReal
open TopologyByExample.Forcing (zfNat_zero_ne_zfNat_one)
open TopologyByExample.Forcing (isOrdinal_omega)

namespace NullCodes

open DyadicSteps hiding extend

/-- The measure of the set of all points which meet a sparse family late is small. -/
private theorem exists_tail {F : Set (ℕ × Set ℕ)} (hF : Sparse F) (k : ℕ) :
    ∃ m, ∀ n, (k + 1) * {a : Fin n → Bool | ∃ j, m < j ∧ j ≤ n ∧
      (j, supp (DyadicSteps.extend a) ∩ Iio j) ∈ F}.ncard ≤ 2 ^ n := by
  have h := ENNReal.tendsto_sum_nat_add (fun n ↦ coins (level F n))
    (((sparse_iff F).mp hF).trans_lt ENNReal.one_lt_top).ne
  have hk : (0 : ℝ≥0∞) < ((k + 1 : ℕ) : ℝ≥0∞)⁻¹ := by simp
  obtain ⟨m, hm⟩ := (h.eventually_lt_const hk).exists
  refine ⟨m, fun n ↦ ?_⟩
  set S := {a : Fin n → Bool | ∃ j, m < j ∧ j ≤ n ∧
    (j, supp (DyadicSteps.extend a) ∩ Iio j) ∈ F} with hS
  have h1 : coins (initial n ⁻¹' S) ≤ ((k + 1 : ℕ) : ℝ≥0∞)⁻¹ := by
    refine ((measure_mono fun x hx ↦ ?_).trans
      (measure_iUnion_le fun i ↦ level F (i + m))).trans hm.le
    obtain ⟨j, hmj, hjn, hj⟩ := hx
    refine mem_iUnion.mpr ⟨j - m, ?_⟩
    rw [Nat.sub_add_cancel hmj.le, level_eq F hjn]
    exact hj
  rw [coins_initial, ← (toFinite S).cast_ncard_eq, ← ENNReal.div_eq_inv_mul.trans (mul_comm _ _),
    ENNReal.div_le_iff (by simp) (by simp), ← ENNReal.div_eq_inv_mul,
    ENNReal.le_div_iff_mul_le (by simp) (by simp)] at h1
  rw [mul_comm]
  exact_mod_cast h1

end NullCodes

namespace Forcing

open TransitiveModel PartitionTight NullCodes

/-- The pairs of numbers and sets of numbers in a set. -/
@[expose] def realFamily (F : ZFSet.{u}) : Set (ℕ × Set ℕ) :=
  {p | ZFSet.pair (zfNat p.1) (natSet p.2) ∈ F}

/-- The set of all places where a binary sequence has the value one. -/
@[expose] def onesOf (r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ZFSet.pair n (zfNat 1) ∈ r) ZFSet.omega

theorem natSet_inter_zfNat (Y : Set ℕ) (n : ℕ) :
    natSet.{u} Y ∩ zfNat n = natSet (Y ∩ Iio n) := by
  ext z
  rw [ZFSet.mem_inter]
  constructor
  · rintro ⟨hz, hn⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
    exact zfNat_mem_natSet.mpr ⟨zfNat_mem_natSet.mp hz, zfNat_mem_iff.mp hn⟩
  · intro hz
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
    obtain ⟨h1, h2⟩ := zfNat_mem_natSet.mp hz
    exact ⟨zfNat_mem_natSet.mpr h1, zfNat_mem_iff.mpr h2⟩

/-- All sets of numbers below a given number belong to each transitive model. -/
theorem mem_of_subset_zfNat {M : Set ZFSet.{u}} [TransitiveModel M] {m : ℕ} {y : ZFSet.{u}}
    (hy : y ⊆ zfNat m) : y ∈ M := by
  induction m generalizing y with
  | zero =>
    convert empty_mem M
    exact ZFSet.ext fun z ↦ ⟨fun hz ↦ hy hz, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
  | succ m ih =>
    have hm : zfNat.{u} m ∈ M := trans omega_mem (zfNat_mem_omega m)
    have h := ih (y := y ∩ zfNat m) fun z hz ↦ (ZFSet.mem_inter.mp hz).2
    have hc {z : ZFSet.{u}} (hz : z ∈ y) : z = zfNat m ∨ z ∈ zfNat m :=
      ZFSet.mem_insert_iff.mp (hy hz)
    by_cases hmy : zfNat.{u} m ∈ y
    · convert insert_mem hm h
      ext z
      rw [ZFSet.mem_insert_iff, ZFSet.mem_inter]
      exact ⟨fun hz ↦ (hc hz).imp_right fun h ↦ ⟨hz, h⟩, fun h ↦ h.elim (· ▸ hmy) (·.1)⟩
    · convert h
      ext z
      rw [ZFSet.mem_inter]
      exact ⟨fun hz ↦ ⟨hz, (hc hz).resolve_left fun h ↦ hmy (h ▸ hz)⟩, (·.1)⟩

/-- A sparse family of a transitive model is sparse. -/
theorem IsSparseFamilyIn.sparse {M : Set ZFSet.{u}} [TransitiveModel M] {F : ZFSet.{u}}
    (h : IsSparseFamilyIn M F) : Sparse (realFamily F) := by
  intro m
  have hmM : zfNat.{u} m ∈ M := trans omega_mem (zfNat_mem_omega m)
  obtain ⟨E, -, hE, g, -, hg, hgi⟩ := h.2 _ (zfNat_mem_omega m)
  have hsub {y : Set ℕ} (hy : y ⊆ Iio m) : natSet.{u} y ⊆ zfNat m := fun z hz ↦ by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
    exact zfNat_mem_iff.mpr (hy (zfNat_mem_natSet.mp hz))
  have hmE {p : ℕ × Set ℕ} (hp : p ∈ hits (realFamily F) m) :
      ZFSet.pair (zfNat p.1) (natSet p.2) ∈ E := by
    obtain ⟨h1, h2, h3⟩ := hp
    refine hE _ (zfNat_mem_iff.mpr h1) _ ((mem_powersetIn hmM).mpr ⟨?_, hsub h2⟩) ?_
    · exact mem_of_subset_zfNat (hsub h2)
    · rwa [natSet_inter_zfNat]
  have hv {p : ℕ × Set ℕ} (hp : p ∈ hits (realFamily F) m) :
      apply g (ZFSet.pair (zfNat p.1) (natSet p.2)) ⊆ zfNat m :=
    ((mem_powersetIn hmM).mp (apply_mem_codomain hg (hmE hp))).2
  have hpow : (𝒫 (Iio m)).encard = 2 ^ m := by
    rw [← (show (𝒫 (Iio m)).Finite from (finite_Iio m).finite_subsets).cast_ncard_eq]
    rw [ncard_powerset _ (finite_Iio m)]
    simp
  rw [← hpow]
  refine encard_le_encard_of_injOn (f := fun p ↦
    {i | zfNat.{u} i ∈ apply g (ZFSet.pair (zfNat p.1) (natSet p.2))}) (fun p hp i hi ↦ ?_)
    fun p hp q hq hpq ↦ ?_
  · exact zfNat_mem_iff.mp (hv hp hi)
  · have h1 : apply g (ZFSet.pair (zfNat p.1) (natSet p.2)) =
        apply g (ZFSet.pair (zfNat q.1) (natSet q.2)) := by
      ext z
      constructor <;> intro hz
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hv hp hz))
        exact (Set.ext_iff.mp hpq i).mp hz
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hv hq hz))
        exact (Set.ext_iff.mp hpq i).mpr hz
    have hgr {x : ZFSet.{u}} (hx : x ∈ E) : ZFSet.pair x (apply g x) ∈ g :=
      pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ hx)
    have h2 := hgi _ (hmE hp) _ (hmE hq) _ (apply_mem_codomain hg (hmE hp)) (hgr (hmE hp))
      (h1 ▸ hgr (hmE hq))
    obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp h2
    exact Prod.ext (zfNat_injective h3) (RandomGuess.natSet_injective h4)

/-- The sequence meets the family after the place `m`. -/
private def MeetsLate (P F m s : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, m ∈ n ∧ n ⊆ dom s ∧ ∃ y ∈ P, ZFSet.pair n y ∈ F ∧ y ⊆ n ∧
    ∀ i ∈ n, (i ∈ y ↔ ZFSet.pair i (zfNat 1) ∈ s)

private theorem MeetsLate.mono {P F m s t : ZFSet.{u}} (h : MeetsLate P F m s) (hst : s ⊆ t)
    (ht : IsFunction t) : MeetsLate P F m t := by
  obtain ⟨n, hn, hm, hs, y, hy, hyF, hyn, h⟩ := h
  refine ⟨n, hn, hm, fun i hi ↦ ?_, y, hy, hyF, hyn, fun i hi ↦ (h i hi).trans
    ⟨(hst ·), fun hit ↦ ?_⟩⟩
  · obtain ⟨b, hb⟩ := mem_dom.mp (hs hi)
    exact mem_dom.mpr ⟨b, hst hb⟩
  · obtain ⟨b, hb⟩ := mem_dom.mp (hs hi)
    exact ht.2 _ _ _ (hst hb) hit ▸ hb

private def lateTree (P F m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ¬ MeetsLate P F m s) rndBinSeqs

private theorem lateTree_isTree {P F m : ZFSet.{u}} : rndIsTree (lateTree P F m) := by
  refine ⟨ZFSet.sep_subset, fun s hs j hj hjs ↦ ?_⟩
  obtain ⟨hsB, h⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hsB
  rw [dom_eq_of_isFunc hsf] at hjs
  refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨j, hj, ?_⟩, fun h' ↦
    h (h'.mono (fun _ hz ↦ (mem_restrict.mp hz).1) (isFunction_of_isFunc hsf))⟩
  refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨hz, i, hi, b, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hsf.1 hz)).2⟩
  · obtain ⟨b, hb, h⟩ := hsf.2 i (hjs hi)
    exact ⟨b, mem_restrict.mpr ⟨hb, i, hi, b, rfl⟩, fun b' hb' ↦ h b' (mem_restrict.mp hb').1⟩

private theorem mem_lateTree {M : Set ZFSet.{u}} [TransitiveModel M] {F : ZFSet.{u}} {m n : ℕ}
    {v : Fin n → Bool} (h : ¬ ∃ j, m < j ∧ j ≤ n ∧
      (j, supp (DyadicSteps.extend v) ∩ Iio j) ∈ realFamily F) :
    rndOfFinBool.{u} v ∈ lateTree (powersetIn M ZFSet.omega) F (zfNat m) := by
  refine ZFSet.mem_sep.mpr ⟨ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v), ?_⟩
  rintro ⟨j, hj, hmj, hjs, y, hy, hyF, hyj, hyv⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  rw [dom_eq_of_isFunc (rndOfFinBool_isFunc v)] at hjs
  have hjn := zfNat_subset_iff.mp hjs
  obtain ⟨Y, rfl⟩ := exists_natSet ((mem_powersetIn omega_mem).mp hy).2
  refine h ⟨j, zfNat_mem_iff.mp hmj, hjn, ?_⟩
  have hY : supp (DyadicSteps.extend v) ∩ Iio j = Y := by
    ext i
    have h01 : zfNat.{u} 1 ≠ ∅ := fun h ↦ zfNat_zero_ne_zfNat_one h.symm
    have hv (hi : i < j) : ZFSet.pair (zfNat i) (zfNat.{u} 1) ∈ rndOfFinBool v ↔
        DyadicSteps.extend v i = true := by
      rw [pair_mem_rndOfFinBool_iff]
      constructor
      · rintro ⟨a, ha, hb⟩
        obtain rfl := zfNat_injective ha
        by_contra hf
        have : v a = false := by simpa [DyadicSteps.extend] using hf
        rw [this] at hb
        exact h01 hb
      · intro h
        refine ⟨⟨i, hi.trans_le hjn⟩, rfl, ?_⟩
        have : v ⟨i, hi.trans_le hjn⟩ = true := by
          simpa [DyadicSteps.extend, hi.trans_le hjn] using h
        rw [ite_eq_left this]
    constructor
    · rintro ⟨h1, hi⟩
      exact zfNat_mem_natSet.mp ((hyv _ (zfNat_mem_iff.mpr hi)).mpr ((hv hi).mpr h1))
    · intro hi
      have hij := zfNat_mem_iff.mp (hyj (zfNat_mem_natSet.mpr hi))
      exact ⟨(hv hij).mp ((hyv _ (zfNat_mem_iff.mpr hij)).mp (zfNat_mem_natSet.mpr hi)), hij⟩
  change ZFSet.pair (zfNat j) (natSet _) ∈ F
  rwa [hY]

private theorem exists_dense {M : Set ZFSet.{u}} [TransitiveModel M] {F : ZFSet.{u}}
    (hF : Sparse (realFamily F)) (k : ℕ) : ∃ m : ℕ, ∀ n, k * 2 ^ n ≤ (k + 1) *
      (rndLevelSet (lateTree (powersetIn M ZFSet.omega) F (zfNat m)) n).card := by
  classical
  obtain ⟨m, hm⟩ := exists_tail hF k
  refine ⟨m, fun n ↦ ?_⟩
  have h := hm n
  set S := {a : Fin n → Bool | ∃ j, m < j ∧ j ≤ n ∧
    (j, supp (DyadicSteps.extend a) ∩ Iio j) ∈ realFamily F} with hS
  set L := rndLevelSet (lateTree (powersetIn M ZFSet.omega) F (zfNat m)) n with hL
  have h1 : (Finset.univ : Finset (Fin n → Bool)) ⊆ S.toFinset ∪ L := fun a _ ↦ by
    by_cases ha : a ∈ S
    · exact Finset.mem_union_left _ (mem_toFinset.mpr ha)
    · exact Finset.mem_union_right _ (mem_rndLevelSet.mpr (mem_lateTree ha))
  have h2 := (Finset.card_le_card h1).trans (Finset.card_union_le _ _)
  rw [← ncard_eq_toFinset_card', Finset.card_univ, Fintype.card_fun, Fintype.card_bool,
    Fintype.card_fin] at h2
  nlinarith

/-- Two descriptions of the set of all sequences of length `n` in a tree. -/
theorem cantorLevelSet_eq_rndLevelSet (T : ZFSet.{u}) (n : ℕ) :
    cantorLevelSet T n = rndLevelSet T n := by
  ext f
  simp only [cantorLevelSet, rndLevelSet, Finset.mem_filter, Finset.mem_univ, true_and]
  have h : rndOfFinBool.{u} f = ZFSet.sep (fun pr ↦ ∃ j : Fin n,
      pr = ZFSet.pair (zfNat.{u} j.val) (if f j then zfNat.{u} 1 else ∅))
      (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := by
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · intro hz
      obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc f).1 hz)
      obtain ⟨j, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff f _ _).mp hz
      exact ⟨(rndOfFinBool_isFunc f).1 hz, j, rfl⟩
    · rintro ⟨-, j, rfl⟩
      exact (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨j, rfl, rfl⟩
  rw [h]

/-- Pruning a dense tree gives a pruned dense tree. -/
private theorem prune_dense {T : ZFSet.{u}} (hT : rndIsTree T) {k : ℕ}
    (h : ∀ n, (k + 1) * 2 ^ n ≤ (k + 2) * (rndLevelSet T n).card) :
    rndIsPrunedTree (rndPrune T) ∧
      ∀ n, k * 2 ^ n ≤ (k + 1) * (cantorLevelSet (rndPrune T) n).card := by
  have h1 : ((k : ℝ) + 1) / (k + 2) ≤ rndMeas T := le_rndMeas_iff.mpr fun n ↦ by
    rw [rndDensity, div_le_div_iff₀ (by positivity) (by positivity), mul_comm ((_ : ℕ) : ℝ)]
    exact_mod_cast h n
  refine ⟨rndPrune_isPrunedTree_of_pos hT (lt_of_lt_of_le (by positivity) h1), fun n ↦ ?_⟩
  have h2 := ((rndMeas_rndPrune hT).symm ▸ h1).trans (rndMeas_le_density _ n)
  rw [rndDensity, div_le_div_iff₀ (by positivity) (by positivity), mul_comm ((_ : ℕ) : ℝ)] at h2
  have h3 : (k + 1) * 2 ^ n ≤ (k + 2) * (rndLevelSet (rndPrune T) n).card := by
    exact_mod_cast h2
  rw [cantorLevelSet_eq_rndLevelSet]
  have h4 : (rndLevelSet (rndPrune T) n).card ≤ 2 ^ n := by
    simpa using Finset.card_le_univ (rndLevelSet (rndPrune T) n)
  nlinarith

/-- **Sparse families give null codes.** For each sparse family in a transitive model there is a
code in the model such that every binary sequence whose set of ones is hit by the family belongs to
the null set given by the code. -/
theorem exists_nullCode_of_sparse {M : Set ZFSet.{u}} [TransitiveModel M] {F : ZFSet.{u}}
    (hF : F ∈ M) (hs : Sparse (realFamily F)) :
    ∃ c ∈ M, IsNullCodeIn M c ∧ ∀ r, ZFSet.IsFunc ZFSet.omega (zfNat 2) r →
      IsHitBy F (onesOf r) → InNullCode r c := by
  have hω := omega_mem (M := M)
  have hB := rndBinSeqs_mem (M := M)
  have hP := powersetIn_mem hω
  have hQ := powersetIn_mem hB
  have hZ := prod_mem hω hB
  have hR := powersetIn_mem (prod_mem hZ hB)
  have h1M : zfNat.{u} 1 ∈ M := trans hω (zfNat_mem_omega 1)
  let P := powersetIn M ZFSet.omega.{u}
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable
    (P := fun k S ↦ ∃ T ∈ powersetIn M rndBinSeqs.{u}, (∀ s ∈ rndBinSeqs.{u}, (s ∈ S ↔
        s ∈ T ∧ ∀ N ∈ ZFSet.omega.{u}, ∃ t ∈ T, N ⊆ dom t ∧ s ⊆ t)) ∧
      (∃ m ∈ ZFSet.omega.{u}, ∀ s ∈ rndBinSeqs.{u}, (s ∈ T ↔ ¬ MeetsLate P F m s)) ∧
      ∀ n ∈ ZFSet.omega.{u}, rndComplInj M ZFSet.omega
        (insert (insert k k) (insert k k)) n T) hω hQ
    (by unfold MeetsLate rndComplInj; zfdef) fun k hk ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨m, hm⟩ := exists_dense (M := M) hs (k + 1)
      have hmM : zfNat.{u} m ∈ M := trans hω (zfNat_mem_omega m)
      have hT : lateTree P F (zfNat m) ∈ M :=
        sep_mem_of_definable (by unfold MeetsLate; zfdef) hB
      refine ⟨rndPrune (lateTree P F (zfNat m)), (mem_powersetIn hB).mpr
        ⟨rndPrune_mem hT, fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h)⟩, _,
        (mem_powersetIn hB).mpr ⟨hT, ZFSet.sep_subset⟩, fun s _ ↦ ZFSet.mem_sep,
        ⟨_, zfNat_mem_omega m, fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩, fun n hn ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact (rndComplInj_null_iff (k := k + 1) hω
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 2))) hT).mpr (hm n)
  -- The values are pruned trees of large measure which avoid the family late.
  have key (k : ℕ) : ∃ m : ℕ, ∃ T, T = lateTree P F (zfNat m) ∧ apply c (zfNat k) = rndPrune T ∧
      ∀ n, (k + 1) * 2 ^ n ≤ (k + 2) * (rndLevelSet T n).card := by
    have hk := zfNat_mem_omega.{u} k
    obtain ⟨T, hT, h1, ⟨m, hm, h2⟩, h3⟩ := hcs _ hk
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨hTM, hTB⟩ := (mem_powersetIn hB).mp hT
    have hSB := ((mem_powersetIn hB).mp (apply_mem_codomain hcf hk)).2
    refine ⟨m, T, ?_, ?_, fun n ↦ ?_⟩
    · ext s
      exact ⟨fun hs ↦ ZFSet.mem_sep.mpr ⟨hTB hs, (h2 s (hTB hs)).mp hs⟩, fun hs ↦
        let ⟨hs, h⟩ := ZFSet.mem_sep.mp hs; (h2 s hs).mpr h⟩
    · ext s
      exact ⟨fun hs ↦ ZFSet.mem_sep.mpr ((h1 s (hSB hs)).mp hs), fun hs ↦
        let h := ZFSet.mem_sep.mp hs; (h1 s (hTB h.1)).mpr h⟩
    · exact (rndComplInj_null_iff (k := k + 1) hω
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 2))) hTM).mp
        (h3 _ (zfNat_mem_omega n))
  refine ⟨c, hc, ⟨(mem_funsIn hω hQ).mpr ⟨hc, hcf⟩, fun k ↦ ?_⟩, fun r hr hrF k hk ↦ ?_⟩
  · obtain ⟨m, T, rfl, h1, h2⟩ := key k
    rw [h1]
    exact prune_dense lateTree_isTree h2
  · obtain ⟨m, T, rfl, h1, -⟩ := key k
    obtain ⟨n, hn, hmn, hnF⟩ := hrF _ (zfNat_mem_omega m)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have h2 := (inTreeBody_iff_restrict hr).mp hk n
    rw [h1] at h2
    refine (ZFSet.mem_sep.mp (ZFSet.sep_subset h2)).2 ⟨_, hn, hmn, fun i hi ↦ ?_, _,
      (mem_powersetIn hω).mpr ⟨?_, fun i hi ↦ ZFSet.sep_subset (ZFSet.mem_inter.mp hi).1⟩, hnF,
      fun i hi ↦ (ZFSet.mem_inter.mp hi).2, fun i hi ↦ ?_⟩
    · obtain ⟨b, hb, -⟩ := hr.2 i (isOrdinal_omega.isTransitive _ hn hi)
      exact mem_dom.mpr ⟨b, mem_restrict.mpr ⟨hb, i, hi, b, rfl⟩⟩
    · exact mem_of_subset_zfNat fun i hi ↦ (ZFSet.mem_inter.mp hi).2
    · refine (ZFSet.mem_inter.trans (and_iff_left hi)).trans (ZFSet.mem_sep.trans
        ((and_iff_right (isOrdinal_omega.isTransitive _ hn hi)).trans ?_))
      exact ⟨fun h ↦ mem_restrict.mpr ⟨h, i, hi, _, rfl⟩, fun h ↦ (mem_restrict.mp h).1⟩

end Forcing

end TopologyByExample
