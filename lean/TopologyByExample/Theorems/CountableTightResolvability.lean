/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaResolvableLocal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Data.Nat.Pairing

/-!
# Countable tightness gives disjoint dense sets when open sets are large

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaResolvableSpace

noncomputable section

variable {X : Type*} [TopologicalSpace X]

/-- Countable tightness and uncountable nonempty open sets suffice
for a countable collection of pairwise disjoint dense subsets. -/
theorem of_uncountable_opens [ht : CountablyTightSpace X]
    (uncount : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ U.Countable) : OmegaResolvableSpace X := by
  classical
  apply OmegaResolvableSpace.of_local
  rintro U hu ⟨x, hx⟩
  let C := {s : Set X // s.Countable ∧ s ⊆ U}
  have step (s : C) : ∃ D : Set X, D.Countable ∧ D ⊆ U \ s.val ∧ s.val ⊆ closure D := by
    have hx (z : s.val) : z.val ∈ closure (U \ s.val) := by
      refine mem_closure_iff.mpr fun V hv hz ↦ ?_
      by_contra he
      apply uncount (V ∩ U) (hv.inter hu) ⟨_, hz, s.property.2 z.property⟩
      exact s.property.1.mono fun y hy ↦ by_contra fun hn ↦ he ⟨y, hy.1, hy.2, hn⟩
    have := s.property.1.to_subtype
    choose D hD hdc hcl using fun z ↦ ht.out _ _ (hx z)
    exact ⟨_, countable_iUnion hdc, iUnion_subset hD,
      fun y hy ↦ closure_mono (subset_iUnion D ⟨y, hy⟩) (hcl _)⟩
  choose D hD hd hcl using step
  let add (s : C) : C := ⟨s.val ∪ D s, s.property.1.union (hD _),
    union_subset s.property.2 ((hd _).trans sdiff_subset)⟩
  let f : ℕ → C := Nat.rec (motive := fun _ ↦ C)
    ⟨{x}, countable_singleton _, singleton_subset_iff.mpr hx⟩ (fun _ y ↦ add y)
  let T (i : ℕ) := D (f i)
  have hmono : Monotone (fun i ↦ (f i).val) :=
    monotone_nat_of_le_succ fun i ↦ (show (f i).val ⊆ (f i).val ∪ T i from subset_union_left)
  have sub {i j : ℕ} (hij : i < j) : T i ⊆ (f j).val :=
    (show T i ⊆ (f (i + 1)).val from subset_union_right).trans (hmono hij)
  have dis {i j : ℕ} (hij : i < j) : Disjoint (T i) (T j) :=
    disjoint_left.mpr fun _ hi hj ↦ (hd _ hj).2 (sub hij hi)
  let R (n : ℕ) := ⋃ k, T (Nat.pair n k)
  refine ⟨R, ?_, fun n ↦ iUnion_subset fun k ↦ (hd _).trans sdiff_subset, ?_, ?_⟩
  · apply closure_nonempty_iff.mp
    exact ⟨x, closure_mono (subset_iUnion (fun k ↦ T (Nat.pair 0 k)) 0)
      (hcl (f (Nat.pair 0 0)) (hmono (Nat.zero_le (Nat.pair 0 0)) (mem_singleton _)))⟩
  · intro i j hij
    refine disjoint_iUnion_left.mpr fun n ↦ disjoint_iUnion_right.mpr fun m ↦ ?_
    have hne : Nat.pair i n ≠ Nat.pair j m := fun e ↦ hij (Nat.pair_eq_pair.mp e).1
    exact hne.lt_or_gt.elim dis (fun h ↦ (dis h).symm)
  · intro i j
    refine iUnion_subset fun n ↦ ?_
    let m := Nat.pair i n + 1
    have hm : Nat.pair i n < Nat.pair j m := Nat.right_le_pair j m
    exact (sub hm).trans ((hcl _).trans (closure_mono (subset_iUnion (fun k ↦ T (Nat.pair j k)) m)))

end

end TopologyByExample.OmegaResolvableSpace
