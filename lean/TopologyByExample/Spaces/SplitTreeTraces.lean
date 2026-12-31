/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Spaces.PsiDiscreteCovers
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.Pracompactness

/-!
# A family space of branches and thin sets

Take the traces of the branches of the binary tree, coded by even integers.
Add all sets containing the odds and meeting each branch in a finite set.
These extra traces supply cluster points for sequences escaping the branches.
Each branch still gives a clopen set of its own.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function
open TopologyByExample.PsiSpace TopologyByExample.StoneCechNaturals

namespace TopologyByExample.SplitTreeTraces

/-- A code for a finite initial segment of a branch, leaving the odds free. -/
noncomputable def code (b : ℕ → Bool) (n : ℕ) := 2 * branchCode b n

/-- The even integers coding the initial segments of a branch. -/
noncomputable def branch (b : ℕ → Bool) : Set ℕ := range (code b)

/-- The common part of the extra traces. -/
def odds : Set ℕ := range fun n : ℕ ↦ 2 * n + 1

/-- A thin set meets each branch in only finitely many nodes. -/
def Thin (D : Set ℕ) : Prop := ∀ b, (D ∩ branch b).Finite

/-- Branches and thin sets containing all odd integers. -/
noncomputable def family : Set (Set ℕ) := range branch ∪ {D | odds ⊆ D ∧ Thin D}

/-- The family space on these traces. -/
abbrev Space := PsiSpace family

/-- The trace associated with a branch. -/
noncomputable def trace (b : ℕ → Bool) : family := ⟨branch b, Or.inl ⟨b, rfl⟩⟩

theorem thin_odds : Thin odds := by
  intro b
  apply finite_empty.subset
  rintro _ ⟨⟨m, rfl⟩, n, h⟩
  change 2 * branchCode b n = 2 * m + 1 at h
  omega

theorem thin_union_odds {D : Set ℕ} (hD : Thin D) : D ∪ odds ∈ family := by
  refine Or.inr ⟨subset_union_right, fun b ↦ ?_⟩
  rw [union_inter_distrib_right]
  exact (hD b).union (thin_odds b)

theorem infinite_branch (b : ℕ → Bool) : (branch b).Infinite := by
  apply infinite_range_of_injective
  intro i j hij
  exact branchCode_injective b (Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) hij)

theorem infinite_trace (D : Set ℕ) (h : D ∈ family) : D.Infinite := by
  rcases h with ⟨b, rfl⟩ | ⟨ho, -⟩
  · exact infinite_branch b
  · refine Infinite.mono ho (infinite_range_of_injective ?_)
    intro i j hij
    change 2 * i + 1 = 2 * j + 1 at hij
    omega

/-- The first two isolated points are distinct. -/
theorem nontrivial : Nontrivial Space := ⟨nat 0, nat 1, by simp⟩

theorem separable : TopologicalSpace.SeparableSpace Space :=
  PsiSpace.separableSpace infinite_trace

theorem finite_branch_inter {a b : ℕ → Bool} (h : a ≠ b) :
    (branch a ∩ branch b).Finite := by
  refine ((finite_range_branchCode_inter h).image (fun n : ℕ ↦ 2 * n)).subset ?_
  rintro _ ⟨⟨i, rfl⟩, j, hj⟩
  exact ⟨branchCode a i, ⟨mem_range_self i, j,
    Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) hj⟩, rfl⟩

/-- Each branch, with its own limit, is clopen even in the presence of the thin traces. -/
theorem clopen_branch (b : ℕ → Bool) : IsClopen (basic (trace b) ∅) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr ?_), isOpen_basic _ _⟩
  intro A hA
  have hne : A ≠ trace b := fun e ↦ hA (inr_mem_basic_iff.mpr e)
  have hi : (A.val ∩ branch b).Finite := by
    rcases A with ⟨D, ⟨a, rfl⟩ | ⟨-, h⟩⟩
    · exact finite_branch_inter (fun e ↦ hne (Subtype.ext (congrArg branch e)))
    · exact h b
  refine hi.subset fun n hn ↦ ⟨hn.1, ?_⟩
  have hx : nat n ∈ basic (trace b) ∅ := by simpa using hn.2
  exact (inl_mem_basic_iff.mp hx).1

theorem not_countablyManyClopenSets : ¬CountablyManyClopenSets Space := by
  intro h
  let f (b : ℕ → Bool) : {U : Set Space | IsClopen U} := ⟨_, clopen_branch b⟩
  have hf : Injective f := by
    intro a b e
    have he : basic (trace a) ∅ = basic (trace b) ∅ := congrArg Subtype.val e
    have ht : trace a = trace b := inr_mem_basic_iff.mp (he ▸ mem_basic (trace a) ∅)
    have hi : branch a = branch b := congrArg Subtype.val ht
    by_contra hab
    exact infinite_branch a ((finite_branch_inter hab).subset fun _ hn ↦ ⟨hn, hi ▸ hn⟩)
  have : Uncountable (ℕ → Bool) := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa using Cardinal.cantor Cardinal.aleph0
  exact not_countable (α := ℕ → Bool) hf.countable

/-- Each sequence of naturals visits a compact basic neighbourhood frequently. -/
theorem countablyPracompact : CountablyPracompactSpace Space := by
  refine ⟨range nat, PsiSpace.denseRange_nat infinite_trace, ?_⟩
  intro u hu
  choose a ha using hu
  suffices ∃ D : family, ∃ᶠ n in atTop, a n ∈ D.val by
    obtain ⟨D, hD⟩ := this
    have hf : ∃ᶠ n in atTop, u n ∈ basic D ∅ := by
      refine hD.mono fun n hn ↦ ?_
      rw [← ha n]
      exact inl_mem_basic_iff.mpr ⟨hn, Finset.notMem_empty _⟩
    obtain ⟨x, -, hx⟩ := (isCompact_basic D ∅).exists_mapClusterPt_of_frequently hf
    exact ⟨x, hx⟩
  by_cases h : Thin (range a)
  · exact ⟨⟨_, thin_union_odds h⟩, Frequently.of_forall fun n ↦ Or.inl (mem_range_self n)⟩
  obtain ⟨b, hb⟩ := not_forall.mp h
  refine ⟨trace b, fun hn ↦ ?_⟩
  obtain ⟨k, hk⟩ := eventually_atTop.1 hn
  refine hb (((finite_Iio k).image a).subset ?_)
  rintro _ ⟨⟨n, rfl⟩, hm⟩
  exact ⟨n, not_le.mp (fun hkn ↦ hk n hkn hm), rfl⟩

end TopologyByExample.SplitTreeTraces
