/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NegativeSplit.Base
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The negative splitting topology is not pseudoradial

An infinite set of natural numbers has two almost disjoint coordinate sets
each meeting it infinitely often. At a nonprincipal point at least one of
the two tests must be negative. This excludes convergence, even though
positive coordinate tests are no longer open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.NegativeSplit

open SplitCompactum

private theorem two_tests {B : Set ℕ} (hB : B.Infinite) :
    ∃ i j, (B ∩ coord i).Infinite ∧ (B ∩ coord j).Infinite ∧
      (coord j ∩ coord i).Finite := by
  obtain ⟨i, hi, hmin⟩ := (WellOrderingRel.isWellOrder (α := Set ℕ)).wf.has_min
    {i | Splits B (coord i)} (splits hB)
  obtain ⟨j, hj, hk⟩ := splits hi.2
  have hj' : (B ∩ coord j).Infinite := by
    apply hj.mono
    exact fun _ hx ↦ ⟨hx.1.1, hx.2⟩
  have hk' : (B \ coord j).Infinite := by
    apply hk.mono
    exact fun _ hx ↦ ⟨hx.1.1, hx.2⟩
  have hl : WellOrderingRel i j := by
    rcases trichotomous_of WellOrderingRel i j with h | rfl | h
    · exact h
    · exact (hj (finite_empty.subset fun _ hx ↦ (hx.1.2 hx.2).elim)).elim
    · exact (hmin j ⟨hj', hk'⟩ h).elim
  refine ⟨i, j, hi.1, hj', (nested hl).resolve_right fun hf ↦ ?_⟩
  exact hj (hf.subset fun _ hx ↦ ⟨hx.2, hx.1.2⟩)

private theorem incompatible {x : Point} (hx : x ∉ range SplitCompactum.principal) {i j : Set ℕ}
    (h : (coord j ∩ coord i).Finite) (hi : test i x = true) (hj : test j x = true) :
    False := by
  obtain ⟨_, u, rfl⟩ := x
  have hu : coord j ∩ coord i ∈ u :=
    inter_mem ((record_true u j).mp hj) ((record_true u i).mp hi)
  obtain ⟨n, _, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem h hu
  exact hx ⟨n, rfl⟩

private theorem injective_nat : Function.Injective nat :=
  fun _ _ he ↦ principal_injective (congrArg Space.val he)

/-- A set converging in the negative splitting topology contains only
finitely many of the isolated natural points. -/
theorem finite_nat {x : Space} {s : Set Space} (h : Alpha.Converges x s) :
    (s ∩ range nat).Finite := by
  by_cases hx : x ∈ range nat
  · obtain ⟨n, rfl⟩ := hx
    have hf := h _ ((open_nat n).mem_nhds (mem_singleton _))
    refine (hf.insert (nat n)).subset fun y hy ↦ ?_
    rcases eq_or_ne y (nat n) with he | he
    · exact Or.inl he
    · exact Or.inr ⟨hy.1, he⟩
  rw [← image_preimage_eq_inter_range]
  apply Set.Finite.image
  by_contra hB
  have hit {i : Set ℕ} (hi : (nat ⁻¹' s ∩ coord i).Infinite) : test i x.val = true := by
    by_contra hn
    have hf := (h _ ((open_miss i).mem_nhds hn)).preimage injective_nat.injOn
    exact hi (hf.subset fun n h ↦ ⟨h.1, fun k ↦ k ((test_principal i n).mpr h.2)⟩)
  obtain ⟨i, j, hi, hj, hf⟩ := two_tests hB
  exact incompatible (off hx) hf (hit hi) (hit hj)

private theorem seqClosed : IsSeqClosed (range nat) := by
  intro u x hu ht
  have h : Alpha.Converges x (range u) := by
    intro U hU
    have hf : (u ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht hU)
    refine (hf.image u).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, hk, rfl⟩
  have hs : range u ⊆ range nat := by
    rintro _ ⟨n, rfl⟩
    exact hu n
  have hf := finite_nat h
  rw [inter_eq_self_of_subset_left hs] at hf
  let i := nat ⁻¹' range u
  have hi : i.Finite := hf.preimage injective_nat.injOn
  by_contra hx
  have hm : x ∈ miss i := by
    intro hp
    exact incompatible (off hx) (by rw [coord_finite hi]; exact hi.inter_of_left _) hp hp
  obtain ⟨k, hk⟩ := (ht.eventually ((open_miss i).eventually_mem hm)).exists
  obtain ⟨n, hn⟩ := hu k
  have hn' : n ∈ coord i := by
    rw [coord_finite hi]
    exact ⟨k, hn.symm⟩
  rw [← hn] at hk
  exact hk ((test_principal i n).mpr hn')

/-- The dense set of natural points is radially closed and proper. -/
theorem not_pseudo : ¬RadialMore.Pseudo Space := by
  intro h
  have hc : IsClosed (range nat) := by
    apply h.out
    intro S hne ord hw hs x ht
    have := ((countable_range nat).mono hs).to_subtype
    obtain ⟨s, hs'⟩ := exists_seq_tendsto (atTop : Filter S)
    exact seqClosed (fun n ↦ hs (s n).property) (ht.comp hs')
  let y : Space := ⟨⟨record (hyperfilter ℕ), mem_range_self _⟩⟩
  obtain ⟨n, he⟩ := hc.closure_subset (dense y)
  have hn : test {n} (SplitCompactum.principal n) = true :=
    (test_principal _ _).mpr (by rw [coord_finite (finite_singleton _)]; exact mem_singleton _)
  have htrue : record (hyperfilter ℕ) {n} = true :=
    (congrArg (fun p : Space ↦ test {n} p.val) he).symm.trans hn
  rw [record_true, coord_finite (finite_singleton _)] at htrue
  exact (finite_singleton n).notMem_hyperfilter htrue

end TopologyByExample.NegativeSplit
