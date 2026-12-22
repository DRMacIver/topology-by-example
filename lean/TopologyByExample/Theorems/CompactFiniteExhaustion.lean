/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactFiniteDichotomy
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Tactic.TypeStar

/-!
# Open exhaustions for sequences of compact-finite sets

A compact-finite upper bound modulo finite sets gives an open cover
meeting every set in the sequence locally in a finite set. Conversely,
given an increasing exhaustion by such open sets, deleting the nth open
set from the nth member of the sequence gives the desired bound by union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

/-- In a compactly coherent Lindelöf space the compact-finite sets form
a P-ideal exactly when every sequence of them admits an increasing open
exhaustion meeting each set finitely at every stage. -/
theorem compactFinite.directed_iff_exhaustion {X : Type*} [TopologicalSpace X]
    [CompactlyCoherentSpace X] [LindelofSpace X] :
    DirectedModFinite (compactFinite X) ↔
      ∀ D : ℕ → Set X, (∀ n, D n ∈ compactFinite X) →
        ∃ U : ℕ → Set X, Monotone U ∧ (∀ n, IsOpen (U n)) ∧
          (⋃ n, U n) = univ ∧ ∀ n m, (D n ∩ U m).Finite := by
  constructor
  · intro hp D hd
    obtain ⟨B, hb, hsub⟩ := hp D hd
    choose V ho hx hf using locally_finite hb
    obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover V ho
      fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩
    let E := hs.finiteExhaustion
    let U (m : ℕ) := ⋃ x ∈ E m, V x
    refine ⟨U, ?_, fun _ ↦ isOpen_biUnion fun x _ ↦ ho x, ?_, ?_⟩
    · intro m n hmn y hy
      obtain ⟨x, he, hv⟩ := mem_iUnion₂.mp hy
      exact mem_iUnion₂.mpr ⟨x, E.mono hmn he, hv⟩
    · refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨x, hsx, hv⟩ := mem_iUnion₂.mp (hcov (mem_univ y))
      obtain ⟨m, hm⟩ := mem_iUnion.mp (E.iUnion_eq.symm.subset hsx)
      exact mem_iUnion.mpr ⟨m, mem_iUnion₂.mpr ⟨x, hm, hv⟩⟩
    intro n m
    have hfin : (B ∩ U m).Finite := by
      unfold U
      rw [inter_iUnion₂]
      exact (E.finite m).biUnion fun x _ ↦ hf x
    refine (hfin.union (hsub n)).subset fun y hy ↦ ?_
    by_cases h : y ∈ B
    · exact Or.inl ⟨h, hy.2⟩
    exact Or.inr ⟨hy.1, h⟩
  intro hp D hd
  obtain ⟨U, hm, ho, hu, hf⟩ := hp D hd
  refine ⟨⋃ n, D n \ U n, ?_, ?_⟩
  · intro K hk
    obtain ⟨m, hK⟩ := hk.elim_directed_cover U ho
      ((subset_univ K).trans hu.symm.subset) hm.directed_le
    refine ((finite_Iio m).biUnion fun n _ ↦ hd n K hk).subset ?_
    rintro x ⟨hx, hxk⟩
    obtain ⟨n, hn, hn'⟩ := mem_iUnion.mp hx
    have hlt : n < m := lt_of_not_ge fun h ↦ hn' (hm h (hK hxk))
    exact mem_iUnion₂.mpr ⟨n, hlt, hn, hxk⟩
  intro n
  refine (hf n n).subset fun x hx ↦ ⟨hx.1, ?_⟩
  exact by_contra fun h ↦ hx.2 (mem_iUnion.mpr ⟨n, hx.1, h⟩)

end TopologyByExample.CoverGames
