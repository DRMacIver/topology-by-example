/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidTraces.Total
public import TopologyByExample.Spaces.RigidTraces.Residual
import TopologyByExample.Theorems.ProjectiveSizes
import TopologyByExample.Theorems.TinyBundle014

/-!
# A maximal family of rigid strongly Choquet spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin
open Cardinal hiding univ

/-- Every enlarged space maps onto ordinary Baire space by reading
the even coordinates. -/
theorem enlarged_not_menger (A : Set Branch) : ¬ ProjectivelyMenger (Lift (enlarged A)) := by
  let f (x : Lift (enlarged A)) : Branch := fun n ↦ project x (2 * n)
  have hf : Continuous f :=
    continuous_pi fun _ ↦ (continuous_apply _).comp continuous_project
  have hs : Surjective f := by
    intro b
    let x : Branch := fun n ↦ if n % 2 = 0 then b (n / 2) else 0
    have hz : x ∈ frequentZeros := by
      intro n
      exact ⟨2 * n + 1, by omega, by unfold x; split_ifs <;> first | rfl | omega⟩
    refine ⟨⟨⟨x, .inl hz⟩⟩, funext fun i ↦ ?_⟩
    change x (2 * i) = b i
    simp [x]
  intro h
  have hm := CoverGames.menger_iff_selection.mp (h _ f hf hs)
  exact hm.not_isDominating_range continuous_id fun g ↦
    ⟨g, mem_range_self _, Filter.Eventually.of_forall fun _ ↦ le_rfl⟩

private theorem dense_lift {S : Set Branch} (hd : Dense S) :
    DenseRange (includeTrace (q := direction) (S := S)) := by
  apply (dense_preimage direction hd (subset_univ _)).mono
  intro y hy
  exact ⟨⟨⟨project y, hy⟩⟩, project_injective rfl⟩

/-- The refinement of Baire space has two to the continuum many dense subspaces
containing one fixed dense Gδ set, no two with a common nonempty open piece. All are
strongly Choquet and rigid, none is projectively Menger, and their sum is rigid. -/
theorem maximal_family :
    #(Set Branch) = 2 ^ 𝔠 ∧
    (IsGδ (project ⁻¹' frequentZeros : Set Full) ∧
      Dense (project ⁻¹' frequentZeros : Set Full)) ∧
    (∀ A : Set Branch, frequentZeros ⊆ enlarged A ∧
      IsEmbedding (includeTrace (q := direction) (S := enlarged A)) ∧
      DenseRange (includeTrace (q := direction) (S := enlarged A)) ∧
      StronglyChoquetSpace (Lift (enlarged A)) ∧ RigidSpace (Lift (enlarged A)) ∧
      ¬ ProjectivelyMenger (Lift (enlarged A))) ∧
    (∀ A B : Set Branch, A ≠ B →
      ¬ ∃ (Z : Type) (_ : TopologicalSpace Z) (_ : Nonempty Z)
        (e : Z → Lift (enlarged A)) (g : Z → Lift (enlarged B)),
        IsOpenEmbedding e ∧ IsOpenEmbedding g) ∧
    RigidSpace (Σ A : Set Branch, Lift (enlarged A)) :=
  ⟨family_card,
    ⟨gdelta_zeros.preimage continuous_project,
      dense_preimage direction (dense_of_mem_residual residual_zeros) (subset_univ _)⟩,
    fun A ↦ ⟨subset_union_left, embedding direction _, dense_lift (enlarged_dense A),
      enlarged_strong _, rigid (enlarged_dense _), enlarged_not_menger A⟩,
    fun A B h hn ↦
      ((criterion_pair (enlarged_dense A) (enlarged_dense B)).mp hn) (differences_dense h),
    enlarged_total_rigid⟩

end TopologyByExample.RigidTraces
