/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.AtPoint
import Mathlib.Tactic.Linarith
import TopologyByExample.Forcing.PointKept.Choose

/-!
# Fusion with closed requirements at a point

Carry a descending sequence of closed relations alongside the measured trees.
At the limit take the diagonal section, testing a string of length n with the
relation at step n. This is closed by monotonicity. The frozen levels and a
uniform lower bound on the good fraction ensure that the restriction is a
condition. The new demands need only hold from some level onwards.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {y : ℕ → Bool}
  {W : Str → Str → Prop} {m : Str → ℝ}

/-- A guard on a cone suffices to put it below a member of the given row. -/
def Safe (A : ℕ → Str → ℝ) (H : ℕ → ℕ → Prop) (q : Str → ℝ) (C : Set Str) :=
  ∃ k, ∀ i ≥ k, ∃ L, ∀ t : Str, L ≤ t.length → 0 < q t → t ∈ C →
    ∃ j, H i j ∧ ∀ s, t <+: s → 0 < q s → 0 < A j s

/-- A summable budget leaving half the mass at the limit. -/
noncomputable def share (n : ℕ) : ℝ := 2⁻¹ + 2⁻¹ ^ (n + 2)

namespace Numbering

variable (b : Numbering V N)

/-- Read a member of the submodel as a binary relation on finite strings. -/
def test (i : ℕ) (s t : Str) := zfNat (encode (s, t)) ∈ b.x i

theorem ar_test : Ar (reals V) fun p : ℕ × Str × Str ↦ b.test p.1 p.2.1 p.2.2 := by
  have h := arithClosed_reals (V := V)
  exact (b.ar (R := fun z x ↦ z ∈ x) (by zfdef)).comp h
    (f := fun p : ℕ × Str × Str ↦ (encode p.2, p.1)) (by arith h)

theorem test_in (hm : ArithModel V θ N) (i) :
    Ar (reals N) fun p : Str × Str ↦ b.test i p.1 p.2 := by
  have hn := b.hit i
  have he := hm.nonempty
  exact (ar_mem (hm.real (R := fun z ↦ z ∈ b.x i) (by bdef he))).comp hm.arithClosed .encode

omit [TransitiveModel V] in
theorem test_repr (hw : Ar (reals N) fun p : Str × Str ↦ W p.1 p.2) :
    ∃ i, b.test i = W := by
  obtain ⟨i, hi⟩ := b.surj (p := natSet {n | ∃ p : Str × Str,
    decode n = some p ∧ W p.1 p.2}) hw
  refine ⟨i, funext fun t ↦ funext fun v ↦ propext ?_⟩
  simp [test, hi]

