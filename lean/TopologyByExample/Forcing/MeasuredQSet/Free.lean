/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.First
import Mathlib.Data.Set.Finite.List
import TopologyByExample.Forcing.Arithmetic.Choice
import TopologyByExample.Forcing.RandomGuess.MergeTests
import TopologyByExample.Forcing.RandomGuess.Submodel

/-!
# Two consequences of avoiding all value tests

The point passes the finite-weight tests. In addition, arithmetic lists
of values with narrow width are eventually contained in the prescribed
slalom at every prefix of the point. The lists can depend on a bounded
but unspecified number of bits at each place.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.MeasuredQSet

open PartitionTight CreatureQSet RandomGuess RandomKept Encodable Filter
open scoped ENNReal

variable {𝒩 : Set (Set ℕ)} {y : ℕ → Bool} {S : ℕ → Set ℕ}

theorem Free.passes (h : Free 𝒩 y S) (ha : ArithClosed 𝒩) (E : Set Str)
    (hE : Ar 𝒩 fun s ↦ s ∈ E) (hw : weight E ≠ ∞) : Passes y E := by
  obtain ⟨a, har, hcode, hw, hpass⟩ := exists_pieces ha hE hw
  choose l hl using hcode
  have hs (m) : Small 0 m (l m, []) := by
    refine ⟨?_, by simp, fun q _ w ↦ by simp [fib]⟩
    simpa only [← hl m, listSet_encode] using hw m
  have ht : Ar 𝒩 fun p : (ℕ × ℕ) × Test ↦ (l p.1.2, ([] : List (ℕ × Str × ℕ))) = p.2 := by
    obtain ⟨A, hA, eA⟩ : ∃ A, Ar 𝒩 A ∧ ∀ i j, a i = j ↔ A (i,j) :=
      ⟨_, har, fun _ _ ↦ Iff.rfl⟩
    refine Ar.of_iff (R := fun p : (ℕ × ℕ) × Test ↦ A (p.1.2, encode p.2.1) ∧ p.2.2 = [])
      (by arith ha [hA]) ?_
    rintro ⟨⟨i,m⟩, t, u⟩
    simp only [← eA, ← hl, encode_injective.eq_iff, Prod.mk.injEq, eq_comm (a := u)]
  obtain ⟨k, hk⟩ := h 0 (fun _ m ↦ (l m, [])) ht (fun _ ↦ hs)
  refine hpass y ⟨k, fun m hm hb ↦ hk k le_rfl m hm (.inl ?_)⟩
  simpa only [← hl m, listSet_encode, Set.mem_ofPred_eq] using hb

private theorem exists_cover {H : Str → Set ℕ} {q e : ℕ}
    (hlt : ∀ w, ∀ v ∈ H w, v < Num.P q)
    (hwidth : (e ≤ q) → ∀ w, (H w).encard ≤ PointKept.maxWidth e q)
    (hmono : ∀ w w' : Str, w <+: w' → H w ⊆ H w')
    (hL : ∃ L, ∀ w : Str, H w ⊆ H (w.take L)) :
    ∃ t, Small e q t ∧ (e ≤ q → ∀ w, H w ⊆ fib t q w) := by
  classical
  by_cases hq : e ≤ q
  swap
  · exact ⟨_, small_empty _ _, fun h ↦ (hq h).elim⟩
  obtain ⟨L, hL⟩ := hL
  let U := {z : ℕ × Str × ℕ | z.1 = q ∧ z.2.1.length ≤ L ∧ z.2.2 ∈ H z.2.1}
  have hu : U.Finite := ((Set.finite_singleton q).prod
    ((List.finite_length_le Bool L).prod (Set.finite_Iio (Num.P q)))).subset
    fun z h ↦ ⟨h.1, h.2.1, hlt _ _ h.2.2⟩
  let t : Test := ([], hu.toFinset.toList)
  have ht (r s v) : (r,s,v) ∈ t.2 ↔ r = q ∧ s.length ≤ L ∧ v ∈ H s := by
    simp [t, U]
  refine ⟨t, ⟨by simp [t, weight], fun r s v h ↦ ?_, fun r hr w ↦ ?_⟩, fun _ w v hv ↦ ?_⟩
  · obtain ⟨rfl, -, hv⟩ := (ht _ _ _).mp h
    exact ⟨le_rfl, hlt _ _ hv⟩
  · by_cases h : r = q
    · subst r
      refine (Set.encard_le_encard ?_).trans (hwidth hq w)
      rintro v ⟨s, hs, hsw⟩
      exact hmono _ _ hsw ((ht _ _ _).mp hs).2.2
    simp [fib, ht, h]
  exact ⟨w.take L, (ht _ _ _).mpr ⟨rfl, by simp, hL _ hv⟩, List.take_prefix _ _⟩

theorem Free.eventually_subset (h : Free 𝒩 y S) (ha : ArithClosed 𝒩)
    {H : ℕ → ℕ → Str → Set ℕ}
    (hH : Ar 𝒩 fun p : ℕ × ℕ × Str × ℕ ↦ p.2.2.2 ∈ H p.1 p.2.1 p.2.2.1)
    (hlt : ∀ i q w, ∀ v ∈ H i q w, v < Num.P q)
    (hmono : ∀ i q, ∀ w w' : Str, w <+: w' → H i q w ⊆ H i q w')
    (hL : ∀ i q, ∃ L, ∀ w : Str, H i q w ⊆ H i q (w.take L))
    {d : ℕ → ℕ} (hd : Narrow d) (hw : ∀ᶠ q in atTop, ∀ i w, (H i q w).encard ≤ d q) :
    ∀ᶠ i in atTop, ∀ q ≥ i, ∀ n, H i q (seg y n) ⊆ S q := by
  obtain ⟨j, hj⟩ := eventually_atTop.mp hw
  obtain ⟨e, he, he'⟩ := hd.exists_le_width j
  let R (p : ℕ × ℕ) (t : Test) := Small e p.2 t ∧
    (e ≤ p.2 → ∀ w, H p.1 p.2 w ⊆ fib t p.2 w)
  have hr : Ar 𝒩 fun p : (ℕ × ℕ) × Test ↦ R p.1 p.2 := by
    obtain ⟨A, hA, eA⟩ : ∃ A, Ar 𝒩 A ∧ ∀ i q w v, v ∈ H i q w ↔ A (i,q,w,v) :=
      ⟨_, hH, fun _ _ _ _ ↦ Iff.rfl⟩
    refine Ar.and ha ((ar_small ha).comp ha
      (f := fun p : (ℕ × ℕ) × Test ↦ (e,p.1.2,p.2)) (by arith ha)) ?_
    simp only [Set.subset_def, eA, fib, Set.mem_ofPred_eq]
    arith ha [hA]
  obtain ⟨t, ht, hT⟩ := exists_fun ha (R := R) hr (fun p ↦
    exists_cover (hlt p.1 p.2)
      (fun h w ↦ (hj _ (he.trans h) _ w).trans (Nat.cast_le.mpr (he' _ h)))
      (hmono _ _) (hL _ _))
  obtain ⟨k, hk⟩ := h e (fun i q ↦ t (i,q)) ht (fun i q ↦ (hT (i,q)).1)
  filter_upwards [eventually_ge_atTop k, eventually_ge_atTop e] with i hi hi' q hq n v hv
  obtain ⟨s, hs, hy⟩ := (hT (i,q)).2 (hi'.trans hq) _ hv
  exact not_not.mp fun hb ↦ hk _ hi _ hq (.inr ⟨_, _, _, hs, eq_seg hy, hb⟩)

end TopologyByExample.Forcing.MeasuredQSet
