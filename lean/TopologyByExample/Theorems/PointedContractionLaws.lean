/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.TinyBundle046
import TopologyByExample.Theorems.ConnectednessExtremes
import Mathlib.Tactic.TypeStar

/-!
# Pointed contractions at every point

A pointed contraction at a single point suffices for a homotopy unit.
When a generic point is available, an intermediate map constant on the
closure of the basepoint gives a contraction fixing that basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.PointedContractions

variable {X : Type*} [TopologicalSpace X]

/-- Forget the fixed point of a pointed contraction. -/
theorem contractible [Nonempty X]
    (h : ∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) :
    ContractibleSpace X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨H⟩ := h x
  exact (contractible_iff_id_nullhomotopic X).mpr ⟨x, ⟨H.toHomotopy⟩⟩

/-- Constant multiplication at a point admitting a pointed contraction
makes that point a homotopy unit. -/
theorem admitsHSpace [Nonempty X]
    (h : ∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) :
    AdmitsHSpaceStructure X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨H⟩ := (h x).symm
  exact admitsHSpace_of_pointed_contraction x H

/-- In a subsingleton space the identity is already constant at each point. -/
theorem of_subsingleton [Subsingleton X] (x : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x} := by
  have h : ContinuousMap.id X = ContinuousMap.const X x := by
    ext
    exact Subsingleton.elim _ _
  rw [h]
  exact HomotopicRel.refl _

private theorem relative_of_specializes {f g : C(X, X)} (x : X)
    (h : ∀ y, f y ⤳ g y) (hx : f x = g x) : HomotopicRel f g {x} := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact ⟨{
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (g.continuous.comp continuous_snd) (f.continuous.comp continuous_snd) (fun p ↦ h p.2)
    map_zero_left := fun y ↦ by simp [S, Set.piecewise]
    map_one_left := fun y ↦ by simp [S, Set.piecewise]
    prop' := by rintro t _ rfl; simp [Set.piecewise, hx] }⟩

/-- A generic point gives a contraction relative to any prescribed point. -/
theorem of_generic [HasGenericPoint X] (x : X) :
    HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x} := by
  classical
  obtain ⟨p, hp⟩ := HasGenericPoint.out (X := X)
  let S := closure ({x} : Set X)
  let f : C(X, X) := ⟨S.piecewise (fun _ ↦ x) (fun _ ↦ p),
    isClosed_closure.continuous_piecewise_of_specializes continuous_const continuous_const
      (fun _ ↦ hp x)⟩
  have hxs : x ∈ S := subset_closure (mem_singleton x)
  have hx : f x = x := by simp [f, Set.piecewise, hxs]
  refine (relative_of_specializes (f := f) (g := ContinuousMap.id X) x ?_ hx).symm.trans
    (relative_of_specializes x ?_ hx)
  · intro y
    change S.piecewise (fun _ ↦ x) (fun _ ↦ p) y ⤳ y
    by_cases hy : y ∈ S
    · simpa only [piecewise_eq_of_mem _ _ _ hy] using specializes_iff_mem_closure.mpr hy
    simpa only [piecewise_eq_of_notMem _ _ _ hy] using hp y
  · intro y
    change S.piecewise (fun _ ↦ x) (fun _ ↦ p) y ⤳ x
    by_cases hy : y ∈ S
    · rw [piecewise_eq_of_mem _ _ _ hy]
    simpa only [piecewise_eq_of_notMem _ _ _ hy] using hp x

end TopologyByExample.PointedContractions
