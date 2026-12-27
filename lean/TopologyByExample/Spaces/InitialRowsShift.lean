/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsWindows
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A fixed-point-free map from an omitted word

Choose an infinite binary word missed by the first countably many
positions of every full row. Extend the common initial word by one
place at the first missing or disagreeing bit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] [Nonempty L] [NoMaxOrder L] [WellFoundedLT L]
  {D : Set (L → Bool)}

private theorem levels : ∃ e : ℕ → L, StrictMono e ∧ ∀ n, (Iio (e n)).Finite := by
  let _ : OrderBot L := WellFoundedLT.toOrderBot L
  let _ : SuccOrder L := SuccOrder.ofLinearWellFoundedLT L
  let e : ℕ → L := Nat.rec ⊥ (fun _ x ↦ Order.succ x)
  refine ⟨e, strictMono_nat_of_lt_succ (fun n ↦ Order.lt_succ (e n)), fun n ↦ ?_⟩
  induction n with
  | zero => simp [e]
  | succ n ih =>
    change (Iio (Order.succ (e n))).Finite
    rw [Order.Iio_succ_eq_insert]
    exact ih.insert _

omit [Nonempty L] [NoMaxOrder L] [WellFoundedLT L] in
private theorem omitted (hc : D.Countable) {e : ℕ → L} (he : StrictMono e) :
    ∃ u : L → Bool, ∀ p : Point D, ∃ n, p ∉ window D {e n} u := by
  have := hc.to_subtype
  obtain ⟨k, hk⟩ := Countable.exists_injective_nat D
  let v := e ∘ k
  let u := extend v (fun x : D ↦ !(x.val (v x))) (fun _ ↦ false)
  refine ⟨u, fun p ↦ ⟨k (full p), fun h ↦ ?_⟩⟩
  obtain ⟨hi, hh⟩ := h _ (Finset.mem_singleton_self _)
  have hneq : (full p).val (v (full p)) = u (v (full p)) := (full_bit p hi).symm.trans hh
  exact (Bool.eq_not_iff.mp (hneq.trans
    ((he.injective.comp hk).extend_apply _ _ (full p)))) rfl

omit [Nonempty L] [NoMaxOrder L] [WellFoundedLT L] in
private theorem finite_outputs (hd : Dense D) {e : ℕ → L} (he : StrictMono e)
    (hf : ∀ n, (Iio (e n)).Finite) (u : L → Bool) :
    ∃ q : ℕ → Point D, (∀ n, q n ∈ window D {e n} u) ∧
      ∀ m n, m ≤ n → q n ⤳ q m := by
  choose y hy using fun n ↦ realize hd (hf (n+1)).toFinset u
  let q (n : ℕ) := truncate (e (n+1)) (y n)
  have hb (n : ℕ) (i : L) (hi : i < e (n+1)) : (q n).bit i = u i :=
    (ite_eq_left hi).trans (hy n i ((hf (n+1)).mem_toFinset.mpr hi))
  refine ⟨q, fun n i hi ↦ ?_, fun m n h ↦ ?_⟩
  · have hi' : i < e (n+1) := (Finset.mem_singleton.mp hi).trans_lt
      (he (Nat.lt_succ_self n))
    exact ⟨hi', hb n i hi'⟩
  have hmn := he.monotone (Nat.succ_le_succ h)
  exact specializes_iff.mpr ⟨hmn,
    fun i hi ↦ (hb n i (lt_of_lt_of_le hi hmn)).trans (hb m i hi).symm⟩

theorem not_fixed (hd : Dense D) (hc : D.Countable) : ¬ FixedPointProperty (Point D) := by
  classical
  obtain ⟨e, he, hf⟩ := levels (L := L)
  obtain ⟨u, hu⟩ := omitted hc he
  obtain ⟨q, hq, hm⟩ := finite_outputs hd he hf u
  let k (p : Point D) := Nat.find (hu p)
  have hk (p : Point D) : p ∉ window D {e (k p)} u := Nat.find_spec (hu p)
  let f (p : Point D) := q (k p)
  have hcont : Continuous f := by
    refine continuous_def.mpr fun U ho ↦ isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
    let F := (Finset.range (k p)).image e
    have hg (i : L) (hi : i ∈ F) : i < p.ht ∧ p.bit i = u i := by
      obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hi
      have h : p ∈ window D {e n} u :=
        not_not.mp (Nat.find_min (hu p) (Finset.mem_range.mp hn))
      exact h _ (Finset.mem_singleton_self _)
    refine Filter.mem_of_superset ((window_open F u).mem_nhds
      (show p ∈ window D F u from hg)) fun z hz ↦ ?_
    refine (hm (k p) (k z) ?_).mem_open ho hp
    refine le_of_not_gt fun h ↦ hk z ?_
    intro i hi
    rw [Finset.mem_singleton.mp hi]
    exact hz _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr h))
  intro h
  obtain ⟨p, hp⟩ := h.out f hcont
  have hm : f p ∈ window D {e (k p)} u := hq _
  rw [hp] at hm
  exact hk p hm

end TopologyByExample.InitialRows
