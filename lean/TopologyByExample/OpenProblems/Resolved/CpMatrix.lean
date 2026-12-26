/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Theorems.DeLaVega.Traces

/-!
# A matrix realizing every countable prescription in both directions

Each index carries a real tag and a code for a countable partial function.
The row's code takes priority over the column's code. To prescribe a column,
choose its tag outside the countably many tags queried by the given rows.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open Cardinal hiding univ
open TopologyByExample.OpenProblems.Solutions.TbeOp0080

namespace TopologyByExample.OpenProblems.Resolved.CpConnected

private abbrev Idx := ℝ × ℝ

private abbrev Table :=
  {s : Set (Idx × unitInterval) // s ⊆ univ ∧ s.Countable}

private theorem codes : ∃ d : ℝ → Table, Function.Surjective d := by
  have : Nonempty Table := ⟨⟨∅, empty_subset _, countable_empty⟩⟩
  have h : #Table ≤ #ℝ := by
    rw [mk_real]
    refine mk_countable_subsets_le ?_
    simp only [Idx, mk_univ, mk_prod, lift_id, mk_real, mk_unitInterval, continuum_mul_self]
    exact le_rfl
  obtain ⟨i⟩ := h
  exact ⟨Function.invFun i, (Function.leftInverse_invFun i.injective).surjective⟩

private def table (S : Set Idx) (hs : S.Countable) (g : Idx → unitInterval) : Table :=
  ⟨(fun x ↦ (x, g x)) '' S, subset_univ _, hs.image _⟩

private noncomputable def read (s : Table) (x : Idx) : unitInterval := by
  classical
  exact if h : ∃ t, (x, t) ∈ s.val then h.choose else 0

private theorem read_table {S : Set Idx} (hs : S.Countable) (g : Idx → unitInterval)
    {x : Idx} (hx : x ∈ S) : read (table S hs g) x = g x := by
  have h : ∃ t, (x, t) ∈ (table S hs g).val := ⟨g x, x, hx, rfl⟩
  rw [read, dite_eq_left h]
  obtain ⟨y, -, he⟩ := h.choose_spec
  exact (Prod.mk.inj he).2.symm.trans (congrArg g (Prod.mk.inj he).1)

/-- The row and column projections of this matrix are both countably universal. -/
public theorem matrix : ∃ (T : Type) (_ : Nonempty T) (e : T → T → unitInterval),
    (∀ (S : Set T), S.Countable → ∀ g : T → unitInterval, ∃ x : T, ∀ t ∈ S, e x t = g t) ∧
    (∀ (S : Set T), S.Countable → ∀ g : T → unitInterval, ∃ t : T, ∀ x ∈ S, e x t = g x) := by
  classical
  obtain ⟨d, hd⟩ := codes
  let tags (x : Idx) := (fun p : Idx × unitInterval ↦ p.1.1) '' (d x.2).val
  let e (x t : Idx) := if t.1 ∈ tags x then read (d x.2) t else read (d t.2) x
  refine ⟨Idx, inferInstance, e, fun S hs g ↦ ?_, fun S hs g ↦ ?_⟩
  · obtain ⟨r, hr⟩ := hd (table S hs g)
    refine ⟨(0, r), fun t ht ↦ ?_⟩
    have h : t.1 ∈ tags (0, r) := by
      change t.1 ∈ (fun p : Idx × unitInterval ↦ p.1.1) '' (d r).val
      rw [hr]
      exact ⟨(t, g t), ⟨t, ht, rfl⟩, rfl⟩
    unfold e
    rw [ite_eq_left h]
    change read (d r) t = _
    rw [hr, read_table hs g ht]
  · have ht : (⋃ x ∈ S, tags x).Countable :=
      hs.biUnion fun x _ ↦ (d x.2).property.2.image _
    obtain ⟨a, ha⟩ : ∃ a : ℝ, a ∉ ⋃ x ∈ S, tags x := by
      by_contra! h
      exact not_countable_univ (ht.mono fun x _ ↦ h x)
    obtain ⟨r, hr⟩ := hd (table S hs g)
    refine ⟨(a, r), fun x hx ↦ ?_⟩
    have h : a ∉ tags x := fun e ↦ ha (mem_biUnion hx e)
    change (if a ∈ tags x then _ else read (d r) x) = _
    rw [ite_eq_right h, hr, read_table hs g hx]

end TopologyByExample.OpenProblems.Resolved.CpConnected
