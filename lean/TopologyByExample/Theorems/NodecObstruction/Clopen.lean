/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CrowdedLuzin
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Coding a countable clopen π-base in a crowded Polish space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecObstruction

open Cardinals SetTheory

universe u

/-- The code records membership of all the chosen clopen sets.
We use the closure of its range to obtain a Polish target. -/
structure Code (X : Type u) [TopologicalSpace X] where
  /-- The index set. -/
  I : Type u
  /-- The index set is countable. -/
  countable : Countable I
  /-- The tests are clopen. -/
  test : I → Clopens X
  /-- Every nonempty open set contains a nonempty test. -/
  refines : ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ i, (test i : Set X).Nonempty ∧ (test i : Set X) ⊆ U

namespace Code

variable {X : Type*} [TopologicalSpace X] (c : Code X)

open Classical in
/-- The map into the cube of bits. -/
def bits (x : X) (i : c.I) : Fin 2 := LocallyConstant.ofIsClopen (c.test i).isClopen x

/-- The Polish target. -/
abbrev Target := ↥(closure (range c.bits))

/-- The target is closed in a countable power of a finite discrete space. -/
instance : PolishSpace c.Target := by
  have := c.countable
  have : PolishSpace (c.I → Fin 2) := {}
  exact isClosed_closure.polishSpace

/-- The map with codomain restricted to the closure of the range. -/
def label (x : X) : c.Target := ⟨c.bits x, subset_closure (mem_range_self _)⟩

theorem continuous_label : Continuous c.label := by
  classical
  exact (continuous_pi fun i ↦
    (LocallyConstant.ofIsClopen (c.test i).isClopen).continuous).subtype_mk _

theorem dense : DenseRange c.label := by
  have h : DenseRange (inclusion (subset_closure (s := range c.bits))) :=
    (denseRange_inclusion_iff subset_closure).mpr Subset.rfl
  exact h.comp rangeFactorization_surjective.denseRange (continuous_inclusion _)

/-- Every nonempty open set contains the nonempty preimage of an
open set in the target. -/
theorem pull {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ V : Set c.Target, IsOpen V ∧ (c.label ⁻¹' V).Nonempty ∧ c.label ⁻¹' V ⊆ U := by
  classical
  obtain ⟨i, hi, hs⟩ := c.refines U ho hn
  let V := {z : c.Target | z.val i = 0}
  have hv : IsOpen V := by
    change IsOpen ((fun z : c.Target ↦ z.val i) ⁻¹' ({0} : Set (Fin 2)))
    exact (isOpen_discrete _).preimage ((continuous_apply _).comp continuous_subtypeVal)
  have h : c.label ⁻¹' V = (c.test i : Set X) :=
    LocallyConstant.ofIsClopen_fiber_zero (c.test i).isClopen
  exact ⟨V, hv, h.symm ▸ hi, h.symm ▸ hs⟩

theorem nowhere {F : Set c.Target} (hc : IsClosed F) (hn : IsNowhereDense F) :
    IsNowhereDense (c.label ⁻¹' F) := by
  rw [(hc.preimage c.continuous_label).isNowhereDense_iff]
  apply not_nonempty_iff_eq_empty.mp
  intro hu
  obtain ⟨V, hv, ⟨x, hx⟩, hs⟩ := c.pull isOpen_interior hu
  have hh : V ⊆ F := (c.dense.subset_closure_image_preimage_of_isOpen hv).trans
    (closure_minimal (image_subset_iff.mpr (hs.trans interior_subset)) hc)
  have : c.label x ∈ interior F := interior_maximal hh hv hx
  rwa [hc.isNowhereDense_iff.mp hn] at this

theorem crowded (hp : ∀ x : X, IsNowhereDense ({x} : Set X)) :
    ¬ HasIsolatedPoint c.Target := by
  rintro ⟨z, hz⟩
  obtain ⟨x, hx⟩ := c.dense.exists_mem_open hz (singleton_nonempty _)
  let U := c.label ⁻¹' {z}
  have hu : IsOpen U := hz.preimage c.continuous_label
  have hd := interior_eq_empty_iff_dense_compl.mp (hp x)
  obtain ⟨V, _, ⟨y, hy⟩, hs⟩ := c.pull (hu.inter isClosed_closure.isOpen_compl)
    (dense_iff_inter_open.mp hd U hu ⟨x, hx⟩)
  have he : c.label x = c.label y :=
    (mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp (hs hy).1).symm
  exact (hs (show x ∈ c.label ⁻¹' V from by rw [mem_preimage, he]; exact hy)).2
    (subset_closure rfl)

include c in
theorem thin (h : ¬ ExistsLuzinSet) (hp : ∀ x : X, IsNowhereDense ({x} : Set X))
    {A : Set X} (hu : ¬ A.Countable) :
    ∃ D : Set X, D ⊆ A ∧ IsNowhereDense D ∧ ¬ D.Countable := by
  have : Nonempty X := by
    cases isEmpty_or_nonempty X with
    | inl he => exact (hu (Set.to_countable A)).elim
    | inr hn => exact hn
  have : Nonempty c.Target := ⟨c.label (Classical.arbitrary X)⟩
  obtain ⟨F, hc, hn, he⟩ := uncountable_nowhere_dense h (c.crowded hp) hu c.label
  exact ⟨_, inter_subset_left, (c.nowhere hc hn).mono inter_subset_right, he⟩

end Code

end TopologyByExample.NodecObstruction
