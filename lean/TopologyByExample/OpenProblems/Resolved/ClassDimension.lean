/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.ClassIndex
import TopologyByExample.OpenProblems.Resolved.PlankSystems
import TopologyByExample.OpenProblems.Resolved.CompactumLoop
import TopologyByExample.OpenProblems.Resolved.ProjectiveComplex
import TopologyByExample.OpenProblems.Resolved.MooreComplex
import TopologyByExample.OpenProblems.Resolved.TriangleInd
import TopologyByExample.OpenProblems.Resolved.Circle
import Mathlib.Tactic

/-!
# Inductive dimensions modulo a class exceed those modulo its members

The class consists of three two-dimensional complexes: a disc whose boundary is wrapped three times
around a circle, the projective plane on six vertices, and the second barycentric subdivision of
the latter. There are compact metrizable spaces `X` and `Y` of dimension at most two such that the
first polyhedron is an absolute extensor for `X` and not for `Y`, the second is an absolute extensor
for `Y`, and a map of a closed subset of `X` to the projective plane does not extend. Attach to `X`
products of convergent sequences and `Y`. The result is a compact Hausdorff space whose large
inductive dimension modulo each member of the class is at most one, while the dimension modulo
the class is greater than one. The same holds for the realizations and for the transfinite
dimensions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClassDimension

open QagtPartQ1 Polyhedron Cocycle Attach

/-- The numbers of vertices. -/
noncomputable def size : Fin 3 → ℕ
  | 0 => 9
  | 1 => 6
  | 2 => sdCard (sd projective)

/-- The three complexes. -/
noncomputable def member : ∀ i, Set (Finset (Fin (size i)))
  | 0 => moore
  | 1 => projective
  | 2 => sd (sd projective)

theorem isSimplicialComplex_member : ∀ i, IsSimplicialComplex (size i) (member i)
  | 0 => isSimplicialComplex_moore
  | 1 => isSimplicialComplex_projective
  | 2 => isSimplicialComplex_sd (isSimplicialComplex_sd isSimplicialComplex_projective)

theorem edgeConnected_member : ∀ i, EdgeConnected (member i)
  | 0 => edgeConnected_moore
  | 1 => edgeConnected_projective
  | 2 => edgeConnected_sd (isSimplicialComplex_sd isSimplicialComplex_projective)
      (edgeConnected_sd isSimplicialComplex_projective edgeConnected_projective)

theorem card_le_member : ∀ i, ∀ s ∈ member i, s.card ≤ 3
  | 0 => card_le_of_mem_moore
  | 1 => card_le_of_mem_projective
  | 2 => card_le_of_mem_sd (card_le_of_mem_sd card_le_of_mem_projective)

theorem push_push {k l m : ℕ} (θ : Fin k → Fin l) (η : Fin l → Fin m) (y : Fin k → ℝ) :
    push η (push θ y) = push (η ∘ θ) y := by
  funext j
  simp only [push, Function.comp_apply]
  simp_rw [← Finset.sum_filter]
  rw [Finset.sum_comm' (t' := Finset.univ.filter fun i ↦ η (θ i) = j) (s' := fun i ↦ {θ i})
    (by
      intro x y
      simp only [Finset.mem_univ, Finset.mem_filter, true_and, Finset.mem_singleton]
      exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h2.symm, h2 ▸ h1⟩, fun ⟨h1, h2⟩ ↦ ⟨h1 ▸ h2, h1.symm⟩⟩)]
  simp

/-- The base space. -/
theorem exists_base : ∃ (X : Type) (_ : TopologicalSpace X) (_ : CompactSpace X)
    (_ : MetrizableSpace X) (F : Set X) (h : F → GeomRealization (sd (sd projective))),
    SmallInductiveDimLe 2 X ∧ IsClosed F ∧ Continuous h ∧
    IsAbsExtensor X (GeomRealization moore) ∧ ¬ ∃ G : X → GeomRealization projective,
      Continuous G ∧ ∀ x : F, (G x.val).val = push sdMap (h x).val := by
  obtain ⟨X, tX, cX, mX, F, σ, hX, hF, hσ, hE, hG⟩ := Modification.exists_compactum_loop
    (A := ZMod 2) (κ := Unit) (K := fun _ ↦ moore) (fun _ ↦ isSimplicialComplex_moore)
    (fun _ ↦ edgeConnected_moore) (fun _ ↦ card_le_of_mem_moore) fun _ ↦ edgeAcyclic_moore
  obtain ⟨h1, h2, h3, h4⟩ := projective_loop
  obtain ⟨θ, hθ, hs⟩ := exists_loop_sd (A := ZMod 2) isSimplicialComplex_projective h1 h2 h3
  refine ⟨X, tX, cX, mX, F, fun x ↦ ⟨push θ (σ x).val, push_mem hθ (σ x).property⟩, hX, hF,
    ((continuous_push θ).comp (continuous_subtypeVal.comp hσ)).subtype_mk _, hE (), ?_⟩
  rintro ⟨G, hGc, hGσ⟩
  refine hG 6 projective (sdMap ∘ θ) projectiveCocycle isSimplicialComplex_projective
    (fun s hs ↦ ?_) edgeCocycle_projective ?_ ⟨G, hGc, fun x ↦ (hGσ x).trans (push_push _ _ _)⟩
  · rw [← Finset.image_image]
    exact image_sdMap_mem isSimplicialComplex_projective (hθ s hs)
  · exact fun h ↦ h4 ((hs _ edgeCocycle_projective).symm.trans h)

