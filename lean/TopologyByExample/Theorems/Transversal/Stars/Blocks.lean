/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Stars.Coarse
public import TopologyByExample.Theorems.AlphaCompanion.Sequences

/-!
# A strict change of topology preserving all sequences

In the cone of the one-letter word n take a chain of length n + 1,
using edges labelled zero. A path or star meets their union in a
finite set, but no fixed finite number of antichains can cover all
these chains. Their union is closed in the original topology and
accumulates at the apex in the coarser topology. Since both topologies
have the same convergent sequences, the coarser one is not sequential.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.TransversalStars.Coarse

/-- The i-th edge labelled zero below the one-letter word n, counting from zero. -/
def entry (n i : ℕ) : Point := 0 :: (List.replicate i 0 ++ [n])

/-- A finite chain in each cone, with no common finite length bound. -/
def blocks : Set Point := {x | ∃ n i : ℕ, i ≤ n ∧ entry n i = x}

private theorem entry_length (n i : ℕ) : List.length (entry n i) = i + 2 := by
  simp only [entry, List.length_cons, List.length_append, List.length_replicate, List.length_nil]

private theorem entry_suffix (n : ℕ) {i j : ℕ} (h : i ≤ j) : entry n i <:+ entry n j := by
  induction h with
  | refl => exact List.suffix_refl _
  | step _ ih => exact ih.trans (List.suffix_cons _ _)

private theorem entry_chain (n : ℕ) : Chain (range (entry n)) := by
  rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
  exact (le_total i j).imp (entry_suffix n) (entry_suffix n)

private theorem same_cone {m n i j : ℕ} (h : entry n i <:+ entry m j) : n = m := by
  have last (p q : ℕ) : [p] <:+ entry p q := List.suffix_cons_append
  have he := List.suffix_of_suffix_length_le ((last n i).trans h) (last m j) (le_refl 1)
  exact (List.cons.inj (he.eq_of_length rfl)).1

/-- No edge here is the root. -/
theorem root_notMem_blocks : root ∉ blocks := by
  rintro ⟨n, i, _, he⟩
  exact List.cons_ne_nil _ _ he

/-- The blocks meet every star in at most one edge and every path in
at most one finite block. -/
theorem finite_inter_blocks {G : Set Point} (h : Generator G) : (G ∩ blocks).Finite := by
  rcases h with hc | ht
  · rcases (G ∩ blocks).eq_empty_or_nonempty with he | ⟨x, hx, n, i, _, rfl⟩
    · rw [he]
      exact finite_empty
    refine ((finite_Iic n).image (entry n)).subset ?_
    rintro _ ⟨hy, m, j, hj, rfl⟩
    have he : n = m := (hc _ _ hx hy).elim same_cone fun hs ↦ (same_cone hs).symm
    subst m
    exact mem_image_of_mem _ hj
  apply Set.Subsingleton.finite
  rintro _ ⟨hx, n, i, _, rfl⟩ _ ⟨hy, m, j, _, rfl⟩
  exact congrArg (List.cons 0) (ht _ _ hx hy)

/-- The union of the blocks is closed in the original space. -/
theorem closed_blocks : IsClosed blocks := by
  apply isOpen_compl_iff.mp
  intro _ G hg
  rw [sdiff_eq, compl_compl]
  exact finite_inter_blocks hg

/-- Covering the block of length n + 1 requires at least n + 1 tests. -/
theorem blocks_not_covered : ¬FinitelyCovered Test blocks := by
  classical
  rintro ⟨F, hf, ht, hs⟩
  let : Fintype F := hf.fintype
  let n := Fintype.card F
  have pick (i : Fin (n + 1)) : ∃ T : F, entry n i ∈ T.val := by
    obtain ⟨T, hT, hm⟩ := hs ⟨n, i.val, Nat.le_of_lt_succ i.isLt, rfl⟩
    exact ⟨⟨T, hT⟩, hm⟩
  choose t h using pick
  have hinj : Injective t := by
    intro i j hij
    have he : entry n i = entry n j :=
      (ht _ (t i).property).subsingleton_inter (.inl (entry_chain n))
        ⟨mem_range_self _, h i⟩ ⟨mem_range_self _, hij.symm ▸ h j⟩
    have hl := congrArg List.length he
    rw [entry_length, entry_length] at hl
    exact Fin.ext (Nat.add_right_cancel hl)
  have hle : n + 1 ≤ n := by
    simpa only [Fintype.card_fin] using Fintype.card_le_of_injective t hinj
  exact Nat.not_succ_le_self n hle

/-- The same union accumulates at the apex in the coarser space. -/
theorem apex_mem_closure_blocks : apex ∈ closure (show Set Loose from blocks) := by
  by_contra hn
  have ho : IsOpen (closure (show Set Loose from blocks))ᶜ := isClosed_closure.isOpen_compl
  exact blocks_not_covered ((ho hn).mono fun _ hx hu ↦ hu (subset_closure hx))

/-- In particular the topology has become strictly coarser. -/
theorem not_continuous_symm : ¬Continuous shift.symm := by
  intro h
  have hc : IsClosed (show Set Loose from blocks) := closed_blocks.preimage h
  exact root_notMem_blocks (hc.closure_eq.subset apex_mem_closure_blocks)

/-- Limits of arbitrary sequences agree at the distinguished point. -/
theorem matches_root : Matches root shift :=
  Matches.of_sets shift.injective converges_shift

/-- The inverse identification, though discontinuous, preserves all sequential limits. -/
theorem seqContinuous_symm : SeqContinuous shift.symm := by
  intro u y hu
  by_cases hy : y = apex
  · subst y
    exact (matches_root.tendsto (shift.symm ∘ u)).mp hu
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [hu.eventually ((isolated _ hy).eventually_mem (mem_singleton _))] with n hn
  exact congrArg shift.symm (Eq.symm hn)

/-- The antichain topology fails sequentiality. -/
theorem not_sequential : ¬SequentialSpace Loose :=
  fun _ ↦ not_continuous_symm seqContinuous_symm.continuous

/-- Thus it also fails the Fréchet–Urysohn property. -/
theorem not_frechet : ¬FrechetUrysohnSpace Loose := fun _ ↦ not_sequential inferInstance

end TopologyByExample.Alpha.TransversalStars.Coarse
