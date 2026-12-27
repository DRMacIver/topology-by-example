/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.RowLabels
public import Mathlib.Topology.Clopen

/-!
# Finite row tests and compact subsets

Sequences with finite support in every row form a countable intersection of countable
unions of compact sets. For a sequence of compact subsets, extension of feasible finite
patterns in a single row gives a well-founded relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ScaleSets.Rows

/-- The Fσδ set of sequences with finitely many occupied positions in every row. -/
def finiteRows : Set (ℕ → Bool) :=
  {x | ∀ i, {k | row k = i ∧ x k = true}.Finite}

/-- Each row is a countable union of compact tests, one for each upper bound. -/
theorem finiteRows_eq :
    ∃ C : ℕ → ℕ → Set (ℕ → Bool), (∀ i n, IsCompact (C i n)) ∧
      finiteRows = ⋂ i, ⋃ n, C i n := by
  let C (i n : ℕ) := ⋂ k ∈ {k | row k = i ∧ n < k}, {x : ℕ → Bool | x k = false}
  refine ⟨C, fun i n ↦ IsClosed.isCompact ?_, ?_⟩
  · exact isClosed_biInter fun k _ ↦ isClosed_eq (continuous_apply k) continuous_const
  ext x
  simp only [finiteRows, mem_ofPred_eq, C, mem_iInter, mem_iUnion]
  exact forall_congr' fun i ↦ by
    rw [finite_iff_bddAbove]
    refine exists_congr fun n ↦ ⟨?_, ?_⟩
    · intro h k hk
      exact Bool.eq_false_iff.mpr fun he ↦ hk.2.not_ge (h ⟨hk.1, he⟩)
    · intro h k hk
      exact le_of_not_gt fun hlt ↦ Bool.noConfusion (hk.2.symm.trans (h k ⟨hk.1, hlt⟩))

/-- The clopen condition of containing prescribed occupied positions. -/
def contains (F : Finset ℕ) : Set (ℕ → Bool) := {x | ∀ k ∈ F, x k = true}

theorem isClopen_contains (F : Finset ℕ) : IsClopen (contains F) := by
  have he : contains F = ⋂ k ∈ F, {x : ℕ → Bool | x k = true} := by
    ext x
    simp only [contains, mem_ofPred_eq, mem_iInter]
  rw [he]
  exact isClopen_biInter_finset fun k _ ↦
    (isClopen_discrete {true}).preimage (continuous_apply k)

/-- A finite test in row i extends to one of the compact sets under consideration. -/
def allowed (K : ℕ → Set (ℕ → Bool)) (i : ℕ) (F : Finset ℕ) : Prop :=
  (∀ k ∈ F, row k = i) ∧ (K i ∩ contains F).Nonempty

/-- Add positions to an allowed test in one fixed row. -/
def precedes (K : ℕ → Set (ℕ → Bool)) (y x : ℕ × Finset ℕ) : Prop :=
  y.1 = x.1 ∧ x.2 ⊂ y.2 ∧ allowed K x.1 x.2

/-- An infinite chain of extensions would give infinitely many ones in a fixed row of
a point in one of the compact sets. -/
theorem wellFounded_precedes {K : ℕ → Set (ℕ → Bool)} (hc : ∀ i, IsCompact (K i))
    (hs : ∀ i, K i ⊆ finiteRows) : WellFounded (precedes K) := by
  refine wellFounded_iff_isEmpty_descending_chain.mpr ⟨?_⟩
  rintro ⟨f, hf⟩
  let i := (f 0).1
  let F (n : ℕ) := (f n).2
  have hi (n : ℕ) : (f n).1 = i := by
    induction n with
    | zero => rfl
    | succ n ih => exact (hf n).1.trans ih
  have ha (n) : allowed K i (F n) := hi n ▸ (hf n).2.2
  let C (n : ℕ) := K i ∩ contains (F n)
  have hd (n) : C (n + 1) ⊆ C n :=
    fun _ hx ↦ ⟨hx.1, fun k hk ↦ hx.2 k ((hf n).2.1.1 hk)⟩
  have hcl (n) : IsClosed (C n) := (hc i).isClosed.inter (isClopen_contains (F n)).isClosed
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed C
    hd (fun n ↦ (ha n).2) (hcl 0).isCompact hcl
  have hfin := hs i (mem_iInter.mp hx 0).1 i
  have hinc : StrictMono (fun n ↦ (F n).card) :=
    strictMono_nat_of_lt_succ fun n ↦ Finset.card_lt_card (hf n).2.1
  let n := hfin.toFinset.card + 1
  have hsub : F n ⊆ hfin.toFinset := fun k hk ↦
    hfin.mem_toFinset.mpr ⟨(ha n).1 k hk, (mem_iInter.mp hx n).2 k hk⟩
  exact Nat.not_succ_le_self _ ((hinc.id_le n).trans (Finset.card_le_card hsub))

end TopologyByExample.ScaleSets.Rows
