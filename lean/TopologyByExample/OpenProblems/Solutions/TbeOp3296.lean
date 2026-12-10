/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3296.Affine
public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

/-!
# TBE-OP-3296: the affine group of a Banach space need not be minimal

Dikranjan and Megrelishvili (*Minimality conditions in topological groups*, in *Recent Progress in
General Topology III*, Question 6.6) ask for which infinite-dimensional normed spaces `V` the
affine group `V ⋊ GL(V)`, with the uniform (operator norm) topology on `GL(V)`, is minimal. The
catalogue statement `AffineGroupBanachSpaceIsMinimal` asks whether it is minimal for every real
Banach space. It is not: it fails for the nonseparable Hilbert space `ℓ²(ℝ)`.

Let `K` be the subgroup of linear isometries. Identity neighbourhoods `U · K(F)`, where `U` is an
original identity neighbourhood and `K(F)` is the centralizer in `K` of a finite set `F`, define a
coarser group topology, because `K` normalizes the isometry-invariant basic balls
(`TopologyByExample.OpenProblems.Solutions.TbeOp3296.Centralizers`,
`TopologyByExample.OpenProblems.Solutions.TbeOp3296.Affine`). It is Hausdorff because the affine
group has trivial centre. In a nonseparable Hilbert space every finite `F` has a separable closed
reducing subspace containing its translation vectors; the reflection in that subspace lies in
`K(F)` at operator norm distance `2` from the identity, so the new topology is strictly coarser.
This settles only the universal question as formalized; the separable case (for instance `ℓ²`,
catalogued separately) is not addressed.

The proof was found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean. No published source recording this answer was found; the result is not
claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Submodule
open scoped InnerProductSpace ENNReal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3296

private abbrev Hilbert := lp (fun _ : ℝ => ℝ) 2

private lemma support_countable (v : Hilbert) : (Function.support fun i => v i).Countable := by
  have h := (lp.memℓp v).summable (by norm_num)
  simpa [Function.support] using h.countable_support

private lemma reducing_reflection (S : Finset Hilbert) (T : Finset (Hilbert →L[ℝ] Hilbert)) :
    ∃ e : Hilbert ≃ₗᵢ[ℝ] Hilbert, (∀ v ∈ S, e v = v) ∧
      (∀ t ∈ T, ∀ v, e (t v) = t (e v)) ∧ ∃ z, ‖z‖ = 1 ∧ e z = -z := by
  classical
  let action (t : T × Bool) : Hilbert →L[ℝ] Hilbert :=
    if t.2 then t.1.val else t.1.val.adjoint
  let eval (p : List (T × Bool) × S) : Hilbert :=
    p.1.foldr (fun t v => action t v) p.2.val
  let R := range eval
  let M := span ℝ R
  let W := M.topologicalClosure
  have hclosed : IsClosed (W : Set Hilbert) := M.isClosed_topologicalClosure
  have : CompleteSpace W := hclosed.completeSpace_coe
  have hRW : R ⊆ W := fun _ hv => M.le_topologicalClosure (subset_span hv)
  have hW (t : T × Bool) : W ≤ W.comap (action t).toLinearMap := by
    apply M.topologicalClosure_minimal
    · apply span_le.mpr
      rintro _ ⟨⟨l, v⟩, rfl⟩
      exact hRW ⟨(t :: l, v), rfl⟩
    · exact hclosed.preimage (action t).continuous
  have hfix (x) (hx : x ∈ W) := reflection_mem_subspace_eq_self hx
  have hneg (x) (hx : x ∈ Wᗮ) := reflection_mem_subspace_orthogonalComplement_eq_neg hx
  refine ⟨W.reflection, ?_, ?_, ?_⟩
  · intro v hv
    exact hfix v (hRW ⟨([], ⟨v, hv⟩), rfl⟩)
  · intro t ht v
    have hpos {x : Hilbert} (hx : x ∈ W) : t x ∈ W := hW (⟨t, ht⟩, true) hx
    have hadj {x : Hilbert} (hx : x ∈ W) : t.adjoint x ∈ W := hW (⟨t, ht⟩, false) hx
    have horth {x : Hilbert} (hx : x ∈ Wᗮ) : t x ∈ Wᗮ := by
      intro y hy
      rw [← t.adjoint_inner_left]
      exact hx _ (hadj hy)
    obtain ⟨p, hp, q, hq, rfl⟩ := exists_add_mem_mem_orthogonal (K := W) v
    rw [map_add, map_add, hfix _ (hpos hp), hneg _ (horth hq), map_add, hfix _ hp, hneg _ hq,
      map_add, map_neg]
  · let C := ⋃ p, Function.support (fun i => eval p i)
    have hC : C.Countable := countable_iUnion fun p => support_countable (eval p)
    obtain ⟨i, hi⟩ : Cᶜ.Nonempty := by
      by_contra hn
      have hu : C = univ := by simpa only [not_nonempty_iff_eq_empty, compl_empty_iff] using hn
      exact not_countable_univ (α := ℝ) (hu ▸ hC)
    let z : Hilbert := lp.single 2 i 1
    have hz (x) (hx : x ∈ R) : x i = 0 := by
      obtain ⟨p, rfl⟩ := hx
      by_contra h
      exact hi (mem_iUnion.mpr ⟨p, h⟩)
    have hin : M ≤ (ℝ ∙ z)ᗮ := by
      apply span_le.mpr
      intro x hx
      apply mem_orthogonal_singleton_iff_inner_right.mpr
      simp [z, lp.inner_single_left, hz x hx]
    have ho : z ∈ Wᗮ := by
      change z ∈ M.topologicalClosureᗮ
      rw [orthogonal_closure]
      intro x hx
      exact (mem_orthogonal_singleton_iff_inner_left.mp (hin hx))
    exact ⟨z, by simp [z, lp.norm_single (by norm_num : (0 : ℝ≥0∞) < 2)],
      hneg z ho⟩

/-- The operator-norm affine group of the real Hilbert space indexed by the reals admits a
strictly coarser Hausdorff group topology. -/
theorem disproved : ¬ RecentProgress3Part1.AffineGroupBanachSpaceIsMinimal :=
  disprove_of_reflections reducing_reflection

end TopologyByExample.OpenProblems.Solutions.TbeOp3296
