/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Ground
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable partial isomorphisms of a memory structure

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}

variable {X f g x y a b : ZFSet.{u}}

/-- A countable partial permutation of a sort. -/
structure Match (V : Set ZFSet.{u}) (X f : ZFSet.{u}) : Prop where
  /-- The graph belongs to the model. -/
  mem : f ∈ V
  /-- Both ends lie in the sort. -/
  sub : f ⊆ ZFSet.prod X X
  /-- The graph is countable in the model. -/
  cnt : IsCountableIn V f
  /-- The graph is one-to-one in both directions. -/
  eq : ∀ {x y a b}, ZFSet.pair x y ∈ f → ZFSet.pair a b ∈ f → (x = a ↔ y = b)

/-- A pair of partial permutations preserving both relations. -/
structure Part (D : Memory V) (f g : ZFSet.{u}) : Prop where
  /-- Partial index permutation. -/
  i : Match V D.I f
  /-- Partial label permutation. -/
  b : Match V D.L g
  /-- The given index pairs preserve memory. -/
  rem : ∀ {x y a b}, ZFSet.pair x y ∈ f → ZFSet.pair a b ∈ f →
    (D.rem y b ↔ D.rem x a)
  /-- The two graphs preserve incidence. -/
  label : ∀ {x y a b}, ZFSet.pair x y ∈ f → ZFSet.pair a b ∈ g →
    (D.label y b ↔ D.label x a)

namespace Match

omit [TransitiveModel V] in
theorem bounds (h : Match V X f) (hp : ZFSet.pair x y ∈ f) : x ∈ X ∧ y ∈ X :=
  ZFSet.pair_mem_prod.mp (h.sub hp)

omit [TransitiveModel V] in
theorem ran_sub (h : Match V X f) : ran f ⊆ X := by
  intro y hy
  obtain ⟨x, hx⟩ := mem_ran.mp hy
  exact (h.bounds hx).2

theorem ran_cnt (h : Match V X f) : IsCountableIn V (ran f) :=
  isCountableIn_ran_of_isCountableIn h.mem h.cnt

omit [TransitiveModel V] in
theorem func (h : Match V X f) : IsFunction f := by
  refine ⟨fun z hz ↦ ?_, fun _ _ _ hp hq ↦ (h.eq hp hq).mp rfl⟩
  obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (h.sub hz)
  exact ⟨a, b, rfl⟩

/-- Add one fresh pair. -/
theorem adjoin (h : Match V X f) (hX : X ∈ V) (hx : x ∈ X) (hy : y ∈ X)
    (hn : x ∉ dom f) (hm : y ∉ ran f) : Match V X (insert (ZFSet.pair x y) f) := by
  have hv := pair_mem (trans hX hx) (trans hX hy)
  refine ⟨insert_mem hv h.mem, fun _ he ↦ ?_, isCountableIn_insert hv h.mem h.cnt, ?_⟩
  · rcases ZFSet.mem_insert_iff.mp he with rfl | hz
    · exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · exact h.sub hz
  intro i j k l hi hk
  rcases ZFSet.mem_insert_iff.mp hi with hi' | hi' <;>
    rcases ZFSet.mem_insert_iff.mp hk with hk' | hk'
  · exact iff_of_true (ZFSet.pair_inj.mp (hi'.trans hk'.symm)).1
      (ZFSet.pair_inj.mp (hi'.trans hk'.symm)).2
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi'
    exact iff_of_false (fun e ↦ hn (e.symm ▸ mem_dom.mpr ⟨l, hk'⟩))
      (fun e ↦ hm (e.symm ▸ mem_ran.mpr ⟨k, hk'⟩))
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hk'
    exact iff_of_false (fun e ↦ hn (e ▸ mem_dom.mpr ⟨j, hi'⟩))
      (fun e ↦ hm (e ▸ mem_ran.mpr ⟨i, hi'⟩))
  · exact h.eq hi' hk'

end Match

/-- Reverse the pairs of a graph. -/
def rev (X f : ZFSet.{u}) := ZFSet.pairSep (fun y x ↦ ZFSet.pair x y ∈ f) X X

omit [TransitiveModel V] in
theorem Match.rev_pair (h : Match V X f) :
    ZFSet.pair y x ∈ rev X f ↔ ZFSet.pair x y ∈ f :=
  pair_mem_pairSep.trans ⟨fun h' ↦ h'.2.2, fun h' ↦ ⟨(h.bounds h').2, (h.bounds h').1, h'⟩⟩

theorem Match.reverse (h : Match V X f) (hX : X ∈ V) : Match V X (rev X f) := by
  have hf := h.mem
  have hm : rev X f ∈ V := pairSep_mem (by zfdef) hX hX
  refine ⟨hm, fun _ hp ↦ ?_, ?_, fun hp hq ↦
    (h.eq (h.rev_pair.mp hp) (h.rev_pair.mp hq)).symm⟩
  · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  refine SouslinPair.countable_of_relation hm hf h.cnt
    (R := fun p q ↦ ∃ i ∈ X, ∃ j ∈ X, p = ZFSet.pair j i ∧ q = ZFSet.pair i j)
    (by zfdef) (fun p hp ↦ ?_) ?_
  · obtain ⟨y, hy, x, hx, rfl, he⟩ := ZFSet.mem_pairSep.mp hp
    exact ⟨_, he, x, hx, y, hy, rfl, rfl⟩
  rintro _ - _ - _ - ⟨i, -, j, -, rfl, rfl⟩ ⟨k, -, l, -, rfl, e⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  rfl

theorem Part.reverse (h : Part D f g) : Part D (rev D.I f) (rev D.L g) :=
  ⟨h.i.reverse D.memI, h.b.reverse D.memL, fun hp hq ↦
    (h.rem (h.i.rev_pair.mp hp) (h.i.rev_pair.mp hq)).symm, fun hp hq ↦
    (h.label (h.i.rev_pair.mp hp) (h.b.rev_pair.mp hq)).symm⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory
