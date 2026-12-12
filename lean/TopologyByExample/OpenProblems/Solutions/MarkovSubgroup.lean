/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
import TopologyByExample.OpenProblems.Solutions.MarkovWitness.Closed
import TopologyByExample.OpenProblems.Solutions.MarkovWitness.Fresh
import TopologyByExample.OpenProblems.Solutions.MarkovWitness.Words
import TopologyByExample.OpenProblems.Solutions.PermTopology.Symmetric

/-!
# Failure of subgroup heredity for equality of the Markov and Zariski topologies

The regular action realizes the Markov witness group as a subgroup of a symmetric
group. Equality of the two topologies holds in the ambient group, while the
unconditionally closed set of involutions in the subgroup is not algebraic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Function Set Topology TopologyByExample.GroupTopologies
namespace TopologyByExample.OpenProblems.Solutions.MarkovSubgroup
open MarkovWitness

private theorem closed_image {X Y : Type} [Group X] [Group Y] (e : X ≃* Y)
    {D : Set X} (h : IsUnconditionallyClosed D) : IsUnconditionallyClosed (e.symm ⁻¹' D) := by
  intro t ht ht2
  let : TopologicalSpace X := TopologicalSpace.induced e t
  have hind : Topology.IsInducing e := ⟨rfl⟩
  have hEmb : Topology.IsEmbedding e := ⟨hind, e.injective⟩
  let homeo := e.toEquiv.toHomeomorphOfIsInducing hind
  exact (h _ (isTopologicalGroup_induced e) hEmb.t2Space).preimage homeo.symm.continuous

private theorem not_closed_image {Y : Type} [Group Y] (e : G ≃* Y) :
    ¬ IsClosed[zariskiTopology Y] (e.symm ⁻¹' A) := by
  classical
  apply Words.not_closed_of_fresh
  · simpa using one_not_mem
  · intro S
    obtain ⟨a, ha, ha2, haS, hc⟩ := fresh (S.image e.symm)
    refine ⟨e a, by simpa using ha, by simp [← map_mul, ha2], ?_, ?_⟩
    · intro hS
      exact haS (Finset.mem_image.mpr ⟨e a, hS, e.symm_apply_apply a⟩)
    · intro g hg
      simpa using (hc (e.symm g) (Finset.mem_image_of_mem _ hg)).map e

private theorem witness_infinite : Infinite G := by
  classical
  apply Infinite.of_not_fintype
  intro hf
  obtain ⟨b, _, _, hb, _⟩ := fresh Finset.univ
  exact hb (Finset.mem_univ b)

private abbrev Algebraic {X : Type} [Group X] (F : Set X) :=
  ∃ ℱ : Set (Finset (List (X ⊕ Bool))), F = ⋂ S ∈ ℱ, ⋃ w ∈ S,
    {x : X | w.foldl (fun (a : X) t => a * match t with
      | Sum.inl c => c | Sum.inr true => x | Sum.inr false => x⁻¹) 1 = 1}

private theorem algebraic_iff {X : Type} [Group X] {F : Set X} :
    Algebraic F ↔ IsClosed[zariskiTopology X] F := by
  rw [isClosed_zariskiTopology_iff]
  rfl

private theorem subgroup_obstruction {X : Type} [Infinite X]
    (H : Subgroup (Equiv.Perm X)) (e : G ≃* H)
    (h : TopologicalGroups.DikranjanShakhmatovClassMClosedUnderSubgroups) : False := by
  apply not_closed_image e
  apply algebraic_iff.mp
  obtain ⟨ℱ, hℱ⟩ := h (Equiv.Perm X) (fun _ hF => algebraic_iff.mpr
    (isClosed_zariskiTopology_perm_of_isUnconditionallyClosed hF)) H _ (closed_image e isClosed_A)
  refine ⟨ℱ, hℱ.trans ?_⟩
  refine Set.iInter₂_congr fun S _ => Set.iUnion₂_congr fun w _ => Set.ext fun x => ?_
  refine Iff.of_eq (congrArg (· = 1) (List.foldl_ext _ _ _ fun acc t _ => ?_))
  rcases t with c | _ | _ <;> rfl

/-- The regular representation embeds a group outside class M into a group in class M. -/
theorem disproved : ¬ TopologicalGroups.DikranjanShakhmatovClassMClosedUnderSubgroups := by
  let := witness_infinite
  let φ := MulAction.toPermHom G G
  have hi : Injective φ := by
    intro a b hab
    simpa [φ] using congrArg (fun f : Equiv.Perm G => f 1) hab
  exact subgroup_obstruction φ.range (MonoidHom.ofInjective hi)

end TopologyByExample.OpenProblems.Solutions.MarkovSubgroup
