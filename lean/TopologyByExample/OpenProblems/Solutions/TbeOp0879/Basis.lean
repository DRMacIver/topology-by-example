/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.SetTheory.Cardinal.SchroederBernstein

/-!
# Countable Hilbert bases

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open Set

/-- Every orthonormal subset of a separable Hilbert space is countable. -/
public theorem basis_countable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [TopologicalSpace.SeparableSpace H] {B : Set H}
    (hn : Orthonormal ℂ (Subtype.val : B → H)) : B.Countable := by
  have hdisc : IsDiscrete B := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro x hx
    refine ⟨{y | inner ℂ x y ≠ 0},
      isOpen_ne_fun (continuous_const.inner continuous_id) continuous_const, ?_⟩
    ext y
    rw [mem_singleton_iff]
    constructor
    · rintro ⟨hne, hy⟩
      by_contra he
      exact hne (hn.inner_eq_zero (i := ⟨x, hx⟩) (j := ⟨y, hy⟩)
        (fun e ↦ he (congrArg Subtype.val e.symm)))
    · intro he
      subst y
      exact ⟨show inner ℂ x x ≠ 0 from by
        simp [inner_self_eq_norm_sq_to_K, show ‖x‖ = 1 from hn.norm_eq_one ⟨x, hx⟩], hx⟩
  have hc : B.Countable :=
    (isLindelof_iff_lindelofSpace.mpr (inferInstance : LindelofSpace B)).countable_of_isDiscrete
      hdisc
  exact hc

/-- A separable infinite-dimensional Hilbert space has a basis indexed by ℕ. -/
public theorem countable_basis {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] [TopologicalSpace.SeparableSpace H] (h : ¬ FiniteDimensional ℂ H) :
    Nonempty (HilbertBasis ℕ ℂ H) := by
  classical
  obtain ⟨B, b, hb⟩ := exists_hilbertBasis ℂ H
  have hi : B.Infinite := by
    intro hf
    let := hf.fintype
    exact h (FiniteDimensional.of_finite_basis b.toOrthonormalBasis.toBasis hf)
  have hn := b.orthonormal
  rw [hb] at hn
  have hc := basis_countable hn
  obtain ⟨f, hf⟩ := countable_coe_iff.mpr hc
  obtain ⟨g, hg⟩ := Function.Embedding.schroeder_bernstein hf (hi.natEmbedding B).injective
  exact ⟨b.reindex (Equiv.ofBijective g hg)⟩

end TopologyByExample.OpenProblems.Solutions.PestovUnitary