/-- The space which is multiplied by sequences. -/
theorem exists_fibre : ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : CompactSpace Y)
    (_ : MetrizableSpace Y), SmallInductiveDimLe 2 Y ∧
    IsAbsExtensor Y (GeomRealization projective) ∧
    IsAbsExtensor Y (GeomRealization (sd (sd projective))) ∧
    ¬ IsAbsExtensor Y (GeomRealization moore) := by
  have : Nonempty {i : Fin 3 // i ≠ 0} := ⟨⟨1, by decide⟩⟩
  obtain ⟨Y, tY, cY, mY, F, σ, hY, hF, hσ, hE, hG⟩ := Modification.exists_compactum_loop
    (A := ZMod 3) (κ := {i : Fin 3 // i ≠ 0}) (K := fun i ↦ member i.val)
    (fun i ↦ isSimplicialComplex_member i) (fun i ↦ edgeConnected_member i)
    (fun i ↦ card_le_member i) fun ⟨i, hi⟩ ↦ (match i, hi with
      | 0, h => (h rfl).elim
      | 1, _ => edgeAcyclic_projective
      | 2, _ => edgeAcyclic_sd (isSimplicialComplex_sd isSimplicialComplex_projective)
          (edgeAcyclic_sd isSimplicialComplex_projective edgeAcyclic_projective))
  obtain ⟨h1, h2, h3, h4⟩ := moore_loop
  obtain ⟨θ, hθ, hs⟩ := exists_loop (A := ZMod 3) isSimplicialComplex_moore h1 h2 h3
  refine ⟨Y, tY, cY, mY, hY, hE ⟨1, by decide⟩, hE ⟨2, by decide⟩, fun hM ↦ ?_⟩
  obtain ⟨G, hGc, hGσ⟩ := hM F hF (fun x ↦ ⟨push θ (σ x).val, push_mem hθ (σ x).property⟩)
    (((continuous_push θ).comp (continuous_subtypeVal.comp hσ)).subtype_mk _)
  exact hG 9 moore θ mooreCocycle isSimplicialComplex_moore hθ edgeCocycle_moore
    (fun h ↦ h4 ((hs _ edgeCocycle_moore).symm.trans h))
    ⟨G, hGc, fun x ↦ congrArg Subtype.val (hGσ x)⟩

/-- The space with the attached blocks. -/
theorem exists_space : ∃ (Z : Type) (_ : TopologicalSpace Z) (_ : CompactSpace Z)
    (_ : T2Space Z), (∀ i, LIndLe 1 (GeomRealization (member i)) Z) ∧
    ¬ ∀ (i : Fin 3) (F : Fin (size i) → Set Z), (∀ j, IsClosed (F j)) →
      (∀ s : Finset (Fin (size i)), s ∉ member i → (⋂ j ∈ s, univ ∩ F j) = ∅) →
      ∃ U : Fin (size i) → Set Z, (∀ j, IsOpen (U j) ∧ univ ∩ F j ⊆ U j) ∧
        (∀ s : Finset (Fin (size i)), s ∉ member i → (⋂ j ∈ s, univ ∩ U j) = ∅) ∧
        Covers member (univ \ ⋃ j, U j) := by
  obtain ⟨X, _, _, _, F, h, hX, hF, hh, hXM, hne⟩ := exists_base
  obtain ⟨Y, _, _, _, hY, hYP, hYS, hYM⟩ := exists_fibre
  have hc := compactSpace (continuous_plankMap X Y)
  refine ⟨Plank X Y, inferInstance, hc, inferInstance, fun i ↦ ?_, fun H ↦ ?_⟩
  · refine lIndLe_plank (isSimplicialComplex_member i) (edgeConnected_member i) hX hY ?_
    exact match i with
    | 0 => Or.inl hXM
    | 1 => Or.inr hYP
    | 2 => Or.inr hYS
  have hK := isSimplicialComplex_projective
  have hK2 := isSimplicialComplex_sd (isSimplicialComplex_sd hK)
  have hb : IsClosedEmbedding (base (plankMap X Y)) := isClosedEmbedding_base
  obtain ⟨U, hU, hUK, hd⟩ := H 2 (fun j ↦ base (plankMap X Y) '' level h j)
    (fun j ↦ hb.isClosedMap _ (isClosed_level hF hh j))
    ((system_iff_mem hK2).2 fun s z _ hz ↦ by
      rcases s.eq_empty_or_nonempty with rfl | ⟨j, hj⟩
      · exact hK2.2.2 {⟨0, hK2.1⟩} (hK2.2.1 _) _ (Finset.empty_subset _)
      obtain ⟨x, -, rfl⟩ := hz j hj
      exact level_mem hK2 fun j hj ↦ (hb.injective.mem_set_image).1 (hz j hj))
  have hS := isAbsExtensor_of_covers isSimplicialComplex_member
    (isClosed_univ.sdiff (isOpen_iUnion fun j ↦ (hU j).1)) hd
  rw [← compl_eq_univ_sdiff] at hS
  obtain ⟨e, he, heS⟩ := copy_of_system hK hF hh hne (fun j ↦ (hU j).1)
    (fun j x hx ↦ (hU j).2 ⟨mem_univ _, mem_image_of_mem _ hx⟩)
    (fun s z hz ↦ (system_iff_mem hK2).1 hUK s z (mem_univ _) hz) (hS 1)
  refine hYM (CircleExtensor.isAbsExtensor_of_isClosedEmbedding
    (e := fun y ↦ (⟨e y, heS y⟩ : ↥(⋃ j, U j)ᶜ)) ?_ (hS 0))
  exact (he.continuous.subtype_mk _).isClosedEmbedding fun y y' hy ↦
    he.injective (congrArg Subtype.val hy)

/-- The large inductive dimension modulo a class of complexes may exceed the supremum of the
dimensions modulo its members. -/
public theorem op4765 : ¬ FedorchukClassKIndEqualsSupremum := by
  intro H
  obtain ⟨Z, _, _, _, hZ, hn⟩ := exists_space
  exact hn (step_of_classKIndLe (H (Fin 3) size member Z 1 inferInstance isSimplicialComplex_member
    inferInstance inferInstance fun i ↦ kIndLe_of_lIndLe (isSimplicialComplex_member i) (hZ i)))

/-- The large inductive dimension modulo a class of compact absolute neighbourhood retracts may
exceed the supremum of the dimensions modulo its members. -/
public theorem op4766 : ¬ FedorchukClassLIndEqualsSupremum := by
  intro H
  obtain ⟨Z, _, _, _, hZ, hn⟩ := exists_space
  exact hn (step_of_classKIndLe (classKIndLe_of_classLIndLe isSimplicialComplex_member
    (H (Fin 3) (fun i ↦ GeomRealization (member i)) (fun _ ↦ inferInstance) Z 1 inferInstance
      (fun i ↦ isANRCompact_geomRealization (isSimplicialComplex_member i)) inferInstance
      inferInstance hZ)))

/-- The transfinite large inductive dimension modulo a class of complexes may exceed the supremum of
the dimensions modulo its members. -/
public theorem op4801 : ¬ FedorchukClassTrKIndEqualsSupremum := by
  intro H
  obtain ⟨Z, _, _, _, hZ, hn⟩ := exists_space
  exact hn (step_of_classTrKIndLe isSimplicialComplex_member (H (Fin 3) size member Z 1
    inferInstance isSimplicialComplex_member inferInstance inferInstance fun i ↦ by
      simpa using Triangle.trKIndLe_of_kIndLe
        (kIndLe_of_lIndLe (isSimplicialComplex_member i) (hZ i))))

/-- The transfinite large inductive dimension modulo a class of compact absolute neighbourhood
retracts may exceed the supremum of the dimensions modulo its members. -/
public theorem op4802 : ¬ FedorchukClassTrLIndEqualsSupremum := by
  intro H
  obtain ⟨Z, _, _, _, hZ, hn⟩ := exists_space
  exact hn (step_of_classTrKIndLe isSimplicialComplex_member
    (classTrKIndLe_of_classTrLIndLe isSimplicialComplex_member
      (H (Fin 3) (fun i ↦ GeomRealization (member i)) (fun _ ↦ inferInstance) Z 1 inferInstance
        (fun i ↦ isANRCompact_geomRealization (isSimplicialComplex_member i)) inferInstance
        inferInstance fun i ↦ by simpa using trLIndLe_of_lIndLe (hZ i))))

end TopologyByExample.OpenProblems.Resolved.ClassDimension
