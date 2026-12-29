/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Arithmetic.Submodel
public import TopologyByExample.Forcing.MeasuredTrees.Bounded
public import TopologyByExample.Forcing.RandomGuess.Splice
public import TopologyByExample.Forcing.RandomGuess.Submodel

/-!
# Catching a label at the random branch

A uniform graph in the elementary submodel assigns a condition and a small
relation to each node. Splice the relations along the chosen levels and
apply the submodel's catching property to the resulting single sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open SplittingTrees (str num str_num num_str primrec_str)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {θ N d D G : ZFSet.{u}} {S : Set Str} {y : ℕ → Bool}

private theorem ar_labels {B : ZFSet.{u}} (h : ArithModel W θ N)
    (hB : B ∈ N) (hd : D ∈ N) {g p b : ℕ → ℕ → ZFSet.{u}} (hgraph : G ∈ N)
    (eg : ∀ n j, ∀ z ∈ ZFSet.prod D B,
      ZFSet.pair (ZFSet.pair (zfNat n) (zfNat j)) z ∈ G ↔ z = g n j)
    (hp : ∀ n j, p n j ∈ D) (hb : ∀ n j, b n j ∈ B)
    (e : ∀ n j, g n j = ZFSet.pair (p n j) (b n j)) :
    Ar (reals N) fun w : ℕ × Str × ℕ ↦ w.2.2 ∈ nums (b w.1 (num w.2.1)) := by
  have hA := h.arithClosed
  have hne := h.nonempty
  have hX := h.model.prod_mem hd hB
  have hx : natPairs.{u} ∈ N := h.model.prod_mem h.omega h.omega
  have ha := ar_of_bdef h (R := fun n j i _ _ ↦ ∃ a ∈ natPairs, a = ZFSet.pair n j ∧
    ∃ z ∈ ZFSet.prod D B, ZFSet.pair a z ∈ G ∧
      ∃ p ∈ D, ∃ b ∈ B, z = ZFSet.pair p b ∧ i ∈ b) (by bdef hne)
  obtain ⟨R, hR, h'⟩ : ∃ R, Ar (reals N) R ∧ ∀ n j i, zfNat i ∈ b n j ↔ R (n, j, i) := by
    refine ⟨_, ha.comp hA (f := fun w : ℕ × ℕ × ℕ ↦ (w.1, w.2.1, w.2.2, 0, 0))
      (by arith hA), fun n j i ↦ ?_⟩
    have hz := ZFSet.pair_mem_prod.mpr ⟨hp n j, hb n j⟩
    constructor
    · exact fun hi ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩, rfl,
        _, hz, (eg _ _ _ hz).mpr (e _ _).symm, _, hp _ _, _, hb _ _, rfl, hi⟩
    rintro ⟨a, _, rfl, z, hz, h, p', _, b', _, rfl, hi⟩
    have h1 := ((eg _ _ _ hz).mp h).trans (e _ _)
    rwa [← (ZFSet.pair_inj.mp h1).2]
  refine Ar.of_iff (R := fun w : ℕ × Str × ℕ ↦ ∃ j, str j = w.2.1 ∧ R (w.1, j, w.2.2))
      (by arith hA [hR, primrec_str]) fun w ↦ ?_
  unfold nums
  rw [Set.mem_ofPred_eq, h']
  exact ⟨fun ⟨j, e, h⟩ ↦ by rwa [← e, num_str], fun h ↦ ⟨_, str_num _, h⟩⟩

/-- Catch the label selected by the given point at an arbitrarily late stage. -/
theorem catch_label (h : ArithModel W θ N) (hT : (tests V y S d).Mem N)
    (hG : (tests V y S d).Good N) (hd : D ∈ N)
    {l : ℕ → ℕ} (hl : Ar (reals N) fun w : ℕ × ℕ ↦ l w.1 = w.2)
    {g : ℕ → ℕ → ZFSet.{u}} (hgraph : G ∈ N)
    (eg : ∀ n j, ∀ z ∈ ZFSet.prod D (tests V y S d).B,
      ZFSet.pair (ZFSet.pair (zfNat n) (zfNat j)) z ∈ G ↔ z = g n j)
    (hg : ∀ n j, ∃ p ∈ D, ∃ b ∈ (tests V y S d).B,
      g n j = ZFSet.pair p b ∧ ZFSet.pair (zfNat n) b ∈ (tests V y S d).U) (k : ℕ) :
    ∃ n ≥ k, ∃ p, ∃ b ∈ (tests V y S d).hit, g n (num (seg y (l n))) = ZFSet.pair p b := by
  choose p hp b hb e he using hg
  let U n t := nums (b n (num t))
  have eb (n t) : natSet.{u} (U n t) = b n (num t) := natSet_nums
    ((mem_powersetIn (M := V) omega_mem).mp (hb n (num t))).2
  have hb' (n t) := mem_testsU.mp (show ZFSet.pair (zfNat n) (natSet (U n t)) ∈
    (tests V y S d).U by rw [eb]; exact he _ _)
  have hU : Ar (reals N) fun w : ℕ × Str × ℕ ↦ w.2.2 ∈ U w.1 w.2.1 :=
    ar_labels h hT.B hd hgraph eg hp hb e
  obtain ⟨n, hn, hn'⟩ := catch_of_good h hT hG (ar_splice h.arithClosed hl hU)
    (fun n ↦ splice_mem (arithClosed_reals (V := V)) fun t ↦ (hb' n t).1)
    (fun n c ↦ (weight_mono (valueAt_splice c)).trans ((hb' n _).2 _)) k
  refine ⟨n, hn, _, _, ?_, e n (num (seg y (l n)))⟩
  rw [← eb, mem_testsHit]
  exact ⟨(hb' _ _).1, (value_splice y).trans hn'⟩

end TopologyByExample.MeasuredTrees
