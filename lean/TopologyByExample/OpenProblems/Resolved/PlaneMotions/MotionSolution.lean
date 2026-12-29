/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PlaneMotions.MotionClosed
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Algebra.ConstMulAction

/-!
# A solvable h-complete group failing categorical compactness

The translations through integers form a closed discrete subgroup of the plane
motion group. Pair them with the corresponding characters on the real line.
The resulting graph is closed, whereas its projection is a countably infinite
subgroup of a compact group and thus cannot be closed.

T. Banakh (*Categorically closed topological groups*, 2017, Example 10.3) gave this group as
an answer to the question. The same group appears as `TbeOp1173.PlaneMotion`, where it is
shown to be totally minimal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PlaneMotions

open Opit2Ch38To55

private def char (n : ℤ) (t : ℝ) := Circle.exp (n * t)

private theorem char_add (n m : ℤ) : char (n + m) = char n * char m := by
  ext t : 1
  simp [char, add_mul, Circle.exp_add]

private theorem char_inj : Injective char := by
  intro n m h
  by_contra hn
  have he : char (n - m) = 1 := by
    apply mul_right_cancel (b := char m)
    rw [← char_add, sub_add_cancel, one_mul, h]
  have hnm : ((n - m : ℤ) : ℝ) ≠ 0 := by exact_mod_cast sub_ne_zero.mpr hn
  have e := congrFun he (Real.pi / ((n - m : ℤ) : ℝ))
  apply Circle.exp_pi_ne_one
  change Circle.exp (((n - m : ℤ) : ℝ) * (Real.pi / ((n - m : ℤ) : ℝ))) = 1 at e
  rwa [mul_div_cancel₀ _ hnm] at e

private def chars : Subgroup (ℝ → Circle) where
  carrier := range char
  one_mem' := ⟨0, by ext; simp [char]⟩
  mul_mem' := by
    rintro _ _ ⟨n, rfl⟩ ⟨m, rfl⟩
    exact ⟨_, char_add n m⟩
  inv_mem' := by
    rintro _ ⟨n, rfl⟩
    exact ⟨-n, by ext; simp [char, Circle.exp_neg]⟩

private theorem not_closed : ¬ IsClosed (range char) := by
  intro h
  let : CompactSpace chars := isCompact_iff_compactSpace.mp h.isCompact
  let : Countable chars := (countable_range char).to_subtype
  obtain ⟨a, ha⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun y : chars ↦ {y}) (fun _ ↦ isClosed_singleton)
    (eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, rfl⟩)
  obtain ⟨b, hb⟩ := ha
  have hba : b = a := interior_subset hb
  subst b
  let : DiscreteTopology chars :=
    (MulAction.IsPretransitive.discreteTopology_iff chars a).mpr
      (interior_eq_iff_isOpen.mp (Subset.antisymm interior_subset (singleton_subset_iff.mpr hb)))
  have : (range char).Finite := finite_coe_iff.mp (finite_of_compact_of_discrete (X := chars))
  exact infinite_range_of_injective char_inj this

private def graph (n : ℤ) : Motion × (ℝ → Circle) := (shift n, char n)

private def witness : Subgroup (Motion × (ℝ → Circle)) where
  carrier := range graph
  one_mem' := ⟨0, Prod.ext (by simp [graph]) (by ext; simp [graph, char])⟩
  mul_mem' := by
    rintro _ _ ⟨n, rfl⟩ ⟨m, rfl⟩
    exact ⟨n + m, Prod.ext (by simp [graph]) (char_add n m)⟩
  inv_mem' := by
    rintro _ ⟨n, rfl⟩
    refine ⟨-n, Prod.ext ?_ ?_⟩
    · apply Motion.ext <;> simp [graph]
    · ext; simp [graph, char, Circle.exp_neg]

private theorem graph_closed : IsClosed (witness : Set (Motion × (ℝ → Circle))) := by
  let p (x : Motion × (ℝ → Circle)) := x.1.v.re
  have hp : Continuous p := Complex.continuous_re.comp (cont_v.comp continuous_fst)
  have hg : IsProperMap (p ∘ graph) := by
    rw [show p ∘ graph = ((↑) : ℤ → ℝ) by ext; simp [p, graph]]
    exact Int.isClosedEmbedding_coe_real.isProperMap
  exact (isProperMap_of_comp_of_t2 continuous_of_discreteTopology hp hg).isClosedMap.isClosed_range

theorem not_ccompact : ¬ IsCCompactGroup Motion := by
  intro h
  have hs := h.2.2 (ℝ → Circle) inferInstance inferInstance witness graph_closed
  change IsClosed (Prod.snd '' range graph) at hs
  rw [← range_comp] at hs
  exact not_closed hs

/-- A negative answer to TBE-OP-2399. -/
theorem op2399 : ¬ DikranjanShakhmatovSolvableHCompleteIsCCompact :=
  fun h ↦ not_ccompact (h Motion solvable complete)

end TopologyByExample.OpenProblems.Resolved.PlaneMotions
