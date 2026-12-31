/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Barycentric
public import TopologyByExample.Theorems.PL.Realization.OrderEmbedding
import TopologyByExample.Theorems.OrderRealizationSubdivision
import Mathlib.Data.Fintype.EquivFin

/-!
# Barycentric subdivision of an abstract simplicial complex

Choose a total order on the ambient vertices. Its order complex is a full
simplex, whose subdivision map is a homeomorphism by decomposition into
nested layers. A point of the subdivided simplex belongs to the subdivision
of the given complex precisely when its image belongs to the given complex.
Restriction gives the required homeomorphism, independent of the chosen order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set
open McCord.Realization (Face)

variable {V : Type*} {K L : PreAbstractSimplicialComplex V}

section FullSimplex

variable [LinearOrder V]

private def fullFaces (K : PreAbstractSimplicialComplex V) : K.faces ↪o Face V where
  toFun s := ⟨s.val, (face_nonempty s.property).to_set, fun _ _ _ _ ↦ le_total _ _⟩
  inj' _ _ he := Subtype.ext (Finset.coe_injective (congrArg Face.vertices he))
  map_rel_iff' := Finset.coe_subset

variable [Fintype V]

private theorem fullFaces_size (s : K.faces) :
    (fullFaces K s).size = s.val.card := by
  classical
  unfold Face.size
  rw [Finset.sum_boole]
  congr 2
  refine Finset.ext fun i ↦ ?_
  rw [Finset.mem_filter, and_iff_right (Finset.mem_univ i)]
  exact Finset.mem_coe

variable [Fintype K.faces]

private theorem fullFaces_weight (w : McCord.Realization K.faces) (i : V) :
    (McCord.Realization.subdivision V
      (McCord.Realization.map (fullFaces K).toOrderHom w)).weight i =
      (barycentric K w).val i := by
  classical
  let e := (fullFaces K).toOrderHom
  let g : Face V → ℝ := fun s ↦ (if i ∈ s.vertices then 1 else 0) / s.size
  rw [McCord.Realization.subdivision_apply, Face.barycentric_weight, barycentric_val]
  calc
    _ = ∑ s, (McCord.Realization.map e w).weight s * g s := by
      refine Finset.sum_congr rfl fun s _ ↦ ?_
      unfold Face.layers g
      by_cases hi : i ∈ s.vertices
      · rw [ite_eq_left hi, ite_eq_left hi, ← mul_div_assoc, mul_one]
      · rw [ite_eq_right hi, ite_eq_right hi, zero_div, mul_zero]
    _ = ∑ s, w.weight s * g (e s) :=
      McCord.Realization.sum_map_weight e w g
    _ = _ := by
      refine Finset.sum_congr rfl fun s _ ↦ ?_
      change w.weight s * g (fullFaces K s) = _
      unfold g
      rw [fullFaces_size, barycentre_val]
      have hi : i ∈ (fullFaces K s).vertices ↔ i ∈ s.val := Finset.mem_coe
      by_cases h : i ∈ s.val <;> simp only [hi, h, ↓reduceIte]

private theorem fullFaces_surjective (x : Realization K) :
    ∃ w : McCord.Realization K.faces, barycentric K w = x := by
  classical
  let y : McCord.Realization V :=
    ⟨x.val, x.nonneg, x.sum_eq_one, fun _ _ _ _ ↦ le_total _ _⟩
  let z := (McCord.Realization.subdivision V).symm y
  have hz : McCord.Realization.subdivision V z = y :=
    (McCord.Realization.subdivision V).apply_symm_apply y
  have hs : z ∈ range (McCord.Realization.map (fullFaces K).toOrderHom) := by
    refine (McCord.Realization.mem_range_map_embedding _ z).mpr fun s h ↦ ?_
    have hsub : s.vertices.toFinset ⊆ x.support := by
      intro i hi
      rw [Realization.mem_support]
      change 0 < y.weight i
      rw [← hz, McCord.Realization.subdivision_apply, Face.barycentric_weight]
      exact ((Face.nested_layers z).height_pos i).mpr
        ⟨s, (Face.layers_pos z s).mpr h, mem_toFinset.mp hi⟩
    have hmem := face_of_subset x.support_mem hsub (toFinset_nonempty.mpr s.nonempty)
    exact ⟨⟨s.vertices.toFinset, hmem⟩, Face.ext s.vertices.coe_toFinset⟩
  obtain ⟨w, hw⟩ := hs
  refine ⟨w, Subtype.ext (funext fun i ↦ ?_)⟩
  rw [← fullFaces_weight, hw, hz]
  rfl

private theorem fullFaces_injective : Function.Injective (barycentric K) := by
  intro w z hwz
  apply McCord.Realization.injective_map (f := (fullFaces K).toOrderHom) (fullFaces K).injective
  apply (McCord.Realization.subdivision V).injective
  refine Subtype.ext (funext fun i ↦ ?_)
  exact (fullFaces_weight _ i).trans ((congrArg (fun x ↦ x.val i) hwz).trans
    (fullFaces_weight _ i).symm)

end FullSimplex

variable [Fintype V] [Fintype K.faces]

/-- Barycentric interpolation on the flags gives each point exactly once. -/
theorem barycentric_bijective (K : PreAbstractSimplicialComplex V) [Fintype K.faces] :
    Function.Bijective (barycentric K) := by
  let := LinearOrder.lift' (Fintype.equivFin V) (Fintype.equivFin V).injective
  exact ⟨fullFaces_injective, fullFaces_surjective⟩

/-- Barycentric subdivision preserves the underlying space. -/
def subdivisionHomeomorph (K : PreAbstractSimplicialComplex V) [Fintype K.faces] :
    McCord.Realization K.faces ≃ₜ Realization K := by
  have : CompactSpace (McCord.Realization K.faces) := McCord.compactSpace_realization
  exact Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ (barycentric_bijective K)) (barycentric K).continuous

theorem subdivisionHomeomorph_apply (w : McCord.Realization K.faces) :
    subdivisionHomeomorph K w = barycentric K w := rfl

/-- The barycentre is the image of the corresponding vertex. -/
@[simp] theorem subdivisionHomeomorph_vertex (s : K.faces) :
    subdivisionHomeomorph K (McCord.Realization.vertex s) = barycentre s :=
  barycentric_vertex s

/-- The largest member of the flag recovers the open simplex of the original point. -/
@[simp] theorem support_subdivisionHomeomorph (w : McCord.Realization K.faces) :
    (subdivisionHomeomorph K w).support = w.greatestVertex.val :=
  support_barycentric w

/-- The subdivision homeomorphism restricts to the one on each subcomplex. -/
theorem subdivisionHomeomorph_incl [Fintype L.faces] (h : K ≤ L)
    (w : McCord.Realization K.faces) :
    subdivisionHomeomorph L (McCord.Realization.map (faceEmbedding h).toOrderHom w) =
      incl h (subdivisionHomeomorph K w) :=
  barycentric_incl h w

end TopologyByExample.PL
