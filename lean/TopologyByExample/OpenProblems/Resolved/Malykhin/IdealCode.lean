/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Internal
public import TopologyByExample.OpenProblems.Resolved.Malykhin.Stronger
public import TopologyByExample.Forcing.Principles.Coding

/-!
# Coding an ideal in the universe of sets

Code each subset of the natural numbers as a set of finite ordinals.
For a downward closed ideal, positivity means precisely that the
corresponding set does not belong to the ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Set UniverseCode MillerBridge
open OpenProblems.Resolved.FrechetGroups

namespace Coding

variable {I D C : Set (Set ℕ)} {f : ℕ → ℕ → ℕ} {A : Set ℕ} {P : ZFSet.{0} → Prop}

/-- Code a family of sets of numbers. -/
abbrev family (I : Set (Set ℕ)) := R.subsetCode I

theorem real_union (A B : Set ℕ) : R.enc A ∪ R.enc B = R.enc (A ∪ B) := by
  ext x
  rw [ZFSet.mem_union]
  change x ∈ nat.subsetCode A ∨ x ∈ nat.subsetCode B ↔ x ∈ nat.subsetCode (A ∪ B)
  rw [nat.mem_subsetCode, nat.mem_subsetCode, nat.mem_subsetCode]
  exact (show x ∈ nat.enc '' A ∨ x ∈ nat.enc '' B ↔ x ∈ nat.enc '' (A ∪ B) by
    rw [image_union, mem_union])

theorem real_univ : R.enc univ = ZFSet.omega := by
  ext x
  change x ∈ nat.subsetCode univ ↔ _
  simp only [nat.mem_subsetCode, mem_univ, true_and, nat.mem_iff]

theorem real_lt (n : ℕ) : R.enc {i | i < n} = nat.enc n := by
  ext x
  change x ∈ nat.subsetCode _ ↔ x ∈ zfNat n
  rw [nat.mem_subsetCode, mem_zfNat_nat_iff]
  exact exists_congr fun i ↦ and_congr_right fun _ ↦ eq_comm

theorem often (he : ∀ k, P (nat.enc k) ↔ k ∈ A) : Often P ↔ A.Infinite := by
  have h : {k | P (nat.enc k)} = A := Set.ext he
  exact nat_often_iff.trans (by rw [h])

theorem not_often (he : ∀ k, P (nat.enc k) ↔ k ∈ A) : (¬ Often P) ↔ A.Finite := by
  rw [often he, Set.Infinite, not_not]

theorem ideal (h : StrongObstruction I D C f) : IdealIn U (family I) := by
  refine ⟨R.subsetCode_subset I, ?_, nat.all_iff.mpr fun n ↦ ?_, ?_, ?_⟩
  · exact fun hm ↦ h.proper (R.enc_mem.mp (real_univ.symm ▸ hm))
  · rw [← real_lt]
    exact R.enc_mem.mpr (h.small _ (finite_lt_nat n))
  · intro X hx Y _ hy
    obtain ⟨A, ha, rfl⟩ := R.mem_subsetCode.mp hx
    obtain ⟨B, rfl⟩ := (R.mem_iff _).mp
      (mem_powersetIn_univ.mpr (hy.trans (nat.subsetCode_subset A)))
    exact R.enc_mem.mpr (h.lower A ha B (subset_iff.mp hy))
  · intro X hx Y hy
    obtain ⟨A, ha, rfl⟩ := R.mem_subsetCode.mp hx
    obtain ⟨B, hb, rfl⟩ := R.mem_subsetCode.mp hy
    rw [real_union]
    exact R.enc_mem.mpr (h.union A ha B hb)

theorem positive (h : StrongObstruction I D C f) (he : ∀ k, P (nat.enc k) ↔ k ∈ A) :
    Positive (family I) P ↔ A ∉ I := by
  apply not_congr
  constructor
  · rintro ⟨Y, hy, hp⟩
    obtain ⟨B, hb, rfl⟩ := R.mem_subsetCode.mp hy
    exact h.lower B hb A fun k hk ↦ nat.enc_mem.mp (hp _ (nat.mem k) ((he k).mpr hk))
  · exact fun ha ↦ ⟨_, R.enc_mem.mpr ha, nat.all_iff.mpr fun k hk ↦
      nat.enc_mem.mpr ((he k).mp hk)⟩

end Coding

end TopologyByExample.Forcing.Malykhin
