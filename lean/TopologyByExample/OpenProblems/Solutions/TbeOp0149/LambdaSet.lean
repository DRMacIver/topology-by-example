/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0149.Gap
public import TopologyByExample.OpenProblems.Solutions.TbeOp0149.Fusion

/-!
# An uncountable tail-saturated `λ′`-set without eventually constant members

From an uncountable family of binary sequences with the `λ′` covering property, each with
infinitely many zeros and ones, we pass to its saturation under tail equivalence. The covering
property survives: prefix replacements are continuous and change a sequence only within its
tail-equivalence class.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

/-- A set satisfying all hypotheses of the matching theorem, and uncountable. -/
theorem exists_good_set :
    ∃ Y : Set Cantor, TailSaturated Y ∧ NoEventuallyConst Y ∧ LambdaPrime Y ∧ ¬ Y.Countable := by
  classical
  obtain ⟨a, ha, hinf, hlam⟩ := exists_lambdaPrime
  let Y : Set Cantor := {x | ∃ α, TailEq x (a α)}
  refine ⟨Y, fun x y hxy ⟨α, hx⟩ ↦ ⟨α, hxy.symm.trans hx⟩, ?_, ?_, ?_⟩
  · rintro x ⟨α, m, n, hmn⟩ b N
    have hb : {i | a α i = b}.Infinite := by
      cases b
      · exact (hinf α).2
      · exact (hinf α).1
    obtain ⟨j, hj, hjb⟩ := hb.exists_gt (n + N)
    refine ⟨m + (j - n), by omega, ?_⟩
    rw [hmn, show n + (j - n) = j by omega]
    exact hj
  · intro C hC
    -- the saturation of `C`
    let S := {y | ∃ z ∈ C, TailEq y z}
    have hS : S.Countable := by
      have : S = ⋃ z ∈ C, {y | TailEq y z} := by ext; simp [S]
      rw [this]
      exact hC.biUnion fun z _ ↦ countable_tailClass z
    obtain ⟨K, hKc, hKd, hKa⟩ := hlam S hS
    let F : ℕ × ℕ × ℕ × evZero → Set Cantor := fun q ↦
      repl q.2.1 q.2.2.2.val q.2.2.1 '' K q.1
    let 𝒦 : Set (Set Cantor) := insert ∅ (range F ∪ (fun x ↦ {x}) '' (S \ C))
    have h𝒦c : 𝒦.Countable := by
      have : Countable evZero := (countable_tailClass _).to_subtype
      exact ((countable_range F).union ((hS.mono sdiff_subset).image _)).insert _
    have h𝒦 : ∀ U ∈ 𝒦, IsClosed U ∧ Disjoint U C := by
      rintro U (rfl | ⟨q, rfl⟩ | ⟨x, hx, rfl⟩)
      · exact ⟨isClosed_empty, empty_disjoint _⟩
      · refine ⟨((hKc q.1).isCompact.image (continuous_repl _ _ _)).isClosed, ?_⟩
        refine disjoint_left.2 ?_
        rintro _ ⟨y, hy, rfl⟩ hC'
        exact disjoint_left.1 (hKd q.1) hy ⟨_, hC', (tailEq_repl _ _ _ _).symm⟩
      · exact ⟨isClosed_singleton, disjoint_singleton_left.2 hx.2⟩
    obtain ⟨Kn, hKn⟩ := h𝒦c.exists_eq_range (insert_nonempty _ _)
    have hmem (j : ℕ) : Kn j ∈ 𝒦 := hKn ▸ mem_range_self j
    refine ⟨Kn, fun j ↦ (h𝒦 _ (hmem j)).1, fun j ↦ (h𝒦 _ (hmem j)).2, ?_⟩
    rintro x ⟨α, m, n, hmn⟩ hxC
    suffices ∃ U ∈ 𝒦, x ∈ U by
      obtain ⟨U, hU, hxU⟩ := this
      rw [hKn] at hU
      obtain ⟨j, rfl⟩ := hU
      exact ⟨j, hxU⟩
    by_cases hxS : x ∈ S
    · exact ⟨{x}, Or.inr (Or.inr ⟨x, ⟨hxS, hxC⟩, rfl⟩), rfl⟩
    · have haS : a α ∉ S := by
        rintro ⟨z, hz, haz⟩
        exact hxS ⟨z, hz, TailEq.trans (show TailEq x (a α) from ⟨m, n, hmn⟩) haz⟩
      obtain ⟨j, hj⟩ := hKa α haS
      let t : Cantor := fun i ↦ if i < m then x i else false
      have ht : t ∈ evZero := ⟨m, m, fun k ↦ by simp [t]⟩
      refine ⟨F (j, n, m, ⟨t, ht⟩), Or.inr (Or.inl ⟨_, rfl⟩), a α, hj, ?_⟩
      funext i
      change (if i < m then t i else a α (i - m + n)) = x i
      by_cases hi : i < m
      · simp [hi, t]
      · rw [ite_eq_right_of_eq_false _ _ (eq_false hi),
          show i - m + n = n + (i - m) by omega, ← hmn,
          show m + (i - m) = i by omega]
  · intro hY
    have : (range a).Countable := hY.mono (by rintro _ ⟨α, rfl⟩; exact ⟨α, TailEq.refl _⟩)
    have hc : Countable OmegaOne := by
      have := this.to_subtype
      exact Function.Injective.countable (f := rangeFactorization a)
        fun x y h ↦ ha (congrArg Subtype.val h)
    exact not_countable hc

end TopologyByExample.OpenProblems.Solutions.TbeOp0149
