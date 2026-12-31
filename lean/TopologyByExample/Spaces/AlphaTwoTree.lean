/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAlphaTree
public import TopologyByExample.Theorems.AlphaTwoBisequential
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Order.Filter.Finite
import Mathlib.Data.Finset.Powerset

/-!
# Bisequentiality of the tree of increasing words

An ultrafilter at the root chooses an infinite binary string by its
coordinate decisions. For a decreasing family of tests take the words
agreeing with longer initial segments, having a large entry and missing
the chosen branch. A sequence passing these tests meets each branch
finitely, hence is eventually in every root neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.Alpha.Tree

private def test (x : Set ℕ) (n : ℕ) : Set (Finset ℕ) :=
  {d | d ∉ branch x ∧ (∃ k ∈ d, n ≤ k) ∧ ∀ j < n, j ∈ d ↔ j ∈ x}

private theorem anti (x : Set ℕ) : Antitone (test x) :=
  fun _ _ h _ ⟨hd, ⟨k, hk, he⟩, ha⟩ ↦ ⟨hd, ⟨k, hk, h.trans he⟩,
    fun j hj ↦ ha j (hj.trans_le h)⟩

private theorem passes {x : Set ℕ} {s : ℕ → Finset ℕ} (hs : ∀ n, s n ∈ test x n) :
    Admissible (range s) := by
  intro y
  by_cases he : y = x
  · subst y
    refine finite_empty.subset ?_
    rintro _ ⟨⟨n, rfl⟩, h⟩
    exact ((hs n).1 h).elim
  obtain ⟨j, hj⟩ : ∃ j, ¬ (j ∈ y ↔ j ∈ x) := not_forall.mp fun h ↦ he (Set.ext h)
  refine ((finite_Iic j).image s).subset ?_
  rintro _ ⟨⟨n, rfl⟩, h⟩
  refine ⟨n, mem_Iic.mpr (le_of_not_gt fun hn ↦ ?_), rfl⟩
  obtain ⟨k, hk, hnk⟩ := (hs n).2.1
  exact hj ((h k hk j (hn.le.trans hnk)).symm.trans ((hs n).2.2 j hn))

private theorem test_inside (x : Set ℕ) {U : Set (Finset ℕ)}
    (hu : U ∈ @nhds _ tree ∅) : ∃ n, test x n ⊆ U := by
  by_contra! h
  choose s hs hn using fun n ↦ not_subset.mp (h n)
  have hf := (converges_iff _).mpr (passes hs) U hu
  have hc : (range s).Finite := hf.subset (by
    rintro _ ⟨n, rfl⟩
    exact ⟨mem_range_self n, hn n⟩)
  obtain ⟨m, hm⟩ := (hc.biUnion fun d _ ↦ d.finite_toSet).bddAbove
  obtain ⟨k, hk, he⟩ := (hs (m + 1)).2.1
  exact Nat.not_succ_le_self m (he.trans (hm (mem_iUnion₂.mpr ⟨_, mem_range_self _, hk⟩)))

/-- A free ultrafilter approaching the root chooses one branch to avoid.
The other branches are excluded by finite coordinate tests. -/
theorem bisequential : Bisequential Point := by
  let := tree
  change @Bisequential (Finset ℕ) tree
  intro r p hp
  by_cases hr : {r} ∈ p
  · exact ⟨fun _ ↦ {r}, fun _ ↦ hr, antitone_const, fun U hu ↦
      ⟨0, singleton_subset_iff.mpr (mem_of_mem_nhds hu)⟩⟩
  have hr' : r = ∅ := by
    by_contra he
    have ho : IsOpen {r} := fun h ↦ (he (mem_singleton_iff.mp h).symm).elim
    exact hr (hp (ho.mem_nhds rfl))
  subst r
  let x := {j : ℕ | {d : Finset ℕ | j ∈ d} ∈ p}
  refine ⟨test x, fun n ↦ ?_, anti x, fun _ hu ↦ test_inside x hu⟩
  have hn : ({∅} : Set (Finset ℕ))ᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.mpr hr
  have hv : IsOpen (insert (∅ : Finset ℕ) (branch x)ᶜ) := by
    intro _ A ha
    exact (ha x).subset fun d hd ↦ ⟨hd.1, by_contra fun h ↦ hd.2 (.inr h)⟩
  let F := (Finset.range n).powerset
  have hf : IsOpen (insert (∅ : Finset ℕ) (F : Set (Finset ℕ))ᶜ) := by
    intro _ A _
    exact F.finite_toSet.subset fun d hd ↦ by_contra fun h ↦ hd.2 (.inr h)
  have he : ∀ᶠ d in p.toFilter, ∀ j < n, j ∈ d ↔ j ∈ x := by
    refine (eventually_all_finite (finite_Iio n)
      (p := fun j d ↦ j ∈ d ↔ j ∈ x)).mpr ?_
    intro j _
    by_cases hj : j ∈ x
    · exact (show ∀ᶠ d in p.toFilter, j ∈ d from hj).mono fun _ h ↦ iff_of_true h hj
    have h : ∀ᶠ d in p.toFilter, j ∉ d := Ultrafilter.compl_mem_iff_notMem.mpr hj
    exact h.mono fun _ h' ↦ iff_of_false h' hj
  filter_upwards [hn, hp (hv.mem_nhds (mem_insert _ _)),
    hp (hf.mem_nhds (mem_insert _ _)), he] with d hd hv' hf' he'
  refine ⟨(mem_insert_iff.mp hv').resolve_left hd, ?_, he'⟩
  by_contra! h
  exact (mem_insert_iff.mp hf').resolve_left hd
    (Finset.mem_powerset.mpr fun k hk ↦ Finset.mem_range.mpr (h k hk))

end TopologyByExample.Alpha.Tree
