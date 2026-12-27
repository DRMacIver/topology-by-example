/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.Analysis.RCLike.Basic
public import Mathlib.Topology.Algebra.Module.Equiv.Pi
public import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Analysis.Normed.Group.Quotient
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.PiProd
import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Quotient

/-!
# Scalar plus separable-range operators

Consider a normed space E for which every bounded linear operator has
the form of a scalar multiple of the identity plus an operator with
separable range. A map from a finite to a countable power is given by a scalar
matrix modulo a common closed separable subspace of E.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology TopologicalSpace

namespace TopologyByExample.Banach

/-- Every bounded endomorphism differs from a scalar operator by a map
with separable range. -/
def HasScalarPlusSeparableOperators (𝕜 E : Type*) [NontriviallyNormedField 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] : Prop :=
  ∀ T : E →L[𝕜] E, ∃ c : 𝕜, IsSeparable (range fun x ↦ T x - c • x)

variable {𝕜 E I J : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E]
  [NormedSpace 𝕜 E] [Fintype I] [Countable J]

/-- The decomposition is invariant under Banach isomorphism. -/
theorem HasScalarPlusSeparableOperators.of_equiv {F : Type*} [NormedAddCommGroup F]
    [NormedSpace 𝕜 F] (h : HasScalarPlusSeparableOperators 𝕜 E) (e : E ≃L[𝕜] F) :
    HasScalarPlusSeparableOperators 𝕜 F := by
  intro T
  obtain ⟨c, hc⟩ := h (e.symm.toContinuousLinearMap.comp (T.comp e.toContinuousLinearMap))
  refine ⟨c, (hc.image e.continuous).mono ?_⟩
  rintro _ ⟨x, rfl⟩
  refine ⟨_, ⟨e.symm x, rfl⟩, ?_⟩
  simp

/-- A single closed separable subspace suffices for all the blocks. -/
theorem HasScalarPlusSeparableOperators.exists_matrix [SeparableSpace 𝕜]
    (h : HasScalarPlusSeparableOperators 𝕜 E) (T : (I → E) →L[𝕜] (J → E)) :
    ∃ (c : I → J → 𝕜) (S : Submodule 𝕜 E), IsClosed (S : Set E) ∧ IsSeparable (S : Set E) ∧
      ∀ x j, T x j - ∑ i, c i j • x i ∈ S := by
  classical
  let row (j : J) : (I → E) →L[𝕜] E :=
    (ContinuousLinearMap.proj (R := 𝕜) j).comp T
  let block (i : I) (j : J) := (row j).comp (ContinuousLinearMap.single 𝕜 (fun _ ↦ E) i)
  choose c hc using fun i j ↦ h (block i j)
  let A := ⋃ i, ⋃ j, range fun y ↦ block i j y - c i j • y
  have ha : IsSeparable A := .iUnion fun i ↦ .iUnion (hc i)
  let S := (Submodule.span 𝕜 A).topologicalClosure
  refine ⟨c, S, isClosed_closure, (ha.span (R := 𝕜)).closure, fun x j ↦ ?_⟩
  have he : ∑ i, block i j (x i) = T x j := ContinuousLinearMap.sum_comp_single 𝕜 _ (row j) x
  rw [← he, ← Finset.sum_sub_distrib]
  exact S.sum_mem fun i _ ↦ subset_closure (Submodule.subset_span
    (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, x i, rfl⟩⟩))

/-- A nonzero bounded functional vanishing on a given closed separable
subspace of a nonseparable normed space. -/
theorem exists_annihilator_of_not_separable {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] (hn : ¬SeparableSpace E)
    (S : Submodule 𝕜 E) (hc : IsClosed (S : Set E)) (hs : IsSeparable (S : Set E)) :
    ∃ (u : E →L[𝕜] 𝕜) (z : E), u z = 1 ∧ ∀ x ∈ S, u x = 0 := by
  obtain ⟨x, hx⟩ : ∃ x, x ∉ S := by
    by_contra! h
    exact hn ((isSeparable_univ_iff.mp) (hs.mono (fun y _ ↦ h y)))
  have hx' : S.mkQL x ≠ 0 := fun he ↦ hx ((Submodule.Quotient.mk_eq_zero S).mp he)
  obtain ⟨L, -, hL⟩ := exists_dual_vector 𝕜 _ (norm_ne_zero_iff.mpr hx')
  let u := L.comp S.mkQL
  have hux : u x ≠ 0 := by
    change L (S.mkQL x) ≠ 0
    rw [hL]
    exact RCLike.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr hx')
  refine ⟨u, (u x)⁻¹ • x, ?_, fun y hy ↦ ?_⟩
  · rw [map_smul, smul_eq_mul, inv_mul_cancel₀ hux]
  change L (S.mkQL y) = 0
  rw [show S.mkQL y = 0 from (Submodule.Quotient.mk_eq_zero S).mpr hy, map_zero]

end TopologyByExample.Banach
