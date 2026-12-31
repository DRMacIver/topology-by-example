/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Guarded
public import TopologyByExample.Forcing.MeasuredTrees.Rates.Candidates
import Mathlib.Tactic.Linarith

/-!
# A sufficient condition for preserving rows of tests

For any sequence of readers chosen in the submodel, the probability of a bad
decision at some place m ≥ i on the ith reader should tend to zero. The same
criterion applies to finitely many active rows. Earlier decisions are paid
for only once by freezing the mass up to their reading levels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess Filter
open Set

variable {p q : ZFSet.{u}} {B C D : Set Str} {a b : ℝ} {L : ℕ}

/-- On every level B has at most the given fraction of the mass. -/
def Low (p : ZFSet.{u}) (B : Set Str) (a : ℝ) :=
  ∀ k, sumAt (B.indicator (mass p)) [] k ≤ a * mass p []

theorem Low.reduce (h : Low p B a) (hp : IsCond p) (hs : ∀ t ∈ tree p, t ∈ C → t ∈ B)
    (he : a ≤ b) : Low p C b := by
  classical
  refine fun k ↦ le_trans (sumAt_le ?_)
    ((h k).trans (mul_le_mul_of_nonneg_right he hp.pos.le))
  intro t _ _
  have h0 := hp.nearlyFair.nonneg t
  have h := hs t
  simp only [tree, supp, mem_ofPred_eq] at h
  simp only [indicator_apply]
  split_ifs <;> grind

theorem Low.union (h : Low p B a) (h' : Low p C b) (hp : IsCond p)
    (hd : D ⊆ B ∪ C) : Low p D (a + b) := by
  classical
  intro k
  rw [add_mul]
  refine le_trans ?_ (add_le_add (h k) (h' k))
  rw [← sumAt_add]
  refine sumAt_le fun t _ _ ↦ ?_
  have h0 := hp.nearlyFair.nonneg t
  have h : t ∈ D → t ∈ B ∨ t ∈ C := fun h ↦ hd h
  simp only [indicator_apply]
  split_ifs <;> grind

theorem low_iff (hp : IsCond p) :
    Low p B (1 - a) ↔ ∀ k, a * mass p [] ≤ sumAt (Bᶜ.indicator (mass p)) [] k := by
  have he (k) : sumAt (B.indicator (mass p)) [] k + sumAt (Bᶜ.indicator (mass p)) [] k =
      mass p [] := by
    rw [← sumAt_add, ← hp.nearlyFair.sumAt_eq (s := []) (k := k)]
    exact sumAt_congr fun t _ _ ↦ by by_cases h : t ∈ B <;> simp [h]
  exact forall_congr' fun k ↦ by
    rw [sub_mul, one_mul]
    constructor <;> intro h <;> linarith only [he k, h]

/-- The probability of an increasing event is nondecreasing with the level. -/
theorem mono_level {m : Str → ℝ} (hm : IsMass m) (hc : ∀ s ∈ B, ∀ t, s <+: t → t ∈ B) :
    Monotone (sumAt (B.indicator m) []) := by
  rintro k l h
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [sumAt_sumAt]
  refine sumAt_le fun s _ _ ↦ ?_
  by_cases hs : s ∈ B
  · rw [indicator_of_mem hs, ← hm.sumAt_eq (s := s) (k := i)]
    exact sumAt_le fun t ht _ ↦ (indicator_of_mem (hc _ hs _ ht) _).ge
  rw [indicator_of_notMem hs]
  exact sumAt_nonneg (indicator_nonneg fun t _ ↦ hm.nonneg t)

theorem Low.frozen (h : Low p B a) (hq : IsCond q) (hf : Frozen p q L)
    (hc : ∀ s ∈ C, ∀ t, s <+: t → t ∈ C)
    (ht : ∀ s : Str, s.length = L → ∀ t ∈ tree q, s <+: t → t ∈ C → s ∈ B) :
    Low q C a := by
  classical
  intro k
  rw [hf [] (Nat.zero_le _)]
  refine ((mono_level hq.nearlyFair.toIsMass hc (show k ≤ L + k by omega)).trans ?_).trans (h L)
  rw [sumAt_sumAt]
  refine sumAt_le fun s _ hs ↦ ?_
  have hl : s.length = L := by simpa using hs
  rw [indicator_apply, ← hf s hl.le]
  split_ifs with h'
  · rw [← hq.nearlyFair.sumAt_eq (s := s) (k := k)]
    exact sumAt_le fun t _ _ ↦ indicator_le_self' (fun t _ ↦ hq.nearlyFair.nonneg t) _
  have he : sumAt (fun _ ↦ (0 : ℝ)) s k = 0 := by
    simpa only [zero_mul] using sumAt_mul (C := 0) (f := mass q) (s := s) (k := k)
  refine (sumAt_le ?_).trans_eq he
  intro t hst _
  rw [indicator_apply]
  split_ifs with htc
  · exact le_of_not_gt fun h ↦ h' (ht s hl t h hst htc)
  exact le_rfl

namespace Rows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {s : ℕ → ℕ → Prop}

/-- A reading cone decides a bad test. -/
def Fails (K : Rows N (measured hV) s) (bad : Set ℕ) (p : ZFSet.{u}) (t : Str) (m : ℕ) :=
  ∃ a, K.Decides p t 0 m a ∧ a ∈ bad

/-- The probability of some late failure tends to zero along any sequence of readers. -/
def LightTail (K : Rows N (measured hV) s) (bad : Set ℕ) :=
  ∀ f, Chosen N (measured hV).P f → (∀ i, K.Reads (f i)) → ∀ ε : ℝ, 0 < ε →
    ∀ᶠ i in atTop, Low (f i) {t | ∃ m ≥ i, K.Fails bad (f i) t m} ε

variable {S : ℕ → ℕ → ℕ → Prop} (R : ∀ j, Rows N (measured hV) (S j))
  (bad : Set ℕ) {F : Marks}

/-- Failure of an active row at a place in the given set. -/
def Loss (p : ZFSet.{u}) (F : Marks) (I : Set ℕ) : Set Str :=
  {t | ∃ x ∈ F, ∃ m ∈ I, x.2 ≤ m ∧ (R x.1).Fails bad p t m}

theorem loss_mono {G : Marks} {I : Set ℕ} {t u : Str}
    (hp : tree q ⊆ tree p) (hF : F ⊆ G) (htu : t <+: u)
    (ht : t ∈ Loss R bad p F I) : u ∈ Loss R bad q G I := by
  obtain ⟨x, hx, m, hm, hxm, a, ha, h⟩ := ht
  exact ⟨x, hF hx, m, hm, hxm, a, ha.mono hp htu, h⟩

theorem light_many (ht : ∀ j, (R j).LightTail bad) {f} (hf : Chosen N (measured hV).P f)
    (hr : ∀ i, Ready R (f i) F) (ε : ℝ) (he : 0 < ε) :
    ∀ᶠ i in atTop, Low (f i) (Loss R bad (f i) F (Ici i)) ε := by
  induction F generalizing ε with
  | nil =>
    exact .of_forall fun i k ↦ by
      have h := ((mem_measured hV).mp (hf.1 i)).2
      simp only [Loss, List.not_mem_nil, false_and, exists_false, ofPred_false, indicator_empty]
      have e := sumAt_mul (C := 0) (f := mass (f i)) (s := []) (k := k)
      simp only [zero_mul] at e
      exact e.trans_le (mul_nonneg he.le h.pos.le)
  | cons x F ih =>
    filter_upwards [ht x.1 _ hf (fun i ↦ hr i x (.head _)) _ (half_pos he),
      ih (fun i y hy ↦ hr i y (.tail _ hy)) _ (half_pos he)] with i h h'
    conv_rhs => rw [← add_halves ε]
    refine h.union h' ((mem_measured hV).mp (hf.1 i)).2 ?_
    rintro t ⟨y, hy, m, hm, h', hf⟩
    rcases List.mem_cons.mp hy with rfl | hy
    exacts [.inl ⟨_, hm, hf⟩, .inr ⟨_, hy, _, hm, h', hf⟩]

theorem frozen_loss {i : ℕ} (hq : q ∈ (measured hV).P) (hs : tree q ⊆ tree p)
    (hl : Low p (Loss R bad p F univ) a) (he : Early R p F i L) (hf : Frozen p q L) :
    Low q (Loss R bad q F (Iio i)) a := by
  refine hl.frozen ((mem_measured hV).mp hq).2 hf
    (fun _ h _ hu ↦ loss_mono R bad (Subset.refl _) (List.Subset.refl _) hu h) ?_
  rintro s hL t ht hst ⟨x, hx, m, hm, hxm, a, ha, hb⟩
  have ht' := ((mem_measured hV).mp hq).2.isSplitting.down _ ht _ hst
  obtain ⟨b, h⟩ := he x hx m hm s (hs ht') hL.ge
  exact ⟨x, hx, m, trivial, hxm, b, h, ha.unique (h.mono hs hst) hq ht ▸ hb⟩

end Rows

end TopologyByExample.MeasuredTrees
