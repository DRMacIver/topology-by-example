/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Projection

/-!
# Affine selections from the dimension of a graph

If the graph of a continuous map on an open set is carried by
finitely many flats of at most the dimension of the source, it
is given by finitely many affine formulas there. Project first
over a dense open set and then use closedness of the equalities.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Module

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Rules

variable {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [FiniteDimensional ℝ X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y] [FiniteDimensional ℝ Y]
  {S : Set X} {f : X → Y}

omit [FiniteDimensional ℝ Y] in
theorem of_dense {U : Set X} (hf : Continuous f) (hr : Rules U f) : Rules (closure U) f := by
  obtain ⟨F, ht, h⟩ := hr
  let T := ⋃ a ∈ F, {x | f x = a.1 x + a.2}
  have hc : IsClosed T := ht.isClosed_biUnion fun a _ ↦
    isClosed_eq hf (a.1.continuous_of_finiteDimensional.add continuous_const)
  have hu : U ⊆ T := by
    intro x hx
    obtain ⟨a, ha, e⟩ := h x hx
    exact mem_iUnion₂.mpr ⟨a, ha, e⟩
  refine ⟨F, ht, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, e⟩ := mem_iUnion₂.mp (closure_minimal hu hc hx)
  exact ⟨a, ha, e⟩

omit [FiniteDimensional ℝ Y] in
theorem of_projected {Z : Type*} [NormedAddCommGroup Z] [NormedSpace ℝ Z]
    [FiniteDimensional ℝ Z] {R : Set Z}
    (hf : Continuous f) (ho : IsOpen S) (hR : OnFlats (finrank ℝ X) R)
    (p : Z →ₗ[ℝ] X) (q : Z →ₗ[ℝ] Y)
    (he : ∀ x ∈ S, ∃ z ∈ R, p z = x ∧ q z = f x) : Rules S f := by
  obtain ⟨U, _, hu, F, hF, hr⟩ := projection_rules hR p le_rfl
  let g (a : (X →ₗ[ℝ] Z) × Z) := (q.comp a.1, q a.2)
  suffices Rules (S ∩ U) f from (of_dense hf this).mono (hu.open_subset_closure_inter ho)
  refine ⟨_, hF.image g, fun x hx ↦ ?_⟩
  obtain ⟨z, hz, rfl, h⟩ := he x hx.1
  obtain ⟨a, ha, e⟩ := hr z hz hx.2
  refine ⟨g a, mem_image_of_mem _ ha, h.symm.trans ?_⟩
  exact (congrArg q e).trans (map_add q _ _)

theorem inverse {e : X ≃ₜ Y} (hd : finrank ℝ X = finrank ℝ Y)
    (hf : Rules univ e) : Rules univ e.symm := by
  have h := hf.graph (flats_all _)
  rw [hd] at h
  refine of_projected e.symm.continuous isOpen_univ h (LinearMap.snd _ _ _)
    (LinearMap.fst _ _ _) ?_
  exact fun x _ ↦ ⟨_, mem_image_of_mem _ (mem_univ (e.symm x)), e.apply_symm_apply x, rfl⟩

theorem symm {e : X ≃ₜ X} (hf : Rules univ e) : Rules univ e.symm := inverse rfl hf

end Rules

end TopologyByExample.FixedPointIndex.Sweep
