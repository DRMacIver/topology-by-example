/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanSierpinski.Null
public import TopologyByExample.Theorems.BooleanSierpinski.Meagre
public import TopologyByExample.Theorems.BooleanSierpinski.Difference

/-!
# A meagre square and meagre higher powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open scoped Pointwise

variable {X : Type*} [TopologicalSpace X] {S : Set ℝ}

/-- The product obstruction applies to every topology in which
ordinary projections are continuous and nonempty open sets always
project to sets of positive outer measure. -/
theorem NullTuples.meagre_square (hs : NullTuples S) {f : X → ℝ} (hc : Continuous f)
    (hr : range f ⊆ S) (hf : ∀ U, IsOpen U → U.Nonempty → volume (f '' U) ≠ 0) :
    IsMeagre (univ : Set (X × X)) :=
  meagre_product hc hc hf hf (hs.meagre_difference.mono (Set.sub_subset_iff.mpr
    fun _ h _ k ↦ Set.sub_mem_sub (hr h) (hr k)))

/-- A meagre square forces meagreness in every power with two
distinct coordinates. -/
theorem meagre_power_of_square (h : IsMeagre (univ : Set (X × X)))
    (I : Type*) [Nontrivial I] : IsMeagre (univ : Set (I → X)) := by
  classical
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  let p := fun x : I → X ↦ (x i, x j)
  have hp : Continuous p := (continuous_apply _).prodMk (continuous_apply _)
  suffices ho : ∀ W, IsOpen W → W.Nonempty → (interior (closure (p '' W))).Nonempty by
    exact (meagre_preimage hp ho h).mono (subset_univ _)
  rintro W hw ⟨x, hx⟩
  let g := fun a : X × X ↦ fun k : I ↦ if k = i then a.1 else if k = j then a.2 else x k
  have hg : Continuous g := by
    apply continuous_pi
    intro k
    by_cases hi : k = i
    · simpa [g, hi] using (continuous_fst : Continuous (Prod.fst : X × X → X))
    by_cases hj : k = j
    · simpa [g, hj, hij.symm] using (continuous_snd : Continuous (Prod.snd : X × X → X))
    simpa [g, hi, hj] using (continuous_const (y := x k) : Continuous (fun _ : X × X ↦ x k))
  have he : g (p x) = x := by
    funext k
    dsimp [g, p]
    split_ifs <;> subst_vars <;> rfl
  have hs : g ⁻¹' W ⊆ p '' W := fun a ha ↦ ⟨_, ha, by simp [p, g, hij.symm]⟩
  exact ⟨p x, interior_maximal (hs.trans subset_closure) (hw.preimage hg) (by simpa [he] using hx)⟩

/-- In particular the square of the measure-algebra refinement is meagre. -/
theorem meagre_square (hf : volume S ≠ ∞) (hs : NullTuples S) :
    IsMeagre (univ : Set (Space S × Space S)) :=
  hs.meagre_square continuous_project (range_subset_iff.mpr mem_base)
    (fun _ ↦ positive_open hf)

/-- All higher powers, including the countable power, are meagre. -/
theorem meagre_power (hf : volume S ≠ ∞) (hs : NullTuples S) (I : Type*) [Nontrivial I] :
    IsMeagre (univ : Set (I → Space S)) :=
  meagre_power_of_square (meagre_square hf hs) I

end TopologyByExample.BooleanSierpinski
