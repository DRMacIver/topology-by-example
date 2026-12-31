/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Kernel
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Index

/-!
# Testing a cover at a point of a perfect set

Given a countable cover by sets of scattered closure, thin the covered
set so that a chosen point remains in its closure but no single member
of the restricted cover has that point in its closure. We can then apply
the sequential lemma on testing sets of indices.

This is the argument for Lemma 25 of Hrušák and Shibakov, *Invariant
Ideal Axiom*, applied to the perfect kernel of the closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open FrechetGroups.OrderTwo

variable {X : Type} [TopologicalSpace X] {Y A B : Set X} {x : X}

/-- A preperfect set in the closure survives deletion of an ideal member. -/
theorem still_dense (hs : Y ⊆ closure A) (hp : Preperfect Y) (hb : ScatteredClosure B) :
    Y ⊆ closure (A \ B) := by
  intro z hz
  by_contra hn
  have h : closure A ⊆ closure (A \ B) ∪ closure B := by
    rw [← closure_union]
    apply closure_mono
    exact fun y hy ↦ or_iff_not_imp_right.mpr fun hb ↦ ⟨hy, hb⟩
  exact not_scattered (Y := (closure (A \ B))ᶜ ∩ Y) ⟨z, hn, hz⟩
    (hp.open_inter isClosed_closure.isOpen_compl)
    (fun _ h' ↦ (h (hs h'.2)).resolve_left h'.1) hb

private theorem direct [SequentialSpace X] (hp : Perfect Y) (hx : x ∈ Y) :
    ∃ u : ℕ → X, (∀ n, u n ∈ Y \ {x}) ∧ Tendsto u atTop (𝓝 x) := by
  by_contra hn
  have hc : IsSeqClosed (Y \ {x}) := by
    intro u z hu ht
    refine ⟨hp.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ (hu n).1), ?_⟩
    intro hz
    change z = x at hz
    exact hn ⟨u, hu, hz ▸ ht⟩
  have h : x ∈ closure (Y \ {x}) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨y, ⟨hy, hy'⟩, hne⟩ := preperfect_iff_nhds.mp hp.preperfect x hx U hu
    exact ⟨y, hy, hy', hne⟩
  exact (hc.isClosed.closure_eq.subset h).2 rfl

/-- Restrict the cover to suitable subfamilies before applying the
countable index test. -/
theorem crowded_tested [SequentialSpace X] [T3Space X] (hs : Y ⊆ closure A)
    (hp : Perfect Y) (hx : x ∈ Y) (N : ℕ → Set X) (hn : ∀ j, ScatteredClosure (N j))
    (hc : A ⊆ ⋃ j, N j) : TestedAt (fun j ↦ A ∩ N j) x := by
  obtain ⟨u, hu, hl⟩ := direct hp hx
  choose V hv hvc hV using fun n ↦ exists_mem_nhds_isClosed_subset
    (isClosed_singleton.isOpen_compl.mem_nhds (show u n ∉ ({x} : Set X) from (hu n).2))
  let L (n : ℕ) := ⋃ j < n, N j
  have hL (n) : ScatteredClosure (L n) := by
    induction n with
    | zero =>
      have he : L 0 = ∅ := by simp [L]
      rw [he]
      exact scattered_finite finite_empty
    | succ n ih =>
      refine (ih.union (hn n)).mono ?_
      intro z hz
      obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp hz
      rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | hlt
      · exact .inr h
      · exact .inl (mem_iUnion₂.mpr ⟨j, hlt, h⟩)
  let S := ⋃ n, (A \ L n) ∩ V n
  have hSA : S ⊆ A := iUnion_subset fun _ _ h ↦ h.1.1
  have hS : x ∈ closure S := by
    refine isClosed_closure.mem_of_tendsto hl (Eventually.of_forall fun n ↦ ?_)
    refine closure_mono (subset_iUnion (fun k ↦ (A \ L k) ∩ V k) n) ?_
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨y, ⟨hy, hyv⟩, hy'⟩ := mem_closure_iff_nhds.mp
      (still_dense hs hp.preperfect (hL n) (hu n).1) _ (inter_mem hw (hv n))
    exact ⟨y, hy, hy', hyv⟩
  have hnot (j) : x ∉ closure (S ∩ N j) := by
    have hsub : S ∩ N j ⊆ ⋃ n ≤ j, V n := by
      rintro y ⟨hy, hyj⟩
      obtain ⟨k, ⟨-, h⟩, hv'⟩ := mem_iUnion.mp hy
      exact mem_iUnion₂.mpr ⟨k, le_of_not_gt fun h' ↦
        h (mem_iUnion₂.mpr ⟨j, h', hyj⟩), hv'⟩
    intro h
    have hcl : IsClosed (⋃ n ≤ j, V n) :=
      (finite_le_nat j).isClosed_biUnion (f := V) fun n _ ↦ hvc n
    obtain ⟨n, -, h'⟩ := mem_iUnion₂.mp (closure_minimal hsub hcl h)
    exact hV n h' rfl
  have heq : (⋃ j, S ∩ N j) = S := by rw [← inter_iUnion, inter_eq_left.mpr (hSA.trans hc)]
  obtain ⟨Z, hi, ht⟩ := (tested_or_piece (S := fun j ↦ S ∩ N j)
    (show x ∈ closure (⋃ j, S ∩ N j) by rw [heq]; exact hS)).resolve_right (not_exists.mpr hnot)
  refine ⟨Z, hi, fun B hB ↦ ht B fun i ↦ (hB i).mono ?_⟩
  exact fun _ hz ↦ ⟨hz.1, fun _ hy ↦ hz.2 ⟨hSA hy.1, hy.2⟩⟩

end TopologyByExample.OpenProblems.Resolved.IdealGroups
