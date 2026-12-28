/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Guarded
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
  exact ar_retained h e.ar_mass (C := fun u : ℕ × ℕ ↦ slice (b.test u.2) y)
    ((b.ar_slice hy).comp h (f := fun p : (ℕ × ℕ) × Str ↦ (p.1.2, p.2)) (by arith h))

variable {D : ℕ → ℕ → Prop} {H : ℕ → ℕ → ℕ → Prop}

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
  obtain ⟨q, hq, hq0, hs, hf, f, h0, hf'⟩ := exists_guarded_fusion h e.ar_mass
    (C := fun u : ℕ × ℕ ↦ slice (b.test u.2) y)
    ((b.ar_slice hy).comp h (f := fun p : (ℕ × ℕ) × Str ↦ (p.1.2, p.2)) (by arith h)) hd
    (fun _ ↦ (e.valid _).nearlyFair) (u := (i, j)) hp0 (R := R) hr (J := b.FitsAt e y)
    ⟨hc, hk⟩ (fun n v h ↦ by
      obtain ⟨q, hq, hqa, U, hu, hc, hk, hsub, hd⟩ := hstep n _ (e.mass_in hm v.1)
        (e.valid _).pos _ (b.test_in hm v.2) h.1 h.2
      have h0 : 0 < q [] := by rw [hqa.2.1 [] (Nat.zero_le n)]; exact (e.valid _).pos
      obtain ⟨i', rfl⟩ := e.represents hm hq h0
      obtain ⟨j', rfl⟩ := b.test_repr hu
      exact ⟨(i', j'), hqa, ⟨hc, hk⟩, hsub, hd⟩)
    (fun _ _ _ _ _ h ↦ ⟨h.1, fun _ ht ↦ h.2.1 _ _ ht⟩)
    (fun _ _ h ↦ h.1.slice_closed y)
    (fun _ _ h n ↦ by rw [sumAt_slice]; exact h.2 n)
  refine ⟨q, hq, hq0, hs, fun t ht ↦ ?_, fun n ↦ ⟨hf n, ?_⟩⟩
  · simpa only [h0] using (hf' 0).2.2.2 t ht (Nat.zero_le _)
  obtain ⟨k, hk⟩ := (hf' n).2.1.2.2
  refine ⟨k, fun m hm ↦ ?_⟩
  obtain ⟨L, hl⟩ := hk m hm
  have hu := (hf' (n + 1)).2.2.1
  refine ⟨max L (n + 1), fun t hlt ht0 _ ↦ ?_⟩
  obtain ⟨j, hj, h⟩ := hl t ((le_max_left _ _).trans hlt) (hu ht0)
    ((hf' (n + 1)).2.2.2 t ht0 ((le_max_right _ _).trans hlt))
  exact ⟨j, hj, fun _ h' hq ↦ h _ h' (hu hq)⟩

end Numbering

end TopologyByExample.MeasuredTrees
