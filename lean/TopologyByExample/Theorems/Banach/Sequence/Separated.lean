/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Density
public import Mathlib.Analysis.Normed.Module.RieszLemma

/-!
# Large separated subsets of a normed sphere

Apply Riesz's lemma along an initial ordinal. Every proper initial
segment has closed span of smaller density, or finite dimension in
the separable case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinal Cardinals

universe u v w z

open scoped Ordinal

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The unit sphere of an infinite-dimensional space contains
uniformly separated families as large as the density character. -/
theorem exists_separated_unit_family (hi : ¬ FiniteDimensional ℝ E) {I : Type u}
    (hc : #I ≤ density E) {r : ℝ} (hr : r < 1) :
    ∃ x : I → E, (∀ i, ‖x i‖ = 1) ∧ ∀ i j, i ≠ j → r ≤ dist (x i) (x j) := by
  obtain ⟨o, w, hord⟩ := exists_ord_eq_type_lt I
  have h (i : I) (f : Iio i → E) :
      ∃ x : E, ‖x‖ = 1 ∧ ∀ j, r ≤ dist x (f j) := by
    let S := (Submodule.span ℝ (range f)).topologicalClosure
    have hn : S ≠ ⊤ := span_closure_ne_top_of_mk_lt_density hi
      (mk_range_le.trans_lt ((mk_Iio_lt i hord).trans_le hc))
    obtain ⟨x, -, hx, hx'⟩ := riesz_lemma_of_lt_one
      (Submodule.isClosed_topologicalClosure _) (exists_mem_notMem_of_lt (lt_top_iff_ne_top.mpr hn)
        |>.imp fun _ h ↦ h.2) hr
    refine ⟨x, hx, fun j ↦ ?_⟩
    rw [dist_eq_norm]
    exact hx' _ ((Submodule.span ℝ (range f)).le_topologicalClosure
      (Submodule.subset_span (mem_range_self j)))
  choose step hs hd using h
  let x : I → E := wellFounded_lt.fix fun i a ↦ step i (fun j ↦ a j.val j.property)
  have hx (i) : x i = step i (fun j ↦ x j.val) := wellFounded_lt.fix_eq _ i
  have hm (i j) (hij : j < i) : r ≤ dist (x i) (x j) := by
    rw [hx i]
    exact hd i _ ⟨j, hij⟩
  refine ⟨x, fun i ↦ by rw [hx i, hs], fun i j hne ↦ ?_⟩
  rcases hne.lt_or_gt with h | h
  · rw [dist_comm]
    exact hm _ _ h
  exact hm _ _ h

end TopologyByExample.Banach
