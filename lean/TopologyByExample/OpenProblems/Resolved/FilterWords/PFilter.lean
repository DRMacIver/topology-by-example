/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.KOmega
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# A countable space over a P-filter which is not a k-space

The sparse filter from the function-space example for TBE-OP-3218 is a
P-filter. On each block impose as many of the initial conditions as
the block permits, with a bound on the omitted proportion tending to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.FilterWords

open TopologicalSpace

open PointFilterSpace SparseBlocks

/-- Every countable subfamily of the filter has a pseudointersection in it. -/
def Diagonal {I : Type} (l : Filter I) : Prop :=
  ∀ S : Set (Set I), S.Countable → (∀ U ∈ S, U ∈ l) →
    ∃ A ∈ l, ∀ U ∈ S, (A \ U).Finite

private theorem diagonal_sequence (U : ℕ → Set Idx) (hu : ∀ n, U n ∈ sparse) :
    ∃ A ∈ sparse, ∀ n, (A \ U n).Finite := by
  classical
  let S (n : ℕ) := ⋂ j ∈ Iic n, U j
  have hs (n) : S n ∈ sparse :=
    (biInter_mem (finite_Iic n)).mpr (fun j _ ↦ hu j)
  choose b hb using fun n ↦ eventually_atTop.mp (mem_sparse.mp (hs n) n)
  let r (t : ℕ) := Nat.findGreatest (fun n ↦ b n ≤ t) t
  have hr (n) : ∀ᶠ t in atTop, n ≤ r t ∧ b (r t) ≤ t := by
    filter_upwards [eventually_ge_atTop n, eventually_ge_atTop (b n)] with t h h'
    exact ⟨Nat.le_findGreatest h h', Nat.findGreatest_spec (P := fun n ↦ b n ≤ t) h h'⟩
  let A := {p : Idx | p ∈ S (r p.1)}
  refine ⟨A, mem_sparse.mpr fun n ↦ ?_, fun n ↦ ?_⟩
  · filter_upwards [hr n] with t ht
    have hh := hb (r t) t ht.2
    refine ⟨hh.1.trans ?_, fun m hm hn h i ↦ hh.2 m (hm.trans_le ht.1) hn h i⟩
    apply Nat.cast_le.mpr
    exact Nat.pow_le_pow_right (by decide) (Nat.sub_le_sub_left ht.1 _)
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hr n)
  refine (KOmega.finite_blocks k).subset fun p hp ↦ ?_
  change p.1 ≤ k
  by_contra! h
  exact hp.2 (mem_iInter₂.mp (show p ∈ S (r p.1) from hp.1) n (hk _ h.le).1)

theorem diagonal_sparse : Diagonal sparse := by
  intro S hs hm
  obtain ⟨e, he⟩ := (hs.insert univ).exists_eq_range (insert_nonempty _ _)
  have hh (n) : e n ∈ sparse := by
    have h : e n ∈ insert univ S := he.symm ▸ mem_range_self n
    rcases h with h | h
    · exact (show e n = univ from h).symm ▸ univ_mem
    exact hm _ h
  obtain ⟨A, ha, ht⟩ := diagonal_sequence e hh
  refine ⟨A, ha, fun U hu ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he.le (mem_insert_of_mem univ hu)
  exact ht n

theorem not_ko : ¬ ArhangelskiiTkachenkoGroups2.IsKOmegaSpace (Pt sparse) := by
  rintro ⟨K, hc, _, ht⟩
  exact KOmega.not_isKSpace_sparse fun S hs ↦ ht S fun n ↦ hs _ (hc n)

end TopologyByExample.OpenProblems.Resolved.FilterWords
