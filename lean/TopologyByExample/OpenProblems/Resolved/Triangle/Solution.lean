/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Covers
public import TopologyByExample.OpenProblems.Resolved.Triangle.Certificate
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions

/-!
# Consistent counterexamples for TBE-OP-0755 and TBE-OP-1247

The triangular matrix gives a regular Lindelöf space of size ℵ₂. Every subset of
size ℵ₁ admits an open cover with no countable subcover.

The consistency of such a space is a theorem of Koszmider and Tall (A Lindelöf space with no
Lindelöf subspace of size ℵ₁, Proc. Amer. Math. Soc. 130 (2002), 2777–2787).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Triangle

open ZFSet

open CoverRows (Points label label_mem label_surj label_inj line EqOn prm)

open scoped Cardinal

open TopologyByExample.OpenProblems SetTheoreticFlagship CardinalInvariantsAndPartitions

theorem Principle.space (h : Principle) : ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ LindelofSpace X ∧ #X = Cardinal.aleph 2 ∧
      ∀ S : Set X, #S = Cardinal.aleph 1 → ¬ LindelofSpace S := by
  obtain ⟨m, _, hd, hc, he⟩ := h
  have hd' : Detects (aleph2In V₀) (aleph1In V₀) m := hd
  have hc' : Captures (aleph2In V₀) m := by
    intro U hu
    obtain ⟨A, _, ha⟩ := hc U (Set.mem_univ _) hu
    exact ⟨A, ha⟩
  have he' : Escapes (aleph2In V₀) (aleph1In V₀) m :=
    fun _ ↦ he _ (Set.mem_univ _)
  exact ⟨_, cube (aleph2In V₀) m, regular _ _,
    hd'.t1 ((prm V₀).ord.subset_of_mem (prm V₀).wk),
    hc'.lindelof, row_count, he'.no_subspace hd'⟩

/-- Negative consistency direction of TBE-OP-0755. -/
theorem not_hajnal_juhasz (h : Principle) : ¬ HajnalJuhaszLindelofSubspaceAlephOne := by
  obtain ⟨X, _, hr, ht, hl, hx, hs⟩ := h.space
  have hn : ¬ Countable X := by
    rw [← Cardinal.mk_le_aleph0_iff, hx, not_le]
    exact Cardinal.aleph0_lt_aleph.mpr zero_lt_two
  intro he
  obtain ⟨S, hc, hp⟩ := he X hr ht hl hn
  exact hs S hc hp

/-- Negative consistency direction of TBE-OP-1247. -/
theorem not_weiss (h : Principle) : ¬ WeissLindelofAlephTwoHasLindelofAlephOne := by
  obtain ⟨X, _, hr, ht, hl, hx, hs⟩ := h.space
  intro he
  obtain ⟨S, hc, hp⟩ := he X hr ht hl hx
  exact hs S hc hp

end TopologyByExample.Forcing.Triangle
