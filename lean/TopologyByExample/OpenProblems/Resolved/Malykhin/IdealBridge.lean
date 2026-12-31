/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.IdealFamilies

/-!
# The ideal dichotomy in ordinary sets

The operation on two numbers is coded by its graph. Reading each
relation on the finite ordinals suffices to test largeness and to apply
the covering requirement in the universe of sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Set UniverseCode MillerBridge
open OpenProblems.Resolved.FrechetGroups

namespace Coding

variable {I D C : Set (Set ℕ)} {f : ℕ → ℕ → ℕ}

/-- The graph of a binary operation on the natural numbers. -/
def operation (f : ℕ → ℕ → ℕ) := (nat.pairs nat).graph nat (Function.uncurry f)

theorem mem_operation {a b z : ℕ} :
    ZFSet.pair (ZFSet.pair (nat.enc a) (nat.enc b)) (nat.enc z) ∈ operation f ↔ f a b = z :=
  (nat.pairs nat).pair_mem_graph nat (a := (a, b))

theorem covers (h : StrongObstruction I D C f) :
    CoversIn U (family I) (family C) (operation f) := by
  intro T _ ht
  let Q := fun i a b ↦ ZFSet.pair (nat.enc i) (ZFSet.pair (nat.enc a) (nat.enc b)) ∈ T
  have hq (i a b) : Q i a b ∨ Q i a (f a b) :=
    ht _ (nat.mem i) _ (nat.mem a) _ (nat.mem b) _ (nat.mem (f a b))
      (mem_operation.mpr rfl)
  obtain ⟨c, hc, he⟩ := h.cover Q hq
  refine ⟨_, R.enc_mem.mpr hc, nat.all_iff.mpr fun i ↦ nat.all_iff.mpr fun m ↦ ?_⟩
  refine (positive h (A := {a | ∃ b ∈ c, m < b ∧ Q i a b}) fun a ↦ ?_).mpr (he i m)
  exact nat.ex_subset_iff.trans (exists_congr fun _ ↦
    and_congr_right fun _ ↦ and_congr nat_mem_nat Iff.rfl)

theorem internal (h : StrongObstruction I D C f) :
    ObstructionIn U (family I) (family D) (family C) (operation f) := by
  refine ⟨ideal h, tested h, R.subsetCode_subset D, R.subsetCode_subset C,
    (nat.pairs nat).isFunc_graph nat _, splits h, covers h, ?_, ?_⟩
  · refine R.all_subset_iff.mpr fun c hc ↦ R.all_subset_iff.mpr fun d hd ↦ ?_
    exact (not_often (A := c ∩ d) fun _ ↦ and_congr nat.enc_mem nat.enc_mem).mpr
      (h.orthogonal c hc d hd)
  · refine R.all_iff.mpr fun A ↦ ?_
    rcases h.extract A with ⟨d, hd, he⟩ | ⟨E, he, ht⟩
    · refine .inl ⟨_, R.enc_mem.mpr hd, nat.all_subset_iff.mpr fun a ha ↦
        nat.all_iff.mpr fun b ↦ nat.all_iff.mpr fun z hz ↦ ?_⟩
      obtain rfl := mem_operation.mp hz
      exact (he a ha b).imp nat.enc_mem.mpr nat.enc_mem.mpr
    · refine .inr ⟨rows E, mem_univ _, nat.all_iff.mpr fun i ↦ ?_,
        R.all_subset_iff.mpr fun d hd ↦ ?_⟩
      · exact ⟨(often (A := E i) fun _ ↦ mem_rows).mpr (he i).2,
          nat.all_iff.mpr fun k hk ↦ nat.enc_mem.mpr ((he i).1 (mem_rows.mp hk))⟩
      · obtain ⟨i, hi⟩ := ht d hd
        exact ⟨_, nat.mem i, (not_often (A := E i ∩ d) fun _ ↦
          and_congr mem_rows nat.enc_mem).mpr hi⟩

end Coding

/-- The first-order statement in the universe rules out every ordinary
obstruction. -/
theorem external_dichotomy (h : DichotomyIn (Set.univ : Set ZFSet.{0})) :
    OpenProblems.Resolved.FrechetGroups.StrongDichotomy := by
  intro I D C f hf
  exact h _ (mem_univ _) _ (mem_univ _) _ (mem_univ _) _ (mem_univ _) (Coding.internal hf)

end TopologyByExample.Forcing.Malykhin
