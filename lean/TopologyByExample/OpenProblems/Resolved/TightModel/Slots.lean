/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.OpenProblems.Resolved.TightModel.DemandSyntax
public import TopologyByExample.OpenProblems.Resolved.TightModel.ListOrder

/-!
# Countable arrays with prescribed children

Separate the root from the disjoint ranges of countably many
reindexings of the natural numbers. The coordinates outside
these ranges need not have a specified interpretation.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}

/-- An injection for coding all the descendants of the root. -/
structure Slots (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The index function. -/
  j : ZFSet.{u}
  /-- It belongs to the model. -/
  graph : j ∈ V
  /-- It distinguishes pairs. -/
  inj : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega j

namespace Slots

variable (J : Slots V)

/-- Choose an index function in the ground model. -/
theorem exists_slots : Nonempty (Slots V) := by
  obtain ⟨j, hj, hi⟩ := isCountableIn_prod (M := V) omega_mem omega_mem
    isCountableIn_omega isCountableIn_omega
  exact ⟨j, hj, hi⟩

/-- Slot k in child n. -/
def atChild (n k : ZFSet.{u}) :=
  let i := apply J.j (ZFSet.pair n k)
  insert i i

/-- Each child slot is a coordinate. -/
theorem coord (hn : n ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) :
    J.atChild n k ∈ ZFSet.omega :=
  ZFSet.omega_succ (apply_mem_codomain J.inj.1 (ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩))

/-- No child coordinate overwrites the root. -/
theorem ne_zero (n k : ZFSet.{u}) : J.atChild n k ≠ ∅ := by
  have hi : apply J.j (ZFSet.pair n k) ∈ J.atChild n k := ZFSet.mem_insert _ _
  intro he
  exact ZFSet.notMem_empty _ (he ▸ hi)

/-- The child coordinates are disjoint. -/
theorem coord_inj (hn : n ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (hm : m ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega)
    (h : J.atChild n k = J.atChild m i) : n = m ∧ k = i := by
  have ha := ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
  have hb := ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩
  have h₁ := apply_mem_codomain J.inj.1 ha
  have h₂ := apply_mem_codomain J.inj.1 hb
  have he : apply J.j (ZFSet.pair n k) = apply J.j (ZFSet.pair m i) := by
    have h₃ : apply J.j (ZFSet.pair n k) ∈ J.atChild m i := h ▸ ZFSet.mem_insert _ _
    have h₄ : apply J.j (ZFSet.pair m i) ∈ J.atChild n k := h.symm ▸ ZFSet.mem_insert _ _
    rcases ZFSet.mem_insert_iff.mp h₃ with he|hl
    · exact he
    rcases ZFSet.mem_insert_iff.mp h₄ with he|hr
    · exact he.symm
    exact (ZFSet.mem_irrefl _ ((isOrdinal_omega.mem h₁).isTransitive _ hr hl)).elim
  exact ZFSet.pair_inj.mp (J.inj.2 _ ha _ hb _ h₁ (CohenSymmetry.graph J.inj.1 ha)
    (he.symm ▸ CohenSymmetry.graph J.inj.1 hb))

/-- The reindexing is definable. -/
theorem def_coord : Definable3 V (fun a n k ↦ a = J.atChild n k) := by
  have hj := J.graph
  unfold atChild
  zfdef [Deck.def_apply (V := V)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

/-- Agreement with one of the children at every coordinate. -/
def Child (x n y : ZFSet.{u}) :=
  ∀ k ∈ ZFSet.omega, apply y k = apply x (J.atChild n k)

/-- This relation can be tested in the model. -/
theorem def_child : Definable3 V J.Child := by
  have hj := J.graph
  unfold Child atChild
  zfdef [Deck.def_apply (V := V)]
  all_goals exact fun _ ha _ hb ↦ apply_mem ha hb

end Slots

end TopologyByExample.Forcing.LevelSelection
