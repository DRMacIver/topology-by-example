/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.DeltaSetSpace

/-!
# Franklin's compactum is a Δ-space of finite rank

Once infinity has been excluded, adding a tail of the isolated points
gives an open set. The derivatives successively remove the isolated
points, the almost disjoint family and the point at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FranklinCompact

/-- The third Cantor–Bendixson derivative is empty. -/
theorem finiteRank : FiniteCantorBendixsonRankSpace Space := by
  let D := cbDerivedSet (univ : Set Space)
  have hn (n : ℕ) : OnePoint.some (Psi.nat n) ∉ D := by
    have ho := OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_singleton_nat n)
    rw [image_singleton] at ho
    intro h
    obtain ⟨_, h1, _, h2⟩ := mem_closure_iff.mp h.2 _ ho rfl
    exact h2 h1
  have ha (a : madFamily) : OnePoint.some (Psi.mad a) ∉ cbDerivedSet D := by
    intro h
    have ho := OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_nhdSet a finite_empty)
    obtain ⟨_, ⟨p, hp, rfl⟩, hd, he⟩ := mem_closure_iff.mp h.2 _ ho
      ⟨Psi.mad a, Or.inl rfl, rfl⟩
    rcases hp with (rfl | ⟨n, _, rfl⟩)
    · exact he rfl
    exact hn n hd
  have hi {x : Space} (h : x ∈ cbDerivedSet D) : x = OnePoint.infty := by
    rcases x with _ | (n | a)
    · rfl
    · exact (hn n h.1).elim
    exact (ha a h).elim
  refine ⟨3, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  change x ∈ cbDerivedSet (cbDerivedSet D) at hx
  obtain ⟨y, _, hy, hne⟩ := mem_closure_iff.mp hx.2 _ isOpen_univ (mem_univ _)
  exact hne ((hi hy).trans (hi hx.1).symm)

/-- Beyond the last term containing infinity it suffices to add a tail of the naturals. -/
theorem deltaSet : DeltaSetSpace Space := by
  classical
  intro H hm he
  let T (n : ℕ) := (fun k ↦ (OnePoint.some (Psi.nat k) : Space)) '' Ici n
  let U (n : ℕ) := if OnePoint.infty ∈ H n then univ else H n ∪ T n
  refine ⟨U, fun n ↦ ?_, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · unfold U
    split
    · exact ⟨isOpen_univ, subset_univ _⟩
    rename_i hn
    refine ⟨(OnePoint.isOpen_iff_of_notMem ?_).mpr ?_, subset_union_left⟩
    · exact fun h ↦ (h.resolve_left hn).elim fun _ h ↦ OnePoint.coe_ne_infty _ h.2
    intro a _
    refine (finite_Iio n).subset fun k hk ↦ ?_
    exact (show k < n from lt_of_not_ge fun h ↦ hk.2 (Or.inr ⟨k, h, rfl⟩))
  have miss (y : Space) : ∃ n, y ∉ H n := by
    by_contra! h
    exact (he.subset (mem_iInter.mpr h) : y ∈ (∅ : Set Space))
  obtain ⟨i, hi⟩ := miss OnePoint.infty
  obtain ⟨j, hj⟩ := miss x
  have ht (n : ℕ) (hin : i ≤ n) (hjn : j ≤ n) : x ∈ T n := by
    have h := mem_iInter.mp hx n
    rw [show U n = H n ∪ T n from ite_eq_right fun h ↦ hi (hm hin h)] at h
    exact h.resolve_left fun h ↦ hj (hm hjn h)
  obtain ⟨k, _, rfl⟩ := ht _ (le_max_left _ _) (le_max_right _ _)
  obtain ⟨l, hl, he⟩ := ht (max i j + k + 1) (by omega) (by omega)
  have heq := Psi.nat.inj (OnePoint.coe_injective he)
  change max i j + k + 1 ≤ l at hl
  omega

end TopologyByExample.FranklinCompact
