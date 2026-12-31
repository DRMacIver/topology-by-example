/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Theorems.AlphaTwoLargeRules
import all TopologyByExample.Theorems.AlphaTwoLargeCube
import Mathlib.Topology.Order.Lattice

/-!
# Closed families of coordinates and maxima

For a small projection whose image contains the binary cube, countable
compactness and separability localize a candidate limit of maxima to
finitely many indices. This uses the lifting lemma for open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LargeTower

open ArhangelskiiTkachenkoGroups2 CardinalCharacteristics


open Alpha.LargeTower

variable {X : Type} [TopologicalSpace X] {p : X → Target} (hp : Continuous p)

private theorem eval (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

include hp

/-- Pointwise maximum of two coordinates, including the case of equal indices. -/
def pair (i j : OmegaOne) : CpSpace X :=
  ⟨fun x ↦ max (p x i) (p x j),
    ((continuous_apply i).comp hp).max ((continuous_apply j).comp hp)⟩

/-- Restrict the available pairs by a relation on their indices. -/
def family (R : OmegaOne → OmegaOne → Prop) : Set (CpSpace X) :=
  {f | ∃ i j, R i j ∧ pair hp i j = f}

variable [SeparableSpace X] [CountablyCompactSpace X] (h : ℵ₁ < pseudoIntersectionNumber)

include h in
private theorem finite_test (f : CpSpace X) (hf : ∀ x, p x = 0 → f.val x = 0) :
    ∃ s : Finset OmegaOne, ∀ x, (∀ i ∈ s, p x i = 0) → f.val x < 1 := by
  by_contra! hn
  let U := {x | (1 : ℝ) / 2 < f.val x}
  have hu : IsOpen U := isOpen_lt continuous_const f.property
  have ht : (0 : Target) ∈ closure (p '' U) := by
    refine mem_closure_iff.mpr fun V hv hz ↦ ?_
    obtain ⟨s, A, ha, hs⟩ := isOpen_pi_iff.mp hv _ hz
    obtain ⟨x, hx, he⟩ := hn s
    refine ⟨p x, hs ?_, x, (by norm_num : (1 : ℝ) / 2 < 1).trans_le he, rfl⟩
    intro i hi
    rw [hx i hi]
    exact (ha i hi).2
  obtain ⟨x, hx, he⟩ := lift_open (small_tests h) hp hu ht
  have hcl : closure U ⊆ {y | (1 : ℝ) / 2 ≤ f.val y} :=
    closure_minimal (fun y ha ↦ (show (1 : ℝ) / 2 < f.val y from ha).le)
      (isClosed_le continuous_const f.property)
  have : (1 : ℝ) / 2 ≤ f.val x := hcl hx
  rw [hf x he] at this
  norm_num at this

variable (hb : range bits ⊆ range p)

include h hb in
theorem family_closed (R : OmegaOne → OmegaOne → Prop) : IsClosed (family hp R) := by
  classical
  have : T1Space (CpSpace X) := inferInstanceAs (T1Space {f : X → ℝ // Continuous f})
  refine isClosed_of_closure_subset fun f hf ↦ ?_
  have hzero (x) (hx : p x = 0) : f.val x = 0 := by
    have hs : family hp R ⊆ {u : CpSpace X | u.val x = 0} := by
      rintro _ ⟨i, j, -, rfl⟩
      change max (p x i) (p x j) = 0
      simp [hx]
    exact closure_minimal hs (isClosed_eq (eval x) continuous_const) hf
  obtain ⟨s, hs⟩ := finite_test hp h f hzero
  let b (i : OmegaOne) := if i ∈ s then false else true
  obtain ⟨x, hx⟩ := hb (mem_range_self b)
  have hval (i) : p x i = if i ∈ s then 0 else 1 := by
    rw [hx]
    by_cases hi : i ∈ s <;> simp [bits, b, hi]
  have hx' : f.val x < 1 := hs x fun i hi ↦ by rw [hval i, ite_eq_left hi]
  let U := {u : CpSpace X | u.val x < 1}
  have hu : IsOpen U := isOpen_lt (eval x) continuous_const
  let B := (fun z : OmegaOne × OmegaOne ↦ pair hp z.1 z.2) ''
    ((s : Set OmegaOne) ×ˢ (s : Set OmegaOne))
  have hB : B.Finite := (s.finite_toSet.prod s.finite_toSet).image _
  have hsub : U ∩ family hp R ⊆ B ∩ family hp R := by
    rintro f ⟨hu, hf⟩
    refine ⟨?_, hf⟩
    obtain ⟨i, j, -, rfl⟩ := hf
    change max (p x i) (p x j) < 1 at hu
    rw [max_lt_iff, hval, hval] at hu
    refine ⟨(i, j), ⟨?_, ?_⟩, rfl⟩
    · change i ∈ s
      by_contra hi
      rw [ite_eq_right hi] at hu
      exact (lt_irrefl 1) hu.1
    change j ∈ s
    by_contra hj
    rw [ite_eq_right hj] at hu
    exact (lt_irrefl 1) hu.2
  have hmem : f ∈ closure (U ∩ family hp R) := by
    refine mem_closure_iff.mpr fun V hv hvf ↦ ?_
    obtain ⟨g, ⟨hg, hg'⟩, hgf⟩ := mem_closure_iff.mp hf _ (hv.inter hu) ⟨hvf, hx'⟩
    exact ⟨g, hg, hg', hgf⟩
  exact (closure_minimal hsub (hB.inter_of_left _).isClosed hmem).2

omit [SeparableSpace X] [CountablyCompactSpace X] in
include hb in
theorem disjoint_families : Disjoint (family hp Eq) (family hp Ne) := by
  classical
  apply disjoint_left.mpr
  rintro _ ⟨i, _, rfl, rfl⟩ ⟨k, l, hkl, he⟩
  let b (j : OmegaOne) := if j = i then false else true
  obtain ⟨x, hx⟩ := hb (mem_range_self b)
  have hm : max (p x k) (p x l) = max (p x i) (p x i) :=
    congrArg (fun f : CpSpace X ↦ f.val x) he
  rw [hx] at hm
  by_cases hki : k = i
  · subst k
    simp [bits, b, hkl.symm] at hm
  by_cases hli : l = i <;> simp [bits, b, hki, hli] at hm

end TopologyByExample.OpenProblems.Resolved.LargeTower
