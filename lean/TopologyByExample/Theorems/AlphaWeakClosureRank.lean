/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakClosureCodes
public import TopologyByExample.Theorems.WeaklySigmaDiscreteRank
import all TopologyByExample.Theorems.WeaklySigmaDiscreteRank

/-!
# Counting sequential limits layer by layer

In a sequential space every nonisolated point that is isolated in a
subspace is the limit of a sequence from outside that subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GammaTowers

variable {X : Type*} [TopologicalSpace X]

private theorem limit_of_isolated [SequentialSpace X] {S : Set X} {x : X}
    (hx : x ∈ S \ cbDerivedSet S) (hn : ¬IsOpen ({x} : Set X)) : x ∈ seqClosure Sᶜ := by
  by_contra h
  apply hn
  apply isClosed_compl_iff.mp
  apply IsSeqClosed.isClosed
  intro u y hu ht
  rintro (rfl : y = x)
  have ho := (isClosed_closure (s := S \ {y})).isOpen_compl
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    (ht.eventually (ho.mem_nhds (show y ∉ closure (S \ {y}) from fun he ↦ hx.2 ⟨hx.1, he⟩)))
  exact h ⟨fun n ↦ u (n + k), fun n he ↦ hk _ (Nat.le_add_left k n)
    (subset_closure ⟨he, hu _⟩), ht.comp (tendsto_add_atTop_nat k)⟩

variable [CompletelyNormalSpace X]

/-- If there are no uncountable Q-sets, each layer of a σ-discrete
space contains only countably many limits from a fixed countable set. -/
theorem countable_seqClosure [SigmaDiscreteSpace X] (hq : ¬ LargeQ)
    (C : Set X) (hc : C.Countable) : (seqClosure C).Countable := by
  obtain ⟨A, ha, hd⟩ := SigmaDiscreteSpace.out (X := X)
  rw [← univ_inter (seqClosure C), ← ha, iUnion_inter]
  exact countable_iUnion fun i ↦ countable_limits hq hc
    ((hd i).mono inter_subset_left) inter_subset_right

/-- Induct on the finitely many layers, using sequentiality to approach
each new nonisolated point from the preceding layers. -/
theorem countable_of_finiteRank [SequentialSpace X] [FiniteCantorBendixsonRankSpace X]
    [SeparableSpace X] (hq : ¬ LargeQ) : Countable X := by
  obtain ⟨C, hc, hd⟩ := exists_countable_dense X
  let D (n : ℕ) := cbDerivedSetIter n (univ : Set X)
  have small (n : ℕ) : (D n)ᶜ.Countable := by
    induction n with
    | zero => exact countable_empty.mono (fun _ h ↦ (h (mem_univ _)).elim)
    | succ n ih =>
      have h : D n \ cbDerivedSet (D n) ⊆ seqClosure (C ∪ (D n)ᶜ) := by
        intro x hx
        by_cases ho : IsOpen ({x} : Set X)
        · obtain ⟨z, hz, hh⟩ := mem_closure_iff.mp (hd x) _ ho rfl
          exact subset_seqClosure (.inl ((show z = x from hz) ▸ hh))
        obtain ⟨u, hu, ht⟩ := limit_of_isolated hx ho
        exact ⟨u, fun i ↦ .inr (hu i), ht⟩
      have hL := countable_limits hq (hc.union ih)
        (WeaklySigmaDiscreteSpace.discrete_difference _) h
      refine (ih.union hL).mono fun x hx ↦ ?_
      exact or_iff_not_imp_left.mpr fun hn ↦ ⟨not_not.mp hn, hx⟩
  obtain ⟨k, hk⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  apply countable_univ_iff.mp
  have he : D k = ∅ := hk
  simpa only [he, compl_empty] using small k

end TopologyByExample.GammaTowers
