/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Goldstine
import Mathlib.Analysis.Convex.Topology

/-!
# Sequences detecting points of the weak-star closure in the bidual

Given a point of the weak-star closure of the canonical image of a set,
choose a sequence from the set so that the closed convex hulls of its
tails can intersect only at a representative of the given bidual point.
This is the common finite-test argument behind Šmulian's intersection
criterion and the Eberlein–Šmulian theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set NormedSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private abbrev Test (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] :=
  {f : StrongDual ℝ E // ‖f‖ ≤ 1}

private theorem finite_tests (Φ : StrongDual ℝ (StrongDual ℝ E))
    {ε : ℝ} (hε : 0 < ε) (s : Finset E) :
    ∃ t : Finset (Test E), ∀ x ∈ convexHull ℝ (s : Set E),
      ∃ f ∈ t, ‖Φ - inclusionInDoubleDual ℝ E x‖ < 2 * (Φ f.val - f.val x) + ε := by
  let J := inclusionInDoubleDual ℝ E
  let U (f : Test E) := {x | ‖Φ - J x‖ < 2 * (Φ f.val - f.val x) + ε}
  have ho : ∀ f, IsOpen (U f) := fun f ↦
    isOpen_lt (continuous_const.sub J.continuous).norm
      ((continuous_const.mul (continuous_const.sub f.val.continuous)).add continuous_const)
  have hcover (x : E) : x ∈ ⋃ f, U f := by
    have hl : (‖Φ - J x‖ - ε) / 2 < ‖Φ - J x‖ := by linarith [norm_nonneg (Φ - J x)]
    obtain ⟨f, hf, hx⟩ := exists_lt_dual_apply (Φ - J x) hl
    change (‖Φ - J x‖ - ε) / 2 < Φ f - f x at hx
    exact mem_iUnion.mpr ⟨⟨f, hf⟩, sub_lt_iff_lt_add.mp ((div_lt_iff₀' zero_lt_two).mp hx)⟩
  obtain ⟨t, ht⟩ := (s.finite_toSet.isCompact_convexHull ℝ).elim_finite_subcover U ho
    (fun x _ ↦ hcover x)
  refine ⟨t, fun _ hx ↦ ?_⟩
  obtain ⟨f, hf, hfx⟩ := mem_iUnion₂.mp (ht hx)
  exact ⟨f, hf, hfx⟩

private noncomputable def tol (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

private theorem tol_antitone : Antitone tol := fun _ _ h ↦
  one_div_le_one_div_of_le (by positivity) (add_le_add_left (Nat.cast_le.mpr h) _)

private theorem approx {s : Set E} {Φ : StrongDual ℝ (StrongDual ℝ E)}
    (h : Φ.toWeakDual ∈ closure ((StrongDual.toWeakDual ∘ inclusionInDoubleDual ℝ E) '' s))
    (n : ℕ) (T : Finset (Test E)) :
    ∃ x ∈ s, ∀ f ∈ T, Φ f.val - tol n ≤ f.val x := by
  let U (f : Test E) := {p : WeakDual ℝ (StrongDual ℝ E) | Φ f.val - tol n < p f.val}
  have ho : ∀ f, IsOpen (U f) := fun f ↦
    isOpen_lt continuous_const (WeakDual.continuous_eval continuous_id f.val)
  have hm : Φ.toWeakDual ∈ ⋂ f ∈ T, U f := mem_iInter₂.mpr fun f _ ↦
    sub_lt_self (Φ f.val) (show 0 < tol n by unfold tol; positivity)
  obtain ⟨_, hu, x, hx, rfl⟩ := mem_closure_iff.mp h _ (isOpen_biInter_finset fun f _ ↦ ho f) hm
  exact ⟨x, hx, fun f hf ↦ (show Φ f.val - tol n < f.val x from mem_iInter₂.mp hu f hf).le⟩

private theorem realize_test {u : ℕ → E} {y : E}
    (hy : ∀ n, y ∈ closure (convexHull ℝ (u '' Ici n))) (f : StrongDual ℝ E)
    {n : ℕ} {a : ℝ} (h : ∀ m ≥ n, a - tol m ≤ f (u m)) : a ≤ f y := by
  by_contra! hn
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.mpr hn)
  have hsub : u '' Ici (max n k) ⊆ {x | a - tol k ≤ f x} := by
    rintro _ ⟨m, hm, rfl⟩
    have hkm : k ≤ m := (le_max_right _ _).trans hm
    exact (sub_le_sub_left (tol_antitone hkm) a).trans (h m ((le_max_left _ _).trans hm))
  have hle : a - tol k ≤ f y :=
    closure_minimal (convexHull_min hsub (convex_halfSpace_ge f.toLinearMap.isLinear _))
      (isClosed_le continuous_const f.continuous) (hy _)
  exact hk.not_ge (sub_le_comm.mp hle)

/-- A point of the weak-star closure in the bidual determines a sequence
whose closed convex tail hulls have no common point except a representative
of the prescribed bidual point. -/
theorem exists_seq_of_mem_weakStar_closure {s : Set E} {Φ : StrongDual ℝ (StrongDual ℝ E)}
    (h : Φ.toWeakDual ∈ closure ((StrongDual.toWeakDual ∘ inclusionInDoubleDual ℝ E) '' s)) :
    ∃ u : ℕ → E, (∀ n, u n ∈ s) ∧ ∀ y, (∀ n, y ∈ closure (convexHull ℝ (u '' Ici n))) →
      inclusionInDoubleDual ℝ E y = Φ := by
  classical
  choose t ht using fun n ↦ finite_tests Φ (show 0 < tol n by unfold tol; positivity)
  choose a ha ha' using approx h
  let P : ℕ → Finset E × Finset (Test E) := Nat.rec (∅, ∅)
    (fun n p ↦ (insert (a n p.2) p.1, t n p.1 ∪ p.2))
  have hP : Monotone P := monotone_nat_of_le_succ fun n ↦
    ⟨Finset.subset_insert _ _, Finset.subset_union_right⟩
  let u (n : ℕ) := a n (P n).2
  let K (n : ℕ) := convexHull ℝ ((P n).1 : Set E)
  have hK : Monotone K := fun _ _ hij ↦ convexHull_mono (Finset.coe_subset.mpr (hP hij).1)
  have hc : Convex ℝ (⋃ n, K n) :=
    hK.directed_le.convex_iUnion fun _ ↦ convex_convexHull _ _
  refine ⟨u, fun n ↦ ha _ _, fun y hy ↦ ?_⟩
  have hy' : y ∈ closure (⋃ n, K n) := by
    apply closure_mono (convexHull_min _ hc) (hy 0)
    rintro _ ⟨n, _, rfl⟩
    exact mem_iUnion.mpr ⟨n + 1, subset_convexHull _ _ (Finset.mem_insert_self _ _)⟩
  let J := inclusionInDoubleDual ℝ E
  by_contra hne
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (norm_pos_iff.mpr (sub_ne_zero.mpr (Ne.symm hne)))
  have hbound : (⋃ n, K n) ⊆ {x | ‖Φ - J x‖ ≤ 2 * ‖y - x‖ + tol k} := by
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    let m := max n k
    obtain ⟨f, hf, hfx⟩ := ht m (P m).1 x (hK (le_max_left n k) hn)
    have hfy : Φ f.val ≤ f.val y := by
      refine realize_test hy _ (n := m + 1) fun j hj ↦ ha' j _ f ?_
      exact (hP hj).2 (Finset.mem_union_left _ hf)
    refine hfx.le.trans (add_le_add (mul_le_mul_of_nonneg_left ?_ zero_le_two)
      (tol_antitone (le_max_right n k)))
    calc
      Φ f.val - f.val x ≤ f.val y - f.val x := sub_le_sub_right hfy _
      _ = f.val (y - x) := (map_sub _ _ _).symm
      _ ≤ ‖f.val (y - x)‖ := le_abs_self _
      _ ≤ ‖y - x‖ := by simpa only [one_mul] using f.val.le_of_opNorm_le f.property (y - x)
  have hz : ‖Φ - J y‖ ≤ 2 * ‖y - y‖ + tol k := closure_minimal hbound
    (isClosed_le (continuous_const.sub J.continuous).norm
      ((continuous_const.mul (continuous_const.sub continuous_id).norm).add continuous_const)) hy'
  rw [sub_self, norm_zero, mul_zero, zero_add] at hz
  exact hk.not_ge hz

end TopologyByExample.Banach
