/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossPower
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# Size of the space of finite modifications

A finite exceptional graph records all the information lost by replacing
the labels with the values. Varying one coordinate suffices for the reverse bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CrossPower

open Cardinal

variable {B : Type}

open Classical in
private noncomputable def graph (f : Space B) : Finset (Index B × B) :=
  f.finite.toFinset.image fun i ↦ (i, f.val i)

private theorem mem_graph (f : Space B) (i : Index B) (x : B) :
    (i, x) ∈ graph f ↔ f.val i ≠ i.1 ∧ f.val i = x := by
  rcases i with ⟨a, b⟩
  simp [graph]

private theorem graph_injective : Function.Injective (graph (B := B)) := by
  intro f g h
  ext i
  by_cases hf : f.val i = i.1
  · by_cases hg : g.val i = i.1
    · exact hf.trans hg.symm
    · have hm := (mem_graph g i _).mpr ⟨hg, rfl⟩
      rw [← h, mem_graph] at hm
      exact hm.2
  · have hm := (mem_graph f i _).mpr ⟨hf, rfl⟩
    rw [h, mem_graph] at hm
    exact hm.2.symm

/-- Finite changes of the labels have the same cardinality as the infinite base. -/
theorem cardinal (B : Type) [Infinite B] : #(Space B) = #B := by
  apply le_antisymm
  · refine (mk_le_of_injective (graph_injective (B := B))).trans_eq ?_
    rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_prod, lift_id, lift_id,
      mk_nat, mul_aleph0_eq (aleph0_le_mk B), mul_eq_self (aleph0_le_mk B)]
  · let i : Index B := (Classical.arbitrary B, 0)
    exact mk_le_of_injective (f := line (base B) i)
      (fun x y h ↦ by simpa using congrArg (fun f : Space B ↦ f.val i) h)

/-- The modification space over the Stone–Čech compactification of the naturals
has cardinality two to the continuum. -/
theorem size : #(Space (Ultrafilter ℕ)) = 2 ^ continuum := by
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
  rw [cardinal, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

end TopologyByExample.CrossPower
