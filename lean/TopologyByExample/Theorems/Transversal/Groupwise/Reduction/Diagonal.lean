/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Assembly
public import TopologyByExample.Theorems.Transversal.Embedding
public import TopologyByExample.Theorems.AlphaJoins.Refinements
import TopologyByExample.Theorems.AlphaProductsCountable
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaJoins.Refinements

/-!
# Detecting a common refinement in a power

Code each natural number once on each branch. The resulting tuples reproduce
convergence of sets in the common refinement. An ordinary full
dichotomy at the constant zero tuple therefore implies the same
dichotomy for the given refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Transversal.Reduction

variable {I : Type} {T : I → TopologicalSpace ℕ} {a : ℕ}

namespace Branches

variable (B : Branches I)

/-- The map sending each integer to its copies on all the branches
preserves and reflects convergence of sets at the designated points. -/
theorem diagonal_iff (T : I → TopologicalSpace ℕ) (a : ℕ) (A : Set ℕ) :
    @Converges (I → ℕ) (@Pi.topologicalSpace I (fun _ ↦ ℕ) fun _ ↦ B.top T a)
      (fun _ ↦ 0) ((fun n i ↦ B.code i n) '' A) ↔ @Converges ℕ (⨅ i, T i) a A := by
  let := B.top T a
  let d (n : ℕ) (i : I) := B.code i n
  rw [jointConvergence_iInf a T A]
  constructor
  · intro h i
    refine (B.converges_code_iff T a i A).mp fun U hu ↦ ?_
    have hm : (eval i : (I → ℕ) → ℕ) ⁻¹' U ∈ 𝓝 (fun _ ↦ 0) :=
      (continuous_apply i).continuousAt.preimage_mem_nhds hu
    refine ((h _ hm).image (eval i)).subset ?_
    rintro _ ⟨⟨n, hn, rfl⟩, hu'⟩
    exact ⟨d n, ⟨mem_image_of_mem d hn, hu'⟩, rfl⟩
  intro h
  refine converges_pi fun i U hu ↦ ?_
  have hm := (B.converges_code_iff T a i A).mpr (h i) U hu
  refine ((hm.preimage (B.inj i).injOn).image d).subset ?_
  rintro _ ⟨⟨n, hn, rfl⟩, hu'⟩
  exact ⟨n, ⟨mem_image_of_mem (B.code i) hn, hu'⟩, rfl⟩

/-- The power test at zero sees the full dichotomy in the given
common refinement, including for disjoint rows. -/
theorem fullAt_of_diagonal [Nonempty I]
    (h : @FullAt (I → ℕ) (@Pi.topologicalSpace I (fun _ ↦ ℕ) fun _ ↦ B.top T a)
      (fun _ ↦ 0)) : @FullAt ℕ (⨅ i, T i) a := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact @FullAt.restrict (I → ℕ) ℕ (@Pi.topologicalSpace I (fun _ ↦ ℕ) fun _ ↦ B.top T a)
    (⨅ i, T i) (fun _ ↦ 0) a (fun n j ↦ B.code j n) h
    (fun _ _ he ↦ B.inj i (congrFun he i)) (B.diagonal_iff T a)

end Branches

end TopologyByExample.Alpha.Transversal.Reduction
