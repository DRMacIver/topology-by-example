/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferScale
public import TopologyByExample.Spaces.PrueferContractible
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.Consolidated.Sweep30Part02

/-!
# Half-space charts and the full Prüfer half-plane

Restricting the standard charts gives a surface for every choice of
centres. Choosing the whole line recovers the full
Prüfer half-plane and adds its development, contraction and failure of
pseudonormality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace
open OpenProblems.Solutions.Sweep30E1 PruferHalf

/-- The full half-plane has two-dimensional half-space charts. -/
theorem full_model : LocalModels.Fixed true PruferHalf := by
  refine ⟨2, fun x ↦ ?_⟩
  obtain ⟨a, p, rfl⟩ := exists_chart_eq x
  have h : LocalModels.At p ((Fin 1 → ℝ) × Ici (0 : ℝ)) :=
    ((LocalModels.self p.1).change (_root_.Homeomorph.funUnique (Fin 1) ℝ).symm).prod
      (LocalModels.self p.2)
  exact h.push (isOpenEmbedding_chart a)

/-- Each partially Prüferised half-plane has fixed-dimensional half-space charts. -/
theorem model (A : Set ℝ) : LocalModels.Fixed true (Space A) :=
  LocalModels.fixed_of_isOpenEmbedding (isOpen_part A).isOpenEmbedding_subtypeVal full_model

/-- A topological manifold with boundary in the second-countable convention
occurs exactly when the set of centres is countable. -/
theorem manifold_iff {A : Set ℝ} : LocalModels.Manifold true (Space A) ↔ A.Countable := by
  constructor
  · rintro ⟨_, ht, hs⟩
    have := locallyCompact A
    exact metrizableSpace_iff.mp inferInstance
  exact fun h ↦ ⟨model A, t2 A, secondCountable h⟩

/-- Selecting every centre recovers the full half-plane. -/
def fullHomeomorph : Space univ ≃ₜ PruferHalf := by
  have h : part (univ : Set ℝ) = univ := by
    ext p
    cases p <;> simp [part]
  exact (Homeomorph.setCongr h).trans (Homeomorph.Set.univ _)

/-- The full half-plane is developable. -/
theorem full_developable : Develop.Developable PruferHalf :=
  (Develop.dev_iff fullHomeomorph).mp (developable _)

/-- The full half-plane is contractible. -/
theorem full_contractible : ContractibleSpace PruferHalf :=
  fullHomeomorph.contractibleSpace_iff.mp (contractible _)

/-- The λ-set condition is hereditary. -/
theorem Lambda.mono {A B : Set ℝ} (h : Lambda A) (hb : B ⊆ A) : Lambda B := by
  intro S hs
  let f : B → A := inclusion hb
  have hf : IsEmbedding f := .inclusion hb
  have hg := (h _ (hs.image f)).preimage hf.continuous
  rwa [preimage_image_eq _ hf.injective] at hg

/-- The full plane fails pseudonormality since its axis contains a Cantor set. -/
theorem full_not_pseudonormal : ¬PseudonormalSpace PruferHalf := by
  intro h
  have hl := lambda_of_pseudonormal ((PseudonormalSpace.invariant fullHomeomorph).mpr h)
  exact fullCantor_profile.2 (hl.mono (subset_univ _))

end TopologyByExample.Pruefer
