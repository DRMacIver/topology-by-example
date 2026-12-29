/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MoscowInitial.DiscreteProduct
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.ZMod.Basic

/-!
# The initial-segment subgroup

Send a finite vector to the tuple of all its truncations, each in a
discrete copy of the group of finite vectors. At each point every Gδ
containing it contains an entire initial-segment cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.MoscowInitial

open TopologicalSpace

/-- The finite vectors on the first uncountable ordinal. -/
abbrev V := OmegaOne →₀ ZMod 3

/-- A multiplicative copy of the vector group, with the discrete topology. -/
def Factor := Multiplicative V

instance : CommGroup Factor := inferInstanceAs (CommGroup (Multiplicative V))
instance : TopologicalSpace Factor := ⊥
instance : DiscreteTopology Factor := ⟨rfl⟩

/-- The product of the discrete copies. -/
abbrev G := OmegaOne → Factor

/-- Multiplicative notation for a vector. -/
def wrap (x : V) : Factor := Multiplicative.ofAdd x

/-- The vector denoted by an element of the factor. -/
def unwrap (x : Factor) : V := Multiplicative.toAdd x

/-- The initial-segment code. -/
def code : Multiplicative V →* G where
  toFun x i := wrap (x.toAdd.filter (· ≤ i))
  map_one' := by
    funext i
    change wrap ((0 : V).filter (· ≤ i)) = wrap 0
    apply congrArg wrap
    ext j
    simp [Finsupp.filter_apply]
  map_mul' x y := by
    funext i
    change wrap ((x.toAdd + y.toAdd).filter (· ≤ i)) =
      wrap (x.toAdd.filter (· ≤ i) + y.toAdd.filter (· ≤ i))
    rw [Finsupp.filter_add]

/-- The subgroup of codes. -/
def H := code.range

/-- An element of the subgroup as given by its finite vector. -/
def row (v : V) : H := ⟨code (Multiplicative.ofAdd v), ⟨Multiplicative.ofAdd v, rfl⟩⟩

theorem row_surj : Surjective row := by
  rintro ⟨x, v, rfl⟩
  exact ⟨v.toAdd,rfl⟩

theorem coord (v : V) (i j : OmegaOne) :
    unwrap ((row v).val i) j = if j ≤ i then v j else 0 := rfl

theorem open_bound {U : Set H} (hu : IsOpen U) {v : V} (hv : row v ∈ U) :
    ∃ a : OmegaOne, ∀ w : V, (∀ i ≤ a, w i = v i) → row w ∈ U := by
  obtain ⟨W,ho,rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨s, hs⟩ := finite_box ho (show (row v).val ∈ W from hv)
  obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable s.countable_toSet
  refine ⟨a, fun w hw ↦ hs (row w).val ?_⟩
  intro i hi
  change wrap (w.filter (· ≤ i)) = wrap (v.filter (· ≤ i))
  apply congrArg wrap
  ext j
  simp only [Finsupp.filter_apply]
  split
  · exact hw _ (le_trans ‹j ≤ i› (ha hi))
  rfl

theorem bound {U : Set H} (hu : IsGδ U) {v : V} (hv : row v ∈ U) :
    ∃ a : OmegaOne, ∀ w : V, (∀ i ≤ a, w i = v i) → row w ∈ U := by
  obtain ⟨W,ho,rfl⟩ := hu.eq_iInter_nat
  choose b hb using fun n ↦ open_bound (ho n) (mem_iInter.mp hv n)
  obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  exact ⟨a, fun w hw ↦ mem_iInter.mpr fun n ↦ hb n w
    (fun i hi ↦ hw i (hi.trans (ha (mem_range_self n))))⟩

end TopologyByExample.OpenProblems.Resolved.MoscowInitial