theorem ar_slice (hy : Ar (reals V) fun i ↦ y i = true) :
    Ar (reals V) fun p : ℕ × Str ↦ p.2 ∈ slice (b.test p.1) y := by
  have h := arithClosed_reals (V := V)
  obtain ⟨R, hR, e⟩ : ∃ R, Ar (reals V) R ∧ ∀ i t v, b.test i t v ↔ R (i, t, v) :=
    ⟨_, b.ar_test, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨S, hS, e'⟩ : ∃ S, Ar (reals V) S ∧ ∀ n v, seg y n = v ↔ S (n, v) :=
    ⟨_, PointKept.ar_seg_eq h hy (l := id) (by change Ar _ (fun p : ℕ × ℕ ↦ p.1 = p.2)
                                               arith h), fun _ _ ↦ Iff.rfl⟩
  refine Ar.of_iff (R := fun p : ℕ × Str ↦ ∃ v, S (p.2.length, v) ∧ R (p.1, p.2, v))
    (by arith h [hR, hS]) fun p ↦ ?_
  simp [← e', ← e, slice]

variable (e : Numbering V (N ∩ (measured hV).P))

private def FitsAt (y : ℕ → Bool) (n : ℕ) (u : ℕ × ℕ) :=
  Closed₂ (b.test u.2) ∧ Keeps (b.test u.2) y (e.A u.1) (share n * e.A u.1 [])

private theorem ar_fitsAt (hy : Ar (reals V) fun i ↦ y i = true) :
    Ar (reals V) fun p : ℕ × ℕ × ℕ ↦ b.FitsAt e y p.1 p.2 := by
  classical
  have h := arithClosed_reals (V := V)
  obtain ⟨R, hR, h'⟩ : ∃ R, Ar (reals V) R ∧ ∀ i t v, b.test i t v ↔ R (i, t, v) :=
    ⟨_, b.ar_test, fun _ _ _ ↦ Iff.rfl⟩
  refine Ar.and h (by simp only [Closed₂, h']; arith h [hR]) ?_
  simp only [Keeps, ← sumAt_slice]
  have hs : ArR (reals V) share := ArR.add h
    (((ArR.halves h).comp h (f := fun _ : ℕ ↦ 1) (.const 1)).congr (fun _ ↦ (pow_one _).symm))
    ((ArR.halves h).comp h (f := fun n ↦ n + 2) (by arith h))
  let F (u : ℕ × ℕ) := (slice (b.test u.2) y).indicator (e.A u.1)
  have hF : ArR (reals V) fun p : (ℕ × ℕ) × Str ↦ F p.1 p.2 := by
    refine (ArR.ite h (R := fun p : (ℕ × ℕ) × Str ↦ p.2 ∈ slice (b.test p.1.2) y)
      ((b.ar_slice hy).comp h (f := fun p : (ℕ × ℕ) × Str ↦ (p.1.2, p.2)) (by arith h))
      (e.ar_mass.comp h (f := fun p : (ℕ × ℕ) × Str ↦ (p.1.1, p.2)) (by arith h))
      (ArR.nought h)).congr fun p ↦ by unfold F; rw [Set.indicator_apply]
  exact Ar.all h (P := fun (p : ℕ × ℕ × ℕ) n ↦ share p.1 * e.A p.2.1 [] ≤ sumAt (F p.2) [] n)
    (ArR.le h (ArR.mul h (hs.comp h (f := fun p : (ℕ × ℕ × ℕ) × ℕ ↦ p.1.1) (by arith h))
      (e.ar_mass.comp h (f := fun p : (ℕ × ℕ × ℕ) × ℕ ↦ (p.1.2.1, [])) (by arith h)))
      ((ArR.sumAt h (f := F) hF).comp h
        (f := fun p : (ℕ × ℕ × ℕ) × ℕ ↦ (p.1.2, [], p.2)) (by arith h)))

variable {D : ℕ → ℕ → Prop} {H : ℕ → ℕ → ℕ → Prop}

set_option maxHeartbeats 650000 in
-- The arithmetic fusion relation quantifies over both conditions and closed tests.
include b in
/-- Fuse closed tests and dense sets in the model, retaining eventual control
of every row of the given sequence. -/
theorem point_fusion (hm : ArithModel V θ N) (hy : Ar (reals V) fun i ↦ y i = true)
    (hd : Ar (reals V) fun p : ℕ × ℕ ↦ D p.1 p.2)
    (hh : Ar (reals V) fun p : ℕ × ℕ × ℕ ↦ H p.1 p.2.1 p.2.2)
    (hstep : ∀ n p, p ∈ masses (reals N) → 0 < p [] → ∀ U,
      (Ar (reals N) fun a : Str × Str ↦ U a.1 a.2) → Closed₂ U →
      Keeps U y p (share n * p []) →
      ∃ q ∈ masses (reals N), Advance e.A D n p q ∧ ∃ U',
        (Ar (reals N) fun a : Str × Str ↦ U' a.1 a.2) ∧ Closed₂ U' ∧
        Keeps U' y q (share (n + 1) * q []) ∧ (∀ s t, U' s t → U s t) ∧
        Safe e.A (H n) q (slice U' y))
    (hp : m ∈ masses (reals N)) (hp0 : 0 < m [])
    (hw : Ar (reals N) fun a : Str × Str ↦ W a.1 a.2) (hc : Closed₂ W)
    (hk : Keeps W y m (share 0 * m [])) :
    ∃ q ∈ masses (reals V), 0 < q [] ∧ supp q ⊆ supp m ∧ supp q ⊆ slice W y ∧
      ∀ n, Front e.A (D n) q ∧ Safe e.A (H n) q Set.univ := by
  have h := arithClosed_reals (V := V)
  let R (n : ℕ) (v w : ℕ × ℕ) := b.FitsAt e y (n + 1) w ∧
    (∀ s t, b.test w.2 s t → b.test v.2 s t) ∧ Safe e.A (H n) (e.A w.1) (slice (b.test w.2) y)
  obtain ⟨Z, hZ, hz⟩ : ∃ Z, Ar (reals V) Z ∧ ∀ i t v, b.test i t v ↔ Z (i, t, v) :=
    ⟨_, b.ar_test, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨X, hX, hx⟩ : ∃ X, Ar (reals V) X ∧ ∀ i t, t ∈ slice (b.test i) y ↔ X (i, t) :=
    ⟨_, b.ar_slice hy, fun _ _ ↦ Iff.rfl⟩
  have hr : Ar (reals V) fun p : ℕ × (ℕ × ℕ) × ℕ × ℕ ↦ R p.1 p.2.1 p.2.2 := by
    obtain ⟨P, hP, ep⟩ : ∃ P, Ar (reals V) P ∧ ∀ i t, 0 < e.A i t ↔ P (i, t) :=
      ⟨_, e.ar_mass.pos h, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨G, hG, eg⟩ : ∃ G, Ar (reals V) G ∧ ∀ i j k, H i j k ↔ G (i, j, k) :=
      ⟨_, hh, fun _ _ _ ↦ Iff.rfl⟩
    refine Ar.and h ((b.ar_fitsAt e hy).comp h
      (f := fun p : ℕ × (ℕ × ℕ) × ℕ × ℕ ↦ (p.1 + 1, p.2.2)) (by arith h)) ?_
    simp only [Safe, hz, hx, ep, eg]
    arith h [hP, hG, hZ, hX]
  obtain ⟨i, rfl⟩ := e.represents hm hp hp0
  obtain ⟨j, rfl⟩ := b.test_repr hw
  obtain ⟨q, hq, hs, he, hf, f, hfa, h0, hf'⟩ := exists_fusion h e.ar_mass hd
    (fun _ ↦ (e.valid _).nearlyFair) (R := R) hr (J := b.FitsAt e y)
    (u := (i, j)) ⟨hc, hk⟩ (fun n v h ↦ by
      obtain ⟨q, hq, hqa, U, hu, hc, hk, hsub, hd⟩ := hstep n _ (e.mass_in hm v.1)
        (e.valid _).pos _ (b.test_in hm v.2) h.1 h.2
      have h0 : 0 < q [] := by rw [hqa.2.1 [] (Nat.zero_le n)]; exact (e.valid _).pos
      obtain ⟨i', rfl⟩ := e.represents hm hq h0
      obtain ⟨j', rfl⟩ := b.test_repr hu
      exact ⟨(i', j'), hqa, ⟨hc, hk⟩, hsub, hd⟩) (fun _ _ _ _ _ h ↦ h.1)
  let T (n) := slice (b.test (f n).2) y
  have ht : Antitone T := antitone_nat_of_succ_le fun i _ hu ↦ (hf' i).2.1.2.1 _ _ hu
  have htc (n) : Closed (T n) := (hf' n).1.1.slice_closed y
  let C := {t : Str | t ∈ T t.length}
  have hC : Closed C := fun t ht' s hs ↦ ht hs.length_le (htc _ _ ht' _ hs)
  have hca : Ar (reals V) fun s ↦ s ∈ C := by
    obtain ⟨F, hF, eh⟩ : ∃ F, Ar (reals V) F ∧ ∀ i u, f i = u ↔ F (i, u) :=
      ⟨_, hfa, fun _ _ ↦ Iff.rfl⟩
    refine Ar.of_iff (R := fun s : Str ↦ ∃ u : ℕ × ℕ, F (s.length, u) ∧ X (u.2, s))
      (by arith h [hF, hX]) fun s ↦ ?_
    simp [← eh, ← hx, C, T]
  have h1 : 0 < restrict q C [] := by
    refine (half_pos (show 0 < q [] from he.symm ▸ hp0)).trans_le
      (le_restrict hq.1.toIsMass hC 0 fun n _ ↦ ?_)
    have h2 := (hf' n).1.2 n
    rw [← sumAt_slice] at h2
    refine le_trans ?_ (h2.trans_eq (sumAt_congr fun t _ ht ↦ ?_))
    · rw [← (hf' n).2.2.2 [] (Nat.zero_le n)]
      unfold share
      have h3 := hq.1.nonneg []
      have : (0 : ℝ) ≤ 2⁻¹ ^ (n + 2) * q [] := by positivity
      linarith
    · have h : t.length = n := by simpa using ht
      have e : t ∈ C ↔ t ∈ T n := by simp [C, h]
      classical
      simp only [Set.indicator_apply, e, T, (hf' n).2.2.2 _ h.le]
  have hs' : supp (restrict q C) ⊆ supp q := fun _ h ↦ lt_of_lt_of_le h
    (restrict_le hq.1.toIsMass)
  have ht' : supp (restrict q C) ⊆ C := fun _ h ↦ mem_of_restrict hq.1.toIsMass h
  refine ⟨_, restrict_mem h hq hC hca, h1, hs'.trans hs, fun t ht0 ↦ ?_,
    fun n ↦ ⟨(hf n).mono hs', ?_⟩⟩
  · have h1 : t ∈ T 0 := ht (Nat.zero_le t.length) (ht' ht0)
    simpa only [T, h0] using h1
  obtain ⟨k, hk⟩ := (hf' n).2.1.2.2
  refine ⟨k, fun m hm ↦ ?_⟩
  obtain ⟨L, hl⟩ := hk m hm
  have hu := hs'.trans (hf' (n + 1)).2.2.1
  refine ⟨max L (n + 1), fun t hlt ht0 _ ↦ ?_⟩
  obtain ⟨j, hj, h⟩ := hl t ((le_max_left _ _).trans hlt) (hu ht0)
    (ht (show n + 1 ≤ t.length from (le_max_right _ _).trans hlt) (ht' ht0))
  exact ⟨j, hj, fun _ h' hq ↦ h _ h' (hu hq)⟩

end Numbering

end TopologyByExample.MeasuredTrees
