/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Departures
import all TopologyByExample.Spaces.PsiBranches
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Recovering the internal rows from first differences

If a row clusters at a labelled path, it contains nodes departing
at unboundedly many levels. Each departure level represents an entire
cylinder, so selecting levels controls all the paths meeting the row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149

variable {T : Set Bits}

open PiNat

private theorem common_level {x z y : Bits} {m t : ℕ}
    (he : prefixCode x m = prefixCode z t)
    (hs : prefixCode x m ∉ range (prefixCode y)) :
    firstDiff x y < m ∧ z ≠ y ∧ firstDiff z y = firstDiff x y := by
  have hx : x ≠ y := fun h ↦ hs (h ▸ mem_range_self m)
  have hz : z ≠ y := fun h ↦ hs ⟨_, h ▸ he.symm⟩
  have hm : firstDiff x y < m := by
    by_contra! h
    exact hs ⟨m, (branches.code_eq ((mem_cylinder_iff_le_firstDiff hx m).mpr h)).symm⟩
  refine ⟨hm, hz, le_antisymm (le_of_not_gt fun h ↦ ?_)
    ((mem_cylinder_iff_le_firstDiff hz _).mp ?_)⟩
  · exact apply_firstDiff_ne hx ((prefixCode_agree he hm).trans (apply_eq_of_lt_firstDiff h))
  exact mem_cylinder_iff.mpr fun _ hi ↦
    (prefixCode_agree he (hi.trans hm)).symm.trans (apply_eq_of_lt_firstDiff hi)

private def Witness (T : Set Bits) (y : Bits) (k p : ℕ) : Prop :=
  k ≤ p + (FullTree.repr p).2 ∧ ∀ x : T, p ∈ (branches T).trace x →
    x.val ≠ y ∧ firstDiff x.val y = k

private theorem many_levels {y : Bits} {S : Set ℕ} (hy : y ∈ T)
    (ha : Avoids (range (branches T).trace) S)
    (hc : ∀ U : Set Bits, IsOpen U → y ∈ U →
      {p ∈ S | ∀ x : Bits, p ∈ range (prefixCode x) → x ∈ U}.Infinite) :
    {k | ∃ p ∈ S, Witness T y k p}.Infinite := by
  intro h
  obtain ⟨N, hN⟩ := h.bddAbove
  have hi := hc _ (isOpen_cylinder (fun _ ↦ Bool) y (N + 1)) (self_mem_cylinder _ _)
  obtain ⟨p, ⟨hp, h'⟩, hn⟩ := (hi.sdiff ((finite_Iic N).union
    (ha _ (mem_range_self (⟨y, hy⟩ : T))))).nonempty
  have hnp : N < p := lt_of_not_ge fun h ↦ hn (.inl h)
  have hny : p ∉ range (prefixCode y) := fun h ↦ hn (.inr ⟨hp, h⟩)
  by_cases he : ∃ x : T, p ∈ (branches T).trace x
  · obtain ⟨x, hx⟩ := he
    obtain ⟨m, hm⟩ := hx
    have hmy : prefixCode x.val m ∉ range (prefixCode y) := hm.symm ▸ hny
    have h₁ := common_level rfl hmy
    have h₂ := (mem_cylinder_iff_le_firstDiff h₁.2.1 _).mp (h' _ ⟨m, hm⟩)
    refine (Nat.not_succ_le_self N) (h₂.trans (hN (a := firstDiff x.val y) ⟨p, hp, ?_, ?_⟩))
    · rw [← hm, FullTree.repr_length]
      exact h₁.1.le.trans (Nat.le_add_left _ _)
    rintro z ⟨t, ht⟩
    exact (common_level (hm.trans ht.symm) hmy).2
  exact (Nat.not_succ_le_self N) (hN (a := N + 1)
    ⟨p, hp, hnp.trans_le (Nat.le_add_right _ _), fun x hx ↦ (he ⟨x, hx⟩).elim⟩)

private theorem partial_selection (h : SelectsDepartures T)
    {y : ℕ → Bits} {L : ℕ → Set ℕ} (hi : ∀ n, y n ∈ T → (L n).Infinite) :
    ∃ M : ℕ → Set ℕ, (∀ n, y n ∈ T → M n ⊆ L n ∧ (M n).Infinite) ∧
      ∀ x : T, {n | y n ∈ T ∧ x.val ≠ y n ∧ firstDiff x.val (y n) ∈ M n}.Finite := by
  classical
  rcases T.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨L, fun n hn ↦ hn.elim, fun z ↦ z.property.elim⟩
  let z (n) : T := if hn : y n ∈ T then ⟨y n, hn⟩ else ⟨x, hx⟩
  let K (n) := if y n ∈ T then L n else univ
  have hk (n) : (K n).Infinite := by
    by_cases hn : y n ∈ T
    · simpa only [K, ite_eq_left hn] using hi n hn
    simpa only [K, ite_eq_right hn] using (infinite_univ : (univ : Set ℕ).Infinite)
  obtain ⟨M, hM, hm⟩ := h z K hk
  refine ⟨M, fun n hn ↦ ?_, fun w ↦ (hm w).subset ?_⟩
  · simpa only [K, ite_eq_left hn] using hM n
  rintro n ⟨hn, hn'⟩
  simpa only [mem_ofPred, z, dite_eq_left hn] using hn'

/-- Simultaneously thin all rows clustering at present labels. Each
label then sees only finitely many of the thinned rows. -/
theorem SelectsDepartures.internal_rows (h : SelectsDepartures T)
    {y : ℕ → Bits} {s : ℕ → Set ℕ}
    (ha : ∀ n, Avoids (range (branches T).trace) (s n))
    (hc : ∀ n, ∀ U : Set Bits, IsOpen U → y n ∈ U →
      {p ∈ s n | ∀ x : Bits, p ∈ range (prefixCode x) → x ∈ U}.Infinite) :
    ∃ R : ℕ → Set ℕ, (∀ n, y n ∈ T → R n ⊆ s n ∧ (R n).Infinite) ∧
      ∀ x : T, {n | y n ∈ T ∧ (R n ∩ (branches T).trace x).Nonempty}.Finite := by
  let L (n) := {k | ∃ p ∈ s n, Witness T (y n) k p}
  obtain ⟨M, hM, hm⟩ := partial_selection h (L := L)
    (fun n hn ↦ many_levels hn (ha n) (hc n))
  let R (n) := {p ∈ s n | ∃ k ∈ M n, Witness T (y n) k p}
  refine ⟨R, fun n hn ↦ ⟨fun _ hp ↦ hp.1, ?_⟩, fun x ↦ (hm x).subset ?_⟩
  · intro hf
    obtain ⟨N, hN⟩ := (hf.image fun p ↦ p + (FullTree.repr p).2).bddAbove
    apply (hM n hn).2
    refine (finite_Iic N).subset fun k hk ↦ ?_
    obtain ⟨p, hp, hw⟩ := (hM n hn).1 hk
    exact hw.1.trans (hN (mem_image_of_mem _ (show p ∈ R n from ⟨hp, k, hk, hw⟩)))
  rintro n ⟨hn, p, ⟨-, k, hk, hw⟩, hp⟩
  exact ⟨hn, (hw.2 x hp).1, (hw.2 x hp).2.symm ▸ hk⟩

end TopologyByExample.Alpha.Branch
