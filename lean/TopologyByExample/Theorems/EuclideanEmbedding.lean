/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.RationalErdosDimension
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Topology.Metrizable.Basic

/-!
# Embeddings in finite powers of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample

/-- Embeddability in a finite product of copies of the real line. -/
class EuclideanEmbeddable (X : Type*) [TopologicalSpace X] : Prop where
  /-- The coordinate set and the embedding. -/
  out : ∃ (ι : Type) (_ : Finite ι) (f : X → ι → ℝ), IsEmbedding f

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restrict a Euclidean embedding along an embedding. -/
theorem EuclideanEmbeddable.of_embedding {f : X → Y} (hf : IsEmbedding f)
    (h : EuclideanEmbeddable Y) : EuclideanEmbeddable X := by
  obtain ⟨ι, hi, g, hg⟩ := h.out
  exact ⟨ι, hi, g ∘ f, hg.comp hf⟩

/-- Homeomorphisms preserve embeddability in Euclidean space. -/
theorem Homeomorph.euclideanEmbeddable_iff (e : X ≃ₜ Y) :
    EuclideanEmbeddable X ↔ EuclideanEmbeddable Y :=
  ⟨EuclideanEmbeddable.of_embedding e.symm.isEmbedding,
    EuclideanEmbeddable.of_embedding e.isEmbedding⟩

namespace EuclideanEmbeddable

/-- The real line is a one-coordinate space. -/
theorem real : EuclideanEmbeddable ℝ :=
  ⟨Unit, inferInstance, _, (_root_.Homeomorph.funUnique Unit ℝ).symm.isEmbedding⟩

/-- One coordinate suffices for subspaces of the line. -/
theorem of_real_line [h : EmbeddableInRealLine X] : EuclideanEmbeddable X := by
  obtain ⟨_, hf⟩ := h.out
  exact of_embedding hf real

/-- Join the two finite sets of coordinates. -/
theorem prod (hx : EuclideanEmbeddable X) (hy : EuclideanEmbeddable Y) :
    EuclideanEmbeddable (X × Y) := by
  obtain ⟨ι, hi, f, hf⟩ := hx.out
  obtain ⟨κ, hk, g, hg⟩ := hy.out
  let e : (ι ⊕ κ → ℝ) ≃ₜ (ι → ℝ) × (κ → ℝ) := _root_.Homeomorph.sumArrowHomeomorphProdArrow
  exact ⟨ι ⊕ κ, inferInstance, _, e.symm.isEmbedding.comp (hf.prodMap hg)⟩

/-- Subsets of the plane carry the induced topology. -/
theorem planar {s : Set (ℝ × ℝ)} : EuclideanEmbeddable s :=
  of_embedding IsEmbedding.subtypeVal (prod real real)

/-- The same applies to a subset of a planar subspace. -/
theorem planar_subspace {s : Set (ℝ × ℝ)} {t : Set s} : EuclideanEmbeddable t :=
  of_embedding IsEmbedding.subtypeVal planar

/-- Subsets of three-dimensional space in product coordinates. -/
theorem spatial {s : Set (ℝ × ℝ × ℝ)} : EuclideanEmbeddable s :=
  of_embedding IsEmbedding.subtypeVal (prod real (prod real real))

/-- The Euclidean norm induces the product topology. -/
theorem euclidean_subspace {n : ℕ} {s : Set (EuclideanSpace ℝ (Fin n))} :
    EuclideanEmbeddable s :=
  ⟨Fin n, inferInstance, _,
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n ↦ ℝ)).toHomeomorph.isEmbedding.comp
    IsEmbedding.subtypeVal⟩

/-- A product of the line and one of its subspaces. -/
theorem strip {s : Set ℝ} : EuclideanEmbeddable (ℝ × s) :=
  prod real (of_embedding IsEmbedding.subtypeVal real)

/-- The ambient metric induces a metric. -/
theorem metrizable [h : EuclideanEmbeddable X] : MetrizableSpace X := by
  obtain ⟨_, _, _, hf⟩ := h.out
  exact hf.metrizableSpace

/-- A countable base restricts to a countable base. -/
theorem second_countable [h : EuclideanEmbeddable X] : SecondCountableTopology X := by
  obtain ⟨_, _, _, hf⟩ := h.out
  exact hf.secondCountableTopology

private theorem sequences (A : Type) [TopologicalSpace A] [MetrizableSpace A] [Countable A] :
    EuclideanEmbeddable (ℕ → A) := by
  have : EmbeddableInRealLine (ℕ → A) :=
    PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine
  exact of_real_line

/-- Use a real coordinate for the sequence and a second for its density. -/
theorem duncan : EuclideanEmbeddable DuncanSpace :=
  of_embedding IsEmbedding.subtypeVal (prod (sequences ℕ) real)

/-- Record the rational coordinates and the norm. -/
theorem erdos : EuclideanEmbeddable ErdosSpace := by
  let f : ErdosSpace → (ℕ → ℚ) × ℝ :=
    fun x ↦ (ErdosSpace.coordinate x, ‖ErdosSpace.inclusion x‖)
  let g : (ℕ → ℚ) × ℝ → (ℕ → ℝ) × ℝ := fun x ↦ (fun i ↦ (x.1 i : ℝ), x.2)
  have hg : IsEmbedding g :=
    (IsEmbedding.piMap fun _ : ℕ ↦ Rat.isEmbedding_coe_real).prodMap .id
  refine of_embedding (f := f) ((IsEmbedding.of_comp_iff hg).mp ?_) (prod (sequences ℚ) real)
  have he : g ∘ f = HilbertNormGraph.graph ∘ ErdosSpace.inclusion := by
    ext x i
    · exact ErdosSpace.coordinate_cast x i
    · rfl
  rw [he]
  exact HilbertNormGraph.isEmbedding_graph.comp ErdosSpace.isometry_inclusion.isEmbedding

end EuclideanEmbeddable

end TopologyByExample
