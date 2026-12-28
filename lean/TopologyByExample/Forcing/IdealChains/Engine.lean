/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Protection
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Countably many tasks and commitments in the order for ideals

Each stage adds one avoidable set of points to the union of the previous ones, if a
suitable set exists. It then solves the next task, adding no points of the union. A
countable family of tasks and a countable family of requests for sets to avoid are
both addressed arbitrarily late in the run.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {U B p W T A : ZFSet.{u}}

theorem definable_condLe : Definable2 V CondLe :=
  ((pureDelta0_condLe 0 1).toDefinable2 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl

theorem definable_avoids : Definable3 V Avoids :=
  ((pureDelta0_avoids 0 1 2).toDefinable3 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl

/-- A sequence of conditions in `A` meeting requests from `W` and making all the
available commitments from `T` without adding points of the initial mask. -/
theorem exists_sequence (hU : U ∈ V) (hA : A ∈ V) (hs : A ⊆ idealConds V)
    (hW : W ∈ V) (hWc : IsCountableIn V W) (hT : T ∈ V) (hTc : IsCountableIn V T)
    {H : ZFSet.{u} → ZFSet.{u} → Prop} (hH : Definable2 V H)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 V R)
    (hstep : ∀ d ∈ W, ∀ p ∈ A, ∀ B, Mask V U B →
      ∃ q ∈ A, CondLe q p ∧ Avoids q p B ∧ H d q)
    (hp : p ∈ A) (hB : Mask V U B) :
    ∃ L ∈ V, ∃ x S : ℕ → ZFSet.{u},
      (∀ p, p ∈ L ↔ ∃ n, p = ZFSet.pair (x n) (S n)) ∧
      (∀ n, ZFSet.pair (x n) (S n) ∈ A) ∧ p = ZFSet.pair (x 0) (S 0) ∧
      (∀ n, x n ⊆ x (n + 1)) ∧ (∀ n, S n ⊆ S (n + 1)) ∧
      (∀ n, ∀ z ∈ x n, z ∈ B → z ∈ x 0) ∧
      (∀ d ∈ W, ∃ n, H d (ZFSet.pair (x n) (S n))) ∧
      ∀ t ∈ T, ∀ a : ℕ, ∃ n ≥ a,
      (∃ B, Mask V U B ∧ R t (ZFSet.pair (x n) (S n)) B) →
      ∃ B, Mask V U B ∧ R t (ZFSet.pair (x n) (S n)) B ∧
        ∀ m, ∀ z ∈ x m, z ∈ B → z ∈ x n := by
  let M := ZFSet.sep (Mask V U) (powersetIn V U)
  have hM : M ∈ V := sep_mem_of_definable (definable_mask hU) (powersetIn_mem hU)
  have hm {D} : D ∈ M ↔ Mask V U D := by
    rw [ZFSet.mem_sep]
    exact ⟨And.right, fun h ↦ ⟨(mem_powersetIn hU).mpr ⟨h.mem, h.sub⟩, h⟩⟩
  let G (w a b : ZFSet.{u}) := ∃ p ∈ A, ∃ B ∈ M, a = ZFSet.pair p B ∧
    ∃ q ∈ A, ∃ C ∈ M, b = ZFSet.pair q C ∧ CondLe q p ∧ B ⊆ C ∧ Avoids q p C ∧
      (w ∈ W → H w q) ∧ (w ∈ T → (∃ D ∈ M, R w p D) → ∃ D ∈ M, R w p D ∧ D ⊆ C)
  have hG : Definable3 V G := by
    unfold G
    zfdef [hR, hH, definable_condLe (V := V), definable_avoids (V := V)]
  have hI := union_mem hW hT
  obtain ⟨f, hf, -, u, v, hran, hu, h0, hg, hv⟩ := TreePoset.exists_run (prod_mem hA hM)
    (ZFSet.pair_mem_prod.mpr ⟨hp, hm.mpr hB⟩) (insert_mem (empty_mem V) hI)
    (isCountableIn_insert (empty_mem V) hI (isCountableIn_union hW hT hWc hTc))
    (ZFSet.mem_insert _ _) hG fun w _ a ha ↦ by
      obtain ⟨p, hp, B, hb, rfl⟩ := ZFSet.mem_prod.mp ha
      obtain ⟨C, hc, hbc, hr⟩ : ∃ C ∈ M, B ⊆ C ∧
          (w ∈ T → (∃ D ∈ M, R w p D) → ∃ D ∈ M, R w p D ∧ D ⊆ C) := by
        by_cases he : ∃ D ∈ M, R w p D
        · obtain ⟨D, hd, h⟩ := he
          exact ⟨_, hm.mpr ((hm.mp hb).union (hm.mp hd)), fun _ h ↦ ZFSet.mem_union.mpr
            (.inl h), fun _ _ ↦ ⟨_, hd, h, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
        · exact ⟨B, hb, fun _ h ↦ h, fun _ h ↦ (he h).elim⟩
      obtain ⟨q, hq, hle, hav, hh⟩ : ∃ q ∈ A,
          CondLe q p ∧ Avoids q p C ∧ (w ∈ W → H w q) := by
        by_cases hw : w ∈ W
        · obtain ⟨q, hq, hle, hav, hh⟩ := hstep w hw p hp C (hm.mp hc)
          exact ⟨q, hq, hle, hav, fun _ ↦ hh⟩
        obtain ⟨x, S, rfl⟩ := exists_of_mem_idealConds (hs hp)
        exact ⟨_, hp, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩,
          avoids_pair.mpr fun _ h _ ↦ h, fun h ↦ (hw h).elim⟩
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hq, hc⟩, _, hp, _, hb, rfl, _, hq, _, hc,
        rfl, hle, hbc, hav, hh, hr⟩
  have hex n : ∃ x S b, u n = ZFSet.pair (ZFSet.pair x S) b ∧ ZFSet.pair x S ∈ A := by
    obtain ⟨q, hq, b, -, he⟩ := ZFSet.mem_prod.mp (hu n)
    obtain ⟨x, S, rfl⟩ := exists_of_mem_idealConds (hs hq)
    exact ⟨_, _, _, he, hq⟩
  choose x S b he hx using hex
  have hg' n : x n ⊆ x (n + 1) ∧ S n ⊆ S (n + 1) ∧ b n ⊆ b (n + 1) ∧
      (∀ z ∈ x (n + 1), z ∈ b (n + 1) → z ∈ x n) ∧
      (v n ∈ W → H (v n) (ZFSet.pair (x (n + 1)) (S (n + 1)))) ∧
      (v n ∈ T → (∃ D ∈ M, R (v n) (ZFSet.pair (x n) (S n)) D) →
        ∃ D ∈ M, R (v n) (ZFSet.pair (x n) (S n)) D ∧ D ⊆ b (n + 1)) := by
    obtain ⟨p, -, B, -, e, q, -, C, -, e', hle, hbc, hav, h⟩ := hg n
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((he n).symm.trans e)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((he (n + 1)).symm.trans e')
    exact ⟨(condLe_pair.mp hle).1, (condLe_pair.mp hle).2, hbc, avoids_pair.mp hav, h⟩
  have hb {i j : ℕ} (hij : i ≤ j) : b i ⊆ b j := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih => exact fun _ h ↦ (hg' j).2.2.1 (ih h)
  have ha (n m : ℕ) (z) (hz : z ∈ x m) (hzB : z ∈ b (n + 1)) : z ∈ x n := by
    rcases le_total m n with h | h
    · clear hzB
      induction n, h using Nat.le_induction with
      | base => exact hz
      | succ k _ ih => exact (hg' k).1 ih
    · induction m, h using Nat.le_induction with
      | base => exact hz
      | succ k h ih =>
        exact ih ((hg' k).2.2.2.1 _ hz (hb (Nat.succ_le_succ h) hzB))
  obtain ⟨he0, hb0⟩ := ZFSet.pair_inj.mp (h0.symm.trans (he 0))
  refine ⟨_, dom_mem (ran_mem hf), x, S, fun p ↦ ?_, hx, he0,
    fun n ↦ (hg' n).1, fun n ↦ (hg' n).2.1, fun n z hz hzB ↦
      ha 0 n z hz (hb (Nat.zero_le 1) (hb0 ▸ hzB)), fun d hd ↦ ?_, fun t ht a ↦ ?_⟩
  · rw [mem_dom]
    constructor
    · rintro ⟨D, hD⟩
      obtain ⟨n, hn⟩ := (hran _).mp hD
      exact ⟨n, (ZFSet.pair_inj.mp (hn.trans (he n))).1⟩
    · rintro ⟨n, rfl⟩
      exact ⟨_, (hran _).mpr ⟨n, (he n).symm⟩⟩
  · obtain ⟨n, -, rfl⟩ := hv d (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl hd))) 0
    exact ⟨n + 1, (hg' n).2.2.2.2.1 hd⟩
  · obtain ⟨n, hn, rfl⟩ := hv t (ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inr ht))) a
    refine ⟨n, hn.le, ?_⟩
    rintro ⟨D, hD, hr⟩
    obtain ⟨C, hc, hr, hs⟩ := (hg' n).2.2.2.2.2 ht ⟨D, hm.mpr hD, hr⟩
    exact ⟨C, hm.mp hc, hr, fun m z hz hzC ↦ ha n m z hz (hs hzC)⟩

end TopologyByExample.Forcing.RandomTrees.IdealChains
