/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Compactness.Paracompact

/-!
# Splitting finitely many open sets in a fiber

In a fiber with no isolated points, finitely many nonempty relatively open sets can
be met on both sides of a pair of open sets with disjoint closures. For an open map,
each of these incidences persists on a neighborhood in the base.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] {f : X → Y}

/-- No point of any fiber is isolated in its fiber. -/
def CrowdedFibers (f : X → Y) : Prop :=
  ∀ x, ∀ U : Set X, IsOpen U → x ∈ U → ∃ z ∈ U, f z = f x ∧ z ≠ x

/-- A relatively open neighborhood in a crowded fiber avoids any given finite set. -/
theorem avoid_finite [T1Space X] (hc : CrowdedFibers f) {U : Set X} (hU : IsOpen U)
    {x : X} (hx : x ∈ U) {D : Set X} (hD : D.Finite) :
    ∃ z ∈ U, f z = f x ∧ z ∉ D := by
  classical
  let V := U \ (D \ {x})
  have ho : IsOpen V := hU.sdiff (hD.subset sdiff_subset).isClosed
  obtain ⟨z,hz,hf,hn⟩ := hc x V ho ⟨hx,fun h ↦ h.2 rfl⟩
  exact ⟨z,hz.1,hf,fun hd ↦ hz.2 ⟨hd,hn⟩⟩

/-- Simultaneous splitting of finitely many open sets on and near a fiber. -/
theorem split [TopologicalSpace Y] [T4Space X] (hf : IsOpenMap f) (hc : CrowdedFibers f)
    {ι : Type} [Finite ι] (y : Y) (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hh : ∀ i, y ∈ f '' U i) :
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ Disjoint (closure A) (closure B) ∧
      ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧
        ∀ i, V ⊆ f '' (U i ∩ A) ∧ V ⊆ f '' (U i ∩ B) := by
  classical
  choose a ha hfa using hh
  have ex (i : ι) : ∃ b ∈ U i, f b = y ∧ b ∉ range a := by
    obtain ⟨z,hz,he,hn⟩ := avoid_finite hc (ho i) (ha i) (finite_range a)
    exact ⟨z,hz,he.trans (hfa i),hn⟩
  choose b hb hfb hd using ex
  have hdis : Disjoint (range a) (range b) := by
    apply disjoint_left.mpr
    rintro _ h ⟨i,rfl⟩
    exact hd i h
  obtain ⟨g,h0,h1,_⟩ := exists_continuous_zero_one_of_isClosed
    (finite_range a).isClosed (finite_range b).isClosed hdis
  let A := g ⁻¹' Iio (1/3 : ℝ)
  let B := g ⁻¹' Ioi (2/3 : ℝ)
  have hA : IsOpen A := isOpen_Iio.preimage g.continuous
  have hB : IsOpen B := isOpen_Ioi.preimage g.continuous
  refine ⟨A,B,hA,hB,?_,⋂ i, (f '' (U i ∩ A)) ∩ (f '' (U i ∩ B)),?_,?_,?_⟩
  · apply disjoint_left.mpr
    intro x hx hy
    have hle : g x ≤ 1/3 := closure_minimal (fun _ h ↦ le_of_lt h)
      (isClosed_Iic.preimage g.continuous) hx
    have hge : 2/3 ≤ g x := closure_minimal (fun _ h ↦ le_of_lt h)
      (isClosed_Ici.preimage g.continuous) hy
    linarith
  · exact isOpen_iInter_of_finite fun i ↦
      (hf _ ((ho i).inter hA)).inter (hf _ ((ho i).inter hB))
  · apply mem_iInter.mpr
    intro i
    refine ⟨⟨a i,⟨ha i,?_⟩,hfa i⟩,⟨b i,⟨hb i,?_⟩,hfb i⟩⟩
    · change g (a i) < 1/3
      rw [h0 (mem_range_self i)]
      norm_num
    · change 2/3 < g (b i)
      rw [h1 (mem_range_self i)]
      norm_num
  · intro i
    exact ⟨(iInter_subset _ i).trans inter_subset_left,
      (iInter_subset _ i).trans inter_subset_right⟩

end TopologyByExample.OpenProblems.Solutions.Bula
