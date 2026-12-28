/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsPointed
public import TopologyByExample.OpenProblems.Resolved.DimensionGapsCycle
public import TopologyByExample.OpenProblems.Resolved.DimensionGapsCriterion
import Mathlib.Tactic

/-!
# A homogeneous indecomposable metric continuum of dimension at least two

The graph tower method of TBE-OP-0172, inspired by the combinatorial
Menger curve of Panagiotopoulos and Solecki, is used with a restricted
class of epimorphisms. Square labelings lift through every projection.
A localized four-cycle gives the two sheets needed for indecomposability,
and back and forth modulo a marked clique establishes homogeneity.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

/-- Genericity supplies both sheets over each vertex with all changes of
sheet confined to the fiber of the specified vertex. -/
theorem Generic.sheets {S : GraphSeq} (h : Generic S) : Sheets S := by
  intro n a
  let C := Cycle.cover a
  have hc : Good (proj C) := ⟨_, Has.cov C (Cycle.flat a)⟩
  obtain ⟨m, hm, u, -, eq⟩ := h.extend n _ ((Cycle.core a).relative.good.comp hc)
  have key (z : (S.obj m).V) : S.π hm.le z = (u z).1.1 :=
    congrArg (fun f : GraphEpi (S.obj m) (S.obj n) ↦ f z) eq.symm
  refine ⟨m, hm.le, fun z ↦ (u z).2, ?_, ?_⟩
  · intro x y he hx
    have e := (u.hom he).2
    have ne : (u x).1.1 ≠ a := by rwa [← key]
    have tag : Cycle.tag a (u x).1 = 0 := by simp [Cycle.tag, ne]
    rw [tag] at e
    simpa [Cycle.go] using e
  · intro b i
    obtain ⟨z, hz⟩ := u.onto ((b, 0), i)
    exact ⟨z, by rw [key, hz], congrArg Prod.snd hz⟩

/-- There is a homogeneous indecomposable metric continuum whose covering
dimension exceeds one. -/
theorem op0118 : ¬ ContinuaAndDimension.HomogeneousIndecomposableOneDimensional := by
  obtain ⟨S, h⟩ := generic_exists
  exact counterexample S h.trans h.flexible h.sheets (fun _ ↦ (h.good _).lifts) h.all

end TopologyByExample.OpenProblems.Resolved.SquareTower
