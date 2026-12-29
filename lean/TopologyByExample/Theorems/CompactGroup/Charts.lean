/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Model
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Brackets
public import TopologyByExample.Theorems.CompactUnitaryKernel
import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Exponential and logarithmic coordinates in a compact matrix group

In a faithful unitary model the exponential is defined on the entire Lie
algebra. Near the identity it has a continuous inverse in matrix coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Function Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample

open MaltsevCompact.Lie

variable {G : Type} [Group G] [TopologicalSpace G]

/-- A unitary kernel gives a faithful matrix model of the quotient. -/
public theorem CompactGroup.UnitaryKernel.quotient_model {K : Subgroup G} [K.Normal]
    (hK : CompactGroup.UnitaryKernel K) :
    ∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι), Nonempty (Model (G ⧸ K) ι) := by
  obtain ⟨ι, _, _, σ, hc, hi, hu⟩ := hK.exists_faithful
  refine ⟨ι, inferInstance, inferInstance, ⟨⟨σ, hc, hi, fun g ↦ ?_⟩⟩⟩
  rw [mem_unitaryGroup_iff, hu, ← map_mul, mul_inv_cancel, map_one]

namespace MaltsevCompact.Lie.Model

variable [CompactSpace G] {ι : Type} [Fintype ι] [DecidableEq ι] (R : Model G ι)

/-- The exponential of a matrix in the Lie algebra has a unique preimage. -/
public theorem exponential :
    ∃ F : C(R.group.alg, G), F 0 = 1 ∧ ∀ X, R.ρ (F X) = exp (X : Mat ι) := by
  obtain ⟨f, hf, he⟩ := R.lift (continuous_matrix_exp.comp
    (continuous_subtypeVal (p := (· ∈ R.group.alg)))) (fun x ↦ R.group.exp_mem x.property)
  refine ⟨⟨f, hf⟩, R.inj ?_, he⟩
  change R.ρ (f 0) = _
  rw [he, map_one, Function.comp_apply, Submodule.coe_zero, exp_zero]

/-- Matrix logarithms give coordinates on a neighbourhood of the identity. -/
public theorem logarithm_near :
    ∃ U ∈ 𝓝 (1 : G), ∃ f : C(U, R.group.alg), Injective f ∧
      (∀ u : U, exp (f u : Mat ι) = R.ρ u) ∧ (∀ u : U, u.val = 1 → f u = 0) := by
  have ht : Tendsto R.ρ (𝓝 1) (𝓝 1) := by
    rw [← map_one R.ρ]
    exact R.cont.continuousAt
  let U := {u : G | localLog (R.ρ u) ∈ R.group.alg ∧ exp (localLog (R.ρ u)) = R.ρ u ∧
    ContinuousAt localLog (R.ρ u)}
  have hU : U ∈ 𝓝 1 := by
    filter_upwards [ht.eventually R.group.local_mem, ht.eventually exp_log,
      ht.eventually log_continuous] with g h₁ h₂ h₃
    exact ⟨h₁ (R.mem _), h₂, h₃⟩
  let f (u : U) : R.group.alg := ⟨localLog (R.ρ u), u.property.1⟩
  have hf : Continuous f := by
    apply Continuous.subtype_mk
    exact continuous_iff_continuousAt.mpr fun u ↦
      u.property.2.2.comp (f := fun x : U ↦ R.ρ x.val)
        (R.cont.comp continuous_subtypeVal).continuousAt
  refine ⟨U, hU, ⟨f, hf⟩, fun u v h ↦ Subtype.ext (R.inj ?_),
    fun u ↦ u.property.2.1, fun u h ↦ Subtype.ext ?_⟩
  · rw [← u.property.2.1, ← v.property.2.1]
    exact congrArg (fun X : R.group.alg ↦ exp (X : Mat ι)) h
  · change localLog (R.ρ u.val) = 0
    rw [h, map_one, log_one]

end MaltsevCompact.Lie.Model

end TopologyByExample
