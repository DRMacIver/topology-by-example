/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.SchurBasic
public import TopologyByExample.Theorems.Banach.Operators.DualExtension
public import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Quotient
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Extensions of Schur spaces

In a Banach extension of two Schur spaces, a weakly null sequence has
norm-null image in the quotient. Subtracting a continuous lift reduces
the problem to the kernel. The same argument applied to the dual
extension preserves the property of having a Schur dual.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The Schur property is preserved by products. -/
theorem HasSchurProperty.prod (h : HasSchurProperty E) (k : HasSchurProperty F) :
    HasSchurProperty (E × F) := by
  intro x hx
  exact (h (fun n ↦ (x n).1) (fun u ↦ hx (u.comp (ContinuousLinearMap.fst ℝ E F)))).prodMk_nhds
    (k (fun n ↦ (x n).2) (fun u ↦ hx (u.comp (ContinuousLinearMap.snd ℝ E F))))

variable [CompleteSpace E] [CompleteSpace F] {q : E →L[ℝ] F}

/-- A Banach extension of Schur spaces has the Schur property. -/
theorem hasSchurProperty_of_ker_of_surjective (hq : Surjective q)
    (hk : HasSchurProperty q.ker) (hf : HasSchurProperty F) : HasSchurProperty E := by
  obtain ⟨σ, hσ, hr, hz⟩ := exists_section_of_open q (q.isOpenMap hq) hq
  intro x hx
  have ht := hf (q ∘ x) fun f ↦ hx (f.comp q)
  let u := σ ∘ q ∘ x
  have hu : Tendsto u atTop (𝓝 0) := (hσ.tendsto' _ _ hz).comp ht
  let v : ℕ → q.ker := fun n ↦ ⟨x n - u n, by
    change q (x n - σ (q (x n))) = 0
    rw [map_sub, hr, sub_self]⟩
  have hv : Tendsto v atTop (𝓝 0) := by
    refine hk v fun f ↦ ?_
    obtain ⟨g, rfl⟩ := surjective_transpose_of_isEmbedding q.ker.isEmbedding_subtypeL f
    change Tendsto (fun n ↦ g (x n - u n)) atTop (𝓝 0)
    simpa only [map_sub, comp_apply, sub_zero] using
      (hx g).sub ((g.continuous.tendsto' _ _ (map_zero g)).comp hu)
  have hv' : Tendsto (fun n ↦ x n - u n) atTop (𝓝 0) :=
    (q.ker.subtypeL.continuous.tendsto' _ _ (map_zero _)).comp hv
  simpa only [sub_add_cancel, zero_add] using hv'.add hu

/-- Having a Schur dual is preserved by Banach extensions. -/
theorem hasSchurProperty_dual_of_ker_of_surjective (hq : Surjective q)
    (hk : HasSchurProperty (StrongDual ℝ q.ker)) (hf : HasSchurProperty (StrongDual ℝ F)) :
    HasSchurProperty (StrongDual ℝ E) :=
  hasSchurProperty_of_ker_of_surjective
    (surjective_transpose_of_isEmbedding q.ker.isEmbedding_subtypeL)
    (hf.of_equiv (transposeKerEquiv q hq).symm) hk

/-- The Schur property for extensions, stated using the quotient by a closed subspace. -/
theorem hasSchurProperty_of_submodule_quotient (S : Submodule ℝ E) [IsClosed (S : Set E)]
    (hs : HasSchurProperty S) (hq : HasSchurProperty (E ⧸ S)) : HasSchurProperty E := by
  refine hasSchurProperty_of_ker_of_surjective (q := S.mkQL) S.mkQ_surjective ?_ hq
  rwa [show S.mkQL.ker = S from S.ker_mkQ]

/-- The Schur dual property for extensions by a closed subspace. -/
theorem hasSchurProperty_dual_of_submodule_quotient (S : Submodule ℝ E)
    [IsClosed (S : Set E)] (hs : HasSchurProperty (StrongDual ℝ S))
    (hq : HasSchurProperty (StrongDual ℝ (E ⧸ S))) : HasSchurProperty (StrongDual ℝ E) := by
  refine hasSchurProperty_dual_of_ker_of_surjective (q := S.mkQL) S.mkQ_surjective ?_ hq
  rwa [show S.mkQL.ker = S from S.ker_mkQ]

end TopologyByExample.Banach
