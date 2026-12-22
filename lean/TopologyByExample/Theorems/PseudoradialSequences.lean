/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.RadialMore
import Mathlib.Tactic.TypeStar

/-!
# Pseudoradial spaces without injective convergent sequences

A well-ordered subset converging outside a countable union of closed sets
that contains it has a strictly increasing cofinal sequence. Thus failure
of the P-space property in a pseudoradial space gives an injective convergent
sequence without any separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SequenceLimits

/-- The starting indices of tails in the successive neighbourhoods are cofinal.
Choose each term strictly above the previous one and at least as large as the
next prescribed index. -/
private theorem strictCofinal {I : Type*} [LinearOrder I] {b : ℕ → I}
    (h : ∀ i, ∃ n, i < b n) : ∃ s : ℕ → I, StrictMono s ∧ Tendsto s atTop atTop := by
  choose j hj using h
  let s : ℕ → I := Nat.rec (b 0) fun n i ↦ max (b n) (b (j i))
  have hm : StrictMono s := strictMono_nat_of_lt_succ fun n ↦
    (hj (s n)).trans_le (le_max_right (b n) _)
  refine ⟨s, hm, tendsto_atTop.mpr fun i ↦ ?_⟩
  have hle : b (j i) ≤ s (j i + 1) := le_max_left _ _
  exact (eventually_ge_atTop (j i + 1)).mono fun _ hk ↦
    (hj i).le.trans (hle.trans (hm.monotone hk))

/-- A pseudoradial space without an injective convergent sequence is a P-space. -/
theorem pspace_of_no_sequence {X : Type*} [TopologicalSpace X] [RadialMore.Pseudo X]
    (h : ¬ HasNontrivialConvergentSequence X) : PSpace X := by
  constructor
  intro A ha
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  apply isClosed_compl_iff.mp
  apply RadialMore.Pseudo.out
  intro S hne ord hw hs x ht hx
  choose b hb using fun n ↦ eventually_atTop.mp
    (ht ((hu n).mem_nhds (mem_iInter.mp hx n)))
  have hc (i : S) : ∃ n, i < b n := by
    by_contra! hn
    exact hs i.property (mem_iInter.mpr fun n ↦ hb n i (hn n))
  obtain ⟨s, hm, htop⟩ := strictCofinal hc
  exact h ⟨Subtype.val ∘ s, x, Subtype.val_injective.comp hm.injective, ht.comp htop⟩

end TopologyByExample.SequenceLimits
