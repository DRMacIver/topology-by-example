/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstHitFunctions
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A sparse family of supports obstructs α₁.₅

Choose successively larger thresholds among rows almost contained in an
amalgam. Sparsity furnishes a point at which infinitely many of its
members take values at least one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.FirstHit

variable {X : Type*} [TopologicalSpace X] (c : C(X, ℕ → Bool))

private theorem thin {I : Set ℕ} (hI : I.Infinite) (b : ℕ → ℕ) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ i, a i ∈ I ∧ b (a i) < a (i + 1) := by
  choose t ht hle using fun k ↦ hI.exists_gt (max k (b k))
  let a (i : ℕ) : ℕ := Nat.rec (motive := fun _ ↦ ℕ) (t 0) (fun _ k ↦ t k) i
  refine ⟨a, strictMono_nat_of_lt_succ fun i ↦ (lt_of_le_of_lt (le_max_left _ _) (hle (a i))),
    fun i ↦ ⟨?_, lt_of_le_of_lt (le_max_right _ _) (hle (a i))⟩⟩
  cases i
  · exact ht 0
  · exact ht _

private theorem bound (hs : ∀ m, ∃ x, support c x = {m})
    (A : Set (PointwiseFunctionSpace X ℝ)) (n : ℕ) :
    ∃ b : ℕ, (row c n \ A).Finite → ∀ m > b, test c n m ∈ A := by
  by_cases h : (row c n \ A).Finite
  · obtain ⟨b, hb⟩ := (h.preimage (injective c hs n).injOn).bddAbove
    refine ⟨max n b, fun _ m hm ↦ ?_⟩
    by_contra hn
    exact (not_le_of_gt ((max_lt_iff.mp hm).2)) (hb (a := m)
      ⟨⟨m, (max_lt_iff.mp hm).1, rfl⟩, hn⟩)
  · exact ⟨0, fun hh ↦ (h hh).elim⟩

private theorem next_hit {x : X} (hx : (support c x).Infinite) (n : ℕ) :
    ∃ m > n, x ∈ event c n m := by
  classical
  have h : ∃ m, m ∈ support c x ∧ n < m := hx.exists_gt n
  obtain ⟨hm, hn⟩ := Nat.find_spec h
  exact ⟨_, hn, (mem_event c).mpr ⟨hm, fun k hk hkm ↦
    (Nat.find_min' h ⟨hk, hkm.1⟩).not_gt hkm.2⟩⟩

/-- Infinitely many skipped intervals along every scale of thresholds
contradict α₁.₅ for pointwise convergence. -/
theorem not_half (hs : ∀ m, ∃ x, support c x = {m})
    (hsparse : ∀ a : ℕ → ℕ, StrictMono a → ∃ x, (support c x).Infinite ∧
      {i | ∀ k ∈ support c x, ¬ (a i < k ∧ k < a (i + 1))}.Infinite) :
    ¬ Alpha.Space .half (PointwiseFunctionSpace X ℝ) := by
  intro halpha
  have hr (n : ℕ) : (row c n).Countable ∧ (row c n).Infinite ∧
      Alpha.Converges (blank X) (row c n) :=
    ⟨(to_countable _).image _, infinite c hs n, converges c n⟩
  obtain ⟨A, -, -, -, hconv, hcap⟩ :=
    halpha.out (blank X) (row c) hr (fun _ ↦ disjoint c hs)
  choose b hb using bound c hs A
  change {n | (row c n \ A).Finite}.Infinite at hcap
  obtain ⟨a, ha, hthin⟩ := thin hcap b
  obtain ⟨x, hx, hi⟩ := hsparse a ha
  choose m hm hhit using fun i ↦ next_hit c hx (a i)
  let f i := test c (a i) (m i)
  have hf : Injective f := fun _ _ e ↦ ha.injective (distinguish c hs e).1
  let U := {g : PointwiseFunctionSpace X ℝ | g.toFun x < 1}
  have hu : U ∈ 𝓝 (blank X) :=
    ((continuous_apply x).comp PointwiseFunctionSpace.isEmbedding_toFun.continuous).continuousAt
      (gt_mem_nhds (show (blank X).toFun x < 1 from zero_lt_one))
  refine (hi.image hf.injOn) ((hconv U hu).subset ?_)
  rintro _ ⟨i, hi, rfl⟩
  have he := (mem_event c).mp (hhit i)
  refine ⟨hb (a i) (hthin i).1 (m i) ((hthin i).2.trans_le ?_), ?_⟩
  · exact le_of_not_gt fun h ↦ hi _ he.1 ⟨hm i, h⟩
  · change ¬ (test c (a i) (m i)).toFun x < 1
    rw [hit c (hhit i)]
    exact not_lt.mpr (label_ge _ _)

end TopologyByExample.FirstHit
