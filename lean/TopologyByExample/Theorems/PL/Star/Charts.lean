/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Star.Open
public import TopologyByExample.Theorems.EuclideanCharts

/-!
# Charts from spherical links

Suppose each vertex link realizes to the unit sphere of a real normed space.
The open stars then give charts with values in this space and cover the
entire realization. This includes the zero-dimensional case.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Metric

namespace TopologyByExample.PL

variable {V E : Type*} [Fintype V] [DecidableEq V] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {K : PreAbstractSimplicialComplex V} {v : V}

/-- A spherical link supplies charts throughout the corresponding open star. -/
theorem at_of_mem_star (hv : {v} ∈ K) (e : Realization (link K {v}) ≃ₜ sphere (0 : E) 1)
    {x : Realization K} (hx : x ∈ Realization.star K {v}) : LocalModels.At x E := by
  obtain ⟨f⟩ := star_homeomorph_ball hv e
  let z : Realization.star K {v} := ⟨x, hx⟩
  have h : LocalModels.At (f z) E :=
    LocalModels.At.pull isOpen_ball.isOpenEmbedding_subtypeVal (LocalModels.self _)
  have h' : LocalModels.At z E := by
    simpa only [Homeomorph.symm_apply_apply] using h.map f.symm
  exact h'.push (Realization.isOpen_star K {v}).isOpenEmbedding_subtypeVal

/-- When all vertex links realize to the unit sphere of a real normed space,
the open stars give local coordinates in that space. -/
theorem at_of_sphere_links
    (h : ∀ v, {v} ∈ K → Nonempty (Realization (link K {v}) ≃ₜ sphere (0 : E) 1)) :
    ∀ x : Realization K, LocalModels.At x E := by
  intro x
  obtain ⟨v, hv⟩ := x.support_nonempty
  have hs := Finset.singleton_subset_iff.mpr hv
  have hm := face_of_subset x.support_mem hs (Finset.singleton_nonempty _)
  exact at_of_mem_star hm (h v hm).some hs

/-- A finite complex whose vertex links are unit spheres in a common
Euclidean space realizes to a manifold modeled on that space. -/
theorem manifold_of_sphere_links {n : ℕ}
    (h : ∀ v, {v} ∈ K → Nonempty
      (Realization (link K {v}) ≃ₜ sphere (0 : Fin n → ℝ) 1)) :
    ∀ x : Realization K, LocalModels.At x (Fin n → ℝ) :=
  at_of_sphere_links h

end TopologyByExample.PL
