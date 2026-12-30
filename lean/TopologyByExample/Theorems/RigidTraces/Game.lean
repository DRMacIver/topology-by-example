/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Strategy
public import TopologyByExample.Theorems.BooleanLuzin.Basic

/-!
# Strong Choquet strategies on subspaces of clopen traces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin

variable {Y A : Type*} [TopologicalSpace Y] [TopologicalSpace A]
    {q : Direction A} {S : Set A} {e : Y → Space q S}

/-- Off its centre a direction of this kind admits a test whose
ordinary closure is entirely inside any specified dense open set. -/
def AvoidsBoundaries (q : Direction A) : Prop :=
  ∀ x : A, ∀ D : Set A, IsOpen D → Dense D →
    ∃ V ∈ q.point x, IsOpen V ∧ closure V ⊆ insert x D

/-- Further shrink a trace so its projected closure both controls the
previous move in the subspace and avoids a nowhere dense set. -/
theorem closure_step (hq : AvoidsBoundaries q) (he : IsEmbedding e)
    (y : Y) (U : Set Y) (hu : U ∈ 𝓝 y) (D : Set A) (ho : IsOpen D) (hd : Dense D) :
    ∃ V ∈ 𝓝 y, V ⊆ U ∧ (project ∘ e) ⁻¹' closure ((project ∘ e) '' V) ⊆ U ∧
      closure ((project ∘ e) '' V) ⊆ insert (project (e y)) D := by
  obtain ⟨W, hw, heq⟩ := he.isInducing.isOpen_iff.mp (isOpen_interior (s := U))
  have hx : y ∈ e ⁻¹' W := heq.symm ▸ mem_interior_iff_mem_nhds.mpr hu
  obtain ⟨T, ht, hm, hs⟩ := (model q S).isOpen_iff.mp hw _ hx
  change IsOpen T at ht
  have hf : Dense (frontier T)ᶜ := interior_eq_empty_iff_dense_compl.mp (by
    rw [← frontier_compl]
    exact interior_frontier ht.isClosed_compl)
  obtain ⟨B, hb, hb', hB⟩ := hq (project (e y)) _ (ho.inter isClosed_frontier.isOpen_compl)
    (hd.inter_of_isOpen_left hf ho)
  let V := e ⁻¹' (model q S).trace (T ∩ B)
  have hv : V ∈ 𝓝 y :=
    (((model q S).isOpen_trace (ht.inter hb')).preimage he.continuous).mem_nhds (inter_mem hm hb)
  have hc : closure ((project ∘ e) '' V) ⊆ closure (T ∩ B) :=
    closure_minimal (image_subset_iff.mpr fun _ h ↦ BooleanLuzin.mem_closure h) isClosed_closure
  have hsub : (project ∘ e) ⁻¹' closure ((project ∘ e) '' V) ⊆ U := by
    intro z hz
    have hz' := closure_inter_subset_inter_closure _ _ (hc hz)
    rcases hB hz'.2 with heq' | hy
    · exact (project_injective.comp he.injective heq').symm ▸ mem_of_mem_nhds hu
    have hzt : project (e z) ∈ interior T := by_contra fun hn ↦ hy.2 ⟨hz'.1, hn⟩
    have hzw : z ∈ e ⁻¹' W := hs (mem_trace ht (interior_subset hzt))
    rw [heq] at hzw
    exact interior_subset hzw
  refine ⟨V, hv, fun _ h ↦ hsub (subset_closure (mem_image_of_mem _ h)), hsub, fun _ h ↦ ?_⟩
  exact insert_subset_insert inter_subset_left
    (hB (closure_mono inter_subset_right (hc h)))

/-- A subspace is strongly Choquet whenever its projection omits only
a meagre subset of the ordinary closure of that projection. -/
theorem strong_of_meagre [IsCompletelyMetrizableSpace A] (hq : AvoidsBoundaries q)
    (he : IsEmbedding e)
    (h : IsMeagre (closure (range (project ∘ e)) \ range (project ∘ e))) :
    StronglyChoquetSpace Y :=
  projected_strategy (continuous_project.comp he.continuous) h (closure_step hq he)

end TopologyByExample.RigidTraces
